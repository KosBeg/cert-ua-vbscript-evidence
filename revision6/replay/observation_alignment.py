"""observation_alignment: order-preserving alignment of sparse observations
onto a dense observation stream.

Both lists are assumed to come from the same analyst-certified comparison
context (host and initial conditions); the caller checks that. This module
makes no claim about uncertified contexts and never compares executionOrder
values across flows.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Mapping, Sequence


@dataclass(frozen=True)
class Observation:
    """One published observation: artifact/offset identity plus typed state.

    state maps a key to a (type, value) pair of strings.
    """
    artifact_sha256: str
    byte_start: int
    byte_end: int
    state: Mapping[str, tuple[str, str]]


@dataclass(frozen=True)
class Alignment:
    """Result of an alignment.

    count   -- exact number of order-respecting embeddings
               (0 = conflict, 1 = unique, >1 = ambiguous).
    indices -- dense indices matched to each sparse item, in order, only
               when count == 1; otherwise None.
    """
    count: int
    indices: tuple[int, ...] | None


def is_compatible(dense: Observation, sparse: Observation) -> bool:
    """Return True if `sparse` is a compatible projection of `dense`.

    Artifact hash and byte offsets must be identical, and every sparse state
    key must be present in dense with an equal (type, value) pair. An empty
    sparse state is an explicit control and matches any dense state at the
    same identity.
    """
    if (dense.artifact_sha256 != sparse.artifact_sha256
            or dense.byte_start != sparse.byte_start
            or dense.byte_end != sparse.byte_end):
        return False
    return all(
        key in dense.state and dense.state[key] == typed_value
        for key, typed_value in sparse.state.items()
    )


def align(dense: Sequence[Observation], sparse: Sequence[Observation]) -> Alignment:
    """Count embeddings of `sparse` into `dense` preserving order.

    An embedding is a strictly increasing choice of dense indices, one per
    sparse item, where each pair is compatible. Runs in
    O(len(dense) * len(sparse)) time with exact integer arithmetic.

    Raises ValueError if `sparse` is empty (absence of evidence, not a match).
    """
    if not sparse:
        raise ValueError("empty sparse list is absence of evidence")

    dense_len, sparse_len = len(dense), len(sparse)
    # ways[j][i]: embeddings of the first j sparse items in the first i dense items.
    ways = [[0] * (dense_len + 1) for _ in range(sparse_len + 1)]
    ways[0] = [1] * (dense_len + 1)

    for j in range(1, sparse_len + 1):
        for i in range(1, dense_len + 1):
            total = ways[j][i - 1]  # skip dense[i-1]
            if is_compatible(dense[i - 1], sparse[j - 1]):
                total += ways[j - 1][i - 1]  # match dense[i-1] to sparse[j-1]
            ways[j][i] = total

    count = ways[sparse_len][dense_len]
    if count != 1:
        return Alignment(count, None)
    return Alignment(count, _recover_witness(ways, dense_len, sparse_len))


def _recover_witness(ways: list[list[int]], dense_len: int, sparse_len: int) -> tuple[int, ...]:
    """Backtrack through the table of a unique embedding to list its indices.

    Because the total is exactly 1, at every step either skipping or matching
    carries the whole count, so the choice is unambiguous.
    """
    matched: list[int] = []
    i, j = dense_len, sparse_len
    while j > 0:
        if ways[j][i - 1] == ways[j][i]:
            i -= 1  # dense[i-1] was skipped
        else:
            matched.append(i - 1)
            i -= 1
            j -= 1
    matched.reverse()
    return tuple(matched)

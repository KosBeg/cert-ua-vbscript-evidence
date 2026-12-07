@echo off
wpeinit
for %%P in (C D E F G H I J K L) do if exist %%P:\PHDRUN.CMD call %%P:\PHDRUN.CMD

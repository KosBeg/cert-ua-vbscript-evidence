"""Produce the two source-level publication figures."""
from pathlib import Path
from xml.sax.saxutils import escape
import subprocess

folder=Path(__file__).resolve().parent


def figure(name,height,items):
    template='''<svg xmlns="http://www.w3.org/2000/svg" width="1440" height="{height}" viewBox="0 0 1440 {height}">
<defs><marker id="arrow" markerWidth="8" markerHeight="8" refX="7.3" refY="3.5" orient="auto" markerUnits="strokeWidth"><path d="M0,0 L8,3.5 L0,7 z" fill="#33495b"/></marker></defs>
<rect width="1440" height="{height}" fill="white"/>
<g font-family="Noto Sans, sans-serif" fill="#132633">{items}</g></svg>\n'''
    source=folder/f'{name}.svg'
    source.write_text(template.format(height=height,items='\n'.join(items)))
    subprocess.run(['rsvg-convert','--width','2160','-o',str(folder/f'{name}.png'),str(source)],check=True)


def label(x,y,content,size,bold=False):
    weight=700 if bold else 400
    return f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{weight}" text-anchor="middle">{escape(content)}</text>'


def box(x,y,width,height,head,lines,highlight=False):
    bg='#e5f2f6' if highlight else '#f5f7f9'
    outline='#215b73' if highlight else '#63798a'
    first=y+48 if height>=140 else y+43
    items=[f'<rect x="{x}" y="{y}" width="{width}" height="{height}" rx="13" fill="{bg}" stroke="{outline}" stroke-width="3"/>',
           label(x+width/2,first,head,33,True)]
    for i,line in enumerate(lines,1):
        items.append(label(x+width/2,first+36*i,line,25))
    return '\n'.join(items)


def arrow(path,dashed=False):
    dash=' stroke-dasharray="8 8"' if dashed else ''
    return f'<path d="{path}" fill="none" stroke="#33495b" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"{dash} marker-end="url(#arrow)"/>'


figure('A-protocol',490,[
  label(720,49,'Виділений вираз із матеріалів CERT-UA',33,True),
  arrow('M 720 67 V 80 H 255 V 104'),
  arrow('M 255 80 H 25 V 377 H 55',True),
  arrow('M 450 179 H 520'),arrow('M 915 179 H 985'),
  arrow('M 1185 250 V 322'),arrow('M 450 377 H 600'),
  box(55,108,395,142,'1. Читання',['Значення й підтип літерала']),
  box(520,108,395,142,'2. Обчислення',['Значення й підтип результату']),
  box(985,108,400,142,'3. Серіалізація',['Друк і повторне читання']),
  box(55,326,395,120,'Вихідний вираз',['Оракул WSH і Wine']),
  box(600,326,785,120,'Зіставлення спостережень',['Число, підтип, результат Chr або умови'],True),
])
figure('B-integrity',490,[
  arrow('M 440 119 H 492 Q 520 119 520 148 V 185 H 558'),
  arrow('M 440 361 H 492 Q 520 361 520 333 V 270 H 558'),
  arrow('M 966 221 H 995 V 122 H 1036'),
  arrow('M 440 393 H 1036'),
  arrow('M 1220 197 V 310',True),
  box(54,54,386,144,'Вихідний файл',['SHA-256 файла й ділянки']),
  box(54,303,386,144,'Звіт SARIF',['Основні й вкладені записи']),
  box(558,156,408,157,'Семантична звірка',['Кодування, рядки й стовпці','Зворотна звірка з байтами'],True),
  box(1036,47,349,150,'Результат аудиту',['Узгоджені описи','або підтверджені байти']),
  box(1036,310,349,137,'Переглядач',['Перевірка меж виділення']),
])

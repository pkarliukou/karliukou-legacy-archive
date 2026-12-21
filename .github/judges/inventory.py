#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Судья описи: таблица §1 ARCHIVE_INVENTORY.md не должна врать.

Для каждой строки `каталог/` … N файлов сверяет заявленное число
с фактическим (os.walk). Провал → exit 1.
© Pavel Karliukou, 2026.
"""
import os
import re
import sys

INV = "ARCHIVE_INVENTORY.md"


def main() -> int:
    text = open(INV, encoding="utf-8").read()
    try:
        sec = text.split("## 1. Каталоги")[1].split("## 2.")[0]
    except IndexError:
        print("не найдена секция «## 1. Каталоги»")
        return 1
    bad, checked = [], 0
    for row in sec.splitlines():
        m = re.match(r"\|\s*`([^`]+/)`\s*\|.*\|\s*(\d+)\s*(?:файлов|файл)?\s*\|", row)
        if not m:
            continue
        path, claimed = m.group(1), int(m.group(2))
        if not os.path.isdir(path):
            print(f"НЕТ КАТАЛОГА: {path}")
            bad.append(path)
            continue
        actual = sum(len(f) for _, _, f in os.walk(path))
        checked += 1
        ok = actual == claimed
        print(f"{path:24} заявлено {claimed:3} | фактически {actual:3} | "
              + ("OK" if ok else "РАСХОЖДЕНИЕ"))
        if not ok:
            bad.append(path)
    if checked == 0:
        print("опись: ни одной проверяемой строки — судья не работает")
        return 1
    print()
    if bad:
        print("ИТОГ: РАСХОЖДЕНИЯ:", ", ".join(bad))
        return 1
    print("ИТОГ: ОПИСЬ СХОДИТСЯ")
    return 0


if __name__ == "__main__":
    sys.exit(main())

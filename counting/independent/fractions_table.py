#!/usr/bin/env python3
"""Reduce the counts of density_c / density.py logs to exact fractions."""
import re, sys
from fractions import Fraction
from math import factorial
seen = {}
for f in sys.argv[1:]:
    for line in open(f):
        m = re.match(r"M=(\d+) count=(\d+) total=(\d+)", line) or re.match(r"M=(\d+) CRT: \|R\|=(\d+) Q=M!=(\d+)", line)
        if m:
            M, c, t = map(int, m.groups()); assert t == factorial(M)
            if M in seen: assert seen[M] == c, (M, seen[M], c)
            seen[M] = c
for M in sorted(seen):
    fr = Fraction(seen[M], factorial(M))
    print(f"M={M:2d} |R|={seen[M]} Q={factorial(M)} |R|/Q={fr} = {float(fr):.12f}")

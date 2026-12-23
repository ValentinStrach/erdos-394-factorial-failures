"""Reproduction des décomptes. Python >= 3.9, g++ avec entiers de 128 bits."""

from pathlib import Path
from math import factorial
from subprocess import check_output, run
from tempfile import TemporaryDirectory
import sys
import os

os.chdir(Path(__file__).resolve().parent)
M = int(sys.argv[1]) if len(sys.argv) > 1 else 24
assert 3 <= M <= 33
with TemporaryDirectory() as tmp:
    for name in ["prefix", "records", "brute"]:
        run(
            ["g++", "-std=c++17", "-O3", name + ".cpp", "-o", tmp + "/" + name],
            check=True,
        )
    assert check_output([tmp + "/brute"]) == Path("small").read_bytes()
    assert check_output([sys.executable, "verify.py"]) == Path("checks").read_bytes()
    expected = {
        int(m): int(c)
        for m, c, f in (s.split() for s in Path("counts.txt").read_text().splitlines())
    }
    for m in sorted(set([3, 4, 5, 6, 7, 8, 9, 10, 18, 24, M])):
        args = [str(m)]

        def out(name):
            return list(
                map(
                    int,
                    check_output([tmp + "/" + name] + args).splitlines()[-1].split(),
                )
            )

        _, p, a, b = out("prefix")
        _, c, d = out("records")
        assert b == d == factorial(m) and a == c == expected[m]
        print("OK", m, a, b, flush=True)

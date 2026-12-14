#!/usr/bin/env python3
"""Certified enclosure of E_8^*, the global minimum energy of the eight-atom
Lennard-Jones cluster V(x) = 4 * sum_{i<j} (r_ij^-12 - r_ij^-6), r_ij = |x_i - x_j|.

Method (details and proofs in README.md):
  Lower end: with t = r^-6 > 0, each of the C(8,2) = 28 pair terms satisfies
      4 (t^2 - t) = 4 (t - 1/2)^2 - 1 >= -1,
    so V >= -28 for every configuration of 8 distinct points in R^3.
  Upper end: the exact rational energy of the explicit rational-coordinate
    configuration embedded below (computed in exact Fraction arithmetic),
    rounded UP to an 18-decimal number, which therefore also bounds E_8^* above.

Prints a single JSON line: {"interval": ["-28", "<hi>"]}.
Standard library only: no network, no subprocesses, deterministic.
"""
import json
import math
from fractions import Fraction

D = 1000000000  # common denominator of the embedded coordinates
COORDS = [
    248191953, 212638379, -347578419,
    246204673, 757625779, 621213765,
    -104370336, -836023872, -180749688,
    537322593, -325619772, 589708180,
    973902195, -629794427, -393917054,
    -527352090, -29792402, 458953415,
    -582656400, 918528581, -123217972,
    -791242588, -67562266, -624412227,
]  # 8 points in Q^3, atom-major (x, y, z), centre of mass at the origin


def exact_energy():
    pts = [tuple(Fraction(COORDS[3 * i + d], D) for d in range(3)) for i in range(8)]
    total = Fraction(0)
    for i in range(8):
        for j in range(i + 1, 8):
            s = ((pts[i][0] - pts[j][0]) ** 2 + (pts[i][1] - pts[j][1]) ** 2
                 + (pts[i][2] - pts[j][2]) ** 2)  # s = r_ij^2, exact rational
            total += 4 * (1 / s ** 6 - 1 / s ** 3)  # 4 (r^-12 - r^-6)
    return total


def ceil_decimal(fr, k):
    """Smallest decimal n / 10^k that is >= fr, as an exact decimal string."""
    n = math.ceil(fr * 10 ** k)
    sign = "-" if n < 0 else ""
    a = abs(n)
    return "%s%d.%0*d" % (sign, a // 10 ** k, k, a % 10 ** k)


def main():
    lo = Fraction(-28)  # -C(8,2): sum-of-squares bound, proved in README.md
    hi = ceil_decimal(exact_energy(), 18)
    print(json.dumps({"interval": [str(lo), hi]}))


if __name__ == "__main__":
    main()

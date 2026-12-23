#!/usr/bin/env python3
"""Exact-rational certificate for a lower bound on the cubic-lattice dimer constant.

The analytic matching inequalities are those of Y. Lavi's entropy-gap proof
(hexagonmath.org/pdf/2611.00227v1).  This program checks the finite polynomial
and integral identities and truncates two positive-term logarithmic series.
No floating-point arithmetic is used.
"""

import json
from fractions import Fraction as F


LO = "0.444778"
HI = "0.4576"  # contract-permitted refereed one-sided upper endpoint


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def poly_mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def poly_add(a, b):
    out = [F(0)] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return out


def poly_eval(p, x):
    return sum((c * x**i for i, c in enumerate(p)), F(0))


def atanh_partial(y, terms):
    """Lower bound for atanh(y), for 0 < y < 1, by positive-term truncation."""
    return sum((y ** (2 * k + 1) / F(2 * k + 1) for k in range(terms)), F(0))


def main():
    # Schrijver's constant: B0 = 1/2 log(5^5/6^4) = atanh((c-1)/(c+1)).
    c = F(5**5, 6**4)
    require(c == F(3125, 1296), "Schrijver constant")
    y = (c - 1) / (c + 1)
    require(y == F(1829, 4421), "atanh argument")
    b0_lower = atanh_partial(y, 12)

    # log(6/5) = 2 atanh(1/11).  Four terms give a rigorous lower bound.
    log65_lower = 2 * atanh_partial(F(1, 11), 4)

    # Lavi's polynomial bound a >= q^2 h(q), h(q) = 1 + 2q + 29/10 q^2.
    # Check the exact identity f_q(q^2 h(q)) = q^4 T(q).
    h = [F(1), F(2), F(29, 10)]
    s = [F(0), F(0)] + h
    f = poly_add(
        poly_add(poly_mul(s, s), poly_mul([F(1), F(-2)], s)),
        [F(0), F(0), F(-1)],
    )
    T = [F(-1, 10), F(-9, 5), F(49, 5), F(58, 5), F(841, 100)]
    require(f == [F(0)] * 4 + T, "polynomial identity for the plaquette bound")
    require(T[0] < 0 and poly_eval(T, F(1, 6)) == F(-8759, 129600), "T endpoints")
    require(poly_eval(T, F(1, 6)) < 0, "T(1/6) must be negative")
    # T'' has positive coefficients, so convexity and the negative endpoints
    # put T below a negative chord throughout [0, 1/6].
    require(
        [2 * T[2], 6 * T[3], 12 * T[4]] == [F(98, 5), F(348, 5), F(2523, 25)],
        "T second derivative",
    )

    # Exact evaluation of the integrated entropy-gap gain J.
    coeffs = poly_mul(h, h)
    require(coeffs == [F(1), F(4), F(49, 5), F(58, 5), F(841, 100)], "h squared")
    log_coeff = 12 * sum(coeffs, F(0))
    rational_sub = F(0)
    for m, coefficient in enumerate(coeffs):
        for j in range(1, m + 4):
            rational_sub += 12 * coefficient * F(1, j * 6**j)
    second = F(24, 7 * 6**7)
    require(log_coeff == F(10443, 25), "log coefficient in J")
    require(rational_sub == F(3108938251, 40824000), "rational part in J")
    require(second == F(1, 81648), "second integral in J")
    j_lower = log_coeff * log65_lower - rational_sub + second
    require(j_lower > F(47, 10000), "J must exceed 47/10000")

    # Every finite even torus has entropy at least b0_lower + j_lower in the
    # limit; the printed endpoint is a rounded-down rational of that bound.
    rigorous_lower = b0_lower + j_lower
    lo = F(LO)
    hi = F(HI)
    require(lo <= rigorous_lower, "printed lower endpoint is not certified")
    require(rigorous_lower < F("0.444779"), "the next 1e-6 endpoint is also certified")
    require(lo > F("0.441075"), "lower endpoint does not pass the progress threshold")
    require(lo < hi, "empty interval")

    print("exact rational certificate passed")
    print(json.dumps({"interval": [LO, HI]}, separators=(",", ":")))


if __name__ == "__main__":
    main()

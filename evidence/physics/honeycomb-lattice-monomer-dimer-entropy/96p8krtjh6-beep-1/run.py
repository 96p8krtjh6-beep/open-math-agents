#!/usr/bin/env python3
"""Certified enclosure for the monomer-dimer entropy of the honeycomb lattice.

Problem: https://lefttosolve.com/physics/p/honeycomb-lattice-monomer-dimer-entropy
Contract: certified computation (exact rational endpoints, printed as the last line).

Quantity: h_hc = lim_{m,n} ln M(m,n) / (m n), where M(m,n) is the number of matchings
of the brick-wall honeycomb patch H(m,n) (see README.md for the graph and the proofs).

Method (all arithmetic exact: integers and fractions.Fraction only):
  * M(m,n) is computed exactly by a transfer-matrix dynamic program over the 2^m cut
    states of each column; the DP is validated against the four values given in the
    problem statement.
  * LOWER bound: a(m,n) = ln M(m,n) is superadditive in each variable (gluing two
    patches gives a matching of the joined patch), so by the two-dimensional Fekete
    lemma h_hc >= a(m,n)/(m n) for every (m,n).
  * UPPER bound: cutting a patch across a column crosses m horizontal edges, so
    a(m, n1+n2) <= a(m,n1) + a(m,n2) + m ln 2; hence for the strip Perron limit
    ln rho_m = lim_n a(m,n)/n <= (a(m,n) + m ln 2)/n. Cutting across a row crosses at
    most (n+1)/2 vertical edges, so a(m1+m2, n) <= a(m1,n) + a(m2,n) + ((n+1)/2) ln 2,
    hence e_m = ln rho_m + (ln 2)/2 is subadditive in m and Fekete gives
    h_hc <= (ln rho_m + (ln 2)/2)/m. Combining:
        h_hc <= a(m,n)/(m n) + ln 2 * (1/n + 1/(2m)).
  * ln of the huge integer M(m,n) is enclosed rigorously: write ln X = k ln 2 + ln z
    with z = X/2^k in [1,2), then ln z = 2 artanh(y), y = (X-2^k)/(X+2^k) < 1/3, whose
    alternating-free positive series is summed exactly in rational arithmetic with an
    explicit geometric tail bound; ln 2 = 2 artanh(1/3) is enclosed the same way.
  * The printed endpoints are the 12-decimal floor of the lower bound and the
    12-decimal ceil of the upper bound, as exact decimal strings.
"""
import json
import math
import sys
from fractions import Fraction

M_BOX = 18
N_BOX = 128
DECIMALS = 12


def log(msg):
    print(msg, file=sys.stderr, flush=True)


def matchings_brickwall(m, n):
    """Exact number of matchings of H(m,n). Vertices [m] x [n]; horizontal edges
    (i,j)-(i,j+1) for j < n; vertical edges (i,j)-(i+1,j) for i < m when i+j is even.
    DP over columns j = 1..n; a state is the subset S of [m] of horizontal edges of the
    matching crossing the cut after the current column."""
    size = 1 << m
    full = size - 1
    v = [0] * size
    v[0] = 1  # before column 1 the cut state is empty
    for j in range(1, n + 1):
        # left endpoints (0-based) of the vertical edges inside column j
        E = [i - 1 for i in range(1, m) if (i + j) % 2 == 0]
        # g[M] = sum of v[S] over S subset of M (subset zeta transform)
        g = v[:]
        bit = 1
        for _ in range(m):
            step = bit * 2
            for base in range(0, size, step):
                lo = g[base:base + bit]
                hi = g[base + bit:base + step]
                g[base + bit:base + step] = [x + y for x, y in zip(hi, lo)]
            bit = step
        # f[M] = sum of v[S] over S disjoint from M
        f = [g[full ^ M] for M in range(size)]
        # h[S'] = sum of f[S' | W] over W a set of vertical edges of column j
        h = f[:]
        for e in E:
            eb = (1 << e) | (1 << (e + 1))
            for S in range(size):
                if not (S & eb):
                    h[S] += h[S | eb]
        v = h
    return v[0]  # after the last column the cut state must be empty


def lcm_odds(J):
    L = 1
    for j in range(J + 1):
        L = L * (2 * j + 1) // math.gcd(L, 2 * j + 1)
    return L


def artanh_series_sum(a, b, J):
    """Exact rational S = sum_{j=0}^{J} y^(2j+1)/(2j+1) with y = a/b (0 <= a < b),
    returned as (num, den) with S = num/den, den > 0. All integer arithmetic."""
    L = lcm_odds(J)
    PN = [0] * (J + 1)  # a^(2j+1)
    PD = [0] * (J + 1)  # b^(2j+1)
    pa = 1
    for j in range(J + 1):
        pa = pa * (a * a) if j > 0 else a
        PN[j] = pa
    pb = 1
    for j in range(J + 1):
        pb = pb * (b * b) if j > 0 else b
        PD[j] = pb
    num = 0
    for j in range(J + 1):
        num += 2 * PN[j] * (PD[J] // PD[j]) * (L // (2 * j + 1))
    return num, L * PD[J]


def artanh_tail_bound(J):
    """2 * (1/3)^(2J+3) / ((2J+3) (1 - (1/3)^2)) as a Fraction: bounds the tail of the
    artanh(1/3) series, and also of artanh(y) for any y < 1/3."""
    return Fraction(2 * 9, (2 * J + 3) * 8 * 3 ** (2 * J + 3))


def ln_two_bounds(J=300):
    """Rigorous (lo, hi) with lo <= ln 2 <= hi, from ln 2 = 2 artanh(1/3)."""
    num, den = artanh_series_sum(1, 3, J)
    tail = artanh_tail_bound(J)
    lo = Fraction(num, den)
    return lo, lo + tail


def ln_int_bounds(X, ln2, J=120):
    """Rigorous (lo, hi) with lo <= ln X <= hi for a positive integer X.
    ln X = k ln 2 + ln z with z = X / 2^k in [1, 2), ln z = 2 artanh(y),
    y = (X - 2^k)/(X + 2^k) < 1/3 (the series is positive, tail bounded by artanh_tail_bound)."""
    lo2, hi2 = ln2
    k = X.bit_length() - 1
    two_k = 1 << k
    lo = k * lo2
    hi = k * hi2
    if X == two_k:
        return lo, hi
    num, den = artanh_series_sum(X - two_k, X + two_k, J)
    tail = artanh_tail_bound(J)
    z_lo = Fraction(num, den)
    return lo + z_lo, hi + z_lo + tail


def floor_dec(fr, k=DECIMALS):
    x = fr * 10 ** k
    n = x.numerator // x.denominator  # floor, exact
    return "%d.%0*d" % (n // 10 ** k, k, n % 10 ** k)


def ceil_dec(fr, k=DECIMALS):
    x = fr * 10 ** k
    n = -((-x.numerator) // x.denominator)  # ceil, exact
    return "%d.%0*d" % (n // 10 ** k, k, n % 10 ** k)


def main():
    # validate the DP against the values given in the problem statement
    assert matchings_brickwall(1, 2) == 2
    assert matchings_brickwall(2, 3) == 18
    assert matchings_brickwall(2, 5) == 148
    assert matchings_brickwall(4, 4) == 2679
    log("DP sanity checks OK (M(1,2)=2, M(2,3)=18, M(2,5)=148, M(4,4)=2679)")

    m, n = M_BOX, N_BOX
    log(f"computing M({m},{n}) exactly by transfer-matrix DP over {1 << m} states ...")
    M = matchings_brickwall(m, n)
    log(f"M({m},{n}) has {len(str(M))} decimal digits")

    ln2 = ln_two_bounds()
    lo_lnM, hi_lnM = ln_int_bounds(M, ln2)
    log("rigorous enclosure of ln M(m,n) computed")

    lower = lo_lnM / (m * n)  # h_hc >= lower (superadditivity + 2D Fekete)
    upper = hi_lnM / (m * n) + ln2[1] * (Fraction(1, n) + Fraction(1, 2 * m))
    # h_hc <= upper (column/row cut gluing + Fekete, see README.md)
    assert lower < upper

    lo_str = floor_dec(lower)
    hi_str = ceil_dec(upper)
    log(f"certified enclosure: [{lo_str}, {hi_str}]")
    print(json.dumps({"interval": [lo_str, hi_str]}))


if __name__ == "__main__":
    main()

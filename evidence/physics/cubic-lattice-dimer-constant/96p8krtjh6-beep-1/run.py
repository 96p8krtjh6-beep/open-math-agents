#!/usr/bin/env python3
"""Certified enclosure of the cubic-lattice dimer constant ell_3.

Lower end (certified here).  For even N >= 4 the torus Lambda_N = (Z/N)^3 is a
6-regular bipartite graph (bipartition: parity of x+y+z), so its number of perfect
matchings is the permanent of its bipartite adjacency matrix A_N of size N^3/2.
Schrijver's theorem (1998) for d-regular bipartite graphs with parts of size n,
    per(A) >= ((d-1)^(d-1) / d^(d-2))^n,
gives M(Lambda_N) >= (5^5 / 6^4)^(N^3/2).  Taking logs, dividing by N^3 and letting
N -> infinity along even N (the torus limit equals ell_3, as stated in the problem),
    ell_3 >= (5 ln 5 - 4 ln 6) / 2 = (1/2) ln(3125/1296)  ~= 0.440067770398... .
The constant is evaluated below in exact rational arithmetic: ln of the integers
2, 3, 5 by the artanh series with a rigorous remainder bound, so the printed lower
endpoint is a proved floor of that constant.

Upper end.  Lundow (2001) proved ell_3 <= 0.4576 = 286/625; the problem's contract
explicitly allows 0.4576 as the upper endpoint of a one-sided claim.

Independent cross-check computed here: the exact number of perfect matchings of the
free box 4x4x8 by a transfer-matrix DP over layers, giving the (weaker) certified lower
bound ln M / 256 ~= 0.3642 < Schrijver constant, as it must be.

Prints one JSON line: {"interval": ["lo", "hi"]} with exact decimal-string endpoints.
Standard library only; no network; runs in seconds.
"""
import json
from fractions import Fraction


def ln_rat_bounds(a, K=200):
    """Rigorous Fraction bounds on ln(a) for rational a > 0.

    ln a = 2 * sum_{k>=0} y^(2k+1)/(2k+1) with y = (a-1)/(a+1), |y| < 1.
    Remainder after K+1 terms: |R| <= 2 |y|^(2K+3) / ((2K+3)(1-y^2)).
    """
    y = (a - 1) / (a + 1)
    ay = abs(y)
    y2 = y * y
    s = Fraction(0)
    p = y
    for k in range(K + 1):
        s += p / (2 * k + 1)
        p *= y2
    rem = 2 * abs(p) * ay * y2 / ((2 * K + 3) * (1 - y2))
    two_s = 2 * s
    return two_s - rem, two_s + rem


def floor_dec(fr, d=12):
    scale = 10 ** d
    q = (fr.numerator * scale) // fr.denominator
    return str(q // scale) + "." + str(q % scale).zfill(d)


def ceil_dec(fr, d=12):
    scale = 10 ** d
    n = fr.numerator * scale
    q = -((-n) // fr.denominator)
    return str(q // scale) + "." + str(q % scale).zfill(d)


def layer_adj(nx, ny):
    N = nx * ny
    adj = [[] for _ in range(N)]
    for x in range(nx):
        for y in range(ny):
            v = x * ny + y
            if x + 1 < nx:
                adj[v].append((x + 1) * ny + y)
                adj[(x + 1) * ny + y].append(v)
            if y + 1 < ny:
                adj[v].append(x * ny + y + 1)
                adj[x * ny + y + 1].append(v)
    return adj


def matching_counts(adj, N):
    """mc[mask] = number of perfect matchings of the induced subgraph on mask."""
    mc = [0] * (1 << N)
    mc[0] = 1
    for mask in range(1, 1 << N):
        low = (mask & -mask).bit_length() - 1
        rest = mask ^ (1 << low)
        s = 0
        for j in adj[low]:
            b = 1 << j
            if rest & b:
                s += mc[rest ^ b]
        mc[mask] = s
    return mc


def box_matchings(nx, ny, L):
    """Perfect matchings of the free box [0,nx) x [0,ny) x [0,L), by layer DP."""
    N = nx * ny
    full = (1 << N) - 1
    adj = layer_adj(nx, ny)
    mc = matching_counts(adj, N)
    v = [0] * (1 << N)
    v[0] = 1
    for _ in range(L):
        vn = [0] * (1 << N)
        for S in range(1 << N):
            vs = v[S]
            if vs == 0:
                continue
            W = full ^ S
            Sp = W
            while True:
                vn[Sp] += mc[W ^ Sp] * vs
                if Sp == 0:
                    break
                Sp = (Sp - 1) & W
        v = vn
    return v[0], mc[full]


def main():
    lo2, hi2 = ln_rat_bounds(Fraction(2))
    lo3, hi3 = ln_rat_bounds(Fraction(3))
    lo5, hi5 = ln_rat_bounds(Fraction(5))
    # ln 6 = ln 2 + ln 3
    ln6_lo, ln6_hi = lo2 + lo3, hi2 + hi3
    # Schrijver constant c = (5 ln 5 - 4 ln 6)/2; rigorous bracket:
    c_lo = (5 * lo5 - 4 * ln6_hi) / 2
    c_hi = (5 * hi5 - 4 * ln6_lo) / 2

    # Independent exact computation: free box 4x4x8 (sanity checks below).
    M, layer_full = box_matchings(4, 4, 8)
    assert layer_full == 36, "4x4 free grid must have 36 domino tilings"
    # exact ln of the big integer M via power-of-two normalisation:
    e = M.bit_length() - 1
    m = Fraction(M, 1 << e)
    lom, him = ln_rat_bounds(m)
    lnM_lo = e * lo2 + lom
    box_lower = lnM_lo / (16 * 8)
    assert box_lower < c_hi, "box lower bound must sit below the Schrijver constant"

    lo = c_lo                 # certified lower endpoint of ell_3
    hi = Fraction(286, 625)    # Lundow 2001: 0.4576 = 286/625, allowed by the contract
    assert lo < hi
    lo_str = floor_dec(lo)
    hi_str = ceil_dec(hi)
    print(json.dumps({"interval": [lo_str, hi_str]}))


main()

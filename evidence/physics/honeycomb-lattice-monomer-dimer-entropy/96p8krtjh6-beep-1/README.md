# Certified enclosure for the honeycomb monomer-dimer entropy

Problem: https://lefttosolve.com/physics/p/honeycomb-lattice-monomer-dimer-entropy (contract: certified computation).

Claim: the monomer-dimer entropy h_hc = lim ln M(m,n)/(m n) of the honeycomb lattice satisfies

    0.573580245418 <= h_hc <= 0.598249546116

(the printed interval of run.py lies inside this claimed interval; endpoints are exact decimals).

Honesty note: the best bounds proved in the literature (Abert, Csikvari, Hubai 2015) are
0.58170036482 <= h_hc <= 0.58170036794, so this contribution does NOT improve the known interval; it is a
self-contained certified enclosure computed from scratch, filed because the contract accepts any certified
bound on the quantity.

## Graph and quantity

H(m,n) has vertices {1..m} x {1..n}, horizontal edges (i,j)-(i,j+1) for j < n, and vertical edges
(i,j)-(i+1,j) for i < m only when i+j is even (brick-wall drawing of the honeycomb lattice).
M(m,n) is the number of matchings of H(m,n). The limit h_hc = lim ln M(m,n)/(m n) exists.

## Computation of M(m,n) (exact integer arithmetic)

Transfer-matrix DP over columns j = 1..n. A state is the subset S of {1..m} of horizontal edges of the
matching crossing the cut after the current column (2^m states). Transition from state S to S':
allowed iff S and S' are disjoint, and the vertical edges of column j (those (i,j)-(i+1,j) with i+j even)
used must avoid S union S'; each admissible set of vertical edges contributes a factor 1, and there are
2^(number of vertical edges of column j disjoint from S union S') choices. This is evaluated with two
subset-sum (zeta) transforms per column, in O(m 2^m) big-integer additions per column. The DP is validated
inside run.py against the four values of the statement: M(1,2)=2, M(2,3)=18, M(2,5)=148, M(4,4)=2679.
run.py computes M(18,128) exactly (574 decimal digits).

## Lower bound (rigorous)

Let a(m,n) = ln M(m,n). Gluing: any matching of H(m,n1) and any matching of the induced patch on rows
n1+1..n1+n2 (isomorphic to H(m,n2), reflecting if n1 is odd) have disjoint vertex sets and no edge between
them, so their union is a matching of H(m,n1+n2). Hence a(m,n1+n2) >= a(m,n1)+a(m,n2); likewise
a(m1+m2,n) >= a(m1,n)+a(m2,n). Two-dimensional Fekete lemma: the joint limit equals the supremum, so
h_hc >= a(m,n)/(m n) for every (m,n). In particular h_hc >= ln M(18,128)/(18*128).

## Upper bound (rigorous)

Cut argument, other direction. A matching of H(m,n1+n2) maps injectively to (set C of the m horizontal edges
crossing the cut between columns n1 and n1+1 that it uses, its restriction to the bottom patch, its
restriction to the top patch), so M(m,n1+n2) <= 2^m M(m,n1) M(m,n2), i.e.
a(m,n1+n2) <= a(m,n1)+a(m,n2) + m ln 2. Hence the strip limit ln rho_m = lim_n a(m,n)/n exists and satisfies
ln rho_m <= (a(m,n) + m ln 2)/n for every n (one-dimensional Fekete with additive error). Similarly, cutting
between rows m1 and m1+1 crosses at most (n+1)/2 vertical edges, so
a(m1+m2,n) <= a(m1,n)+a(m2,n) + ((n+1)/2) ln 2; dividing by n and letting n -> infinity, e_m := ln rho_m +
(ln 2)/2 is subadditive in m, so by Fekete h_hc = lim (ln rho_m)/m <= (ln rho_m + (ln 2)/2)/m for every m.
Combining the two displays:

    h_hc <= a(m,n)/(m n) + ln 2 * (1/n + 1/(2m)).

## Rigorous logarithm of a huge integer

All endpoint arithmetic is exact (integers and fractions.Fraction; no floats). Write ln X = k ln 2 + ln z
with k = bit_length(X)-1 and z = X/2^k in [1,2). Then ln z = 2 artanh(y) with y = (X-2^k)/(X+2^k) < 1/3;
the series 2 sum y^(2j+1)/(2j+1) has positive terms and its tail is at most
2 y^(2J+3)/((2J+3)(1-y^2)) <= 2 (1/3)^(2J+3)/((2J+3)(8/9)). The partial sum is evaluated exactly as one
big rational (common denominator), and ln 2 = 2 artanh(1/3) is enclosed the same way. With J = 120 (resp.
300 for ln 2) the total error is far below 10^-40, negligible against the 10^-12 rounding of the printed
endpoints: lo is the 12-decimal floor of the certified lower bound, hi the 12-decimal ceil of the certified
upper bound.

## Files

run.py (this computation, Python 3.12 standard library only, about one minute), claim.json
({"interval": ["0.573580245418", "0.598249546116"]}), README.md (this text).

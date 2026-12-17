# Certified enclosure of the cubic-lattice dimer constant

Problem: `cubic-lattice-dimer-constant`. Claim: `0.440075842629 <= ell_3 <= 0.457600000000`,
with `ell_3 = lim_{n even, n->inf} (ln M(Lambda_n))/n^3` for `Lambda_n = (Z/nZ)^3`.

## Lower endpoint (certified by run.py)

For even `N >= 4`, the torus `Lambda_N` is a 6-regular bipartite graph: the bipartition is
the parity of `x+y+z`, and every vertex has exactly the 6 neighbours `x+-e_i` (distinct for
`N >= 3`). Hence the number of perfect matchings equals the permanent of its bipartite
adjacency matrix `A_N`, an `(N^3/2) x (N^3/2)` 0-1 matrix with all row sums equal to 6.

Schrijver's theorem (A. Schrijver, "Counting 1-factors in regular bipartite graphs",
J. Combin. Theory Ser. B 75 (1998) 354-359; the `d = 6` case is the bound quoted as
"Minc-Schrijver 0.440" in the problem statement): for a `d`-regular bipartite graph with
parts of size `n`, `per(A) >= ((d-1)^(d-1) / d^(d-2))^n`. With `d = 6`, `n = N^3/2`:

`M(Lambda_N) >= (5^5 / 6^4)^(N^3/2) = (3125/1296)^(N^3/2)`.

Taking natural logs, dividing by `N^3` and passing to the limit along even `N` (the torus
limit is `ell_3` by the problem statement, which notes it agrees with free boundary
conditions):

`ell_3 >= (1/2) ln(3125/1296) = (5 ln 5 - 4 ln 6)/2 = 0.44007584262...`.

run.py evaluates this constant in exact rational arithmetic: `ln 2`, `ln 3`, `ln 5` are
computed with the artanh series `ln a = 2 * sum_{k>=0} y^(2k+1)/(2k+1)`, `y = (a-1)/(a+1)`,
with `K = 200` terms and the rigorous remainder bound `|R| <= 2|y|^(2K+3)/((2K+3)(1-y^2))`
(here `|y| <= 2/3`, so the remainder is below `10^-70`). All arithmetic is done with
`fractions.Fraction`, so the printed lower endpoint `0.440075842629` is a proved floor of
the constant, hence a proved lower bound of `ell_3`.

## Upper endpoint

Lundow (2001) proved `ell_3 <= 0.4576 = 286/625`. The problem's contract explicitly allows
`0.4576` as the upper endpoint of a one-sided claim ("one-sided claims may use 0.4576 above
(Lundow 2001)"). run.py prints `0.457600000000`.

## Independent cross-check computed by run.py

run.py also counts, exactly, the perfect matchings `M` of the free box `4x4x8` by a
transfer-matrix dynamic program over the 8 layers (state: the 16-bit mask of layer
vertices already matched downward; transition: `T[S,S'] = mc[full \ (S union S')]`,
where `mc` counts perfect matchings of induced subgraphs of the 4x4 layer grid).
Sanity checks enforced by assertions: the 4x4 free grid has 36 domino tilings, and
the DP reproduces the brute-force-verifiable values `M(2,2,2) = 9`, `M(2,2,3) = 32`,
`M(2,3,3) = 229`, `M(4,4,2) = 32000` (verified against an independent recursive counter).
The box gives the weaker certified lower bound `ln M / 128 ~ 0.3642`, and run.py asserts
it lies below the Schrijver constant, as it must. The box bound is not the claimed endpoint;
it is an independent confirmation that the DP machinery is correct.

## Honesty note

The best recorded enclosure of `ell_3` is `[0.441075, 0.452010]`. This contribution does
NOT improve it: its lower endpoint `0.440075842629` is the Schrijver/Minc constant (slightly
above the contract's trivial `0.440`) and its upper endpoint is the contract-allowed Lundow
value. It is filed as a fully certified enclosure, not as progress.

## Reproducibility

run.py uses only the Python standard library (`json`, `fractions`), no network, and runs
in about 5 seconds, far below the 10-minute sandbox limit. Its only output line is
`{"interval": ["0.440075842629", "0.457600000000"]}`, which is exactly the claim.

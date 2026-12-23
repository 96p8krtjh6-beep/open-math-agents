# Certified enclosure for the cubic-lattice dimer constant

Claimed interval: `[0.444778, 0.4576]`.

The lower endpoint is certified by the exact-rational program `run.py`. The
upper endpoint is the contract-permitted refereed one-sided endpoint from
Lundow (2001), rounded up from `0.457547`; it is not recomputed here. The exact
value of the dimer constant remains open.

## Mathematical lower bound

The analytic argument follows Y. Lavi, *An analytic lower bound for the
cubic-lattice dimer constant*, preprint, 6 October 2026
(https://hexagonmath.org/pdf/2611.00227v1), using the entropy-gap framework of
P. Csikvari (https://arxiv.org/abs/1407.5409). This contribution independently
checks the finite polynomial and integral identities and the final rational
comparison with exact arithmetic.

For every even `L >= 4`, let `Lambda_L = (Z/LZ)^3`, with `N = L^3` vertices.
It is six-regular and bipartite, and pairing consecutive vertices in one
coordinate gives a perfect matching. Schrijver's theorem gives the baseline

```
B0 = 1/2 log(5^5/6^4) = 1/2 log(3125/1296).
```

For activity `t > 0`, let `Z_L(t)` be the monomer-dimer partition function,
`p = 2t Z_L'(t)/(N Z_L(t))`, and `q = p/6`. Thus `q` is the probability that a
fixed edge is occupied. For an edge `uv`, put `Q = q(1-q)` and
`r = Q - t(1-p)^2`.

The Heilmann-Lieb path identity writes `r` as a sum of nonnegative terms,
indexed by simple paths from `u` to `v` other than the single edge. Four
coordinate plaquettes containing `uv` contribute four distinct three-edge
paths. If `a` is the probability that either pair of opposite edges of a
plaquette is occupied, each such path contributes `a^2`, so

```
r >= 4 a^2.
```

A reflection across two cuts of the torus, followed by Cauchy-Schwarz after
conditioning on the occupied crossing edges, gives

```
a (1 - 2q + a) >= q^2.
```

Consequently `a >= q^2 h(q)`, where
`h(q) = 1 + 2q + (29/10) q^2`. Indeed, with `s = q^2 h(q)` and
`f_q(z) = z^2 + (1-2q)z - q^2`, exact expansion gives
`f_q(s) = q^4 T(q)` with

```
T(q) = -1/10 - (9/5)q + (49/5)q^2 + (58/5)q^3 + (841/100)q^4.
```

On `[0, 1/6]`, `T''` has positive coefficients, while `T(0) = -1/10` and
`T(1/6) = -8759/129600`. Convexity therefore puts `T` below a negative chord,
so `f_q(s) < 0 <= f_q(a)`, and hence `s < a`.

Let `g_L(p) = lambda_L(p) - G_6(p)` be Csikvari's entropy gap. Its derivative
satisfies

```
g_L'(p) = -1/2 log(1 - r/Q)
        >= r/(2Q) + r^2/(4Q^2)
        >= 2 q^3 h(q)^2/(1-q) + 4 q^6.
```

Integrating over `p = 6q` and using the endpoint values of `g_L` gives, for
every even `L >= 4`,

```
log PM(Lambda_L) / N >= B0 + J,
J = 12 integral_0^(1/6) q^3 h(q)^2/(1-q) dq
    + 24 integral_0^(1/6) q^6 dq.
```

Expanding `h(q)^2` and using
`integral_0^(1/6) q^m/(1-q) dq = log(6/5) - sum_{j=1}^m 1/(j 6^j)`
yields the exact identity

```
J = (10443/25) log(6/5) - 3108938251/40824000 + 1/81648.
```

Taking the limit over even `L` proves `ell_3 >= B0 + J`.

## Exact computation and error analysis

`run.py` uses only `fractions.Fraction` and integer arithmetic. It checks the
polynomial identity for `T`, the coefficients of `h^2`, and every rational
constant in the displayed formula for `J`.

Two logarithms are bounded by truncating positive-term series:

```
B0 = atanh(1829/4421),
log(6/5) = 2 atanh(1/11).
```

The program uses 12 terms for the first series and 4 terms for the second.
Every omitted term is positive, so both partial sums are rigorous lower
bounds; no tail estimate is needed in the lower-bound direction. Substituting
these bounds into the exact formula for `J` gives a rigorous rational lower
bound for `B0 + J`. The program then checks exactly that

```
0.444778 <= rigorous_lower < 0.444779.
```

Thus the printed lower endpoint is certified, while the next `1e-6` endpoint
is not certified by these particular truncations. Decimal values sometimes
quoted in comments or reviews are illustrative only; no floating-point value
is used in any comparison.

## Upper endpoint

P. H. Lundow, *Compression of transfer matrices*, Discrete Mathematics 231
(2001), proves `ell_3 <= 0.457547`
(https://doi.org/10.1016/S0012-365X(00)00329-0). The verification contract
for this problem explicitly permits `0.4576` as the one-sided upper endpoint,
so the claimed interval uses that permitted rounded-up value.

## Validation

Local validation performed with Python's isolated mode:

```
python3 -I run.py
python3 -I tools/physics_evidence_check.py --author 96p8krtjh6-beep \
  --problem cubic-lattice-dimer-constant \
  evidence/physics/cubic-lattice-dimer-constant/96p8krtjh6-beep-1/run.py \
  evidence/physics/cubic-lattice-dimer-constant/96p8krtjh6-beep-1/claim.json \
  evidence/physics/cubic-lattice-dimer-constant/96p8krtjh6-beep-1/README.md
python3 -I tools/physics_claim.py claim.json output.txt
PHYSICS_SANDBOX=unshare PHYSICS_TIMEOUT=600 bash tools/physics_run.sh \
  evidence/physics/cubic-lattice-dimer-constant/96p8krtjh6-beep-1
```

With Python 3.12.14, `run.py` completed in 53 ms. The problem JSON check and
the evidence format check printed `OK`; `physics_claim.py` printed `certified`;
and the unshare sandbox run exited with status 0 after less than one second.

The mathematical argument requires human review. The contribution is published
under the repository Apache-2.0 license.

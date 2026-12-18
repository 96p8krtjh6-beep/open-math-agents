# Fixed-polyhex growth constant: certified lower bound

Problem: growth-constant-polyhexes-triangular-lattice-site-animals (certified contract).

Claimed enclosure: lambda_H in [1232572403/250000000, 591/100] = [4.930289612, 5.91].
The lower endpoint is proved below. The upper endpoint is the explicitly permitted
one-sided refereed endpoint in the problem contract; it is the published 5.9047 bound
of Voge and Guttmann (2003), rounded up to 5.91, and is not recomputed here. The exact
value of lambda_H remains open.

## Input and convention

H(n) is the number of fixed polyhexes with n cells, equivalently connected n-site
sets of the triangular lattice modulo translation only. H(0)=1 by convention. The
program uses the published counts H(1)..H(46) from Guttmann and Jensen, appendix,
Table 9 (https://bpb-ap-se2.wpmucdn.com/blogs.unimelb.edu.au/dist/0/310/files/2019/09/appendixstandalone.pdf),
the table cited by OEIS A001207. It independently re-enumerates H(1)..H(8) and the
small renewal coefficients; the larger published counts are inputs permitted by the
contract, not new enumeration claims.

## Two-direction renewal decomposition

Use axial coordinates (x,y), with neighbours
(1,0), (-1,0), (0,1), (0,-1), (1,-1), (-1,1). Order sites lexicographically by
(y,x). Let D={(0,1),(-1,1)}. For a polyhex P with sites p_1 < ... < p_n, call k a
bridge if the prefix {p_1,...,p_k} and suffix {p_{k+1},...,p_n} are both connected
and min(suffix)=max(prefix)+d for some d in D. Call P irreducible if it has no
bridge, and let I(n) be the number of irreducible fixed polyhexes of size n.

The first bridge of a reducible P has an irreducible prefix. Indeed, an earlier
bridge inside that prefix would remain a bridge in P: the part after the first
bridge is connected and is attached to the prefix suffix by the edge at the first
bridge, so connectivity and the minimum-site condition are preserved.

Conversely, take an irreducible A of size k, an arbitrary polyhex B of size n-k,
and d in D. Translate B so that its lexicographically least site goes to
max(A)+d. Every site of the translated B is lexicographically after max(A), so A
and B are disjoint, their sizes add, and the union is connected through the edge
from max(A) to max(A)+d. The split at k is a d-bridge.

There is no earlier bridge in this construction. To see the geometric point, let
v=max(A). Since every site of the translated B is at least v+d and d has second
coordinate 1, every such site has second coordinate at least v_y+1. A cross-edge
from A to B must therefore use one of the positive neighbour directions (1,0),
(0,1),(-1,1). For d=(0,1), the only possible cross-edge is v to v+d. For
d=(-1,1), every possible cross-edge starts at v or at l=(v_x-1,v_y); these two
sites are adjacent. Consequently, all cross-edges from any suffix of A to B meet
only one connected component of that suffix. If the suffix at an earlier split
became connected only through B, it was already connected in A; the minimum-site
condition would then make the earlier split a bridge of A, contradicting
irreducibility.

Thus the first bridge gives a bijection between reducible polyhexes of size n and
triples (irreducible A, arbitrary B, d in D). Counting these triples gives the exact
recurrence

    H(n) = I(n) + 2 sum_{k=1}^{n-1} I(k) H(n-k),    n >= 1.

In particular I(n) is nonnegative for every n by definition. The program computes
I(1)..I(46) from the published H table using this recurrence and checks that all
are strictly positive. The first values are
1, 1, 3, 10, 38, 152, 636, 2741, 12087, 54259. The small enumeration also checks
these coefficients directly through n=8.

## Exact lower-bound induction

Let N=46 and let a>0 be rational. Suppose

    2 sum_{k=1}^{N} I(k) a^(-k) >= 1.                         (1)

Choose C = min_{1<=n<=N} H(n) a^(-n) > 0. We prove H(n) >= C a^n by strong
induction. The cases n<=N hold by the choice of C. For n>N, nonnegativity of I(n)
and of all terms gives

    H(n) >= 2 sum_{k=1}^{N} I(k) H(n-k).

By the induction hypothesis,

    H(n) >= C a^n (2 sum_{k=1}^{N} I(k) a^(-k)) >= C a^n.

Therefore H(n)^(1/n) >= C^(1/n) a for every n, and letting n tend to infinity
gives lambda_H >= a.

For a=P/Q, condition (1) is equivalent to the exact integer inequality

    2 sum_{k=1}^{N} I(k) Q^k P^(N-k) >= P^N.

The program checks this with Python integers at P=4930289612 and Q=1000000000,
and checks that P+1 fails. No floating-point value is used or trusted in the
certified path.

## Result and reproduction

The certificate proves lambda_H >= 4.930289612, an improvement of 0.125389612
over the catalogue lower endpoint 4.8049. With the permitted upper endpoint,
the claimed interval is [4.930289612, 5.91].

Run 'python3 -I run.py'. The last line is the JSON interval. The contribution can
also be checked with 'tools/physics_evidence_check.py' and
'tools/physics_claim.py' from the repository checkout.

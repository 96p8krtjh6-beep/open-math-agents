#!/usr/bin/env python3
"""Certified lower bound for the fixed-polyhex growth constant.

The program uses only exact integer and rational arithmetic. It checks the
published counts H(1)..H(46), computes the two-direction renewal coefficients,
re-enumerates small animals as a convention check, and verifies the final
integer inequality for lambda_H >= 4.930289612.
"""
import json
from fractions import Fraction

# H[0] = 1 is the empty set; H[n] for n >= 1 is OEIS A001207(n).
# Source: Guttmann and Jensen, appendix, Table 9, through n = 46.
H = [
    1,
    1, 3, 11, 44, 186, 814, 3652, 16689, 77359, 362671,
    1716033, 8182213, 39267086, 189492795, 918837374, 4474080844,
    21866153748, 107217298977, 527266673134, 2599804551168,
    12849503756579, 63646233127758, 315876691291677, 1570540515980274,
    7821755377244303, 39014584984477092, 194880246951838595,
    974725768600891269, 4881251640514912341, 24472502362094874818,
    122826412768568196148, 617080993446201431307, 3103152024451536273288,
    15618892303340118758816, 78679501136505611375745,
    396658618080234793950206, 2001232317628022658203349,
    10103836183314489605735070, 51046672861235124190631667,
    258063337786459258279344114, 1305417245856690662912152269,
    6607298985024639624903163419, 33460963467529713458350419245,
    169543788582768431534598929547, 859496482176765849253640160036,
    4359288232974777294574313228655,
]
N = 46
DIRECTIONS = ((0, 1), (-1, 1))
NEIGHBOURS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))


def renewal_coefficients():
    """Return I(1)..I(N), where H(n)=I(n)+2 sum I(k)H(n-k)."""
    irr = [0] * (N + 1)
    for n in range(1, N + 1):
        irr[n] = H[n] - 2 * sum(irr[k] * H[n - k] for k in range(1, n))
        if irr[n] <= 0:
            raise AssertionError("non-positive renewal coefficient at n=%d" % n)
    for n in range(1, N + 1):
        if H[n] != irr[n] + 2 * sum(irr[k] * H[n - k] for k in range(1, n)):
            raise AssertionError("renewal recurrence failed at n=%d" % n)
    return irr


def lex_key(p):
    return (p[1], p[0])


def normalize(cells):
    """Translate the lexicographically least site to (0,0)."""
    x0, y0 = min(cells, key=lex_key)
    return tuple(sorted(((x - x0, y - y0) for x, y in cells), key=lex_key))


def connected(cells):
    remaining = set(cells)
    if not remaining:
        return False
    first = next(iter(remaining))
    stack = [first]
    seen = {first}
    while stack:
        x, y = stack.pop()
        for dx, dy in NEIGHBOURS:
            q = (x + dx, y + dy)
            if q in remaining and q not in seen:
                seen.add(q)
                stack.append(q)
    return len(seen) == len(remaining)


def bridges(cells):
    """Return all (k,d) two-direction bridges of a small animal."""
    ordered = tuple(sorted(cells, key=lex_key))
    answer = []
    for k in range(1, len(ordered)):
        prefix = ordered[:k]
        suffix = ordered[k:]
        if not connected(prefix) or not connected(suffix):
            continue
        v = max(prefix, key=lex_key)
        w = min(suffix, key=lex_key)
        for d in DIRECTIONS:
            if w == (v[0] + d[0], v[1] + d[1]):
                answer.append((k, d))
    return answer


def small_enumeration_check(irr):
    """Independently check H(1..8) and I(1..8) by enumeration."""
    level = {normalize({(0, 0)})}
    if len(level) != H[1] or sum(not bridges(a) for a in level) != irr[1]:
        raise AssertionError("size-one convention check failed")
    for n in range(2, 9):
        grown = set()
        for animal in level:
            occupied = set(animal)
            for x, y in animal:
                for dx, dy in NEIGHBOURS:
                    q = (x + dx, y + dy)
                    if q not in occupied:
                        grown.add(normalize(occupied | {q}))
        level = grown
        if len(level) != H[n]:
            raise AssertionError("H(%d) enumeration mismatch" % n)
        actual_irr = sum(not bridges(animal) for animal in level)
        if actual_irr != irr[n]:
            raise AssertionError("I(%d) enumeration mismatch" % n)


def certificate_passes(irr, p, q):
    """Exact test of 2 sum_{k=1}^N I(k) (q/p)^k >= 1."""
    lhs = 2 * sum(irr[k] * q**k * p**(N - k) for k in range(1, N + 1))
    return lhs >= p**N


def main():
    irr = renewal_coefficients()
    small_enumeration_check(irr)

    # Candidate a = P/Q = 4.930289612. The next nine-decimal candidate fails.
    P, Q = 4930289612, 1000000000
    if not certificate_passes(irr, P, Q):
        raise AssertionError("the claimed lower-bound certificate failed")
    if certificate_passes(irr, P + 1, Q):
        raise AssertionError("the next nine-decimal candidate unexpectedly passes")

    lower = Fraction(P, Q)
    # The problem contract explicitly permits this refereed one-sided endpoint.
    upper = Fraction(591, 100)
    if not (Fraction(48049, 10000) < lower < upper):
        raise AssertionError("interval does not meet the required enclosure")

    print("renewal coefficients I(1..10):", irr[1:11])
    print("small enumeration through n=8: OK")
    print("exact certificate at 4.930289612: OK")
    print("exact certificate at 4.930289613: refused")
    print(json.dumps({"interval": [str(lower), str(upper)]}))


if __name__ == "__main__":
    main()

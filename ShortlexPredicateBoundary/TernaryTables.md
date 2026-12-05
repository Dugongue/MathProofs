# Classification of all 256 ternary truth tables

**Theorem.** Fix one Boolean truth table f on three ordered, distinct raw positions. Use only tests of this table, with at most two reads per position and logspace-uniform wiring. For **176** choices of f every family has polynomial-time shortlex canonization. For each of the other **80** choices there is a fixed family with an FP-with-NP-oracle complete shortlex function and a P-with-NP-oracle complete indexed bit, under polynomial-time metric and many-one reductions respectively. All hard fibers used in the reductions have one length, and the reduction supplies a word in that fiber. This is a single-table classification. The separate symmetric theorem covers mixed symmetric libraries.

Encode a relation by an eight-bit integer, with bit x+2y+4z indicating that (x,y,z) is allowed. Up to permutations of the input positions, flips of individual input bits, and complement of the output, the hard tables have just three representatives.

| Mask | Meaning of the target-one relation | Number of tables |
|---|---|---:|
| 0x18 | Exactly two antipodal tuples | 8 |
| 0x19 | x=y and x,z are not both one | 48 |
| 0x1e | z is NOR(x,y) | 24 |

The following constructions justify the use of input sign changes in these three hard cases. The model itself supplies an arbitrary f on its specified coordinates without free literal negations.

## Two sufficient polynomial-time algorithms

Consider both output fibers of f as relations. Test first whether both are closed under the same one of coordinatewise AND, OR, ternary majority or ternary xor. These are the Horn, dual-Horn, bijunctive and affine cases. Unary prefix pins are preserved by all four operations. Schaefer's algorithms decide the requisite feasibility queries in polynomial time, giving shortlex by greedy prefix recovery. [Schaefer](https://doi.org/10.1145/800133.804350)

The second test asks whether both relations are delta-matroids. In bit notation, for any u,v in a relation and any coordinate i on which they differ, either flipping i in u stays in the relation or also flipping some other differing coordinate j does so. Empty relations can be rejected whenever required. For arity at most three every delta-matroid is efficiently coverable in the sense of Kazda, Kolmogorov and Rolínek. For a feasible tuple u choose the subrelation of all feasible tuples of its parity as its cover. Any two distinct tuples in this cover differ at exactly two positions. Flipping those two takes one to the other, proving the even exchange axiom. Every tuple reachable from u by even-neighbor steps has its parity, and the cover introduces no tuple outside the original relation. These are precisely the remaining two conditions on the cover. All covers have constant size. [Kazda, Kolmogorov and Rolínek, Definitions 9–10 and Theorem 11](https://arxiv.org/pdf/1602.03124)

At a candidate length substitute any required prefix into the affected relations. Fixing a coordinate preserves exchange: two remaining feasible tuples have the fixed bit in common, so every exchange stays on the remaining coordinates. Skip satisfied nullary constraints. Complete a once-read variable with an unconstrained unary factor and drop unused positions. The result is a Boolean edge CSP to which the cited polynomial-time algorithm applies. This gives the second shortlex algorithm. The finite certificate below checks that the union of these two tests covers exactly 176 tables.

## Realizing pins and signs

An isolated encoding length is arranged by the strictly increasing output-count padding in the [symmetric classification](README.md). Put all desired fresh zero coordinates first and supply a representative having this entire prefix zero. The shortlex word has the same prefix. For a nonconstant, possibly nonsymmetric table, take an inclusion-minimal set U of positions such that changing precisely U from the all-zero tuple changes f. On a test with zeros outside U the changed output forces every input in U to one, because each proper subset gives the original output. This supplies as many private one ports as required at a cost of one read per port. Fixing all but a sensitive coordinate also gives a test that exposes a data bit, possibly complemented. Thus data can be pinned to an instance-dependent value through the output label. Each pin or sign gadget uses fresh variables and the displayed read budget.

For 0x19 the face z=0 is binary equality. For 0x1e the face y=0 is binary disequality on x,z. Every signed, permuted, or output-complemented version therefore has a face that is a parity table, and selecting one of its two outputs enforces disequality. Insert a private disequality link whenever an occurrence needs its sign flipped. This leaves one external read at each end of the link. For the antipodal relation 0x18, project its two tuples onto two coordinates having unlike signs in either tuple to obtain disequality, with a private third position. If there are no unlike signs the relation is already all-equal. Hence every variant yields ternary equality and its not-all-equal complement using signed local ports, including the case where equality is available directly. The [NAE proof](NotAllEqual.md) gives hardness for this orbit. Constant-size witness extensions for any fixed local gadget can be found by enumerating its internal assignments.

## The 48-table orbit

Let R be 0x19. Write a triangle with three internal bits i,j,k and external ports x,y,z. Place relations with masks 0x19 on (x,i,j), 0x46 on (y,j,k), and 0x64 on (z,k,i). All three masks are signed permutations of R. Existentially eliminating i,j,k yields exactly 0x81, the all-equal relation on the three external ports. The eight-row calculation is included in the certificate. Each external port is read once inside the triangle. Thus equality trees supply arbitrary logical fanout at physical read two.

Write C(x,y,z) for the output complement of R. Then C(x,y,1) is the binary clause x OR y. The ternary clause a OR b OR c is equivalent to the existence of u,v satisfying
\[
 C(a,u,1)\;\land\; C(b,v,1)\;\land\; C(u,v,c).
\]
If c=1, choose u=v=1. If c=0, the last condition requires u and v to differ, which is possible for the first two clauses exactly when a or b holds. Signed clauses and fanout now implement any bounded-fan-in verifier using its ordinary gate CNF and the ordered witness construction. Data values are exposed as above. This proves both completeness claims for this orbit.

## The 24-table orbit

Here the available signed checks express OR and AND gate equations as well as NOR. A read-two formula tree alone does not allow repeated readings of its logical input. The following cyclic constraints allow one Boolean choice to serve arbitrarily many *literal occurrences*. Build a cycle of state positions s_i for each logical variable, with one new permission bit y_i for each occurrence. For a positive occurrence impose
\[
 s_{i+1}=s_i\lor y_i .
\]
For a negative occurrence impose
\[
 s_i=s_{i+1}\land\neg y_i .
\]
Both impose s_i≤s_{i+1}, hence around a cycle all states have one value s. In the positive case y_i may be 1 exactly when s=1, and in the negative case y_i may be 1 exactly when s=0. In both cases y_i may independently be zero. Consecutive state positions are distinct physical variables. Use a fixed list containing ample occurrences for each variable, or give a short cycle extra unused ports. Each state has two reads and each permission has one read left. With signs implemented by private links, a state is retained at its raw coordinate and all incident tests see the required logical values.

For each n use a fixed template containing all signed ordered three-literal clauses on n variables, including repetitions. Join the three permission bits of each clause by a two-gate OR tree and expose its output in the label. Set the desired output to 1 for clauses present in the formula and 0 otherwise. Absent clauses set all three permissions to zero. Every active clause has a permission equal to one only at a true literal. Conversely any satisfying assignment extends by selecting one of its true literals in each active clause. Each occurrence has its own permission. The construction has polynomial size, and triples, signs, neighboring state positions and tree edges are enumerable in logspace. Put one designated state of each variable first after the prefix-zero coordinates, in the desired priority order, before all other raw positions. The representative now projects to the least satisfying assignment in exactly that order.

To reduce a deterministic NP-oracle computation, use its certified-transcript CNF as in the main proof. This ordered CNF has a polynomial-time computable satisfying assignment obtained by claiming no for every query, computing that simulated outcome, and filling the deterministic gate variables. Convert bounded gate constraints to clauses of size at most three, repeat literals in shorter clauses, and put the designated transcript and result variables ahead of auxiliary variables. Encode yes as priority value zero. The known satisfying assignment provides genuine state, permission, wire and pin values for the raw input. Lex minimization recovers the true transcript and the desired result. Polynomial padding separates encoding lengths. This proves the two hardness claims for the final orbit.

## Reproducible finite verification

The code enumerates definitions on the entire three-dimensional Boolean cube. It also checks the two gadget calculations in the 48-table orbit. The reductions and resource bounds are established by the arguments above.

```python
from itertools import permutations, product
from collections import Counter

rows = range(8)
coordinates = (1, 2, 4)
def is_delta(relation):
    for x, y in product(relation, repeat=2):
        diff = [i for i in coordinates if (x ^ y) & i]
        for i in diff:
            if x ^ i in relation:
                continue
            if not any(x ^ i ^ j in relation for j in diff if j != i):
                return False
    return True

operations = (lambda x,y,z: x & y, lambda x,y,z: x | y,
              lambda x,y,z: (x & y) | (x & z) | (y & z), lambda x,y,z: x ^ y ^ z)
def easy_tests(mask):
    pair = [{x for x in rows if ((mask >> x) & 1) == b} for b in (0,1)]
    schaefer = any(all(op(*args) in rel for rel in pair
                       for args in product(rel, repeat=3)) for op in operations)
    return all(is_delta(rel) for rel in pair), schaefer

def orbit(mask, allow_output_flip=True):
    answers = set()
    for p in permutations(range(3)):
        for sign in rows:
            def old(x):
                return sign ^ sum(((x >> p[i]) & 1) << i for i in range(3))
            m = sum(((mask >> old(x)) & 1) << x for x in rows)
            answers.add(m)
            if allow_output_flip:
                answers.add(255 ^ m)
    return answers

def test(mask, x, y, z):
    return (mask >> (x + 2*y + 4*z)) & 1

def triangle(first, second, third):
    def feasible(x, y, z):
        return any(test(first,x,i,j) and test(second,y,j,k) and test(third,z,k,i)
                   for i,j,k in product((0,1), repeat=3))
    return sum(1 << x for x in rows if feasible(x&1,(x>>1)&1,(x>>2)&1))

hard = {m for m in range(256) if not any(easy_tests(m))}
orbits = [orbit(t) for t in (0x18,0x19,0x1e)]
assert hard == set.union(*orbits) and [len(o) for o in orbits] == [8,48,24]
assert {0x19,0x46,0x64} <= orbit(0x19, False)
assert triangle(0x19,0x46,0x64) == 0x81
for x,y,z in product((0,1),repeat=3):
    assert test(0x19,x,y,z) == ((x == y) and not (x and z))
    assert test(0x1e,x,y,z) == (z == (not (x or y)))
    c = lambda u,v,w: not test(0x19,u,v,w)
    assert bool(x or y or z) == any(c(x,u,1) and c(y,v,1) and c(u,v,z)
                                    for u,v in product((0,1),repeat=2))
print("Tractable:",256-len(hard),"hard:",len(hard),"orbit sizes:",[len(o) for o in orbits])
```

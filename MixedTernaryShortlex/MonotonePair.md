# Two monotone maps with easy separate canonizers and hard joint shortlex

Define the monotone ternary tables
\[
 O(a,b,c)=a\lor b\lor c,\qquad A(x,y,z)=x\land(y\lor z).
\]
An output of either map is the list of its predicate values and any constant metadata. A family is logspace uniform if a deterministic logspace transducer, given the raw input length in unary, specifies the output predicates and their ordered scopes. The scopes below consist of three distinct raw positions. Within each map, every raw position occurs in at most one nonconstant predicate. The joint map returns the pair of outputs, so its fibers are the intersections of the two individual fibers.

**Theorem.** There are two fixed logspace-uniform families, one using only \(O\) and one using only \(A\) as nonconstant tables, with the following properties.

- The individual shortlex functions are computable by deterministic logspace transducers.
- The joint shortlex function is complete for \(\mathsf{FP}^{\mathsf{NP}}\) under polynomial-time metric reductions. Its indexed canonical bit is \(\mathsf{P}^{\mathsf{NP}}\)-complete under polynomial-time many-one reductions. The reductions supply an actual word in the desired fiber, and every fiber has one length.
- Every logspace-uniform pair with these same tables and separate read-one bounds admits a polynomial-time ordinary canonizer. This also holds when fibers cross lengths. At a specified length a deterministic matching algorithm decides feasibility and constructs a word for any prescribed pair of targets.

For the first assertion, scan the candidate lengths up to the input length. At each candidate, check the constant outputs and independently choose the least local row of each triple giving its target value. Order each row by the triple's original raw positions and set unused bits to zero. The triples are disjoint within the individual map. Combining their local minima gives the least word at that length, since the first global disagreement with a competitor belongs to one triple or one unused bit. A transducer can test an individual component or recover one output bit by recomputing the wiring and label with logarithmic-size index counters. It first finds the least feasible length, then prints its word.

## Using the two tables together

During the hardness construction, a zero port is a fresh raw position used only in its designated \(O\) predicate. Put every zero port before all other positions in the physical order. The reduction supplies all of them as zero. Since the fiber is length-preserving and this all-zero prefix has an extension, shortlex retains it. The equalities below use these values only after the prefix has been fixed.

For a logical variable \(v\), take two distinct root bits \(p_v,n_v\) and impose \(O(p_v,n_v,0)=1\). Interpret \(v=1-p_v\). A root equal to one will prohibit its corresponding literal from being used by any clause. The root \(p_v\) is for the positive literal and \(n_v\) is for the negative one. Thus the interpretation makes a positive literal true whenever \(p_v=0\), and makes a negative literal true whenever \(n_v=0\), because the root condition then forces \(p_v=1\).

To distribute a root, use \(A(x,y,z)=0\), where \(x\) is the incoming bit and \(y,z\) are fresh child bits. If \(x=1\), both child bits must be zero. To continue from a child bit \(y\), use a fresh incoming bit \(t\) with \(O(y,t,0)=1\). A zero child forces \(t=1\), so the prohibition propagates. A sign with \(r\ge1\) occurrences can use a chain of \(r\) such forks. At each fork one child is the occurrence leaf, and the other continues through an \(O\) lift except at the last fork, where it is unused. A sign with no occurrence needs no fork. Each occurrence receives a distinct leaf.

If a root is one, all its occurrence leaves are zero by induction. If a root is zero, it is possible to make every occurrence leaf one by setting all its incoming bits zero and both its child bits one at every fork. In fact the assignment that makes each fork's inputs complementary in this way realizes the ordinary truth value of each literal when \(p_v=1-v\) and \(n_v=v\). No equality of copies must be imposed at a fork. It suffices that a prohibited leaf cannot be one and that a true leaf can be one.

A clause of at most three literals uses \(O=1\) on its occurrence leaves, with fresh zero ports filling any missing positions. Every satisfied \(O\) clause then has a leaf equal to one and hence a true literal under the interpretation. Conversely every satisfying logical assignment extends to the raw clauses by the explicit choices above. This also handles repeated occurrences by giving them separate leaves. For a logical input bit \(v\) fixed to data \(d\), give it one extra leaf of each sign. On the positive leaf prescribe \(O(\text{leaf},0,0)=d\) and on the negative leaf prescribe \(O(\text{leaf},0,0)=1-d\), with two private zeros at each test. If \(d=1\), the positive leaf forces \(v=1\). If \(d=0\), the negative leaf forces \(v=0\). The extension from a logical assignment realizes these outputs as well.

The root condition reads each root in one \(O\) test and its first fork reads it in one \(A\) test. An intermediate child is read by its \(A\) fork and its \(O\) lift. The fresh incoming bit of the lift is read by that \(O\) test and the next \(A\) fork. An occurrence leaf is read by its fork and its one \(O\) clause or data test. A private zero is read only by its own \(O\) predicate. Hence the separate read bounds each hold, including for the data inputs and priority bits.

## Fixed wiring and completeness with a supplied representative

For each formula encoding length \(n\), fix a deterministic polynomial-time verifier of an encoded formula \(\phi\) given a certificate \(w\) of length \(n\), in declared assignment order. Reject malformed encodings. A padded time-by-tape-position simulation gives logspace-uniform polynomial-size bounded-fan-in circuits for this verifier. Add a logical selector \(s\), form the circuit for \(\neg s\lor V_n(\phi,w)\), and convert its gate equations and the required accepting output to clauses of width at most three. Gate and wire indices, clauses, literal occurrences and the sign chains can each be enumerated in logspace by counters. The Tseitin clauses enforce the actual deterministic gate values on any assigned inputs. The circuit, clauses and their wiring are fixed by \(n\), with the instance bits entering only through the prescribed data outputs.

Use a physical length \(N(n)=(n+2)^B\) for a fixed large enough \(B\). A logspace transducer given the physical length in unary can recover \(n\) by bounded enumeration and verify this equality. At designated lengths use the indicated wiring, with unused padding late in the order. At all lengths add a self-delimiting constant length tag to each map, and at other lengths use only the tag. Thus each fiber has a single length. Within a designated word put the zero ports first, then \(p_s\), then the roots \(p_{w_i}\) in the declared order, and then all remaining bits. Physical positions can be numbered in this order while the circuit topology and gate equations stay fixed.

On input \(\phi\), choose \(s=0\), choose any certificate, and evaluate all circuit gates. This is a satisfying logical assignment because the selector allows it. Use complementary roots, fill all sign chains as described above, and set zero ports and unused padding to zero. This constructs an actual word in the desired joint fiber in polynomial time. Its data labels encode \(\phi\) and its other predicate labels are the prescribed checks. The joint shortlex representative first retains the all-zero prefix, and then has \(p_s=0\) exactly when there is an accepting certificate. In that case its priority roots \(p_{w_i}\) are complements of the lexicographically greatest accepting certificate. If there is no witness, the selector distinguishes that outcome.

For the full functional hardness, a fixed deterministic polynomial-time SAT-oracle computation can be expressed by an ordered satisfiable CNF. Introduce its proposed oracle answer bits in order, a certificate for each declared yes, and bits for the final result. A polynomial-time verifier reruns the computation on the proposed answers, checks each claimed yes with its certificate, and checks the result bits. An all-no transcript always has an extension with its corresponding simulated result. Once a prefix of answers is correct, a false yes has no extension, and a true yes has one by taking the true remaining transcript. Therefore the lexicographically greatest allowed transcript is the actual transcript. Compile the verifier constraints to ordinary gate clauses with the transcript variables first, then the result bits, and the auxiliary variables later. The supplied-word reduction returns the true result from one joint shortlex answer. The selector and position of any declared result bit are computable from the source instance. This proves the metric hardness and the indexed-bit many-one hardness. For membership, an NP oracle tests whether a word of a candidate length extends a pinned prefix and matches both invariant outputs. Testing the lengths and greedily choosing the bits gives the claimed upper classes. [Krentel, *The complexity of optimization problems*](https://doi.org/10.1016/0022-0000(88)90039-6)

## Polynomial ordinary canonization by matching

Now allow any fixed wiring using the two tables with disjoint scopes **within** each map. Each nonconstant table uses three distinct positions. There are no additional nonconstant predicates. Given two arbitrary target lists and a candidate length, first check the list lengths and the constant outputs. Force all positions of each \(O=0\) constraint to zero.

At an \(A(x,y,z)=1\) constraint, reject if \(x\) was forced to zero or if both \(y,z\) were forced to zero. Otherwise set all its inputs that were not forced to zero to one. The \(A\) scopes are pairwise disjoint, and these choices can only help \(O=1\) constraints. A raw position with no \(A\) predicate can be set to one if it belongs to an \(O=1\) constraint. It belongs to no \(O=0\) constraint. This serves all \(O=1\) constraints with a position in one of these two categories.

Each remaining \(O=1\) constraint has exactly three slots, all linked to \(A=0\) constraints. None of those slots has already been fixed by an \(O=0\) constraint, since the \(O\) scopes are disjoint. Make a bipartite graph with these unsatisfied \(O=1\) constraints on the left and all \(A=0\) constraints on the right. A slot gives an edge to its \(A=0\) constraint. Each left vertex has three incident edges counting multiplicity, and each right vertex has at most three. For a set of left vertices the edge count gives three times its size as a lower bound on the total degree of its neighbors. Thus the number of neighbors is at least the size of the set. Hall's theorem gives a matching covering all left vertices. Parallel edges can be kept as choices of raw slots for the corresponding matched pair.

Find such a matching deterministically using the fixed index order. At each matched pair, set one of its matched raw slots to one. Set the other previously unassigned positions to zero. Every \(A=0\) constraint receives at most one one, which always has output zero for \(A(x,y,z)=x\land(y\lor z)\). Every remaining \(O=1\) constraint is served by its match. The initial rejections were necessary, so this is a polynomial-time feasibility test and witness construction for every prescribed target pair. The Hall argument is related to the matching proof for satisfiability of occurrence-three formulas. [Tovey, *A simplified NP-complete satisfiability problem*](https://doi.org/10.1016/0166-218X(84)90081-7)

For fixed-length fibers apply the construction at the input length. Without length tags, compute the two target lists from the input and search lengths up to its length for the first feasible one. The least feasible length belongs to the fiber and is within the bound given by every member of that fiber. The deterministic matching and slot choices are functions of the targets and the candidate length. The resulting ordinary representative therefore agrees on all members of every fiber. The algorithm does not depend on satisfying additional raw prefix pins. Those pins can remove slots from the matching argument and implement the shortlex constraints in the hard family.

## Why both essential arities are three

Adding binary tables to one individually tractable ternary table from the 176-table upper-bound classification cannot yield this hardness at total read two. In that classification a table is on the tractable side if its two fibers are both delta-matroids or share one of the Horn, dual-Horn, bijunctive and affine closures. For all 256 ternary tables, the union of those sufficient conditions equals the union of the delta-matroid and bijunctive conditions alone. A finite check appears below. Every binary relation is bijunctive, since each forbidden pair is one binary clause. Every binary relation is also a delta-matroid, since at most two positions differ between two feasible tuples and one can flip all differing positions. Hence adding any binary tables preserves an applicable tractable condition. Pins preserve both conditions. In the delta-matroid case of arity at most three, the parity slices give constant-size even delta-matroid covers, so edge-constraint feasibility is polynomial-time. In the bijunctive case the algorithm is 2-SAT. Applying either feasibility algorithm to successive pinned prefixes computes shortlex. The claim about minimal arities is for a pair drawn from the individually tractable tables and this total read bound. [Kazda, Kolmogorov, and Rolínek, *Even Delta-Matroids and the Complexity of Planar Boolean CSPs*](https://arxiv.org/abs/1602.03124)

```python
from itertools import product


def fibers(mask):
    return [{i for i in range(8) if (mask >> i) & 1 == b} for b in (0, 1)]


def delta(relation):
    for first, second in product(relation, repeat=2):
        differences = [i for i in (1, 2, 4) if (first ^ second) & i]
        for i in differences:
            if (first ^ i) not in relation and not any(
                (first ^ i ^ j) in relation for j in differences if j != i
            ):
                return False
    return True


def closed(relation, operation):
    return all(operation(*values) in relation for values in product(relation, repeat=3))


horn = lambda a, b, c: a & b
dual_horn = lambda a, b, c: a | b
majority = lambda a, b, c: (a & b) | (b & c) | (a & c)
affine = lambda a, b, c: a ^ b ^ c
count = 0
for mask in range(256):
    relations = fibers(mask)
    both_delta = all(delta(relation) for relation in relations)
    schaefer = any(
        all(closed(relation, operation) for relation in relations)
        for operation in (horn, dual_horn, majority, affine)
    )
    both_bijunctive = all(closed(relation, majority) for relation in relations)
    assert (both_delta or schaefer) == (both_delta or both_bijunctive)
    count += both_delta or both_bijunctive
assert count == 176
```

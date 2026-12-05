# Read-two shortlex canonization for mixed predicates of fixed arity

Let \(\mathcal F\) be a fixed finite library of Boolean predicates. Their arities are fixed, and each test uses distinct raw positions. A logspace-uniform family selects an ordered list of tests for each input length. Each position may appear in at most two tests. The fiber of a word consists of the words with the same output label. For each library predicate \(f\), let its two **output relations** be \(f^{-1}(0)\) and \(f^{-1}(1)\), and let \(\Gamma\) contain all of them.

**Theorem.** If \(\Gamma\) has a common polymorphism among coordinatewise AND, OR, ternary majority and ternary xor, every such family has a polynomial-time shortlex canonizer. The same holds if all relations in \(\Gamma\) are coverable delta-matroids. If neither a common polymorphism nor the condition that every relation is a delta-matroid holds, there is a fixed family whose shortlex function is \(\mathrm{FP}^{\mathrm{NP}}\)-complete under polynomial-time metric reductions and whose indexed shortlex bit is \(\mathrm P^{\mathrm{NP}}\)-complete under polynomial-time many-one reductions. In the hardness reductions a word in the target fiber is supplied, and its fiber lies in one input length.

**Through arity five, the two conditions of having a common polymorphism or having only delta-matroid output relations give the full polynomial-time side.** Every predicate with at most five inputs and two delta-matroid output relations has two coverable output relations. The finite certificate below treats the four- and five-input cases. This permits mixing predicates because each output relation is covered independently.

## Pins and two-terminal comparisons

Every gadget below is verified on a prefix of private zero coordinates. Put all those coordinates first and give the supplied representative that zero prefix. At the isolated encoding length every shortlex representative then keeps the prefix. To obtain fresh ones, choose any nonconstant library predicate and an inclusion-minimal set of coordinates whose simultaneous change from the all-zero tuple changes its value. Pin the other coordinates to zero and require the changed value. Each coordinate of the minimal set is forced to one, because no proper subset changes the value. These fresh coordinates have one remaining read. Each gadget takes its own pin positions. Projection simply leaves its discarded positions private to that gadget.

A prime implicate of a relation is a smallest clause under literal deletion that is true on the relation. For each literal of such a clause there is a tuple of the relation satisfying just that literal within the clause. Otherwise deleting that literal would leave an implicate. Every finite Boolean relation is defined by its prime implicates, since each excluded tuple is ruled out by its full complementary clause and therefore by a prime subclause.

Suppose none of the four listed operations is common to the library. A relation failing AND has a prime implicate with at least two positive literals. If every prime implicate were Horn, intersecting two satisfying tuples would preserve each implicate, contrary to the failure. Retain two positive positions of the selected prime clause, pin its other literals false, and project the unmentioned positions. The binary relation contains \(01\) and \(10\) by the singleton witnesses and excludes \(00\) by the implicate. This gives binary OR or disequality. The dual argument for a failure of OR retains two negative literals, producing binary NAND or disequality. Every retained position has one read in the constructed test.

If the library yields disequality, a failure of common ternary xor yields a binary clause that can be signed using disequality links. Indeed, if every two-dimensional face of a Boolean predicate had even output parity, every first discrete derivative would be independent of all other coordinates. Summing the derivatives along a coordinate path would make the predicate an affine Boolean function. Both its output relations would then be closed under ternary xor. A predicate with a non-affine output relation therefore has a two-dimensional face with odd output parity. Pin the other coordinates and take the output value occurring three times on that face. It gives a binary clause. A private disequality link at either terminal reverses its logical meaning, leaving one external read at the new terminal.

If the library yields binary OR and binary NAND, then
\[
\exists t\; \operatorname{OR}(x,t)\land\operatorname{NAND}(t,y)
\quad\Longleftrightarrow\quad y\le x.
\]
The endpoints each have one read and the private \(t\) has two. Transposing gives the other implication. Hence in either case all four signed binary clauses, including any comparison between signed logical values, are available with a single read at each terminal.

## A one-sided distributor from failed exchange

Take a non-delta output relation and a failing exchange witness \(u,v,i\). The coordinate \(i\) differs between \(u\) and \(v\), and changing \(i\) in \(u\) is infeasible even if a second differing coordinate is also changed. Pin coordinates on which \(u\) and \(v\) agree. On all remaining coordinates, use the convention that the normalized bit is zero at the value in \(u\). Consider the support of a feasible normalized tuple with bit \(i=1\) that is inclusion-minimal among such supports. Such a support \(W\) exists, since \(v\) is feasible. The failure of exchange gives \(|W|\ge 3\).

Pin positions outside \(W\) to their \(u\) values. If a feasible tuple now has normalized bit \(i=1\), its support must be exactly \(W\) by minimality. The all-zero tuple on \(W\) is feasible as well. Retain \(i\) and two other positions in \(W\), and project the remaining positions. The resulting relation on normalized bits \((s,t,d)\) contains \(000\) and \(111\) and implies
\[
s\le t,\qquad s\le d.
\]
Normalization here records the interpretation of each port as a raw bit or its complement. The single library test still uses the raw bits. Comparisons between its ports and other gadgets use the signed binary clauses just constructed. A witness for either all-equal normalized triple is available by filling the forgotten positions from the selected tuples.

Use this relation in two ways. For an upper distributor, the incoming and outgoing state ports are \(s\) and \(t\), and the additional output is \(d\), which is at least the incoming state. For a lower distributor, reinterpret all three ports by simultaneously complementing the logical bits. The incoming and outgoing state ports are now \(1-t\) and \(1-s\). The additional output is \(1-d\), which is at most the outgoing state. The state inequality is increasing in both interpretations. Both admit an extension with all three logical bits equal.

Make one cyclic sequence of distributors for a logical variable, using one distributor per literal occurrence. Impose that each outgoing state is at most the following incoming state. Every comparison is a signed binary clause. The inequalities around the cycle force all state ports to have the same logical value. At a lower distributor, add a permission bit constrained to be at most its additional output. At an upper distributor, constrain a permission bit to be at most the complement of its additional output. The former permission may equal 1 exactly when the positive literal is true. The latter may equal 1 exactly when the negative literal is true. Either permission can always be zero. For any allowed permissions at a given logical state, extend independently by assigning the extra distributor outputs that same logical state.

On one connector of each cycle, insert a designated raw bit by using two comparisons through that bit in place of the original comparison. The cyclic inequalities force this bit to equal the state, or its complement if that interpretation is chosen in both comparisons. These are the priority positions for the logical assignment. A distributor port uses one read in its test and one in a connector or permission comparison. A designated bit uses two comparisons, and every separate permission uses one comparison and can be read once more. Every auxiliary position has at most two reads.

## A switchable clause from failed majority

Choose an output relation that fails majority. It has a prime implicate of length at least three. Otherwise it would be defined by a 2-CNF formula and be majority-closed. For the latter fact, if a majority of three models falsifies a two-literal clause, each of its literals is false in at least two models, so one model falsifies both.

Select three positions of the prime clause, pin every other literal of that clause false, and leave the unmentioned positions private. Denote the logical truth values of the selected literals by \(q_1,q_2,q_3\). For the chosen output value the projected test excludes \(000\) and admits all three unit vectors. For the opposite output value it admits \(000\), since any completion of the all-false clause lies outside the given relation. Attach one signed comparison \(q_i\le p_i\) at each selected port, where \(p_i\) is its permission bit. An active test now extends exactly when \(p_1\lor p_2\lor p_3\) holds. For an inactive test, choose \(q=000\), independently of the permissions. The predicate, pins and comparison wires are the same for both settings. Only the required output of the selected predicate changes.

## Fixed wiring and shortlex hardness

For each number of logical variables \(m\), allocate all signed ordered triples of literals, including repetitions. Use a switchable clause for each triple and one distributor for each permission. Any 3-CNF on those variables is encoded by activating exactly its clauses. Shorter clauses can repeat a literal, using separate physical permission ports for each occurrence. A logical assignment has a physical extension with the zero prefix exactly when it satisfies the active clauses. To construct an extension from a satisfying assignment, choose one true literal in each active clause, set all other permissions to zero, and fill the constant-size gadgets by table lookup. Put the designated raw logical bits immediately after the zero prefix, in the wanted variable order, and before the remaining positions. This makes the shortlex answer project to the least satisfying assignment in that order.

All lists have polynomial size in \(m\), and the triples, variable cycles and gadget positions are enumerated using logarithmic counters. Choose integers \(c,C\) large enough that \(M(m)=(m+2)^c\) exceeds the number of tests, and \(N(m)=(m+2)^C\) exceeds the number of raw positions after padding to \(M(m)\) tests. Fill the test count with disjoint fresh copies of any one library predicate, and put their positions and unused positions after the designated bits. Keep their assigned values fixed in the supplied representative. The designated length is \(N(m)\). At undesignated lengths output the empty list. Distinct designated lengths have distinct positive output counts, making every encoding fiber stay at one length.

For hardness, consider a deterministic polynomial-time machine with an NP oracle. Construct a Boolean verifier for a proposed transcript of its oracle answers, with a certificate for every asserted yes. The verifier simulates the machine on that transcript, checks the certificates, and checks its asserted result bits. It uses a fixed padding convention after termination. The verifier has an ordinary polynomial-size circuit, which can be expressed as 3-CNF by adding gate variables. Put the transcript variables first in chronological order, encoded so yes comes first. Put the result variables next, followed by certificates and remaining variables. A polynomial-time computable satisfying assignment is obtained by proposing no at every step, simulating the machine on that transcript, and filling the result and gate variables. This provides the word submitted to the canonizer. A truthful transcript prefix always has a certified completion. After such a prefix a false yes has no certified completion. Therefore lex minimization gives exactly the correct oracle answers and the correct result bits. A single canonization query yields the full result, and a single indexed-bit query decides any such machine's Boolean result.

Conversely, with an NP oracle, test whether a candidate input length has an equivalent word extending any specified prefix. The input word bounds the length, so searching lengths and recovering bits by prefix queries is polynomial time. This proves the completeness assertions. Feder's general fanout theorem gives the corresponding comparison between unrestricted and bounded-occurrence Boolean satisfiability with unary constants. The constructions above also preserve fixed wiring, a supplied witness, and the priority bits. [Feder](https://doi.org/10.1016/S0304-3975(99)00288-1) · [Kazda, Kolmogorov and Rolínek's formulation of Feder's theorem](https://arxiv.org/pdf/1602.03124#page=2)

## Tractable cases and the arity limit

If AND, OR, majority or ternary xor is a common polymorphism, Schaefer's corresponding algorithm applies after each prefix substitution. The same operation preserves any unary pins. Search over candidate lengths and then prefixes as above. [Schaefer](https://doi.org/10.1145/800133.804350)

For the second sufficient condition, recall the parity cover criterion. Each feasible tuple \(\alpha\) needs an even delta-matroid containing all tuples reachable from \(\alpha\) by even-neighbor moves. If a new tuple of the cover differs by two flips from a reachable tuple, both single flips must already be feasible in the original relation. Fixing a coordinate in a coverable relation preserves coverability. Restrict a cover of the original relation to the pinned slice. Every even-neighbor move in the slice is also a move in the original relation, and every new tuple in the slice cover satisfies the same local requirement. The restricted cover stays an even delta-matroid because two tuples in it agree on all pinned positions. For a fixed library all such restricted covers have constant size. After substituting any prefix, complete each once-read variable by an unconstrained unary relation to use the edge-CSP algorithm. [Kazda, Kolmogorov and Rolínek, Definitions 9–10 and 47 and Theorem 11](https://arxiv.org/pdf/1602.03124)

At arity at most three, all tuples of the parity of \(\alpha\) already form a cover, because distinct equal-parity tuples differ in exactly two coordinates. This argument fails at arity four. For example, the delta-matroid consisting of \(0000,1111\) and all odd-weight tuples has even slice \(\{0000,1111\}\), which fails even exchange. To check the original relation, a single flip from either even tuple is allowed. From an odd tuple, use a single flip when the two tuples differ in one position, and otherwise use two differing positions to stay odd. Some four-ary delta-matroids have no cover. The finite calculation below checks the weaker property sufficient for predicate libraries: every output relation whose complement is also a delta-matroid is coverable at arities four and five. For arity six and above, the hardness theorem and the coverable sufficient condition both apply. No general upper bound for all-delta libraries at those arities is proved here.

## Four- and five-input cover certificate

Rows are the integers \(0,\ldots,15\) with the four tuple bits in binary. A relation mask has one bit per row. For every parity there are eight rows, so enumerating its nonempty even delta-matroids by subset is finite. For each feasible \(\alpha\) in turn, compute its reachability set. The code tests a move \(\alpha\to\alpha\oplus i\oplus j\) in that order, requiring the destination to be feasible and \(\alpha\oplus i\) to be infeasible. This is the even-neighbor condition in Definition 9. Exchanging the endpoints interchanges the two possible intermediate rows, so existence of a move is symmetric. A proposed cover must contain the entire reachability set and avoid each new row prohibited by the local cover condition in Definition 10. Empty relations are counted in the enumeration and have no cover obligations. [Primary definitions](https://arxiv.org/pdf/1602.03124#page=5)

For five inputs, first split along the last coordinate. A five-input predicate with two delta-matroid output relations has the same property on each four-dimensional facet because fixing a bit preserves exchange. It is therefore enough to join pairs of the already enumerated four-input predicates satisfying both exchange tests. The other eight facets give a further filter. The full five-input test checks every first flip and every possible same-color target: if the first flip changes color, a target differing in that coordinate must differ in some coordinate that provides an allowed second flip. This checks the exchange axiom even for antipodal pairs that do not share a facet.

```python
def contains(mask, row):
    return bool(mask & (1 << row))

def rows(mask):
    while mask:
        lowest = mask & -mask
        yield lowest.bit_length() - 1
        mask ^= lowest

def is_delta(mask, bits, even=False):
    feasible = tuple(rows(mask))
    for alpha in feasible:
        for beta in feasible:
            different = tuple(bit for bit in bits if (alpha ^ beta) & bit)
            for first in different:
                if not even and contains(mask, alpha ^ first):
                    continue
                if not any(
                    second != first and contains(mask, alpha ^ first ^ second)
                    for second in different
                ):
                    return False
    return True

def even_cover_lists(bits):
    even_rows = [
        row for row in range(1 << len(bits)) if row.bit_count() % 2 == 0
    ]
    even_covers = []
    for subset in range(1, 1 << len(even_rows)):
        mask = sum(1 << even_rows[index] for index in rows(subset))
        if is_delta(mask, bits, even=True):
            even_covers.append(mask)
    # Flip the first cube coordinate for a bijection to odd covers.
    odd_covers = [sum(1 << (row ^ 1) for row in rows(mask)) for mask in even_covers]
    return even_covers, odd_covers

def cover_indices(covers, row_count):
    incidence = [0] * row_count
    for index, cover in enumerate(covers):
        for row in rows(cover):
            incidence[row] |= 1 << index
    return (1 << len(covers)) - 1, incidence

def is_coverable(mask, bits, indices):
    checked = set()
    for start in rows(mask):
        visited = 1 << start
        reachable = [start]
        for alpha in reachable:
            for first in bits:
                if contains(mask, alpha ^ first):
                    continue
                for second in bits:
                    neighbor = alpha ^ first ^ second
                    if first != second and contains(mask, neighbor):
                        if not contains(visited, neighbor):
                            visited |= 1 << neighbor
                            reachable.append(neighbor)
        if visited in checked:
            continue
        checked.add(visited)
        forbidden = 0
        for alpha in reachable:
            for index, first in enumerate(bits):
                for second in bits[index + 1:]:
                    new_row = alpha ^ first ^ second
                    if not contains(mask, new_row) and (
                        not contains(mask, alpha ^ first)
                        or not contains(mask, alpha ^ second)
                    ):
                        forbidden |= 1 << new_row
        candidates, incidence = indices[start.bit_count() % 2]
        for row in reachable:
            candidates &= incidence[row]
        for row in rows(forbidden):
            candidates &= ~incidence[row]
        if not candidates:
            return False
    return True

bits4 = (1, 2, 4, 8)
full4 = (1 << 16) - 1
delta4 = {mask for mask in range(full4 + 1) if is_delta(mask, bits4)}
both4 = {mask for mask in delta4 if (full4 ^ mask) in delta4}
covers4 = even_cover_lists(bits4)
indices4 = [cover_indices(covers, 16) for covers in covers4]
coverable4 = {mask for mask in delta4 if is_coverable(mask, bits4, indices4)}
assert [len(covers) for covers in covers4] == [147, 147]
assert (len(delta4), len(coverable4), len(both4)) == (5960, 5896, 1256)
assert both4 <= coverable4
print("Arity four:", len(delta4), len(coverable4), len(both4), "both covered")

bits5 = bits4 + (16,)
full5 = (1 << 32) - 1

def delete_coordinate(row, coordinate):
    return (row & (coordinate - 1)) | ((row >> 1) & ~(coordinate - 1))

# Contribution of one half of the five-cube to each cross facet.
parts = {}
for coordinate in bits4:
    for half in (0, 1):
        for value in (0, 1):
            destinations = tuple(
                1 << delete_coordinate(row | (half << 4), coordinate)
                if bool(row & coordinate) == bool(value) else 0
                for row in range(16)
            )
            parts[coordinate, half, value] = {
                mask: sum(destinations[row] for row in rows(mask))
                for mask in both4
            }

facet_checks = [
    (parts[coordinate, 0, value], parts[coordinate, 1, value])
    for coordinate in bits4
    for value in (0, 1)
]

# A same-color target beta with alpha^beta containing first would
# violate exchange if it differed at none of the good second positions.
forbidden_targets = {
    (alpha, first, good): sum(
        1 << beta for beta in range(32)
        if (alpha ^ beta) & first and not ((alpha ^ beta) & good)
    )
    for alpha in range(32)
    for first in bits5
    for good in range(32)
}

def is_two_delta_fibers(mask):
    for alpha in range(32):
        same = mask if contains(mask, alpha) else full5 ^ mask
        for first in bits5:
            if contains(same, alpha ^ first):
                continue
            good = 0
            for second in bits5:
                if second != first and contains(same, alpha ^ first ^ second):
                    good |= second
            if same & forbidden_targets[alpha, first, good]:
                return False
    return True

faceted5 = set()
for low in both4:
    for high in both4:
        if all((low_part[low] | high_part[high]) in both4
               for low_part, high_part in facet_checks):
            faceted5.add(low | (high << 16))

both5 = {mask for mask in faceted5 if is_two_delta_fibers(mask)}
covers5 = even_cover_lists(bits5)
indices5 = [cover_indices(covers, 32) for covers in covers5]
assert (len(faceted5), len(both5)) == (71160, 71128)
assert [len(covers) for covers in covers5] == [3983, 3983]
assert all(is_coverable(mask, bits5, indices5) for mask in both5)
print("Arity five facets and full tests:", len(faceted5), len(both5), "both covered")
```

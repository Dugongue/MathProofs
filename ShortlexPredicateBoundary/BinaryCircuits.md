# Shortlex canonization for binary predicates in constant depth with parity

**Theorem.** Let \(F=(F_n)_{n\ge 0}\) be a fixed family of maps from binary strings of length \(n\) to binary strings of polynomially bounded length. Each output bit is a predicate on at most two input positions, and each input position is read by at most two predicates. Then the shortlex least \(y\) with \(F(y)=F(x)\) can be computed by nonuniform polynomial-size \(\mathrm{AC}^0[2]\) circuits. A circuit outputs the length of \(y\) and its bits padded by zeros to length \(|x|\). The conclusion also holds when each fiber lies in one input length.

The family is fixed before the circuit for inputs of length \(n\) is built. The circuit can hardwire all predicate scopes and truth tables through length \(n\), including the order of the vertices on each path or cycle. The result therefore applies to logspace-uniform families as defined by a transducer generating those descriptions on unary lengths. It is a nonuniform circuit bound. The deterministic logspace algorithm covers the logspace-uniform case and a separate explicitly supplied fixed-length constraint system. The circuit proof here uses precomputed traversals and does not give the same circuit bound for an input that includes the wiring. [Deterministic logspace proof](ArityAndReads.md#binary-predicates-and-read-two)

## Feasibility tables for intervals

Fix \(n=|x|\). For each candidate length \(\ell\le n\), compute \(F_n(x)\) and impose the corresponding output bit on each predicate of \(F_\ell\). A mismatched output length or a violated constant predicate rejects that candidate. A scope with a repeated variable is treated as a unary scope. Intersect constraints on the same unary variable or unordered pair, transposing a binary table when the scope order is reversed. The simple graph of binary scopes has maximum degree two. Keep every edge in this graph even when its table is unconstrained or empty. This makes the graph independent of \(x\). Its components are paths, cycles and isolated vertices.

Write \(B=\{0,1\}\) and let \(\mathcal R\) be the 16 relations on \(B\), with multiplication
\[
(RS)(a,b)\iff \exists c\in B\; R(a,c)\land S(c,b).
\]
On an oriented path, the table \(R_{ij}\) for positions \(i<j\) specifies those endpoint assignments that extend to a satisfying assignment on the whole interval \([i,j]\). It includes the unary restrictions at both endpoints. If \(E_i\) is the edge table from \(i\) to \(i+1\) and \(D_i\) is the diagonal relation imposing the unary restriction at \(i\), then
\[
R_{ij}=D_i E_i D_{i+1} E_{i+1}\cdots E_{j-1}D_j.
\]
Each \(D_i\) is idempotent, so \(R_{ij}=R_{ik}R_{kj}\) for every \(i<k<j\). For an ordinary path, including a single isolated variable, add dummy endpoints with value fixed at 0 and attach them by unconstrained edges. Feasibility is the entry \((0,0)\) of the full interval table. For a cycle, take its smallest original index \(r\), cut at \(r\), and put one copy of \(r\) at each end with its unary restriction at both. The diagonal entries of the full interval table say which common values at \(r\) are feasible. The lexicographically least feasible assignment sets \(r=0\) if that entry is feasible and sets \(r=1\) otherwise. It fixes both copies to the chosen bit before proceeding.

## Lexicographic recovery for an interval

Hardwire a binary tree of the interval. Its root is the interior variable with the smallest **original input index**. Splitting at that variable makes two child intervals, with the split variable as a shared boundary. Recurse until each interval has no interior variable. The original variable order need not coincide with the path order.

Suppose a node splits an interval \([i,j]\) at \(k\). Let \(L=R_{ik}\), \(R=R_{kj}\) and \(Z=LR=R_{ij}\). For feasible boundary values \((a,b)\in Z\), the least assignment sets the bit at \(k\) to
\[
z=\begin{cases}
0 &\text{if }(a,0)\in L\text{ and }(0,b)\in R,\\
1 &\text{otherwise}.
\end{cases}
\]
A choice of 0 extends precisely when the two child tables both permit it. This choice has priority over all other interior bits because \(k\) has their least original index. Once \(z\) is fixed, the two child interiors are independent. Their separate lexicographic minima give the lexicographic minimum of the original interval, even if the two sets of original indices interleave. The same independence argument combines different components.

To recover one output bit, follow the hardwired ancestor chain to its node and then compute the bit there. A step to the left child is a map \(Z\to L\), \((a,b)\mapsto(a,z)\). A step to the right child is a map \(Z\to R\), \((a,b)\mapsto(z,b)\). The domain of a step is exactly the parent feasibility table. This typing ensures successive maps along the chain have matching intermediate types.

## Finite monoid calculation

Use the finite category whose objects are the relations in \(\mathcal R\), viewed as sets of boundary pairs. Generate its morphisms by the two child maps for every \(L,R\), together with all identity maps. For the finite calculation, allow either bit to be preferred. This enlarges the generator set and includes all updates used in the proof. Adjoin a global identity and absorbing zero, taking an incompatible product of two typed maps to be zero. Associativity follows from the matching source and target types and associativity of composition. This gives a second fixed finite monoid \(\mathcal M\).

The calculation below verifies that every endomorphism in the generated category has eventual power period 1 or 2. A morphism between different types has square zero in \(\mathcal M\). Consequently every element of \(\mathcal M\) has eventual power period 1 or 2, and the same statement holds for \(\mathcal R\). For an element belonging to any subgroup of either monoid, this period equals its order in the subgroup. By Cauchy's theorem the order of every such subgroup is a power of 2. Finite 2-groups are solvable. The finite-monoid product criterion of Barrington and Thérien, in its prime-modulus form, puts the iterated product in each of these two fixed monoids in nonuniform \(\mathrm{AC}^0[2]\). [Barrington and Thérien](https://doi.org/10.1145/48014.63138) · [Prime-modulus criterion, Theorem 2](https://www.cse.iitm.ac.in/~jayalal/research/papers/HKSST14.pdf#page=5)

The following Python code enumerates the category by appending one typed generator at a time. A relation is a four-bit mask, with bit \(2a+b\) for the pair \((a,b)\). A map stores four images, with \(-1\) for pairs outside its source. Each loop of the period computation starts at the correct identity. The relation monoid uses mask 9 for its identity.

```python
from collections import Counter
from itertools import product

BITS = range(2)
STATES = range(4)
RELATIONS = range(16)

def contains(relation, a, b):
    return bool(relation & (1 << (2*a+b)))

def compose(left, right):
    return sum(
        1 << (2*a+b)
        for a,b in product(BITS, repeat=2)
        if any(contains(left,a,c) and contains(right,c,b) for c in BITS)
    )

def eventual_period(identity, step):
    seen = {}
    value = identity
    while value not in seen:
        seen[value] = len(seen)
        value = step(value)
    return len(seen) - seen[value]

def identity(relation):
    return tuple(a if (relation >> a) & 1 else -1 for a in STATES)

def follow(first, second):
    return tuple(-1 if a == -1 else second[a] for a in first)

generators = {(r,r,identity(r)) for r in RELATIONS}
for left,right,preferred in product(RELATIONS,RELATIONS,BITS):
    source = compose(left,right)
    keep_left,keep_right = [],[]
    for a,b in product(BITS, repeat=2):
        allowed = [c for c in BITS if contains(left,a,c) and contains(right,c,b)]
        if not allowed:
            keep_left.append(-1)
            keep_right.append(-1)
            continue
        middle = preferred if preferred in allowed else 1-preferred
        keep_left.append(2*a+middle)
        keep_right.append(2*middle+b)
    generators.add((source,left,tuple(keep_left)))
    generators.add((source,right,tuple(keep_right)))

queue = sorted(generators)
morphisms = set(queue)
index = 0
while index < len(queue):
    source,mid,first = queue[index]
    index += 1
    for start,target,second in generators:
        if mid == start:
            added = (source,target,follow(first,second))
            if added not in morphisms:
                morphisms.add(added)
                queue.append(added)

typed = Counter(eventual_period(identity(s), lambda value: follow(value,f))
                for s,t,f in morphisms if s == t)
untyped = Counter(eventual_period(9, lambda value: compose(value,r))
                  for r in RELATIONS)
assert len(generators) == 261
assert len(morphisms) == 644
assert typed == {1:40,2:13}
assert untyped == {1:15,2:1}
print(len(generators), len(morphisms), typed, untyped)
```

## Circuit composition and output

For fixed \(n\), the first circuit stage evaluates \(F_n(x)\), constructs all candidate tables and computes all needed interval products in \(\mathcal R\). These counts are polynomial. The stage also gives every candidate length's feasible flag by testing the relevant component endpoints and constant constraints. The empty length has no component tests.

A second stage forms the typed child maps from the computed interval tables and composes them in \(\mathcal M\) along the ancestor chain for every requested bit. This needs at most \(n\) factors per chain and can be done for all bits and all candidate lengths in parallel. The choice of the first bit of a cut cycle and evaluation of a composed map on its starting boundary pair use constant-size tables. An infeasible candidate can return arbitrary bits. Finally an \(\mathrm{AC}^0\) circuit chooses the smallest feasible candidate and multiplexes its length and bits. Such a candidate exists because \(x\) itself is a witness. A fixed number of compositional stages, each polynomial size and constant depth, gives the claimed circuits.

The companion construction proves that a fixed length-preserving family may already require parity. [Parity lower bound](BinaryTables.md)

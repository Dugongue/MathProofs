# Balanced branching and reusable facts in proofs of polynomial-time evaluations

Fix an integer $d\ge1$ and put $s=n^d$. There is a language in deterministic space $O(s)$, PSPACE-complete under deterministic logspace many-one reductions, with the following property.

Consider **any** polynomial-size family of evaluation DAGs, with gate data uniformly retrievable in space $o(s)$ given the input, gate index and at most $s$ advice bits. Use bounded fan-in Boolean gates from any fixed finite basis. Suppose the output is correct at every input of length $n$. At all sufficiently large such lengths, outside at most $O(s)$ ordinary inputs and an explicitly specified padding set of size at most $2^{\sqrt n}$, the following hold.

* Every tree proof of the output value has Strahler number $\Omega(s/\log^2 n)$ and hence at least $2^{\Omega(s/\log^2 n)}$ leaves.
* Even allowing polynomially many rounds of reusable facts, the maximum number of stored facts plus the maximum Strahler number of any individual derivation is $\Omega(s/\log^2 n)$.
* Even with unrestricted proof DAG sharing, **every** proof DAG of polynomial size has $\Omega(s/\log n)$ distinct nodes each occurring $2^{\Omega(s/\log^2 n)}$ times in its output unfolding.

The proof rules below allow arbitrary additional sound local deductions under the same uniform access convention. The constants in the bounds may depend on the polynomial exponents. The language does not. In particular, these conclusions apply to the uniform tableau of any polynomial-time machine deciding the language, regardless of its polynomial exponent. They do not bound general circuit size.

## 1. Proof semantics

There are $2^b$ possible facts named by $b$ bits, including distinguished output facts for the two signs. Unused names may be isolated. A rule has zero, one or two premises and a single conclusion. A fixed rule tester on an input and a tuple of names determines membership in the rule set. An output fact is derivable if it has a finite proof tree rooted there, with children justifying their parent by a rule. Equal subtrees may be shared in a DAG. A proof of soundness here means that a derivable output sign is always correct. No bound on the length of the unrestricted proof is assumed.

For Boolean evaluations, use facts asserting the value of a named gate. Use true input facts as axioms and every forcing partial truth-table row as a rule. Larger fixed fan-in can first be converted to fan-in two. A constant-size binary expansion of rule premises is another option. Any polynomial-time multitape computation has such a uniform evaluation DAG. For example, simulate on one tape in polynomial time and use the space-time tableau with a state marker at the head. Each next symbol and marker is a fixed function of three neighbors. Locations and times use logarithmic space and the final answer can be brought to a designated cell within polynomial overhead. This argument needs no checkpoint descriptions.

A leaf has Strahler number zero. A unary parent inherits its child's number. A binary parent takes the larger child number, adding one if the two numbers coincide. Rank $r$ forces at least $2^r$ leaves by induction. This is the classical tree dimension, see [On the Complexity of Computing Strahler Numbers](https://drops.dagstuhl.de/storage/00lipics/lipics-vol364-stacs2026/LIPIcs.STACS.2026.41/LIPIcs.STACS.2026.41.html).

Start with no cached facts. In one round replace the cache by any set of at most $h$ facts, each derivable by a tree of rank at most $r$ using the old cache as additional axioms. The output may be derived in the same way after at most $2^p$ rounds. Retaining a fact uses a leaf. This permits arbitrary adaptive choices, recomputation and deletion.

## 2. A deterministic simulator for alternating proof shapes

For $b\ge1$, an exact bounded-derivation test takes deterministic space

$$
 O\bigl(w+(r+1)b^2+(p+1)(hb+1)\bigr), \tag{1}
$$

where $w$ is the work space for a single rule test, with access to read-only input, advice and rule arguments. Enumerations and subroutines reuse space. Assume $r,p,h\le2^{O(b)}$.

For a fixed cache consider a graph of facts with arcs pointing from a conclusion to a continuing premise. Unary rules give unconditional arcs. For a binary rule one may continue to either premise provided the other has a proof of rank at most $r-1$ from the cache. For rank zero omit binary arcs. A target has a proof of rank at most $r$ exactly when an axiom or cached fact is reachable from it. Indeed follow a largest-rank child in a proof. Every side branch has smaller rank than the allowed bound. Conversely reconstruct the proof backwards along a finite path. At each step one premise has rank at most $r$ and the other at most $r-1$.

Simple paths suffice. Decide reachability by splitting paths of length at most $2^b$ at a guessed midpoint, enumerating choices deterministically and recursively checking both halves, allowing length zero. This uses $O(b^2)$ bits by the [Savitch recursion](https://www.cl.cam.ac.uk/teaching/0607/Complexity/lecture11.pdf). Test a single arc by enumeration and the lower-rank procedure. Thus each rank level contributes $O(b^2)$ simultaneously stored bits. The terminal rule tester is invoked only once per active stack, so its space is additive.

Apply the same splitting algorithm outside this test, now to a path of caches of length at most $2^p$. A cache is encoded by $O(hb+1)$ bits using padded slots. The recursion depth parameter can be kept by a single depth counter with return bits, and cache adjacency checks one requested fact at a time. Enumerate terminal caches and check the output separately. This proves (1).

A useful variant allows $h$ globally shared intermediate nodes in a fixed topological order. Guess their entire list by deterministic enumeration. Verify each from the earlier entries by the rank test. This replaces the last term of (1) by $hb+1$ since the list is stored once.

## 3. Choosing one language

Use $b,r,h,p$ with $(r+1)b^2+(p+1)(hb+1)\le s$, or $(r+1)b^2+hb+1\le s$ for the shared list. Use a fixed universal rule tester with program plus advice plus parameter encodings of total length at most $3s$. Cap the work tapes at $s$ cells. Detect infinite computations by a configuration counter, with a deterministic rejection default. Every fixed tester using $o(s)$ space eventually fits. Bounded derivability is thus uniformly decidable within $O(s)$ for this enumeration.

Reserve the words with only zeros after the first $\lfloor\sqrt n\rfloor$ bits for a linear-space universal bounded acceptance problem on those initial bits. Use a fixed binary work alphabet, read-only input and a unary cap. Reject on overflow, malformed descriptions or repetition using a linear-bit configuration counter. This accepts a PSPACE-complete language by padding the unary cap to a polynomial bound for each fixed space-bounded decider. A length-$m$ universal input is mapped to itself followed by zeros out to length $m^2$ by a logspace transducer.

For each choice of parameters, program, advice, mode and sign, take the set of **nonreserved** inputs on which that sign has a bounded proof. There are at most $2^{4s}$ sets for large $n$. On ordinary inputs select a Boolean labeling splitting every such set of size at least $16s$, so that each set contains both labels. The labeling is computable in $O(s)$ space by the following elementary argument.

Index words by integers $0\le i<2^n$. In the field of $2^{10s}$ elements take independent uniform $u,v$, and use the binary coordinate dot product of $v$ with $u^i$ for the label. Every nonempty XOR of labels has sign bias at most $2^{-9s}$. Indeed averaging over $v$ cancels except when the corresponding sum of distinct powers of $u$ is zero, which has probability at most $2^n/2^{10s}$ by the polynomial root bound. This is the [Alon–Goldreich–Håstad–Peralta method](https://johanhastad.se/almostindep.pdf). Expanding the product of the $16s$ bit indicators for any fixed prescription on distinct words gives probability at most $2^{-16s}+2^{-9s}$. A union bound over both constant prescriptions and all sets, using the first $16s$ members of each large set, gives probability below one.

Enumerate seeds, sets and words in sequence and find the first successful seed. Polynomial-basis field arithmetic uses linear space in the degree, including choosing an irreducible modulus by trial division. Set membership uses (1). All counters and flags fit in $O(s)$ bits and the input's label can be recomputed from the same seed. Thus the entire language fits the claimed space.

## 4. Consequences for caching and arbitrary DAGs

At a length where the given proof system is sound, each of its two sign sets has fewer than $16s$ ordinary members for any admissible parameters, since each set is monochromatic. Fix $b=O(\log n)$ large enough for the system and $p=O(\log n)$ large enough for the permitted polynomial number of rounds. Take both $h$ and $r$ equal to the floor of $c s/\log^2 n$ for one sufficiently small positive constant $c$. These two parameters fit simultaneously. By monotonicity they also exclude every choice with smaller sum outside the same exceptional set. This proves the first two conclusions.

For the third use the global-list variant with $h=\lfloor c' s/\log n\rfloor$ and $r=\lfloor c' s/\log^2 n\rfloor$ for a sufficiently small $c'>0$. Fix a polynomial bound $M$ for the number of proof DAG nodes. In the fully unfolded tree mark every DAG node with more than $2^{r/2}$ occurrences, counting paths to the root with multiplicity. If at most $h$ nodes are marked, store the facts at all marked nodes as a list in premise-first order. Verify each by unfolding it until reaching other marked nodes, treated as leaves. Do the same with the output, using a leaf if the output itself is marked.

Every unmarked node occurs at most $2^{r/2}$ times in each such partial tree, since that partial tree embeds in a copy of the full unfolding. Apart from the starting occurrence, marked nodes appear only on its frontier. With arity at most two the number of leaves is at most $3+2M2^{r/2}$, strictly below $2^r$ for large $n$. Thus all verifications pass the rank test, contradicting exclusion by the list variant. This proves the asserted multiplicities. Taking the union of the two fixed exceptional sets preserves the $O(s)$ bound.

For uniformity the polynomial bounds on DAG size and rounds are fixed before the eventual length threshold. The proof compares every sound system and its advice separately. It does not claim a common set of exceptional inputs for all systems. A polynomial-size DAG can realize these multiplicities. The result forces extensive reuse of derived facts but gives no superpolynomial time lower bound for unrestricted DAG evaluation.


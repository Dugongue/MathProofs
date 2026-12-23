# When independent operations force intersection

Here the order is inclusion, so the unrestricted state is top and imposing a qualifier moves downward. This reverses the order used for joins in the [coordinate construction](README.md). A support is a finite set of generators. It is irredundant for a state if no proper subset produces that state from top.

## Rigidity

**Theorem.** Suppose every state is reachable from top by a finite composition of mutually commuting, idempotent, monotone, restrictive self-maps. Restrictive means $T(x)\leq x$. Then the state poset has binary meets and every word acts by meeting with its value at top.

**Proof.** A word is again monotone, restrictive and idempotent, by commutation. For each $a$ choose a word $T_a$ reaching it. Then
$$T_a(b)=T_aT_b(1)=T_bT_a(1)=T_b(a).$$
The same equality with any other word reaching $a$ shows independence of the choice. Write $f(a,b)=T_a(b)$. It is symmetric, monotone in both arguments and satisfies $f(a,a)=a$ by idempotence. Restrictiveness and symmetry make it a common lower bound. If $z\leq a,b$, then $z=f(z,z)\leq f(a,b)$. This proves the assertion. ∎

On subsets closed under intersections, these words are exactly intersection operators. In a smaller family the order-theoretic meet could be strictly smaller than an ambient intersection. The hypotheses require commutation of all pairs. A system with sequential, order-sensitive instructions falls outside this theorem.

## How many descriptions must the empty state have?

Assume a nontrivial poset with bottom 0 and top 1. Keep reachability, commutation, idempotence and restrictiveness. Drop monotonicity. Write $x_S$ for the result of applying support $S$ at top. Let $H$ consist of all inclusion-minimal finite supports producing 0. A set of generators, finite or infinite, is independent here if it contains no member of $H$. This is hypergraph independence, distinct from product independence.

**Bound.** If there are $n$ nonzero states pairwise having no nonzero common lower bound, there are at least $n$ maximal independent sets. Under monotonicity the converse holds for every finite $n$.

**Proof.** A finite support gives a nonzero state exactly when independent, by restrictiveness and deletion of redundant generators. Each such support extends to a maximal independent set by the chain-union argument, since edges are finite. If two supports extend to the same one, their union produces a nonzero common lower bound by commutation and idempotence. This proves the bound.

Conversely take distinct maximal independent sets $M_1,\ldots,M_n$. For each unordered pair choose an edge inside their union, which exists by maximality. For each $i$ collect into $S_i$ the portions in $M_i$ of all chosen edges incident to $i$. Then $S_i$ is finite and independent, while every pairwise union contains an edge. Under monotonicity the rigidity theorem gives $x_{S_i}\wedge x_{S_j}=0$ for distinct indices. ∎

If $H$ is finite, the number of maximal independent sets equals the number of minimal hitting sets by complementation. Each minimal hitting set can be produced by choosing one point per edge and taking the union, since every member has a private edge. Consequently
$$n\leq\prod_{B\in H}|B|.$$
For $m$ minimal supports of size at most $k$ this gives $n\leq k^m$. Disjoint nonempty edges attain the product bound. Take all independent subsets of their finite union ordered by reverse inclusion and adjoin a bottom. Meet takes union unless an edge is completed, in which case it returns bottom. Generators insert one point with this same rule, keeping bottom fixed. They commute, are monotone, restrictive and idempotent, and every state is reached. Maximal independent sets choose exactly one omission per edge.

**Consequence.** Every infinite Boolean algebra requires infinitely many minimal supports for zero under these operational assumptions, even without monotonicity. Indeed, split a nonzero part of a finite partition of unity whenever it is not an atom. If this ever becomes impossible, every element is a union of a subset of finitely many atoms by distributivity, contradicting infinitude. Arbitrarily large disjoint families therefore exist. No effectiveness assumption occurs in this argument.

## Which kind of uniqueness fails?

* **All admissible qualifiers.** A proper meet-irreducible in a Boolean algebra is a coatom. If its complement splits into two disjoint nonzero pieces, adjoining each piece separately gives two strict weakenings whose meet is the original element. The converse follows directly from maximality below top. A finite meet of coatoms giving zero would express unity as a finite join of atoms. For decidable subsets of the naturals, coatoms omit one integer, so finite expressions give only cofinite sets.
* **Product coordinates.** A Boolean algebra with top and bottom in a weak product has only finitely many nontrivial factors, because top and bottom differ in each and both have finite support. Every factor inherits the bounded distributive lattice operations and complements coordinatewise. A Boolean factor with $0<a<1$ splits via $x\mapsto(x\wedge a,x\wedge\neg a)$ with inverse join. Hence all indecomposable factors have two elements. An infinite Boolean algebra cannot have this decomposition.
* **Chosen generators.** Selecting fewer qualifiers can make a particular qualifier primitive. The bound above rules out even a unique minimal support for zero in the infinite Boolean case. An arbitrary canonical choice among many supports would be a different requirement.
* **Restricted positive case.** Reversing the [finite join argument](README.md) gives unique finite irredundant meet expressions in any distributive lattice with top satisfying the ascending chain condition. This is sufficient, not necessary. The conditions must be checked for the chosen collection of states. A Boolean subfamily alone does not imply failure in a larger poset with additional generators.

These distinctions leave room for context-dependent languages. For example, fix an enumeration without repetition of the non-top elements of a countable state space. Give each such element a map taking top to it and fixing every other state. Each is restrictive and idempotent. The first instruction determines the output, so each non-top state has a unique one-letter reduced expression. These maps generally fail commutation and monotonicity. Encoding an entire answer into a generator gives no independent coordinates.

## Literature context

The finite uniqueness question belongs to the theory of meet-distributive lattices and convex geometries. See [Adaricheva, Freese and Nation](https://math.hawaii.edu/~jb/SDSL.pdf) and [work on anti-exchange and generation](https://doi.org/10.1016/j.dam.2004.06.021). The transversal correspondence is classical hypergraph duality, discussed by [Eiter and Gottlob](https://www.kr.tuwien.ac.at/staff/eiter/et-archive/files/jsc.pdf). The application here links the number of minimal descriptions of bottom to the number of mutually incompatible outcomes. The converse for infinite hypergraphs concerns each finite threshold separately.

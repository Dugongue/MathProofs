# A common parameter for arithmetic, logic and cyclic covers

## Simultaneous theorem

Let $X$ be an infinite computable subset of the natural numbers with uniformly decidable tests $A_i$ and computable names for Boolean operations, constants and singletons. Fix any uniformly computable sequence of selections $S_j\subseteq X$. There is a single strictly increasing computable injection $x\mapsto t(x)\ge3$ whose range $U$ and each $U_j=t[S_j]$ have deterministic logarithmic-space membership on unary inputs.

For every selection $S\subseteq X$, ask whether a query accepts at least one object indexed by $t\in t[S]$. **Each of the following languages gives exactly the original hit problem up to computable many-one equivalence.** The translations are independent of $S$ and give equal truth values at each corresponding object.

1. Regular tests on the word of length $t$ over one letter, or Presburger formulas in $t$.
2. Monadic second-order sentences on the simple cycle $C_t$, with or without edge-set variables.
3. First-order sentences on the group $\mathbb Z/t\mathbb Z$ in the group language.
4. First-order ring sentences on $\mathbb F_{p^t}$ for any fixed prime $p$.
5. Presburger tests of ranks or nullities of finitely many block circulant matrices obtained by substituting the cyclic shift of length $t$ into Laurent polynomial matrices over the rationals or specified finite fields.
6. Presburger tests of Betti numbers of degree $t$ cyclic covers of finite connected complexes equipped with epimorphisms onto $\mathbb Z$, over the same coefficient fields. Each query can supply several complexes, maps and homology degrees. Already first homology of mapping tori of permutations of the loops of a bouquet suffices.
7. Boolean combinations of tests of the output value of chains of $t$ copies of a two-index tensor over a finite field, with boundary vectors. The tensor and boundaries are part of the query and constant along a chain.

The result holds for **arbitrary finite Boolean mixtures** on the same parameter. The witness quantifier is outside all Boolean operations. The prime in item 4 may be chosen separately in each atomic query. The space bound refers to parameter membership. We do not bound translation costs or claim efficient recognition of arbitrary presentations of these structures.

For each language and the mixture, the spectrum on all computable selections of $U$ equals that on all computable selections of $X$. One may simultaneously realize every polynomial-time source selection as a unary logspace selection by including all polynomially clocked machines in the given sequence. In [Arithmetic](Arithmetic.md) a single smooth quartic realizes all designated columns as section problems, even though every integral base point has a computable integral lift.

## Proof

Use the injection of [Theorem 2](Equivalence.md). It suffices to verify two properties on unrestricted $t\ge3$.

* Each query effectively yields an ultimately periodic predicate of $t$.
* Any Boolean combination of $d\mid t$, with $d$ a positive integer, can be implemented by one query.

Pull the periodic answer back using the prime-power residues and singleton corrections of that theorem. In the other direction use its Boolean divisibility expression for $A_i$. The exact identities commute with complements and intersections and imply
$$
 (\exists x\in S)\ A_i(x)
 \quad\Longleftrightarrow\quad
 (\exists t\in t[S])\ Q_i(t).
$$
The mixed language uses a common threshold and common multiple of periods. A computable selection of $U$ has computable preimage. A computable source selection has computable image by range recognition and inversion. This proves the spectral assertion. Enumerate polynomial-time selections by machine and polynomial clock with rejection on timeout, intersecting with the source domain.

### Words, graphs and groups

We use effective Presburger elimination with congruence predicates. In one free variable inequalities stabilize and congruences are periodic. See [Ginsburg and Spanier](https://msp.org/pjm/1966/16-2/pjm-v16-n2-p09-p.pdf).

On one letter iterate a deterministic transition until a state repeats. A cyclic counter tests divisibility. Represent the cycle by an ordered set of $t$ positions, joining successors and wrapping the ends. Name each edge by its starting position. Incidence and adjacency are first-order definable. The monadic word translation gives an automaton by encoding individuals by singleton tracks, sets by bit tracks, and quantification by projection with a legality check. Atomic formulas are finite-state and complement uses determinization. Conversely, to test $d\mid t$ in vertex-set logic, remove a chosen vertex, orient the remaining path from one endpoint, and color its successive positions $1,\ldots,t-1$ modulo $d$, requiring last color $-1$ modulo $d$. The path order is definable since an earlier vertex lies on the unique path from the initial endpoint to the later vertex. For distinct vertices other than the initial endpoint this is separation after deletion, witnessed by a vertex set with no edges crossing to its complement in the remaining graph. Handle equality and the initial endpoint directly.

For groups, quantify over $0\le x<t$ and replace the addition graph by $x+y=z$ or $x+y=z+t$ on those representatives. This is Presburger arithmetic with the parameter free. A cyclic group has an element of order exactly $d$ precisely when $d\mid t$, and exact order is first-order for fixed $d$ by testing all smaller positive exponents.

### Finite fields

Use [Ax, The Elementary Theory of Finite Fields, Theorem 12](https://people.maths.ox.ac.uk/bays/mtpsf/Ax68.pdf). Up to effective finite exceptions in field size a sentence has the same truth set on finite fields as an effectively obtained Boolean combination of polynomial root tests in one variable. In characteristic $p$ reduce the polynomials modulo $p$, handling zero and nonzero constants separately. A remaining polynomial has a root precisely when at least one of its irreducible factor degrees divides $t$. Factorization by exhaustive finite search suffices. The finite exceptions can be tested directly. Conversely existence of a root of a monic irreducible polynomial of degree $d$ over the prime field tests $d\mid t$. Such polynomials exist and enumeration finds one. We use the fact that $\mathbb F_{p^d}$ embeds into $\mathbb F_{p^t}$ exactly for $d\mid t$, equivalently that the orbit of an element of degree $d$ under Frobenius has length $d$. See [Conrad, Finite Fields](https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf).

### Ranks and homology

Let $P_t$ be the cyclic permutation matrix. Over a field $k$ identify its action with multiplication by $z$ on $k[z]/(z^t-1)$. Clear negative powers by multiplying by a unit, and take Smith form over $k[z]$. The invertible row and column operations stay invertible after substitution. A zero column contributes $t$ to nullity, and a nonzero diagonal entry $f$ contributes
$$
 \deg\gcd(f,z^t-1).
$$
Writing $g$ for the gcd, the annihilated residues are precisely the multiples of $(z^t-1)/g$ modulo $z^t-1$. This includes repeated roots.

Over a finite field discard powers of $z$ in $f$. For a remaining nonconstant polynomial the residue of $z$ is a unit in the finite quotient by that polynomial. Its powers repeat with an effectively found period, determining the gcd. Over $\mathbb Q$, $z^t-1$ is squarefree and only cyclotomic factors $\Phi_e$ with $e\mid t$ contribute. Test $e\le 2(\deg f)^2$ since $\varphi(e)^2/e$ is the product of $\ell^{a-2}(\ell-1)^2$ over prime powers $\ell^a$ exactly dividing $e$. Every factor is at least one except possibly the factor $1/2$ at $2$. Thus nullity and rank have the form integer slope times $t$ plus a computable periodic function. Presburger substitution gives the upper translation. Conversely
$$
 \dim\ker(P_t^d-I)=\gcd(d,t)
$$
by counting permutation orbits. Equality to $d$ tests divisibility. Rank alone suffices by including the identity matrix.

Use finite simplicial complexes with an integer edge cocycle representing the epimorphism, or cellular descriptions with lifted boundary matrices supplied. Choose one lifted cell over each cell in the infinite cyclic cover and write translates as powers of $z$. Each boundary involves a finite sum of translates, computable in a simplicial model by lifting along the edges using the cocycle. Identifying translates modulo $t$ gives precisely the substituted boundary matrices. The Betti number is chain dimension minus ranks of the two adjacent differentials.

Conversely let a bouquet of $d$ circles have its loops cyclically permuted by $\sigma$. The mapping torus projects to the circle. Its degree $t$ pullback along the circle cover is the mapping torus of $\sigma^t$, by following the gluing through $t$ intervals. In first homology there is one free base generator and the loop generators are identified along orbits of $\sigma^t$. Indeed the cylinder over each loop supplies exactly its identification relation after abelianization. Hence the first Betti number is $1+\gcd(d,t)$ over every field. This gives the divisor test even using connected covers of two-dimensional complexes. For prior periodicity results see [Silver and Williams](https://arxiv.org/abs/math/0202197).

### Tensor chains

With matrix $M$ and boundary data $u,v$, the scalar is $u^\top M^t v$. Iterating $M$ on $v$ takes place on a finite set. Conversely, choose the permutation of a $d$-cycle and both boundaries equal to the same coordinate vector. The output is one exactly on multiples of $d$. This completes all translations.

Divisibility alone is generally weaker than periodic tests on unrestricted lengths. A Boolean combination of finitely many divisibilities is constant on lengths coprime to their common multiple. Such lengths can be chosen congruent to either 1 or 2 modulo 3 by prescribing nonzero residues at 3 and residue 1 at every other relevant prime. The common range is essential. No effective test for finiteness of a source set was used.

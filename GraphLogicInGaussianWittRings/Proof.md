# The exact logic of a class of Witt rings of localized Gaussian integers

*Written proof pending independent review and a priority check.*

Let $\mathcal L(G)$ be the theory of a simple graph in weak monadic second-order logic with parity. Variables range over vertices and **finite** sets of vertices. Along with adjacency, equality and membership we allow the predicate that a finite set has even size.

**Theorem.** For each countably infinite simple graph $G$ there is a density-zero set $D$ of odd Gaussian prime ideals such that the ring
$$
 A=W(\mathbf Z[i][1/2,D^{-1}])
$$
and $\mathcal L(G)$ have polynomial-time many-one equivalent truth problems. The localization inverts the primes of $D$. Both translations are independent of the graph. From computable $G$ one obtains computable $D$ uniformly. Two resulting rings are isomorphic exactly when the input graphs are isomorphic.

## 1. Recovering parity

Form $G^+$ by adjoining two nonadjacent vertices $a,b$, each adjacent to every original vertex, and one pendant vertex at each of $a,b$. The only degree-one vertices are the two pendant vertices since each original vertex has at least two neighbors. The vertices adjacent to a degree-one vertex are exactly $a,b$. Thus the original graph is definable.

Apply the construction of *An arithmetic Witt subring of a decidable Witt ring* below to $G^+$. Its graph $H$ adds two private leaves to every vertex of $G^+$. The proof there gives $D$, the interpretation of $G^+$ with all finite subsets, and the product formula (1) on discriminant vectors. The pendant vertices belong to the interpreted graph and the private leaves are used to interpret it.

For a finite set $X$ of original vertices, ask for even forms $u,v,x$ representing $\{a\},\{b\},X$ respectively such that $ux=vx$. This is exactly evenness of $|X|$. In the product formula, the contribution to $ux+vx$ from edges internal to $G^+$ is $(|X|\bmod 2)(e_a+e_b)$ since the two occurrences of each vertex of $X$ cancel. Each remaining edge has a private leaf appearing on no other edge. Thus if the sum vanishes every private-edge coefficient vanishes and $|X|$ is even. Conversely for even size the representatives with no private leaves give equality. This proves the reduction to the ring and recovers the original graph up to isomorphism.

## 2. All ring coordinates

Let $\delta$ denote the unique dyadic prime of $\mathbf Q(i)$, and $J$ the ideal of even-dimensional classes in $A$. As in the supporting proof the ring embeds into the field Witt ring and has characteristic two. Discriminant maps $J$ onto
$$
 V=\mathbf F_2^2\oplus\mathbf F_2^{(H)},
$$
two bits and a finite vertex subset. The extra bits correspond to $i$ and $1+i$. They and the chosen generators of the odd primes are independent by valuation and the Gaussian units modulo squares.

The discriminant kernel on $J$ is exactly the space of finite even supports in $D\cup\{\delta\}$ via the Clifford invariant. The ambient kernel is identified with finite even supports at finite primes. At odd primes outside $D$ a unimodular form is diagonalizable locally in units, giving trivial Clifford invariant for a class in this kernel. Conversely take the norm form of a quaternion algebra with the given support by Brauer–Hasse–Noether. It is hyperbolic at all noninverted primes. Take a free lattice over the localization in the rational vector space. Outside finitely many noninverted primes it is already unimodular. At the remaining primes take unimodular hyperbolic lattices in the completions. These local lattices patch. Enclose them between a common scalar multiple of the starting lattice and its inverse multiple, then use the Chinese remainder decomposition of the finite quotient between the bounds to take the prescribed submodules. Unimodularity follows locally. This supplies the desired class in $A$.

Omitting the bit at $\delta$ identifies this kernel with $B=\mathbf F_2^{(H)}$, since the omitted bit is determined by parity. The kernel annihilates $J$ by the cube-zero property of the ambient fundamental ideal. Split the discriminant map linearly by taking binary Pfister forms for the basis. The additive space is now $\mathbf F_2\oplus V\oplus B$, the first bit being the coefficient of the identity. The product on the last two summands is determined by $V\times V\to B$. For finite vertex sets $X,Y$ representing the graph coordinates in $V$, the bit at a vertex $s$ is
$$
 1_X(s)\,|Y\cap N_H(s)|+1_Y(s)\,|X\cap N_H(s)|\pmod2
$$
by formula (1) below. Neither extra bit in $V$ enters it. This description depends only on the graph, proving the other direction of the isomorphism assertion.

## 3. Reverse interpretation

All coordinates are expressible in $\mathcal L(G)$. A finite subset of $H$ is three finite subsets of the original vertex set, one for original vertices and one for each of the two private copies, with finitely many bits for the extra vertices and their leaves. Adjacency uses a fixed case distinction. Parity of an intersection with a neighborhood uses parity on each of the three finite subsets after restriction by the adjacency formula, plus the extra bits. Addition is symmetric difference. The displayed product and ordinary scalar action give all ring operations.

Both interpretations have fixed size. Represent bits by sets constrained to be empty or a singleton of a chosen vertex. Use a fixed tuple of such bits for finite tags to avoid expanding quantifiers by cases. Name intermediate term values by fresh variables with one defining graph constraint each inside the atomic comparison. Equalities on quotient sorts are extensional. These conventions give polynomial translations.


---

# An arithmetic Witt subring of a decidable Witt ring

Research note. Informal proof, pending independent audit and priority review. All Witt rings below are classical rings of nonsingular quadratic forms modulo metabolic forms.

## The result

Let $k=\mathbb Q(i)$ and $\mathcal O=\mathbb Z[i]$. For a set $D$ of odd prime ideals let $R_D$ be the localization of $\mathcal O$ inverting $2$ and all primes of $D$.

**Theorem.** For every computable countably infinite simple graph $G$ there is a computable set $D$ of prime ideals of density zero such that $W(R_D)$ interprets the graph $G$ together with its finite subsets and membership. The interpretation uses fixed first-order formulas in the pure ring language, independent of $G$. The construction is uniform in a decision algorithm for adjacency on $\mathbb N$.

In particular one can choose $D$ so that the first-order theory of $W(R_D)$ has the degree of true arithmetic. Yet $W(R_D)$ embeds into $W(\mathbb Q(i))$, whose first-order theory is decidable by *The first-order theory of the Witt ring of a number field*. Other computable sets of prime ideals of density zero yield elementary subrings isomorphic to the ambient Witt ring by *When localizing a number ring preserves its Witt theory*.

The central point is that the primes in $D$ can be recognized through the multiplication of forms without adding a predicate to the ring.

## 1. Prescribing a graph of quadratic residues

From $G$ form a graph $H$ by adding two private leaves at each original vertex. Each leaf has just the edge to its own original vertex. Call the original vertices centers. Enumerate all vertices of $H$ effectively.

We choose a distinct odd principal prime ideal for each vertex $v$, with generator $\pi_v$ a square in the unique dyadic completion of $k$. At every pair of distinct chosen primes impose that $\pi_v$ is a nonsquare at the prime of $w$ exactly when $v,w$ are adjacent in $H$.

At a finite stage prescribe nonsquare or square unit residues at each earlier prime, according to adjacency, and prescribe residue $1$ modulo a sufficiently high dyadic power to force a local square. The Chinese remainder theorem supplies a simultaneous unit residue class for that modulus. The ray class theorem gives infinitely many principal primes with a generator in the required class. Indeed a prime in the ray class of the principal ideal of a representative has such a generator. Hilbert reciprocity makes the reverse residue bits agree, since the two primes involved are the only possible places of nontrivial pairing. There is no real place and the two generators are dyadic squares. Compare the classical rational-prime graph construction in [Cameron, *The Random Graph Revisited*](https://www.math.uni-bielefeld.de/~rehmann/ECM/cdrom/3ecm/pdfs/pant3/camer.pdf).

Search for generators in order of increasing norm subject to each new norm being strictly larger than the previous one and greater than $2^n$ at step $n$. This is effective over the Gaussian integers. The resulting set $D$ is decidable by running the construction up to the queried norm, and has density zero since there are only $O(\log X)$ chosen prime ideals of norm at most $X$.

## 2. The multiplication table of even forms

Write $A=W(R_D)$ and view it in $W(k)$. To see injectivity, if a nonsingular form is Witt trivial generically, intersect a generic Lagrangian with the original module. This saturated half-rank submodule is a direct summand over the principal ideal domain $R_D$ and equals its orthogonal complement, proving triviality over $R_D$.

Let $J$ be the even-dimensional classes in $A$. The ambient ring has characteristic two, because $-1$ is square, and its fundamental ideal $I$ satisfies $I^3=0$. Indeed every three-fold Pfister form is isotropic by Hasse–Minkowski and the local dimension bound, hence hyperbolic. It follows that $J$ is defined in $A$ by $x^3=0$, since odd-dimensional classes remain odd on cubing.

The signed discriminants of classes in $J$ are exactly the subgroup of $k^\times/k^{\times2}$ generated by the classes of the $\pi_v$, the Gaussian units and a generator of the dyadic prime. Indeed a nonsingular form is unimodular at every prime outside the inverted set. Unique factorization gives this list of generators of the possible discriminants. Conversely all listed elements are units in $R_D$, and so is each product. The binary form $\langle1,-a\rangle$ realizes the class of such an $a$.

Write $c_v(x)\in\mathbb F_2$ for the exponent of $\pi_v$ in the signed discriminant of $x\in J$. All these vectors have finite support, and every finite-support vector occurs. We do not assume the individual functions $c_v$ are definable.

In the ambient $I^2$, the Clifford invariant identifies elements with finite even sets of places via quaternion supports. The product of two even forms has quaternion class the Hilbert symbol of their signed discriminants. These identities follow by expanding even classes into binary Pfister forms and using $I^3=0$, local classification and Brauer–Hasse–Noether. The dyadic generator and Gaussian units pair trivially with each other, by reciprocity since only one dyadic place exists. They also pair trivially with every $\pi_v$, since $\pi_v$ is a square at the dyadic place and only its own prime remains. Every self-pairing is trivial because $-1$ is square.

Thus for $x,y\in J$ the support vector of $xy$ in the ambient $I^2$ is exactly

$$
\sum_{\{v,w\}\in E(H)}
\big(c_v(x)c_w(y)+c_w(x)c_v(y)\big)(e_v+e_w),
\tag{1}
$$

where $e_v$ denotes the single-coordinate bit at the prime of $v$. Only finitely many terms contribute even if degrees in $G$ are infinite. In particular different support vectors give different ring elements. This argument needs no diagonalization of arbitrary unimodular forms over $R_D$, and makes no surjectivity claim about its degree-two invariants.

## 3. Recognizing the centers

For $x\in J$ consider $m_x:J\to A$ given by multiplication by $x$. The condition that $m_x$ have rank one over $\mathbb F_2$ says its image has exactly two elements. This is a fixed first-order condition in $A$.

**Lemma.** The elements with rank-one multiplication are precisely those whose vector $c(x)$ is supported on a nonempty subset of the two leaves at one center.

If a center $v$ occurs in $c(x)$, multiply by the vectors of its two separate leaves. The two products have supports $e_v+e_{\ell_1}$ and $e_v+e_{\ell_2}$, which are independent. Hence rank one is impossible. If $c(x)$ is supported on leaves only, (1) expresses $m_x(y)$ as the sum over centers $v$ with some selected leaf of

$$
c_v(y)\sum_{\ell\text{ selected at }v}(e_v+e_\ell).
$$

The inner sums are nonzero and independent because each has its own leaf coordinates. The coefficients $c_v(y)$ are freely assignable on this finite set. This proves the lemma.

Two rank-one elements have the same kernel on $J$ precisely when their leaves have the same center. Thus the quotient of rank-one elements by equality of kernels interprets the center set. If $z$ represents a center $v$, the test $zx\ne0$ is exactly $c_v(x)=1$. Consequently all finite subsets of centers, with membership, are represented by elements $x\in J$, modulo equality of these membership tests.

## 4. Recovering adjacency

For distinct interpreted centers $v,w$ ask if there are $x,y\in J$ representing the singleton sets $\{v\}$ and $\{w\}$ with $xy=0$. This holds exactly when $v,w$ are nonadjacent.

For nonadjacent centers use the two pure center vectors with no leaves. Conversely if $v,w$ are adjacent, their center contribution to (1) is $e_v+e_w$. The only remaining contributions can come from edges to private leaves. Each such edge has its own unique leaf coordinate, so cancellation of all leaf coordinates forces every leaf-edge contribution to vanish. The center contribution then remains nonzero. This proves the interpretation.

## 5. True arithmetic

Take a computable graph with the extension property, for example the graph on natural numbers in which $i<j$ are adjacent exactly when bit $i$ of $j$ is one. Every pattern of adjacency to finitely many vertices occurs at infinitely many new vertices, by choosing sufficiently large integers with the prescribed bits.

With all finite subsets available, interpret natural numbers by their cardinalities. Two finite sets have the same cardinality precisely when a third finite set disjoint from both induces a perfect matching to each by adjacency. This means that each auxiliary vertex has exactly one neighbor in each original set and each original vertex has exactly one auxiliary neighbor. For existence choose a bijection fixing the intersection and then use the extension property. Addition is disjoint union after passing to equicardinal copies. For multiplication take disjoint copies of both sets and a third set with exactly one vertex per ordered pair, each new vertex adjacent to exactly its two assigned endpoints among the two copies. This is first-order expressible and the extension property realizes the construction. Thus the ring interprets standard arithmetic.

Conversely $R_D$ is computable by unique factorization and the decision test for $D$. Since it is a principal ideal domain, its Witt classes can be enumerated by nonsingular symmetric matrices of unit determinant in the sense that the determinant is a unit. Equality can be decided over $k$ by injectivity and ordinary quadratic form algorithms. Hence the ring has a computable presentation and its complete theory reduces to true arithmetic. This proves the degree assertion.

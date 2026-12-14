# Arithmetic from a single decidable relation of rational sections

**Research note.** This is a written proof proposal. No priority claim, independent review or formal verification is asserted.

## A binary relation on complex numbers

There is a fixed polynomial $F(u,v,s,t,X)$ with integer coefficients homogeneous in $X$ with the following property. On
$$
U=\mathbb C\setminus\{0,1728,6912/31\},
$$
draw an arrow $u\to v$ precisely if the hypersurface $H_{u,v}$ defined by $F$ has a point over $\mathbb C(s,t)$. All these hypersurfaces are smooth, geometrically integral and of fixed degree and dimension. They have ample canonical bundle, index one, and lines over the henselized local rings at all nongeneric points of the base $\mathbb P^1\times\mathbb P^1$ in their closures.

* For algebraic inputs $u,v$, existence of an arrow is decidable.
* Using only the arrows, without any field operations, named elements or auxiliary predicates, one can interpret $(\mathbb N,0,1,+,\times)$ by **primitive positive formulas**. The domain, equality on representatives, constants and graphs of operations are definable by finite conjunctions of arrow conditions with existential quantifiers. Each number is represented by a dense set of algebraic constants.
* Deciding the truth of primitive positive sentences is computably enumerable complete. The full first-order theory is Turing equivalent to true first-order arithmetic.
* The same complexity statements hold for the expansion of the field of complex numbers by this relation, taking it to be false outside $U^2$. In fact its entire existential theory, allowing negated atomic formulas, is computably enumerable complete.

In particular the difficulty of the existential theory can arise solely from the search for compatible parameters, even when individual section existence at algebraic parameters is decidable.

## Realizing a computable graph

Let $D$ be any directed graph with countably many vertices, numbered effectively by the natural numbers, and computable edge relation. Use *Every computably enumerable degree in one hypersurface family* [Dg], replacing its relation (1) by
$$
p,q\text{ primes},\qquad D(c(p),c(q)),
$$
where $c$ is the first coordinate of a computable bijection from primes to pairs of natural numbers. This relation is computably enumerable, so the same construction applies by the Davis–Putnam–Robinson–Matiyasevich theorem. Each parameter $u$ which is the invariant of an elliptic curve related to the fixed curve by a prime-degree isogeny acquires a unique vertex number $c(p)$ by [P]. The parameters for each vertex are algebraic and dense by the Hecke equidistribution argument of [Dg]. The resulting arrows are exactly all arrows between copies of the corresponding vertices of $D$. Every other parameter is isolated. For algebraic inputs the recognition algorithm of [Dg] computes the vertex numbers or detects the isolated parameters outside the coding. This proves the decision assertion for any such graph.

## A graph for arithmetic

Take the following countable list of vertices.

* There is a number vertex $N_a$ and an equality vertex $I_a$ for each $a\in\mathbb N$, with $N_a\to I_a$.
* For each ordered pair $(a,b)$ take addition and multiplication vertices, each with three distinct private slot vertices. Draw arrows from each operation vertex to its three slots. From each slot draw one arrow to the corresponding number in the ordered triple $(a,b,a+b)$ or $(a,b,ab)$.
* Assign roles for numbers, equality vertices, addition vertices, multiplication vertices and each of the three slot positions. Give $N_0$ and $N_1$ the additional respective roles for zero and one.

To label each role use two directed cycles of prime lengths, taking all these primes pairwise distinct. For each of the two cycles draw arrows from one chosen vertex to every vertex carrying this role. The cycles are disjoint from all previously listed vertices. There are no additional arrows. All vertices have computable descriptions and can be numbered computably with computable inverse, and the edge relation is decidable.

A closed walk of length $p$ for one of these primes lies on the corresponding cycle. Indeed the graph outside the cycles is acyclic, arrows leaving a cycle never return, and a closed walk on a directed cycle has length divisible by the cycle length. This remains true after replacing vertices by their sets of representatives, by projecting walks. Conversely every representative of a cycle vertex starts a closed walk of the designated length, since all arrows between copies are available. Thus membership in such a cycle is defined by a primitive positive formula, allowing repeated vertices in a walk.

The formula for a role asks that its argument receive an arrow from a member of each of the two designated cycles. The only common targets are exactly the intended role, since the cycles have no arrows between them. Hence all the roles are defined without parameters.

The number role is the interpretation domain. Two numbers have equal value precisely when they have arrows to a common equality vertex. The zero and one roles specify individual equivalence classes. For addition, require a vertex with the addition role and three outgoing arrows to vertices in the respective slot roles, with arrows from those vertices to the three input and output representatives in order. Use the same formula with the multiplication role for multiplication. These are the required primitive positive definitions. They are invariant under the equality relation on representatives.

## Complexity and the complex field

By replacing arithmetic terms by their graphs, Diophantine sentences over the natural numbers reduce to primitive positive sentences about arrows. The Davis–Putnam–Robinson–Matiyasevich theorem gives computably enumerable hardness. The interpretation of full arithmetic sends unrestricted first-order arithmetic sentences to sentences about arrows, giving the stronger lower bound there.

To see the upper bounds even in the expanded field, all arrows are supported on pairs of algebraic numbers. Let $M$ be the algebraic closure in $\mathbb C$ of the rational function field over $\overline{\mathbb Q}$ on a countably infinite algebraically independent set. This is an elementary substructure of the expanded field. For a formula with finitely many parameters from $M$, a witness in $\mathbb C$ can be moved into $M$ by a field automorphism fixing those parameters and all algebraic numbers. Indeed, if algebraic over the generated field it is already in $M$. Otherwise choose a transcendental replacement in $M$ over that field and extend the correspondence using transcendence bases and algebraic closure. Such automorphisms preserve the arrows. This proves the Tarski–Vaught criterion.

The resulting countable structure admits a computable presentation in which algebraicity over $\mathbb Q$ is decidable and algebraic elements can be recovered as exact algebraic numbers. Here is one construction to specify the effectiveness required. Start from the computable field $\overline{\mathbb Q}(T_1,T_2,\ldots)$ with a splitting algorithm. A given polynomial uses finitely many variables, and after clearing denominators and taking the primitive part it can be factored by coefficient comparison with bounded multidegrees over the computable algebraically closed field $\overline{\mathbb Q}$. Adjoining further independent variables preserves irreducibility. Take a computable algebraic closure with computable embedding [R]. For each element enumerate monic polynomials over the embedded base until finding one that annihilates it. Factor this polynomial over the base and test the factors to recover its minimal polynomial. The element is algebraic over $\mathbb Q$ precisely if the minimal polynomial is linear with constant root in $\overline{\mathbb Q}$, since this subfield is algebraically closed. The arrow relation is therefore computable by the first part of the proof. Any isomorphism to $M$ respecting the algebraic constants transports the computed arrows correctly.

Existential truth in a computable structure is computably enumerable by enumeration of witnesses. Its first-order theory reduces to true arithmetic by coding the computable relations and operations and quantifying over natural-number codes. This gives the upper bounds. The pure arrow language on $U$ is obtained by relativization to the cofinite set $U$, which is definable by rational constants and inequations in the field. All four assertions follow.

## References

* [Dg] *Every computably enumerable degree in one hypersurface family*, accompanying note.
* [P] *Prime isogeny degrees as the exact section locus of a single hypersurface family*, accompanying note.
* [M] Yu. Matiyasevich, *Hilbert's Tenth Problem*, MIT Press, 1993.
* [R] M. O. Rabin, *Computable algebra, general theory and theory of computable fields*, Transactions of the American Mathematical Society 95 (1960), 341–360.

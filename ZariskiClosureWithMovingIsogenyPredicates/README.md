# Polynomial-time Zariski closure with moving isogeny predicates

Write $O(a)$ for the set of finite complex $j$-invariants geometrically isogenous to an elliptic curve of $j$-invariant $a$. Fix bounds on the number of complex variables, on the degrees of input polynomials and on the individual algebraic degrees of the anchors $a$. The anchors may vary independently. An input is any Boolean combination of

$$
F(x_1,\ldots,x_n)=0,\qquad x_i\in O(a),
$$

where the forms are rational polynomials in ordinary binary encoding. Algebraic anchors are given by minimal polynomials and isolating data. There is no bound on the number of anchors, atoms or negations.

**Theorem.** Assume [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). In deterministic polynomial time one can compute the Zariski closure of the complex solution set as a list of irreducible algebraic varieties over $\overline{\mathbb Q}$. In particular one can decide existence, compute the dimension of the closure and list all solutions if the set is finite. The closure of any coordinate projection can also be computed in polynomial time.

The number of components can depend on the formula. Their individual degrees and degrees of their fields of definition are bounded in terms only of the fixed parameters. The polynomial-time claim permits hardwired constants for those parameters. Without fixed parameter bounds the same procedure is effective using the explicit mixed Shimura data of the assumed theorem.

This is a written conditional result about existential tests and closures. The context includes [Scanlon on expansions of the complex field by special predicates](https://arxiv.org/abs/2508.17485). The main issues here are the moving anchors, the bit cost of recovering constant coordinates and the treatment of negative predicates. Subtracting two Zariski closures would generally give an incorrect answer.

## A positive intersection in a product of orbits

First let $Y\subseteq\mathbb A^l$ be an irreducible closed variety of bounded degree over a field of bounded degree. Assign one anchor $a_i$ to every coordinate and write $\Omega=\prod_i O(a_i)$. Take $K$ to contain the coefficients of $Y$ and these $l$ anchors. Its degree is bounded since $l$ is bounded. We claim that

$$
\overline{Y\cap\Omega}
$$

is a union of boundedly many varieties of a particularly simple form. Each is a product, after permuting coordinates, of constants in the assigned orbits and free one-dimensional modular blocks. A free block is an irreducible modular curve in a product of $j$-lines, with all coordinates nonconstant and mutually isogenous. A single unrestricted $j$-line is also a block. The assigned anchors within a block must be mutually isogenous.

To prove the claim apply Theorem 1.1 to $Y'=Y\times\{(a_i)_i\}$ inside $Y(1)^{2l}$ with the usual affine embedding. Write $r$ for the number of distinct non-CM isogeny classes among the anchors. For $p\in Y\cap\Omega$, the point $(p,a)$ has special closure of dimension $r$. This follows from the [description of special subvarieties of products of modular curves](https://math.mit.edu/~drew/vantage/HabeggerSlides.pdf#page=24) as products of fixed CM coordinates and modular blocks. Its defect, the dimension of the special closure minus its own dimension, is $r$.

Choose a maximal irreducible closed subvariety $Z$ of $Y'$ through that point with defect at most $r$. This is an optimum in the sense of Theorem 1.1, since any strict enlargement has defect greater than $r$. In its special closure $S_Z$, at least $r$ distinct free modular blocks contain anchor coordinates. Fixing the anchors makes every such block zero-dimensional, since the coordinate projections have finite fibers. Thus $\dim Z\le\dim S_Z-r$. Equality is forced. It follows that $Z$ is a full irreducible component of the fiber of $S_Z$ at the anchors. Its projection to the original coordinates is exactly a product as claimed. Since $p$ lies there, the fixed values and the assignments on the free blocks pass the indicated orbit tests.

Conversely, a product of this form contained in $Y$ and passing those tests has dense intersection with $\Omega$. Each isogeny orbit is infinite. For example take a complex uniformization with period ratio $\tau$ in the upper half-plane and use $j(m\tau)$ for positive integers $m$, unbounded as $m$ tends to infinity. The projection of a free block to one coordinate contains an open subset of the line, and the other coordinates are automatically isogenous to it. Infinitely many points on an irreducible curve are dense. Taking products proves the converse.

## Finding the products in polynomial time

Let $D$ be the degree bound for $Y$ and let $R$ be the recursive bound in Theorem 1.1 for $Y'$ of degree at most $D$. All the required optima have degree at most $R$ and there are at most $R$ of them. The family of optima is Galois invariant over $K$ because special subvarieties are carried to special subvarieties. They are algebraic here also directly from the fiber description. Consequently any constant coordinate $z$ in a required product satisfies

$$
[K(z):K]\le R.
$$

For a free block project onto its first coordinate and any other coordinate. The closure of the image is an irreducible modular correspondence $\Phi_N=0$, whose degree in either variable is $\psi(N)\ge N$. Projection cannot increase degree, so $N\le R$. The block is an irreducible component of the simultaneous modular equations to its first coordinate, since their fibers over that coordinate are finite. Thus the free blocks to try come from a fixed finite list independent of all coefficient heights.

For each constant coordinate it remains to list the elements $z\in O(a_i)$ of bounded absolute degree. If $B$ is the input bit length, the least isogeny degree is $O((1+h(a_i))^2)=O(B^2)$, with constants depending on the degree bounds. Indeed the curves can be defined over a common number field of bounded degree. Apply [Gaudron and Rémond, Theorem 1.4](https://arxiv.org/abs/1105.1230) and the [comparison with $j$-height in Pazuki](https://arxiv.org/abs/1611.01094). Equivalently, a bound by a constant times $(1+h(a_i)+h(z))^2$ suffices since the isogenous heights differ by at most $9.204+12\log N$ for a least degree $N$, giving the same conclusion. The least isogeny is cyclic since a noncyclic kernel contains full prime torsion.

Compute $\Phi_N(a_i,T)$ through this level bound, factor over the bounded-degree anchor field and retain roots of the required bounded absolute degree. This is deterministic polynomial time by polynomial factorization over number fields and the polynomial-in-$N$ modular polynomial construction detailed in the [moving plane curve calculation](../IsogenyCoincidencesOnMovingPlaneCurves/). Root height and bit lengths stay polynomial by the factor height bounds. The same computation decides whether two input anchors are isogenous. In particular no separate CM test is needed to implement the proof.

Try every assignment of constants and free blocks, retaining exactly the products contained in $Y$ and passing the orbit tests. The arity is bounded, so this is a polynomial search. Discard duplicates and nonmaximal products. By the two directions just proved it returns the desired closure. This subroutine also tests density.

## Negative predicates on coordinates left free

Consider one irreducible closed variety $V$ with a nonempty Zariski open subset $W\subseteq V$. A set $I$ of its coordinates must belong to assigned orbits. Each coordinate outside $I$ must avoid a finite list of orbits. Project to $I$ by $\pi$ and put $Y=\overline{\pi(V)}$. For empty $I$ the base is a point.

Use the preceding subroutine for $Y$. If the resulting closure $C$ is proper in $Y$, recurse on the irreducible components of $V\cap\pi^{-1}(C)$ with the open restrictions inherited from $W$. This loses no solutions and strictly lowers dimension. Thus suppose the assigned points are dense in $Y$.

For each remaining coordinate $x_j$ set

$$
Y_j=\overline{(\pi,x_j)(V)}\subseteq Y\times\mathbb A^1.
$$

There are two cases.

1. If $\dim Y_j=\dim Y$, apply the positive subroutine to $Y_j$ with the previous assignments and each forbidden orbit for $x_j$ in turn. If the result equals $Y_j$, the entire branch has no solutions. Indeed irreducibility forces $Y_j$ itself to be one product in the description above. The last coordinate must either be a constant in the forbidden orbit or share a modular block with an assigned coordinate. A free block consisting of that coordinate alone would raise dimension. In both cases every point whose base coordinates pass their assignments violates the exclusion. If the computed closure is proper, its projection to $Y$ has smaller dimension. Avoiding that proper closed projection closure suffices to satisfy this exclusion.
2. If $\dim Y_j=\dim Y+1$, then $x_j$ varies freely in the sense of being transcendental over the base function field. The exclusion of a countable set from this coordinate can be imposed on general fibers.

If the branch has not been discarded, its solutions are dense in $V$. Indeed intersect $W$ with any further nonempty open subset of $V$. Remove the pullbacks of all proper projection closures from case 1. On a further nonempty open, the map to the smooth locus of $Y$ is smooth, and for all coordinates in case 2 the differential along the fiber is nonzero. This follows from generic smoothness and separability in characteristic zero applied to the dominant maps to $Y$ and $Y\times\mathbb A^1$. The image contains a nonempty open of $Y$ by constructibility. Choose an assigned base point there by density. At any point of this open source above it, the fiber is smooth and the irreducible fiber component through the point has every case 2 coordinate nonconstant. A nonempty open in this component cannot be covered by countably many proper closed subsets over $\mathbb C$. Hence all the forbidden values in case 2 can be avoided simultaneously. This proves density, even when the general fiber has several components.

## Arbitrary Boolean input and bit bounds

First group all anchors by isogeny using pairwise tests. For each variable choose one of the listed classes or the option of avoiding all of them. There are polynomially many choices because the variable count is fixed. This determines all orbit literals, positive and negative.

For the polynomial tests, the set of input polynomials vanishing at a point is determined by a basis of its linear span in the space of degree-bounded polynomials. That space has fixed dimension. Enumerate all subsets of that size or smaller, declare every polynomial in their span zero and require the rest nonzero. Empty patterns do no harm. Keep the patterns that satisfy the original Boolean formula. Decompose the common zero locus into irreducible varieties and impose all the inequations as open conditions, discarding components on which a required inequation vanishes identically. Apply the preceding recursion.

For clarity about complexity, the algebraic operations after the modular searches are in bounded dimension and bounded degree. A bounded basis suffices for each family of equations of bounded degree. Projection closures, intersections, component decompositions and containment tests have bounded degree and use polynomial bit complexity in this regime. One way to see the assertion for geometric decomposition is to use uniform degree bounds for set-theoretic equations of components, from Bézout and projection. In a fixed degree space encode each component by the reduced echelon basis of its vanishing subspace. Being a maximal irreducible closed subset of the given variety is an algebraically constructible condition on these parameters, by bounded-degree decomposition and quantifier elimination over algebraically closed fields. In detail one can test reducibility by testing a covering by two proper closed subsets of bounded defining degree, since the components of every parameterized candidate have bounded degree. Maximality can be tested among irreducible candidates since all actual components are included. The finitely many echelon bases thus form a zero-dimensional constructible set of bounded complexity. Fixed-size elimination followed by rational factorization and root isolation recovers them in polynomial bit time. These operations require only bounded-degree coefficient fields at each call.

Each recursive restriction uses a product from the positive subroutine, so the additional constants have bounded degrees over the current coefficient field. The number adjoined in a single call is bounded, and recursion depth is at most the ambient dimension. A simultaneous compositum of all input anchors is unnecessary. All degree bounds along the recursion are fixed, all coefficient bit lengths stay polynomial, and polynomial branching at bounded depth preserves polynomial time. Finally discard redundant components. Projection and taking closure give the same final closure whether performed on the solution set or on its closure. A finite closure in affine space is discrete in the induced Zariski topology, so in that case the returned points are exactly the solutions.

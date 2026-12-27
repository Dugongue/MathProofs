# Testing arbitrary special-linear tensor roots with one ordinary isomorphism pair

Work over a number field $K$ with the algebra $A$, Galois field $L$, dimension $D$, and tensor $T_r$ of *Local fibers and arbitrary tensor roots at every power*. Take the field and model in explicit bases. Dimensions and polynomial bounds below refer to the expanded tensor format. The input $X$ is a three-tensor of side $D^r$, with no transporter supplied.

**Theorem.** Each of the following questions reduces to one ordinary three-tensor isomorphism pair over $K$ of polynomial size, constructible in deterministic polynomial time.

1. Does $X$ lie in the ordinary orbit of $T_r$ and have a special-linear equivalence to $S^{\otimes r}$ for some arbitrary three-tensor $S$ over $K$?
2. Given two inputs in this ordinary orbit, is there a transporter between them with any specified determinant triple?

The orbit condition in the first question can equivalently be promised by local ordinary equivalence everywhere, by the descent theorem of the companion note. The first question allows roots with no prescribed orbit. It is distinct from the question of whether two already specified tensors have equivalent powers.

## Recognition and transport without a supplied frame

Put $N=D^r$. As in *A single ordinary isomorphism test for norms down nonnormal towers*, find invertible left and right slices and form the unital product. For completeness, on an isotope of our model the singular choices in each input are a union of at most $N$ geometric hyperplanes, because invertibility is tested on residue coordinates. The curve $(1,t,\ldots,t^{N-1})$ therefore succeeds among $N(N-1)+1$ distinct integers. With choices $a,b$, use $X(R_b^{-1}x,L_a^{-1}y)$, where $R_b,L_a$ are the two slices. This gives an explicit isotopy and a unital algebra isomorphic to the model whenever the orbit condition holds. Reject failed steps or failure of associativity or commutativity.

The trace pairing of the regular representation recovers the radical $J$ as its kernel. Indeed on each local factor it induces the separable residue trace pairing multiplied by the length, nonzero in characteristic zero. Factor the étale quotient and lift its coefficient algebra through the nilpotent ideal by simple-root lifting. Compare the residue fields and the tangent ranks to the predicted list from $A^{\otimes r}$, including the single scalar block. All positive-rank residue fields must be isomorphic to $L$.

Here is the step needed when the tangent rank $i$ is unbounded. In a local factor with radical $I$ and coefficient field identified with $L$, let $V=I/I^2$ and form
$$
M=\ker(\operatorname{Sym}^2_L V\longrightarrow I^2/I^3).
$$
In the model, $M$ is precisely the span of the squares of the $i$ preferred basis vectors, viewed as symmetric matrices on the dual space. Require dimension $i$. Find a nonsingular $B\in M$ by the same moment curve argument in a basis of $M$, since in the model singularity is the union of coordinate hyperplanes. Then
$$
\{CB^{-1}:C\in M\}\subseteq\operatorname{End}_L(V)
$$
is the full diagonal algebra in the unknown tangent basis. Its primitive idempotents recover the desired lines. Equivalently choose an element with $i$ distinct eigenvalues by the moment curve, avoiding at most $\binom i2$ hyperplanes, and factor its characteristic polynomial over $L$. For $i=1$ simply use the whole line. Require split simple spectrum and check the squares of the recovered directions lie in $M$.

Lift each direction to a square-zero element by the successive linear corrections of the companion note. On a model block they always succeed: if $u=X_j b+c$ with $b$ invertible and both coefficients independent of $X_j$, the condition $u^2\in I^{k+1}$ forces $c\in I^k$ by the coefficient $2bc$. Thus a correction in $I^k$ exists regardless of previous choices. Finally check the squarefree monomials form a basis and that the resulting algebra map preserves multiplication. These checks give an explicit isomorphism or a valid rejection.

We use here the standard polynomial-time factorization algorithms over number fields, as in the cited tower note. Trace kernels, powers of ideals and field-linear systems use ordinary linear algebra. To specify coefficient control, bases for ideal powers can be selected from products of the original basis elements of length at most $N$, keeping a spanning subset at each step. A primitive element of the quotient can likewise be selected on a moment curve by separating the geometric embeddings. Its coefficient lift can be taken by polynomial Chinese remaindering: for separable polynomial $f$ of that generator find $p(Z)$ of degree below $N\deg f$ with $p(Z)=Z\bmod f$ and $p^{(j)}(Z)=0\bmod f$ for $1\le j<N$. These linear conditions interpolate constant jets at the distinct roots, so $f(p(Z))=0\bmod f^N$. This works on any chosen lift of the generator.

For the square-zero corrections use fixed linear right inverses on the images of the maps $2u_1(-):I^k/I^{k+1}\to I^{k+1}/I^{k+2}$, where $u_1$ is the initial lift. They do not depend on later corrections. The correction in degree $k$ is a linear combination of products of previous terms of degrees $a,b\ge1$ with $a+b\le k+1$. When a tree of such products is expanded, a node of degree $k$ has children of total weight at most $k-1$ for weight $j-1$ on degree $j$. Positive-weight branching nodes are thus at most $k-1$, and chains with only one positive child have length at most $k$ by strict descent. Hence each term has polynomially many factors from a fixed polynomial list of linear maps and constants. Clearing common denominators and bounding the logarithm of the number of expanded terms by the tree size times a polynomial gives polynomial bit lengths. The final multiplication table and all change-of-basis determinants have polynomial bit lengths as well.

## The single ordinary test

Use the recovered transporter from $T_r$ to $X$ with determinants $(x,y,z)$ and put $c=xy/z$. By arbitrary-root cancellation and the power law of the companion note the first test is exactly
$$
c\in N_{L/K}(L^\times)(K^\times)^r.
$$
No local solvability test or computation of a class group is required. For the second question compose with the two computed identifications, adjusting the prescribed determinants by their determinant ratios. The new $xy/z$ must be a norm.

For clarity, realize the first equation by field-valued multiplication unknowns $u\in L^\times$ and $v\in K^\times$ and the requirement
$$
\left(\prod_{\sigma\in\operatorname{Gal}(L/K)}\sigma(u)\right)v^r=c.
$$
For the second omit $v^r$. All conjugates are explicit by factoring a defining polynomial over $L$. On each field slot force the unknown linear map to commute with multiplication by a primitive generator, hence to be multiplication by an invertible field element. Linear arrows for the automorphisms and field inclusions prescribe images, bilinear multiplication arrows prescribe products, and a final mark one versus $c$ pins the result. Introduce a separate copy per port with identity arrows equating occurrences of a variable. Pack the slots in a direct sum marked by the coordinate algebra acting by projections, with the shift of the coordinate idempotents forcing them individually fixed. Sum the disjoint gates of each type into one relation as in the tower note. This gives a constant number of relations of order at most three. [Theorem 4.1 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/pdf/2306.03135) gives the single ordinary pair. An early rejection uses a zero versus nonzero pair.

This is a reduction on a specified family with arbitrarily large local-global obstructions. The recognition argument uses the split diagonal space of quadratic relations in each local algebra and does not apply to arbitrary tensors.

# Tensor isomorphism at bounded slice rank

Let $F$ have odd order $q$. Write $n$ for the largest side of a trilinear form. A cover of cost $s$ consists of subspaces in its three argument spaces, of total codimension $s$, on whose product the form vanishes. Minimum cost equals slice rank over $F$, by expanding in adapted bases.

**Theorem.** Suppose one of two same-format input forms has slice rank at most $s$. The following conclusions hold against an arbitrary second input.

* Isomorphism and a witnessing triple reduce deterministically to $q^{O((s+1)^6)}$ simultaneous matrix congruence instances of polynomial size. The overhead is $q^{O((s+1)^6)} n^{O(1)}$. No decomposition or distinguished subspaces are inputs. In particular there is a randomized fixed-parameter search algorithm for fixed odd $q$.
* On negative instances ordinary Polynomial Calculus has refutation degree $O(q(n+(s+1)^4))$ on the cubic action and inverse matrix systems with field equations. Thus for fixed odd $q$ the linear degree bound holds even for slice rank growing as $O(n^{1/4})$.

Use coefficient comparison in $T'(g_1x,g_2y,g_3z)=T(x,y,z)$, both inverse identities per mode and $u^q=u$ on entries. The second assertion concerns the finite-field version of the program of [Galesi, Grochow, Pitassi and She](https://arxiv.org/abs/2305.19320). Slice rank permits unbounded flattening ranks in all three directions. Take a direct sum of three full-rank square matrices tensored with one-dimensional factors in three different positions.

Only quotient maps are enumerated. Their lifts, which may require linearly many field elements even at bounded slice rank, enter a simultaneous quadratic problem.

## 1. A cover respected by every isomorphism

Assume $1\le s\le 3n$, using $s=1$ also for zero forms. In one mode let $E_t$ span the vectors whose contraction matrix has rank at most $t$. In a cover of cost at most $s$ every vector of the cover space $K$ in this mode has contraction rank at most $s$, since the matrix vanishes on the other two cover spaces.

Construct a set $S$ meeting every affine space of codimension at most $s+1$. In dimension $b$, use the vectors
$$
 (\operatorname{Tr}_{L/F}(y x^j))_{0\le j<b},\qquad x,y\in L,
$$
where $L/F$ has the first positive extension degree giving size greater than $(b+1)q^{s+1}$. For any independent list of at most $s+1$ rows, the corresponding polynomials evaluated at some $x$ are linearly independent over $F$. Avoid the roots of all nonzero $F$-linear combinations. Nondegeneracy of trace now gives the claim by varying $y$. Enumeration and even construction by testing monic polynomials and trial division cost $q^{O(s+1)} n^{O(1)}$. Every affine coset of $K$ is affinely spanned by its intersection with $S$, since any proper affine hyperplane in it misses a parallel translate there.

Let $H_t$ span just the members of $S$ passing the rank test. Thus
$$
 K\subseteq H_s,\qquad H_t\subseteq E_t\subseteq H_{t+s}\quad(t\ge s).
$$
The last inclusion uses the whole coset through each passing vector, whose ranks are at most $t+s$. Use the same threshold on both inputs in this mode. Among $t=s,2s,\ldots,(2s+1)s$ find a step with $H_t=H_{t+s}$ on both inputs. If both have small covers, the two chains have at most $2s$ strict increases altogether. Failure therefore certifies a negative answer. At the chosen step use $H=H_t$. Even if just the first tensor has small slice rank, an isomorphism would imply small covers for both, hence must identify the chosen spaces since they then equal $E_t$. The choice of step may depend on the pair.

Restrict the form to the three spaces $H_i$. Replace each by its radical $R_i$ for this restriction, the kernel of its flattening. The restricted flattening in mode one has rank at most $s+2st_{\max}$, where $t_{\max}=(2s+1)s$. Indeed extend bases of $K_i$ to $H_i$ by at most $s$ passing vectors per mode. The first complementary vectors contribute at most $s$ to the image dimension. On $K_1$ the output vanishes on $K_2\times K_3$ and is determined by contractions against the complementary vectors of modes two and three. Each of these maps has rank at most $t_{\max}$. The other modes obey the same estimate. Thus $R_i$ form a cover, each of codimension at most $b_0=2s+2st_{\max}$. Reject incompatible dimensions or excessive codimensions. Every possible isomorphism preserves the chosen spaces.

## 2. Retaining the unknown lifts

Enumerate invertible maps on the quotients by $R_i$ and identify corresponding quotients $Q_i$ via one guess. Choose arbitrary splittings. The sought maps on $V_i=R_i\oplus Q_i$ have form
$$
 (r,a)\longmapsto (P_i r+U_i a,a)
$$
with $P_i$ invertible. Use primed spaces for the output. Introduce
$$
 W=F\oplus\bigoplus_i\big( R_i\oplus\operatorname{Hom}(Q_i,R_i)\big)
$$
with coordinates $(t,(r_i,D_i)_i)$. For every triple $a_i$ of basis vectors or zero of $Q_i$, put on $W$ the quadratic form
$$
 t^{-1}T\big((r_i+D_i a_i,t a_i)_{i=1}^3\big).
$$
This is polynomial division by a formal variable. The cover kills the constant term in $t$.

Use a diagram of spaces $F,W,V_i$, with projection $W\to F$, all arrows $W\to V_i$ given by $(r_i+D_i a,t a)$ for $a=0$ or a basis vector, and all quotient coordinate maps $V_i\to F$. Require commuting invertible maps of diagrams and preservation of the labelled quadratics on $W$. Also preserve the square on $F$. The scalar map is a sign, which we normalize to one by multiplying every map by this sign. Commutation forces the displayed triangular maps on $V_i$ and on $W$ forces
$$
 r_i'=P_i r_i,\qquad D_i'=P_i D_i+tU_i,\qquad t'=t.
$$
Now an isomorphism of tensors preserves the quadratics by substitution. Conversely put $t=1,D_i=0$ and let all $r_i$ vary. The tested vectors span each $V_i$ independently, giving the tensor identity.

For reduction to symmetric isometry take two copies of the primal diagram and one copy of its dual spaces. Pair each primal copy separately with the dual by labelled symmetric off-diagonal forms per vertex. Intersecting their radicals over vertices for one copy isolates the opposite primal copy. Within each primal copy the individual radicals then isolate the vertex summands by intersecting over all other vertices. The induced dual quotient forces equal primal maps on the two copies and inverse transposes on that quotient. Use additional symmetric off-diagonal arrow forms pairing $Ax_v$ with a dual vector at $w$ for each arrow $A:v\to w$, and quadratics on the first primal copy. Evaluating on one primal and one dual vector recovers commutation regardless of any shear of the dual. Conversely block diagonal maps suffice. Thus [Ivanyos and Qiao](https://arxiv.org/abs/1708.03495) supply randomized polynomial-time search. The enumeration costs at most $q^{3b_0^2}$ and the diagram is polynomial in $n$.

## 3. Degree bookkeeping for the intrinsic spaces

Use the exact spaces $E_s$ in each mode for the degree proof. Their codimensions are at most $s$ on the source, and the radical argument applies with $t_{\max}=s$ because the spaces are spanned by passing vectors. This saves two powers of $s$ in the enumeration cost measured in field coordinates.

These constraints cost only $O(qn)$ degree. Specialize the image of a fixed vector in a mode. For each possible image use the indicator product of $1-(\ell-c)^{q-1}$ on the corresponding linear coordinates $\ell$. Their sum is one and multiplication by the indicator kills each specialization equation modulo the field axioms. These identities follow by univariate division and $\ell^q=\ell$. A derivation under a specialization can therefore be multiplied throughout by its indicator at additive cost $O(qn)$, then summed. This applies also to deriving a common equation.

Under this specialization the two contraction matrices are related by invertible left and right maps. Unequal ranks give a degree $O(n)$ contradiction by taking a minor of order one greater than the smaller rank and expanding by Cauchy–Binet. The reverse identity uses the inverse equations. Substituting equal entries in a minor costs at most a constant times its order by telescoping products. Thus every passing source vector maps into the target span, by deriving the corresponding linear equations in all branches. Repeat with inverse maps, whose reverse cubic equations follow by contraction with the three inverses in constant degree. A dimension mismatch contradicts the resulting rectangular inverse equations by the same minors. These arguments are repeated separately, so degrees take a maximum. On the restricted spaces the cubic transport and inverse identities now hold by block substitution. Contracting a radical vector and cancelling the other two restricted invertible maps gives the linear equations for radical preservation in both directions. Again unequal dimensions are impossible.

Branch only on the induced forward quotient entries by the indicator method, at additive cost $O(q(s+1)^4)$. Singular guesses contradict invertibility by a constant kernel vector. For an invertible guess the inverse quotient maps are fixed too. In each branch the diagram maps and their inverses are affine linear in the original forward and reverse entries, by applying the formula of Section 2 in each direction. All commutation, inverse and quadratic equations follow in constant additional degree. For the quadratics just compare coefficients after formal substitution into the cubic identities and shift the index of the power of $t$ down by one. The field equations for new entries follow by Frobenius linearity. It remains important to control degree by the original side, since $W$ may be much larger.

## 4. A multiplicity bound for the quadratic problem

We give the argument in detail. It adapts the semisimple quotient method for finite-field matrix congruence to a diagram with a large vertex. Background on the algebra with involution used here appears in [Ivanyos and Qiao](https://arxiv.org/abs/1708.03495).

Double the diagram by adjoining a dual vertex for each vertex and a reversed transpose arrow for each arrow. Add each polarized quadratic as an arrow from its vertex to its dual, fixed under arrow reversal. This gives two representations $A,B$ with canonical identifications with their duals. A morphism has one linear map per vertex commuting with every arrow. Write $\dagger$ for reversing a morphism by transposing its maps at paired vertices. An isometry is precisely an invertible morphism with inverse its adjoint. Indeed the dual maps then are the inverse transposes. The branch equations give the morphism equations for both directions in bounded degree, using inverse transposes on dual vertices and cancelling one invertible matrix in each quadratic equation.

Every nonzero direct summand of either representation has a nonzero space at some vertex of dimension at most $n$ (taking $n\ge1$). The outgoing maps from $W$ to the small vertices are jointly injective by the evaluations at zero and basis vectors and the projection. The transpose maps onto the dual of $W$ have images spanning it. A projector zero at the small vertices must consequently vanish. Thus every indecomposable has multiplicity at most $n$ in either representation, even though the auxiliary dimension can be quadratic.

Here are the algebraic details of the degree argument. In the finite-dimensional endomorphism algebra of $A\oplus B$ pass to the quotient by its Jacobson radical. By Krull–Schmidt and the semisimple quotient theorem this is a product of matrix rings over finite extension fields $K$ of $F$, one per indecomposable type, with the two object projections of ranks the respective multiplicities. Indeed projections onto indecomposable summands are primitive by locality of their endomorphism rings, remain primitive modulo the nilpotent radical, and equivalence of such projections lifts since inverses modulo a nilpotent ideal lift. The finite division rings are fields.

All these operations on morphisms are linear readouts. Formally project the forward and reverse variables onto the two morphism spaces by fixed linear projections. The differences are in the span of the linear morphism equations, so inverse and adjoint identities hold for the projected variables in bounded degree. In a quotient factor with unequal multiplicities this gives rectangular inverses over $K$, contradicted by minors in degree $O(n+1)$. Computations with extension coefficients descend by expanding lines in an $F$-basis, keeping original variables.

If multiplicities agree, fix an isomorphism $\phi:A\to B$ of representations. In $E=\operatorname{End}(A)$ put $h=\phi^\dagger\phi$ and use $*$ for its adjoint involution. For the projected reverse map $R$, the element $L=R\phi$ satisfies $L^*L=h$ in bounded degree. An actual solution gives the isometry $\phi L^{-1}$. It suffices to solve modulo the radical $J$ of $E$. Indeed $J$ is involution stable. For a unit lift $L_0$ of a solution, $(L_0^{-1})^*hL_0^{-1}=1+j$ with $j$ self-adjoint nilpotent. Take the self-adjoint polynomial square root with constant term one by recursively equating coefficients and dividing by two. Multiplying $L_0$ on the left by this root solves the equation.

On a pair of exchanged simple factors the norm equation is soluble by taking one component of $L$ to be the identity and solving for the other. On a fixed matrix factor of size $r$ over $K$, the involution is adjoint to a nonsingular symmetric, alternating or Hermitian form. Indeed after removing transpose and the induced field automorphism the remaining automorphism is inner by Skolem–Noether. Squaring the involution gives a defining matrix equal to its conjugate transpose up to a scalar, normalized in the nontrivial field case by Hilbert 90. The equation asks for equivalence of the defining form and that form multiplied on the right by $h$. Alternating forms and finite-field Hermitian forms are unique in fixed dimension by hyperbolic reduction and orthogonalization with surjective field norm, respectively. Symmetric forms over an odd finite field are classified by dimension and determinant square class. To see the latter, diagonalize and scale entries to one or a fixed nonsquare. A pair of nonsquares can be removed because every element is a sum of two squares by counting, and the two rows $(x,y),(-y,x)$ have equal norm.

Consequently a negative branch has a symmetric factor with $\det h$ nonsquare. Taking determinants gives $(\det L)^2=\det h$ in degree $O(r+1)$. Let $d=[K:F]$. We have $rd\le n$ since the division field acts in the semisimple multiplicity description with at least $d$ dimensions per indecomposable at any nonzero small vertex. More explicitly, the endomorphism ring of one such indecomposable is local with residue $K$, and each composition factor of the nonzero vertex space as a module over this ring has $F$-dimension $d$.

Apply each conjugation of $K/F$ to the coefficients of the determinant identity and multiply the identities, at degree $O(rd+1)$. This gives $P^2=c$ with $P$ the product of the conjugate determinant polynomials and $c$ the field norm of $\det h$, a nonsquare in $F$ by the cyclic group formula. The polynomial $P$ has coefficients in $F$ and degree at most $rd$. Thus $P^q=P$ follows from the field axioms in degree at most $qrd$ by replacing the variables' $q$-th powers. But $P^q=c^{(q-1)/2}P=-P$, giving a contradiction. All polynomial products invoked above expand by ordinary variable multiplications and linear combinations within the stated degree. This proves the claim.

The randomization is used only by the algorithm for matrix isometry. The degree proof is existential. Neither conclusion covers unrestricted slice rank at the same cost.

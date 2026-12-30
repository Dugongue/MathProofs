# Extracting nilpotent marks by deflating three adjoint algebras

Work over $K=\mathbf F_4$ with $\bar z=z^2$. Use covariant three-tensors and independent isometries of perfect Hermitian forms. Each mode may have a named orthogonal decomposition into nondegenerate color spaces, preserved by comparisons. Measure determinants on these colors in the given bases. For the single-cube problem the colors are initially trivial.

We give a deterministic polynomial-time construction removing all noncommutative matrix factors of the three unitary pair adjoints at once. It produces a compressed colored tensor comparison and an exact formula for the original determinant profile. It also produces a Hermitian square-zero mark on the original measured space retaining the entire profile under comparison to the conjugate. On the single-cube promise we obtain either an immediate positive answer or a three-step mark leaving at most one measured copy per compressed space. No presentation or comparison is used to find the marks. The remaining spaces need not be small.

The starting points are *Determinant constraints on adjoint multiplicity spaces*, which normalizes ordinary adjoints on radical layers via decision queries on center labels, and *Reading the last determinant through a nilpotent matrix of index three*. Here we use algebras with involution and lift grouped matrix units to actual operators without choosing any center matching.

## 1. Pair algebras

Let $B$ be concise, meaning the action map from each single-mode endomorphism space to tensors is injective. Balanced cubes are concise. For each edge $p=ij$ with $i<j$ form
$$
 A_p=\{(x,y):x_i B=y_j B,\quad x_i^*B=y_j^*B\},
$$
where $x,y$ respect colors, subscripts specify the mode and $*$ denotes Hermitian adjoint. The second set of equations is linear after coefficient conjugation. Use ordinary multiplication on the first component and opposite multiplication on the second. Moving products across modes proves closure. Componentwise adjoint is an involution conjugating scalars. Both projections are faithful.

Two incident edges act by commuting algebras on their common mode. Indeed move both actions to the other two modes where they commute, then use conciseness. For $u=(x,y)\in A_p$ with $u^*u=1$ the actions $x,y^{-1}$ at the respective endpoints give a unitary automorphism of $B$. It acts on $A_p$ by conjugation by $u$ and trivially on the other pair algebras. Any comparison induces isomorphisms of all three algebras with involution.

## 2. Lifting grouped matrix units

For one edge write $A=A_p$ with radical $J$, stable under $*$. Construct
$$
 A/J=\prod_j M_{d_j}(E_j)
$$
over finite extensions $E_j/K$. Use the algebra decomposition of Rónyai as stated in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), including the deterministic bound in fixed characteristic. The regular representation suffices.

Choose matrix units so that involution sends each unit to its transpose in the corresponding factor. For exchanged factors simply define the second set using the involution. On a fixed factor the center involution $\sigma$ extends conjugation on $K$. The extension degree over $K$ is odd, and $\sigma$ is the unique order-two field automorphism. The involution is $X\mapsto H^{-1}X^{\sigma\mathsf T}H$. Indeed composing with field transpose gives an inner automorphism, as seen by transporting a basis via images of the first-column matrix units. The implementing matrix is found by linear equations with solution space of dimension one over the center. One has $H^{\sigma\mathsf T}=\lambda H$ with $\lambda^\sigma\lambda=1$. Multiplying $H$ by the unique square root of $\lambda$ makes it Hermitian.
 It has an orthonormal basis by splitting off nonisotropic vectors and using square roots in the fixed field. If all diagonal entries vanish, test sums of two basis vectors with coefficients one and a nonfixed scalar at a nonzero off-diagonal entry. This gives the required units in polynomial time.

Use **one** abstract matrix factor for each distinct size. Write
$$
 C=\prod_{d\text{ occurring}} M_d(K).
$$
Embed $C$ unitally in $A/J$ using the same entries on all size-$d$ factors, with conjugate transpose on $C$. This embedding lifts to a unital embedding with involution in $A$.

Work successively from $A/J^l$ to $A/J^{l+1}$ with square-zero kernel $I$. Take a unital linear lift $f$ of the current homomorphism. The error $D(x,y)=f(x)f(y)-f(xy)$ lies in $I$, a $C$-bimodule via $f$. Use
$$
 \sum u\otimes v=\sum_d\sum_{a=1}^d e_{a1}^{(d)}\otimes e_{1a}^{(d)}.
$$
It satisfies $\sum uv=1$ and $\sum xu\otimes v=\sum u\otimes vx$. For $b(x)=\sum uD(v,x)$ we get
$$
 x b(y)-b(xy)+b(x)y=D(x,y)
$$
by these identities and associativity on $f(v)f(x)f(y)$. Thus $t=f-b$ is a unital homomorphism. The map $t^\#(x)=t(x^*)^*$ is another such lift. Since $I^2=0$, every affine combination of the two is multiplicative. For $\omega\in K\setminus\mathbf F_2$ take $\omega t+\bar\omega t^\#$ to preserve the involution.

## 3. Exact alignment

Call a comparison normalized if it takes all chosen units of the three copies of $C$ to the corresponding units at the target. Mismatched sets of sizes preclude comparisons.

**Lemma.** Any comparison can be normalized by composing with unitary pair automorphisms on the target.

Indeed the transported and target embeddings of $C$ agree up to unitary conjugation modulo $J$. On every simple factor their matrix units differ by conjugation, since the matrix units on either side constitute one full frame over the center. On a fixed factor the conjugator $z$ satisfies $z^*z$ scalar by compatibility with adjoints, so rescaling by a square root in the fixed field makes it unitary. On two exchanged factors choose one conjugator arbitrarily and its inverse adjoint on the other.

Any quotient unitary lifts to a unitary. Start with an invertible lift $z$. If $z^*z=1+D$ with $D\in J^l$, right multiplication by $1-\omega D$ improves the congruence to $J^{l+1}$ since $\omega+\bar\omega=1$. Iterate to termination.

Now let $\alpha,\beta:C\to A$ be two embeddings with involution agreeing modulo $J$. The element $z=\sum\beta(u)\alpha(v)$ from Section 2 is one modulo $J$ and satisfies $z\alpha(x)=\beta(x)z$ by the tensor identity. Thus $z^*z$ commutes with $\alpha(C)$ and the same correction makes $z$ unitary while retaining the intertwining. Section 1 makes the corrections independent on different edges. This proves the lemma.

Write $\Delta$ for the subgroup of all color determinants generated by the unitary pair automorphisms. We give it explicitly. For one simple factor $j$ use the multiplicity $m_j$ of its natural module on each endpoint color, counting all radical layers and using the opposite representation on the second endpoint. These numbers are obtained by ranks of first diagonal matrix units on the layers divided by $[E_j:K]$.

For each orbit of the involution on simple factors take a generator of $\Delta$ given on each first-endpoint color by $\omega^{\sum_j m_j}$, summing over that orbit, and on each second-endpoint color by $\omega^{-\sum_j m_j}$. Use one elsewhere. Indeed on each layer the determinant contribution of a unit is the norm to $K$ of the determinant on the factor, to the corresponding multiplicity power, inverted at the second endpoint. For exchanged factors the determinant norms are equal, since the second is the conjugate inverse of the first over $K$, and every value occurs by norm surjectivity. For a fixed factor of degree $e$ over $K$, the center norm to $K$ on the unitary scalar group of order $2^e+1$ is onto. Its exponent is $(2^e+1)(2^e-1)/3$ with $3\nmid 2^e-1$ since $e$ is odd. Use a diagonal unitary with one such entry. The unitary lifting just proved gives all these choices.

A useful variant concerns any grouped block-diagonal subalgebra $C_0\subseteq C$ obtained by partitioning each matrix index set into consecutive intervals. A unitary modulo $J$ commuting with $C_0$ lifts to a unitary commuting with $C_0$. Indeed use the tensor $\sum u\otimes v$ of Section 2 for $C_0$ itself, with the chosen embedded matrix units. For a lift $z$, replace it by $\sum uzv$. This retains the residue, commutes with $C_0$ and admits the same unitary correction.


## 4. The smaller comparison

Write $E^p_{ab}(d)$ for the embedded units of size $d$ at either endpoint of $p$, transposing indices on the second endpoint to give ordinary multiplication. They have adjoints $E^p_{ba}(d)$, and on the tensor they move to $E^p_{ba}(d)$ on the opposite endpoint. In a mode with color $\mu$ incident to edges $p,q$ put
$$
 W_{\mu,d,e}=E^p_{11}(d)E^q_{11}(e)V_\mu .
$$
There is an orthogonal identification
$$
 V_\mu=\bigoplus_{d,e} K^d\otimes K^e\otimes W_{\mu,d,e},
 \qquad e_a\otimes e_b\otimes w\mapsto E^p_{a1}(d) E^q_{b1}(e) w .
 \tag{1}
$$
Indeed the products of diagonal units are orthogonal self-adjoint idempotents summing to one. The adjoint identities show the displayed maps are isometric with the restricted metrics on the $W$ spaces.

Project all three modes onto the sums of the $W$ spaces, giving a tensor $B^\circ$ with named colors $(\mu,d,e)$. Recover $B$ by repeating matching edge indices. On each edge the sizes and coordinate indices must agree between endpoints and coefficients are constant in that common index. Moving diagonal units across the edge proves the matching condition. Moving off-diagonal units equates coefficients at any two matching indices. These arguments are independent on the three edges. In particular $B^\circ$ is concise since a vanishing contraction extends by zero on the other coordinates to one of $B$.

**Profile theorem.** For two inputs use primes for the target. Reject mismatched edge sizes or compressed color dimensions. For each $\mu$ let $P_\mu$ be the basis matrix in (1) from chosen bases of $W_{\mu,d,e}$. The original determinant profile is precisely
$$
 \Delta\cdot\left\{
 \left(\frac{\det P'_\mu}{\det P_\mu}
       \prod_{d,e}(\det h_{\mu,d,e})^{de}\right)_\mu:
 h B^\circ=(B')^\circ\text{ by colored isometries}
 \right\}.
 \tag{2}
$$
Indeed normalized comparisons are exactly the maps $I_d\otimes I_e\otimes h_{\mu,d,e}$ on (1), by the matrix unit equations and the reconstruction. The determinant follows by direct sums and repetitions. Section 3 proves every comparison normalizes up to $\Delta$ and every correction in $\Delta$ is available, including simultaneous corrections on different endpoint colors.

**Remaining algebras.** The colored unitary pair adjoints of $B^\circ$ all have commutative semisimple quotient. More precisely for edge $p$ its compressed algebra is isomorphic to
$$
 \prod_d e_{11}^{(d)} A_p e_{11}^{(d)}
$$
with the units embedded as in Section 2.

To see this, lift a compressed adjoint to its operators on the first coordinate of edge $p$, zero on the remaining coordinates of that edge. Repeat identically on every coordinate of the other incident edge at each endpoint. This gives a pair in the indicated corners by the matching-index description, also for adjoints since (1) is isometric. Conversely corner elements commute with all units on the other incident edge, hence act by identical maps on those repeated copies. Restricting to the compressed spaces recovers precisely a colored adjoint. These operations are inverse and respect products. The radical in each corner is the corner of $J$, since it is nilpotent and the quotient is a product of fields by the choice of units.

## 5. A square-zero operator without loss of determinant choices

Partition the $d$ indices on every edge into consecutive pairs and a final singleton if needed. Use the corresponding subalgebra $C_0$ of Section 3. Group the coordinates $(a,b)$ in (1) by their two intervals. In each rectangle of area two or four, list its cells lexicographically and group them in consecutive pairs. On every such pair apply
$$
 L=\begin{pmatrix}1&1\\1&1\end{pmatrix}
$$
tensored with the identity of $W_{\mu,d,e}$. Use zero on a singleton rectangle. This defines an actual Hermitian square-zero operator $N_\mu$ in the original space, of rank
$$
 \sum_{d,e}\lfloor de/2\rfloor\dim W_{\mu,d,e} .
$$
There is just one singleton cell when $d,e$ are both odd and none otherwise. Each operator belongs to the algebra generated by the two incident $C_0$ actions on its color. All normalized comparisons carry these operators simultaneously to their target counterparts.

Moreover **all original determinant tuples remain attainable** after requiring their transport. In each simple factor of $A/J$ take a scalar on one interval and the identity elsewhere, respecting the involution by using norm-one scalars on fixed factors and inverse adjoints on exchanged factors. Since the interval length is one or two, its determinant norm still runs through all of $K^\times$ by Section 3. These elements commute with $C_0$ and lift to unitaries commuting with it. They realize every correction in $\Delta$ while preserving all $N_\mu$, proving the claim by (2). The proof does not assert that the correcting comparisons are descent involutions.


## 6. Application to comparison with the conjugate

Use the promise of *One determinant on a balanced cube with a binary presentation*. In particular the ordinary unitary comparison exists and its second and third determinants are always one. Use the conjugates of all source choices at the target. Thus Section 5 gives literal equations $g N_\mu=\bar N_\mu g$. If $\Delta$ has a nontrivial first projection, the answer is positive by the order three of $K^\times$. Otherwise $\Delta$ is trivial by the promises, and normalized comparisons alone realize the exact profile.

In this latter case use (1) on mode one and instead partition the $de$ coordinates into triples followed by a remainder. On each triple take the binary symmetric matrix
$$
 L_3=vw^{\mathsf T}+wv^{\mathsf T},
 \qquad v=(1,1,0)^{\mathsf T},\quad w=(0,0,1)^{\mathsf T}.
$$
Its square is $vv^{\mathsf T}$ and its cube zero. Use $L$ on a final pair and zero on a singleton, in each case tensored with the multiplicity identity. Every normalized comparison transports this Hermitian mark, which therefore retains the whole profile. By the chain quotient formula in *Reading the last determinant through a nilpotent matrix of index three* the remaining measured dimension is
$$
 \sum_{3\nmid de}\dim W_{\mu,d,e}.
$$
Equivalently apply (2) to the compressed comparison. Only the colors in this sum matter. Their determinant weights are one or minus one modulo three, and the additional known scalar is $\overline{\det P_\mu}/\det P_\mu$. This reduction uses ordinary comparisons throughout and does not need a binary descent of the compressed tensor.

**Logarithmic layers suffice.** There need be no bound on this sum if each relevant compressed color has an explicit transported filtration with individual dimensions of successive quotients $O(\log N)$ for original input length $N$. For example use the radical of the algebra generated by the two incident compressed adjoint actions restricted to that color. The algebra and radical are transported by every compressed comparison, so their radical-power filtration is available. No bound on its number of layers or on the number of color labels is needed.

Use subspace inclusions and quotient projections as marks. In adapted bases the determinant is the product on layers with the known ratio of target to source basis determinants. On each layer attach its graded exterior algebra, with its multiplication and degree-one and top-line inclusions. This is polynomial size by the individual bound. The induced map on the top line acts by the required determinant and all linear maps of the layer extend. Use tensor products and duals of lines to multiply and invert the scalars, fixing the final line vector against the required calibrated multiple. For the Hermitian forms the coefficient square is realized on the span of the basis squares in the symmetric square. These ordinary named data pack into one explicit three-tensor pair by *One three-tensor carrying three arbitrary determinant characters* with trivial output characters. This proves the sufficient condition by a polynomial-time many-one reduction.

The construction does not force a rank decrease when both incident adjoint algebras already have commutative semisimple quotients. Large residual multiplicities are then possible, and no general reduction to ordinary comparison is asserted.

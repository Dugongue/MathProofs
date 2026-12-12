# Linear information in the bilinear transporter equations

Fix $k=\mathbb F_q$ and write a tensor as $A\in V_1\otimes V_2\otimes V_3$. Use the natural action on each factor. The unknown maps to $B$ are $X_i$ and the auxiliary variables are $Y_i=X_i^{-\mathsf T}$. The equations are
$$
 X_i Y_i^{\mathsf T}=Y_i^{\mathsf T}X_i=I,\qquad
 (X_i\otimes X_j\otimes 1) A=(1\otimes1\otimes Y_l^{\mathsf T}) B
$$
where the slots in the last equation are reordered as $(i,j,l)$. Use all three choices. These are equivalent to ordinary tensor transport. They have degree at most two. They keep the distinction between the unknown maps and their contragredients. All powers and equalities in polynomial spaces below are formal.

The following construction specializes the approximate categories of [Derksen](https://arxiv.org/abs/1012.2081). We include the arguments needed for the determinant calculation. For the tensor proof-complexity setting see [Galesi, Grochow, Pitassi and She](https://arxiv.org/abs/2305.19320).

## 1. Building an algebra and a comparison space

Fix a degree $d\ge2$. In polynomials of degree at most $d$, start with the displayed equations moved to the left. Include the field equations $z^q-z$ for each entry variable when $q\le d$. Include also the equations obtained by exchanging the inputs and substituting the inverse tuple $(Y_i^{\mathsf T},X_i^{\mathsf T})$. Close the span under multiplication by a variable whenever the result has degree at most $d$, iterating to stability. This includes multiplying lower-degree consequences after cancellation. Denote the resulting subspace by $J_{AB}$. It vanishes on genuine rational solutions. For fixed $d$ this uses polynomial time by ordinary linear algebra.

Let $W$ be the direct sum of the empty word $k$ and all tensor words of length at most $d$ on the six spaces $V_i,V_i^*$. The tuples act on these by the corresponding tensor products of $X_i,Y_i$, with identity on the empty word. Write $\rho$ for this block matrix of polynomials. Every monomial of degree at most $d$ occurs among its entries. Define
$$
 M_{AB}=\{\,\lambda(\rho): \lambda\text{ linear on polynomials of degree at most }d,\ 
 \lambda(J_{AB})=0\,\}.
$$
Here $\lambda$ is applied entrywise. A genuine transporter gives such a matrix by evaluation. A general member need not come from a point. No normalization of $\lambda(1)$ is required.

**Composition lemma.** $M_{BC}M_{AB}\subseteq M_{AC}$. Also $R=M_{AA}$ is a unital algebra, and taking the transpose and interchanging letters with their duals preserves $R$.

To prove composition, substitute $X_i=Z_i X'_i$ and $Y_i=D_i Y'_i$, where $(Z,D)$ denotes the second arrow and $(X',Y')$ the first. A polynomial of degree $e$ has separate degrees at most $e$ in the two tuples. Each substituted inverse equation is a sum of an inverse equation of one arrow and a left and right multiple of an inverse equation of the other. For example
$$
 Z X'Y'^{\mathsf T}D^{\mathsf T}-I
 =Z(X'Y'^{\mathsf T}-I)D^{\mathsf T}+ZD^{\mathsf T}-I.
$$
For the tensor equation apply $Z_i,Z_j$ to the first equation and then apply $Y_l'{}^{\mathsf T}$ in the remaining slot to the second. The two intermediate terms cancel. The reversed equations work in reverse order. Field equations use Frobenius additivity and $u^qv^q-uv=(u^q-u)v^q+u(v^q-v)$.

Thus the substituted generators lie in
$$
 J_{BC}\otimes P_d+P_d\otimes J_{AB},
$$
where $P_d$ denotes the polynomial space. For the closure step, a member of this sum lying in $P_e\otimes P_e$ belongs already to
$$
 (J_{BC}\cap P_e)\otimes P_e+P_e\otimes(J_{AB}\cap P_e).
$$
Indeed take the kernel of the tensor product of the two quotient maps restricted to $P_e$. Hence multiplication by the substituted variable is allowed whenever $e<d$, even following degree cancellation. Applying the two functionals proves the assertion since $\rho$ on a composite is the product of the two word matrices. Evaluation at the identity gives the unit. The inverse substitution preserves the self equations and acts as the indicated transpose on word matrices. This proves the lemma.

## 2. A reference matrix without an isomorphism search

If $g$ transports $A$ to $B$, composition in both directions gives
$$
 M_{AB}=\rho(g)R .
$$
We can find an invertible $P$ generating this right $R$-module without finding $g$. Use the standard deterministic fixed-field finite-algebra algorithms for the radical $I$ and matrix units modulo $I$ from [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). Write
$$
 R/I=\prod_j\operatorname{Mat}_{t_j}(E_j)
$$
with finite extension fields $E_j$. Put $M=M_{AB}$. In $M/MI$, for each factor take an $E_j$-basis $u_1,\ldots,u_{t_j}$ of the part cut out on the right by $e_{11}$, requiring this dimension. In that component $\sum_i u_i e_{1i}$ is a generator by multiplication by matrix units. Lift the sum over factors to $P$. The quotient by $PR$ equals its own product with the nilpotent ideal $I$, hence vanishes. Check invertibility and $M=PR$. A failed dimension or matrix test excludes isomorphism, since any generator of $\rho(g)R$ differs from $\rho(g)$ by a unit. A passing test alone does not imply isomorphism. One can begin with an ordinary TI query.

Consequently each true comparison has the form
$$
 \rho(g)=P r,\qquad r\in R^\times .
$$
Here $P$ is a block matrix indexed by the words. Its blocks need not satisfy the tensor product identities. In particular its determinants cannot simply be reported as the answer.

## 3. A bound from the number of quadratic forms

Restrict $R$ to the direct sum of the six one-letter spaces, calling the image $R_1$. This is the joint linear relaxation of the maps and their contragredients. It can also be obtained using only the linear entries of $\rho$. Its involution $*$ is transpose with each natural space interchanged with its dual. Let $r_{\rm inv}$ be the dimension of the span of the scalar quadratic forms given by the entries of
$$
 a a^*,\qquad a\in R_1
$$
using coordinates in any basis of $R_1$. Thus $r_{\rm inv}$ counts independent homogeneous quadratic parts of the inverse equations after the linear restrictions. It is not the number of free variables or the number of equations before restriction. Equivalently it is the dimension of the space spanned by the matrix coefficients of this quadratic map in its input monomials, by matrix row rank equals column rank.

**Width bound.** If $\operatorname{Mat}_t(E)$ occurs in $R_1/\operatorname{rad}R_1$, then
$$
 r_{\rm inv}\ \ge\ [E:k]\ t(t-1)/2 .
$$

Indeed pass to the semisimple quotient, which inherits the involution since the radical is preserved. Lifting by a linear section and projecting the output cannot increase coefficient rank. Extend scalars to an algebraic closure, which preserves rank. A field factor of degree $e$ gives $e$ matrix blocks of size $t$. The involution permutes all blocks in orbits of size one or two. Different orbits use disjoint variables and independent output spaces. A paired orbit contributes at least $t^2$, since fixing one component to identity lets the product attain any matrix on the other. For a single block the involution has form $X\mapsto H^{-1}X^{\mathsf T}H$ with $H$ symmetric or alternating. Indeed composing with transpose gives an automorphism of a full matrix algebra, implemented by a basis change as one sees by transporting matrix units. Squaring the involution forces $H^{\mathsf T}$ proportional to $H$ with multiplier of square one. The map after an output change is $XH^{-1}X^{\mathsf T}$. Choose two row vectors pairing nontrivially under $H^{-1}$ and place them at any distinct row positions. Subtract the two one-row results. This isolates a nonzero matrix supported on the corresponding off-diagonal pair. These give at least $t(t-1)/2$ independent outputs in every characteristic. Summing by orbits proves the bound, also if some conjugate blocks pair with blocks of a different rational factor.

Every simple factor occurring on a natural mode is a factor of the semisimple quotient of $R_1$. In particular if $r_{\rm inv}=O((\log N)^2)$ for input length $N$, all factors relevant on natural modes have matrix size $O(\log N)$. The [determinant procedure](Charges.md) therefore works. This transfers a small-obstruction argument to the transporter problem without counting arbitrary bilinear solutions. It also allows the refined condition $t=O(\log N)$ on the relevant blocks individually when their aggregate contribution is much larger.

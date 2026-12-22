# Polynomial-space outputs in the dimension of an automorphism group

Let $k$ be any fixed field. The input is a nonzero homogeneous multilinear polynomial $F$ given as an explicit list of its monomials, each with coefficient one. Its apolar algebra is
$$
A_F=k[t_1,\ldots,t_n]/\{g:g(\partial)F=0\}.
$$
The algebra is given by this inverse system, with no multiplication table in the input.

**Theorem.** Computing either $\dim_k\operatorname{Der}_k(A_F)$ or $\dim_k\Omega_{A_F/k}$ is complete for polynomial-space functions of polynomial output length under polynomial-time metric reductions. Even the second least significant bit is PSPACE-complete under deterministic logspace many-one reductions. Hardness holds on absolutely irreducible inputs, simultaneously over all fields. In characteristic zero the same statements hold for the dimension of the algebraic group of algebra automorphisms over the algebraic closure.

Here $\Omega$ denotes Kähler differentials. In positive characteristic the derivation dimension measures the tangent dimension at the identity of the automorphism scheme. We do not identify that number with its geometric dimension.

The starting points are the Jacobian calculation in [A finite test for apolar algebras with a fixed tail](https://github.com/panamesaasem/some-problems/blob/fb1664a01c328b83e7551bb18db8e15aa26db578/topics/artin-gorenstein/fermat-tails.md) and the [output packing theorem](../DerivativeDimensionWords/Packing.md). The new step here is to isolate algebra length in a dimension of derivations by tensoring with an auxiliary algebra of length divisible by a large power of two and odd derivation dimension.

## The dimension as one difference of ranks

Write $A=A_F$, $I$ for the annihilator ideal, $H$ for the space of all derivatives including $F$, and $a=\dim H=\dim A$. Pair $t^\alpha$ with $X^{[\beta]}$ by $\delta_{\alpha\beta}$, where brackets indicate the dual basis. Since $F$ is multilinear its ordinary derivative span agrees with the span obtained by lowering these indices without multiplicities. Thus $H=I^\perp$ by the perfect pairing on $A$ given by the top coefficient $(gh)(\partial)F|_{0}$. In particular $A$ is local graded Gorenstein, generated in degree one, with socle in degree $\deg F$. Each $t_i^2$ belongs to $I$.

Define $R_i X^{[\alpha]}=(\alpha_i+1)X^{[\alpha+e_i]}$, dual to formal differentiation in $t_i$, and put $T=H+\sum_i R_i H$. The linear map $I\to A^n$ taking formal gradients modulo $I$ has kernel $T^\perp$ in the polynomial ring. Its image therefore has dimension $\dim T-a$. All pairings can be computed through degree $\deg F+1$, since larger degrees lie in the kernel. The image is already an $A$-module by the product rule, so its cokernel is $\Omega_{A/k}$. Frobenius duality identifies $\operatorname{Hom}_A(\Omega_{A/k},A)$ with the vector-space dual of $\Omega_{A/k}$. Consequently
$$
 d(A):=\dim_k\operatorname{Der}_k(A)=\dim_k\Omega_{A/k}=(n+1)a-\dim T .
$$
Both ranks on the right have matrices with polynomial-space entry access and at most exponential dimensions. Index the rows by derivative subsets and an optional raising operation, the columns by monomials. Entries are integers between zero and two reduced in $k$. The [implicit rank algorithm](../GeometricIPSAndDerivativeBits/RankBits.md) applies unchanged, since a factor two in the entry bound leaves the determinant bit estimate $O(N\log N)$ for order $N$. This gives the upper bounds. In characteristic zero Cartier's smoothness theorem for finite type group schemes identifies the dimension of the automorphism group with its tangent dimension. Its tangent vectors are derivations by expanding an automorphism modulo the square of the deformation parameter. Field extension preserves these linear dimensions.

## Two operations on the input

Write $a(A)$ for length and $e(A)$ for embedding dimension. Write $c(A)$ for the dimension of the space of constant parts of derivations, the image of the map sending a derivation to its composite with the residue map on the maximal ideal. This image lies in the dual of the cotangent space. Put $d_0(A)=d(A)-c(A)$.

Products of forms on disjoint variables give tensor products of their apolar algebras by the factorization of the perfect pairing. For $A,B$ of this kind
$$
 d(A\otimes B)=a(B)d(A)+a(A)d(B),\qquad c(A\otimes B)=c(A)+c(B).
$$
Indeed a derivation is determined freely by the two restrictions, which range over $\operatorname{Der}(A)\otimes B$ and $A\otimes\operatorname{Der}(B)$ by taking coefficients in a basis of the other factor. Constant parts on the two cotangent summands are independent.

For a degree-$s$ squarefree monomial let the algebra be $U_s$. Its length is $2^s$, and $e(U_s)=s$. In characteristic two one has $d(U_s)=s2^s$ and $c(U_s)=s$. Otherwise $d(U_s)=s2^{s-1}$ and $c(U_s)=0$. These follow by differentiating the only relations $t_i^2=0$.

A sum of forms of common degree $s\ge3$ on disjoint variables gives their connected sum $C=A\mathbin{\#}B$. The unit and socle are each identified, the positive interior degrees are direct sums, and mixed positive products vanish. This follows directly by applying the differential operators to the sum, normalizing top operators to value one. Thus $a(C)=a(A)+a(B)-2$ and $e(C)=e(A)+e(B)$. We claim
$$
 c(C)=0,\qquad d(C)=d_0(A)+d_0(B)+e(A)e(B)-1
$$
provided at least one summand admits a maximal-ideal-preserving derivation acting by one on the socle.

For a derivation of $C$ apply the product rule to $xy=0$ for $x\in A_1,y\in B_1$. The degree-one parts force both constant components to vanish. Hence the maximal ideal and its annihilator, the socle, are preserved. For arbitrary positive $x$ from $A$ its derivative's interior component in $B$ multiplies $B_1$ into the socle, so lies in $B_{s-1}$ by perfect pairing and generation in degree one. The same holds in reverse. The cross components vanish on products of positive elements from one factor. Thus the internal restrictions, retaining the shared socle, are derivations preserving the two maximal ideals and agreeing on the socle. This is one independent scalar condition by hypothesis. The cross map $A_1\to B_{s-1}$ can be arbitrary, the reverse being its negative transpose under the perfect pairings into the socle. Conversely these data satisfy the product rule on all pairs, proving the claim.

A sufficient condition for the scalar hypothesis is a subset of variables meeting each monomial in exactly one variable. Giving those variables weight one and the others weight zero grades the algebra by that weight. The weight derivation preserves the maximal ideal and acts by one on the socle. Disjoint sums of such forms retain this property by taking the union of the subsets.

## An auxiliary algebra

Given a requested output length $q\ge1$, choose the least positive even $h$ with $2^h>q+12$. Choose the least $L\ge\max(q+1,h+4)$ with $L-h\equiv4\pmod8$. Put $K=2^h+1$. For an even degree $D>L+4$, take a sum of $K$ forms on disjoint variables.

* For each $r=h,\ldots,L-1$ take one degree-$r$ squarefree monomial times the sum of two degree-$(D-r)$ squarefree monomials, with all three supports disjoint.
* Fill the remaining slots with single degree-$D$ squarefree monomials.

There are enough slots since $L-h\le q+12$. Write $G$ for the sum and $B$ for its apolar algebra. Each special summand has length $2^{D+1}-2^{r+1}$ by the product and connected sum formulas. Thus
$$
 a(B)\equiv -2\left(K-1+\sum_{r=h}^{L-1}2^r\right)=-2^{L+1}\equiv0\pmod{2^L}.
$$

Every summand has a subset meeting each monomial exactly once. Every summand algebra $B_i$ has even $d(B_i)$, by the monomial and tensor formulas (both factors in the special case have even length). Its $c(B_i)$ vanishes except possibly in characteristic two, where it equals $r$ for a special summand and $D$ otherwise. Its embedding dimension $e_i$ is $2D-r$ in the special case and $D$ otherwise. There are $(L-h)/2\equiv2\pmod4$ odd $e_i$. Hence $\sum_i c(B_i)$ is even and $\sum_{i<j}e_i e_j$ is odd. Iterating the connected sum formula gives
$$
 c(B)=0,\qquad d(B)=\sum_i d_0(B_i)+\sum_{i<j}e_i e_j-(K-1)\equiv1\pmod2 .
$$
The same formulas compute $d(B)$ exactly in polynomial time over any fixed characteristic.

## Reading the output

Given any polynomial-space computable $q$-bit integer $w$ with polynomially bounded logspace-constructible output length, let $P$ be the packed degree-$N$ form with
$a(A_P)\equiv2w\pmod{2^{q+1}}$ from [Packing](../DerivativeDimensionWords/Packing.md). Its construction is a disjoint sum of positive-degree blocks of common even degree at least four, so $c(A_P)=0$ by the constant-component argument. Choose $D$ the smallest even integer above $L+4$ making $s=N+D$ divisible by four. Construct $G$ as above and set
$$
 F=P G+M_s
$$
where $M_s$ is a single squarefree monomial of degree $s$ on fresh variables, and $P,G$ also have disjoint variables. The list remains polynomial in size, and $F$ is absolutely irreducible. Indeed a factorization into nonconstant factors would partition the variables by multilinearity, with homogeneous factors of positive degree. Recombining monomials across the two disjoint summands would give an impossible mixed term.

Write $E=A_P\otimes B$. Then $c(E)=0$ and
$$
 d(A_F)=a(B)d(A_P)+a(A_P)d(B)+d_0(U_s)+s\,e(E)-1 .
$$
Here the monomial summand supplies the required socle action. The embedding dimension $e(E)$ is the dimension of the first derivative span of $PG$, obtainable by ordinary polynomial-time linear algebra on the explicitly listed first derivatives. Adding one, subtracting $d_0(U_s)+s\,e(E)$, and multiplying by the inverse of $d(B)$ modulo $2^{q+1}$ recovers $2w$ modulo $2^{q+1}$. This proves the function assertion.

For the one-bit assertion $d_0(U_s)$ and $s\,e(E)$ are multiples of four. Thus $d(A_F)\equiv2w-1\pmod4$. Set $q=1$ and use the complement of the desired answer for $w$. The second least significant bit is then precisely the desired answer over every field. The construction needs only the packed list and logspace counters, without any computation of the correction terms. This proves the decision assertion.


## An all-orders shifted derivative consequence

On the same family $F$, let $T$ be as in the proof. Outside characteristic two its dimension is the ordinary dimension of all partial derivatives and their products by single variables together. Indeed rescale every square-containing output basis vector by $1/2$ in the divided-power coordinates. Only one exponent can reach two and all other exponents are at most one, so this identifies the raising operation with ordinary variable multiplication while leaving the unshifted rows unchanged. In characteristic two the same formula for $T$ gives the dimension after projecting away all nonsquarefree terms instead.

Since $a(A_F)=a(A_P)a(B)+2^s-2\equiv -2\pmod{2^{q+1}}$, we have
$$
 \dim T\equiv -2(n+1)-d(A_F)\pmod{2^{q+1}}.
$$
Here $n$ is the number of variables of $F$. Thus one evaluation still recovers the whole output by the same polynomial-time corrections. For the one-bit reduction ensure $n$ is even. If necessary replace one variable $y$ in the final monomial by $y+y'$ for a new variable. This is an invertible linear change after adjoining an unused variable, so the apolar algebra is unchanged (the new linear annihilator identifies the two operators). Both new terms are multilinear and all variables occur, counting only active variables before the adjustment. The irreducibility argument still applies. It follows that $\dim T\equiv -1-2w\pmod 4$, giving PSPACE-completeness of its second digit with the same complemented input. Membership follows from the implicit matrices above. The result is for all orders together. Compare the [middle-order shifted measures](../DerivativeDimensionWords/Shifted.md).

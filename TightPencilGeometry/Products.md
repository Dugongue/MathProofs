# Tensor products and finite lattices of tight subspaces

The singularity exponent of a matrix semicircle obeys an addition law after a change of variable. Its full radical filtration obeys a convolution law. The number of tight spaces behaves differently. Even two pencils with the **same chain of tight spaces, the same dimensions and polarity, and the same radical profile** can have tensor squares with finitely and infinitely many tight spaces respectively.

We prove the product laws, classify the finite lattices with their dimensions and polarity, and determine exactly when finiteness survives a product. Three Hermitian coefficients suffice for every finite example, including the prescribed dimensions. We also characterize the cases where two suffice.

## 1. The algebra on the original space

Let $V=\mathbb C^n$ with $n>0$. A pencil will mean a real subspace $A$ of the Hermitian matrices on $V$. Put $L=A_{\mathbb C}$, its complex span, and write $AU=LU$ for the span of the images of a complex subspace $U$. Assume **fullness**, meaning $\dim AU\geq\dim U$ for every $U$. Equality defines the tight spaces. All algebras and tensor products below are over $\mathbb C$ unless indicated otherwise.

We use Vladislav Kargin, [A lattice formula for the singularity exponent of a matrix semicircle](https://hexagonmath.org/pdf/2612.10981v1), Theorems A and B and Lemma 8.7. For clarity, the inputs from that paper are the following.

* Some $M_d\otimes L$ contains an invertible $X$, where $M_d=M_d(\mathbb C)$.
* For any such $X$, put $R_X=\operatorname{alg}(X^{-1}(M_d\otimes L))$. The Loewy length of $\mathbb C^d\otimes V$ over $R_X$ equals $\ell(A)+1$.
* The scalar density at zero for the matrix semicircle with any basis of $A$ and positive definite covariance is asymptotic to $c|x|^{-\gamma(A)}$ with $c>0$ and $\gamma(A)=\ell(A)/(\ell(A)+2)$.

Only the assertions about the density require the analytic theorem. The algebraic arguments below use the existence of $X$.

**Proposition 1.** There is a unique concrete unital algebra $E(A)\subseteq\operatorname{End}(V)$ such that

$$
R_X=M_d\otimes E(A)
$$

for every invertible evaluation $X$ of every size $d$. Its submodules on $V$ are precisely the tight spaces. This identification holds as closed schemes in every Grassmannian.

**Proof.** The algebra $R_X$ contains $P\otimes 1$ for every $P\in M_d$, since $X(P\otimes 1)\in M_d\otimes L$. Multiplying on the two sides by matrix units extracts any block of any element and moves it to any block position. This gives the claimed tensor decomposition at a fixed $X$.

For another evaluation $Y$ of the same size, $X^{-1}Y$ belongs to $R_X$ and its inverse belongs too by Cayley–Hamilton. Hence $Y^{-1}(M_d\otimes L)\subseteq R_X$. Symmetry gives equality of algebras. Replacing $X$ by $1_k\otimes X$ replaces its space of normalized generators by $M_k\otimes X^{-1}(M_d\otimes L)$. This generates $M_k\otimes R_X$ because the second factor contains the identity. Passing to a common multiple compares any two sizes.

On $\operatorname{Gr}(r,V)$ impose the minors of size $r+1$ on the evaluation $L\otimes U\to V$, where $U$ denotes the tautological subbundle. On this closed scheme, the image $LU$ is locally a rank-$r$ subbundle. Indeed at every point some $r$-minor is a unit locally by fullness, which persists over extensions by the same invertible evaluation. Splitting off that minor kills the remaining block by the equations. The same holds on every test scheme mapping into this locus.

Now $X(\mathbb C^d\otimes U)$ is a rank-$dr$ subbundle inside $\mathbb C^d\otimes LU$ of the same rank, hence equal to it by taking fibers. Thus $\mathbb C^d\otimes U$ is stable under $R_X$, precisely the stability of $U$ under $E(A)$. Conversely, stability gives

$$
\mathbb C^d\otimes LU=(M_d\otimes L)(\mathbb C^d\otimes U)
=X(\mathbb C^d\otimes U).
$$

The right side is a subbundle, so $LU$ is a subbundle of rank $r$ by taking a coordinate summand. The minors therefore vanish over the test scheme. This proves both directions including nilpotents. $\square$

Write $J_A=\operatorname{rad}E(A)$ for the Jacobson radical. Since $\operatorname{rad}(M_d\otimes E(A))=M_d\otimes J_A$ by nilpotence and the semisimple quotient, Kargin's length is already the length on $V$. Define

$$
P_A(t)=\sum_{i\geq0}\dim(J_A^i V/J_A^{i+1} V)t^i,
\qquad \deg P_A=\ell(A).
$$

Here $J_A^0 V=V$. When $A$ has an invertible member $H$, the formula reduces to $E(A)=\operatorname{alg}(H^{-1}L)$.

## 2. The tensor law

For pencils $A,B$ on $V,W$ let $A\boxtimes B$ be the real span of $a\otimes b$ with $a\in A$, $b\in B$. The semicircle under consideration uses a semicircular family on a basis of this coefficient space, with arbitrary positive definite covariance. Its scalar law need not be obtained by multiplying two independently chosen random variables.

**Theorem 2.** The product is full and

$$
E(A\boxtimes B)=E(A)\otimes E(B),\qquad
P_{A\boxtimes B}=P_A P_B.
$$

In particular

$$
\frac{\gamma(A\boxtimes B)}{1-\gamma(A\boxtimes B)}
=\frac{\gamma(A)}{1-\gamma(A)}
+\frac{\gamma(B)}{1-\gamma(B)}.
$$

**Proof.** Choose invertible evaluations $X,Y$ of sizes $d,e$. After shuffling factors, $X\otimes Y$ is an invertible evaluation of size $de$ for the product. It maps $\mathbb C^{de}\otimes U$ into $\mathbb C^{de}\otimes (A\boxtimes B)U$, proving fullness. The normalized generating space is the tensor product of the normalized generating spaces, each containing its identity. Its generated algebra is therefore $R_X\otimes R_Y$. Taking matrix corners proves the first identity.

Put $R=E(A)$ and $S=E(B)$. The ideal

$$
J=J_A\otimes S+R\otimes J_B
$$

is nilpotent by the binomial expansion for the two commuting ideals. Its quotient is a product of full matrix algebras by the complex Wedderburn theorem, so $J$ is exactly the radical. Consequently

$$
J^k(V\otimes W)=\sum_{i+j=k}J_A^i V\otimes J_B^j W.
$$

Splitting both filtrations as vector spaces shows that the $k$th graded piece is the direct sum of the tensor products of graded pieces with $i+j=k$. This proves the polynomial law. Taking degrees gives additivity of $\ell$, which is twice $\gamma/(1-\gamma)$. $\square$

Thus for any $\ell(A)>0$, the $m$th tensor power has exponent $m\ell(A)/(m\ell(A)+2)$ tending to one. Arbitrary positive definite correlations on the entire coefficient space are allowed at every power.

## 3. The finite lattices

Here finiteness refers to the set of complex points over all dimensions. We keep track of the dimensions and of the polarity

$$
U^\sharp=(AU)^\perp.
$$

Indeed $A U^\sharp\subseteq U^\perp$ by Hermitian symmetry. If $U$ is tight then the two spaces in this inclusion have equal dimension by fullness, proving that $U^\sharp$ is tight and $U^{\sharp\sharp}=U$.

For a finite poset $P$, write $\mathcal I(P)$ for its lower ideals, $\downarrow p$ for a principal ideal, and $P_{<p}=(\downarrow p)\setminus\{p\}$. Height counts the elements in a longest chain.

**Theorem 3.** The possible finite tight lattices with dimensions and polarity are exactly the following data, up to isomorphism.

* A nonempty finite poset $P$ with an order-reversing involution $\tau$.
* Positive integer weights $w_p$ with $w_{\tau p}=w_p$.
* The ideal lattice $\mathcal I(P)$ with $\dim U_I=\sum_{p\in I}w_p$ and $I^\sharp=P\setminus\tau(I)$.

Every such example exists on $n=\sum_p w_p$ coordinates with at most three Hermitian coefficients. Its exponent is $(h-1)/(h+1)$ for $h=\operatorname{height}(P)$. The realization can be the sum of two congruent full pencils of exponent zero, sharing an invertible coefficient, each spanned by at most two matrices. The congruence can be arbitrarily close to the identity.

**Necessity.** By Proposition 1 the tight lattice is a submodule lattice. It is modular. If it were nondistributive, the diamond criterion for modular lattices would give a subquotient $X\oplus Y$ with a third common complement to $X$ and $Y$, all three nonzero. That complement is the graph of a module isomorphism $X\to Y$. Its scalar multiples give infinitely many distinct graphs, impossible here. This argument is related to the general criterion in Victor Camillo, [Distributive Modules](https://doi.org/10.1016/0021-8693(75)90151-9).

By the finite distributive lattice theorem we have $\mathcal I(P)$, taking $P$ to be the join-irreducibles. Indeed every element is a join of join-irreducibles below it, and distributivity makes each join-irreducible join-prime. Composing polarity with set complement gives an isomorphism $\mathcal I(P)\to\mathcal I(P^{\mathrm{op}})$. It sends principal ideals to principal ideals in the opposite order, hence acts by an order-reversing bijection $\tau$ on the underlying points. Squaring the polarity gives $\tau^2=1$.

Write $U_I$ for the corresponding submodule. Define

$$
L_p=U_{\downarrow p}/U_{P_{<p}},\qquad w_p=\dim L_p.
$$

Each $L_p$ is simple since the two ideals are a covering pair. Adding a maximal point $p$ back to an ideal increases dimension by $w_p$ by the sum and intersection formula. This proves the dimension assertion, and polarity forces the symmetry of weights by reversing each such covering pair.

For any ideal $I$, maximal proper submodules of $U_I$ correspond to deleting one maximal point. Their intersection is $J_A U_I$, since the radical kills every simple quotient and $U_I/J_AU_I$ is semisimple. Hence radical powers delete successive layers of maximal points. The Loewy length equals $h$, giving the exponent.

**Realization.** Use coordinates $a=(p,j)$ with $1\leq j\leq w_p$. Write $\bar a=(\tau p,j)$ and let $F e_a=e_{\bar a}$. Choose pairwise distinct complex numbers $d_a$ with $d_{\bar a}=\overline{d_a}$, using real numbers for fixed points and distinct nonreal conjugate pairs elsewhere. Set $D=\operatorname{diag}(d_a)$. For $a=(p,j)$ and $b=(q,k)$ put $N_{ab}=1$ precisely when $p=q$ and $a\ne b$, or when $q$ covers $p$. All other entries are zero. Then

$$
F D^*F=D,\qquad F N^*F=N,\qquad
G_t=\exp(itN),\qquad G_t^* F G_t=F
$$

for real $t$. Use the coefficient space spanned over $\mathbb R$ by

$$
F,\qquad FD,\qquad F G_t D G_t^{-1}.
$$

The first two matrices are Hermitian, and the first and third are obtained from them by congruence with $G_t^{-1}$. Normalization by $F$ gives a diagonal algebra for the first pair and its conjugate for the second. Both have radical zero.

The algebra of the triple is contained in the block incidence algebra, the matrices with possible entries only at $p\leq q$. It contains every coordinate projection by interpolation in $D$. Each entry of $G_t D G_t^{-1}$ with $N_{ab}=1$ has derivative $i(d_b-d_a)\ne0$ at zero. Thus all these entries are nonzero simultaneously for sufficiently small nonzero $t$. Multiplying on both sides by coordinate projections isolates the corresponding matrix units. Products along saturated chains give every remaining allowed unit. Hence the algebra is the entire block incidence algebra. Its submodules are exactly the sums of coordinate blocks over lower ideals. On such a submodule $U_I$ the image of the coefficient space is $F U_I$, yielding the desired polarity. This completes the proof. $\square$

In particular, a chain of $n$ unit weights realizes the largest exponent $(n-1)/(n+1)$ as a sum of two congruent exponent-zero pencils, even with the congruence arbitrarily small in distance from the identity.

## 4. Exactly when two coefficients suffice

**Theorem 4.** In Theorem 3 the lattice with its given dimensions and polarity admits at most two coefficients exactly when every weight is one and $P$ is a disjoint union of chains. One coefficient suffices exactly when $n=1$.

**Proof.** Suppose $A$ is spanned by $H,K$. If $H+tK$ were singular over $\mathbb C(t)$, clearing denominators in a nonzero kernel vector and removing a power of $t$ would give a polynomial kernel vector $\sum_{j=0}^s v_j t^j$ with $v_0\ne0$. On the span $T$ of its coefficients one has $KT\subseteq HT$ by comparing consecutive coefficients and using $Kv_s=0$. But $Hv_0=0$, so $\dim AT<\dim T$. Thus a full pencil of this kind admits an invertible real combination. Normalizing by it gives the invariant spaces of a single matrix.

Finiteness forces one Jordan block per eigenvalue, since a two-dimensional eigenspace already has infinitely many lines. Polynomial primary projections separate the blocks. On each block the invariant spaces are the initial segments of its Jordan chain, as follows by viewing the block as the cyclic module $\mathbb C[x]/(x^m)$ for its nilpotent part. This gives the necessary conditions.

Conversely, index a basis by $P$, take $F$ from Theorem 3 and assign a distinct eigenvalue $\lambda_C$ to each chain component $C$, with $\lambda_{\tau C}=\overline{\lambda_C}$. On each chain use the Jordan block $T_C$ with that eigenvalue and ones on the superdiagonal in increasing order. For $T=\bigoplus_C T_C$ the reversal of chains gives $F T^*F=T$. The pair $F,FT$ therefore works, including the polarity. Finally a single full coefficient is invertible and makes every subspace tight. $\square$

## 5. Which finite lattices stay finite under products?

Call the module $V$ **multiplicity-free** if each simple isomorphism class occurs at most once among its composition factors. In the finite case these factors are precisely the labels $L_p$ from Theorem 3, counted once per point, by adding points in any linear extension.

**Theorem 5.** The product $A\boxtimes B$ has finitely many tight subspaces if and only if both factors have finitely many and at least one of their modules $V,W$ over $E(A),E(B)$ is multiplicity-free. In that case the resulting poset is $P\times Q$ with the coordinatewise order and involution, and the weights multiply.

**Proof.** Any submodule of the first factor gives a product submodule by tensoring with all of $W$, and likewise in the other direction. We can therefore assume both lattices finite. Denote their submodules by $U_I$ and $Z_K$, and their simple labels by $L_p$ and $M_q$. For an ideal $D\subseteq P\times Q$ put

$$
T_D=\sum_{(p,q)\in D} U_{\downarrow p}\otimes Z_{\downarrow q}.
$$

Choose vector-space complements $H_p$ to $U_{P_{<p}}$ in $U_{\downarrow p}$ and $K_q$ to $Z_{Q_{<q}}$ in $Z_{\downarrow q}$. Adding one maximal element at a time shows $U_I=\bigoplus_{p\in I}H_p$, and similarly for $Z$. Thus $T_D$ is the direct sum of $H_p\otimes K_q$ over $D$. This embeds the ideal lattice, preserving sums and intersections and multiplying the weights.

Writing $D'=D\setminus\max D$, the radical $J$ of the product algebra satisfies

$$
JT_D=T_{D'},\qquad
T_D/T_{D'}\simeq \bigoplus_{(p,q)\in\max D} L_p\otimes M_q .
$$

Indeed the radical formula of Theorem 2 applied to each principal rectangle removes its top corner by Theorem 3. The union of those remainders is $D'$. The quotient maps from the maximal rectangles give the displayed direct sum by the vector-space decomposition. Each displayed tensor is simple and two are isomorphic precisely when both factor labels agree up to isomorphism. This follows by taking the product of the split matrix blocks of the two semisimple quotients.

In a single factor, incomparable points cannot have isomorphic labels. Otherwise the union of their principal ideals, modulo removal of the two maxima, has two isomorphic simple summands. Lifting graphs of scalar multiples of an isomorphism gives infinitely many submodules. The same argument applies to incomparable pairs in the product, using the displayed quotient. Thus if both factors contain repeats, choose $p_1<p_2$ and $q_1<q_2$ carrying repeated labels in the respective factors. The incomparable pairs $(p_1,q_2)$ and $(p_2,q_1)$ give infinitely many tight subspaces in the product.

Now suppose the first factor is multiplicity-free. Equal product labels force the same first coordinate and comparable second coordinates. Hence the simple summands in the displayed quotient are pairwise nonisomorphic. For any product submodule $T$, choose the smallest ideal $D$ with $T\subseteq T_D$, using preservation of intersections. Its image in $T_D/T_{D'}$ projects onto every summand, since otherwise one maximal pair could be deleted. A submodule of a direct sum of distinct simple modules with this property is the whole sum, by the central projections of the semisimple quotient. Thus $T_D=T+JT_D$. Iterating and using nilpotence gives $T=T_D$.

Finally, for a principal rectangle the image under the product coefficient space is $AU_{\downarrow p}\otimes BZ_{\downarrow q}$. Its orthogonal complement is the sum of $U_{(\downarrow p)^\sharp}\otimes W$ and $V\otimes Z_{(\downarrow q)^\sharp}$. This is the ideal complementary to the coordinatewise involution applied to that rectangle. Taking intersections proves the same for all ideals. $\square$

**Corollary.** For a full pencil the following are equivalent.

1. Its module is multiplicity-free.
2. Its tensor square has finitely many tight spaces.
3. Every positive tensor power has finitely many tight spaces.

Indeed a multiplicity-free module has finitely many submodules. A submodule is determined by its set of simple factors, since two with the same factors would otherwise have a sum with a repeated factor by the exact sequence for sum and intersection. Theorem 5 applies inductively because product labels remain distinct. The converse follows from the square criterion.

## 6. A chain cannot predict its own tensor square

Take $n\geq2$, the reversal matrix $F$, and the Jordan shift $N$ with ones on the superdiagonal. The binary pencil $F,FN$ and the triple of Theorem 3 for the chain of $n$ unit weights have identical tight subspaces, namely the initial coordinate segments. Both reverse that chain under polarity. Both have $P_A(t)=1+t+\cdots+t^{n-1}$ and exponent $(n-1)/(n+1)$.

For the triple the diagonal projections distinguish all simple labels, so the square has the lattice of ideals of the $n$ by $n$ grid. There are $\binom{2n}{n}$ such ideals by tracing the boundary path. For the pair the algebra is $\mathbb C[N]$ and its only simple label occurs $n$ times. More explicitly, in its square the planes

$$
\operatorname{span}\{e_1\otimes e_1,\ a e_1\otimes e_2+b e_2\otimes e_1\},
\qquad [a:b]\in\mathbb P^1(\mathbb C),
$$

are distinct and invariant under $N\otimes 1$ and $1\otimes N$. Nevertheless both squares have exponent $(n-1)/n$ by Theorem 2. The missing information in the finite lattice and the radical dimensions is precisely relevant here through the repetition of simple labels.

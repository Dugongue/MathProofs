# One oriented label space suffices on uniform alternating families

Let $F=\mathbb F_q$, $m=q-1$. Use the convention $S(a_1x,a_2y)=a_3T(x,y)$ for bilinear inputs. Each $a_i$ is invertible. Fix exponents $w_i$ modulo $m$, and put

$$
 D=\left\{\prod_{i=1}^3(\det a_i)^{w_i}:\ (a_1,a_2,a_3)\text{ transports }T\text{ to }S\right\}.
$$

The usual covariant tensor convention simply negates the first two weights. No concision or nondegeneracy hypothesis is required on the inputs.

**Theorem.** For every fixed finite field there is a deterministic polynomial-time construction of two concise alternating tensors with the following simultaneous properties. Their matrix order is at most cubic in the sum of the input dimensions for fixed $q$.

1. Every nonzero slice has the same rank over the algebraic closure. Every ordered independent list of fewer than all the labels matches the same list of coordinate forms by a determinant-one congruence, depending only on the format and list length.
2. For ordinary three-mode comparison, in the convention $B'(Gx)P=QB(x)$, the **exact** set of triples $(\det G,\det P,\det Q)$ is
   $$
   \{(c,d,d):c\in D,\ d\in H\}
   $$
   for an explicitly computable subgroup $H\le F^\times$ containing one and depending only on the format and weights.
3. For congruence $P^{\mathsf T} B'(Gx)P=B(x)$ the exact set of pairs $(\det G,\det P)$ is $\{(c,1):c\in D\}$. In particular every ordinary congruence automatically has ambient determinant one, including in odd characteristic.

Consequently testing $1\in D$ is equivalent to imposing just **one** orientation, on the label space, whether one uses congruence or independent endpoint maps. Imposing all the special-linear conditions gives the same test. No additional volume on a distinguished subspace is used. The construction is polynomial in the dense input length and $q$, with no claim of a uniform polynomial bound in $\log q$.

## An algebra with controlled right multiplications

The triangular tensor encoding goes back to [Grochow and Qiao](https://doi.org/10.1137/21M1441110). We use truncated corners to repeat the three input determinants with separate weights. The key is to prescribe the column sums of the algebra and simultaneously force a trivial linear coefficient for changes of the truncation parameter.

Take equal corresponding positive input dimensions $n_i$. Write $R_b=F[t]/(t^b)$. Choose $k_i\ge2$ with $k_i\equiv w_i\bmod m$ and $k_3\le\min(k_1,k_2)$, and let $L\ge3$ be a multiple of $m$. All may be chosen $O(q)$. Define a triangular algebra $A_T$ with vertices $0,\ldots,4$, diagonal rings $R_{M_j}$, and nonzero off-diagonal corners as follows.

| Corner | Underlying space |
|---|---|
| $01$ | $X_1\otimes R_{k_1}$ |
| $12$ | $X_2\otimes R_{k_2}$ |
| $02$ | $X_3\otimes R_{k_3}$ |
| $03,34,04$ | $R_L$ each |

Here $X_i$ are the three input spaces. Choose all $M_j$ distinct, at least $\max(L,k_1,k_2)$, and such that

$$
 C_j=M_j+\sum_{i<j}\dim A_{ij}\equiv0\pmod m
$$

at every vertex. This is possible by increasing each chosen residue by multiples of $m$, still with $M_j=O(q)$. The diagonal actions are by truncation, except that the right action of $t$ on $04$ is multiplication by $t+t^2$. The only nonzero rule between off-diagonal corners is $01$ times $12$ into $02$, given by $T$ after truncation in both coefficients to $R_{k_3}$. These rules are associative because the latter product is a balanced bimodule product, every triple of off-diagonal elements multiplies to zero, and the twisted action is confined to a corner with no off-diagonal products. Use the same choices for $A_S$. Order bases alike, using powers of $t$ within each corner.

The radical consists of all the off-diagonal corners and the diagonal ideals $(t)$. This ideal is nilpotent by triangularity and the bounded diagonal lengths, and the quotient is $F^5$. Write $N=\dim A_T=\sum_j C_j$, a multiple of $m$. For a unit $b$ with diagonal residues $b_j$, right multiplication $R_b$ has determinant $\prod_j b_j^{C_j}=1$. Indeed the radical-unit part acts unipotently, and the constant diagonal part scales each column. The left multiplication determinants form exactly

$$
 H=\left\{\prod_j b_j^{r_j}: b_j\in F^\times\right\},\qquad
 r_j=M_j+\sum_{i>j}\dim A_{ji}.
$$

We claim that the set of determinants of unital algebra isomorphisms $\theta:A_T\to A_S$ is exactly $D$. To see this, first align the two systems of vertex idempotents. Modulo the radical there is a permutation. Write $e_i$ for the matched target idempotents and $f_i$ for the images of the source idempotents, so that $u=\sum_i f_i e_i$ equals one modulo the radical and $u e_i=f_i u$. Conjugation by $u^{-1}$ aligns them and has determinant one. Distinct diagonal dimensions then force the permutation to be trivial.

On each diagonal the aligned isomorphism acts by substitution $t\mapsto P_j(t)=\lambda_j t+O(t^2)$ with $\lambda_j\ne0$. On every ordinary corner of length $b$, equality of the actions of the two copies of $t$ forces $P_i=P_j\bmod t^b$, since the map onto the corresponding target corner is surjective. Hence all linear terms agree. Moreover $P_0,P_3,P_4$ coincide modulo $t^L$. In the twisted corner, applying the isomorphism to the equality of right multiplication by $t$ and left multiplication by $t+t^2$ gives

$$
 P_4(t+t^2)=P_0(t)+P_0(t)^2\pmod{t^L}.
$$

Comparing the degree-two coefficients gives $\lambda_0=\lambda_0^2$, hence every $\lambda_j=1$. This step works also in characteristic two.

On the associated graded for the powers of $t$ the diagonal maps now have determinant one. Each corner map repeats its invertible degree-zero map on every layer by compatibility with the left action. The three auxiliary corner determinants are therefore one since $m\mid L$. On the three original corners write the degree-zero maps as $a_1,a_2,a_3$. Their product rule modulo $t$ gives the input transporter equation, and the total determinant is $\prod_i(\det a_i)^{k_i}$. Conversely every input transporter acts coefficientwise on these corners, with identity on all auxiliary and diagonal spaces. This proves the claim, including the case of an empty transporter.

## Labels from a free module

Use $r=q$ copies of the regular left module, with $A_T^r$ as labels. The slice at $x=(x_j)$ maps $u\in A_T$ to $ux=(ux_j)_j$. Write an ordinary transporter as $(g,p,z)$, so

$$
 p(u)g(x)=z(ux).
$$

Setting $u=1$ gives $z=L_a^{\oplus r}g$, where $a=p(1)$ is a unit since left multiplication by it is bijective. Define $\theta(u)=a^{-1}p(u)$. Then $g(ux)=\theta(u)g(x)$. Applying this twice to a product, using surjectivity of $g$ and faithfulness of the regular module, shows that $\theta$ is multiplicative. It is a unital algebra isomorphism. Thus $g$ is coefficientwise $\theta$ followed by an automorphism of the free left $A_S$-module. Conversely all these choices work, with $a$ independently arbitrary.

Every such free-module automorphism has determinant one. Indeed it acts by right multiplication on row vectors by an invertible $r\times r$ matrix over $A_S$. Reduction modulo the radical gives five matrices $B_j\in\mathrm{GL}_r(F)$. Lift them to the constant diagonal subalgebra. The remaining factor is identity modulo matrices over the radical and is unipotent. The lifted part mixes the $r$ copies of each column by the corresponding $B_j$, so its determinant is $\prod_j(\det B_j)^{C_j}=1$.

Since $r\equiv1\bmod m$, we have $\det g=(\det\theta)^r=\det\theta$. The endpoint determinants satisfy

$$
 \det p=\det z=(\det g)d,\qquad d\in H,
$$

because $\det z=(\det L_a)^r\det g$ and $\det p=\det L_a\det\theta$. For a **fixed attainable** $g$, every $d\in H$ occurs since $a$ may be chosen independently. The set of label determinants is exactly $D$.

## Two oriented reflections

Write $M:L_0\to\operatorname{Hom}(V,W)$ for a rectangular tensor of format $(\ell,b,c)$ with injective column $i_M:V\to L_0^\vee\otimes W$, $v\mapsto(x\mapsto M(x)v)$. Assume $\ell c>b$. In the quotient by this column choose a basis such that the ordered image columns followed by lifts of the basis have determinant one, in the fixed tensor product order. This takes just a basis completion and rescaling of one added vector. Let $\pi$ denote the quotient map. The reflection is

$$
 RM(y)w=\pi(y\otimes w),\qquad y\in L_0^\vee.
$$

It has format $(\ell,c,\ell c-b)$. A transporter $(g,p,z)$ in the convention $M'(gx)p=zM(x)$ gives $(g^{-\mathsf T},z,e)$ on the reflection, where $e$ is the quotient of $g^{-\mathsf T}\otimes z$. Conversely the reflected transporter equation identifies the two kernels and hence determines $p$ uniquely. In the chosen bases the determinant rule is

$$
 (x,y,z_0)\longmapsto(x^{-1},z_0,x^{-c}z_0^\ell/y).
$$

Indeed the ambient determinant is $x^{-c}z_0^\ell$ and the column contributes $y$.

Our free-module tensor has format $(rN,N,rN)$ with all dimensions divisible by $m$. For every nonzero $u$, the column $x\mapsto ux$ has rank at least $r\ge2$, since one may put the unit separately into each copy. Therefore every nonzero slice of the first reflection is injective. A nonzero vector in its kernel would give a rank-one element of the original column space. The first reflected column is then injective too. Its intersection with $E\otimes W_1$ is zero for every proper subspace $E$ of the second label space, where $W_1$ is the first reflected target. Indeed an element in that intersection would be a column vanishing on a nonzero direction annihilating $E$. These facts hold over every field extension.

Write $U=R^2 M$ and $\ell=rN$. By the quotient construction its combined row is onto and every proper label restriction $E\otimes F^s\to F^t$ is injective. Here $s=\ell^2-N>\ell$ and $t=\ell s-\ell>(\ell-1)s$. The actual label map returns unchanged. Endpoint dimensions remain divisible by $m$, so the determinant rule on endpoints at each step is $(y,z_0)\mapsto(z_0,y^{-1})$. Thus for every fixed attainable label map $G$ with determinant $c$ the endpoint determinants of $U$ are **exactly**

$$
 ((cd)^{-1},(cd)^{-1}),\qquad d\in H.
$$

## The square comparison

Take the alternating enlargement on $F^s\oplus(F^t)^\vee$,

$$
 B(x)=\begin{pmatrix}0&-U(x)^{\mathsf T}\\ U(x)&0\end{pmatrix}.
$$

Define $B'$ from the other input. Every nonzero slice has rank $2s$, and the common radical is zero by surjectivity and slice injectivity. The images of any $d<\ell$ independent slices of $U$ are independent copies of $F^s$, so they may be placed in coordinate blocks of $F^t$ with a spare coordinate for determinant correction. This gives the asserted common special-linear congruence form. These arguments also give concision since label dependence would produce a zero slice, and alternating forms have the same left and right radical.

In any independent comparison $B'(Gx)P=QB(x)$, the sum of the kernels of two independent slices is $(F^t)^\vee$ since the corresponding images of $U$ are disjoint. Its image under any nonzero slice is $(F^s)^\vee$. Consequently the two maps preserve the indicated domain and target subspaces respectively. On the quotients one obtains a rectangular transporter $(G,p_1,z_1)$. On the subspaces one obtains the dual transporter with matrices $z_2^{-\mathsf T},p_2^{-\mathsf T}$ for a second rectangular transporter $(G,p_2,z_2)$. This follows by transposing the upper-right block equation. Conversely any two such rectangular transporters with the same label map give a block diagonal comparison. Thus for $c=\det G$ and $d_i\in H$,

$$
 \det P=\frac{\det p_1}{\det z_2}=\frac{cd_2}{cd_1}
 =\frac{\det z_1}{\det p_2}=\det Q.
$$

Every ratio in $H$ occurs independently for each attainable $G$. For congruence $Q=P^{-\mathsf T}$, the diagonal blocks instead give $z_2=z_1$ and $p_2=p_1$. Thus $\det P=1$ exactly. Conversely one may use the same rectangular transporter twice to obtain a congruence. This proves all three properties. The largest side is $O((qN)^3)$ and $N=O(q(1+\sum_i n_i))$.

## Consequence for unrestricted special-linear isomorphism

The nonempty determinant set of ordinary input transporters is a coset $vJ$ in $(F^\times)^3$. It contains the identity precisely when $1\in D$ for every character. Indeed if $v$ survives in the quotient by $J$, decomposition of that finite abelian group into cyclic groups yields a character detecting it, since all cyclic orders divide $q-1$. The empty set fails even the trivial-character test. Zero-dimensional modes and unequal formats may be decided directly.

There are $(q-1)^3$ tests, a constant for fixed $F$. Each is a single comparison in the family above. This gives a deterministic nonadaptive reduction from unrestricted TI_SL to **label-only** special-linear isomorphism of these alternating spaces and also to full TI_SL on the same spaces. Conversely the label-only problem with independent endpoints reduces to unrestricted TI_SL simply by padding both endpoint spaces by one unused coordinate. On the constructed pairs even this padding is unnecessary. If one has ordinary TI reductions for the label-only tests, their conjunction suffices for unrestricted TI_SL. The present theorem retains the label constraint. It does not turn those tests into ordinary TI.

All proofs are written arguments.

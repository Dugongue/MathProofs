# Selecting determinant conditions simultaneously over all finite extensions

Let $k=\mathbb F_q$, $k_f=\mathbb F_{q^f}$ and $D_f=(k_f^\times)^3$. Use trilinear coordinates as in [the adjoint calculation](Reduction.md), so the universal scalar group consists of triples with product one. Replacing a bilinear output by a dual input inverts its determinant.

For any two concise forms in the same format write $C_f\subset D_f$ for the full set of comparison determinants over $k_f$, and put $B_f=C_f\cap D_1$. The sets $B_f$ record their base-field determinant spectrum. They can be empty. Let $L_f$ be the subgroup of corrections from the three adjoint algebras of the target over $k_f$. Suppose that

$$
                 C_f\ne\varnothing\quad\Longrightarrow\quad B_f\ne\varnothing
                 \qquad(f\ge1). \tag{1}
$$

This holds, for example, for any ordinarily isomorphic pair over $k$, or whenever each nonempty comparison set has a representative with base-field determinants after removing scalar factors. The latter condition allows ordinary comparisons to appear only after scalar extension.

Choose any subset $\mathcal P$ of the primes dividing $m=q-1$. Write $m_{\mathcal P}$ for the product of their full powers in $m$ and let $t=m/m_{\mathcal P}$. Tensor both forms once with the same trilinear matrix multiplication form of side parameter $t$, using the ordering in [Section 6](Reduction.md). Write hats for the resulting objects and $\pi_{\mathcal P}$ for projection onto the indicated primary components in a finite abelian group.

Let $H_f$ denote the target automorphism determinant group over $k_f$.

**Theorem.** For every $f\ge1$ simultaneously,
$$
 \widehat C_f=C_f^{t^2}\, L_f^t,\qquad
 \widehat B_f=B_f^{t^2}\, (D_1\cap (H_f^{t^2} L_f^t)),\qquad
 1\in\widehat C_f\quad\Longleftrightarrow\quad
                 1\in\pi_{\mathcal P}(B_f).
$$
Powers here denote images of sets under simultaneous powering. Ordinary isomorphism is unchanged at every degree. The size increase is constant for fixed $q$ and the construction uses no extension bound or list of successful degrees.

**Proof.** Apply the rectangular enlargement formula of [Section 7](Reduction.md) over the field $k_f$ with all three sizes equal to $t$. The proof there applies separately over any finite field. Each pair of correction exponents is multiplied by $t$, giving exactly the first formula. In particular the ordinary sets are empty simultaneously. The empty case is settled, so choose $b\in B_f$ and write $C_f=bH$ for the group $H$ of target automorphism determinants, containing $L_f$.

Consider a prime $p$ dividing $q^f-1$. Subgroups of a finite abelian group are products of their primary components since the primary projections are simultaneous powers by the Chinese remainder theorem. Thus each coordinate here means an entire $p$-primary triple, and the choices at different primes are independent.

* At $p\in\mathcal P$, powering by $t$ is bijective on every $p$-group in sight. The enlarged component is $b_p^{t^2}H_p$. Its intersection with the base group is the $t^2$-th power of $b_p(H_p\cap D_1)$. The $p$-part of $D_1\cap (H_f^{t^2} L_f^t)$ is absorbed.
* If $p\mid m$ and $p\notin\mathcal P$, the element $b_p^{t^2}$ is trivial. The enlarged component is $H_p^{t^2}(L_f)_p^t$. In general $H_p^{t^2}$ can contribute base-field elements by powering elements of higher order. The intersection with $D_1$ of this entire subgroup supplies exactly the term in parentheses in the second formula. It contains the identity.
* At every remaining prime $b_p$ is trivial and there is no nonidentity base-field component. Again the identity is possible.

This proves all three formulas. In particular it would be incorrect to cancel powers on the entire extension group using only coprimality information from the base field.

### A sharper form for scalar extensions of the spectrum

Suppose in addition that
$$
                              C_f=B_f L_f .
$$
Then the second formula simplifies to
$$
                       \widehat B_f=B_f^{t^2}(D_1\cap L_f^t).
$$
Indeed $L_f^{t^2}\subseteq L_f^t$, and $B_f^{t^2}$ already lies in $D_1$.

For example, let the forms be cubes of side $N$ whose geometric infinitesimal automorphisms consist only of the scalar directions. Suppose every comparison over each $k_f$ is obtained from one with base-field determinants by multiplying its maps by scalars of product one. These two conditions imply the extra equality. In fact an adjoint pair $(P,Q)$ on two modes gives an infinitesimal automorphism acting by $P,-Q,0$ in the corresponding positions, by the defining adjoint relation. Consequently all three adjoint algebras are scalar, and
$$
 L_f=S_f^N,\qquad S_f=\{(a,b,c)\in D_f:abc=1\}.
$$
Indeed the adjacent reciprocal scalar pairs generate $S_f$. Thus the extra factor in the sharper formula is explicitly $D_1\cap S_f^{Nt}$.

The same proof of the first formula works for every positive integer $t$, without the prime selection convention. Taking $t\equiv1\pmod m$ in the last example preserves the entire base-field spectrum at every degree. At each prime dividing $m$, powering by $t$ is an automorphism of the extension primary group and fixes the base primary group pointwise. At the other primes there is no base component and an identity component is available by (1). The adjoint algebras of the enlarged forms are now full $t$ by $t$ matrix algebras, by the matrix-unit calculation in Section 6 of the adjoint paper. In particular the same spectrum persists with arbitrarily large simple adjoint factors.

Taking $t=m$ instead gives the opposite decision behavior under (1). Special-linear comparison of the enlarged forms is exactly ordinary comparison of the original forms at every extension degree. This concerns the enlarged inputs. It gives no test of the original special-linear condition from ordinary comparison alone.

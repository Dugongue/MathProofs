# A uniform formula over the rationals

For every finite tuple $x$ in $\mathbb C$, consider the absolute minimum problem

$$
a(x)=\inf_{L,M}\big(\operatorname{trdeg}_{\mathbb Q}L-g_L(M)\big),
$$

where $L/\mathbb Q$ is finitely generated inside $\mathbb C$, $x$ and $P_M$ have entries in $L$, and $M$ is a rational mixed Nori motive over $L$. The unit motive is allowed. Unlike the relative minimum in [Theorem 2](README.md), the infimum can a priori be $-\infty$.

**Theorem 6.** With $\rho$ as in Theorem 2, for all $x$ one has

$$
a(x)=\rho(x)+a(\varnothing).
$$

If $a(\varnothing)>-\infty$, one finitely generated pair $(F,N)$ with $P_N$ in $F$ and zero horizontal kernel has the following property for **every** $W/F$.

$$
\operatorname{trdeg}_F F(P_W)=g_F(N\oplus W)-g_F(N).
$$

The numerical conjecture (AG) for all motives is equivalent to $a(\varnothing)=0$. The theorem does not decide the value or finiteness of this constant.

## Proof

For a pair as above, without any requirement on the tuple, put

$$
c(L,M)=g_L(M)-\operatorname{rank}_L \Delta_M
$$

using all $\mathbb Q$-derivations. This integer is nonnegative by the Lie algebra inclusion. When two pairs are enlarged to the compositum of the fields and the direct sum of the pulled back motives, $c$ is at least as large as either original value. In fact the projection of Lie algebras onto either old Lie algebra after extension of scalars is onto by base change and the direct sum projection. The image of the new discrepancy projects into the old image after scalar extension, by the chain rule. This gives the assertion on codimensions.

Let $c_*$ be the supremum of these integers. For any pair containing $x$ one has, with $D=D_{\mathbb Q}(L,M)$,

$$
\operatorname{trdeg}_{\mathbb Q}L-g_L(M)=\dim_L D-c(L,M)\ \geq\ \rho(x)-c_* .
$$

To prove sharpness start with any pair, and enlarge it by finite equations determining the full horizontal rank on $x$ as in §4 of the main proof. Denote the enlarged pair by $(L,M)$ again. The restricted image of $D$ on $x$ has rank exactly $\rho(x)$ since it contains the restrictions of global horizontal derivations after scalar extension and satisfies the chosen equations. Put $D_0=D\cap\operatorname{Der}_{\mathbb Q(x)}L$, $F=L^{D_0}$. Apply the dimension lemma with ground field $\mathbb Q(x)$. The quotient $N/F$ has comparison in $F$, and

$$
\begin{aligned}
\operatorname{trdeg}_{\mathbb Q}F-g_F(N)
&=\operatorname{trdeg}_{\mathbb Q}L-g_L(M)-\dim_L D_0\\
&=\rho(x)-c(L,M).
\end{aligned}
$$

This is an admissible pair for $x$ since $F$ contains its entries. Taking the original codimensions up to their supremum proves $a(x)=\rho(x)-c_*$, including the unbounded case.

If the supremum is finite choose an attaining pair and apply this construction for the empty tuple. By Theorem 1 the resulting $(F,N)$ has zero horizontal kernel and attains $a(\varnothing)$. Enlarging it to $F(P_W)$ with the pullback of $N\oplus W$ cannot lower the difference, which gives the asserted lower bound by base change. Fixing the comparison on $N$ in the ordinary motivic period torsor gives the reverse bound by the dimension of the kernel. This works for every finite direct sum as well.

Finally the unit over $\mathbb Q$ gives difference zero. Every comparison can be put in its base by adjoining its entries without changing the group dimension. Thus nonnegativity of all differences is exactly (AG). $\square$

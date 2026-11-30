# Exactly four settings through the rank-two real pair

For $n=4,r=2$, the largest $k$ for which a $(k,3)$-UM contains a prescribed real Hadamard pair is $4$. This is a triplewise requirement: every three of the $k$ settings are a 3-UM. It differs from requiring the full four-cycle identity for a 4-UM. We also classify the pairs of additional settings that work. This is an informal proof.

[Designolle and Farkas, Definition and Appendix C](https://arxiv.org/html/2609.20728v1#S3.SS1)

Take $P$ to be the coordinate PVM, $Q$ the Sylvester Hadamard PVM, and identify $\mathbb H$ with its standard real $*$-subalgebra of $M_2(\mathbb C)$. The [completion classification](RealHadamardCompletions.md) shows that every additional measurement forming a 3-UM with $P,Q$ has outcome columns of the form $(1,O_c i,O_c j,O_c k)/2$, where the notation $O_c e$ means the action on pure quaternions by a real orthogonal map $O_c$. The four $O_c$ have the same determinant $\varepsilon$, with pairwise relative angles $\pi$. Write $O_c=\varepsilon\operatorname{Ad}(q_c)$ for unit quaternions $q_c$ and $\operatorname{Ad}(q)e=q e\bar q$. Their pairwise relative angles mean precisely that the $q_c$ form an orthonormal basis of $\mathbb R^4$. Right-multiplying each outcome column by $q_c$ preserves its projection, so each completion has outcome columns of the form
$$
\phi_\varepsilon(q_c)=\frac12(q_c,\varepsilon q_c i,\varepsilon q_c j,\varepsilon q_c k)^\top.
\tag{1}
$$
Conversely every orthonormal quaternion basis and either common sign yield a completion. Outcome lines determine the PVM up to labeling, and the sign is intrinsic to the normalized column frames.

Put $e_0=1,e_1=i,e_2=j,e_3=k$, and write $d=\bar q p$ for two unit quaternions. Since $\sum_{a=0}^{3}\bar e_a d e_a=4\operatorname{Re}d$, the inner product of two columns with the same sign is $\operatorname{Re}d$. The inner product of columns with opposite signs is $-\bar d/2$. All normalized transitions below mean multiplying a quaternionic inner product of unit outcome columns by $2$, the reciprocal size of the inner product for unbiased measurements.

## Same sign

Two completions of the same sign belong to a $(4,3)$-UM with $P,Q$ exactly when their real quaternion bases are mutually unbiased: $|\operatorname{Re}(\bar qp)|=1/2$ for each pair of basis vectors. Necessity is pairwise unbiasedness. To see sufficiency, put $s=\operatorname{Re}d$. At a coordinate anchor, the two transitions from that coordinate are $q f/2$ and $p f/2$ with the same unit quaternion $f$ for both vectors. The same is true at the anchor $Q_b$: the transition is $q f/2$ or $p f/2$ with $f=(1+\varepsilon\sum_{a=1}^{3}\chi_{a,b} e_a)/2$, where $\chi_b$ is the nontrivial sign triple of the $b$th Sylvester column. On either anchor, the normalized triangle product has real part $\operatorname{Re}(q f(2s)\bar f\bar p)=2s^2=1/2$, as required. Unitary cyclic transport proves the other two anchors of each triple.

Three completions of the same sign cannot all belong to a $(k,3)$-UM. Every cross overlap for their outcome columns would be real of magnitude $1/2$. The normalized triangle product of any three selected outcomes would therefore be the real number $1$ or $-1$, contradicting the required real part $1/2$.

## Opposite signs

For definiteness let $q$ be from the positive completion and $p$ from the negative completion. The two completions are always pairwise unbiased, because their overlap is the unit quaternion $-\bar d$ divided by $2$. Let $\delta_0=1$ and $\delta_a=-1$ for $a>0$. The triangle anchored at outcome $a$ of $P$, going first through the positive completion, has normalized real part
$$
-\delta_a\operatorname{Re}(\bar d\,e_a\,\bar d\,\bar e_a)=1-2d_a^2,
\tag{2}
$$
where $d_a$ are the real coordinates of $d$ in the basis $e_a$. For $a=0$ this uses $-\operatorname{Re}(\bar d^2)=1-2d_0^2$. For $a>0$, conjugation by $e_a$ fixes the scalar and $a$th coordinates and negates the other pure coordinates. This gives $\operatorname{Re}(\bar d\,e_a\,\bar d\,\bar e_a)=1-2d_a^2$ as asserted. The triple with $P$ therefore holds exactly when all four coordinates of every $d=\bar q p$ are $\pm1/2$.

For $Q_b$, let $w_b=(1+\sum_{a=1}^{3}\chi_{a,b}e_a)/2$. The two transitions from $Q_b$ after normalization are $q w_b$ and $p\bar w_b$. Thus the real triangle product is $-\operatorname{Re}((\bar d w_b)^2)=1-2\langle d,w_b\rangle_{\mathbb R^4}^2$. On the previously required half-sign vectors $d$, this is $1/2$ exactly when $d$ and $w_b$ disagree in one or three coordinates. Each $w_b$ has even sign parity. The triple with $Q$ therefore holds exactly when every $d=\bar q p$ is in
$$
\mathcal O=\{(\pm1,\pm1,\pm1,\pm1)/2:\ \text{the product of the four signs is }-1\}.
\tag{3}
$$
This criterion is sufficient as well, by the two anchor calculations and cyclic transport.

The eight vectors in $\mathcal O$ give exactly four lines. For any fixed outcome vector $q$ of a positive completion, every line of a compatible negative completion belongs to $q\mathcal O$. Such a completion needs four distinct lines, so its lines are determined. The same uniqueness holds for a compatible positive completion given a negative one, using $q=p\bar d$ and the four lines of $\bar{\mathcal O}$. Therefore a compatible family cannot contain three additional completions of mixed signs. Together with the same-sign case, this gives $k\le4$.

To attain $k=4$, take both completions to have the same sign, with the quaternion coordinate basis and the real Sylvester basis in those coordinates. They are real mutually unbiased bases, and the same-sign calculation proves all the triple requirements. This proves sharpness in the prescribed-pair class. Designolle and Farkas already give a four-setting example in Appendix C. The new assertions are maximality for this class and the same-sign and opposite-sign criteria above. No statement here depends on the full 4-UM exclusion.

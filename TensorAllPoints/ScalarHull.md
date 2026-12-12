# A canonical section at a scalar trace radical

**Research draft.** This removes the remaining exceptional invertible points from [pointed subspace search](Operators.md). Together with [triangle recovery](Triangles.md) it gives the following simultaneous statement.

**Theorem.** Over every fixed finite field $k=\mathbb F_q$, except on a set of uniform balanced three-tensors of probability at most $q^{-n+O_q(\sqrt n)}$, every projective point in each of the three label spaces admits a complete transport record. The records are computed by a deterministic procedure in polynomial workspace and $q^{O_q(\sqrt n)}$ time per point. The probability bound is simultaneous in all presentations.

Consequently in the comparison theorem of the first paper use $b=1$ for all characteristics and dimensions. Whenever $d<q$ the acceptance guarantee becomes
$$
           \prod_{j=1}^n\big(1-(d/q)^j\big)-q^{-n+O_q(\sqrt n)}.
$$
The two comparison running times there remain valid. The local theorem holds even when $d\ge q$, a range in which the separate intrinsic operator argument gives no positive acceptance estimate.

## 1. Choosing the section

At an invertible label let $S\subset M_n(k)$ be the normalized slice space with identity $I$, and $H=S\cap S^\perp$ its radical for the trace pairing. We deal with $H=kI$ and $\dim S=n$. Here $p=\operatorname{char}(k)$ divides $n$ because $\operatorname{tr}(I^2)=0$. Every matrix in $S$ is traceless. In characteristic two the pairing on $S$ is alternating since $\operatorname{tr}(A^2)=\operatorname{tr}(A)^2$. Its nondegenerate quotient would have odd dimension $n-1$, so this case in fact arises only in odd characteristic.

Choose lifts $A_i$ of an ordered basis of $S/kI$, $1\le i\le n-1$. Put
$$
 G_{ij}=\operatorname{tr}(A_i A_j),\qquad
 C=\sum_{ij}(G^{-1})_{ij}A_i A_j,\qquad
 \alpha_i=\operatorname{tr}(C A_i).
$$
The trace of $C$ is $n-1$, equal to $-1$ in $k$. Translating the lifts by $A_i'=A_i+a_i I$ preserves $G$ and gives
$$
 C'=C+2\sum_{ij}a_i(G^{-1})_{ij}A_j+(a^{\mathsf T}G^{-1}a)I,\qquad
 \alpha_i'=\alpha_i+(n-1)a_i+2a_i=\alpha_i+a_i.
$$
The trace-zero conditions on $S$ were used here. Thus there is exactly one section for which all $\alpha_i$ vanish. Take $a_i=-\alpha_i$ to compute it. The contraction is unchanged under a basis change within a section. The vanishing condition applies to every element of the section by linearity, so uniqueness makes both the section and its resulting $C$ intrinsic under conjugation. In particular $C\notin S$.

## 2. Projecting powers and obtaining a record

Use the construction of §2 of the first paper with this canonical $C$ and $t=\lceil2\sqrt n\rceil$. Take all triples of polynomials $D_i$ in $C$ of degree at most $t+4$ that are traceless and independent modulo $\langle I,C\rangle$. Such triples exist if the minimal polynomial degree exceeds $t+4$. Take every solution $X_i\in S$ of $X_i-D_i\in S^\perp$. Each solution set is a coset of $kI$ by the trace condition. Use two of the projections independent modulo $I$ and require that together with $C$ they generate $M_n(k)$. As before, the word basis gives the complete record whenever this occurs. This is a polynomial-workspace procedure with time $q^{O_q(\sqrt n)}$ per point.

We bound the joint probability of $H=kI$ and failure given one fixed invertible slice. The point argument uses the joint Fourier estimate and uniform matrix estimates of [the first paper, §2](Operators.md). Before conditions the $n-1$ basis draws after $I$ are independent uniform matrices. Sum over at most $q^{n-1}$ possible lift translations to the distinguished section. This is only a probability union, since the algorithm obtains the translation directly. At a fixed translation the draws are still independent uniform before imposing constraints. The additional equations $\operatorname{tr}(C A_i)=0$ pay for the entire union up to constant factors.

More explicitly, write $N=n^2$, $g(s)=s(s+1)/2$. Guess a nonsingular symmetric Gram matrix of the lifted basis in at most $q^{g(n-1)}$ ways and a numerical value of $C$ with trace $-1$. For $s$ remaining draws, after exposing at most two, the contraction point bound with $u$ independent linear tests in total is
$$
                      2q^{-u-g(s)-N+1}.
$$
Indeed deleting at most two rows and columns of $G^{-1}$ leaves rank at least $s-2$, and the other terms in the contraction are affine linear. Since $I,C$ are independent due to their traces, imposing traces and the distinguished-section equations gives $u=2s$ at $s=n-1$. After both unions the mass at fixed $C$ is at most $2q^{-N+1-(n-1)}$. Hence the low minimal-polynomial exception is negligible by the uniform matrix bound of the first paper.

Fix a polynomial triple, allowing $q^{O_q(\sqrt n)}$ choices. If the three projections have rank less than two modulo $I$, two independent combinations belong to $kI$. Guess these combinations and their scalar values. Their pairing equations give two additional independent linear tests on each draw since the $D_i$ are independent modulo $I,C$. Thus $u=4s$ for $s=n-1$, giving probability at most $q^{-3n+O_q(\sqrt n)}$ after all unions.

Otherwise choose two independent projections modulo $I$. Sum over at most $q^{2n}$ coefficient choices in the basis consisting of $I$ and the lifted draws. Subtract their identity components, obtaining $Y_1,Y_2$ in the distinguished section. This leaves both the pairing equations and the generated unital algebra unchanged. Put $Y_1,Y_2$ first by changing the quotient basis within the section, so before conditions they are independent uniform matrices. Take $s=n-3$. On every remaining draw use the six linear functionals from
$$
                  I,\ C,\ Y_1,\ Y_2,\ D_1,\ D_2 .
$$
The prescribed values come from traces, the section conditions, the guessed Gram matrix, and the projections. If independent, use $u=6s$. Since
$$
                    6s+g(s)=g(n-1)+4n-O(1),
$$
the translation and coefficient-vector unions still leave a saving of $n-O(1)$ in the exponent. Sum over $C,Y_1,Y_2$ restricted to nongeneration. The uniform triple bound gives another $2n-O_q(1)$ saving. If the six functionals are dependent, then for fixed $C,D_1,D_2$ the two unrestricted uniform matrices $Y_1,Y_2$ are dependent modulo a fixed four-space. This costs $q^{-N+O(1)}$, absorbing even the loss of all six linear tests per remaining draw. This proves joint failure at most $q^{-3n+O_q(\sqrt n)}$ in this branch as well.

## 3. Simultaneous statement

In [triangle recovery, §3](Triangles.md) take the eigenspace threshold to be $3\sqrt m$ in place of $m/4$, with $m=n-1$. The same conjugate-space count now allows degree $d'\le\sqrt m/3$. There are at most $q^{O_q(\sqrt m)}$ eigenvalues to try. The surplus $d'u(u-1)/2$ for dimension $u\ge3\sqrt m$ is at least $(9m-3\sqrt m)/2$. Thus the eigenspace exception costs at most $q^{-4m}$ for large $m$. The first four powers of $S$ remain independent and each nonzero $T_i$ has rank at least $m-6\sqrt m$, so vanishing of the rescue vector costs at most $q^{-m+6\sqrt m}$ apart from that exception.

Now no exceptional scalar-radical labels need be counted separately. Union over the projective points for the fixed-point estimates, then use the global triangle estimates with this sharpened threshold. The resulting loss is at most $q^{-n+O_q(\sqrt n)}$ even after a union over the three mode orientations. All record choices transport with the input, so this holds simultaneously in every presentation. The subspace comparison of [§5](Operators.md) can use any one marked point whenever the rank test succeeds on this event. $\square$

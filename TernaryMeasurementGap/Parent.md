# A symbolic level-three parent for three ternary measurements

Write $n=3$, $p=1/n$, let $b$ be the largest root of $b^3-3pb-2p^2=0$, and set
$$
 \lambda=1+b,\qquad a=b^2-p,\qquad l=p/\lambda,\qquad z=-1/(2\lambda).
$$
In particular $1<b<2$. All label averages are uniform and independent, including labels with zero projectors.

**Theorem.** The selected-projection hierarchy of [Designolle and Farkas, Appendix F](https://arxiv.org/abs/2609.20728v1) attains $\lambda/3$ at level three for three ternary measurements and has that value at all higher levels. Section 5 proves that level two falls strictly short of the corresponding target for every outcome count at least three. The upper bound is [proved separately](Tests.md). We give a direct algebraic lower certificate and keep its strict inequalities for the [physical separation](Gap.md).

**Attribution.** This value and the strict physical gap were already announced in the Omega Institute's [Contextual gluing and selected-parent SOS dual bounds](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Measurement/HigherUnbiased/ContextualCore.html). The formula here uses three squares per distinguished setting. The only positivity test on its Gram coefficients is $2p\lambda>1$. It uses no arithmetic certificate. The question is from [Designolle, Section VI.B](https://arxiv.org/abs/2509.10381v4). Normalization is a polynomial identity for the whole parent as in Appendix F. We do not impose a separate test on each monomial.

### How the arguments fit together

The [four-setting qutrit argument](../VisibilityAndSubrank/Quantum.md), building on [Y. Sultan Abylkairov](https://github.com/OpenRSI-Foundation/physics-commons/issues/11558), uses a strictly positive Gram block to recover individual vanishing squares. Here that method works in arbitrary dimension because both the parent and its marginal defects admit such blocks. The order of the letters matters. In the spirit of [An Ju's ordered multiplication analysis](https://hexagonmath.org/2612.13386v1) and the [interval argument](../MeasurementLimitsAndSubrank/Ordinary.md), we retain individual words until a specific averaging or cancellation step permits their removal. The fixed-rank part of [Tests](Tests.md) uses the [equal-block frame lemma](../MeasurementLimitsAndSubrank/Selected.md). Neither a numerical certificate nor a tensor subrank theorem is an input to this proof.

The [finite proof](Finite.md) shows that access to all nine projections already beats this value with amplitudes of length at most 100. The [operator-algebra proof](Gap.md) also yields a uniform gap for the maximum norm of selected sums in tracial models. These conclusions concern the convergence question. They are consistent with the predicted selected-hierarchy value of Designolle and Farkas, Conjecture 10, at these parameters.

## 1. The parent

Select one projection from each measurement and call the choices $P,Q,R$. Put
$$
 A(Q,R)=aI+b(Q+R)+QR+RQ,\quad F_P=P A(Q,R),\quad D_{QR}=QRQ-pQ.
$$
Write $D=D_{QR}+D_{RQ}$. Define by cyclic substitution
$$
 G_P=F_P^*F_P+z(D F_P+F_P^* D)+l(D_{QR}^2+D_{RQ}^2),\qquad
 G=G_P+G_Q+G_R .
$$
The scalar Gram form for $(F_P,D_{QR},D_{RQ})$ is strictly positive definite. Indeed it completes to
$$
 |F_P+zD|^2+(l/2-z^2)D^2+(l/2)(D_{QR}-D_{RQ})^2 ,
$$
where $|B|^2=B^*B$ and $l>2z^2$. Each amplitude has degree at most three.

## 2. Why the normalizer is scalar

Averaging over $P$ gives $J(Q,R)=\mathbb E_P G_P$. Write $S=Q+R$ and $W=(S-I)^2-pI$. The operator $W$ commutes with both projections and $D_{QR}=QW$, $D_{RQ}=RW$. Thus $D=SW$, $D_{QR}^2+D_{RQ}^2=SW^2$. Since $A=A(Q,R)=aI+S(S+(b-1)I)$ and $A-W=\lambda(S+(b-1)I)$,
$$
 \begin{aligned}
 J/p&=A^2+2zSWA+(l/p)SW^2\\
 &=A^2-SW(S+(b-1)I)\\
 &=a^2 I+[(2a+p-1)I+\lambda S]S(S+(b-1)I).
 \end{aligned}
$$
This cancellation is the reason for using both directed defects. The quartic and quintic terms have disappeared. Equivalently
$$
 J/p=a^2 I+u(Q+R)+v(QR+RQ)+\lambda(QRQ+RQR),
$$
where, with $c=2a+p-1$, one has $u=bc+b\lambda$, $v=c+\lambda^2$. These coefficients are positive. Hence
$$
 \mathbb E_{Q,R}J=jI,\qquad j=p(a^2+2pu+2p^2v+2p^2\lambda)>0 .
$$
The actual parent effect is $G/(3n^3j)$ because $\mathbb E G=3jI$.

## 3. Marginal squares

Fix $P$ and set
$$
 X=Q-pI,\quad Y=R-pI,\quad C=a+2bp+2p^2,\qquad
 T=F_P-CP=P[(b+2p)(X+Y)+XY+YX].
$$
Both directed defects and $T$ have mean zero. Consequently $\mathbb E_{Q,R}G_P-C^2P$ is exactly the average of the strictly positive Gram form in Section 1 applied to $(T,D_{QR},D_{RQ})$.

For the other two terms use
$$
 \mathbb E_Q J(P,Q)=tP+p(a^2+pu)(I-P)+p\lambda\,\mathbb E_Q XPX,
$$
where
$$
 t=p[a^2+(1+p)u+2pv+\lambda(p+p^2)].
$$
This follows from $\mathbb E_Q QPQ=p^2P+\mathbb E_Q XPX$. The same formula applies to $R$. This proves
$$
 \mathbb E_{Q,R}G\ \ge\ (C^2+2t)P .
$$
Every residual exhibited here is a sum of squares with amplitudes of degree at most three. In particular the residual dominates a positive constant times
$$
 (I-P)+\mathbb E_{Q,R}\left[
 XPX+YPY+(XY+YX)P(XY+YX)+D_{QR}^2+D_{RQ}^2
 \right].
$$
Indeed the three terms in $T$ involving $X$, $Y$ and $XY+YX$ are pairwise orthogonal after averaging, by centering in a label occurring just once. This domination is itself a sum-of-squares comparison.

## 4. Identifying the value

Use the three individual rank-one projections of [the trace test](Tests.md), relabelled $P,Q,R$. They obey $PQP=PRP=pP$ and $P(QR+RQ)P=2p^2P$, cyclically. They need not be members of a triple of unbiased measurements. For any real polynomial $B$ in $Q,R$,
$$
 \operatorname{Re}\operatorname{Tr}(P B)=p\operatorname{Re}\operatorname{Tr} B.
$$
Indeed $I,Q,R,QR,RQ$ span this real algebra and the assertion holds on each of them.

On this triple all directed defects vanish. With $S_3=P+Q+R$ we have
$$
 F_P S_3=C P+(a+b+p)P(Q+R)+(b+1)P(QR+RQ)=\lambda F_P
$$
by the defining cubic, and likewise cyclically. Thus $\operatorname{Tr}(S_3G)=\lambda\operatorname{Tr} G$. Now $\operatorname{Tr}G_P=\operatorname{Tr}J(Q,R)=nj$ by the trace identity and the pair overlaps. Likewise
$$
 \operatorname{Tr}(P G_P)=C^2,\qquad
 \operatorname{Tr}(P G_Q)=\operatorname{Tr}(P J(P,R))=t .
$$
For the second equality cycle the single $Q$ in $A(P,R)Q A(P,R)$ to the front of the trace with the extra $P$ included, then use the trace identity and the expansion of $J$. Thus $3(C^2+2t)=3\lambda n j$. The visibility of the normalized parent certified by Section 3 is
$$
 \frac{C^2+2t}{3nj}=\frac{\lambda}{3}.
$$
This completes the certificate. $\square$

## 5. The first sharp level

**Proposition.** For every $n\ge3$ the level-two value is strictly less than $\lambda/3$, with $p=1/n$ and the corresponding largest root as above. Thus at $n=3$ level three is the first exact level for the selected hierarchy.

Use real coefficients by averaging feasible Gram matrices and their complex conjugates. We may take a limit of level-two parent Grams if a sequence approaches the bound. In the free product of the three cyclic groups of order $n$ take the trace given by the identity coefficient. It is faithful on sums of squares by the squared coefficient norm. The reduced selected words of length at most two are independent under substitution of first-outcome projections by the three group averages, by centering them and using the reduced group-word basis. The trace inner product on that finite list is positive definite. Normalization and positivity bound the trace of the first effect by one, bounding the ordinary matrix trace of its positive Gram and giving compactness. The limit still satisfies the polynomial normalization and all operator marginal inequalities.

At equality the trace test in [Section 5 of Tests](Tests.md) forces $G$ on the model triple to be supported on the top eigenspace of $S_3$. Thus every real amplitude $L$ in a Gram factorization satisfies $L S_3=\lambda L$ on this triple. Any such amplitude with zero formal constant coefficient is identically zero as a reduced polynomial. Indeed group its terms by their first projection. The three range lines are independent, so each row separately satisfies the same equation. The row beginning with $P$ has the form
$$
 uP+vPQ+wPR,\qquad u,v,w\in\mathbb R.
$$
The operators $P,PQ,PR$ are complex linearly independent by independence of the vectors and the nonzero overlaps. In the row multiplied on the right by $S_3$, the coefficient of $PQ$ is $u+v+w\operatorname{Tr}(PRQ)/p$. Its imaginary part forces $w=0$. The coefficient of $PR$ similarly forces $v=0$, then $u=0$. This works for all three rows.

For $n>3$, applying the eigen-equation on the nonzero common kernel first forces the constant to vanish. For $n=3$, let $q$ be the monic quadratic obtained by dividing the characteristic polynomial of $S_3$ by $s-\lambda$ in the scalar variable $s$. Its constant is nonzero since the Gram determinant is positive. Then $q(S_3)$ satisfies the amplitude eigen-equation. Subtract a multiple of this formal polynomial from each amplitude to remove its constant. By the preceding argument each amplitude must be a multiple of $q(S_3)$. Thus the parent would be a positive multiple of $q(S_3)^2$. Its centered reduced word of pattern $PQPQ$ has coefficient one before this scaling, coming solely from $S_3^4$. This contradicts the singleton condition of [Tests, Section 2](Tests.md). The zero parent cannot normalize. This proves strictness. $\square$

# An explicit dimension-independent improvement for three ternary measurements

Let $h$ be the largest root of $h^3-h-2/9=0$. For every triple of three-outcome measurements, generalized visibility is at least
$$
 \boxed{\frac{1+h}{3}+10^{-32}} .
$$
In fact full-context sums of squares at **level 50** suffice. This quantifies the loss incurred by restricting the parent to the selected projections. Its small size reflects coarse uniform estimates. It does not identify the exact physical optimum.

The qualitative physical gap was reported by the [Omega Institute](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Measurement/HigherUnbiased/ContextualCore.html). We use the [symbolic parent](../TernaryMeasurementGap/Parent.md), [finite duality argument](../TernaryMeasurementGap/Finite.md) and [upper tests](../TernaryMeasurementGap/Tests.md). The impossibility of the ideal ternary relations is due to [Designolle and Farkas, Theorem 5](https://arxiv.org/abs/2609.20728v1). All estimates below use elementary inequalities directly on a truncated functional.

## 1. Approximate traciality without a fourth-root loss

Work in the universal star algebra of three ternary projective measurements. Denote individual outcomes by $P,Q,R$, and write $p=1/3$, $\lambda=1+h$, $\eta_0=\lambda/3$. At level $t=50$ allow any linear combination of words of length at most $t$ as a square amplitude, using all nine projections. The parent effects must sum to the identity, and each effect and each marginal minus the visibility times its target must be sums of these squares modulo the measurement relations.

The dual consists of hermitian functionals through length $2t$ with
$$
 \sum_P Y_P(P)=1,\qquad Y_P\ge0,\qquad Z_{PQR}=L-Y_P-Y_Q-Y_R\ge0.
$$
The first sum runs over all nine outcomes and positivity is on the allowed squares. The minimum of $L(I)$ equals the primal supremum by the strict feasibility argument in [Finite, Section 2](../TernaryMeasurementGap/Finite.md), which works at every positive level. Indeed the identity has a positive definite Gram representation by summing $w^*w$ over all words through the level and rescaling. The constant parent at visibility zero thus has strictly feasible Gram matrices.

Take a feasible dual with $L(I)\le1$ and set
$$
 \delta=L(I)-\eta_0,\quad e=500\sqrt\delta,\qquad
 a=h^2-p,\quad C=a+2hp+2p^2 .
$$
Use $F_P=P(aI+h(Q+R)+QR+RQ)$ and $D_{QR}=QRQ-pQ$. For $\|f\|_M^2=M(f^* f)$ the symbolic parent gives
$$
 \|F_P\|_{Z_{PQR}},\quad
 \|I-P\|_{Y_P},\quad \|F_P-CP\|_{Y_P},\quad
 \|D_{QR}\|_{Y_P}\ \le e . \tag{1}
$$
Indeed $\delta\ge0$ is the sum of all the dual evaluations of parent effects and marginal residuals at $\eta_0$. In the notation of [Parent, Sections 1–3](../TernaryMeasurementGap/Parent.md), $1<h<4/3$ by the cubic, $j<20$, and the parent denominator $81j<1620$. The scalar Gram block dominates $I/100$. Its quadratic form on $(f,d_1,d_2)$ dominates
$$
 |f+z(d_1+d_2)|^2+(l-2z^2)(|d_1|^2+|d_2|^2)
$$
with $|z|\le1/4$, $l-2z^2>1/54$. Use $|f|^2\le2|f+z(d_1+d_2)|^2+4z^2(|d_1|^2+|d_2|^2)$. The same block occurs on the centered amplitudes in the marginal sum with the same denominator, and the two remaining marginal groups give at least $18p a^2(I-P)/(81j)$. This proves (1).

Use words $w$ in projections and reflections $2P-I$, counting either as one letter. They act contractively on the truncated seminorms as long as the length after multiplication is at most $t$. This follows from $(2P-I)^2=I$ and positivity of $f^*(I-P)f$. Thus for $|w|\le50$ each bound in (1) also bounds $|M(w f)|$ by Cauchy–Schwarz, since $M(I)\le1$ for the individual dual functionals.

Let $T_x$ be the sum of the three $Y$ functionals in setting $x$, and $T=L/\lambda$. For $P$ in setting $x$ average $Z_{PQR}(wF_P)$ over $Q,R$ in settings $y,z$. As $C\ge1$ this gives
$$
 \big| L(wP)-Y_P(w)-(h/2)(T_y+T_z)(wP)\big|\le6e .
$$
Indeed the mean amplitude is $CP$. Replace the final $P$ in $Y_P(wP)$ by $I$ at cost $e$. In the $Y_Q$ term the average over $R$ uses $wP((a+hp)I+(h+2p)Q)$, and replacing the final $Q$ by $I$ costs at most $(h+2p)e$ by the control of $P(I-Q)$ from (1). The same holds for $Y_R$. Use $h C=2p(a+h+hp+2p)$.

Summing over $P$ gives $L(w)=T_x(w)+(h/2)(T_y+T_z)(w)$ within $18e$. Subtracting two such identities gives $|T_x(w)-T_y(w)|\le108e$, since $1-h/2\ge1/3$. The average of the three $T_x(w)$ differs from $T(w)$ by at most $9e$. Hence
$$
 |T_x(w)-T(w)|\le81e\quad(|w|\le50),\qquad
 |Y_P(w)-T(wP)|\le114e\quad(|w|\le49).
$$
By adjoints, cycling one projection inside $T$ costs at most $228e$ through length 50, and cycling a reflection costs at most $456e$.

For $D_{QR}$ this gives $|T(wD_{QR})|\le111e$ whenever the length is at most 50, using $T_x$ for the remaining setting and (1). Furthermore
$$
 |T(w(F_P-CP)P)|\le (14\cdot114+1)e
$$
through length 50, by comparing directly with $Y_P(w(F_P-CP))$ and using the coefficient sum bound 14 for $F_P-CP$. This linear comparison avoids applying Cauchy–Schwarz to an already estimated squared norm. Since $(F_P-CP)P$ equals
$$
 h(D_{PQ}+D_{PR})+P(QR+RQ)P-2p^2P,
$$
we obtain the following substitutions **anywhere** inside $T$, with absolute error at most $\epsilon=10^5e$ per use through total length 50:
$$
 PQP=pP,\qquad P(QR+RQ)P=2p^2P .
$$
Indeed move the trailing word around the trace first. This costs at most $50\cdot456e$ times the coefficient sum of the difference, which is less than three. The substitutions hold in all orders.

## 2. A short path calculation

We give the details of error accounting. An equality of cost $c$ and length $d$ means its difference, evaluated under $T$ with arbitrary surrounding words of total length at most $50-d$, is bounded in modulus by $c\epsilon$. Costs add and lengths take maxima under addition. Multiplication on either side by a polynomial of length $m$ and absolute coefficient sum $s$ increases the required length by $m$ and multiplies the cost by $s$. Taking adjoints preserves both bounds. Exact projection relations are free.

Write $P_0,P_1,P_2$ for the first measurement and $E=P_0$. Use either of two distinct outcomes $Q,Q'$ of the second measurement and fix an outcome $R$ of the third. Set
$$
 A_{ij}=3P_i Q P_j,\quad A'_{ij}=3P_iQ'P_j,\quad B_{ij}=3P_i R P_j .
$$
Each of these has length three. For distinct endpoints it has coefficient sum at most two in our convention since $3P_iQP_j=(3/2)P_i(2Q-I)P_j$. For all indices the following relations have costs 3 and 9 respectively and length at most six:
$$
 A_{ii}=P_i,\qquad A_{ij}A_{jk}=A_{ik}.
$$
The second uses $QP_jQ=pQ$. Both hold also for the other two families. For repeated endpoints the raw coefficient bound is three.

Let $x_0=E$, $x_i=A_{0i}$ for $i=1,2$ and use primes for the second choice. Then
$$
 x_i^*x_i=P_i,\qquad x_i x_i^*=E,\qquad x_i A_{ij}=x_j
$$
cost at most 12 each, at length six. Put $G_{ij}=x_i B_{ij} x_j^*$, so $G_{ij}^*=G_{ji}$.

We first obtain
$$
 G_{ij}+G_{ji}=0\quad(i\ne j) \tag{2}
$$
with cost 700 and length 12, likewise for the primed $x$ with the same $B$. Indeed the triple substitution, with the first measurement inserted between $Q,R$, gives
$$
 \sum_j(A_{ij} B_{ji}+B_{ij} A_{ji})=2P_i
$$
at cost 9. Sandwich by $x_i,x_i^*$. Replacing $x_i A_{ij}$ by $x_j$ and taking adjoints gives $\sum_j(G_{ij}+G_{ji})=2E$ at cost at most $36+6\cdot12\cdot2\cdot2+24=348$. For $j=i$ the factor $B_{ii}$ costs a multiplier three rather than two, but $x_i A_{ii}=x_i$ then costs at most six by the diagonal substitution. The $j=i$ term is $2E$ within $2(4\cdot3+12)=48$. Each of the three pair sums is isolated by adding two equations, subtracting the third and dividing by two.

## 3. The incompatible transports

Put $U=x'_1 x_1^*$ and $V=x'_2 x_2^*$ in the $E$ corner. Their coefficient bounds are four and lengths six. Both are unitary within cost $4\cdot12+12=60$, length 12. We have $E+U+V=0$ at cost 12, length six. Indeed $\sum_i A'_{0i}A_{i0}=0$ exactly by orthogonality, and $A'_{00}A_{00}=E$ costs at most $3\cdot3+3$. Thus
$$
 E+U+U^*=0,\qquad V=U^*,\qquad U^2=U^*
$$
at costs $228,240,1200$ and lengths $12,12,18$. For the first, replace $V,V^*$ in $VV^*=E$ by $-E-U,-E-U^*$ and use $UU^*=E$, costing $120+12(4+5)$. The second follows by subtraction. Multiply the first by $U$ and use $UU^*=E$ and the first again for the third, costing $4\cdot228+60+228$.

Using $x_i^* x_i=P_i$ gives
$$
 U G_{10}=G'_{10},\qquad V G_{20}=G'_{20},\qquad U G_{12}V^*=G'_{12}
$$
at costs $48,48,480$, lengths $12,12,21$. Indeed a single replacement in the first two has multiplier four, and the two in the third have multipliers at most 32 and eight. Hence by (2)
$$
 U G_{10}=G_{10}U^*,\qquad U^*G_{20}=G_{20}U
$$
at costs $3600,5600$ and length 18. The first uses $2\cdot48+700+4\cdot700$, and the second additionally replaces $V,V^*$ at cost $2\cdot240\cdot4$. Now $G_{10}G_{02}=G_{12}$ costs 36 at length 12 by the $B$ product rule. Thus
$$
 U G_{12}=G_{12} U
$$
costs at most $2\cdot36\cdot4+4(3600+5600)<38000$ at length 24, by moving $U$ through the two factors with the preceding identities and their adjoints.

Consequently $G'_{12}=G_{12} U^*$ costs at most
$$
 480+38000\cdot4+8\cdot4\cdot240+8\cdot1200<170000
$$
at length 30. Indeed commute $U$ past $G_{12}$, replace $V^*$ by $U$, then replace $U^2$ by $U^*$. Taking adjoints and using (2) for both choices gives
$$
 G_{12}(U^*-U)=0
$$
at cost $2\cdot170000+700+4\cdot700+38000<390000$ and length 30. Multiply on the left by $G_{21}$. The identity $G_{21}G_{12}=E$ costs at most $16\cdot12+4\cdot9+24=252$ at length 18 by reducing $x_1^*x_1$, then $B_{21}B_{12}$ and finally $x_2 B_{22}x_2^*$. Thus $U^*=U$ costs at most $8\cdot390000+8\cdot252<3200000$ at length 39.

Multiplying by $U$ and using $UU^*=E$, $U^2=U^*$ gives $E=U^*$ within cost $13000000$ at length 45. With its adjoint and $E+U+U^*=0$ this gives $E=0$ within cost $10^7$ at length 45. Perform the same argument with each initial index in place of zero. Therefore
$$
 \frac13\le T(I)\le 3\cdot10^7\epsilon
       =3\cdot10^7\cdot10^5\cdot500\sqrt\delta .
$$
This yields $\delta>10^{-32}$ as claimed. Since the supremum strictly exceeds the stated guarantee, a feasible level-50 parent exists at that guarantee. Simultaneous projective dilation and compression give the assertion for general finite-dimensional POVMs as in [Finite, Section 1](../TernaryMeasurementGap/Finite.md). $\square$

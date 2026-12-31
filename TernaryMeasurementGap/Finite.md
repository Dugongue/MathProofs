# A finite level separating full and selected parents for three ternary measurements

A gap between selected rules and the physical optimum for three ternary measurements is reported in [Contextual gluing and selected-parent SOS dual bounds](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Measurement/HigherUnbiased/ContextualCore.html). Here we show that an explicit finite level of the **full** polynomial hierarchy already witnesses strict improvement. We use finite-dimensional separation and bounded-length identities. The last contradiction follows the normal form in [Designolle and Farkas, Theorem 5 and Appendix B](https://arxiv.org/abs/2609.20728v1).

## 1. Assertion

In the complex unital star algebra of three ternary projective measurements take letters $P_i,Q_j,R_k$ for $i,j,k=0,1,2$, with the usual self-adjoint projection, orthogonality and completeness relations within each measurement. No relations join different measurements. Write $V_t$ for the span of words of length at most $t$ including the unit, and $\Sigma_t$ for all finite sums of $f^*f$ with $f\in V_t$.

A full parent consists of elements $G_{ijk}\in\Sigma_t$ summing to $I$ with marginal residuals such as $\sum_{jk}G_{ijk}-\eta P_i$ also in $\Sigma_t$. All input letters may appear in each $G_{ijk}$. The hierarchy in [Designolle, Eq. (49)](https://arxiv.org/abs/2509.10381v4) instead uses the same polynomial of the three selected projections at every tuple.

**Theorem.** Put $p=1/3$ and take $h$ the largest root of $h^3-3ph-2p^2=0$. At $t=100$ there is a full parent at visibility strictly larger than $(1+h)/3$.

Together with the [all-level upper bound](Tests.md), this separates one finite level of the full hierarchy from every level of the selected hierarchy. This existence proof does not quantify the gap or minimize the level. Substituting arbitrary projective measurements gives actual parents, and compression of simultaneous dilations gives the same guarantee for POVMs. For the latter, extend each isometry $\xi\mapsto\sum_i \sqrt{E_i}\xi\otimes e_i$ on the same initial copy of the space to a unitary, then conjugate the coordinate projections.

## 2. Equality in the dual

Write $P,Q,R$ for individual outcomes of the three measurements and use cyclic permutations freely. Set
$$
 a=h^2-p,\quad A(Q,R)=aI+h(Q+R)+QR+RQ,\quad F_P=P A(Q,R),
 \quad D_{QR}=QRQ-pQ,\quad c=a+2hp+2p^2 .
$$
We use the following facts from the [three-outcome parent proof](Parent.md) at $\eta_0=(1+h)/3$.

* The selected parent is a positive multiple of a sum of squares whose Gram matrix is strictly positive on the list consisting of the three $F_P$ and six $D_{QR}$ in each tuple.
* The marginal residual at $P$ is a sum of squares including positive multiples of the square of $I-P$ and of all $D_{QR}$ for the other two settings. They also include positive multiples of the squares of $F_P-cP$. Here a square of $f$ means $f^*f$. Indeed the residual includes a positive multiple of the strictly positive Gram form on $(F_P-cP,D_{QR},D_{RQ})$, since $p/(1+h)>2z^2$ with $z=-1/(2(1+h))$. The positive multiple of $I-P$ comes from the scalar identity terms in the two remaining marginal groups.

Suppose there is no strict improvement at level $t=100$. The dual variables are hermitian functionals on $V_{2t}$ denoted by $L$ and $Y_P$ for every outcome of every measurement. The dual minimizes $L(I)$ subject to
$$
 \sum_{\text{all nine outcomes }P}Y_P(P)=1,\qquad
 Y_P\ge0,\quad Z_{PQR}=L-Y_P-Y_Q-Y_R\ge0 ,
$$
where positivity means on $\Sigma_t$. In particular $L\ge0$. The formula follows by using $L$ on the parent normalization and $Y_P$ on the marginal inequalities. The dual minimum $\eta_0$ is attained by finite-dimensional semidefinite duality. Indeed $I$ has a positive definite Gram matrix in any basis of $V_t$ since summing $w^*w$ over all outcome words of each fixed length gives a positive multiple of $I$ by completeness, and the words through length $t$ span. The constant parent $I/27$ at visibility zero therefore has strictly feasible Gram matrices also for its residuals. The objective is bounded by one by evaluating a measurement and summing the marginal inequalities.

For any feasible parent, $L(I)-\eta$ is the sum of the $Z_{PQR}$ on its effects and the $Y_P$ on its residuals. At the indicated selected parent every summand vanishes. Call $f\in V_t$ null for $M$ if $M(f^*f)=0$. Then $M(wf)=0$ for $w\in V_t$ by Cauchy-Schwarz, and nullity is preserved by left multiplication by an outcome letter when the length stays within $t$, since a projection and its complement are squares. The preceding Gram properties now imply

* $F_P$ is null for $Z_{PQR}$.
* $I-P$, every $D_{QR}$ and $F_P-cP$ are null for $Y_P$.

Let $T_1,T_2,T_3$ be the sums of the $Y$ functionals within the three respective measurements. For $w\in V_t$, sum $Z_{PQR}(w F_P)=0$ over $Q,R$. The left-hand $L$ term is $9c L(wP)$ and the $Y_P$ term is $9cY_P(w)$. For $Y_Q$ sum over $R$ first and replace a final $Q$ by the identity using nullity of $P(I-Q)$, giving $3(a+h+hp+2p)Y_Q(wP)$. The same holds for $Y_R$. Since $hc=2p(a+h+hp+2p)$, this gives
$$
 L(wP)=Y_P(w)+\tfrac h2 (T_2+T_3)(wP).
$$
Summing over $P$ and cycling gives $T_1=T_2=T_3=T=L/(1+h)$ on $V_t$, since $h<2$. Consequently
$$
 Y_P(w)=T(wP)=T(Pw)\qquad(w\in V_{t-1}).
$$
The second equality follows by taking adjoints. Thus $T$ is tracial through length $t$, and $T(I)=1/3$.

## 3. Permitted substitutions

Use $T=L/(1+h)$ on the full dual domain. For any outcomes $Q,R$ the polynomial $D_{QR}$ is null for $T_1$ by summation, so is null for $T$. This holds for every ordered pair from distinct measurements. Also $(F_P-cP)P$ is null for $T$ since by cyclicity and the preceding formula
$$
 T\big(P(F_P-cP)^*(F_P-cP)P\big)
 =Y_P\big((F_P-cP)^*(F_P-cP)\big)=0 .
$$
Subtract the pair relations to get the following null differences, including all permutations:
$$
 P Q P=pP,\qquad P(QR+RQ)P=2p^2P .
$$
In particular an equality here is a substitution **inside** $T$ even with arbitrary words on both sides, so long as the full length stays at most $100$. Indeed rotate the surrounding word to the left and apply Cauchy-Schwarz to the null difference. No global tracial extension is assumed.

A derivation of cost $d$ means that the difference of its two sides is a sum of instances of these null differences with words on either side, each instance having total length at most $d$, modulo the original measurement relations. It can thus be used in a larger calculation at additional cost bounded by the surrounding word length. Sums of derivations use the maximum cost.

## 4. The bounded-length contradiction

Put $e_{ij}=3P_iQ_0P_j$ and $E=P_0$. These are matrix units with $e_{ii}=P_i$ at cost six, by the pair identities. In the corner with unit $E$ put
$$
 U_{ib}=3 e_{0i} Q_b E,\qquad V_i=3 e_{0i} R E
$$
for a fixed outcome $R$ of the last setting. Each abbreviated letter has length at most five. They are unitaries in the corner, and
$$
 U_{ib} U_{jb}^*=3 e_{0i} Q_b e_{j0},\qquad
 V_i V_j^*=3 e_{0i} R e_{j0}.
$$
Indeed use $Q_b E Q_b=p Q_b$ for the first product and $P_i Q_b P_i=pP_i$ for its diagonal reduction. For the opposite product $U_{ib}^*U_{ib}$ use $e_{i0}e_{0i}=P_i$ and $Q_b P_i Q_b=pQ_b$. The same proof applies to $V$. The costs so far are at most ten.

We have $U_{0b}=U_{i0}=E$, and
$$
 \sum_i U_{ib}=0\ (b\ne0),\qquad \sum_b U_{ib}=0\ (i\ne0).
$$
Use $\sum_i e_{0i}=3E Q_0$ and completeness. Thus $U=U_{11}$ and $U_{21}=-E-U$ are unitary, so $U+U^*=-E$, $U_{21}=U^*$ and $U^2+U+E=0$. These derivations cost at most twenty, including multiplying the linear relation by $U$.

For each $i,b$ sandwich the triple relation for $P_i,Q_b,R$ by $e_{0i},e_{i0}$ and insert $\sum_j P_j$ between $Q_b$ and $R$ in both orders. The product identities give
$$
 \sum_j (U_{ib}U_{jb}^* V_j V_i^*+V_i V_j^* U_{jb}U_{ib}^*)=2E.
$$
The term $j=i$ already contributes $2E$. Conjugating the rest by $U_{ib}^*$ on the left and $U_{ib}$ on the right shows that for $W_i=U_{ib}^* V_i$ the three self-adjoint elements
$$
 H_{ij}=W_i W_j^*+W_j W_i^*\qquad(0\le i<j\le2)
$$
sum to zero in pairs. They therefore vanish separately. The sandwich costs at most ten, expansion into products of four letters costs at most twenty, and conjugation followed by the unitary cancellations costs at most thirty.

For $b=0$ this gives $B_{ij}=V_iV_j^*$ skew-adjoint if $i\ne j$. At $b=1$ the same equations using $U_{21}=U^*$ give
$$
 U^* B_{10}= B_{10} U,\qquad U B_{20}= B_{20} U^*,\qquad
 U B_{21} U= U^* B_{21} U^* .
$$
These identities cost at most forty, since skew-adjointness uses at most two surrounding abbreviated letters and the replacement of $U_{21}$ uses at most three. But $B_{21}=B_{20} B_{10}^*$, so
$$
 U B_{21}= B_{20} U^* B_{10}^*=B_{20} B_{10}^* U=B_{21} U.
$$
This costs at most fifty. The third identity and this commutation give $B_{21}U^2=B_{21}(U^*)^2$. Cancel the unitary on the left to get $U^2=(U^*)^2$, at cost at most sixty-five. Subtracting the two quadratic equations gives $U=U^*$. Hence $2U=-E$, contradicting unitarity unless $E=0$. Explicitly $4E=4U^*U=E$ at cost at most seventy. Finally $P_i=e_{i0} E e_{0i}=0$ at cost at most seventy-six, so $I=0$ at the same cost. Applying $T$ contradicts $T(I)=1/3$, as required. $\square$

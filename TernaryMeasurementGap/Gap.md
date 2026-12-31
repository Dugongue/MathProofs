# Full-context sums of squares strictly improve the three-outcome threshold

For three settings of three outcomes, allowing the parent to use the **whole list** of outcome projections gives a strictly better dimension-independent guarantee than every level of the selected-outcome hierarchy. A single finite-degree full-context sum-of-squares certificate suffices. A [separate finite-dimensional proof](Finite.md) gives the explicit level 100.

The strict physical gap has been reported in [Contextual gluing and selected-parent SOS dual bounds](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Measurement/HigherUnbiased/ContextualCore.html) by trureturing. We give a direct argument in the full universal algebra using a five-moment obstruction, the analytic [parent identity](Parent.md) and the [upper bound](Tests.md), without any external matrix certificate. The original hierarchy questions are [Designolle, Section VI.B](https://arxiv.org/abs/2509.10381v4) and [Designolle and Farkas, Appendix F](https://arxiv.org/abs/2609.20728v1).

## 1. Statement

Let $p=1/3$, take the largest root $h$ of $h^3-3ph-2p^2=0$, and set $\lambda=1+h$, $\eta_0=\lambda/3$. Thus $1<h<2$. Work in the universal unital complex $C^*$-algebra $\mathcal A$ on three projective measurements with three outcomes each, the full unital free product of three copies of $\mathbb C^3$. The polynomial relations say that each measurement is a triple of pairwise orthogonal self-adjoint projections summing to $I$. Write $P,Q,R$ for selected outcomes, one per setting, and $M_P(G)=\sum_{Q,R} G_{PQR}$ for a marginal.

**Theorem.** There are $\epsilon>0$ and 27 polynomials $G_{PQR}$ in the nine projections, summing to $I$ modulo the relations, for which
$$
 G_{PQR},\qquad M_P(G)-(\eta_0+\epsilon)P
$$
and the analogous differences in the other settings are sums of hermitian squares modulo the relations. In particular
$$
 \sup_t\chi^g_{3,t}(3)\ \le\ \eta_0\ <\ \chi^g_3(3).
$$
The left side uses the selected-outcome hierarchy. The right side allows each experiment its own parent and takes the infimum over dimensions.

From [the lower certificate](Parent.md) we need only a normalized family $G^0$ and a number $c>0$ with
$$
 G^0_{PQR}\ge c F_P^*F_P,\qquad M_P(G^0)-\eta_0 P\ge c(I-P), \tag{1}
$$
in all orders, where $F_P=P(aI+h(Q+R)+QR+RQ)$ and $a=h^2-p$. The argument applies to any certificate with just these two strict directions.

## 2. A separating family must be tracial

Consider the affine image
$$
 \left((G_{PQR}),\ (M_P(G)-\eta_0P)_P\right)
$$
of all self-adjoint families in $\mathcal A$ summing to $I$. The second list runs over all nine outcomes. We show it meets the open cone where all entries dominate a positive scalar times $I$.

Suppose otherwise. By real Hahn–Banach separation from this open convex cone, there are positive functionals $d_{PQR},Y_P$ on $\mathcal A$, not all zero, whose combined value on the affine image is at most zero. Indeed a separating functional bounded below on the open cone is nonnegative there by scaling, its infimum there is zero, and continuity extends nonnegativity to the closed cone. We take complex linear extensions from the self-adjoint part. The value on the affine image must be constant. Varying two entries of $G$ by opposite self-adjoint increments gives a common positive functional $Z$ with
$$
 d_{PQR}=Z-Y_P-Y_Q-Y_R. \tag{2}
$$
At $G^0$ the combined value is also nonnegative and hence zero. Each term vanishes. By (1) and Cauchy–Schwarz, for every $B\in\mathcal A$,
$$
 Y_P(B)=Y_P(PB)=Y_P(BP),\qquad d_{PQR}(F_P^* B)=0. \tag{3}
$$

For setting $x$ put $T_x=\sum_{P\text{ in }x}Y_P$. Average the second equation in (3) for fixed $P$ in setting $x$ over the outcomes of the two other settings $y,z$ uniformly and independently. With
$$
 C=a+2ph+2p^2,\qquad L=a+(1+p)h+2p,
$$
we get
$$
 C Z(PB)=C Y_P(B)+pL(T_y+T_z)(PB).
$$
Indeed the average of $F_P^*$ is $CP$. For $Y_Q$, first average over $R$. The factor to the left of $PB$ is then $(a+ph)I+(h+2p)Q$, giving $L$ by (3). The $Y_R$ term works the same way.

The cubic for $h$ says $pL/C=h/2$. Summing over $P$ yields
$$
 Z=T_x+(h/2)(T_y+T_z).
$$
As $h/2\ne1$, the three sums coincide with one functional $T$, and $Z=\lambda T$. Substituting back gives
$$
 Y_P(B)=T(PB)=T(BP)
$$
where the last equality follows by taking adjoints. Thus $T$ is tracial by cycling generators. It is nonzero by (2) and positivity. Normalize it to a state $\tau$.

Pass to the representation of $\mathcal A$ by left multiplication on the Hilbert space completion for $\|B\|_2^2=\tau(B^*B)$ modulo null vectors. Traciality makes the null space a two-sided ideal and $\tau$ faithful on the represented algebra. In particular if $\tau(B^*B)=0$, then every $BA$ is null since $\|BA\|_2\le\|A\|\|B\|_2$. By (2),
$$
 S=P+Q+R\le\lambda I\quad\text{for every triple}. \tag{4}
$$
Indeed $\tau(B^*(\lambda I-S)B)=d_{PQR}(BB^*)/T(I)\ge0$ on a dense set of vectors.

## 3. The five-moment obstruction

We prove a separate fact. No three ternary projective measurements in a unital $C^*$-algebra with faithful tracial state satisfy (4).

Write $m_j=\mathbb E\tau(S^j)$ for uniform independent choices of the three labels. As reference use three ray projections in $\mathbb C^3$ with squared overlaps $p$ and cyclic trace of real part $p^2$, as in [the model triple](Tests.md). Let $m_j^0$ be the normalized trace of the $j$-th power of their sum, whose characteristic polynomial is
$$
 f(s)=s^3-3s^2+2s-2p^2.
$$
Trace moments agree through degree three. Indeed adjacent repetitions, including cyclic ones, contract. Singletons can be removed under the expectation with a factor $p$. For the reference triple the same rules hold for real parts of traces through degree three by the given overlaps. We take real parts word by word.

For a pair of settings put
$$
 \Delta_{xy}=\mathbb E\tau\big((PQP-pP)^2\big)
 =\mathbb E\tau(PQPQ)-p^3\ge0.
$$
The equality uses $\mathbb E\tau(P)=p$ and $\mathbb E\tau(PQ)=p^2$. In degree four the only remaining terms are the two alternating words per pair. In degree five any word with no singleton uses at most two letters. For a fixed pair exactly ten words have four cyclic transitions, since the one equal edge and its letter determine the word. They reduce to alternating words of length four. All others on that pair reduce to shorter traces. For three letters a singleton is present. For each alternating pair there are ten words obtained by inserting the third letter once, choosing one of five positions and one of two alternating strings. These cost $p$ times the degree-four trace. The same singleton deletion holds for the real reference traces: deleting one letter from a word on three leaves a word in two, which reduces by the ray sandwich rules to a scalar times $I,P,Q,PQ$ or $QP$. Against any of these the third ray acts as $pI$ in real trace. Thus
$$
 m_4-m_4^0=\delta=2\sum_{x<y}\Delta_{xy},\qquad
 m_5-m_5^0=5(1+p)\delta .
$$

Put $q(s)=f(s)/(s-\lambda)=s^2+(\lambda-3)s+\lambda^2-3\lambda+2$. The reference expectation of $(\lambda I-S)q(S)^2$ vanishes. Its two highest coefficients are $-1$ in degree five and $6-\lambda$ in degree four. Consequently
$$
 0\le\mathbb E\tau((\lambda I-S)q(S)^2)
   =(6-\lambda-5(1+p))\delta\le0.
$$
The coefficient is strictly negative. Faithfulness gives $PQP=pP$ for every ordered pair from different settings, using cyclicity for the reverse orientation. Every positive term $(\lambda I-S)q(S)^2$ vanishes as well, so $f(S)=0$.

Compressing this identity by $P$ gives
$$
 P(QR+RQ)P=2p^2P . \tag{5}
$$
Indeed with $D=P(QR+RQ)P$, the compressions of $S,S^2,S^3$ are $(1+2p)P$, $(1+6p)P+D$, and $(1+12p+6p^2)P+4D$ respectively, by expansion and the pair identities. Use $p=1/3$.

## 4. A unitary contradiction

We follow [Designolle and Farkas, Appendix B](https://arxiv.org/abs/2609.20728v1) in a faithful Hilbert space representation of these relations. Take the first measurement as coordinate subspaces. The second and third measurements have ranges represented by block isometry columns with three unitary entries times $1/\sqrt3$, after making identifications of the coordinate spaces with a common Hilbert space $K$. Indeed $\sqrt3 P_i$ from each such range to each coordinate space is unitary by both sandwich identities. All spaces are nonzero.

Choose the coordinate identifications using the first column of the second measurement, making its three entries $I$ after omitting the scalar factor. By choices of domain identifications make each column's top entry $I$. For the second column of the second measurement, orthogonality with the first gives $I+U+U'=0$ for two unitaries $U,U'$. Unitarity of $I+U$ implies $U+U^*=-I$, so $U'=U^*$ and $I+U+U^2=0$.

Take one column $(I,V,W)$ of the third measurement. For either column $(U_1,U_2,U_3)$ of the second measurement just described, put
$$
 H_1=U_1^*,\qquad H_2=U_2^* V,\qquad H_3=U_3^* W.
$$
In each coordinate $i$, conjugating (5) by $U_i$ and dividing by $p^2$ yields
$$
 \sum_{j\ne i}(H_jH_i^*+H_iH_j^*)=0.
$$
The three equations imply each pair term vanishes by addition and subtraction. For the first column this says $V,W$ are skew-adjoint and anticommute. For the second it says $U^*V,UW$ are skew-adjoint. Hence $VU=U^*V$ and $WU=U^*W$. Thus $VW$ commutes with $U$. But
$$
 (U^*V)(UW)^*=-U^{-2}VW=-U VW
$$
must also be skew-adjoint. Since $VW$ is skew-adjoint and unitary, this forces $U=U^*$, incompatible with $U+U^*=-I$. This proves the obstruction and contradicts separation.

In fact there is a uniform positive gap above $\lambda$ in the maximum of the 27 sum norms over all tracial models. Otherwise take a weak-star cluster point of the induced tracial states on $\mathcal A$ along a minimizing sequence tending to $\lambda$. Testing the norm inequalities against $BB^*$ and passing to the faithful tracial representation as in Section 2 would give (4).

## 5. Exact polynomial certificates

Section 2 therefore gives a normalized family of elements of $\mathcal A$ with strictly positive entries and strictly positive marginal differences at $\eta_0$. Increasing the visibility by a sufficiently small $\epsilon>0$ preserves these strict inequalities. Approximate 26 entries in norm by self-adjoint polynomials, defining the last by subtraction from $I$. Sufficiently small approximation errors preserve strictness by finiteness, with exact normalization.

For completeness every strictly positive self-adjoint polynomial here is a sum of hermitian squares modulo the relations. Let $\Sigma$ be this cone in the algebraic quotient. For any word $w$, $I-w^*w\in\Sigma$ by telescoping products of projections. Thus $2I\pm(w+w^*)\in\Sigma$ by adding $(I\pm w)^*(I\pm w)$, and the same holds after multiplying $w$ by a unit complex scalar. Every self-adjoint polynomial is therefore bounded on both sides by scalar multiples of $I$ in this order.

On the real self-adjoint part define the finite sublinear functional
$$
 b(X)=\inf\{r:rI-X\in\Sigma\}.
$$
Any concrete state bounds this infimum below and $b(rI)=r$. If $A\notin\Sigma$, then $b(-A)\ge0$. By Hahn–Banach a real linear functional dominated by $b$ attains $b(-A)$ at $-A$. It is unital, nonnegative on $\Sigma$ and nonpositive on $A$. Its complex extension gives a unit vector state in a representation by the usual inner product construction on polynomials. Indeed for every projection generator $E$ one has $X^* E X\le X^*X$ in the sum-of-squares order, so left multiplication by $E$ is contractive and preserves the null space. The resulting bounded projections obey the relations, giving a representation of $\mathcal A$. This contradicts strict positivity of $A$ in $\mathcal A$. Applying this argument to the finitely many entries and differences proves the certificate assertion.

Finally every triple of three-outcome POVMs has a common projective dilation: for each measurement the isometry $\xi\mapsto(\sqrt{E_j}\xi)_j$ into three copies gives its effects by compression of coordinate projections. In finite dimension extend each isometry from the same first copy to a unitary and conjugate its coordinate projections back. Compressing the common parent gives the same guarantee for the original measurements. Together with [the upper tests](Tests.md) this proves the theorem. $\square$

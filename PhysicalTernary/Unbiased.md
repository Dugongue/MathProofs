# Pairwise unbiased ternary triples with a reducing orientation

## 1. The result

Work in a nonzero finite-dimensional complex Hilbert space. Three projective measurements with three outcomes each are pairwise mutually unbiased when $PQP=P/3$ for every ordered choice of outcomes of different measurements. Let $\omega=\exp(2\pi\mathrm i/3)$. For the first pair use the coordinate and Fourier-column normal form
$$
 P_i=|i\rangle\langle i|\otimes I,\qquad
 Q_b=J_bJ_b^*,\qquad
 J_b=\frac1{\sqrt3}(I,U^b,U^{-b})^{\mathsf T},\qquad U^2+U+I=0 ,
$$
where $U$ is unitary and $i,b=0,1,2$. We call the two eigenspaces of $U$ the two orientations of this pair. The pair has this form by [Designolle and Farkas, Appendix B](https://arxiv.org/abs/2609.20728v1). Indeed the sandwich identities make the blocks of each column unitary after multiplication by $\sqrt3$. Dephase the first column and first row by choosing the domain and coordinate identifications. The next column then has entries $I,U,-I-U$ up to normalization, and unitarity yields $U^*=-I-U$. The last column space is the remaining orthogonal complement.

**Theorem.** Suppose the two orientation spaces, lifted by the coordinate factor, reduce the third measurement. This is automatic if the first pair is the ordinary coordinate and Fourier pair tensored with an identity. Then the triple splits into an orthogonal direct sum of triples of ordinary qutrit mutually unbiased bases, with outcome permutations allowed independently on each summand. Its generalized visibility is exactly
$$
 \eta_g=L/3,\qquad L=1+h,\qquad h^3-h-1/3=0,\quad h>1 .
$$
Here $\eta_g$ is the largest $\eta$ for which one parent POVM has every marginal effect dominating $\eta$ times its designated original projection. Its white-noise visibility, with marginals required to equal $\eta P+(1-\eta)I/3$, is exactly $(L-1)/2$.

## 2. One unbiased outcome

Restrict to either orientation and, by a relabeling, take $U=\omega I$. Any outcome of the third measurement has range given by an isometry $(I,V,W)^{\mathsf T}/\sqrt3$ with $V,W$ unitary. Unbiasedness relative to all three Fourier columns means that
$$
 I+\omega^{-b} V+\omega^b W
$$
times its adjoint is $3I$ for all $b$. Comparing Fourier coefficients gives
$$
 A+B+C=0,\qquad CBA=I,\qquad A=V,\ B=WV^*,\ C=W^* .
$$

**Lemma.** Such three unitaries are commuting cube roots of unity.

Put $T=A^* B$. Unitarity of $A^* C=-I-T$ gives $I+T+T^2=0$, hence $B=AT$ and $C=AT^*$. Thus $T^*AT=A^{-2}$ by $CBA=I$. Iterating three times gives $A^9=I$. If an eigenvalue of $A$ were not a cube root, its orbit under $z\mapsto z^{-2}$ would have three distinct elements. For an eigenvector $v$ the nonzero orthogonal vectors $v,Tv,T^2v$ would sum to a nonzero fixed vector of $T$, a contradiction. Consequently $A^3=I$, whence $A$ and $T$ commute. This proves the lemma.

Diagonalize $V,W$ together for this outcome. Each scalar column is $(1,\omega^u,\omega^v)^{\mathsf T}/\sqrt3$. Its exponents are a unique quadratic $a i^2+b i$ at $i=0,1,2$ modulo three. Necessarily $a\ne0$ since otherwise it is itself a Fourier column. Write $H_{ab}$ for the resulting ray projections for $a=1,2$ and $b=0,1,2$. They form two orthonormal bases unbiased to one another and to both initial bases. Indeed the absolute square of a nontrivial quadratic exponential sum modulo three is three, by expanding the square and summing at each fixed index difference.

## 3. Aligning all the outcomes

For each outcome $c$ the preceding step gives
$$
 R_c=\sum_{a,b} H_{ab}\otimes E_{c,a,b}
$$
for an orthogonal partition of the multiplicity space by projections $E_{c,a,b}$, possibly zero. At different $c$ the ranges must be orthogonal. Thus entries from different bases $a$ have orthogonal multiplicity supports even across different rows $c$, since their ray overlaps are nonzero. It follows that $\sum_b E_{c,a,b}$ is independent of $c$ by comparison with each other row's partition.

On each of these common basis sectors, the three-by-three matrix $(E_{c,a,b})_{c,b}$ has rows and columns that are orthogonal partitions of the identity, using $\sum_c R_c=I$ for the column sums. All its entries commute. Indeed after permuting rows and columns call two entries in distinct rows and columns $P=E_{11},Q=E_{22}$ with $a$ suppressed. Then $PQE_{12}=0$ and $PQE_{13}=P(I-E_{21}-E_{23})E_{13}=0$, so $PQ=PQP$. Simultaneous diagonalization gives an ordinary permutation on each eigenspace, proving the asserted splitting.

## 4. Matching generalized and white-noise bounds

We give the qutrit calculation for clarity, following the maximal-eigenspace method of [Designolle, Skrzypczyk, Fröwis and Brunner](https://arxiv.org/abs/1805.09609). For one scalar summand let $P_i,Q_b,R_c$ have exponents as above, with fixed quadratic coefficient $a$ for $R$. Write $S=P_i+Q_b+R_c$. Its characteristic polynomial at $1+x$ is
$$
 x^3-x-2\operatorname{Re}\operatorname{Tr}(P_i Q_b R_c)
$$
by the Gram matrix. The trace is
$$
 \frac19\sum_{t=0}^2\omega^{a t^2+(2ai+c-b)t}.
$$
The real part is zero for $2ai+c-b=0$ and $1/6$ otherwise, by pairing the two nonzero $t$. Thus $\|S\|\le L$ and exactly 18 triples achieve $L$, each with simple maximal eigenvalue. Call them high triples. Any parent dominating the inputs at visibility $\eta$ gives $9\eta\le\sum\operatorname{Tr}(S G_{ibc})\le3L$ by the marginal tests.

On the high triples take $G_{ibc}$ equal to one sixth of the top eigenprojection, and set all other effects to zero. Simultaneous coordinate shifts $|i\rangle\mapsto|i+1\rangle$ and modulations $|i\rangle\mapsto\omega^i|i\rangle$ preserve the three bases and permute the parent. The sum is therefore scalar, since commuting with the modulation makes a matrix diagonal and commuting with the shift makes it constant on the diagonal. Its trace is three.

The marginals are diagonal in their respective bases. Indeed each basis is the simple eigenbasis of a product of a shift and a modulation or of a modulation alone, by differencing its quadratic phases. These products leave every projection of that basis fixed. Moreover parity $|i\rangle\mapsto|-i\rangle$ preserves all three bases, fixing label zero and swapping the other two in each. Conjugating by shifts and modulations gives the corresponding swap fixing any specified outcome. Thus each marginal has equal eigenvalues on the complement of its chosen ray and trace one by transitivity.

On any high triple the top eigenprojection is a quadratic polynomial in $S$. Its trace against each of the three chosen rays is the same, since for each chosen ray $P$ the quantities $\operatorname{Tr}P$, $\operatorname{Tr}(PS)$ and $\operatorname{Tr}(PS^2)$ depend only on the common pair overlap and the real cyclic trace. Their equal contributions to the top eigenvalue are therefore $L/3$ each. Each outcome occurs in six high triples. Hence its marginal has eigenvalue $L/3$ on the designated ray, attaining both claimed bounds. For white noise the upper bound also follows from $\eta+(1-\eta)/3\le L/3$. Direct sums of the parents and compression to summands transfer both equalities to the original triple. $\square$

# Sharp universal incompatibility of three four-outcome quantum measurements

The smallest generalized compatibility visibility of three four-outcome measurements, over all finite-dimensional complex Hilbert spaces, is

$$
\eta_*=\frac{1+\cos(\pi/9)}{3}=0.6465642069286361\ldots .
$$

The universal sum-of-squares hierarchy first reaches this value at level three. An exact rational dual certificate gives the level-two upper bound $32019/50000=0.64038$. A triple attains $\eta_*$ precisely when it has a nonzero common reducing subspace on which it is a four-outcome algebraic three-fold unbiased measurement triple. The fixed-dimension minimum equals $\eta_*$ in every dimension $d\ge8$ and is strictly greater for $1\le d\le7$.

## Generalized compatibility visibility

A positive operator-valued measure (POVM) is a tuple of positive semidefinite operators summing to the identity. A projection-valued measure (PVM) is a POVM whose effects are projections. For a triple $A=(A_{a|x})$, write $\eta^{\mathrm g}(A)$ for the largest $\eta\in[0,1]$ for which there is a parent $G$ satisfying

$$
G_{\mathbf j}\succeq0,\qquad \sum_{\mathbf j}G_{\mathbf j}=I,\qquad
\sum_{\mathbf j:j_x=a}G_{\mathbf j}\succeq\eta A_{a|x}.
$$

Here $x=1,2,3$, $a=0,1,2,3$, and $\mathbf j$ ranges over the 64 outcome triples. At $\eta<1$, the difference in each marginal inequality divided by $1-\eta$ is the corresponding noise effect. The feasible set is compact since each parent effect lies between $0$ and $I$, so the maximum exists.

Designolle and Farkas computed the exact visibility of their rank-two Hadamard–Clifford triple in dimension eight and reported numerical evidence of universal optimality. The exact universal certificate below proves the $(k,n)=(3,4)$ case of their Conjecture 10. [Designolle–Farkas, Sections IV–V](https://arxiv.org/html/2609.20728v1)

## Universal certificate

Let $c=\cos(\pi/9)$, the root of $8c^3-6c-1=0$ in $(0.93969,0.93970)$. For one selected projection $X_i$ from each of the three measurements, use the nine amplitudes

$$
\begin{aligned}
f_i&=(c^2-\tfrac14)X_i+c(X_iX_j+X_iX_k)+X_iX_jX_k+X_iX_kX_j,
  &&\{i,j,k\}=\{1,2,3\},\\
h_{ij}&=X_iX_jX_i-X_i/4,&&i\ne j.
\end{aligned}
$$

Write $p=(f_1,f_2,f_3,h_{12},h_{13},h_{21},h_{23},h_{31},h_{32})^{\mathsf T}$. The certificate gives a real symmetric $9\times9$ matrix $Z$ over $\mathbb Q(c)$. It defines the parent by $G_{abe}=p^*Zp$ at $(X_1,X_2,X_3)=(P_a,Q_b,R_e)$. The exact normalization is $\sum_{a,b,e}G_{abe}=I$. For one selected $P=P_a$, keep the first three $Q$ and $R$ outcomes and replace each fourth outcome by the identity minus the other three. Let $w$ be the 170 reduced words up to length three on the resulting seven letters, ordered by length and then lexicographically. Consecutive projections from the same setting collapse when equal and vanish when orthogonal. The certificate gives

$$
\sum_{b,e}G_{abe}-\eta_*P=(B^{\mathsf T}w)^*W(B^{\mathsf T}w)
$$

with $B$ rational of size $170\times106$ and $W$ symmetric over $\mathbb Q(c)$. Setting permutations and outcome relabeling give every marginal. The identity, normalization, and parent symmetry are checked using just the PVM relations, with the scalar coefficients reduced modulo $8c^3-6c-1$. The marginal expansion has 6,638 nonzero reduced words. The exact arithmetic replay checks all coefficients and the matrix factorization $Y=BWB^{\mathsf T}$. It verifies $Z,W\succ0$ by rigorous interval $LDL^{\mathsf T}$ pivots and an independent rational congruence with interval diagonal-dominance bounds. The two positive Gram matrices imply positivity of the parent and all marginal residuals. [Pinned certificate, matrix definitions, and replay](https://github.com/Dugongue/MathProofs/tree/0b06963d7327763d8f9e40bfe9bf0b2761188441/DesignolleExtensions/PriorSharpTriple)

For arbitrary POVMs use the common space $K=H\otimes\mathbb C^4$ with $V\psi=\psi\otimes|0\rangle$. The map $W_x\psi=\sum_a\sqrt{A_{a|x}}\psi\otimes|a\rangle$ is an isometry for each setting. Extend $V\psi\mapsto W_x\psi$ to a unitary $U_x$, and set $P_{a|x}=U_x^*(I\otimes|a\rangle\langle a|)U_x$. Then $V^*P_{a|x}V=A_{a|x}$. Compress the projective parent by $V$ to preserve positivity, normalization, and the marginal inequalities.

## Sharpness

For the four-outcome Hadamard–Clifford triple on $\mathbb C^8$, the largest eigenvalue of every selected sum $P_a+Q_b+R_e$ is $1+c$. Its three nonzero eigenvalues, counted without multiplicity, are the roots of $t^3-3t^2+9t/4-3/8$. For any feasible visibility $\eta$, multiply each marginal inequality by its original projection and take traces. Summing over all settings and outcomes gives

$$
3\eta\dim H\le
\sum_{a,b,e}\operatorname{Tr}[(P_a+Q_b+R_e)G_{abe}]
\le(1+c)\dim H.
$$

This matches the universal lower bound. [Designolle–Farkas, Theorem 7 and Eq. (20)](https://arxiv.org/html/2609.20728v1)

## First exact hierarchy level

At level $t$, Designolle and Farkas represent each parent by a Gram matrix on selected-outcome words of length at most $t$, and each marginal residual by a Gram matrix on full PVM words of length at most $t$. At level three, the nine amplitudes of the universal certificate are linear combinations of the 22 selected-outcome words, so $Z$ induces a positive semidefinite Gram matrix on their span. The 170 marginal words embed by zero padding into the 388-word full basis. Setting and outcome relabelings preserve the degree bound. The exact normalization and marginal identities therefore give level-three feasibility. Evaluating any feasible point of the hierarchy on the dimension-eight triple gives the observed universal upper bound, so nesting gives $\chi^{\mathrm g}_{3,t}(4)=\eta_*$ for every $t\ge3$. [Designolle–Farkas, Appendix F, Eqs. (73)–(75)](https://arxiv.org/html/2609.20728v1#A6)

The rational certificate in [LevelTwo.md](LevelTwo.md) bounds the full level-two program by $32019/50000$. Since $c>0.93969$, this is strictly less than $\eta_*$. Nesting then excludes exactness at either level one or level two.

## Equality and dimension

The proof in [EqualityAndMinimumDimension.md](EqualityAndMinimumDimension.md) uses the strict positivity of the two Gram matrices at equality. Sixteen explicit rational column identities for $B$ turn zero marginal slack into algebraic relations on the support of a dual optimizer. The parent amplitudes force that support to reduce every effect of the original triple, including when the certificate is applied on a larger dilation. On the support the effects obey all pair and triple unbiasedness relations.

Conversely, compressing any parent to a reducing three-fold unbiased summand gives a parent for the summand, whose visibility is $\eta_*$. Pairwise unbiasedness gives equal ranks in that summand, and the rank-one no-go theorem forces rank at least two. Thus a minimizing triple needs dimension at least eight. Compactness and continuity give a strict gap in each smaller fixed dimension. For every $d>8$, append a deterministic block of dimension $d-8$ to the rank-two triple. In general a direct sum has visibility equal to the smaller block visibility, by compression and direct sum of feasible parents. [Designolle–Farkas, Theorem 4 and Section IV.3](https://arxiv.org/html/2609.20728v1)

Already in dimension eight there are uncountably many inequivalent minimizers. The [Clifford deformation](InequivalentExtremizers.md) gives a continuous family of three-fold unbiased triples and detects inequivalence by traces of products of normalized overlap blocks, allowing simultaneous unitary conjugation and arbitrary relabelings.

## Verification and attribution

The original numerical framework is due to Designolle. Designolle and Farkas supplied the conjecture, the sharp triple, its exact visibility, and the symmetry-reduced hierarchy. The exact universal Gram certificate proves the $(3,4)$ case, the rational dual functional separates level two, and the equality argument characterizes all minimizing triples. [Designolle’s hierarchy](https://arxiv.org/abs/2509.10381) · [Designolle–Farkas](https://arxiv.org/abs/2609.20728) · [Their numerical implementation](https://github.com/sebastiendesignolle/arXiv-2609.20728)

The pinned certificate has SHA-256 $\texttt{789a7f0a30510e6cfdaeb0920a0969f9507dc8f1f9467196baa33544acd6df9f}$. The mathematical proof is computer-assisted. The archived Lean sharpness theorem uses the standard Lean axioms. The archived Lean universal theorem and level-three certificate also use one native computation for the marginal identity. The level-two separation and equality proof use independent exact rational checks.

# A fixed trace cubic and Lorentz quadric for arbitrary projective equations

The tensor-square auxiliary variables in *Two lines or three on one smooth cubic* and *Rational lines on smooth intersections of a quadric and a cubic* can be eliminated. This gives a low-dimensional normal form with a single fixed pair of trace equations in each matrix size.

**Lemma.** Over any ordered field let $Y$ be a symmetric $m\times m$ matrix and set

$$
 q_0(Y)=\operatorname{tr}(Y^2)-(\operatorname{tr}Y)^2,\qquad
 c_0(Y)=\operatorname{tr}(Y^3)-(\operatorname{tr}Y)^3.
$$

On the cone $c_0=0$ one has $q_0\ge0$. Equality holds precisely at matrices of rank at most one. Thus the projective common zeros are exactly the rational points of the quadratic Veronese variety.

**Proof.** For zero trace the assertion follows from $\operatorname{tr}(Y^2)=\|Y\|_F^2$. Otherwise normalize the trace to one. Since $c_0=0$,

$$
 1=\langle Y,Y^2\rangle_F^2
 \le \|Y\|_F^2\|Y^2\|_F^2
 \le \|Y\|_F^6.
$$

The last inequality follows by Cauchy–Schwarz on each row-column product. Hence $\|Y\|_F^2\ge1$. Equality forces $Y^2=Y$, by the equality case of the first inequality and the normalization. An idempotent of trace one has rank one in characteristic zero. Conversely a symmetric rank-one matrix has the form $\lambda zz^{\mathsf T}$, which satisfies both trace identities. The latter implication holds over every extension, even for isotropic $z$.

## Encoding equations

Let $W\subset\mathbb P^{m-1}$ be cut out set-theoretically by quadrics $Q_j(z)$, with $m\ge2$. Write $L_j$ for their linearizations, $L_j(zz^{\mathsf T})=Q_j(z)$. Keep $c=c_0$ and put

$$
 q=q_0+\varepsilon\sum_j L_j^2,\qquad
 \varepsilon=\frac{1}{1+\sum_j L_j(I)^2}.
$$

Then $q$ is a nonsingular Lorentz form. It is positive definite on trace-zero matrices and strictly negative at $I$, since $q_0(I)=-m(m-1)$ and the added term there is less than one. On $c=0$ it is nonnegative and vanishes exactly on the rank-one matrices satisfying all the $L_j$ and on the zero matrix. Projective common zeros are therefore in explicit bijection with $W$ on ordered-field points. The forward map is simply $[z]\mapsto[zz^{\mathsf T}]$ and is defined over arbitrary extensions.

Equivalently one can keep the pair $q_0,c_0$ fixed and impose the $L_j=0$ as linear section equations. In particular the projective problem of solving arbitrary quadratic systems is a linear-section problem for this explicit trace pair. The common zero schemes can have extra geometric points beyond the locus of rank-one matrices.

## Use in the two smooth constructions

Take the same Segre and Veronese embedding of a projective family as in the two constructions above. Use only the $m(m+1)/2$ independent coordinates of $Y$ for $y$, with $q,c$ as here. The fibre equation is unchanged, since it uses only $Y$. For the cubic two-line construction include the extra coordinate $y_*$ as before, adding $y_*^2$ to $q$ and leaving $c$ unchanged. All sign and junction calculations then apply verbatim.

For the single line of marks in the cubic construction this gives ambient dimension $m(m+1)+6$ before optional padding. Indeed there are $m(m+1)/2+1$ witness variables, two base coordinates, one normal per witness and base coordinate, and the distinguished $s$ coordinate. The same coefficient specialization giving good reduction at five applies.

# The eleventh asymptotic slice rank over every field and the eleventh asymptotic subrank in characteristic zero

## Result

[Gesmundo and Zuiddam](https://arxiv.org/abs/2307.06115) asked for successive gaps in asymptotic subrank. [Singh, The first ten asymptotic subranks of three-tensors, version 1](https://hexagonmath.org/pdf/2612.06525v1) determined the values through $\delta=1+3/2^{2/3}$. We use that paper's reduction and case analysis, referring to its numbering throughout. We identify the next value by retaining a configuration that Section 5.1 there degenerates further. The extraction argument combines a progression-free hash with a rank estimate inside each surviving block.

Write $H$ for Shannon entropy in bits, $h$ for binary entropy, and set

$$
F(p)=\max_{0\le x\le(1-p)/2} H(x+p,x,1-p-2x),\qquad
G(p)=h(p)+1-p.
$$

Let $p_*$ be the unique crossing of $F,G$ in $(0,1/3)$ and set $\gamma=2^{G(p_*)}$.

**Theorem.** Over every field of characteristic zero the least possible asymptotic subrank of a finite-dimensional three-tensor strictly above $\delta$ is $\gamma$, approximately $2.897895$. Over **every field** the least asymptotic slice rank strictly above the same threshold is also $\gamma$. Counting zero, this is the eleventh value of each invariant in the indicated characteristics. A witness in format $3\times3\times3$ is

$$
T=\sum_{i=0}^2 v_i\otimes e_i\otimes e_i + w\otimes e_0\otimes e_1,
\qquad (v_0,v_1,v_2,w)=(e_0,e_1,e_0+e_1,e_2).
$$

This is the non-tight tensor N05 of [Singh, Tables 1 and 4](https://hexagonmath.org/pdf/2612.06510v1). In row, column, coefficient order send the rows to $(0,2,1)$, columns to $(2,0,1)$ and the coefficient basis to $(e_0+e_1,-e_1,e_2)$. Negate the new row 2 to get $002,020,021,110,201$. The [companion paper](vectors.md) treats higher-dimensional coefficient spaces.

We write $Q$ for ordinary subrank under independent linear restrictions and $\widetilde Q$ for the limit of the $n$th roots on grouped powers. Write $\widetilde{\rm SR}$ for the corresponding limsup for slice rank. Use the field extension, degeneration and tight-support facts in Section 2 of Singh. Lower bounds from restrictions over the algebraic closure descend for asymptotic subrank. In the proof below the real vectors used to estimate ranks need not belong to the ground field.

## The upper bound

Expand the power by words on four symbols, three diagonal choices and the exceptional choice $*$ with row 0 and column 1. Within a type of frequencies $(a,b,c,p)$ the row and column spans have dimension at most $2^{nH(a+p,b,c)}$ and $2^{nH(a,b+p,c)}$. On the first factor there are at most $2^{nh(p)}$ choices of exceptional positions and at most $2^{n(1-p)}$ dimensions for the remaining positions. Slice rank is at most the least of these three dimension bounds, and the number of types is polynomial. Averaging the two entropies and using concavity with the first two coordinates interchanged shows that their minimum is at most $F(p)$, taking $x=(a+b)/2$.

The function $F$ extends evenly and strictly concavely to $[-1,1]$ as the maximal entropy for a prescribed difference of two probabilities. Thus it strictly decreases on $[0,1]$. At zero it exceeds $G$, and at $1/3$ it is strictly less than $G$. Since $G$ increases up to $1/3$, the maximum of $\min(F,G)$ is at their stated crossing. This proves $\widetilde{\rm SR}(T)\le\gamma$.

For orientation, the maximizing $x$ satisfies $x(x+p)=(1-p-2x)^2$ by differentiating. Equivalently write the three probabilities as $(1,z^2,z)/(1+z+z^2)$ for $0<z<1$. The [rational interval check](gap_check.py) brackets the crossing and gives $2.89789<\gamma<2.89790$. In particular $\delta<\gamma<2.9$. At the optimum each of $x,x,1-p-2x$ is strictly less than $(1-p)/2$.

## The matching slice bound in arbitrary characteristic

Apply the finite slice bound of [Extraction with vector coefficients](vectors.md), Section “Slice rank over every field”. The three diagonal edges have label zero and the exceptional edge has label one, with label plus row equal to column. For edge masses $(x,x,c,p)$ with $2x+c=1-p$ near the optimizer, each of $x,x,c$ is less than half the mass of the plane. On that plane the three lines are pairwise independent in every characteristic. Thus the projected list has one density layer of rank two, and the exceptional line is independent of it. The density formula gives $D=h(p)+1-p$ even if the two densities tie. The two other marginal entropies are $H(x+p,x,c)$. Taking rational laws approaching the optimizer yields $\widetilde{\rm SR}(T)\ge\gamma$. Combined with the upper bound this establishes the witness value without any restriction on the field.

## Hashing the exceptional positions in characteristic zero

Take rational $(x,x,c,p)$ near the optimum with $c=1-p-2x$ and $0<x,c<(1-p)/2$. Use $n$ divisible by a common denominator. Put $J=H(x,x,c,p)$ and $D=H(x+p,x,c)$. Retain row and column words of the indicated marginal types, and on the first side retain all direct summands with exactly $np$ occurrences of $w$, treating the plane of the $v_i$ as a single label. A triple of labels is now a binary pattern $a$ of exceptional positions, a row word $b$ and a column word $d$. At every position

$$
a+b=d
$$

as integers, with the extra condition that an exceptional position is always the pair $(0,1)$. These are precisely the four-symbol words of the prescribed type. Every pair of labels determines the third. For fixed $a$ the triples form a matching of row and column words.

There are $N=2^{nJ+O(\log n)}$ triples, $P=\binom n{np}$ patterns and $S=N/P$ triples at each pattern. Each row or column occurs in at most $2^{n(J-D)+O(\log n)}$ triples by symmetry and the multinomial estimate.

Take a prime $M$ between $2^{n(J-D+\epsilon)}$ and twice that quantity, with fixed $\epsilon>0$. Take a progression-free subset $Z$ of $\mathbb F_M$ of size $M^{1-o(1)}$, by [Behrend's construction](https://doi.org/10.1073/pnas.32.12.331) in the first half of the interval. Choose independent uniform $r\in\mathbb F_M^n$ and $\alpha,\beta\in\mathbb F_M$. Hash the three labels to

$$
A(a)=\alpha+r\cdot a,\qquad B(b)=\beta+r\cdot b,\qquad
C(d)=(\alpha+\beta+r\cdot d)/2 .
$$

Retain labels with hashes in $Z$. Every surviving triple has three equal hashes. Each triple survives with probability $\rho=|Z|/M^2$. Given survival of a specific triple, $r$ remains uniform since for each common value the two shifts are determined. A distinct triple sharing any one label then survives with probability at most $1/M$, by the nonzero difference of one other label and the equality of the hashes.

Discard all triples sharing a row or column with another survivor by deleting those row and column coordinates. The expected loss is $o(N\rho)$ by the degree bounds. There is no need to discard repeated binary patterns. Their linear ranks are the central issue.

## Independence within a pattern

Fix a pattern. Its vectors on the remaining $m=n(1-p)$ positions are all product words on the three lines with frequencies $\pi=(x,x,c)/(1-p)$. There is a real invertible change of coordinates followed by individual rescalings carrying these lines to unit vectors $u_i$ with

$$
\sum_i\pi_i u_i u_i^T=I_2/2.
$$

Indeed choose a unit vector in $\mathbb R^3$ with coordinates $\sqrt{1-2\pi_i}$. Take an orthonormal basis of its perpendicular plane as rows of a matrix. The columns have squared lengths $2\pi_i$ and any two are independent by positivity of the omitted coordinate. Normalize them and use projective equivalence of ordered triples of distinct lines. Linear ranks of all the product sublists agree with the original ranks over any characteristic-zero field since the original vectors have integer coordinates.

For a product word $y$ write $u_y$ for its unit tensor product. The uniform average of $u_yu_y^T$ on the type class is bounded in positive semidefinite order by $\operatorname{poly}(n)2^{-m}I$. Indeed the independent product law has average $2^{-m}I$ and assigns inverse-polynomial probability to this type, conditionally uniform. Hence the sum of squared inner products over ordered pairs in the class is at most $\operatorname{poly}(n) S^2 2^{-m}$.

Choose the rational type sufficiently close to the crossing that $D-G(p)<\epsilon/2$. Summing over patterns, the expected sum of squared off-diagonal inner products among survivors within the same pattern, before collision deletion, is at most

$$
P\frac{\rho}{M}\operatorname{poly}(n)S^2 2^{-m}
=N\rho\, 2^{n(D-G(p)-\epsilon)+O(\log n)}=o(N\rho).
$$

Deleting collisions only reduces this sum. A Gram matrix on $l$ unit vectors with squared off-diagonal sum $b$ has rank at least $l^2/(l+b)\ge l-b$ by Cauchy–Schwarz, with the empty case immediate. Thus some choice retains total rank at least $(1-o(1))N\rho$ across the pattern spaces. Keep a basis in each by deleting unwanted row coordinates. No row or column participates twice, and the first-factor pattern spaces are in direct sum. This is a diagonal restriction after independent changes of basis. Its exponential rate is at least $D-\epsilon$ in bits. Letting $\epsilon$ tend to zero with rational types approaching the crossing proves $\widetilde Q(T)=\widetilde{\rm SR}(T)=\gamma$.

## Excluding intermediate values

Here are the precise modifications to Singh's proof. Work over the algebraic closure. Use $\Phi=\widetilde Q$ for the characteristic-zero assertion and $\Phi=\widetilde{\rm SR}$ for the arbitrary-field assertion. In the latter case all cited lower bounds from subrank apply also to slice rank. Slice rank cannot increase under the weight degenerations used here. For each fixed power, express a cover by three subspaces and specialize their echelon bases as in the companion paper, now applying the weights that select the lowest terms of the tensor and dividing the moving tensor by its lowest power. The limiting cover has unchanged cost. Restrictions are monotone directly. Extension to the algebraic closure cannot increase slice rank, and for the finitely many normal forms here the upper bounds descend by the fixed finite extension argument of Singh, Section 2.

We claim that the list in Proposition 5.1, under the weaker assumption $\Phi<\gamma$, needs just one addition, $V=1\oplus W$. The assertion for spaces of dimension at least four is unchanged.

First, the tight supports $B,R_0$ of Lemma 3.2 exceed $2.9$ by its integer certificates. For $C$ use counts $(10,14,10,19,19,28)$ in the order $000,011,022,101,112,220$. Its tight weights are unchanged. The three marginal counts are $(34,38,28),(29,33,38),(38,33,29)$, with effective sizes above $2.9$. The full diagonal and alternating cases still give three. Thus among the exclusion tests of that lemma only $V$ can remain.

In Section 5.1, if a normalized space contains a matrix with three distinct eigenvalues, diagonalize it. The all-diagonal case gives the full diagonal. Otherwise the first degeneration there, retaining $I$, the diagonal matrix and a single off-diagonal matrix unit, suffices. Indeed the three diagonal coefficient vectors are on distinct lines in the same plane, and the extra coefficient is independent of it. Permute rows and columns simultaneously to move the off-diagonal entry to position $(0,1)$. By projective equivalence and individual row scalings this is exactly $T$, so this case is excluded. This argument may be used in any orientation, including after further restrictions.

In Section 5.2 all exclusions before the paragraph on surviving entries use $B$ or three distinct eigenvalues. The remaining space is spanned by $I,E_{33}+E_{12}$ and a complementary subspace of $\langle E_{12},E_{13},E_{32}\rangle$ in one-based indices. Using both 13 and 32 gives $B$ as there. Using neither gives exactly $V$ in dimension three. For the one-sided case use the orientation with entry 13. If a remaining slice is $bE_{12}+cE_{13}$ with $bc\ne0$, the same basis change as in that section gives, in zero-based tensor indices,

$$
000+011+122+101+b\,201+c\,202.
$$

Contracting the last leg with $v$ gives the matrix

$$
\begin{pmatrix}
v_0&v_1&0\\
v_1&0&v_2\\
b v_1+c v_2&0&0
\end{pmatrix}.
$$

Its determinant is $v_1 v_2(bv_1+cv_2)$. These are three pairwise nonproportional forms. Choose a first contraction avoiding their zeros and a second giving three different ratios to the first, possible by avoiding finitely many proper hyperplanes. Normalizing by the first gives three distinct eigenvalues, already excluded. The pure 13 case gives $L_3$ as in Singh.

Section 5.3 uses $C$ and the six-permutation support as exclusions, and Section 5.4 uses $R_0$. Hence those arguments are unchanged. This proves the claimed modification. In particular the only surviving normalized space of dimension at least four is $L_4$, of dimension four, and its matrices have one eigenvalue each.

Finally apply Singh's Section 4 and Lemma 6.1 exactly as in the proof of Theorem 1.1. Local rank at most two gives both rates at most two. The alternating and singular cases are unchanged. In format $3\times3\times3$ the modified proposition gives the previous list or $V$. If a larger factor admits a slice of rank at least three, generic compression on the other factors retains at least four slices by Lemma 4.1. The compressed space has rate below $\gamma$, hence is $L_4$ after normalization. Lemma 6.1 forces the original two matrix dimensions to be three, identifying the original space as well. Every remaining example has equal rates at most $\delta$ by Singh's computations. Thus neither invariant, with its stated field hypothesis, takes a value in $(\delta,\gamma)$. $\square$

The restriction on subrank enters through the Gram estimate for product lines. The proof does not establish that the asymptotic subrank of the witness has the same value in positive characteristic.

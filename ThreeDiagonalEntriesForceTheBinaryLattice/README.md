# Three diagonal entries determine a lattice, and a fourth defeats local tests

We ask whether a partial symmetric integer matrix has a symmetric integer completion of rank at most two. The unspecified entries need only be integral. There is no positivity condition.

**Theorem 1.** If three prescribed diagonal entries are $1,-1,2$ or $1,-1,-2$, completion is equivalent to realizing the entire partial matrix as a Gram matrix for

$$
B_*=\begin{pmatrix}1&0\\0&-2\end{pmatrix}
$$

on integer vectors of length two. This holds for every observation pattern, including disconnected ones.

**Theorem 2.** Every list of at most three prescribed signed integer diagonal entries, with no off-diagonal requirements, admits a completion. For each nonzero integer $t$, the list

$$
1,\quad -1,\quad 2,\quad 15t^2
$$

has a rational completion and an integral completion over every $\mathbb Z_p$, yet has no integral completion over $\mathbb Z$. Four is therefore the minimum number of prescribed entries in a diagonal-only failure of this local-to-global principle.

## 1. Rigidity from three values

A symmetric integral matrix of rank two is a Gram matrix for a nonsingular symmetric integral binary form. To see this, take a basis of the intersection of its rational row space with the integer lattice as the rows of $X$. This saturated lattice is a direct summand. Thus $X$ has an integral right inverse $Y$. From $MYX=M$ and symmetry we obtain $M=X^{\mathsf T}(Y^{\mathsf T}MY)X$. The two diagonal entries of opposite signs rule out rank below two.

Any integral binary form representing $1$ can be put in the shape

$$
x^2-Dy^2
$$

by an integral unimodular change of basis. Indeed a vector of norm one is primitive, and subtracting the cross term times this vector from the other basis vector makes them orthogonal. The norm $-1$ forces $D>0$. Looking at squares modulo four, the norm $-1$ requires $D\equiv1,2\pmod4$, and the norm $\pm2$ excludes $D\equiv1\pmod4$. Thus $D\equiv2\pmod4$ and is nonsquare.

Work in the order $R=\mathbb Z[\sqrt D]$. Choose $\alpha=x+y\sqrt D$ of norm $\pm2$. Then $x$ is even and

$$
\frac{\alpha^2}{2}
=\frac{x^2+Dy^2}{2}+xy\sqrt D
$$

belongs to $R$. This element has norm one and is positive in both real embeddings, so is a totally positive unit.

Every totally positive unit in $R$ is a square of a unit of $R$ in the presence of a norm $-1$ unit. For completeness, the units positive in the first embedding form an infinite cyclic group. Their logarithms are a nonzero discrete subgroup of the real line, since bounding the logarithm bounds the absolute values in both embeddings and hence the integer coefficients. Nontriviality follows from the norm $-1$ unit after adjusting its sign. The positive generator in the first embedding must have norm $-1$ because some power does. The totally positive units are therefore exactly its even powers.

Consequently $\alpha^2/2=\varepsilon^2$ for a unit of this very order. Thus $\alpha/\varepsilon=a+b\sqrt D\in R$ has square two. Comparing the irrational coefficient gives $ab=0$, and $a^2=2$ is impossible. Hence $b^2D=2$ with $b\in\mathbb Z$, forcing $D=2$.

This proves necessity in Theorem 1. Sufficiency is immediate by taking the Gram matrix. The vectors $(1,0),(1,1),(2,1),(0,1)$ have respective norms $1,-1,2,-2$ in the forced lattice.

## 2. Three arbitrary diagonal entries

Zero entries use the zero vector. Remove powers of four from the other entries, since they can be restored by multiplying the respective vectors by powers of two. Each reduced value is odd or congruent to two modulo four. With at most two nonzero values a diagonal form suffices.

For three reduced values $a,b,c$ whose sum is even, take a form with diagonal $a,b$ and cross term $(c-a-b)/2$. The third vector $e_1+e_2$ has norm $c$.

If their sum is odd there are either three odd entries, two of which agree modulo four, or two even entries, which are both two modulo four. Reorder so $a\equiv c\pmod4$. Use diagonal $a,b$ and cross term $(c-a-4b)/4$. The third vector $e_1+2e_2$ has norm $c$. This establishes the first part of Theorem 2, even without any local hypotheses.

## 3. The fourth entry

Over the rationals and over every $\mathbb Z_p$ with $p$ odd, the hyperbolic plane of norm $2xy$ represents every integer $a$ by $(1,a/2)$. Over $\mathbb Z_2$, use $B_*$. The first three values have the integral vectors given above. For the fourth use $(t\sqrt{17},t)$ since $17\equiv1\pmod8$ is a square in $\mathbb Z_2$. Indeed an odd root modulo $2^k$ for $k\ge3$ can be adjusted by $2^{k-1}$ if needed to lift the square congruence to $2^{k+1}$, producing a convergent sequence.

Over $\mathbb Z$ the first three values force $B_*$. Every nonzero integer represented by $x^2-2y^2$ has even $3$-adic valuation. Modulo three this is $x^2+y^2$, which vanishes only when both coordinates vanish. Divide both by three and repeat. But $15t^2$ has odd $3$-adic valuation. This proves Theorem 2. $\square$

## 4. Two consequences

For the diagonal-only problem with the three anchors, further nonzero values $m$ are allowed exactly when each odd prime $p$ for which $2$ is a quadratic nonresidue has even valuation in $m$. Necessity is the same descent as for three. For sufficiency, the ring $\mathbb Z[\sqrt2]$ is Euclidean for the absolute norm. Rounding the two rational coefficients of a quotient leaves errors $|u|,|v|\le1/2$, whence $|u^2-2v^2|\le1/2$. For a split odd prime choose $s^2\equiv2\pmod p$. The kernel of evaluation $\sqrt2\mapsto s$ into $\mathbb F_p$ is a principal ideal of index $p$, so its generator has absolute norm $p$ by the determinant of multiplication. Use $\sqrt2$ for two, rational prime powers for even valuations, and the unit $1+\sqrt2$ to adjust signs. Multiplication gives every claimed value.

For arbitrary prescribed off-diagonal pairs, the decision problem with the three anchors is NP-complete. Membership follows from Theorem C of *Symmetric rank-two integer completion with free diagonal entries*. For hardness, append three new vertices with the prescribed anchor norms and all other incidences free to an arbitrary instance for $B_*$. Theorem 1 makes the reduction exact.

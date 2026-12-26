# A transversal formula for heterogeneous direct sums of critical matrices

Fix a field $k$, $h\ge5$, $D=h+2$, $N=2D-2$, $S=k[x,y]$ and $R=S/(x,y)^h$. Let $S_j$ be the space of binary forms of degree $j$. We construct three-by-three matrices $H_i$ over $R$ with identical directional Smith orders $3,h-1$, each of inner rank three.

**Main results.**

* For arbitrary mixtures in this family the exact inner rank of their direct sum is given by an integer covering problem on dimensions of explicitly defined subspaces. Repeated mixtures have a rational asymptotic rank given by its linear relaxation. A finite repetition attains the asymptotic ratio.
* Over every field one can choose $2D-1$ types such that every nonempty subcollection of $r$ distinct types has inner rank $2r+1$. In contrast, $r$ copies of any one type have inner rank $2r+\lceil r/D\rceil$.
* For $r$ types listed with repetitions the universal lower bound in this family is $2r+\lceil r/(2D-1)\rceil$, and equality is possible for every $r$.

Here inner rank means least free factorization size. The previous [one-type critical law](../CriticalSmithDirectSums/README.md) fixes a single matrix before taking copies. Varying the matrix allows the extra rank to be shared by a larger number of summands, even though their Smith data coincide on every projective direction.

## 1. Matrices from binary forms

Choose any linear functional $\ell:S_N\to k$ such that the middle pairing
$$
(p,q)\longmapsto\ell(pq),\qquad p,q\in S_{D-1},
$$
is nondegenerate. Let $P,Q$ be a basis of
$$
\{f\in S_D: \ell(f S_{D-2})=0\}.
$$
This space has dimension two. Indeed the pairing with $S_{D-2}$ has full rank on that side because multiplication by $x$ injects it into the middle degree. Moreover $P,Q$ are relatively prime. Otherwise over the algebraic closure they have a common linear factor $l$. Then $P/l,Q/l$ belong to the annihilator of $l S_{D-2}$ in the middle pairing, of dimension one, a contradiction.

Choose $B=(B_{ij})$ of size two consisting of degree-$h-1$ forms with
$$
P=x^3B_{12}-y^3B_{11},\qquad Q=x^3B_{22}-y^3B_{21}.
$$
Such expressions exist by total degree. Use the matrix
$$
H(\ell)=\begin{pmatrix}
x^3&y^3&x^2 y^2\\
B_{11}&B_{12}&0\\
B_{21}&B_{22}&0
\end{pmatrix}.
$$
On any nonzero direction the top row gives the first pivot of order three. Eliminating that pivot leaves a second pivot of order $h-1$ because $P,Q$ never vanish together there. The third column clears to zero modulo order $h$, since the contribution below its first entry then has order at least $4+(h-1)-3=h$.

The form
$$
T=x^2y^2\det B\in S_N
$$
satisfies $\ell(T)\ne0$. Indeed the degree-$N$ part of $(P,Q)$ is exactly $\ker\ell$, since the two summands $P S_{D-2},Q S_{D-2}$ are disjoint by relative primality and have total dimension $2D-2$. If $T$ belonged to this ideal, we could choose degree-$h$ forms $g_1,g_2$ such that
$$
(\det B,-Q,P)\,(x^2y^2,g_1,g_2)^{\mathsf T}=0 .
$$
Then this column would belong to the rational span of the first two columns of $H(\ell)$. Both rational coefficients would be polynomials, since solving on the first and second rows gives denominators dividing $P$, and on the first and third rows denominators dividing $Q$. The top entry would belong to $(x^3,y^3)$, impossible.

## 2. The exact polynomial completion

Take a list $\ell_i$, $1\le i\le r$, with any repetitions and the corresponding matrices. Rescale each functional so that $\ell_i(T_i)=1$, without changing its kernel or the chosen matrices.

**Lemma.** The inner rank of the direct sum is $2r+q$, where $q$ is the least rational rank over $k(x,y)$ of an $r$ by $r$ homogeneous degree-$N$ polynomial matrix $F$ such that
$$
\ell_i(F_{ij})=\delta_{ij}. \tag{1}
$$

*Proof.* Minimum inner rank over the truncated plane equals least fraction-field rank among lifts to $k[[x,y]]$. Indeed a factorization lifts. Conversely the rational column space intersected with the free power series module is free. If $xu=yv$ in that intersection, $u/y=v/x$ belongs to it. Reduction modulo $y$ is thus torsion-free over $k[[x]]$, hence free, and lifting a basis gives a free basis by Nakayama's lemma and division of any relation by its least power of $y$.

For the upper bound keep the two core columns of each block. On the extra column of block $j$, in the last two rows of block $i$ insert arbitrary forms $g_{1,ij},g_{2,ij}$ of degree $h$. Pair against the core annihilator $(\det B_i,-Q_i,P_i)$ in block $i$. The resulting matrix has entries
$$
\delta_{ij}T_i-Q_i g_{1,ij}+P_i g_{2,ij}.
$$
All of (1) is attainable by the ideal description above. The annihilators are independent and their common kernel is exactly the rational core span, giving the upper bound.

For the reverse direction substitute $x=t,y=zt$ in any lift. This substitution is injective on formal series. Divide each first row by $t^3$ and each other row by $t^{h-1}$. The resulting matrix has power series entries and every extra column is divisible by $t$. Divide those columns by $t$ as well and specialize at $t=0$. These operations cannot increase rational rank. The core becomes the blockwise evaluation at $(1,z)$ of the displayed core columns, because all corrections to them have higher orders. The top entries on the extras are the original fourth-degree terms evaluated at $(1,z)$ since $h\ge5$. The lower entries come from arbitrary degree-$h$ corrections. Pairing against the evaluated core annihilators now gives the evaluation of a matrix satisfying (1). Homogeneity preserves its rational rank, proving the lower bound. $\square$


## 3. A dimension formula

Group proportional functionals as a single type, using indices $i=1,\ldots,p$ and multiplicities $m_i>0$, so $r=\sum_i m_i$. For $0\le b\le N$ define
$$
L_i(b)=\{\ell_i(u\,\cdot):u\in S_{N-b}\}\subset S_b^*,\qquad
d_b(I)=\dim\sum_{i\in I} L_i(b).
$$

**Theorem 1.** The excess $q$ in Section 2 is exactly
$$
\min_{n_b\in\mathbb Z_{\ge0}}\left\{
\sum_{b=0}^N n_b:
\sum_{b=0}^N n_b d_b(I)\ge\sum_{i\in I}m_i
\text{ for every }I\subseteq\{1,\ldots,p\}
\right\}. \tag{2}
$$

*Proof.* A homogeneous polynomial matrix of degree $N$ and rational rank $q$ is a sum of $q$ products of homogeneous columns and rows, of complementary degrees $N-b$ and $b$ in each product. To verify this, intersect the rational column space with the ambient polynomial module. This is graded, by homogeneous equations for the rational span. As for the power series argument above, modulo $y$ the intersection has no $x$-torsion. Homogeneous lifts of a basis modulo $(x,y)$ form a free basis, by decreasing degree for generation and dividing out least powers of $x$ and then $y$ for independence. Expanding the matrix columns in this basis gives the decomposition.

Let $n_b$ count products with row degree $b$. In the direct sum space
$$
E=\bigoplus_{b=0}^N (S_b)^{n_b}
$$
each matrix column determines a vector from its polynomial row coefficients. Applying (1) to a matrix row of type $i$ acts on these column vectors by a functional belonging to
$$
W_i=\bigoplus_b L_i(b)^{n_b}\subset E^*.
$$
Thus (1) means that there are $m_i$ chosen functionals from each $W_i$ and the combined list is linearly independent, with the column vectors dual to it. Conversely any such independent list gives a completion. Choose preimages in $S_{N-b}$ for its components, then dual vectors in $E$ by solving the independent equations. This gives the indicated number of outer products.

The linear independent representatives criterion gives exactly the constraints in (2). We recall its proof. In a list of subspaces, one independent vector from each exists exactly when every sublist has span dimension at least its size. Necessity follows from independence. Induct on list size. If a nonempty proper sublist has equality, solve that sublist and pass to the quotient by its span for the rest. The union inequalities imply the quotient inequalities. Otherwise take any nonzero vector of one subspace and quotient by its line. Strict inequalities for the remaining nonempty sublists survive as weak inequalities, so induction applies. The empty and single cases are immediate. With repetitions it suffices to test sublists containing all copies of each participating type. This proves (2). $\square$

**Corollary.** Replace $n_b$ by nonnegative real variables in (2), and denote the optimum by $\gamma$. The asymptotic inner rank per repetition of the specified direct sum is $2r+\gamma$, and some finite repetition has exactly this average.

Indeed the relaxed program is feasible and attains an optimum at a rational vertex, for example by restricting the objective to be no larger than a feasible integer value. Clearing denominators makes that optimum integral for the corresponding repetition of the right sides. For arbitrary repetitions rounding up the scaled variables costs at most $N+1$ extra units, while relaxation always gives the lower bound.

## 4. The effect of mixing types

For one type $d_b(\{i\})\le\min\{N-b+1,b+1\}\le D$ and $d_{D-1}(\{i\})=D$ by nondegeneracy. Thus (2) gives $\lceil r/D\rceil$ excess for one repeated type. For arbitrary types $d_b(I)\le b+1\le N+1=2D-1$, giving the universal lower bound $\lceil r/(2D-1)\rceil$ on the excess.

To attain the latter bound over **every** field let $\eta_j$ extract the coefficient of $x^j y^{N-j}$. Take
$$
\eta_{D-1},\qquad \eta_{D-1}+\eta_j\quad(0\le j\le N,\ j\ne D-1).
$$
These $2D-1$ functionals are independent. Each has a nondegenerate middle pairing because its matrix becomes triangular with diagonal ones after reversing the order of the second monomial basis. At $b=N$, $L_i(N)$ is just the line of the functional itself. Hence $d_N(I)=|I|$. Distribute $r$ copies among these types as evenly as possible, omitting unused types. Setting $n_N=\lceil r/(2D-1)\rceil$ alone satisfies every constraint. In particular any nonempty list of distinct members of this family costs just one extra rank in total.

Each matrix in the family has individual inner rank three by (2), and all have the same directional Smith data. The distinct costs of the mixtures depend on how their scalar constraints sit in the same spaces of binary forms. $\square$

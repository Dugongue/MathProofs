# Counting by changes of cells

Use the paired cells of [Orbits](Orbits.md). For each $f$ we need the exact subgroup $H_f$ preserving every cell of $\mathcal R_f$ setwise. The following tests count one joint action, even for many copies of the same permutation action tied together by incidences. No independence across orbits is assumed.

## 1. Few distances

Give nonnegative weights $w_x$ to the source vertices, possibly depending on $f$, and put
$$
 d_f(a)=\sum_x w_x\,\mathbf 1\{x,\ ax\text{ lie in different cells of }\mathcal R_f\}.
$$
Assume that $d_f(a)=0$ on $G$ exactly for $a\in H_f$ and that at most $t$ nonzero values occur. Positive weights always give the first property. If the assumptions hold for every accepted $f$ then
$$
                |S|\le\sum_{j=0}^{\min(t,n)}\binom nj^2j!. \tag{9}
$$
The sets of values, weights and partitions may all vary with the word.

**Proof.** On columns $y\in\mathcal I$ the row $\mathbf 1_{C_f}(y)$ is represented by
$$
             \prod_{\alpha}\left(1-\frac{d_f(f^{-1}y)}{\alpha}\right),
$$
where $\alpha$ runs over the attained positive values. Each distance is linear in the entries of the permutation matrix of $y$. On such matrices each nonzero monomial reduces to the indicator of a partial bijection. There are $\binom nj^2j!$ of size $j$. The rows indexed by survivors are independent since their restriction to the survivors in lexicographic order is triangular with diagonal one. This proves (9), using only leastness. $\square$

Thus a polylogarithmic number of distances suffices for quasipolynomial ambiguity and a constant number for polynomial ambiguity. Even if the weights are unknown, existence suffices for this counting statement.

## 2. A motion threshold

Fix $f$ and write $\mathcal R=\mathcal R_f$. Take any partition $\mathcal U$ preserved **cellwise** by $G$, for example the true orbits or the named colors. Set $w_x=w_U\ge0$ on each $U\in\mathcal U$ and define
$$
 \mu=\sum_U w_U\left(|U|-\sum_{R\in\mathcal R}\frac{|R\cap U|^2}{|U|}\right),
 \qquad
 r=\sum_{U:w_U>0}(|U|-1)(|\{R:R\cap U\ne\varnothing\}|-1).
$$
For the true orbits $\mu$ is the mean of $d_f$ on $G$ by uniformity of each image. For a coarser partition we only use its displayed formula.

Suppose $\mu>0$. For any integer $t\ge1$ put
$$
 \epsilon=\sqrt{\frac{t}{6(r+t)}},\qquad B=\binom{r+t-1}{t}.
$$
If every $a\in G\setminus H_f$ satisfies $d_f(a)\ge(1-\epsilon)\mu$, then
$$
                    m_f\le 4B/\epsilon. \tag{10}
$$
With threshold $\mu$ itself, $m_f\le2r$. More generally (10) holds with right side multiplied by the number of cosets $aH_f$ having $d_f(a)<(1-\epsilon)\mu$, including $H_f$ itself.

**Proof.** For every coset $aH_f$ form the matrix with rows indexed by $x\in U$ and columns $R$ meeting $U$, in separate arrays for all positive-weight $U$. Its entries are
$$
            \sqrt{w_U}\big(\mathbf 1_{aR}(x)-|R\cap U|/|U|\big).
$$
Both row sums and column sums vanish. Thus the dimension is at most $r$. The squared norm is $\mu$, and the inner product for $a,b$ is $\mu-d_f(a^{-1}b)$ by summing the equal-cell indicators. Divide by $\sqrt{\mu}$ to get unit vectors. At threshold $\mu$ the off-diagonal inner products $z$ are nonpositive. Their squares are at most $-z$ and the sum of all Gram entries is nonnegative. Thus the sum of squares is at most $2m_f$. The trace-rank inequality gives $m_f\le 2r$.

For the more general bound take a uniform ordered pair of these vectors, with replacement, and write $M_j=\mathbb E z^j$ for its inner product moments, $M_0=1$. All are nonnegative since they are squared norms of average tensor powers. The Gram matrix of the $t$-th tensor powers has trace $m_f$ and rank at most $B$ by symmetry, so $M_{2t}\ge1/B$. By the power mean inequality,
$$
 M_{2t}/M_{2t-2}\ge M_{2t}^{1/t}\ge B^{-1/t}
 \ge t/(e(r+t))\ge2\epsilon^2.
$$
Here $e$ is the base of natural logarithms and the binomial bound follows from $t!\ge(t/e)^t$. Use
$$
 z^{2t-2}(z-\epsilon)(z+2\epsilon)^2
       =z^{2t+1}+3\epsilon z^{2t}-4\epsilon^3 z^{2t-2}.
$$
Its average is at least $\epsilon M_{2t}\ge\epsilon/B$. On $[-1,\epsilon]$ it is nonpositive and on $[\epsilon,1]$ it is at most $4$ since $\epsilon<1/2$. For each first coset the number of second cosets with $z>\epsilon$ is exactly the stated count of close cosets, by translation. This proves the claims. $\square$

These are applications of spherical packing and polynomial bounds, compare [Rankin](https://doi.org/10.1017/S2040618500033219) and [Delsarte, Goethals and Seidel](https://www.math.unipd.it/~alvise/PHD_2024/LEZIONI/SPHERE/PDF_SPHERE/DELSARTE%20Spherical%20codes%20and%20designs.pdf). In (10), $r\le n^2$, so polylogarithmic $t$ gives a quasipolynomial index and fixed $t$ a polynomial index. For ambiguity one may apply (2) of Counting when the bound holds throughout. If weights vanish and $\mu=0$, no conclusion is needed. With strictly positive weights, $\mu=0$ forces $H_f=G$.

## 3. A deterministic word test

Fix a constant $t\ge1$ and take
$$
 D= 12(n^2+t)^{t+1}.
$$
This integer bounds $4B/\epsilon$ since $r\le n^2$. Use the recursive rule with this $D$ and full words, or restrict the short version to its recursive branch. Use a polynomial-time rule giving $\mathcal U$ with every cell fixed setwise by all source automorphisms on every input, such as the named colors, and polynomial-bit nonnegative rational weights computed deterministically in polynomial time. For $\mu=0$ pass only if every $U$ is contained in one final cell. Otherwise for every ordered pair $x,y$ in different final cells impose $P_{xy}=1$ on a doubly stochastic matrix $P$ with zeros across different $U$ and commuting with the adjacency matrix of $X$. Minimize
$$
            \sum_{i,j\text{ in different final cells}} w_i P_{ij}.
$$
Require infeasibility or minimum at least $(1-\epsilon)\mu$ in every trial. Rational linear programming is polynomial by [Khachiyan](https://www.mathnet.ru/php/archive.phtml?jrnid=dan&option_lang=eng&paperid=42319&wshow=paper), and comparison with the threshold uses only rational arithmetic and squaring with sign checks.

Every $a\in G\setminus H_f$ supplies a feasible permutation matrix for one trial. Thus passing proves $m_f\le D$. By (3) of Counting, the language of pairs **admitting a survivor passing this test** belongs to ordinary FewP with at most $D$ words. No test is needed on rejected comparisons. In particular this language agrees with GI on any domain where every positive pair has a minimal coset whose least element passes.

## 4. Coupled example

For $d\ge2$ give each nonzero $u\in\mathbb F_2^d$ a named pair $P_u$ with points $0,1$, and each ordered independent pair $u,v$ a named four-set $Q_{u,v}$ with points $(a,b)$. Join $(a,b)$ to the points $a,b,a+b$ of $P_u,P_v,P_{u+v}$ respectively. Replace every point by a five-cycle, expanding each old edge to a complete bipartite graph, keeping the original names as colors. The cycles are exactly the connected components inside each color.

The permutations induced on the base points are precisely translations by the values of a linear functional $\lambda$ on the pairs, with the corresponding two shifts on each four-set. Indeed arbitrary flips on pairs would force the two coordinates at each four-set and then $\lambda(u+v)=\lambda(u)+\lambda(v)$. Setting $\lambda(0)=0$ gives all remaining addition equations. Conversely every such functional works. Independent dihedral actions on the cycles form the kernel. Take the graph against itself and both root partitions into cycles, for example from the independent rotation groups. These groups each have index exponential in the number of cycles. With fixed threshold five the final cells are the cycles for every comparison, giving $m_f=2^d$ and a constant subgroup across comparisons. The verifier has exactly $2^d$ words.

Take the named colors for $\mathcal U$, with weight one on the pairs and zero on the four-sets. Then $\mu=5(2^d-1)$, and every nonzero functional has motion $10\cdot 2^{d-1}$. In fact the deterministic test proves the threshold. To see this, a feasible matrix commutes within each named class with its disjoint union of cycle adjacency matrices. For every source cycle, the row mass to a given target cycle is constant on it, since it equals the average at the two neighbors. These masses form a doubly stochastic matrix on the base points of that color, since cycle sizes agree. Commutation on the complete bipartite edge blocks gives the base incidence equations, by applying the matrices to vectors constant on cycles.

On $P_u$ let $p_u$ be the off-diagonal entry of its two by two matrix. From a row at $(a,b)$ of $Q_{u,v}$, sample the target base point using that row. The two coordinate changes are bits with probabilities $p_u,p_v$ of being one, and their sum modulo two is one with probability $p_{u+v}$. These three statements are precisely commutation with the three incidence blocks. A forced crossing of cycles within one color forces $p_s=1$ for some nonzero $s$, also when the crossing is in a four-set since one coordinate must change. Then $p_z+p_{s+z}=1$ for every $z\ne0,s$. Summation in pairs gives $\sum_u p_u=2^{d-1}$. Hence the objective is $10\cdot2^{d-1}$, as required. This proves the claim for unboundedly many coupled, split true orbits without charging a factor for each.

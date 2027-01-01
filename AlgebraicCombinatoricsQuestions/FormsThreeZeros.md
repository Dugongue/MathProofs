# Rank counts with three forbidden cells per row and arbitrarily large girth

For a board $B$ over $\mathbb F_q$, write $m_i(B)$ for the number of matrices supported on $B$ with rank $i$, and $M_i(B)=m_i(B)/(q-1)^i$. A forbidden set $S$ is identified with its bipartite graph on the rows and columns. Thus matrices zero on $S$ are supported on $\overline S$.

[Klein, Lewis and Morales, §3.2](https://arxiv.org/pdf/1203.5804#page=6) ask whether three forbidden positions per row can give nonpolynomial rank counts. Basic nonpolynomiality with three forbidden entries per row already follows from [Lewis and Morales, Theorem 2.1 and Example 6.4](https://arxiv.org/pdf/1707.08192#page=23). Indeed the Fano incidence board has degree three and its full-rank count is nonpolynomial. If all the complementary rank counts were polynomial, the complement identity would express that count as a Laurent polynomial. Integrality at all prime powers then forces the negative-degree part to vanish. Here we prove stronger assertions, including a distinction detectable on primes in a single residue class.

**Theorem.** Fix a positive integer $g$.

1. For every affine scheme $Y$ of finite type over $\mathbb Z$, the function $q\mapsto\#Y(\mathbb F_q)$ is a rational linear combination over $\mathbb Q(q)$ of $1$ and finitely many rank-three counts $m_3(\overline S)$. Each $S$ has exactly three cells per row, at most three per column, and no cycle of length at most $g$. Rectangular boards are allowed. The identities hold at all prime powers, with denominators nonzero there.
2. In particular there is such an $S$ for which $m_3(\overline S)$ satisfies no nonzero polynomial relation over $\mathbb Q$ with $q$, even on primes $p\equiv 1\bmod L$ for any fixed positive integer $L$.
3. For every sufficiently large $N$ there is a single $N$ by $N$ forbidden set $S$ of degree **at most** three on both sides and no cycle of length at most $g$ such that the conclusion of part 2 holds simultaneously for all $m_i(\overline S)$ and $M_i(\overline S)$ with $3\le i\le N$ and every [Lewis–Morales hit number](https://arxiv.org/pdf/1707.08192#page=7) $H_d(\overline S)$, $0\le d\le N$.

No polynomial relation means that for every nonzero rational polynomial $P(X,Y)$ the equality $P(p,f(p))=0$ fails for infinitely many primes in the indicated class. In particular no finite list of polynomial formulas suffices, even with arbitrary rules for choosing among them. The individual-board assertions are existential.

## 1. Incidences of points and lines

We first allow arbitrary forbidden graphs. Represent $Y$ by finitely many integer polynomial equations. We encode them with labeled points and lines of a projective plane, requiring incidences and nonincidences while allowing unrelated labels to coincide.

Start with three points and three lines whose evaluation matrix is diagonal with nonzero diagonal. Thus the points are independent and the lines dual to them. A fourth point off all three lines completes a frame. A unique projectivity takes these ordered points to the two coordinate directions at infinity, the origin and $(1,1)$ in an affine chart. Indeed the first three fix coordinates up to diagonal scaling and the fourth fixes the ratios. This leaves $|\mathrm{PGL}_3(q)|$ choices of frame.

Intersecting the horizontal and vertical through $(1,1)$ with the axes gives $(0,1)$ and $(1,0)$. The line joining these gives a direction $(1,-1)$ at infinity. Represent a scalar by a point $(a,0)$ on the horizontal axis off the line at infinity. Transfer it to $(0,a)$ along that direction, or conversely. To add $a,b$ construct $(a,b)$ with a vertical and a horizontal, then project along $(1,-1)$ to $(a+b,0)$. For multiplication, the parallel through $(a,0)$ to the line from $(1,0)$ to $(0,b)$ cuts the vertical axis at $(0,ab)$. Transfer back. These are joins of distinct points and intersections of distinct lines, each specified by two incidences. The line used for multiplication is never vertical, even when $b=0$. All constructions work in every characteristic. Write each equation as equality of two polynomials with nonnegative coefficients and impose equality by incidence of the first result with the vertical through the second. Each solution has exactly one extension after fixing the frame.

If there are $l$ labels, take nonzero vector and covector representatives in dimension three. Each projective realization has $(q-1)^l$ such lifts. Their matrix of evaluations has rank three by the initial diagonal condition. Conversely every rank-three matrix meeting the entry conditions and having no zero row or column gives these data by rank factorization. Each matrix has $|\mathrm{GL}_3(q)|$ such factorizations, by change of basis. Thus the matrix count is $(q-1)^{l-1}\#Y(\mathbb F_q)$. Inclusion-exclusion on required nonzero entries and on forbidden zero rows and columns expresses it as a signed sum of $m_3(\overline S)$.

Whenever convenient these forbidden sets may be taken square with a perfect matching. First pad supported matrices to a square with forced zero entries. Then double the side length by padding again with zeros. The new forbidden graph contains both complete off-diagonal blocks, hence a perfect matching. Neither padding changes rank counts.

## 2. A count that permits splitting vertices

Let $V=\mathbb F_q^3$. For a bipartite graph $S$ let $Z(S)$ count assignments of vectors in $V$ to its vertices, allowing zero, such that neighbors are orthogonal under the standard dot product. We have

$$
Z(S)=|\mathrm{GL}_3(q)|\,m_3(\overline S)+R_S(q)
\tag{1}
$$

with $R_S(q)\in\mathbb Q(q)$ regular at prime powers.

Indeed on $a$ row and $b$ column vertices this counts factorizations $XY$ through $V$ of matrices zero on $S$. A fixed rank $i$ matrix $T\colon \mathbb F_q^b\to\mathbb F_q^a$ has a number of factorizations depending only on $i,a,b$. To see rationality choose the kernel of $Y$ of codimension $j$ contained in $\ker T$ in Gaussian binomially many ways. Embed the quotient into $V$ in $\prod_{h=0}^{j-1}(q^3-q^h)$ ways. The required map $X$ on its image is fixed, with $q^{a(3-j)}$ extensions. Sum over $i\le j\le\min(3,b)$. At $i=3$ this gives precisely the factor in (1).

The remaining ranks have rational counts for any board. Rank zero is immediate. In rank one choose the nonempty supports of two vectors whose outer product is allowed, count nonzero entries, and divide by $q-1$. In rank two use spanning lists of vectors and covectors in a plane. For fixed nonempty supports give each nonzero vector its line and each nonzero covector its kernel line. A forbidden entry between such labels imposes equality of lines. Require at least two lines on each side by inclusion-exclusion on the two events of being constant. Each term is a power of $q+1$ with exponent the number of classes of identified labels. Multiply by $q-1$ per nonzero label and divide by $|\mathrm{GL}_2(q)|$ for the factorization multiplicity.

### Replacing a high-degree vertex

Let $M$ be the matrix indexed by $V$ with $M_{v,w}=1$ when $v\cdot w=0$ and zero otherwise. Treat its entries as rational numbers. Its rows are constant on each of the classes consisting of zero and of the nonzero vectors on each projective line. Let $P$ be the averaging projection within these classes, with entry $1/|C|$ on $C\times C$ and zero elsewhere. For every positive integer $h$, the matrix $P$ is a linear combination of

$$
M^{2h},\quad M^{2h+2},\quad M^{2h+4}
\tag{2}
$$

with coefficients in $\mathbb Q(q)$ regular at prime powers. The three coefficients are uniform in the field size.

In fact $M$ kills $\ker P$. On class-constant functions its action preserves the space of functions constant on all nonzero vectors, with matrix

$$
T=\begin{pmatrix}1&q^3-1\\1&q^2-1\end{pmatrix}
$$

in the coordinates of the values at zero and away from zero. On the complementary space of class-constant functions vanishing at zero with sum zero, $M^2$ acts by $q(q-1)^2$. This follows from $(M^2)_{v,w}=q^{3-\dim\langle v,w\rangle}$ by separating the class of $v$ from other nonzero classes. Thus $M^2$ on the image of $P$ is annihilated by the monic cubic

$$
p(t)=\det(tI-T^2)\big(t-q(q-1)^2\big).
$$

Its constant term is nonzero at every prime power since $\det T=q^2-q^3$. Reduce $t^{-h}$ modulo $p(t)$ to a polynomial of degree at most two by using that constant term to invert $t$. Multiplying by $t^h$ gives (2) on the image of $P$ and zero on its kernel.

For every vertex of degree $d>0$ make $d$ copies, each incident with just one of the original edges. Join consecutive copies in a chain with interaction $P$ instead of the original orthogonality matrix. The count with these interactions is the sum over assignments of the product of all edge entries. It equals $Z(S)$ because the chain enforces a common class, and the $|C|^d$ choices within it are weighted by $|C|^{-(d-1)}$, leaving $|C|$ choices as before. Keep isolated vertices unchanged.

Apply (2) at every new interaction. A power $M^j$ is realized by a path of length $j$, summing over its internal vectors. Choose $2h>g$. The new graphs are bipartite because all such paths have even length, and have maximum degree at most three. A cycle must traverse a new path since the original edges now form a matching. This proves the girth bound. If the original graph is square with a perfect matching then so is every graph produced. On each chain use the copy corresponding to the matched original edge for its external match. The two remaining path segments have even numbers of vertices, so admit internal perfect matchings.

### Making every row have degree three

For each missing unit of degree at a row, attach a fresh column vertex to it. We use either this leaf alone or the same leaf joined also to a fresh row carrying two new leaf columns. With the old row vector $v$ fixed, the leaf alone gives the factor

$$
D(v)=q^{3-\dim\langle v\rangle}.
$$

For the second tree fix the vector $w$ on the fresh column. Summing over the new row and the two further leaves gives $A_0=q^6+(q^3-1)q^4$ for $w=0$ and $A_1=q^6+(q^2-1)q^4$ otherwise. Thus the factor of the second tree is $A_1D(v)+A_0-A_1$. Subtraction of $A_1$ times the leaf factor and division by $A_0-A_1\ne0$ gives the constant one. Expanding these linear combinations independently fills every row to degree three without adding cycles or exceeding three at a column. Applying (1) before and after the transformations proves part 1.

## 3. Keeping track of nonalgebraic functions

We construct a field of sequences in which a point count is transcendental. Let $Y(q)$ now count solutions of $y^2=x^3-x$. For primes $p\equiv1\bmod4$,

$$
Y(p)=p+2a,\qquad a^2+b^2=p
\tag{3}
$$

for some integers $a,b$. Indeed let $\psi$ be a multiplicative character of order four and $\chi=\psi^2$, both zero at zero. In $\sum_x\chi(x^3-x)$ group by $t=x^2$. The sum of $\chi(x)$ over such roots is $\psi(t)+\overline{\psi(t)}$, also for zero and nonsquares. Since $\chi(-1)=1$ we obtain $Y(p)-p=2\operatorname{Re}J$ for the Gaussian integer $J=\sum_t\psi(t)\chi(1-t)$. For any nontrivial character $\eta$ the Gauss sum $G(\eta)=\sum_x\eta(x)e^{2\pi i x/p}$ has squared norm $p$. In fact, in the squared norm set $x=uy$ for $y\ne0$ and sum the exponentials over $y\ne0$ to get $p-1$ for $u=1$ and $-1$ otherwise. Grouping $G(\psi)G(\chi)$ by the sum of the arguments gives $JG(\psi\chi)$, since the zero-sum part vanishes by nontriviality of $\psi\chi$. Thus $|J|^2=p$, proving (3).

For any nonzero $P\in\mathbb Q[X,Y]$, the primes $p\equiv 1\bmod4$ on which $P(p,Y(p))=0$ have convergent reciprocal sum. Up to $X$ there are $O(\sqrt X)$ possibilities for $a$. For each, $P(T,T+2a)$ has boundedly many roots except for finitely many $a$ for which it vanishes identically. For those $a$, the equation $p=a^2+b^2$ gives $O(\sqrt X)$ possibilities. The total bound $O_P(\sqrt X)$ proves convergence by dyadic summation.

Enumerate all nonzero rational polynomials in two variables. At stage $j$ choose a larger prime congruent to one modulo $4j!$ avoiding the first $j$ relations for $Y$. This is possible by the [positive Dirichlet density of the progression](https://math.mit.edu/classes/18.785/2021fa/LectureNotes18.pdf#page=7), implying divergence of its reciprocal sum.

Consider all polynomial expressions over $\mathbb Q$ in the sequences $p,Y(p)$ and matrix counts of all finite boards along this sequence of primes. There are countably many. Successively pass to infinite subsequences so that each expression either vanishes identically or is nowhere zero. An increasing diagonal subsequence has this dichotomy eventually for every expression. Hence the ring of these expressions modulo eventual equality is an integral domain. Let $F$ be its field of fractions, $K=\mathbb Q(q)$ for the class $q$ of the primes, and $A\subset F$ the subfield algebraic over $K$. By construction $Y\notin A$. Any count outside $A$ has the assertion on every progression in the theorem, since our subsequence is eventually one modulo each fixed modulus. Part 2 follows from part 1.

## 4. Two square constructions

We next obtain one square graph $C$ of maximum degree three and girth greater than $g$, with a perfect matching, for which both

$$
m_r(C)\notin A,\qquad m_3(\overline C)\notin A
\tag{4}
$$

hold, where $r$ is its side length.

First, by §§1–2 starting with square forbidden graphs with perfect matchings and stopping **before** attaching the leaf trees, there exists such a graph $C_1$ with $m_3(\overline{C_1})\notin A$. It has a perfect matching so its full-rank count is nonzero.

We separately build a square graph $C_2$ of the indicated degree and girth with nonalgebraic full-rank count. Start with a square board $S$ with $m_3(S)\notin A$ from §1. There is a $K$-linear functional $\phi:F\to K$ vanishing on $A$ and nonzero on $m_3(S)$, by basis extension in $F/A$. Pad $S$ by empty rows and columns to side $b$ obtaining $D$. By the [full-rank complement identity of Lewis and Morales](https://arxiv.org/pdf/1707.08192#page=6),

$$
q^{|D|} M_b(\overline D)=q^{\binom b2}
\sum_i(-1)^i M_i(D)[b-i]!,
\qquad [j]!=\prod_{l=1}^j\frac{1-q^l}{1-q}.
$$

Apply $\phi$ and let $b$ grow. The first nonzero term has $i=3$ by §2. The coefficients $\phi(M_i(D))$ are fixed rational functions, zero beyond the original board size. Since $\deg[b-i]!=\binom{b-i}2$, the term with $i=3$ has strictly largest degree for all sufficiently large $b$. Degree here and below for a nonzero rational function is the numerator degree minus the denominator degree. Fix such a $b$, so $\overline D$ has nonalgebraic full-rank count.

Reduce the degrees of this **support** graph by the following splitting operation. Replace a row vertex by two rows, distributing its incident edges between them. Add one column supported just on those two rows and require both entries $a,b'$ in the column to be nonzero. For fixed $a,b'$ the count of invertible matrices with the new conditions equals the old count. Indeed eliminate the first entry by forming the linear combination $b'$ times the first row minus $a$ times the second. After removal of the pivot row and column the combined row has the old support and its permitted entries correspond bijectively to the split entries by nonzero scalings, since their supports away from the pivot are disjoint. Transposition gives the same operation on columns. Previously required nonzero entries are preserved under these scalings.

For each original vertex make one copy per incident edge, joined consecutively by two-edge paths, as obtained by repeated splitting. All path entries are required nonzero. There are no isolated original vertices because the full-rank count is nonzero. Lengthen these paths, if needed, to even length greater than $g$ by further splits along the paths, distributing the two incident edges of an internal vertex one to each copy. The original edges form a matching, so every cycle is long enough, and the maximum degree is at most three. Each split multiplies the constrained full-rank count by $(q-1)^2$. Inclusion-exclusion removing the required nonzero conditions gives a signed sum over subgraphs, still meeting both graph bounds. Some summand has full-rank count outside $A$. Use this graph for $C_2$. A nonzero full-rank count implies a perfect matching by the determinant expansion.

Finally take $C$ to be $C_1$ and $h$ disjoint copies of $C_2$. Both the full-rank count and $Z$ multiply on disjoint square blocks. For the former, at most one positive integer $h$ can give a product in $A$, since two such products would give a nonzero power of the full-rank count of $C_2$ algebraic over $K$. For $Z$, the factor $Z(C_1)$ is outside $A$ by (1). If $Z(C_2)\in A$, the product stays outside $A$ since $Z(C_2)\ne0$. Otherwise at most one $h$ fails by the same ratio argument. Choosing $h$ from $1,2,3$ gives (4) by (1).

## 5. Extending the square construction to every index

Fix $C$ as in (4). Choose a $K$-linear functional $\lambda:F\to K$ vanishing on $A$ and nonzero on both counts in (4). Such a functional exists since $K$ is infinite and the union of two proper hyperplanes cannot be the entire dual of the span of those two classes modulo $A$. Clear a common denominator so that

$$
b_i=\lambda(M_i(C)),\qquad a_i=\lambda(m_i(C))
$$

are all polynomials in $q$. Adjoin to $C$ a disjoint matching of size $u$, obtaining $S$ of side $N=r+u$. Both graph restrictions persist.

### Hit numbers

By rank additivity put

$$
b_j(u)=\lambda(M_j(S))=\sum_{i=0}^r b_i\binom{u}{j-i}
$$

with out-of-range binomials zero. Their degrees in $q$ are bounded by a constant $D_0$. Write $G(n,k)$ for the Gaussian binomial coefficient, zero when $k>n$. By the [defining identity, Section 3](https://arxiv.org/pdf/1707.08192#page=7), after division by the nonzero factor $q^{\binom N2-\binom d2}$ the image of $H_d(S)$ under $\lambda$ is

$$
\sum_{j=d}^N (-1)^{j-d} G(j,d)\big|_{q\mapsto q^{-1}} [N-j]!\, b_j(u).
\tag{5}
$$

Indeed $[t^d]\prod_{i=0}^{j-1}(tq^{-i}-1)=(-1)^{j-d}q^{-\binom d2}G(j,d)|_{q\mapsto q^{-1}}$. The reciprocal Gaussian has degree zero. Take an integer $L>D_0+1$. For fixed $v\ge0$, $b_{N-v}(u)$ is polynomial in $u$ of degree $v$ with leading coefficient $b_r/v!$, because the binomial attached to $b_i$ is $\binom{u}{v+i-r}$. Here $b_r\ne0$ by (4). Thus $b_{N-L}(u)\ne0$ for large $u$. If $d\le N-L$, the first nonzero summand of (5) has $j\le N-L$, and its factorial degree exceeds every later factorial degree by at least $L-1>D_0$. Hence it dominates.

For $d=N-v$ with $0\le v<L$, set $j=N-w$. For $0\le w\le v$, each coefficient in the expansion at infinity of

$$
G(N-w,v-w)\big|_{q\mapsto q^{-1}}
=\prod_{i=1}^{v-w}\frac{1-q^{-(N-v+i)}}{1-q^{-i}}
$$

stabilizes for large $u$. Therefore each fixed coefficient of the corresponding summand of (5) is eventually a polynomial in $u$ of degree at most $w$, since $b_{N-w}(u)$ has bounded degree in $q$. For any power of $q$ with nonzero coefficient in $[v]!\,b_r$, the term with $w=v$ has degree exactly $v$ in $u$ at that power. No other term can cancel this degree. This proves nonvanishing for all sufficiently large $u$ also for these finitely many indices. Now [hit reciprocity, Theorem 3.9](https://arxiv.org/pdf/1707.08192#page=10) gives $H_{N-d}(\overline S)=q^{dN-|S|}H_d(S)$, transferring the result.

### Rank counts

Use the [Delsarte complement formula of Lewis and Morales, Theorem 2.1](https://arxiv.org/pdf/1707.08192#page=6),

$$
q^{|S|}m_k(\overline S)=\sum_{j=0}^N K_{N,k}(j)m_j(S),
$$

$$
K_{N,k}(j)=\sum_{s=0}^k
(-1)^{k-s}q^{Ns+\binom{k-s}2}
G(N-s,k-s)G(N-j,s).
\tag{6}
$$

By rank additivity the image of the first display under $\lambda$ is

$$
\sum_{i=0}^r\sum_{h=0}^u
a_i\binom uh(q-1)^h K_{N,k}(i+h).
\tag{7}
$$

Put $\delta(j)=\deg K_{N,k}(j)$. In (6) the degree increases by $N-j-s$ from $s$ to $s+1$ until the last nonzero summand at $s=\min(k,N-j)$, using $\deg G(n,m)=m(n-m)$. Thus the highest-degree term is unique. Summing those increments from the common degree at zero gives

$$
\delta(j)-\delta(j+1)=\min(k,N-j),\qquad 0\le j<N.
$$

Let $i_0$ be the first index with $a_{i_0}\ne0$. For $N$ sufficiently large and $k$ greater than a fixed bound, $\min(k,N-i_0)$ exceeds $1+\max_{a_i\ne0}\deg a_i$. Any other nonzero term in (7) has $j=i+h>i_0$. The kernel degree falls by at least $\min(k,N-i_0)+j-i_0-1$, whereas $h\le j-i_0$. Hence $(i_0,0)$ gives the unique highest degree.

For each remaining fixed $k\ge3$ put $W_\ell=\sum_i a_i q^{-\ell i}$. We have $W_0=0$ since $\sum_i m_i(C)=q^{|C|}$. At least one of $W_1,W_2,W_3$ is nonzero. Otherwise (6) at side $r$ with graph $C$ and $k=3$, being polynomial of degree at most three in $q^{-j}$ on the kernel side, contradicts $\lambda(m_3(\overline C))\ne0$.

Write $X=q^N$, $Z=q^{-j}$. Then

$$
K_{N,k}(j)=\sum_{\ell=0}^k R_\ell(X)Z^\ell,\qquad
R_\ell\in K[X],\qquad \deg_X R_\ell=k+\ell.
$$

Indeed the Gaussian factors in (6) are

$$
\prod_{i=0}^{k-s-1}\frac{Xq^{-s-i}-1}{q^{k-s-i}-1},
\qquad
\prod_{i=0}^{s-1}\frac{XZq^{-i}-1}{q^{s-i}-1}.
$$

For $s\ge\ell$ the coefficient of $Z^\ell$ in the summand, including $X^s$, has highest $X$-degree $k+\ell$. At real $q>1$ its leading coefficient has sign $(-1)^{k-s}(-1)^{s-\ell}=(-1)^{k-\ell}$, so there is no cancellation.

The ordinary binomial theorem now expresses (7) as

$$
\sum_{\ell=0}^k R_\ell(q^N)\, W_\ell
\big(1+(q-1)q^{-\ell}\big)^u.
$$

For $\ell\ge1$ the final factor has degree zero in $q$. Each nonzero term therefore has degree $(k+\ell)N+O(1)$ for large $N$, since the leading power of $X$ in the fixed polynomial $R_\ell$ dominates. The greatest $\ell$ with nonzero moment contributes the unique highest degree. This proves nonvanishing for each remaining fixed rank. Taking the maximum of the finitely many thresholds proves part 3 for every sufficiently large $N$.


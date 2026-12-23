# The square-root order of the chromatic gap for path and odd-cycle spans

For a finite simple graph $G$, let $\pi(G)$ be the largest chromatic number of the graph induced by the vertices of a simple path in $G$. Define $\psi(G)$ in the same way using odd cycles, with value zero if there is no odd cycle. Allow single-vertex paths and put $\pi(\varnothing)=0$. Deleting an edge of a cycle gives a path with the same vertex set, so $\psi(G)\le \pi(G)$.

**Theorem.** For either $\lambda=\pi$ or $\lambda=\psi$,

$$
\max_{|V(G)|\le N} \bigl(\chi(G)-\lambda(G)\bigr)=\Theta(\sqrt N).
$$

Chen [1, Theorems 1.2 and 1.3] proved a lower bound of $N^{1/6-o(1)}$ for the odd-cycle gap and the upper bound $a(a+1)\le 6N$ for $a=\chi(G)-\psi(G)$ on $N$ vertices. That upper bound applies to both gaps. We prove the matching lower bound for the smaller gap $\chi(G)-\pi(G)$.

We adapt Chen's palette construction [1, §4]. The main change is to restrict the low-cost color choices by local tests. A path can visit only a limited number of attached cliques, so it can avoid testing one entire valid word. A global coloring with few extra colors must approximate a valid word, and the clique for that word then requires many extra colors.

The [Erdős–Hajnal question on odd cycles](https://www.erdosproblems.com/640) asks whether $\chi(G)$ is bounded by a function of $\psi(G)$. Both parameters grow in our construction. The theorem determines the order of the additive gap at a given graph size and leaves that uniform question open.

## 1. Equality tests with bounded incidence

We will use a list of pairwise equality tests on $m$ bits such that each bit occurs in at most $24$ tests and changing all bits to their majority value costs at most the number of failed tests. Repeated tests count separately.

For existence take $d=12$ independent uniform permutations of $[m]$. For each permutation $\sigma$ test equality at $i$ and $\sigma(i)$ for every $i$, dropping loops. For a set $U$ of size $1\le u\le m/2$, consider the $du$ images with sources in $U$. If fewer than $u$ images leave $U$, some prescribed subset of $(d-1)u$ positions among these images all land in $U$. For any fixed choice of positions the probability is at most $(u/m)^{(d-1)u}$, by sampling without replacement within each permutation and independence across permutations. The probability that any set of size $u$ violates the desired exit bound is at most

$$
\binom{m}{u}\binom{du}{u}(u/m)^{(d-1)u}
\le \bigl[e^2d(u/m)^{d-2}\bigr]^u.
$$

Since $e^2d/2^{d-2}<1/2$, the sum over all such $u$ is strictly below one. Fix a successful list. Each bit occurs at most once as a source and once as a target per permutation. For any assignment, take $U$ to be its minority positions, choosing either side in a tie. Each exit fails an equality test, proving the claim.

## 2. Well-separated words and repair by local tests

Let $s=2^r$ with $r\ge 2$, let $E=\mathbb F_2^r$, and let $L$ be a fixed positive integer to be chosen later. There are $p=(2+L)s^2$ binary positions. Two blocks are indexed by $E^2$ and the other $L$ blocks each have $s^2$ positions. In each of the first two blocks a valid word has the form

$$
w(x,y)=f(x),\qquad f:E\longrightarrow\mathbb F_2\text{ linear}.
$$

Each other block must be constant. The choices in different blocks are independent. The family $\mathcal C$ of valid words has size $2^L s^2$ since there are $s$ linear functions on $E$. Its minimum Hamming distance is $s^2/2$, since two different linear functions differ on exactly half the inputs.

Impose the equality tests of Section 1 on every row of the first two blocks and on each of the constant blocks. In each of the first two blocks also impose, for all $x,y\in E$,

$$
w(x,y)+w(y,x)+w(x+y,x)=0\quad\text{in }\mathbb F_2.
$$

Cancel repeated variables modulo two. Each resulting test has between one and three variables. Each coordinate occurs in at most $D=27$ tests because the three maps from $(x,y)$ to the indicated positions are bijections. Every valid word passes all tests.

**Repair lemma.** A word violating $u$ tests has Hamming distance at most $5u$ from some member of $\mathcal C$.

**Proof.** Majority correction in the equality groups changes at most $u$ positions. This leaves at most $4u$ failed parity tests, since each changed position affects at most three. For either corrected block write its row function as $f$ and its fraction of failed parity tests as $\delta$. Put $g(x)=(-1)^{f(x)}$ and use normalized Fourier coefficients $\widehat g(\gamma)=\mathbb E_x g(x)(-1)^{\gamma\cdot x}$ on $E$. Character orthogonality and Parseval give

$$
1-2\delta
=\mathbb E_{x,y}g(x)g(y)g(x+y)
=\sum_{\gamma\in E}\widehat g(\gamma)^3
\le \max_{\gamma\in E}\widehat g(\gamma).
$$

Thus some linear function $\gamma\cdot x$ disagrees with $f$ on at most $\delta s$ inputs. Replacing the corresponding rows costs at most $\delta s^2$ entries, the number of failed parity tests in this block. Summing the corrections proves the lemma. $\square$

## 3. A graph enforcing the tests

Start with a clique $P$ of $2p$ vertices $a_i^0,a_i^1$ for $1\le i\le p$ and a disjoint clique $Z$ of $p$ vertices $z_i$. Join $z_i$ to all of $P$ except $a_i^0,a_i^1$. Call the colors on $P$ the palette. For a binary word $y$, its canonical coloring gives $z_i$ the color of $a_i^{y_i}$.

For each occurrence of a test with support $S$, introduce a separate auxiliary vertex for every forbidden assignment $b$ on $S$. Join this vertex to all $z_i$ with $i\in S$ and to all palette vertices except the $a_i^{b_i}$ with $i\in S$. There are at most four forbidden assignments per test. Partition the auxiliary vertices into

$$
J=12D+1
$$

groups with pairwise disjoint supports within each group. This is possible greedily since each support contains at most three coordinates and each coordinate belongs to at most $4D$ auxiliary supports. Make each group a clique and put no edges between groups. This completes the core. It has at most $Bp$ vertices for $B=3+4D$, since every test has a nonempty support.

Each valid word extends canonically to a coloring of the core using just the palette. For each auxiliary vertex take the color of $a_i^{b_i}$ at any coordinate of disagreement between its forbidden assignment and the valid word. Disjointness of supports within each group ensures distinct colors there.

Conversely, suppose a coloring uses $2p+t$ colors. At most $t$ vertices of $Z$ have colors outside the palette. At the other positions read off $y_i$ from the color of $z_i$, and fill the exceptional positions arbitrarily. At most $Dt$ tests meet the exceptional positions. For each further test failed by $y$, the auxiliary vertex corresponding to the actual forbidden assignment can use no palette color. As each of the $J$ groups is a clique, there are at most $Jt$ such failures. The repair lemma gives some $x\in\mathcal C$ with

$$
d_H(x,y)\le Kt,\qquad K=5(D+J).
$$

## 4. The global and path colorings

Fix $L$ large enough that $2^L>B(2+L)+1$. For each $x\in\mathcal C$ attach a separate clique $Q_x$ of order $\ell=s^2/8$. Join each vertex of $Q_x$ to precisely the following vertices outside its clique,

$$
R_x=Z\cup\{a_i^{1-x_i}:1\le i\le p\}.
$$

In a global coloring with $2p+t$ colors take the words $y,x$ from Section 3. The set $R_x$ uses at least $2p-d_H(x,y)$ colors. Each matching nonexceptional coordinate contributes two distinct colors, while a mismatch contributes at least one. An exceptional coordinate contributes two since its outside color is distinct from all other outside colors on $Z$. Palette colors from different coordinates are disjoint. The clique $Q_x$ needs $\ell$ further colors, so

$$
2p+t\ge 2p-Kt+\ell,\qquad \chi(G)\ge 2p+\ell/(K+1).
$$

Now fix any simple path. Deleting its core vertices leaves at most $Bp+1$ runs, each in a single attached clique. Since $|\mathcal C|>Bp+1$, some $Q_y$ is missed. Use the canonical core coloring for this valid $y$. For every visited clique $Q_x$, exactly $d_H(x,y)$ palette colors are absent from $R_x$, one for each mismatching coordinate. This supplies at least $s^2/2$ available colors, enough to color the whole clique. Different attached cliques have no edges between them. Thus the induced graph on the path is $2p$-colorable. The palette itself has a spanning path, giving $\pi(G)=2p$.

Finally

$$
|V(G)|\le B(2+L)s^2+2^Ls^4/8,\qquad
\chi(G)-\pi(G)\ge s^2/(8(K+1)).
$$

Take $C=B(2+L)+2^L/8$ and choose $s$ as the largest power of two at most $(N/C)^{1/4}$. For all sufficiently large $N$ this gives a graph of order at most $N$ and gap at least $\sqrt{N/C}/(32(K+1))$. This proves the lower bound and completes the theorem. $\square$

**Disjoint paths.** The same graph works for the induced subgraph on the union of up to $s^2$ vertex-disjoint simple paths. Indeed, deleting the core leaves at most $Bp+s^2$ runs in total, still fewer than $2^L s^2$. The coloring for a missed clique works on the entire union, including all edges between the paths. Thus even allowing a sufficiently small constant times $\sqrt N$ disjoint paths preserves the square-root gap in these examples.

## References

1. Shuyan Chen, [Odd-Cycle Span Defect: A Polynomial Lower Bound and a Square-Root Upper Bound](https://arxiv.org/abs/2608.00691), 2026, Theorems 1.2–1.3 and Section 4.
2. Ben Cameron and Alexander Clow, [On Gyárfás' Path-Colour Problem](https://arxiv.org/abs/2506.19100), 2025.
3. T. F. Bloom, [Erdős problem 640](https://www.erdosproblems.com/640).

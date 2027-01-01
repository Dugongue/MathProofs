# Cutoff profiles for walks with commuting edge colors

A graph may have several commuting adjacency operators, each moving only along edges of one color. If every component in each color is Ramanujan, the rate-one simple random walk has total-variation cutoff. We determine the profile from the sizes of the components obtained by deleting sets of colors. The formula allows different colors to act on the same vertices without a Cartesian product decomposition. It also permits disconnected and bipartite color classes.

This is an informal partial result on [ProofAtlas problem 417](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The proof works without vertex transitivity. It does require commuting colors and spectral control beyond a gap. Section 5 applies the December 31 Ramanujan assertion to arithmetic examples. The graph theorems are independent of that assertion.

## 1. The profile

Let $G$ range over finite connected simple undirected graphs with $n$ vertices tending to infinity. Partition the edges into $k$ colors with respective fixed degrees $d_i\ge3$ at every vertex. Assume the normalized adjacency matrices $P_i$ commute. Write

$$
D=\sum_i d_i,\quad w_i=d_i/D,\quad P=\sum_i w_iP_i,\quad
a_i=\log(d_i-1),\quad m_i=w_i(d_i-2)/d_i.
$$

We study $H_t=\exp(t(P-I))$ and write $d_x(t)$ for the total-variation distance of its row at $x$ from the uniform law. For $S\subseteq\{1,\dots,k\}$ let $C_S(x)$ be the component of $x$ after **deleting** all edges with colors in $S$. Define

$$
b_S(x)=\log\frac n{|C_S(x)|},\qquad
h_S=\sum_{i\in S}a_im_i,\qquad
T=\max_{x,\ S\ne\varnothing}\frac{b_S(x)}{h_S}.
$$

In particular $b_\varnothing=0$, while deleting all colors gives $\log n$. Thus $T\asymp\log n$.

**Theorem 1.** Suppose each $P_i$ has spectrum contained in

$$
\{-1,1\}\ \cup\
[-2\sqrt{d_i-1}/d_i,\ 2\sqrt{d_i-1}/d_i].
$$

Let $Z_1,\ldots,Z_k$ be independent standard real Gaussians. At $t=T+u\sqrt T$, uniformly in $x$ and bounded $u$,

$$
d_x(t)=
\Pr\left\{\exists\, S\ne\varnothing\ \text{with}\
\sum_{i\in S} a_i\sqrt{w_i}\,Z_i
\le \frac{b_S(x)-t h_S}{\sqrt t}\right\}+o(1).
\tag{1}
$$

Consequently the worst-start mixing time at each fixed error $\epsilon\in(0,1)$ is $T+O_\epsilon(\sqrt T)$. The walk has cutoff, including on every vertex-transitive sequence satisfying the hypotheses.

The spectral gap of $I-P$ is automatically bounded below. On each simultaneous eigenvector other than constants, some eigenvalue of $P_i$ differs from $1$ by connectedness. The gap is at least $\min_i w_i(1-2\sqrt{d_i-1}/d_i)$.

For example, when each color separately connects the graph, only the full set contributes asymptotically in (1). Next take a Cartesian square of a connected fixed-degree Ramanujan graph on $N$ vertices, with the two coordinate directions as colors. Here $n=N^2$, $w_i=1/2$, $d_i=d$, and $T=2d\log N/((d-2)\log(d-1))$. The full-set event is contained in the union of the two singleton events. The limiting profile at $T+u\sqrt T$ is

$$
1-\Phi\left(\frac{d-2}{\sqrt2\,d}u\right)^2
$$

with $\Phi$ the standard Gaussian distribution function.

The argument extends the one-color radial method of [Lubetzky and Peres](https://arxiv.org/abs/1507.04725). We give a joint spectral density version as well, in the direction of [Golubev and Kamber](https://arxiv.org/abs/1905.11165).

## 2. A joint spectral density condition

Take a real orthonormal simultaneous eigenbasis $f_j$ for counting measure on the vertices, with $P_if_j=\lambda_{ij}f_j$. For each $i$ define

$$
\beta_i(z)=1-\frac{2}{a_i}\operatorname{arcosh}
\left(\max\left\{1,\frac{d_i|z|}{2\sqrt{d_i-1}}\right\}\right)
\quad(-1\le z\le1).
$$

The range is $[0,1]$, with value zero at $\pm1$ and one on the tree spectral interval. For $v\in[0,1]^k$ set $S_s(v)=\{i:v_i\ge s\}$ and

$$
B_x(v)=\int_0^1 b_{S_s(v)}(x)\,ds .
$$

**Theorem 2.** Suppose $I-P$ has a uniform positive spectral gap and for every $x$ and $v$

$$
n\sum_{j: \ \beta_i(\lambda_{ij})\le v_i\ \forall i}|f_j(x)|^2
\ \le\ \exp(B_x(v)+e_n).
\tag{2}
$$

If $0\le e_n=o(\sqrt{\log n})$, the same profile (1) holds. If only $e_n=o(\log n)$, the worst-start mixing times are still $(1+o(1))T$ at every fixed error.

For one color on a vertex-transitive graph the sum on the left, including its factor $n$, counts eigenvalues with multiplicity. In several colors the component sizes specify which scale is available for each collection of spectral parameters.

**Reduction of Theorem 1 to Theorem 2.** Under Theorem 1, the only possible values of $\beta_i$ are zero and one. Set $S=\{i:v_i=1\}$. In the sum (2) each color outside $S$ has eigenvalue $\pm1$. Prescribe these signs. Along every edge of such a color an eigenfunction is multiplied by the prescribed sign. This follows by summing squared signed differences over the edges, using the eigenvalue equation. Thus on $C_S(x)$ the restrictions of the functions for this sign pattern are multiples of one fixed sign function or all zero. The squared norm of the projection of the point mass at $x$ onto this space is at most $1/|C_S(x)|$, by the norm of evaluation on that component. There are at most $2^k$ patterns. Since $S_s(v)$ contains $S$, we have $B_x(v)\ge b_S(x)$. This proves (2) with $e_n=k\log 2$.

## 3. Radial representation and support

For color $i$ let $Q_{i,r}$ be the transition matrix of $r$ steps of the nonbacktracking walk in that color, with $Q_{i,0}=I$. These are polynomials in $P_i$. With the color index suppressed and $d=d_i$, the scalar polynomials satisfy

$$
Q_0(z)=1,\quad Q_1(z)=z,\quad
Q_{r+1}(z)=\frac{d}{d-1}zQ_r(z)-\frac1{d-1}Q_{r-1}(z)\quad(r\ge1).
$$

Indeed adjoining a uniform step on the regular covering tree increases the radius with probability $(d-1)/d$ and otherwise decreases it when the radius is positive. The uniform sphere law projects to the nonbacktracking law, giving the recurrence. The same tree construction and commutation give

$$
H_t=\mathbb E\prod_{i=1}^k Q_{i,R_i(t)},
\tag{3}
$$

where $R_i$ are independent distances from the roots of continuous-time walks on the respective regular trees with rates $w_i$. In fact the commuting exponentials factor and each conditioned tree endpoint is uniform on its sphere.

The vector with entries $(R_i(t)-m_it)/\sqrt t$ converges in law to $(\sqrt{w_i}Z_i)_i$. To see this, couple the radial chain with a walk on $\mathbb Z$ that uses the same jump clock and independent signs with probabilities $(d_i-1)/d_i$ and $1/d_i$. Override negative jumps at zero by positive jumps in the radial chain. The integer walk tends to $+\infty$ almost surely and the radial chain dominates it, so only finitely many overrides occur. The integer walk is the difference of independent Poisson counts, with mean $m_it$ and variance $w_it$. This proves the assertion.

Put $A_S(r)=\sum_{i\in S}a_ir_i$. At times comparable to $\log n$ all radii are at most $L\log n$ with probability $1-o(1)$ for a sufficiently large fixed $L$. For fixed radii $r$ and $S$, the support from $x$ of the product in (3) has size at most

$$
C\,|C_S(x)|\exp A_S(r)
$$

for a constant depending only on the degrees. Indeed commute the colors outside $S$ to the beginning, then use the sphere size $d_i(d_i-1)^{r_i-1}$ for each positive radius in $S$.

Choose $b=(k+3)\log\log n$. The union of all these supports for $r_i\le L\log n$ and some nonempty $S$ with $A_S(r)\le b_S(x)-b$ has uniform mass $O((1+\log n)^k e^{-b})=o(1)$. Testing total variation on that union yields

$$
d_x(t)\ge
\Pr\{\exists S\ne\varnothing: \ A_S(R(t))\le b_S(x)-b\}-o(1).
\tag{4}
$$

## 4. Spectral upper bound

The recurrence yields a uniform estimate for $|z|\le1$,

$$
|Q_{i,r}(z)|\le C(r+1)
\exp\left(-\tfrac12a_i r\beta_i(z)\right).
\tag{5}
$$

Indeed the larger modulus of the two characteristic roots is $\exp(-a_i\beta_i(z)/2)$. If the roots are $\rho_1,\rho_2$, the sum $\sum_{l=0}^m\rho_1^l\rho_2^{m-l}$ is bounded by $(m+1)$ times that modulus to power $m$, even at a double root. For $r\ge1$ the solution is $z$ times this sum for $m=r-1$ minus $(d_i-1)^{-1}$ times the sum for $m=r-2$ with the empty sum zero. The root modulus is at least $(d_i-1)^{-1/2}$, giving (5).

For a fixed $x$ call a vector of radii admissible if all $r_i\le L\log n$ and $A_S(r)\ge b_S(x)$ for every nonempty $S$. Integrating these inequalities over $S_s(v)$, including the empty set where both sides vanish, gives

$$
\sum_i a_ir_iv_i\ge B_x(v)\qquad (v\in[0,1]^k).
\tag{6}
$$

Let $\nu$ be the row from $x$ of the product of $Q_{i,r_i}$ at admissible radii. Its squared $L^2$ distance in density from the uniform law equals

$$
n\sum_{j: \ f_j\perp 1}|f_j(x)|^2\prod_i|Q_{i,r_i}(\lambda_{ij})|^2
$$

where the basis contains the normalized constant. Partition the vectors $(\beta_i(\lambda_{ij}))_i$ into boxes by rounding each coordinate up to the next multiple of $1/\lceil\log n\rceil$, leaving grid points fixed. If the rounded vector is $v$, replacing the decay exponents by $v_i$ in (5) costs only a bounded factor since the radii are bounded by $L\log n$. Equations (2), (5) and (6) bound the contribution of the box by

$$
C(1+\log n)^{2k}\exp\left(e_n+B_x(v)-\sum_i a_ir_iv_i\right)
\le C(1+\log n)^{2k} e^{e_n}.
$$

There are $O((1+\log n)^k)$ boxes. If the gap is at least $\gamma>0$, running the original walk for a further

$$
s_n=\gamma^{-1}\big(e_n+(3k+4)\log\log n\big)
$$

reduces the density $L^2$ distance to $o(1)$ uniformly for all admissible rows, by contraction by $e^{-\gamma s_n}$ on mean-zero functions. Total variation is at most half this distance. This final time interval also removes the possible sign modes from bipartite components. Using (3) at time $t-s_n$ and convexity of total variation now gives

$$
d_x(t)\le
\Pr\{\exists S\ne\varnothing: \ A_S(R(t-s_n))< b_S(x)\}+o(1).
\tag{7}
$$

Under the smaller error hypothesis $b+s_n=o(\sqrt T)$. The common central limit theorem in Section 3 makes the bounds (4) and (7) agree with (1). Uniformity over the thresholds follows because the vector of subset sums has continuous one-dimensional Gaussian marginals. More explicitly, on any subsequence one may pass to a further subsequence on which each standardized threshold converges in the extended real line. Finite threshold boundaries have Gaussian probability zero, and divergent thresholds are handled by tightness. The same argument applies if the starting vertex and bounded $u$ vary.

At $T+u\sqrt T$ with positive large fixed $u$, all thresholds in (1) are uniformly negative by at least a fixed multiple of $u$ for large $n$. At $T-u\sqrt T$ a maximizing pair $(x,S)$ has a uniformly positive threshold of that order. Gaussian tails give the claimed mixing window. Under the larger error hypothesis use $(1\pm\epsilon)T$ for fixed $0<\epsilon<1$ instead. The margins are then of order $\log n$, while $s_n+b=o(\log n)$ and the radial fluctuations are $O_{\Pr}(\sqrt{\log n})$. This proves both theorems. $\square$

## 5. An arithmetic application

Consider the vertex walks on regular cubical complexes in [Jordan and Livné, Theorem 3.1 and its proof](https://arxiv.org/pdf/math/9907214), with trivial coefficients, fixed split places and growing levels. Take connected components with simple underlying graphs and numbers of vertices tending to infinity. The colors are the tree directions. The degree at a split place of residue cardinality $q_i$ is $q_i+1$. Directional adjacency operators commute, as is seen by lifting to the product of trees and taking the two moves in either order.

In the automorphic decomposition on pp. 11–12 of that paper, the character part gives the trivial absolute adjacency eigenvalues $q_i+1$. On the complementary part the Hecke action transfers to cuspidal $\mathrm{GL}_2$ forms. In unitary normalization the spherical adjacency eigenvalue is $\sqrt{q_i}$ times the sum of the two Satake parameters. By [OpenAI, The arithmetic tensor curve VII, Theorem 1.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.pdf), both parameters have modulus one. Thus, conditional on this preprint assertion, Theorem 1 gives the complete profile (1) on these graphs. The same conclusion is unconditional wherever the directional Ramanujan bounds are already established, in particular in the finite-ramification setting of Jordan and Livné, Theorem 3.3. No Ramanujan bound on the sum of the adjacency operators is needed.

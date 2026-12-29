# Cutoff for walks with commuting edge colours

**Scope.** This proves a case of [ProofAtlas v36, rank 417](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It gives a joint Gaussian formula for the transition, including when several different quotients control the mixing time. The general vertex-transitive expander conjecture remains open here.

## Statement

Let $G$ run through a sequence of connected simple undirected graphs with $n$ vertices, $n\to\infty$, of uniformly bounded degree. Partition the edges into regular colours with pairwise commuting adjacency matrices $A_i$, of positive degrees $d_i$. Write $d=\sum_i d_i$. Assume

* the spectral gap of $I-\sum_i A_i/d$ is bounded below by $\gamma>0$;
* the uncoloured graph is vertex-transitive, or each partition into components obtained by keeping a subset of colours has equal-sized parts.

Use simple random walk at rate one in continuous time. Let $D(t)$ be the maximum total variation distance from uniform over starting vertices. Put $L=\log n$. Logs are natural.

Let $I$ denote the colours of degree at least three. For $i\in I$ put

$$
q_i=d_i-1,\quad p_i=d_i/d,\quad h_i=(d_i-2)\log(q_i)/d,\quad \sigma_i=\sqrt{p_i}\log(q_i).
$$

For $S\subseteq I$, let $C_S(x)$ be the component of $x$ using only the colours in $I\setminus S$. In particular, colours of degree one or two are omitted throughout these partitions. Define

$$
s_S(x)=|C_S(x)|,\quad H_S=\mathbb E_{x\text{ uniform}}\log(n/s_S(x)),\quad h(S)=\sum_{i\in S} h_i.
$$

Thus $H_S$ is the entropy of the component label. We will see that $I$ is eventually nonempty. Define

$$
T=\max_{\varnothing\ne S\subseteq I}\frac{H_S}{h(S)}.
$$

**Theorem 1.** Suppose that for each $i\in I$ every eigenvalue $\lambda$ of $A_i$ satisfies either $|\lambda|=d_i$ or $|\lambda|\le 2\sqrt{q_i}$. Then $T\asymp L$. At $t=T+O(\sqrt L)$, with independent standard normals $Z_i$,

$$
D(t)=\Pr\left\{\exists\,\varnothing\ne S\subseteq I\quad
 t h(S)+\sqrt t\sum_{i\in S}\sigma_i Z_i < H_S\right\}+o(1).
\tag{1}
$$

In particular, for each fixed $0<\epsilon<1$ the mixing time at distance $\epsilon$ is $T+O_\epsilon(\sqrt L)$, giving the claimed cutoff ratio. The same normals must be used for all subsets. The colour classes can be disconnected and the transitive automorphisms need not preserve colours.

Here is a more general hypothesis for (1). It allows exceptional eigenvalues and uses their **joint** distribution. Take an orthonormal simultaneous eigenbasis $v_j$ for counting measure, with $A_i v_j=\lambda_{ij}v_j$. For $i\in I$, write $\lambda_{ij}/\sqrt{q_i}=z+z^{-1}$ with $|z|\ge1$, and set

$$
u_{ij}=1-2\log|z|/\log q_i \in[0,1].
$$

The endpoints $0,1$ correspond to $|\lambda|=d_i$ and $|\lambda|\le 2\sqrt{q_i}$ respectively. Write $u_j=(u_{ij})_{i\in I}$. For $u\in[0,1]^I$ define

$$
\Psi(u)=\int_0^1 (H_{\{i:u_i\ge a\}}-H_\varnothing)\,da.
$$

**Theorem 2.** In the vertex-transitive case, Theorem 1 holds on replacing the eigenvalue hypothesis by

$$
\log W(x)=o_{\Pr}(\sqrt L),\qquad
W(x)=\sum_j n|v_j(x)|^2\exp(-\Psi(u_j)),
\tag{2}
$$

for uniform $x$. In the equal-parts case without transitivity require (2) uniformly over $x$. This is independent of the choice of basis within joint eigenspaces. In the transitive case a sufficient condition is $\log\sum_j\exp(-\Psi(u_j))=o(\sqrt L)$, by averaging and Markov's inequality. The constant mode contributes one to $W(x)$.

## Component labels and spectral mass

The averaging projection onto functions constant on each $C_S$ is the projection onto the common $+d_i$ eigenspaces for $i\in I\setminus S$. Indeed zero edge energy is exactly constancy on each connected component. It commutes with all $A_i$. Therefore for any two parts $B,B'$ of $C_S$ the number of neighbours of colour $i$ in $B'$ is constant on $B$. If positive, that constant and the reverse constant are both between one and $d_i$. Counting the same edges shows that $\log s_S$ changes by at most $\log d$ across any edge. Poincaré's inequality now gives

$$
\operatorname{Var}_x\log (n/s_S(x))\le (\log d)^2/(2\gamma).
\tag{3}
$$

In the equal-parts case the variance vanishes.

There are at most polynomially many in $L$ components of $C_\varnothing$. Indeed the diameter is $O(L)$, since at time $2L/\gamma$ every entry of the heat kernel differs from $1/n$ by at most $n^{-2}$ by spectral contraction, while the Poisson probability of more than $K L$ jumps is $o(1/n)$ for a large constant $K$. A path of length at most $K L$ can be reordered with all degree-one and degree-two colours first, grouped by colour, and with the same endpoints. The corresponding product of adjacency matrices counts paths and is unchanged by reordering. Each low-degree colour reaches at most $2K L+1$ vertices from a given vertex in that many steps. All remaining steps stay in the component of the resulting vertex. Consequently $H_\varnothing=O(\log L)$, and $H_I=L$ forces $I\ne\varnothing$ eventually and $T\asymp L$.

We verify (2) under the hypothesis of Theorem 1. For a joint eigenvector let $S$ consist of its tempered colours, those with $|\lambda_{ij}|\le2\sqrt{q_i}$. Its other fast colours have specified signs $\lambda_{ij}/d_i=\pm1$. For any fixed such sign pattern, a function with these eigenvalues satisfies $f(y)=\pm f(x)$ across each corresponding edge. This follows by summing $|f(y)\mp f(x)|^2$ over edges. On each $C_S$ its restriction lies in a space of dimension at most one, spanned when nonzero by a function of constant modulus there. The diagonal of the projection onto the entire space of these functions at $x$ is at most $1/s_S(x)$. Summing over signs gives

$$
\sum_{j\colon u_j=\mathbf1_S} n|v_j(x)|^2\le 2^{|I|} n/s_S(x).
$$

Now $\Psi(\mathbf1_S)=H_S-H_\varnothing$. By (3) the logarithm of the right side differs from $H_S$ by a bounded quantity in probability, uniformly bounded for equal parts. Summing over boundedly many $S$ gives (2).

## Radial walks and the two-root estimate

Continuous time and commutation factor the transition operator into the product of the colour walks at independent Poisson clocks of rates $p_i=d_i/d$ for all colours. For $i\in I$, lift the colour walk to the regular tree of degree $d_i$, starting at the root. One may use the tree of nonbacktracking paths from the starting vertex, allowing deletion of the last edge for a step toward the root. Conditional on its radius $k_i$ at time $t$ the lifted endpoint is uniform on the sphere by symmetry. Its projection has transition matrix $B_i(k_i)$, the average over length $k_i$ nonbacktracking paths. Take $B_i(0)=1$ as an operator.

For a single colour omit subscripts, using $q+1$ for its degree. The unnormalized nonbacktracking matrices are $M_0=1$, $M_1=A$, $M_2=A^2-(q+1)1$ and $M_{k+1}=A M_k-qM_{k-1}$ for $k\ge2$, by subtracting immediate reversals. Thus all conditional kernels commute. On an eigenvector with $\lambda=\sqrt q(z+z^{-1})$,

$$
M_k(\lambda)=q^{k/2}\left(S_k(z+z^{-1})-q^{-1} S_{k-2}(z+z^{-1})\right),\qquad k\ge1,
$$

where $S_{-1}=0$ and $S_m(z+z^{-1})=\sum_{\ell=0}^m z^{m-2\ell}$ for $m\ge0$. Multiplying this sum by $z+z^{-1}$ gives $S_{m+1}+S_{m-1}$. This proves the formula by the initial conditions and recurrence, including at repeated roots. Dividing by $(q+1)q^{k-1}$ gives the bound

$$
|B_i(k)(\lambda_{ij})|\le 2(k+1)\exp(-u_{ij} k \log(q_i)/2).
\tag{4}
$$

The radii are independent. Away from zero each has upward and downward rates $q_i/d$ and $1/d$. Couple it with the difference of independent Poisson processes of those rates by turning each proposed down-step at zero into an up-step. The number of such corrections is bounded in probability uniformly in time, because after leaving zero the chance of returning is $1/q_i$, by the biased gambler's ruin formula. The Poisson central limit theorem therefore gives, jointly,

$$
Y_i=k_i\log q_i,\qquad \left(\frac{Y_i-th_i}{\sqrt t}\right)_{i\in I}\xrightarrow{\rm law}(\sigma_i Z_i)_{i\in I}.
$$

The bounded degree lists take only finitely many values, so one can pass to constant-list subsequences. For events that some subset sum lies below its threshold, replacing $Y$ by the normal approximation changes probabilities by $o(1)$ even with moving thresholds. Pass to a further subsequence where every scaled threshold converges in the extended reals and use continuity of nondegenerate normal subset sums. Shifting any threshold by $o(\sqrt L)$ likewise costs $o(1)$ for $t\asymp L$.

## Upper bound

Under (2) choose a deterministic $b=b_n$ with $b=o(\sqrt L)$, $b/\log L\to\infty$, and $\log W(x)\le\gamma b$ outside a set of uniform mass $o(1)$, or everywhere when required. Stop the independent colour walks at $t-b$ and reserve a final interval of length $b$ for the original walk. Discard the event that any radius exceeds $K L$ for a sufficiently large constant $K$, of probability $o(1)$. On the event

$$
Y(S):=\sum_{i\in S}Y_i\ge H_S\quad(\varnothing\ne S\subseteq I),
$$

we have $\sum_i u_iY_i\ge\Psi(u)$ for every $u$ by integrating the corresponding subset inequalities over $a$. For an empty level set both contributions to the normalized inequality are zero.

Condition on the radii, leaving the low-degree walks independent. The squared $L^2$ distance of the resulting density from one with respect to uniform, after the final interval, is at most

$$
e^{-2\gamma b}\,[2(K L+1)]^{2|I|}\,W(x).
$$

Indeed the nonconstant eigenvectors contract by $e^{-\gamma b}$, the low-degree kernels are contractions and (4) bounds the other factors. This estimate includes every nonconstant sign pattern. It is $o(1)$ for the retained starts. By Cauchy–Schwarz and convexity the total variation distance averaged over starts is at most the probability of missing a threshold at time $t-b$, plus $o(1)$. The same holds for all starts in the uniform version. In the transitive case even the uncoloured heat kernel alone suffices to identify the average distance with the worst distance. Since $b=o(\sqrt L)$ the upper bound is the right side of (1).

## Lower bound

Use time $t$ and put $w=L^{1/4}$. Restrict to all radii and all low-degree jump counts at most $K L$, at cost $o(1)$. From any fixed start $x$ consider the union of endpoints possible when

$$
Y(S)<H_S-3w
$$

for some nonempty $S$. For each witnessing $S$ reorder the low-degree colours first, then $S$, then the remaining fast colours. This preserves the conditional kernel. The low-degree stages reach polynomially many in $L$ vertices. For fixed radii the stages in $S$ reach at most $2^{|S|}\exp(Y(S))$ vertices from any of these. There are polynomially many allowed radius vectors. The last stages stay inside $C_S$. The endpoints for this $S$ therefore lie in at most $\operatorname{poly}(L)\exp(H_S-3w)$ components.

Retain only those of these components whose size is at most $n\exp(-H_S+w)$. For the given start, the union of retained sets over all $S$ has uniform mass $o(1)$. The probability of discarding the actual endpoint because its component is too large is $o(1)$ after averaging over uniform starts, by stationarity, (3) and a union bound over $S$. For equal parts no component is discarded. Thus average total variation, hence also worst total variation, is at least the probability of any threshold failure with the stated margin, minus $o(1)$. Removing the margin by the normal approximation proves (1). Finally at $T-c\sqrt L$ a maximizing set gives a probability approaching one as $c\to\infty$, uniformly in the limit, and at $T+c\sqrt L$ a union bound gives a probability approaching zero. This proves the mixing time assertion.

## Exact loss on restricting the component labels

The component entropies satisfy a useful identity. For a uniform vertex write $U_S=C_S(x)$ as a random label. Averaging projections for $S,R$ commute, and their product averages on $C_{S\cap R}$. Indeed the product projects onto the intersection of their ranges, the functions constant along edges of both omitted colour sets. It follows that $U_S,U_{R}$ are independent given $U_{S\cap R}$. For any function of $U_{R}$, conditioning on $U_S$ is the same as conditioning on $U_{S\cap R}$. Each label determines the intersection label, and both are determined by $U_{S\cup R}$. The chain rule gives

$$
H_{S\cup R}+H_{S\cap R}-H_S-H_{R}
=H(U_{S\cup R}\mid U_S,U_{R})\ge0.
\tag{5}
$$

When $H_\varnothing=0$, the sets satisfying $H_S=T h(S)$, including the empty set, are closed under union and intersection by (5). Equality of the two sides before taking the difference forces the joint label to determine the union label. Thus every exact tie imposes a condition on the underlying components.

The level-set exponent in (2) is optimal for this collection of normalized linear constraints. Put $F(S)=H_S-H_\varnothing$. Then

$$
\Psi(u)=\min\left\{\langle u,y\rangle:\sum_{i\in S}y_i\ge F(S)\text{ for every }S\right\}.
$$

Integration gives the lower bound. Order the coordinates by decreasing $u_i$ and take $y_i$ to be the increment of $F$ when $i$ is added to the preceding prefix. These increments are nonnegative. By (5) the increment on the full prefix is at least the increment on the preceding prefix restricted to any given subset containing $i$. Summing over that subset proves feasibility. All level sets are prefixes, giving equality.

## Linked quotients and the common correction group

For quotients of products, (5) measures a failure to lift two compatible shifts simultaneously.

Take a Cartesian product of connected graphs $G_i$ of degrees at least three satisfying the eigenvalue hypothesis of Theorem 1. Let finite abelian groups $B_i$ act freely by automorphisms on the individual graphs and let $B\le\prod_i B_i$ act coordinatewise. Suppose the orbit map onto the simple quotient is a covering preserving the edge colours. The colour operators restrict to the invariant functions, so they still commute and satisfy the eigenvalue hypothesis. The gap is automatic here. On a nonconstant joint eigenvector some colour has eigenvalue strictly below $d_i$, hence contributes at least $(d_i-2\sqrt{q_i})/d$ to the gap. This is uniformly positive for bounded degrees.

Let $\pi_S$ be restriction to the coordinates of $S$, and $K_S=\ker(\pi_S|_B)$. Components for omitted colours correspond exactly to orbits of $\pi_S B$ on $\prod_{i\in S}V(G_i)$, since the omitted factors are connected. Each orbit has size $|\pi_S B|$ by freeness. Each component therefore has the same size for fixed $S$. We get

$$
H_S=\sum_{i\in S}\log |V(G_i)|-\log|\pi_S B|.
$$

For two sets $S,R$ the right side of (5) becomes

$$
\log\left|\,K_{S\cap R}/(K_S+K_{R})\,\right|.
\tag{6}
$$

Indeed $|\pi_S B|=|B|/|K_S|$ and $K_{S\cup R}=K_S\cap K_{R}$. This is the obstruction to realizing two proposed shifts by a single member of $B$. Choose lifts of the shifts that agree in projection on the overlap. Their difference belongs to $K_{S\cap R}$ and can be removed by changing the two lifts precisely when it belongs to $K_S+K_{R}$. Every such class occurs, by using a representative on one side and zero on the other.

For instance take three identical factors of order $m$ and degree $d_0$ with a common freely acting group of order $b$, embedded diagonally. A nonidentity translation changes all three coordinates, so vertices at distance one or two never coincide in the quotient. This proves the covering condition. Each nonempty $S$ has $H_S=|S|\log m-\log b$. The time is $(3\log m-\log b)/(3h_1)$, while the singleton constraints alone predict $(\log m-\log b)/h_1$. Their difference is $2\log b/(3h_1)$. The correction in (6) for disjoint nonempty sets is exactly $\log b$.

## Sources and relation to earlier work

* The radial argument for a single colour follows the method of Lubetzky and Peres, [Cutoff on all Ramanujan graphs](https://arxiv.org/abs/1507.04725). The density viewpoint is related to Golubev and Kamber, [Cutoff on Graphs and the Sarnak–Xue Density of Eigenvalues](https://arxiv.org/abs/1905.11165). For walks on buildings see Chapman and Parzanchevski, [Cutoff on Ramanujan complexes and classical groups](https://arxiv.org/abs/1901.09383).
* Two internal ingredients from [the GLn source at revision 2e2c0bfdd88e](https://github.com/constantterm/gln/tree/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474) are used in elementary form. The [two-root identity, Cheb.pair](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/ClassicalNewformParameters/ChebyshevPolynomial.lean#L13-L26) yields (4). The [uniform fibre entropy formula, given_id_eq](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/FiniteCovers/Entropy/FlagIndependence.lean#L9-L13) gives $H_S=L-\mathbb E\log s_S$ after a change of logarithm base, since the conditional distribution of the vertex is uniform in its component. Both facts follow directly above. No automorphy claim is assumed.
* The common correction argument specializes the restriction sequence of *Joint obstructions*, “Prescribing every joint failure at arbitrarily late precision”, to the shifts in (6). The new role of that group here is to measure exactly how far the component entropies deviate from additivity in a mixing-time formula. No priority claim is made.

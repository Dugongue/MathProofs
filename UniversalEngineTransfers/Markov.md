# Markov entropy is the exact leading cost of a finite spectral witness

Every irreducible finite Markov chain determines a system of pairwise tests for which two quantities separate cleanly. The numerical rounding threshold is always $1/4$. The least size of a nearly optimal spectral witness recovers the full entropy rate.

Let $P$ be a finite irreducible transition matrix with stationary law $\pi$. Use natural logarithms and define

$$
h=-\sum_i\pi_i\sum_{j:P_{ij}>0}P_{ij}\log P_{ij}.
$$

Take two copies of the states, indexed by parity $a\in\{0,1\}$. At site $(i,a)$ the letters are one incoming symbol and one outgoing symbol for every positive transition $i\to j$. For each such transition and parity take a test pairing that outgoing symbol with the incoming symbol at $(j,1-a)$, at price $1/P_{ij}$. The parity copies ensure distinct sites even for self-transitions.

Use the finite graphs of [Hypergraphs.md](Hypergraphs.md). Each vertex has one site type, each edge has one test type, and the letters used there must be distinct at each vertex. Orient the edges toward the incoming letter. Thus indegree is at most one, and at most one outgoing edge uses each transition. Write

$$
R(H,x)=\frac{\sum_{v\to w}\sqrt{P_{i(v),i(w)}}\,x_vx_w}{\sum_v x_v^2},
\qquad x\ge0,\quad x\ne0.
$$

Let $R_N$ be the largest quotient on at most $N$ vertices. Let $N(\varepsilon)$ be the least $N$ with $R_N\ge1-\varepsilon$.

**Theorem.** The system has threshold $\Gamma=1/4$, and $R$ is its normalized spectral quotient at that threshold. If $h>0$, then

$$
\boxed{\displaystyle
\lim_{N\to\infty}(\log N)^2(1-R_N)=\frac{\pi_{\rm circ}^2}{2}h^2,
\qquad
\lim_{\varepsilon\downarrow0}\sqrt\varepsilon\log N(\varepsilon)
=\frac{\pi_{\rm circ}}{\sqrt2}h.
}
$$

Here $\pi_{\rm circ}$ denotes the circle constant. The upper construction for the size uses trees, so the same constants hold with any girth requirement. If $h=0$ a finite cycle attains one.

## Threshold and operator

Give each site probability $1/2$ on the incoming letter and $P_{ij}/2$ on the outgoing transition to $j$. Every priced product is $1/4$. For the matching upper bound in [EntropyRounding.md](EntropyRounding.md) give the test $(i,a)\to(j,1-a)$ mass $\pi_i P_{ij}/2$. At each site the conditional law of the requested letter is precisely the displayed site law by stationarity. Thus equality holds in the entropy bound. Substitution of $z_v=x_v^2$ in the spectral quotient gives $R$.

Define $S$ by
$$
(Sx)_v=\sum_{v\to w}\sqrt{P_{i(v),i(w)}}x_w.
$$

Then $R=\langle Sx,x\rangle/\|x\|_2^2$. Each row of $S$ has squared norm at most one, and distinct rows have disjoint supports by the incoming-letter condition. Therefore $S$ is a contraction.

For $m\ge1$ let $Q_m(N)$ be the maximum, over starting states, of the probability of a collection of at most $N$ length-$m$ Markov paths from that state. Then

$$
\|S^m\|^2\le Q_m(N).
$$

Indeed each vertex has at most one backwards walk of length $m$. Thus the rows of $S^m$ again have disjoint supports and each nonzero entry is the square root of a path probability. From a fixed start no two walks can represent the same state sequence because there is at most one outgoing edge per transition.

## A finite-horizon cosine estimate

For every unit vector $x$,

$$
\langle Sx,x\rangle\le
\cos\left(\frac{\pi_{\rm circ}}{m+1}\right)+\|S^m\|.
$$

This is a defect-operator version of the cosine estimate for nilpotent operators of [Haagerup and de la Harpe](https://access.archive-ouverte.unige.ch/access/metadata/2e3d55fc-f7d2-42af-95ae-6c06df864dbb/download#page=3). Here is the full argument. Put $D=(I-S^*S)^{1/2}$. Telescoping gives

$$
\langle Sx,x\rangle=
\sum_{j=0}^{m-2}\langle DS^{j+1}x,DS^j x\rangle+
\langle S^m x,S^{m-1}x\rangle.
$$

The sum is at most $\sum_{j=0}^{m-2}a_ja_{j+1}$ for $a_j=\|DS^j x\|$. The path on $m$ vertices has largest adjacency eigenvalue $2\cos(\pi_{\rm circ}/(m+1))$, by its positive sine eigenvector. Also $\sum_{j=0}^{m-1}a_j^2=1-\|S^m x\|^2\le1$. This proves the bound.

## Path probabilities concentrate exponentially

For any fixed $\delta>0$ there are constants $C,c>0$ such that uniformly in the starting state,

$$
\Pr\left(\big|-\log \Pr(\text{path}\mid\text{start})-mh\big|>m\delta\right)\le Ce^{-cm}.
$$

To see this put $g(i,j)=-\log P_{ij}$ on positive transitions and $f(i)=\sum_jP_{ij}g(i,j)$. Solve $(I-P)u=f-h\mathbf1$. This is possible since $\pi$ annihilates the right side and the kernel of $I-P$ is the constants by the maximum principle and irreducibility. For a trajectory $(X_l)$ the increments

$$
g(X_l,X_{l+1})-h+u(X_{l+1})-u(X_l)
$$

are uniformly bounded with conditional mean zero. If their absolute value is at most $B$, conditional convexity of the exponential bounds each conditional exponential moment at parameter $s$ by $\cosh(sB)\le\exp(s^2 B^2/2)$. Iteration and Markov's inequality give exponential tails at any fixed positive linear deviation for the sum. The telescoping $u$ contribution is bounded independently of $m$. This also proves the claim for periodic chains.

## Lower bound on witness size

Assume $0<2\delta<h$. Outside an exceptional set of mass at most $Ce^{-cm}$ each path has probability at most $\exp(-m(h-\delta))$. Therefore

$$
Q_m(N)\le Ce^{-cm}+N\exp(-m(h-\delta)).
$$

Set $m=\lceil\log N/(h-2\delta)\rceil$. Then $\sqrt{Q_m(N)}=o((\log N)^{-2})$. The cosine estimate gives

$$
\liminf_{N\to\infty}(\log N)^2(1-R_N)
\ge \tfrac12\pi_{\rm circ}^2(h-2\delta)^2.
$$

## Matching trees

Fix a starting state and take the length-$m$ paths of probability at least $\exp(-m(h+\delta))$. They have total mass at least $1-Ce^{-cm}$ and number at most $\exp(m(h+\delta))$. Take the prefix tree of these paths, alternating the site parity with depth. Its vertex count is at most $(m+1)\exp(m(h+\delta))$. At a prefix $v$ of length $j$ and path probability $p_v$ set

$$
x_v=\sqrt{p_v}\,\sin\left(\frac{(j+1)\pi_{\rm circ}}{m+2}\right).
$$

At every depth the retained prefixes have total probability between $1-Ce^{-cm}$ and one. If the sine at level $j$ is $a_j$, each edge from level $j$ to $j+1$ contributes the child probability times $a_ja_{j+1}$ to the numerator. Thus the quotient is at least

$$
(1-Ce^{-cm})\frac{\sum_{j=0}^{m-1}a_j a_{j+1}}{\sum_{j=0}^m a_j^2}
=(1-Ce^{-cm})\cos\left(\frac{\pi_{\rm circ}}{m+2}\right).
$$

Take $m=\lfloor\log N/(h+2\delta)\rfloor$. For large $N$ the tree fits within $N$ vertices. Consequently

$$
\limsup_{N\to\infty}(\log N)^2(1-R_N)
\le\tfrac12\pi_{\rm circ}^2(h+2\delta)^2.
$$

Letting $\delta$ decrease to zero proves the first limit. Inverting the monotone bounds on $1-R_N$ gives the second. Finally if $h=0$, positivity of every stationary coordinate forces each row to have a single transition. Repeating its deterministic cycle with enough steps to restore parity gives an admissible cycle with quotient one. One can repeat the cycle arbitrarily many times with distinct vertices if a girth constraint is imposed.

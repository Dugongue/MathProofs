# List packing after the names are erased

A memory holds a binary word. The reader may see any coordinate permutation from a known group, followed by at most $r$ flips. Count different *messages* on the reader's list, even when a message has many plausible labelings.

## A finite inequality

Let $G\le S_N$, let $m_h$ count coordinates moved by $h$, and let $C$ be a set of orbits in the binary cube. Suppose every radius-$r$ ball meets at most $L$ members of $C$. Write

$$
B_r=\sum_{i=0}^r {N\choose i},\quad
g=1-2r/N>0,\qquad S=\sum_{1\ne h\in G}\exp(-g^4m_h/128).
$$

If $(N+1)S<1$, then

$$
|C|\le \frac{L\,2^N}{|G|B_r}\frac{1+S}{1-(N+1)S}.
$$

There is no stabilizer hypothesis on the code. In particular, simply replacing each orbit by all its distinct words could lose exactly the factor we want.

### Proof

Choose one word $w$ per message. Count triples $(w,a,y)$ with $a\in G$ and $d(y,x)\le r$ for $x=aw$. Keep the multiplicity of identical words. Put $D_h(z)=d(z,hz)$ and $\eta=g^2/8$.

For each fixed $x$, retain only outputs satisfying the following tests simultaneously for every nonidentity $h$.

* If $D_h(x)\ge m_h/4$, require $d(y,x)<d(y,hx)$.
* Otherwise require $D_h(y)\le (1/2-\eta)m_h$.

At most a fraction $(N+1)S$ is lost. Indeed, condition on exactly $i\le r$ flips. These are independent flips of probability $p=i/N$ conditioned on weight $i$, a mode with probability at least $1/(N+1)$. Before conditioning, failure in the first case needs at least half of the $D_h(x)$ differing positions flipped. Hoeffding gives probability at most $\exp(-g^2D_h(x)/2)$. In the second case, before conditioning,

$$
\mathbb E D_h(y)=2p(1-p)m_h+(1-2p)^2D_h(x)
\le (1/2-2\eta)m_h.
$$

Only the moved coordinates matter. Each flip changes this count by at most two, so bounded differences gives upper tail at most $\exp(-\eta^2 m_h/2)$. Both bounds suffice after conditioning, summing over $h$ and mixing the shells.

Fix $y$ and one message meeting its ball. Choose a nearest labeling $bw$ of that message. Each retained triple for it gives a distinct $h=ba^{-1}$ as $a$ varies. For $h\ne1$ the first test cannot apply, since $hx=bw$ is at least as close. Thus at most

$$
1+\#\{h\ne1:D_h(y)\le(1/2-\eta)m_h\}
$$

triples survive for that message. Under uniform $y$, each $D_h(y)$ has mean $m_h/2$ and the same bounded differences, so this display averages at most $1+S$. Multiply by $L$ and sum over outputs. Comparing with $|C||G|B_r(1-(N+1)S)$ proves the result.

## Graphs and the Elias bound

For simple graphs on $n$ vertices take $N=\binom n2$ and permute vertices. A permutation moving $k$ vertices fixes at most $\binom{n-k}2+k/2$ edge positions. Hence

$$
S\le\sum_{k=2}^n n^k\exp(-g^4 k(n/2-1)/128).
$$

For $r/N\le 1/2-\epsilon$ the correction factor is $1+\exp(-\Omega_\epsilon(n))$ in the upper-bound sense. It also tends to one whenever $g^4n/\log n\to\infty$.

Suppose the least distance between any two different messages over all labelings is at least $d$. For any integer $0\le r<N/2$ with $2r(1-r/N)<d$, one can take

$$
L=\left\lfloor\frac{d}{d-2r(1-r/N)}\right\rfloor .
$$

Indeed translate the ball to zero and select one representative per nearby message. For $\ell$ such words with column sums $s_j$, the unordered sum of distances is $\sum_j s_j(\ell-s_j)\le\ell^2r(1-r/N)$ by concavity and the weight budget. Its lower bound is $\binom\ell2 d$. This proves the stated list bound. At $2r<d$ use $L=1$ directly.

For example, for fixed $0<\delta<1/2$ and $d\ge\delta N$, take $r=\lfloor N(1-\sqrt{1-2\delta})/2\rfloor-1$ for large $N$. The denominator is bounded below by a positive constant and $L=O_\delta(N)$. Thus the usual binary Elias ball estimate acquires a divisor of $n!$, up to the displayed correction. This improves that particular counting argument at subleading order. Other coding bounds can give better leading exponents.

For $d=2t+1$ greedy selection gives at least $2^N/(n! B_{2t})$ messages when $2t\le N$, since each choice removes at most that denominator's worth of labeled words. The packing and greedy radii differ. No efficient encoder or capacity formula is asserted.

The starting question comes from [Optimal Graph Codes](https://mkanat.github.io/axioms/complexity/clique/adaptive_graphs.html). The argument here uses only elementary counting and standard Hoeffding and bounded-differences inequalities. Related work on [robust self-ordering](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.CCC.2021.12) concerns individual graphs. Here even a code containing completely symmetric graphs is allowed.

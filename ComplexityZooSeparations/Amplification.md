# Exactly when can unambiguous Arthur–Merlin communication be amplified?

For partial functions, the best universal conversions come from randomly mixing two consecutive numbers of independent repetitions, requiring every repetition to accept. In particular, the classes at distinct symmetric error constants are strictly different. Even a vanishing loss of completeness can save a polynomial amount of communication.

## Model and statement

Write $U_{c,s}$ for families of two-party partial Boolean functions having polylogarithmic-cost protocols with completeness at least $c$ and soundness error at most $s$, where $0\le s<c\le 1$. With the coins fixed, a cost $C$ protocol specifies at most $2^C$ rectangles. Acceptance means that at least one rectangle contains the input. On a promised yes input **at most one** rectangle may contain it for each coin outcome. There is no such restriction on no inputs. The private-coin version uses rectangles on local input/coin pairs. Freezing both coins gives ordinary rectangles.

These are the unambiguity conventions of Göös, Pitassi and Watson [1, Section 2]. The [Complexity Zoo entry](https://complexityzoo.net/Complexity_Zoo%3AU) and the default in [1] require perfect completeness. Gavinsky [2, Definitions 2.10–2.11] distinguishes the bounded-error and perfect-completeness classes. The amplification question appears in [1, Remark 1 and Section 9] and [2, Section 2]. We allow arbitrary finite coin distributions. All results also hold for uniform finite coins with rational parameters. Strict separations at real parameters use only rational coins on the easy side.

**Theorem 1.** For each of the public and private models separately, and constants $0\le v<u\le 1$,

$$
U_{c,s}\subseteq U_{u,v}\quad\Longleftrightarrow\quad u\le B_{c,s}(v).
$$

For $0<s<c<1$, the graph of $B$ joins the points $(s^j,c^j)$ for integers $j\ge 0$, linearly between consecutive points, with $(0,0)$ the limit. At the endpoints use

- $B_{c,0}(v)=c+(1-c)v$,
- For $s>0$, set $B_{1,s}(0)=0$ and $B_{1,s}(v)=1$ whenever $v>0$.

Every failed inclusion has a family with private cost $O(\log^2 N)$ at the source and public cost $\Omega(N)$ at the target, where each party has $N$ bits. In particular,

$$
U_{1,1/2}\subsetneq U_{1-\epsilon,\epsilon}
\subsetneq U_{1-\delta,\delta}
\qquad (0<\epsilon<\delta<1/2).
$$

The first inclusion follows by independent repetition. Strictness follows from the theorem since $B_{1-\epsilon,\epsilon}(1/2)<1$ and $B_{1-\delta,\delta}(\epsilon)\le 1-\delta$.

**Easy conversions.** Require $j$ independent accepting proofs. The tuple is unique whenever it exists on a yes input, with parameters $(c^j,s^j)$. At $j=0$ use one unconditional proof. A random choice of the two adjacent exponents gives the stated segment. For private coins, Alice chooses the branch and requires its tag in the proof, so Bob can apply its checks. This also gives the formula at $s=0$. If $c=1$ and $v>0$, a finite number of repetitions suffices.

**Zero target soundness.** If $s>0$ and $v=0$, take equality (compare [1, Theorem 8]). Over a field of size $2^k>N/s$ with $k=O_s(\log(N+1))$, regard the bits as coefficients of a polynomial. Alice picks a uniform field element and requires it and her evaluation as the proof. Bob checks his evaluation there. This has perfect completeness and soundness error at most $s$ by the root bound. With zero soundness each positive-probability seed has only singleton or empty accepting rectangles. Covering each diagonal point with probability at least $u$ takes at least $u2^N$ rectangles per seed in expectation.

## A family with controlled completeness

Take $t$ blocks of $m$ flags. Each block has either no 1 or a single 1. The number of live blocks, those with a 1, is promised to be $h$ on no inputs and either $a$ or $t$ on yes inputs, with $0\le h<a<t$.

Replace each flag by the inner product modulo two of an $L$-bit string from each party, with $L=\lceil 100\log_2^2(mt)\rceil$. Thus $N=mtL$. Alice samples a uniform block. Merlin names it, a position and Alice's $L$-bit string there. Alice checks the block and string, and Bob checks that the inner product is 1. Every live sampled block has exactly one valid proof. This gives parameters $(a/t,h/t)$ at cost $O(L+\log(mt))$ even with private coins.

## Why unambiguity constrains the acceptance curve

For a cost $C$ protocol let $K$ count accepting proofs on a fixed input and random seed. Put

$$
P=\mathbb E K,\qquad D=\mathbb E\binom K2.
$$

These are nonnegative combinations of rectangle indicators with total coefficient at most $2^{2C}$ each. For $D$ use intersections of pairs of rectangles. On yes inputs $D=0$ and $P$ equals the acceptance probability. On no inputs $P\le v+D$, since $k\le \mathbf 1_{k>0}+\binom k2$. This second moment is needed because many proofs could be accepted simultaneously on a rare bad seed.

For a flag string $z$ first average over the uniform fiber of the inner-product map. Subscripts $j$ denote the further average over uniform $j$ live blocks and independently uniform hit positions. For any sequence with $2\le t\le m$ and $C=o(mL)$, the junta theorem of Göös, Lovett, Meka, Watson and Zuckerman [3, Theorem 1] gives nonnegative sums $H^P,H^D$ of conjunctions of width $d=o(m)$ such that for $F=P,D$,

$$
(1-\eta)H^F_j-\eta\le F_j\le (1+\eta)H^F_j+\eta,\qquad \eta=o(1/t).
$$

Indeed, for each rectangle the theorem gives a pointwise approximation of its fiber average with relative error $2^{-\Omega(L)}$ and additive error $2^{-\Omega(dL)}$. Choose $d=\lceil A(C+\log_2(mt))/L\rceil$ for a sufficiently large absolute $A$. Even after multiplying the additive error by $2^{2C}$, both errors are $o(1/t)$. The same estimates hold along subsequences.

For a consistent conjunction $H$, repeated literals removed, two required hits in one block give zero throughout. Otherwise suppose it requires hits in $k$ distinct blocks. Ignoring negative literals gives the value

$$
M_j=m^{-k}\frac{\binom jk}{\binom tk}.
$$

Conditioned on the required hits, the chance any negative literal fails is at most $d/m$. Hence $(1-d/m)M_j\le H_j\le M_j$, including the case $M_j=0$. In particular $H_j\le H_t/(1-d/m)$ for every level. By nonnegativity, $D_t=0$ implies $D_h=o(1/t)$, and $P_t\le 1$ bounds all $H^P_j$ by $1+o(1)$. Thus on the three levels we may replace $P_j$ by $H^P_j$ with additive error $o(1/t)$ and use

$$
P_h\le v+o(1/t),\qquad P_a\ge u,\qquad P_t\le 1.
$$

## Matching lower bound

Suppose $c<1$, $u>B_{c,s}(v)$ and the zero target soundness case above does not apply. There are constants $A_0,B_0\ge0$ such that

$$
c^k\le A_0s^k+B_0\quad(k=0,1,\ldots),\qquad A_0v+B_0=B_{c,s}(v).
$$

Use $0^0=1$. For $s=0$ take $A_0=1-c$ and $B_0=c$. Otherwise use the line through the two consecutive points bracketing $v$. Concavity of $x^{\log c/\log s}$ places every other point below this extended chord, which has positive slope and intercept.

Choose $t$ a sufficiently large **constant**, $h=\lfloor st\rfloor$ and $a=\lceil ct\rceil$. For any fixed $\xi>0$ and sufficiently large $t$, simultaneously for $0\le k\le t$,

$$
\frac{\binom ak}{\binom tk}\le
 A_0\frac{\binom hk}{\binom tk}+ B_0+\xi .
$$

For bounded $k$ the ratios converge to $c^k,s^k$. For larger $k$ the left side is at most $(a/t)^k$, uniformly small because $c<1$. Apply this inequality to the three $M_j$ for each conjunction and sum with the coefficients of $H^P$. Since $(1-d/m)M_j\le H_j\le M_j$ term by term,

$$
H^P_a\le\frac{A_0H^P_h+(B_0+\xi)H^P_t}{1-d/m}.
$$

The preceding estimates now give

$$
u\le A_0v+B_0+\xi+o(1),
$$

a contradiction for small enough $\xi$. Thus no subsequence has $C=o(mL)$, which proves the linear lower bound for fixed $t$. This finishes Theorem 1. Families can be extended to intermediate lengths by ignoring padding, since successive displayed input lengths have bounded ratio.

## A single family in every fixed positive-error WAPP class outside perfect UAM

Set $t=m$, $a=t-1$, $h=0$. The upper protocol has completeness $1-1/t$ and zero soundness. A public protocol can simply sample a block and a position, then evaluate that flag using $O(L)$ bits. Its acceptance probabilities are $0,(1-1/t)/m,1/m$ respectively. At scale $1/m$ this witnesses $\mathrm{WAPP}^{cc}_{1/t}$ at cost $O(L+\log m)$, and therefore every fixed positive error below $1/2$ after handling finitely many lengths exactly.

We show that perfect completeness and soundness error $1/2$ require $\Theta(mL)$ bits. Under the preceding low-cost hypothesis, couple a level $t$ sample to a level $t-1$ sample by erasing one uniform block. A conjunction with no positive literals always has $H_0=1$. If it fails at level $t$, a particular offending block must be erased to rescue it. Thus

$$
H_{t-1}\le (1-1/t)H_t+H_0/t.
$$

For a conjunction requiring $k>0$ hits in distinct blocks, a successful all-live sample must keep a specified required block. A failed sample can be rescued only if every required hit was present and some negative literal failed. This has probability at most $m^{-k}d/m$, and rescue again requires erasing a particular block. Therefore

$$
H_{t-1}\le (1-1/t)H_t+\frac{d}{t(m-d)}H_t .
$$

Summing gives $1=P_{t-1}\le 1-1/t+(1/2)/t+o(1/t)$, impossible. Checking two fixed blocks in full gives the matching deterministic upper bound, since at most one can be empty on yes inputs. A deterministic protocol supplies an unambiguous proof by its accepting transcript.

Thus the [fixed-error equivalence](FixedError.md) also puts this family in every fixed positive-error $\mathrm{UWAPP}^{cc}$ class. The separation concerns promise problems.

## Sources

1. M. Göös, T. Pitassi and T. Watson, [Zero-Information Protocols and Unambiguity in Arthur–Merlin Communication](https://www.cs.toronto.edu/~toni/Papers/arthur-merlin.pdf).
2. D. Gavinsky, [The Layer Complexity of Arthur–Merlin-like Communication](https://theoryofcomputing.org/articles/v017a008/v017a008.pdf). The distributional version uses the same symmetric-error tradeoff by finite minimax over rectangle families satisfying the global unambiguity condition.
3. M. Göös, S. Lovett, R. Meka, T. Watson and D. Zuckerman, [Rectangles Are Nonnegative Juntas](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf). Theorem 1 supplies the rectangle approximation used above.

# Partially blind one-counter languages versus bounded-read branching programs

Write $\mathrm{BP}_k(\mathrm P)$ for nonuniform polynomial-size deterministic **syntactic** read-$k$ branching programs. Each variable may be queried at most $k$ times on any graph path, including inconsistent ones. A partially blind one-counter automaton has a nonnegative counter, may not inspect it, blocks on underflow, and requires zero at acceptance. See the Complexity Zoo entries for [bounded reads](https://complexityzoo.net/Complexity_Zoo%3AB), [PB-OCL and P-OBDD](https://complexityzoo.net/Complexity_Zoo%3AP), and [OCL](https://complexityzoo.net/Complexity_Zoo%3AO). All results below are unconditional. We make no claim for the semantic read-$k$ model.

## Results

* A single binary language in $\mathrm{PB\text{-}OCL}\cap\mathrm{AC}^0$ requires size $\exp(\Omega(N^{4/5}))$ for deterministic syntactic branching programs with $\lfloor(\log_2 N)/100\rfloor$ reads at infinitely many lengths $N$. Its complement has the same lower bound even for nondeterministic syntactic programs.
* Consequently each of PB-OCL, OCL and CFL is incomparable with each of P-OBDD, $\mathrm{BP}_k(\mathrm P)$ for fixed $k\ge1$, and the union of these bounded-read classes.
* For each fixed $k$ there is also a binary PB-OCL language with a $2^{\Omega_k(N)}$ deterministic read-$k$ lower bound at infinitely many lengths. Here the language may depend on $k$.
* The underlying lower bound gives **monotone 2-CNFs** with $2^{\Omega_k(n)}$ nondeterministic syntactic read-$k$ complexity on $2n$ variables and $O_k(n)$ clauses for fixed $k$. A quantitative version below handles logarithmically many reads with higher degree.

The proof combines the factor decomposition of [Borodin, Razborov and Smolensky, Theorems 1 and 6](https://www.cs.toronto.edu/~bor/Papers/lower-bounds-read-k-times-branching.pdf) with a probability measure on independent sets and two encodings by one counter. [Razgon's earlier paper](https://arxiv.org/abs/1510.05486) specifically discusses the difficulty of higher repetition for 2-CNFs. [Lachish and Razgon](https://arxiv.org/abs/1604.01560) proved logarithmic-repetition lower bounds for small monotone CNFs. [Razgon's subsequent work](https://arxiv.org/abs/2201.02173) studies separable monotone programs and clauses padded by edge variables. The restriction here is on **clause width** even with arbitrary signed tests in the program. These comparisons are not a priority determination.

## 1. A weighted bound for bipartite graphs

Let $G$ have sides $X,Y$ of size $n$ each, maximum degree at most $\Delta\ge1$, and an edge between every $A\subseteq X,B\subseteq Y$ both of size at least $\alpha n/2$, where $\alpha=4^{-k}/2$ and $1\le k\le n/4$. Put

$$
 I_G(x,y)=\bigwedge_{ij\in E(G)}(\neg x_i\vee\neg y_j).
$$

A nondeterministic syntactic read-$k$ program of size $S$ for $I_G$ satisfies
$$
 \log(2S)\ \ge\ \Omega\!\left(\frac{\alpha n}{k^2\Delta^3}\right). \tag{1}
$$
Take size to count edges and vertices. Complementing the input literals yields the same bound for the monotone vertex-cover 2-CNF.

Apply the cited Theorem 1 with $2n$ variables and parameter $a=8k$. It covers acceptance by at most $(2S)^{O(k^2)}$ terms. Each is a conjunction of at most $8k^2$ factors, each supported on at most $\lceil n/(4k)\rceil\le n/(2k)$ variables, with each variable in at most $k$ supports in that term. The following coloring is the one in the proof of their Theorem 6. At most $8k^2(n/(4k))^2=n^2/2$ cross pairs lie together in a support. Color supports independently red or blue with equal probability. Each remaining pair has probability at least $4^{-k}$ that its $X$ variable occurs only in red supports and its $Y$ variable only in blue ones. Thus for some coloring the sets $A,B$ of such variables have product of sizes at least $n^2 4^{-k}/2$. Both have size at least $\alpha n$. After fixing any assignment outside $A\cup B$ the term is a Cartesian product in the two groups. This remains true after further restrictions.

Greedily take edges between $A,B$, after each choice removing the radius-two neighborhoods in $G$ of both endpoints from consideration. Until one side has fallen below $\alpha n/2$ another edge is available. Each step removes at most $2(1+\Delta^2)$ vertices, so the matching $M$ obtained has size $\Omega(\alpha n/\Delta^2)$. Endpoints of different chosen edges have graph distance at least three.

Sample an independent set $J$ with probability proportional to $\lambda^{|J|}$ for $\lambda=1/\Delta$. This single measure does not depend on the term. Condition on all vertices except the endpoints of $M$. An edge is unblocked when none of its exterior neighbors belongs to $J$. On each unblocked edge the three assignments $00,10,01$ have weights $1,\lambda,\lambda$ and the edges are conditionally independent. Because the term is a rectangle contained in $I_G$, on each such edge at least one endpoint is always zero in that rectangle. Otherwise combining an accepted left assignment and an accepted right assignment gives a forbidden edge. If there are $U$ unblocked edges, the conditional probability of the term is at most $r^U$ for
$$
 r=\frac{1+\lambda}{1+2\lambda}.
$$

The exterior neighbor sets of the matched edges are disjoint. Given any feasible assignment outside one such set, its all-zero assignment has conditional probability at least $(1+\lambda)^{-2\Delta}\ge e^{-2}$, since its unnormalized weight is one and even unrestricted choices have total weight at most $(1+\lambda)^{2\Delta}$. The other unblocked indicators are measurable outside that set. Iterating conditional expectation, without assuming independence of the indicators, gives
$$
 \mathbb E[r^U]\le (1-e^{-2}(1-r))^{|M|}
 \le \exp(-\Omega(\alpha n/\Delta^3)).
$$
The terms cover every independent set, proving (1).

For an existence bound take $\Delta=\lceil12/\alpha^2\rceil$ independent uniform perfect matchings and discard duplicates. For any two prescribed sets of the required sizes a matching misses their product with probability at most $\exp(-\alpha^2 n/4)$ by sampling without replacement. The union bound over at most $4^n$ pairs gives a suitable graph. Thus $\log(2S)=\Omega(n/(k^2 4^{7k}))$ with at most $n\Delta$ clauses.


## 2. A single language for all read bounds

Use symbols $0,1,\#$ coded by $00,01,10$ respectively. A word must decode as $p\#w$ with $p,w$ binary. It belongs to $L$ if two ones of $w$ have positive distance $l$ and the $l$-th bit of $p$ from the right is one. The counter guesses a one of $p$ and increments on that symbol and the rest of $p$. In $w$ it skips to a guessed one, then decrements on every subsequent symbol through the second guessed one inclusive. It reads the rest passively. This recognizes $L$ by a single increasing phase and a single decreasing phase, with no intermediate zero tests. The control checks the binary code and delimiter. Polynomially many constant-depth tests for the delimiter and witness positions give logspace-uniform $\mathrm{AC}^0$ circuits.

For an immediate application of Section 1, place $x_i$ at position $i$ and $y_j$ at $3n^2+jn$ in a zero-filled data string of length $4n^2$, for $1\le i,j\le n$. Cross distances are distinct, exceed $n^2$ and cannot occur within a side. Mark precisely the edge distances in a prefix of length $4n^2$. The resulting restriction of $L$ computes $\neg I_G$, with each free variable occupying a single binary bit. This transfers the preceding existence bound without requiring a uniform graph constructor.

We now shorten the encoding. Use the cyclic group of order $n$ and choose
$$
 D=\left\lceil256\alpha^{-2}\log(4n)\right\rceil
$$
independent uniform shifts $s_1,\ldots,s_D$, with natural logarithm. For every nontrivial character $\chi$, the real and imaginary parts of $\chi(s_i)$ are centered in $[-1,1]$. The probability that the sum of either specified part has absolute value greater than $\alpha D/8$ is at most $2\exp(-\alpha^2D/128)$. Indeed convexity bounds the moment generating function of one centered summand by $\cosh t\le e^{t^2/2}$ and exponential Markov bounds give the estimate. A union bound yields shifts with
$$
 \left|\sum_i\chi(s_i)\right|\le\alpha D/4
$$
for all nontrivial characters.

Use edges $j-i\equiv s_h\pmod n$. The operator summing translates has the characters as an orthogonal eigenbasis and norm at most $\alpha D/4$ on mean-zero vectors. Subtracting means from the two indicator vectors and applying Cauchy–Schwarz shows that the number of edges between $A,B$, counted with multiplicity, is at least
$$
 D|A||B|/n-(\alpha D/4)\sqrt{|A||B|}.
$$
This is positive at the required sizes. Removing duplicates gives the hypothesis of (1) with $\Delta=D$.

Take prefix and data lengths both $4n$, placing $x_i$ at $i$ and $y_j$ at $3n+j$ for $1\le i,j\le n$. For each shift $0\le s<n$ mark distances $3n+s$ and $3n+s-n$. These exceed all within-side distances, and a cross distance is marked exactly for an edge. The encoded input has $N=16n+2$ bits. As before, restriction gives $I_G$ for the complement of $L$. By (1) its nondeterministic syntactic read-$k$ size satisfies
$$
 \log(2S)=\Omega\!\left(\frac{N}{k^2 4^{7k}\log^3 N}\right).
$$
At $k=\lfloor(\log_2 N)/100\rfloor$ this is $\Omega(N^{4/5})$ for all sufficiently large displayed lengths. Deterministic programs may exchange their terminal labels, proving the bound for $L$ itself. This last inference does not assume nondeterministic closure under complement.

Since PB-OCL is contained in OCL and OCL in CFL, this gives all the asserted forward noncontainments. In the other direction the unary squares, viewed as a binary language rejecting every word containing a one, have linear-size ordered decision diagrams by length. They are not context-free. For a sufficiently large square the context-free pumping lemma would insert between one and the pumping length many zeros, less than the gap to the next square.

## 3. Full exponential bounds for fixed repetition

Fix $k$. Use the [Bourgain–Yehudayoff monotone expanders](https://arxiv.org/pdf/1108.2555#page=2), also stated as [Theorem 1 in Layouts of Expander Graphs](https://arxiv.org/pdf/1501.05020#page=2). On two ordered sets of size $n$ for unbounded $n$, constantly many increasing partial matchings together send any set of size at most $n/2$ to a neighborhood at least $1+c$ times as large for some fixed $c>0$.

Identify the orders with $[n]$, add inverse partial maps and the identity, and choose $t$ with $(1+c)^t\alpha/2>1/2$. The union of images under all length-$t$ compositions of this list sends any set of size at least $\alpha n/2$ to more than half the points. Identity preserves growth once that threshold is crossed. Two such images meet. Reversing one path shows that all length-$2t$ compositions together have an edge between every pair of the required sets. Each composition is an increasing partial matching, and the number $m$ of compositions depends only on $k$ and the given expander constants. Thus (1) applies with $\Delta=m$.

Take a word of two lists separated by a delimiter. Each record contains one bit and an $m$-bit mask. Use fixed-length binary blocks with a separate delimiter flag. Guess one mask coordinate. Count records marked there on the left through a chosen marked one-bit record inclusive. Decrement on marked right records through a chosen marked one-bit record inclusive, ignoring the rest of each list after its choice. Require zero at the end. This defines a fixed PB-OCL language, since all record fields fit in finite control. Hardwire the left and right masks to the domains and ranges of the corresponding matchings. Within each coordinate equal ranks match precisely the endpoints joined by that increasing partial map. With only the $2n$ record bits free we obtain $\neg I_G$. The word length is $O_k(n)$, proving the full exponential bound. No validation of the hardwired graph by the automaton is required.


## 4. Logarithmic repetition with linearly many clauses

The matching construction also yields monotone 2-CNFs on $N$ variables with $O(N)$ clauses, all variables relevant, requiring nondeterministic syntactic read-$\lfloor(\log_2 N)/100\rfloor$ size at least $\exp(\Omega(N^{4/5}))$. Indeed take $k$ equal to this read bound and $n=\lfloor N^{24/25}/100\rfloor$. The matching degree parameter is $O(4^{2k})=O(N^{1/25})$. Thus $2n$ core variables use at most $O(N)$ clauses. Use disjoint positive binary clauses pairing the remaining variables, with one extra overlapping pair for odd remainder. All core variables occur since the graph contains a perfect matching, and each variable is relevant by setting one neighbor to zero and all others apart from the tested variable to one. Fixing the added variables to one recovers the core. The exponent from (1) is at least of order $N^{24/25-14/100}/\log^2 N$, which suffices.

One can also obtain an explicit polynomial-time constructible family with this clause count and exponent. Use the cyclic construction instead, taking $n=\lfloor N^{19/20}/100\rfloor$, so $nD=O(N^{99/100}\log N)$. The exponent is now of order at least $N^{81/100}/\log^5 N$. To choose shifts deterministically, for each nontrivial character, real or imaginary part, and sign, write $X(s)$ for that signed part. Choose a rational $t=\alpha/8$ and use the potential
$$
 \sum_X \exp\left(t\sum_{i\le j}X(s_i)+(D-j)t^2/2-tD\alpha/8\right)
$$
after $j$ shifts. Here take the integer $D=\lceil256\alpha^{-2}\lceil\log_2(4n)\rceil\rceil$ in place of the earlier value. The initial potential is at most $4n\exp(-D\alpha^2/128)\le1/4$. The average over a uniform next shift is at most the current value by the same moment estimate. Evaluate each candidate potential to additive error $1/(8D)$ and minimize the approximations. The increase per step is at most $1/(4D)$, leaving final potential below one. Hence no signed sum reaches $D\alpha/8$. These approximations cost polynomial time in $N$. Reduce angles to a bounded interval using integer residues. Approximate $\pi$ by the arctangent series in Machin's formula and the trigonometric functions by Taylor expansion. All exponents have absolute value $O(D)$, so polynomially many guard bits suffice by the mean value theorem, and Taylor expansion of the exponential to polynomial degree suffices by the factorial remainder bound. The added clauses are as above. This is a construction by proof, independent of any sampled graph.

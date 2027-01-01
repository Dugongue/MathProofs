# Symmetric circuits for rectangular matching polynomials

For $1\le k\le n\le m$, let $P_{n,m,k}$ sum the products of entries over all $k$-edge matchings in an $n$ by $m$ matrix. Use arithmetic circuits over the rationals with independent row and column symmetry. Write $S$ for minimum size including inputs and $O$ for minimum largest gate orbit in rigid circuits.

**Theorem.** Uniformly over these parameters,

$$
\log(1+O),\ \log(1+S)
\quad\text{are both}\quad
\Theta\big(\log(n+m)+k\log(en/k)\big).
$$

Counting width on rationally weighted matrices is $\Theta(k)$, counting pebble pairs. This width estimate also holds on binary matrices for all $k$. The constants are absolute.

## Upper bounds

For each $k$-set $A$ of rows take

$$
\sum_{B\subseteq A}(-1)^{k-|B|}
[z^k]\prod_{j=1}^m\left(1+z\sum_{i\in B}X_{ij}\right).
$$

A term uses $k$ distinct columns. Inclusion-exclusion requires every row in $A$ to occur, so each occurs once. Sum over $A$ to get $P_{n,m,k}$. Interpolate at $m+1$ distinct rational values. The symmetric circuit has size at most $\binom nk 2^k(n+m)^{O(1)}$. Passing to formal expressions gives rigidity without increasing size. For width, match ordered choices of $k$ distinct rows by successive bijections in the counting game. With one further pebble pair Duplicator matches columns preserving all entries on those rows. Thus the contribution of each ordered choice is preserved, and the choices correspond bijectively by the bijection at each prefix. Divide by $k!$ to recover the polynomial.

## Binary witnesses throughout the range

A short proof of the width lower bound uses the perfect matching construction recalled by [Dawar and Wilsenach, §6](https://arxiv.org/pdf/2107.10986#page=25). For each positive integer $b$ it gives two balanced bipartite graphs with $s\le Cb$ vertices per side, indistinguishable with $b$ pebble pairs respecting the sides, whose perfect matching counts differ by a power of two. Take $b=\lfloor k/C\rfloor$ for large $k$. Add $k-s$ disjoint edges to each graph, then isolates to reach the required dimensions. Play identically on the added vertices. Every matching of size $k$ uses every added edge and a perfect matching of the original graph. Thus the binary inputs have different values, even in any characteristic other than two. The size lower bound below consequently holds in these characteristics even for evaluation on binary inputs. The interpolation upper bound is stated over the rationals.

## A direct coefficient proof for rational weights

We include a separate proof that exhibits a distinguishing coefficient in the same parity construction used for the neighborhood criterion.

Use [the bipartite base and parity fibers of §4](Neighborhoods.md), with $t=\lfloor k/2^{68}\rfloor$ vertices per side in the base and $k$ sufficiently large. Write $E$ for its edge set, $l=|E|$, $d_v$ for the degrees and $\epsilon_v$ for the prescribed parities. Recall that $2\le d_v\le66$ and a fiber consists of all bit strings on the edges incident at $v$ with sum $\epsilon_v$ modulo two. If $R,C$ count the row and column fiber elements respectively, then

$$
l\le66t,\quad R,C\le 2^{65}t,\quad l\le \min(R,C),
$$

using $d\le2^{d-1}$. Compare all-even parities with a single odd parity.

Between the two fibers of each edge $a$, assign weight $x_a$ to pairs agreeing on that edge. All other fiber-to-fiber entries are zero. Extend to $k$ active rows and $k$ active columns by adding dummy vertices. Every active cell with a dummy endpoint has weight one. All entries outside this square are zero. The cited game strategy fixes each extra vertex and still wins with $\lfloor t/8\rfloor$ pebble pairs under every common specialization.

Consider the coefficient of $\prod_{a\in E}x_a$. A contributing matching covers the active square and uses one agreeing pair for each base edge, with no fiber element repeated. Every such selection has the same positive number of completions. Match the $R-l$ unused row elements to distinct dummy columns and the $C-l$ unused column elements to distinct dummy rows. The remaining $k-R-C+l\ge0$ dummy vertices on each side may be matched arbitrarily.

Assign the common bit $b_a$ on each base edge. At a vertex of degree $d$ choose $d$ distinct strings of parity $\epsilon$, indexed by the incident edges, each string having the required bit at its own coordinate. Their number has the form

$$
A_d+B_d(-1)^{\epsilon+\sum b_a},
\qquad B_d=\tfrac12(-1)^{d-1}(d-1)!\ne0,
$$

where the sum is over incident edges. Indeed, apply partition lattice inversion to enforce distinctness. In a block of $h<d$ equal strings there are $2^{d-h-1}$ choices independent of the bits and parity. The partition with a single block has Möbius weight $(-1)^{d-1}(d-1)!$ and contributes this weight times the indicator of the parity equation. This proves the formula.

Multiply over vertices and sum over all bit assignments. In the expansion, choosing the signed term on a vertex subset with a crossing edge makes the sum zero by flipping that edge bit. The base is connected, so only the empty and full subsets survive. The result before the completion factor is

$$
2^l\left(\prod_v A_{d_v}+(-1)^{\sum_v\epsilon_v}\prod_v B_{d_v}\right).
$$

This distinguishes the two parity choices. The polynomials differ at some common rational specialization, which gives the width lower bound for large $k$.

For $2k\le n$, replace the dummy construction by $k-l$ disjoint edges outside the fibers, each with its own indeterminate. All remaining cells are zero. The coefficient using all $k$ indeterminates once differs by the same argument, with no completion factor. The alternating sum over all zero-one choices of the $k$ indeterminates extracts exactly this coefficient. Indeed a surviving monomial must use every indeterminate, and its degree is $k$. Some binary specialization therefore distinguishes the inputs. For bounded $k$ nonconstancy gives the required constant lower bound.

## Gate orbits and rectangular families

Set $r=1+\min(\lfloor t/32\rfloor,\lfloor b/4\rfloor)$ for large $k$, with $b$ from the binary construction. If every gate orbit were smaller than $\binom nr$, the [support and game arguments in §§1–2](SymmetricCircuits.md) would give supports of at most $r-1$ rows and $r-1$ columns. Indeed $n\ge4r$ and $\binom mr\ge\binom nr$. Then $4(r-1)\le\min(\lfloor t/8\rfloor,b)$ pebble pairs would suffice, contradicting the distinguishing specialization. Thus the largest orbit has size at least $\binom nr\ge(n/r)^r$, and $r$ is between a fixed positive multiple of $k$ and $k/4$. Every input variable is essential, giving also an orbit of size $nm$ and covering bounded $k$. Passing to formal expressions gives the size lower bound even without rigidity. Together with $\binom nk\le(en/k)^k$ this proves the theorem.

Thus polynomial size in $n+m$ is equivalent to $k\log(en/k)=O(\log(n+m))$. Bounded width is equivalent to bounded $k$. These criteria coincide when $m$ is polynomially bounded in $n$, by monotonicity of $k\log(en/k)$ up to $n$.

For clarity about the quantifiers in [Dawar, Pago and Seppelt, Lemma 2.4](https://arxiv.org/pdf/2502.06740#page=8) and [Theorem 7.8](https://arxiv.org/pdf/2502.06740#page=41), consider the reading with two independently varying indices and size measured in $n+m$. Use the matching of size $\lfloor\sqrt n\rfloor$ when $m\ge 2^n$ and the empty pattern otherwise, now allowing either ordering of the indices. The patterns before padding satisfy the sublinear hypothesis. For fixed positive $\nu,\mu$ the nonempty pattern at $(\nu n,\mu m)$ has size $O(\sqrt{\nu n})$ and requires $m\ge 2^{\nu n}/\mu$, so its size is eventually at most $\min(n,m)$. The family has polynomial-size symmetric circuits, but unbounded vertex cover number and unbounded counting width even on binary inputs. Hence the polynomial-size implication to bounded width cannot hold with this unrestricted reading. The example does not apply when part sizes are polynomially related.

## Uniform bound for the ordinary matching polynomial

As an application to [Grochow and Urisman, Question 1.11](https://arxiv.org/pdf/2606.26244v2#page=11), let $H$ consist of $k$ disjoint edges on a host of $N\ge2k$ vertices. Now symmetry is by one symmetric group. The logarithm of one plus the minimum symmetric circuit size for $S_{H,N}$ is

$$
\Theta(k\log(eN/k)).
$$

Indeed, zero out all edges within either side of a fixed partition into $\lfloor N/2\rfloor$ and $\lceil N/2\rceil$ vertices. This preserves the independent row and column action and gives the rectangular polynomial, proving the lower bound. For an upper bound, use

$$
\frac{1}{k!}
\sum_{\substack{A\subseteq[N]\\|A|=2k}}
\sum_{B\subseteq A}(-1)^{2k-|B|}
\left(\sum_{\{i,j\}\subseteq B}X_{\{i,j\}}\right)^k.
$$

The inner sum retains exactly the ordered edge lists covering $A$. Since there are $k$ edges they form a matching. The circuit has size at most $\binom{N}{2k}2^{2k}N^{O(1)}$ and is symmetric. The constants in this estimate of the logarithm are independent of the pattern size, complementing the [fixed-pattern bound](SymmetricCircuits.md).

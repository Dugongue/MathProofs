# Two positive weights suffice for a sharp monotone approximation tradeoff

## 1. Main result

Let $r\ge2$ be fixed. On a simple $r$-uniform hypergraph with $rn$ vertices and edge variables $x_e$, let
$$
P(x)=\sum_M a_M\prod_{e\in M} x_e,\qquad a_M\ge0,\quad P(\mathbf1)>0,
$$
where the sum is over matchings of size at least $n/2$. Suppose that for a constant $A$ every matching has normalized weight
$$
\frac{a_M}{P(\mathbf1)}\le e^{An} n^{-(r-1)n}. \tag{1}
$$
For instance, the permanent of an $n$ by $n$ matrix satisfies this bound because $n!\ge(n/e)^n$. No symmetry of the coefficients is required.

**Theorem.** Fix $B_0>1$. For $1<B\le B_0$ put $q=1-1/B$. There are constants $c,C>0$ depending only on $r,A,B_0$ such that, whenever $nq^2\ge C$, every size-$s$ circuit of binary addition and multiplication with nonnegative real constants satisfying
$$
K^{-1}P(x)\le F(x)\le KP(x)
\qquad(x\in\{1,B\}^{E}),\qquad K\ge1,
$$
obeys
$$
\boxed{\log K\ge c n q^2\qquad\text{or}\qquad \log(s+1)\ge c n q.} \tag{2}
$$
Size includes inputs. There is no degree bound, homogeneity requirement, restriction on repeated variables or accuracy requirement between the two levels. In the lower comparison it even suffices to have $\mathbb E F\ge \mathbb E P/K$ under independent fair choices of input levels. All logarithms are natural.

The two quantities in (2) come from different events. Two independent pieces that often use different edges at a common vertex incur collisions at scale $q^2$. Concentrating most marks on a small fraction of the edge set is penalized at scale $q$. The challenge is to pass from circuits with shared gates and arbitrary powers to a product distribution exposing one of these events.

## 2. Marked edges and correlated inputs

Write $x_e=1+(B-1)z_e$ with $z_e\in\{0,1\}$. In the unfolded circuit, choose one branch at each addition occurrence and both at each multiplication. At a variable occurrence choose either one or the increment $(B-1)z_e$. Each resulting term has weight $w$ given by its constants and increment coefficients. Its value at the high set $H=\{e:z_e=1\}$ is
$$
w\,\mathbf1_{\{S\subseteq H\}},
$$
where $S$ is the **set** of edges on which an increment was chosen at least once. This uses idempotence on the two-point domain, regardless of the exponent.

Let $Z=\mathbb E F$ under fair independent bits. Sample a term with probability $w2^{-|S|}/Z$. Force every bit in $S$ high and toss independent fair bits elsewhere. Equivalently, the anchor $H$ has density $F_H/Z$ relative to fair bits, where $F_H$ denotes evaluation at $H$. Given the anchor, sample a term proportionally to its contribution there. At a sum gate choose the child with probability proportional to its value. At a product sample both children independently, including independent draws at different occurrences of the same gate. At a high variable mark its edge with probability $q$ and at a low variable never mark it. Product sets combine by union. Zero-mass branches may be discarded.

For a set $S$ let
$$
D(S)=\sum_v(\deg_S(v)-1)_+.
$$
This excess counts distinct conflicting edges. Repeated marks of a single edge are harmless. We claim that
$$
\mathbb E 2^{D(S)/r^2}\le K^2. \tag{3}
$$
Assign each edge independently and uniformly to one of its vertices. For fixed assignments give all edges assigned to one vertex the same fair bit, independently across vertices. A target matching sees independent bits, so the target expectation is unchanged. For a term with set $S$ the ratio of its new expectation to its old one is $2^{D'}$, where $D'$ sums the excesses of the numbers of marked edges assigned to each vertex. Thus $\mathbb E 2^{D'}\le K^2$ for each assignment, under the original term law. At a vertex with $k\ge1$ marked edges designate one of them. Each of the other $k-1$ edges contributes to a lower bound on the assigned excess if both it and the designated edge are assigned there. The probability is $1/r^2$. Consequently $\mathbb E[D'\mid S]\ge D(S)/r^2$. Jensen proves (3).

## 3. Fixing the anchor and suppressing sparse sets

There is a constant $\eta>0$ such that for every set $L$ of at most $\eta n^r$ edges,
$$
\Pr_M\{|M\cap L|\ge n/8\}\le e^{-(2+\log B_0)n}, \tag{4}
$$
under the normalized target coefficients. To prove it let $j=\lceil n/8\rceil$. Choose $j$ edges from $L$, at most $\binom{\lfloor\eta n^r\rfloor}{j}\le(8e\eta n^{r-1})^j$ choices. For a compatible choice record the uncovered vertices in at most $2^{rn}$ ways. After discarding those vertices and the chosen edges' endpoints, repeatedly take the first remaining vertex and record the other $r-1$ vertices of its matching edge. There are at most $(rn)^{(r-1)(n-j)}$ choices. Multiply by (1) and take $\eta$ sufficiently small. All constants are independent of $q$.

Write $\mu=\mathbb E P$. With $\ell=\log B$,
$$
\mu/P(\mathbf1)\ge ((1+B)/2)^{n/2}\ge e^{n\ell/4}.
$$
By the anchor density and $Z\ge\mu/K$, the probability of $F_H<\mu/(4K)$ is at most $1/4$. By (3) we may fix one anchor with
$$
F_H\ge\mu/(4K),\qquad
\mathbb E_H e^{tD(S)}\le4K^2,\qquad t=(\log2)/r^2. \tag{5}
$$
Hereafter $\mathbb E_H$ is term sampling at this fixed anchor.

For each $L$ as in (4), retain the high bits inside $L$ and independently retain each high bit outside $L$ with probability $u=1/(64B_0)$. Turn all other bits low. A sampled term survives with probability $u^{|S\setminus L|}$. The expected target value is bounded by
$$
P(\mathbf1)(1+u(B-1))^n\bigl(B^{n/8}+B^n e^{-(2+\log B_0)n}\bigr)
\le 2 P(\mathbf1)e^{9n\ell/64}.
$$
Indeed $B-1\le B_0\ell$ and the target is multilinear. Using only the pointwise upper comparison and (5) gives
$$
\mathbb E_H u^{|S\setminus L|}\le 8K^2 e^{-7nq/64}. \tag{6}
$$
This holds simultaneously for all such $L$, including sets chosen from the circuit after fixing the anchor.

## 4. Gate laws and the stopping rule

A gate law is the distribution of a random set obtained at a gate at the fixed anchor. Leaves emit an empty set or a singleton, sums mix their child laws with fixed probabilities, and products take unions of independent samples. We also use circuits of such laws directly, with arbitrary mixture probabilities.

Choose a small constant $0<\alpha<1$ and put $J=\lceil 3r/\alpha\rceil+2$. Take $\alpha$ so small that
$$
2J\alpha^r\le\eta/2.
$$
This is possible since $r\ge2$. Put $p=\kappa q$ with $0<\kappa<1$ to be fixed. For a random set $Y$ call a vertex active when, **after excluding any one incident edge**, the probability of some remaining incident edge in $Y$ is at least $p$. Isolated vertices are inactive. A law is broad if it has at least $\alpha n$ active vertices and narrow otherwise.

A narrow law has a set of at most $(\alpha n)^r+rn$ preferred edges. Take all edges within its active vertices and one exceptional incident edge at each nonisolated inactive vertex, chosen to leave probability less than $p$. For a draw from this law the expected number of inactive vertices witnessing a nonexceptional incidence is at most $rnp$. We count vertices here, not occurrences.

Suppose a circuit's root law is broad. Traverse one path in a sampled expansion, starting at the root.

* At a mixture, follow the sampled child if broad. Otherwise stop at the current gate and output its sampled narrow child as a factor.
* At a product with a broad child, follow one broad child by a fixed rule. At a product with two narrow children stop and output both as factors.

No leaf is broad, since a leaf can mark at most one specified edge and that edge may be excluded. The rest of the sampled expansion defines the context, namely the union of all siblings taken along the descent at product gates.

For every reachable broad gate $g$ let $R_g$ be the event of reaching it, and $T_g$ the event of stopping there. When stopping at a mixture distinguish the selected narrow child in the terminal record. The following three facts will be used.

1. Conditional on $R_g$, the context and the ordinary law at $g$ are independent. Conditional on a terminal record at $g$, the context has that **same** law and is independent of the one or two narrow factors. The latter are independent of one another.
2. For each specified $g$ the conditional context law is represented by a circuit of size at most $C_1(s'+1)$ if the current circuit has size $s'$, with an absolute $C_1$.
3. Writing $h_g=\Pr(T_g\mid R_g)$, the sum $W$ of $h_g$ over gates visited on the sampled path satisfies $\mathbb E W=1$ and $\mathbb E W^2\le2$.

For the first fact, reaching a specified occurrence only fixes earlier mixture choices and a deterministic descent at product gates. It imposes no condition on the sample below the occurrence. Mixing over paths that reach the same gate preserves independence because the internal law does not depend on the path. The stopping choice there uses only that internal draw. A path in a directed acyclic circuit visits each gate at most once.

For the second fact propagate reach probabilities from the root along the descent edges. Start its context at the empty set. Passing through a product adds an independent copy of the sibling law by union. Passing through a mixture leaves the context unchanged. At each merge mix the incoming context laws proportionally to their reach flows. The original circuit supplies all sibling laws. One additional operation per product passage and a linear number of binary mixtures over incoming edges suffice. This construction uses only laws and does not require probabilities to be computable efficiently.

For the third fact $\sum_g\Pr(R_g)h_g=1$. Let $W_{<g}$ be the accumulated sum strictly before reaching $g$. Conditional on the past at $g$, stopping has probability $h_g$. Thus
$$
\mathbb E\sum_{g\ {\rm visited}}h_g W_{<g}
=\mathbb E W_{<{\rm stop}}
=1-\mathbb E\sum_{g\ {\rm visited}}h_g^2.
$$
Expanding the square proves the claim. This bound controls the bias incurred when a rare terminal choice is replaced by its full gate law.

## 5. Extracting a product with controlled collisions

We give the conditioning details because terminal records are selected adaptively. Maintain a residual circuit law $Y$ and two separate lists of independent factors, each list independent of $Y$.

* The first list consists of the narrow factors already extracted. Their union with $Y$ has the original output law conditioned on the selected records. Let $w$ be the product of the successive record probabilities. More precisely, the original law is a mixture containing this union law with weight $w$. Replacing the residual by any equivalent law circuit permits fresh auxiliary randomness. The mixture assertion follows by substituting the new conditional laws in the old mixture and does not require individual records to be recoverable from the output set.
* The second list has one **full broad gate law** for each selected record. It is an auxiliary list used only to bound the number of extractions. It has its own independent draws and the same residual law.

Write $D_1,D_2$ for the excesses of the two unions. Initially both lists are empty, $w=1$, and by (5)
$$
\mathbb E e^{tD_1}+\mathbb E e^{tD_2}\le 8K^2.
$$
Suppose the sum is at most $M$ with exponent $t'>0$ in place of $t$. If $Y$ is narrow, append it to the first list and finish. Otherwise apply the preceding traversal to $Y$.

For a terminal record at $g$, keep its one or two narrow children in the first list, append the full law at $g$ to the second list, and make the conditional context the new residual. By fact 1, the first new union has the old law conditioned on the record. The second has its old law conditioned just on $R_g$. In particular all the product independence statements hold for the next stage. The auxiliary union is never claimed to be the actual output conditioned on stopping.

Average the new exponential moments with exponent $t'/2$ over terminal records with their natural probabilities. For the first list the result is at most $\sqrt M$ by conditioning and Cauchy–Schwarz. For the second the result is
$$
\sum_g \Pr(R_g)h_g\,\mathbb E[e^{t'D_2/2}\mid R_g]
=\mathbb E[W e^{t'D_2/2}]\le\sqrt{2M}.
$$
Thus some record has probability at least $1/(4(s'+1))$ and new moment sum at most $12\sqrt M$. Indeed there are at most $2s'$ records, the smaller probabilities total at most $1/2$, and the fraction exceeding the moment bound is at most $1/4$. Fix such a record.

Through at most $J$ iterations the circuit sizes remain at most $C_J(s+1)$ for a fixed constant $C_J$ by fact 2. The moment recursion and Jensen give
$$
\mathbb E D_i\le C_2(1+\log K),\quad i=1,2,\qquad
w\ge [4(C_J+1)(s+1)]^{-J} \tag{7}
$$
with $C_2$ depending only on the fixed parameters. For instance the exponent is at least $t/2^J$, and the logarithm of the moment bound is at most $\log(8K^2)+2\log12$.

We now show that $J$ broad records cannot be extracted when $\log K\le c_0 nq^2$ with $c_0$ small enough and $nq^2$ large enough. Otherwise the total number of active vertex memberships of the auxiliary factors is at least $J\alpha n>3rn$. Some pair of these factors has at least $rn/\binom J2$ common active vertices, by summing pairwise intersections. At each such vertex the first factor hits with probability at least $p$. Given a hit choose an incident edge it uses. By independence and activity, the second factor uses a different edge with probability at least $p$. This gives
$$
\mathbb E D_2\ge rn p^2/\binom J2.
$$
This contradicts (7) for the stated choices, since $p=\kappa q$. The process must therefore terminate with at most $2J+1$ narrow factors in the first list.

## 6. Completing the proof

There are actually at most $2(J-1)+1$ narrow factors, since the $J$th record was excluded. Let $L$ be the union of their preferred edges. Then
$$
|L|\le 2J((\alpha n)^r+rn)\le\eta n^r
$$
for all sufficiently large $n$. Let $S_*$ be the union sampled from this first list. Every edge outside $L$ has an endpoint witnessing a nonexceptional incidence in some factor. Assign each such edge to one such endpoint. The number assigned beyond the first at a given point is bounded by its excess in the union, even when several factors use the same edge. Consequently
$$
\mathbb E|S_*\setminus L|\le 2Jrnp+C_2(1+\log K).
$$
By positivity, Jensen, and (6),
$$
w\exp\bigl(-\log(1/u)[2Jrn\kappa q+C_2(1+\log K)]\bigr)
\le 8K^2e^{-7nq/64}.
$$
First choose $\kappa$ so that $2Jr\kappa\log(1/u)<1/64$. Then choose $c_0$ sufficiently small for the auxiliary collision contradiction and for $(2+C_2\log(1/u))c_0<1/64$. Finally increase the threshold on $nq^2$ to absorb fixed constants. Under $\log K\le c_0nq^2$ the last display gives $w\le e^{-nq/32}$. Combining with (7) gives $\log(s+1)\ge c_3 nq$ for some fixed $c_3>0$ after one more increase of the threshold. Taking the smaller constant in the two alternatives proves (2).

## Context

Exact semiring lower bounds include [Jerrum and Snir, *Some Exact Complexity Results for Straight-Line Computations over Semirings*](https://snir.cs.illinois.edu/listed/J7.pdf). On two positive levels a linear function of one variable can agree with a positive constant plus a positive multiple of an arbitrarily high power, so exact support restrictions do not follow from the tests. The proof above works entirely with marked sets. It does not address Boolean perfect matching detection or unrestricted signed arithmetic.

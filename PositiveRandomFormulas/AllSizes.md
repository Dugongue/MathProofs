# One random circuit for every matching size

Let $P_k(x)$ be the sum of edge products over $k$-matchings in the complete bipartite graph on $n+n$ vertices or the complete graph on $2n$ vertices. All weights lie in $[1,B]$, with $B$ fixed. Put $P_0=1$.

**Theorem 2.** A distribution of polynomial-size nonnegative arithmetic circuits, chosen independently of the input, has outputs $Z_0,\ldots,Z_n$ satisfying
$$
\mathbb E Z_k=P_k,\qquad \mathbb E Z_k^2\le 2P_k^2
$$
for all $k$ at every fixed input in the box. Each output is homogeneous of degree $k$ and syntactically multilinear in the edge variables. By independent averaging, simultaneous relative error $\epsilon$ at a fixed input with probability at least $1-\delta$ costs only $O((n+1)/(\epsilon^2\delta))$ repetitions. The same successful draw then approximates the monomer–dimer polynomial $\sum_k P_k z^k$ at **all** $z\ge0$.

This is a coefficientwise extension of [the balanced split](RandomFormulas.md). Substituting several numerical values of $z$ and interpolating could require subtraction. Here every coefficient is computed directly with nonnegative operations.

## 1. Marking a perfect matching

Give every edge the formal weight $1+zx_e$ in the perfect matching polynomial. Write $Q_k$ for the coefficient of $z^k$. Then
$$
Q_k=c_{n-k}P_k,\qquad
c_j=\begin{cases}j!&\text{bipartite},\\ (2j-1)!!&\text{ordinary},\end{cases}
\qquad c_0=1.
$$
Indeed every chosen $k$-matching has exactly $c_{n-k}$ extensions. A term of $Q_k$ consists of a perfect matching with exactly $k$ of its edges marked, weighted by the product on the marked edges. In particular $Q_k$ is positive on the box. A balanced split is compatible according to the **full** perfect matching, so the same compatibility probability $p$ works for every $k$.

Write $Q_{i,j}$ for the $j$th coefficient in block $i$, using zero for an out-of-range index. The one-step estimator
$$
Y_k=p^{-1}\sum_j Q_{1,j}Q_{2,k-j}
$$
is unbiased for $Q_k$. As in (1) of the split proof, its relative second moment is the expected number of compatible $a$-subsets of the first perfect matching divided by $p\binom na$. Now the two independent matchings are sampled with their marks under the coefficient law of $Q_k$.

## 2. Why the second-moment proof is uniform in $k$

Three properties are needed in the split proof. We verify each one.

**Exposure.** After revealing a uniform ordered list of pairs of the second perfect matching together with their marks, the remaining law is the corresponding marked law with the remaining mark count. The order of exposure is independent and all extensions have the same exposure probability. Transposing possible partners carries the edge marks along with the edges. It preserves the number marked, changes the weight by at most $B^2$, and is a bijection. Thus the conditional probability that the next edge closes a specified alternating path remains at most $B^2/j$ when $j$ pairs remain. The same proof works if the vertex chosen for the exposure is the uniform left vertex or uniform vertex used in the split proof.

**Freezing.** Freeze only marked edges, with conditional probability $1-1/x_e$ independently on them. Given the frozen edges $F$, each extension with $k-|F|$ further marks has joint weight proportional to $\prod_{e\in F}(x_e-1)$. Each perfect matching of the remaining vertices allows exactly $\binom{n-|F|}{k-|F|}$ choices of the remaining marks. The underlying completion is therefore uniform. Every edge has freezing probability at most $1-1/B$ conditional on the full marked matching. This gives the identical domination by a uniform initial segment of a random exposure order.

**Path lengths.** In the ordinary graph proof, conditional on the full marked matching the cuts are independent, with probabilities at least $1/B$. An unmarked edge is always cut. The full cycle-count estimate follows from the exposure bound just proved. Thus the argument controlling the sizes of the open paths and the exceptional probability applies with the same constants. It is the geometry of the frozen components that matters after forgetting the marks.

Consequently the estimate $\mathbb E Y_k^2\le D_B Q_k^2$ holds uniformly over $k$ and both models.

## 3. Recursion and simultaneous outputs

Use the random split recursion with arrays of coefficients. The order-one answer is $(1,x_e)$. For each repetition use independent recursive circuits for the two blocks. Convolve the resulting arrays and multiply by $1/p$. Average the arrays over $t_B=\lceil4D_B\rceil$ independent repetitions.

Each coefficient is unbiased by conditional independence. Coefficients within an array need not be independent. Conditional on the split, the $L^2$ norm of any product of one estimate from each child is at most twice the product of their means, by independence and the induction hypothesis. The triangle inequality for $L^2$ thus bounds the conditional norm of the entire convolution coefficient after scaling by $2Y_k$. Squaring and averaging gives at most $4D_B Q_k^2$. Averaging repetitions now yields the claimed second-moment bound. Divide outputs by the constants $c_{n-k}$ by multiplying by their reciprocals.

An order-$m$ convolution uses $O(m^2)$ gates for all coefficients, sharing the recursive output arrays. The recurrence $S(m)\le2t_B S(\lceil m/2\rceil)+O_B(m^2)$ with a constant base case gives polynomial size. At each multiplication of nonconstant data the input edge sets belong to different blocks. Finally use Chebyshev's inequality and a union bound on the $n+1$ outputs. Nonnegative coefficients make the conclusion simultaneous over activities. $\square$

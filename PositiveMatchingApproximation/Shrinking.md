# Optimal randomized size on polynomially shrinking boxes

Fix $K>1$ and $\epsilon>0$. For $0<h\le n^{-\epsilon}$ the minimum worst-case size of an input-independent randomized monotone arithmetic circuit achieving factor $K$ with probability at least $2/3$ at each input in $[e^{-h},e^h]^{n\times n}$ is
$$
\boxed{\Theta_{K,\epsilon}(1+n^2h^2+\log(1+d_*))}.
$$
Here $d_*=\max(0,n-(\log K)/h)$. Size counts input and constant gates. For $h\ge n^{-1/2}$ the upper bound uses unbiased homogeneous syntactically multilinear formulas of logarithmic depth. The quadratic term is necessary even for adaptive entry queries up to an additive constant. The logarithmic term uses monotonicity and binary gates. The result is for the full box.

We build on the earlier notes *Randomness and one division in positive arithmetic*, specifically the multiway split in *Near-quadratic random formulas on a smaller box* and the frozen matching argument in *Random monotone formulas for the permanent and hafnian*. We vary the branching number with the radius, count frozen cycles directly and give each child a variance budget determined by its parent. Constants below need only hold for sufficiently large $n$.

## A split with many children

Scale entries by a common constant into $[1,B]$, $B=e^{2h}$. This can be undone in the output scalar. At order $m$ split rows and columns independently into uniform ordered partitions of the same prescribed positive sizes $m_1,\ldots,m_b$. Multiply the corresponding subpermanents and scale by $Q=m!/\prod m_i!$. Call the result $Y$, and write $P$ for the parent permanent. A prescribed permutation respects the split with probability $1/Q$, so $\mathbb E Y=P$ as a polynomial.

For $2\le b\le1/h$ and small $h$ the second moment satisfies
$$
\mathbb E Y^2/P^2\le (1-(1-1/B)B^2)^{-(b-1)}=O(1). \tag{1}
$$
Indeed take independent permutations $\sigma,\tau$ with probabilities proportional to their products of weights. Expanding the square, the ratio equals the expected number of ordered partitions of the $m$ matched pairs of $\sigma$ into the prescribed sizes preserved by $\tau$. Given compatibility with $\sigma$, each of the $Q$ partitions is equiprobable and the second matching must also respect it.

Condition on $\sigma$ and identify its pairs as vertices, so $\tau$ becomes a directed cycle cover. Freeze each edge of $\tau$ independently given $\tau$ with probability $1-1/x_e$. Conditional on the frozen set $F$, the remaining bijection is uniform, since each extension has joint weight proportional to $\prod_{e\in F}(x_e-1)$. The frozen graph consists of $C$ cycles and some directed paths including isolated vertices. Each cycle must be assigned to one class, giving at most $b^C$ choices. With that assignment fixed, each allocation of the remaining $\ell$ paths to the classes meeting the required vertex totals is respected by the uniform completion with probability $\prod j_i!/\ell!$ where $j_i$ are its path counts. This equals the probability that a uniform ordering of the paths lists those classes consecutively in their prescribed order. These events are disjoint since the positive path sizes determine the cuts at the prescribed cumulative totals. Thus the conditional expected number is at most $b^C$, including when $\ell=0$.

For any $k$ specified edges forming a partial permutation, the probability that all are frozen is at most $\rho^k/(m)_k$ with $\rho=(1-1/B)B^2$ and falling factorial $(m)_k$. Indeed after conditioning on previous edges the remaining permutation still has the product-weight law. Swapping the images of two rows compares the probabilities of any two choices for the next row within factor $B^2$. Now expand $b^C$ by marking any subset of the closed cycles with weight $b-1$ per marked cycle. The marked cycles on $k$ chosen vertices form a permutation of them. Hence
$$
\mathbb E b^C\le\sum_{k=0}^m\binom mk\frac{\rho^k}{(m)_k}
\prod_{j=0}^{k-1}(b-1+j)
\le(1-\rho)^{-(b-1)}.
$$
The product follows by inserting each successive vertex into an existing cycle or making a new singleton cycle. This proves (1) since $\rho=O(h)$.

## Formula size

Suppose first that $nh^2\ge c_0$ for a positive constant $c_0$ to be chosen. Use leaf cutoff $m_0=\lceil h^{-2}\rceil$ and maximum branching $b_*=\lfloor h^{-1}\rfloor$. At order $m>m_0$ use $b=\min(b_*,\lceil m/m_0\rceil)$ balanced children with sizes differing by at most one. At a leaf use the order factorial times one uniform permutation product. Its relative second moment is at most $e^{8mh^2}=O(1)$ by the transposition estimate in [Gaussian](Gaussian.md).

At any node whose parent has branching $a$, average $\lceil D a\rceil$ independent repetitions, taking $a=1$ at the root. A repetition is the leaf sample or one random split with recursive independent child estimators. Choose $D$ larger than both the leaf bound and $e$ times the bound in (1). Induction gives unbiasedness and relative variance at most $1/a$. Indeed the $b$ child relative second moments multiply to at most $(1+1/b)^b\le e$ conditional on a split. Averaging gives the required variance reduction. A constant number of independent copies at the root gives the desired guarantee by Chebyshev.

Before repetitions, the balanced partition tree has depth $O_\epsilon(1)$ since full splits divide sizes by $b_*\ge n^\epsilon/2$ up to rounding, and a smaller split immediately reaches leaves. Along a root-to-leaf path the product of the branching numbers is $O_\epsilon(n/m_{\rm leaf})$ since each child has size at most twice the parent size divided by its branching number. Nonroot leaves have order $\Omega(m_0)$ by the branching rule. The number of replicated copies of a given leaf is at most $(D+1)^{O_\epsilon(1)}$ times that path product, including the repetitions at the leaf. Thus each original leaf costs $O_\epsilon(n)$ gates over all its copies. There are $O(1+nh^2)$ original leaves since their orders sum to $n$. Internal product and averaging costs are bounded by a constant times the expanded tree size by counting child links and repetitions. This gives $O_{\epsilon,c_0,K}(n^2 h^2)$ size. Balancing sums and products gives logarithmic depth, and each product combines disjoint subinstances. In fact the same argument gives $O_K(n^2h^2)\exp(O(1+\log n/\log(1/h)))$ for sufficiently small $h$ with $nh^2\ge c_0$.

## Below the critical scale

For $nh^2<c_0$ return $n!$ times a product of $n$ entries with repetitions. Put $u=\log K$ and $\mu$ equal to the average log entry. The uniform permutation exposure estimate gives
$$
0\le\log(\operatorname{per}(x)/n!)-n\mu\le2nh^2.
$$
Choose $c_0$ so that $2c_0<u/2$ and $c_0<1$. Take $l=\lceil C_K n^2h^2\rceil$ independent uniform entries. Decrease $c_0$ further so $l\le n$ for large $n$. Give them integer multiplicities summing to $n$ differing by at most one. The log product has mean $n\mu$ and variance at most $4n^2h^2/l$, so $C_K$ large enough makes its error at most $u/2$ with probability at least $2/3$. To implement the multiplicities write $n=dl+r$. Multiply the product of all samples raised to $d$ by the first $r$ samples. Repeated squaring costs $O(\log n)$ gates, within budget if $d_*\ge n/10$.

If $d_*=0$ use the constant $n!$. If $0<d_*<n/10$, choose one uniform entry $x_e$ and return $n! x_e^k$ with $k=\lceil d_*\rceil$. To see why this suffices put $L=\log(\operatorname{per}(x)/n!)$. At every point in the box its derivative in any log entry is the corresponding matching marginal, between $1/(B^2n)$ and $B^2/n$ by the two-column swap. Integrating from the upper endpoint gives
$$
nh-L\ge n\,\mathbb E_e(h-\log x_e)/B^2.
$$
Underestimation by more than $u$ in logs requires $k(h-\log x_e)>nh-L$ since $kh\ge nh-u$. Its probability is at most $k B^2/n$ by Markov, and zero if the gap vanishes. The lower endpoint similarly controls overestimation. Thus the total failure probability is below $1/3$ for large $n$ since $B\to1$. Repeated squaring now fits the stated budget.

## Lower bounds

On the two constant endpoint matrices some common draw succeeds on both since each has success probability at least $2/3$. If the computed polynomial has degree $d$, its ratio of upper to lower values is at most $e^{2hd}$ by nonnegativity. Thus $d\ge d_*$ and the degree doubling bound forces the logarithmic size term.

For the query term we give the radius dependence in the product-prior argument of *Near-quadratic random formulas on a smaller box*. Assume $nh$ is larger than a sufficiently large constant, since otherwise the size bound follows from counting the output. Use independent entries at the two endpoints with high-entry probability either $1/2$ or $1/2+D/(nh)$. Here $D$ is a large constant depending on $K$ and we assume $nh\ge4D$. Changing one entry upward increases $L$ by between $2h/(B^2n)$ and $2hB^2/n$ by the derivative bounds. Coupling with common uniforms separates the expected values by at least $2D/B^2$. Bounded differences put $L$ within an absolute constant of its own mean with probability at least $0.99$ since the sum of squared change bounds is at most $4h^2 B^4\le4e^8$. Choose $D$ so the separation exceeds twice that constant plus $2\log K$. Then a successful approximation distinguishes the priors by comparing to the midpoint, with probability at least $2/3-0.01$ under each.

Even adaptive inspection of $t$ entries can be simulated from $t$ independent Bernoulli draws by caching repeated queries. Under the fair law the likelihood ratio of the biased law has second moment $(1+4D^2/(nh)^2)^t$. By Cauchy–Schwarz total variation is at most $\tfrac12\sqrt{(1+4D^2/(nh)^2)^t-1}$. It is below $1/4$ for $t\le c_K n^2h^2$ with $c_K$ small enough, contradicting the required distinction. This proves the query term and completes the proof. $\square$

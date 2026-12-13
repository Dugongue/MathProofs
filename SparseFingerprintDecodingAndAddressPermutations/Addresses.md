# Occupancy, address permutations and the last free bit

## Statements

Work over $\mathbb F_2$. Let $N=2^d$, $s=d^2$, and let $S$ consist of the truth tables of multilinear polynomials computed by binary arithmetic circuits with at most $s$ additions and multiplications. Only the output needs to be formally multilinear. Use a surjective linear map $H$ from $N$ bits to $h=\Theta(d^2\log d)$ bits, injective on $S$. Put $r=N-h$, $D=H(S)$, $o=1_D$, and let $Y$ invert $H$ on $D$. All statements concern sufficiently large $d$. Logs are binary.

For each fingerprint $b$ let $\pi_b$ permute the $d$-bit addresses. Given a table $x$ and an address $i$, set $b=Hx$. The total checker returns one for $b\notin D$, and otherwise returns

$$
 x_{\pi_b(i)}+Y_{\pi_b(i)}(b).
$$

Write $M_\pi$ for the fewest binary AND gates in an exact circuit with XOR, constants and reuse free. The original checker has $\pi_b$ equal to the identity. The results are as follows.

* For the original checker, $M_{\mathrm{id}}\ge N+2-\lfloor\log |S|\rfloor\ge N-s\log s-O(s)$. If $|S|$ is odd, $M_{\mathrm{id}}\ge N+2$. No parity assumption is used in the first bound.
* An explicit permutation rule, computable with $d^{O(1)}$ gates, gives $M_\pi\ge N+d-2-k$, where $k$ is the least integer with $\binom{h}{k}\ge N-1$. Here $k=(1+o(1))d/\log d$. This version exceeds $N$ unconditionally. It has the same set of valid tables as the original checker. Its addresses have different semantics.
* The permutation rule is asymptotically optimal for the minimum degree argument below, up to one degree.

For the usual evaluation fingerprints the conditional upper bound $N-h+d^{O(1)}$ under $\mathrm{NP}\subseteq\mathrm{P/poly}$ carries over by computing the new address before running the original checker. The new lower bound does not separate complexity classes. It also does not establish a bound above $N$ for the original address rule.

## The last direction

For nonzero $v\in\ker H$, view its coordinates as a Boolean function of the address. Define

$$
 G_v(b,i)=o(b)v_{\pi_b(i)},\qquad
 \Delta_\pi=\min_{0\ne v\in\ker H}\deg G_v,
$$

where degree means degree of the unique squarefree Boolean representative. Then

$$
 M_\pi\ge r-1+\Delta_\pi.
$$

To prove this, use a right inverse $R$ and a kernel basis matrix $U$, writing $x=Rb+Uz$. There are $r$ free data bits in $z$. For each fixed occupied $b$, the slopes in $z$ of the outputs as $i$ varies are all the rows of $U$, in some order. They span the dual of the data space.

Write each AND input as an affine combination of the inputs and earlier AND outputs. As long as there are at least two free data bits, an AND input must involve a data bit directly. Otherwise the final XOR would give only one slope, independent of address. At the first such gate set this input to zero, solving for one data bit. Its earlier gates depend only on $b,i$. This removes one AND and substitutes an affine function of the surviving data with fixed linear part and possibly nonlinear offset in $b,i$. The map from surviving to original data has injective linear part. Thus the slopes still span the dual, and the step can be repeated.

After $r-1$ steps the restricted table has the form $x_0(b,i)+zv$ with a single bit $z$ and a fixed nonzero $v\in\ker H$. The Boolean difference of the restricted output between $z=0$ and $z=1$ is exactly $G_v$. In particular the unoccupied fibers contribute zero. A circuit with $m$ AND gates has Boolean degree at most $m+1$ by substituting for the AND outputs in reverse order, reducing to squarefree form after each substitution. Differencing in $z$ lowers the degree by at least one. Hence $\deg G_v\le M_\pi-r+1$.

## Original addresses

In the identity case the two factors in $G_v$ involve disjoint variables. Their degrees add. The minimum address degree of a nonzero $v\in\ker H$ is exactly three for large $d$. Every quadratic table lies in $S$. Indeed, group its quadratic terms as $\sum_i X_i\ell_i(X_{i+1},\ldots,X_d)$ with linear forms $\ell_i$. Computing those forms, multiplying and adding the affine part costs at most $\binom d2+O(d)<d^2$ gates. Injectivity against zero excludes these tables from the nonzero kernel. Conversely the space of degree-at-most-three tables has dimension at least $\binom d3>h$, so it meets the kernel nontrivially. Thus $\Delta_{\mathrm{id}}=\deg o+3$. A nonzero Boolean polynomial of degree $e$ on $h$ bits has support of size at least $2^{h-e}$. Indeed, fixing all variables outside a largest monomial leaves its coefficient one, so every such restriction takes the value one somewhere. Consequently

$$
 M_{\mathrm{id}}\ge N+2-(h-\deg o)
 \ge N+2-\lfloor\log |S|\rfloor .
$$

The coefficient of the full monomial in $o$ equals $|S|$ modulo two, proving the odd case.

For the size estimate, discard unused gates and give the two input ports of each gate an order. A rooted circuit with $j\ge1$ internal gates and all gates reachable from the output has no nonidentity automorphism preserving the root and port order. Each gate is reached by a fixed sequence of ports. Thus labelling the internal gates gives $j!$ distinct descriptions. There are at most $j 2^j(j+d+2)^{2j}$ labelled descriptions even if cyclic graphs are included. Hence

$$
 |S|\le d+2+\sum_{j=1}^s\frac{j 2^j(j+d+2)^{2j}}{j!}
 \le 2^{s\log s+O(s)}.
$$

For the last inequality, use $j!\ge(j/e)^j$ and $(1+(d+2)/j)^{2j}\le e^{2(d+2)}$. For the width $h=2L+2d+4$ with $L=s(1+2\lceil\log(s+d+2)\rceil)+\lceil\log(s+d+2)\rceil$, the unconditional lower bound is $N-(1/4+o(1))h$.

## A permutation rule using only sparse occupied fingerprints

Squarefree monomial truth tables form a basis by subset inversion. Choose $h$ of them whose fingerprints form a basis. Use this basis for the $b$ coordinates, an invertible linear change costing no ANDs. For the evaluation construction with consecutive powers in a power basis, the first $h$ monomials in binary exponent order suffice.

The inequalities $(h/j)^j\le\binom hj\le(eh/j)^j$ show that $k=(1+o(1))d/\log d$. Indeed at $j\sim c d/\log d$ both bounds have logarithm $(c+o(1))d$. Every weight-$k$ fingerprint is occupied, since the corresponding sum of $k$ monomials costs at most $kd\le d^2$ gates.

Order these weight-$k$ strings lexicographically. Denote the first $N-1$ by $b_j$ with $1\le j<N$, identified with nonzero binary addresses. At $b_j$ swap addresses zero and $j$. At every other fingerprint use the identity. Computing this permutation takes polynomial size in $d$. Given the weight and prefix of the fingerprint, one counts lexicographically earlier completions using binomial coefficients, adding the appropriate counts at each one bit. The counts have at most $h+1$ bits and the required table of binomial coefficients has polynomial size in $h$. Comparing the resulting rank to $N-1$ and swapping two addresses also has polynomial size.

Fix $0\ne v\in\ker H$. Let $A\in\mathbb F_2^d$ be the vector of degree-$(d-1)$ coefficients of $v$ as an address function, indexed by the omitted bit. The corresponding vector $C(b)$ of coefficients of $G_v(b,i)$ in $i$ satisfies

$$
 C(b)=o(b)A+\sum_{j=1}^{N-1}1_{b=b_j}\,(v_j+v_0)j.
$$

Indeed, transposing zero and $j$ adds $(v_j+v_0)(1_{i=0}+1_{i=j})$. The coefficient omitting address bit $\ell$ is the sum over addresses with $i_\ell=0$, giving the multiplier $j_\ell$.

Suppose $\deg G_v<h-k+d-1$. Then each coordinate of $C$ has degree less than $h-k$. For each $j$ let $Q_j$ be the product of the fingerprint bits in the support of $b_j$. The sum of $Q_j C$ over the entire fingerprint cube vanishes, since every coordinate has degree below $h$. Among the designated weight-$k$ fingerprints, $Q_j$ is one only at $b_j$. Thus

$$
 (v_j+v_0)j=\left(\sum_b Q_j(b)o(b)\right)A.
$$

At most one nonzero address $j$ can differ in value from $v_0$, since the only possible nonzero right side is $A$. This makes $v$ constant except possibly at one address. Such a table belongs to $S$ by multiplying the $d$ literals for a singleton and optionally adding one. This contradicts injectivity against the zero table.

We have proved $\Delta_\pi\ge h+d-1-k$, hence $M_\pi\ge N+d-2-k$. The proof uses correctness on all fingerprints. It gives no such conclusion for circuits promised only occupied inputs.

## Optimality of the minimum degree argument

For every permutation rule, even one with unrestricted description size, the map $v\mapsto G_v$ is linear on the $r$-dimensional kernel. Consider coefficients of degree strictly greater than $h+d-k$. Those containing every address variable are multiples of one linear form on $v$, namely the parity of all its entries. Indeed summing over every address is invariant under permutations. Every other such monomial misses an address variable and at most $k-2$ further variables. The number of these monomials is at most

$$
d\sum_{j=0}^{k-2}\binom{h+d-1}{j}=o(N).
$$

To see the estimate, consecutive terms going down from the largest have ratio at most $k/(h+d-k)=o(1)$. Moreover

$$
\frac{\binom{h+d-1}{k-2}}{\binom h{k-2}}
\le \exp\left(\frac{dk}{h-k}\right)=1+o(1),\qquad
\binom h{k-2}=\frac{k-1}{h-k+2}\binom h{k-1}.
$$

Now $\binom h{k-1}<N$ and $dk/h=o(1)$. Hence all the coefficient constraints together have rank less than $r=N-h$. Some nonzero kernel vector kills them all. Combining with the explicit transpositions gives

$$
h+d-k-1\le\max_\pi\Delta_\pi\le h+d-k.
$$

This is an upper bound on the minimum degree over kernel directions. It gives no upper bound on the circuit size of a checker.

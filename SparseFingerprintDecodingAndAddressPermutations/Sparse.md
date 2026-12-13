# Exact AND cost of decoding one linear dependence

Count two-input AND gates over the Boolean basis with XOR, constants and fan-out free. For $t\ge 1$, let $B(t)$ be the number of ones in its binary expansion and put

$$
C(t)=2t-B(t),\qquad D(t)=2^{\lfloor\log_2 t\rfloor+1}.
$$

The classical majority bounds concern a fully specified function. We first allow arbitrary values on the intermediate Hamming layers, then use the resulting bound to recover the exact cost on sparse lists whose fingerprint columns have one linear dependence.

## Theorem 1. Two opposite Hamming balls

On $w>2t$ bits, require the output to be zero on words of weight at most $t$ and one on words of weight at least $w-t$. Among all Boolean extensions the minimum AND count is $C(t)$ and the minimum degree over $\mathbb F_2$ is $D(t)$. One extension attains both minima.

**Integer divisibility.** For an extension $g$, write $c_S$ for its multilinear coefficients over the integers. The coefficients are integers by inclusion-exclusion. With $s$ ANDs, every nonempty $S$ satisfies

$$
2^{\max(0,|S|-s-1)}\mid c_S.
$$

Indeed, restrict all variables outside $S$ to zero. For each AND in topological order, branch on its left input. On each current affine cell all previous gate values are affine, so this branches on an affine form. The AND becomes zero or its right input. Thus the resulting nonempty cells have dimension at least $|S|-s$ and $g$ is affine over $\mathbb F_2$ on each. For $|S|>s$, the sum of $(-1)^{g(x)+\sum_{j\in S}x_j}$ on each cell is zero or its signed size, hence divisible by $2^{|S|-s}$. The total sum equals $(-1)^{|S|+1}2c_S$ by inclusion-exclusion. This proves the divisibility, including the trivial case $|S|\le s$.

**Lower bound.** More generally let the zero ball have radius $a$ and the one ball radius $b$, with $a+b<w$. Then $c_S=0$ for $|S|\le a$. Expanding $g(1-x)$ on its radius-$b$ ball gives

$$
\sum_S c_S=1,\qquad
\sum_{S\supseteq T}c_S=0\quad(1\le |T|\le b).
$$

The second identity follows because the coefficient of the monomial indexed by $T$ is $(-1)^{|T|}$ times that sum, and the function is constant on the ball. Consequently for every polynomial $q$ of degree at most $b$,

$$
\sum_S c_S q(|S|)=q(0).
$$

It suffices to check the basis $q(j)=\binom{j}{i}$ for $0\le i\le b$, by summing over all $T$ of size $i$. Now choose $q(j)=\binom{j-a-1}{b}$, using the polynomial convention for negative top indices. This is integral on integers. It vanishes at levels $a+1$ through $a+b$ and has $q(0)=(-1)^b\binom{a+b}{b}$. All contributing coefficients have support of size at least $a+b+1$. The divisibility just proved implies

$$
s\ge a+b-\nu_2\binom{a+b}{b}.
$$

For $a=b=t$, the valuation is $B(t)$ since $\nu_2(n!)=\sum_{j\ge1}\lfloor n/2^j\rfloor=n-B(n)$. This proves the AND lower bound without symmetry assumptions on the middle layers.

**Degree lower bound.** Set $p=D(t)/2$, so $p\le t<2p$. If the binary degree were less than $2p$, all odd $c_S$ would have $p<|S|<2p$. For those levels $\binom{|S|}{p}$ is odd, as seen by factoring $(1+X)^{|S|}$ into the factors $1+X^{2^j}$ for set bits $j$ over $\mathbb F_2$. The moment identity with $q(j)=\binom{j}{p}$ would then give $0=\sum_S c_S=1$ modulo two.

**Matching construction.** Take strict majority on any $2t+1$ bits. For its binary coefficient on a support of size $j>t$, the sum $\sum_{u=t+1}^{j}\binom{j}{u}$ equals $\binom{j-1}{t}$ modulo two by Pascal's identity. For $j>D(t)$ this is even. Indeed, odd parity would require all bits of $t$ in $j-1$, forcing $j-1\ge D(t)+t>2t$. This proves the degree upper bound.

Strict majority on $n$ bits costs at most $n-B(n)$ ANDs. For odd $n=2u+1>1$, XOR the last bit into each of the other bits, take strict majority of the $2u$ results and XOR the last bit into the answer. This works by complementation. For $n=2u$, pad by one constant bit, one if $u$ is even and zero if $u$ is odd. The desired threshold on the padded sum is then $2(\lfloor u/2\rfloor+1)$. Replace three bits $x,y,z$ by their XOR and a carry of weight two given by

$$
(x+y)(x+z)+x
$$

over $\mathbb F_2$. After $u$ such steps on the weight-one bits, one weight-one bit remains and the answer is strict majority of the $u$ carries. Each step uses one AND. The recursion costs $u+(u-B(u))=2u-B(2u)$ in the even case and adds nothing in the odd case. With the one-bit base this proves the claim and yields $C(t)$ for $2t+1$ bits.

## Theorem 2. Sparse linear lists

Let $V\colon \mathbb F_2^m\to\mathbb F_2^N$ be injective linear and $H\colon \mathbb F_2^N\to\mathbb F_2^h$ linear. Put $A=HV$. Assume $H$ is injective on the list of $Vz$ with $|z|\le t$. Let $\ell$ be a linear functional on $z$.

* If $\ell$ vanishes on $\ker A$, prediction of $\ell(z)$ from $Az$ costs zero ANDs.
* Otherwise every predictor correct on the list costs at least $C(t)$ ANDs and has binary degree at least $D(t)$.
* If $\dim\ker A=1$, both bounds in the second case are exact. The same $C(t)$ gates suffice to recover the entire vector $Vz$.
* In general, for $k=\dim\ker A\ge1$, simultaneous recovery of $Vz$ requires at least $k-1+C(t)$ ANDs.

**Proof.** The first case follows by linear factorization through $A$. In the second case take $u\in\ker A$ with $\ell(u)=1$. Its support $W$ has size $w>2t$, since a smaller support could be split into two words of weight at most $t$ with the same fingerprint. For any predictor $F$, restrict $z$ to $W$ by setting all other bits to zero. Then

$$
g(z)=F(Az)+\ell(z)
$$

is zero on the low ball. On the high ball $z+u$ lies in the low ball and has the same fingerprint, so $g(z)=1$. This transformation uses only linear operations. Since $D(t)\ge2$, Theorem 1 yields both lower bounds for $F$.

For nullity one, choose any linear section $R$ of $A$ on its image and extend it linearly to the ambient fingerprint space. The tentative word $z'=R(Az)$ equals $z$ or $z+u$. On any fixed $2t+1$ coordinates of $W$, its majority bit $e$ specifies which case holds. The vector $V(z'+eu)$ is the required answer, and all output operations after the single majority are linear.

Finally choose $k$ linear forms in the recovered table whose restrictions to $V(\ker A)$ are independent. Each output is affine in raw inputs and the ordered AND outputs. If there are fewer than $k$ gates a nonzero combination removes them all, contradicting the second case. Otherwise some nonzero combination removes the last $k-1$ gates, leaving a predictor still nonzero on the kernel in the sense of the second case. This proves the simultaneous bound.

## Application to evaluation fingerprints

For $d$ variables put $N=2^d$ and index the squarefree monomials by their binary exponent masks $0,\ldots,N-1$. Let $H$ evaluate a table's multilinear polynomial at $(\alpha,\alpha^2,\ldots,\alpha^{2^{d-1}})$ where $\alpha$ has degree $h<N$ over $\mathbb F_2$. On the first $h+1$ monomial tables its columns are $1,\alpha,\ldots,\alpha^h$, so the kernel in coefficient coordinates has dimension one and is generated by the minimal polynomial of $\alpha$. An address is active precisely when the multilinear polynomial of this relation evaluates to one there. Such an address exists by uniqueness of multilinear interpolation.

For $h=\Theta(d^2\log d)$ and all sufficiently large $d$, every sum of at most $t=\lfloor c d^2\log_2 d\rfloor$ of these monomials has a circuit of at most $d^2$ binary additions and multiplications for sufficiently small constant $c>0$. Here are details. Split the first $\lceil\log_2(h+1)\rceil$ variables in half. The monomials belong to a rectangle of row and column products with $R,C=O(\sqrt h)$ and $RC<2(h+1)$. Precompute all row and column monomials in $O(R+C)$ gates by adjoining variables to subset products. Split the columns into blocks of size at most $b=\lceil K\log_2 d\rceil$. Choose $K$ large enough that $R\lceil C/b\rceil\le d^2/8$ eventually, then choose $0<\rho<1/2$ with $K H_2(\rho)<1/3$, where $H_2$ denotes binary entropy. Precompute all sums of at most $v=\lfloor\rho b\rfloor$ column monomials per block. There are at most $2^{b H_2(\rho)}$ per block by bounding the binomial sum using the probabilities of a binomial variable of parameter $\rho$. Even $b$ gates per sum cost $o(d^2)$ overall. Group selected terms within each row and block in groups of at most $v$, giving at most $R\lceil C/b\rceil+t/v\le d^2/4$ groups for sufficiently small $c$. Each group needs at most one multiplication and one addition.

Thus any such $H$ injective on the truth tables of multilinear polynomials with circuits of size at most $d^2$ admits explicit sparse sublists with exact fixed-address cost $2t-B(t)$ at every active address. The list also has the same exact simultaneous cost. Taking $t=2^j-1$ below the stated radius gives cost $2^{j+1}-2-j$ and degree $2^j$, so the ratio tends to two. The exact construction also shows that this particular list cannot force more than $h$ products, since $2t+1\le h+1$.

## Context

The full majority case and the connection with binary Walsh denominators are treated by [Chistopolskaya and Podolskii](https://arxiv.org/abs/1810.08668). See also [Boyar and Peralta on symmetric Boolean functions](https://doi.org/10.1016/j.tcs.2008.01.030). The weighted integer coefficient argument above applies to every completion on the intermediate layers.

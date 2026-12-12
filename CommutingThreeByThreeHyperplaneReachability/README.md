# Commuting three by three hyperplane reachability is NP-complete with doubly exponential shortest words

The input is a list of commuting rational $3\times3$ matrices $M_j$ and two rational vectors $u,v$, in ordinary explicit binary encoding of total length $B$. The question is whether

$$
u^{\mathsf T} M_1^{n_1}\cdots M_s^{n_s} v=0
\qquad(n_j\in\mathbb Z_{\ge0}).
$$

The word length is $\sum_j n_j$. The identity is allowed.

**Theorem.** Assume [OpenAI, *The abc conjecture*, Theorem B](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf) for degree-three binary forms over number fields of bounded degree. The decision problem is NP-complete. Every yes instance has a word of length at most

$$
2^{2^{O(B)}}.
$$

This order of growth is necessary even for two fixed invertible integer matrices. The upper bound and NP membership for invertible inputs with a nondiagonalizable generator are **unconditional**. The only use of the arithmetic hypothesis is a three-term sum on the simultaneously diagonalizable branch. This is a written proof.

## Why binary exponents alone do not suffice

Use $M_1=\operatorname{diag}(2,1,1)$ and $M_2=I+E_{32}$. With $v=(1,1,0)^{\mathsf T}$ and $u=(1,1,-3^k)^{\mathsf T}$ the test is

$$
2^n+1=3^k t .
$$

Here $n$ must be odd, and for odd $n$ one has $v_3(2^n+1)=1+v_3(n)$ by lifting the exponent. Thus the least possible $n$ is $3^{k-1}$ and the corresponding $t$ is $(2^{3^{k-1}}+1)/3^k$. This takes doubly exponential word length in the $\Theta(k)$ input bits. We will certify such a solution without writing $t$ in binary.

## A small linear solution bound

For an integral matrix $D$ with $s$ columns let $\Delta\ge1$ bound the absolute values of all square minors. If $Dx=b$ has a nonnegative integral solution, then it has one with

$$
\|x\|_\infty\le (1+s+\|D\|_1)^3\Delta^2(1+\|b\|_\infty), \tag{1}
$$

where $\|D\|_1$ denotes the sum of absolute entries. We use the following two versions, distinguishing whether an existing solution supplies coordinatewise upper bounds.

First, without upper bounds choose the lexicographically least solution. Columns with $x_i>\Delta$ are independent, since a minimal dependence gives an integral relation of maximum absolute coefficient at most $\Delta$ by minors. Either sign is feasible there, contradicting minimality. Subtract the other columns and use Cramer's rule on the independent ones to obtain (1).

Second, given a particular solution $x$, we can find a solution $x_0\le x$ with a comparable bound by removing nonnegative kernel vectors. To see this, minimize the sum of coordinates among nonnegative integral solutions below $x$. Among the columns with $(x_0)_i>\Delta$ there can be no nonzero **nonnegative** real dependence. Such a dependence has a support-minimal one whose support has nullity one, by perturbing both ways inside its positive coordinates, and minors give an integral vector with entries at most $\Delta$. Removing it contradicts minimality. After subtracting the small columns the real nonnegative solution polytope on the remaining columns is bounded, since it has no nonzero recession direction. Every vertex uses independent columns. Cramer's rule bounds all vertices as in (1), hence also $x_0$.

If the sum of absolute matrix entries is $O(B)$ then $\Delta\le2^{O(B)}$ by Hadamard. We will also use matrices with one extra row of $O(B)$-bit entries, where expansion along that row gives the same minor bound.

## The exponential-linear case

We prove an unconditional lemma for

$$
T(n)=c\prod_{j=1}^s r_j^{n_j}=a+b\cdot n,\qquad
c,r_j\in\mathbb Q^\times,\quad a,b_j\in\mathbb Z. \tag{2}
$$

Assume $s=O(B)$, the total bit size of $c,r_j$ is $O(B)$, and each $a,b_j$ has $O(B)$ bits. Solubility in nonnegative integers belongs to NP and implies a solution of length at most $2^{2^{O(B)}}$.

Take the rational primes in the support of $c,r_j$. Their factorizations can be guessed and verified by primality testing and multiplication. Let

$$
z(n)=\gamma+Vn,\qquad \gamma_p=v_p(c),\qquad V_{pj}=v_p(r_j).
$$

The total absolute sum of $\gamma,V$ is $O(B)$. A solution has $z(n)\ge0$, sign $\epsilon=\operatorname{sgn}T(n)$ determined by parities, and

$$
L=\sum_p z_p(n),\qquad 2^L\le |T(n)|.
$$

Fix a sufficiently large absolute constant $C$ and set $Q=\lceil CB\rceil$. Constants in this lemma may depend on the absolute size constants in its assumptions.

**Small valuation sum.** If $L\le Q$, then $T(n)$ has $O(B^2)$ bits. Fix the valuation vector and the parities of $n$. After writing $n=e+2x$ with $e$ the parity vector, the valuations and $a+b\cdot n=T(n)$ give an integral linear system in nonnegative $x$. Bound (1) gives a solution with polynomially many bits. A verifier guesses such counts, computes the valuation vector and sign, checks $z\ge0$, $L\le Q$, and reconstructs the small integer $T(n)$ for direct comparison.

**A direction for large solutions.** Suppose $L>Q$. Use the second version of (1) on the valuation equations alone with fixed parities. It gives $n_0\le n$ with the same $T$ and

$$
\|n_0\|_\infty\le 2^{O(B)}(1+L).
$$

Thus $|a+b\cdot n_0|<2^L$ for $C$ sufficiently large. Consequently $n-n_0$ is a nonnegative kernel vector for $V$ with $\epsilon b\cdot(n-n_0)>0$. The cone $\{h\ge0:Vh=0\}$ has an extreme ray with that sign, as seen by intersecting it with $\sum h_j=1$. Its primitive integral vector is bounded by minors, since on an extreme ray the supported kernel has dimension one. Double it to obtain

$$
h\ge0,\qquad Vh=0,\qquad h\equiv0\pmod2,\qquad
0<m=\epsilon b\cdot h\le2^{O(B)},\qquad \|h\|_\infty\le2^{O(B)}.
$$

Adding $h$ preserves $T$ and moves the right side of (2) by $\epsilon m$.

**Compressing the starting point.** There is $n'$ of maximum entry at most $2^{O(B)}(1+Q)$ with

$$
z(n')\ge0,\quad \sum_p z_p(n')\ge Q,\quad
\operatorname{sgn}T(n')=\epsilon,\qquad T(n')\equiv a+b\cdot n'\pmod m. \tag{3}
$$

For the proof put $P=2m\varphi(m)$ with $\varphi(1)=1$. Keep $n'$ congruent to $n$ coordinatewise modulo $P$. For each support prime $p$ write $e_p=v_p(m)$. If $z_p(n)<e_p$, require equality of that valuation. Otherwise require $z_p(n')\ge e_p$. Also impose the sum inequality in (3). These conditions preserve $T$ modulo every prime power dividing $m$. At its own prime the power is either fixed or zero modulo the prime power, and every other factor is a unit with exponent unchanged modulo $\varphi(m)$. Signs and the linear side modulo $m$ are preserved as well.

Write $n'=f+Px$ using the least nonnegative residues $f$. The system is feasible by the original solution. Divide the constraints by $P$, rounding each lower bound up and keeping the integral right sides of the equalities. Adding slack variables gives a nonnegative integer system with coefficient absolute sum $O(B)$, since the sum row adds at most $\|V\|_1$. Its right sides are $O(B+Q)$ as $f_j<P$ and $e_p\le\log_2 m$. Formula (1) gives the asserted bound for $n'$. The exponential constants here are independent of $C$.

Now $|T(n')|\ge2^Q>|a+b\cdot n'|$ by increasing $C$ once. It follows from (3) that

$$
k=\frac{T(n')-a-b\cdot n'}{b\cdot h}
$$

is a nonnegative integer. The vector $n'+kh$ solves (2). The valuations of $T(n')$ are at most $2^{O(B)}$, so its bit length is at most $2^{O(B)}$, giving the stated doubly exponential length bound.

The verifier needs only $n'$ and $h$, of polynomial bit size. It checks the kernel, parity and direction conditions, computes the valuations and sign, and checks the congruence by modular powering. To verify domination it can simply compare $2^{\sum z_p(n')}$ with $|a+b\cdot n'|$ by bit lengths. No large quotient is part of the certificate. This proves the lemma.

## Reducing the matrices

For any solution involving a singular generator $M_j$ put that letter first and replace $v$ by $M_jv$. Its image space is invariant under every generator by commutativity. Restrict to this space and its induced linear test. This drops dimension. A branch avoiding singular generators deletes all of them. Branching to a first singular letter can occur at most three times, with rational basis operations in fixed dimension preserving $O(B)$ bit size per entry. More precisely, a restriction may repeat a common change of basis in many generators. Their eigenvalues are still among those of the original individual matrices, so the sum of their logarithmic heights stays $O(B)$. Dimension zero is automatic. A further occurrence of the same letter remains allowed.

Consider an invertible family in dimension at most three with a nondiagonalizable member. If a member has more than one distinct eigenvalue, its generalized eigenspaces are invariant for the entire family. Three simple eigenspaces would diagonalize every generator. Hence there must be a two-dimensional block and a line. Both are rational since the two eigenvalues have distinct multiplicities. On the plane some generator is nondiagonalizable, so in a rational basis all restrictions are $\beta_j(I+t_jN)$ for a common nonzero $N$ with $N^2=0$, by the centralizer of a Jordan block. On the line write the eigenvalue as $\alpha_j$. Dividing by $\prod_j\beta_j^{n_j}$ gives (2) with $r_j=\alpha_j/\beta_j$ after clearing scalar denominators, unless the exponential coefficient vanishes, in which case the equation is linear.

The coefficient sizes here obey the lemma. The rational eigenvalues have total bit size $O(B)$ by the root height bound on the original characteristic polynomials. All common basis changes have entries of $O(B)$ bits. Denominators incurred in the linear coefficients can be cleared with a single integer of $O(B)$ bits by multiplying the original input denominators and eigenvalue numerators and denominators, and the denominators of the fixed number of common basis entries, all to a fixed power. This also handles restrictions made after singular letters.

If every generator has just one eigenvalue, divide each by that rational eigenvalue to obtain commuting unipotent matrices. A block of size three forces all generators to be $I+x_jN+y_jN^2$ in one basis with $N^3=0$. In the product the coefficient of $N$ is $x\cdot n$ and that of $N^2$ is

$$
\sum_j(y_j-x_j^2/2)n_j+(x\cdot n)^2/2.
$$

Otherwise the nilpotent parts have rank at most one and square zero. Pairwise products vanish, since a nonzero product of two commuting such maps would force their images to be the same line, killed by both. The test is therefore linear or has the form

$$
A+B_0\cdot n+D(C_0\cdot n)^2=0
$$

with integral coefficients of $O(B)$ bits by the same denominator argument. For completeness it has polynomial-bit witnesses whenever soluble. Among solutions take the lexicographically least and consider the columns $((C_0)_j,(B_0)_j)$. Those with counts exceeding the maximum absolute minor, including minors of size one and the bound one, are independent by the argument for (1), since preserving both sums preserves the equation. Fix all other counts. For the at most two remaining independent columns impose $C_0\cdot n=t$ and $B_0\cdot n=-A-Dt^2$. The remaining counts are rational polynomials of degree at most two in $t$ by independent rows, with a common denominator and coefficients of $O(B)$ bits. Require consistency of any unused row, integrality and nonnegativity. Nontrivial polynomial equalities bound $|t|$ by $2^{O(B)}$ by the root bound. Otherwise outside that range inequality signs are constant on each tail, and integrality is periodic modulo the common denominator. Any feasible tail has a representative with $O(B)$ bits. With no remaining columns the fixed counts suffice.

## The semisimple branch

Simultaneous diagonalization leaves at most three nonzero terms

$$
\sum_i c_i\prod_j\lambda_{ij}^{n_j}.
$$

All data lie in one field $K$ of bounded degree, with $\log|\operatorname{Disc}K|=O(B)$, $h(c_i)=O(B)$ and $\sum_{i,j}h(\lambda_{ij})=O(B)$. Indeed successive eigenspace refinements need at most two generators actually splitting a space, and their splitting fields have bounded degree. A bounded number of linear algebra operations and polynomial factorizations in fixed degree give the eigenbasis. An integral primitive element of $O(B)$-bit defining polynomial can be obtained by separating the embeddings with a bounded integer combination of the integralized roots, giving the discriminant bound. The eigenvalue sum bound follows from the individual original characteristic polynomials.

Zero or one term is immediate. At two terms the ratio of the multiplicative parts is fixed by the coefficients. At three terms write $x,y,-x-y$ for the complete terms of a solution. Use the moving binary form theorem with $XY(X+Y)$ and tolerance $1/2$. Its truncated count is supported in the finite supports of the coefficients and the eigenvalues, of total log norm $O(B)$ by the height bounds. Hence $h([x:y])=O(B)$, which also bounds the heights of all pairwise ratios. Removing the coefficient ratios, the tuple $z$ of multiplicative ratios to the first term has height sum $O(B)$ in either case.

Let $g_j$ be the generator tuples of those ratios, with $\sum_j\|g_j\|_h=O(B)$ where the norm denotes the sum of logarithmic heights. For a shortest solution reorder its letters by sorting the fractions $k/n_j$ for $1\le k\le n_j$. Prefix counts ending at time $t$ differ from $tn_j$ by at most one per generator. By taking logarithmic absolute values at all places and using the triangle inequality in the height norm, each prefix tuple has height sum at most $\|z\|_h+\sum_j\|g_j\|_h=O(B)$. No prefix tuple repeats, since that segment could be removed. There are at most $2^{O(B)}$ such tuples by the coefficient bound for minimal polynomials of bounded degree and height. Thus the counts have $O(B)$ bits.

To verify the counts use simultaneous binary powering from the highest bits. With $k$ bits left the partial exponents are $\lfloor n_j/2^k\rfloor$, again within one of the same fraction of the final exponents. Heights throughout are $O(B)$ on the intended certificate, including the intermediate squaring and within-step products. Rational coordinates in the fixed-degree power basis then have $O(B)$ bits by Cramer's rule on the embedding matrix. Enforce a sufficiently large linear bit cutoff and verify the resulting ratios in the original sum after division by the first multiplicative term. This gives polynomial verification. In dimension two it uses no arithmetic hypothesis.

## Hardness

Reduce exact cover by three-sets. Attach a distinct small prime to each ground element and for each triple use a diagonal generator with entries the product of its three primes, $1,1$. If $T$ is the product of all ground primes take $v=(1,1,0)^{\mathsf T}$ and $u=(1,-T,0)^{\mathsf T}$. Unique factorization gives exactly the required covers. The encoding has polynomial size, proving NP-hardness.

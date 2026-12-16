# A quantitative obstruction to a uniform Schubert counting rule

## Scope

For finite permutations let $c^w_{u,v}$ denote the coefficient of $\mathfrak S_w$ in $\mathfrak S_u\mathfrak S_v$. The question is whether one polynomial-time predicate on polynomially many witness bits counts these coefficients exactly on all explicitly encoded triples.

The result here is conditional in the direction of that question. It gives an unconditional sparsity bound and a consequence of failure of the counting rule. It uses the geometry of [Hodges and Yin, *A Schubert Sandwich*, version 2](https://arxiv.org/pdf/2612.11453v2), abbreviated HY. In particular HY already give a randomized sandwich, a single NP query per counting branch and conditional membership in $\#\mathrm P$. Their Appendix A isolates exceptional words using a modular residue and an NP oracle. We give a direct quantitative count using the lower envelope of affine functions and obtain a single-valued nondeterministic output procedure with nearly linear bit complexity.

[Spink and Tewari](https://arxiv.org/pdf/2612.18835#page=3) give a nonnegative formula with rational weights. They explicitly leave the polynomial witness question open.

## Theorem

Call $f_L\in\{0,1\}^L$ unambiguously constructible if on input $1^L$ a fixed polynomial-time nondeterministic multitape machine has exactly one accepting path, which prints $f_L$. Only powers of two $L\ge2$ are required. A **single-valued printer** on an advised input has at least one accepting path and all its accepting paths print the same word. It may have many such paths.

There is one oracle-free nondeterministic machine $M$ with the following implication. If the Schubert function lies outside $\#\mathrm P$, then for **each** unambiguously constructible family there are infinitely many powers of two $L$ with advice of length $L^{o(1)}$ on which $M(1^L,\mathrm{advice})$ is a single-valued printer for $f_L$ taking $L^{1+o(1)}$ steps on every path. Both bounds hold along the same sequence. The machine is independent of the family.

In particular a single unambiguously constructible family resisting all such printers for all sufficiently large lengths, even just for one fixed pair of bounds $L^\epsilon$ and $L^{1+\epsilon}$ with $\epsilon>0$, suffices for a uniform $\#\mathrm P$ rule. This hardness condition is unproved. No conclusion about unconditional membership follows from the theorem alone.

The proof also yields a concrete algebraic restriction on $M$. Up to a modular equality, the word enters its verification through $2n^2$ fixed digit dilations. For the lengths in the theorem the remaining witness constraints can be imposed by $L^{o(1)}$ bounded quadratic integer equations and inequalities with $L^{o(1)}$ variables and monomials in total. The dilation inputs are external to these counts.

## Geometric input

Use rank $n\ge2$, $d=2n^2$, and the balanced triples in $S_n$ with $\ell(u)+\ell(v)=\ell(w)$. Unbalanced inputs have coefficient zero by homogeneity. Fixed points pad finite permutations to a common rank. For each balanced triple HY construct a map $F=\operatorname{ev}_{\mathrm{Im}}$ on a product of radial intervals and circles of total dimension $d$. Let $E_\rho$ be the image of the radial boundary together with the image of points where $\sigma_{\min}(DF)\le\rho$. Call a point bad at scale $\rho$ if it belongs to $E_\rho+[-\rho,\rho]^d$ for at least one balanced triple.

We use the following results of HY.

* Lemmas 6.2 and 6.3 give an exact polynomial-time witness predicate for a dyadic target in the prescribed box that is not bad at the supplied positive dyadic scale. The time is polynomial in $n$ and the target and scale bit lengths.
* Lemma 3.16 bounds the first and second derivatives of $F$ in Euclidean operator norm by $K=10^6d^2$. The rational box charts $\phi$ in (6.10) and (6.11) preserve radii and replace each angle by $\arctan(\kappa)/\pi$ or its half-turn translate, $-1\le\kappa\le1$. They cover the domain. Thus $\|D\phi\|\le1$, $\|(D\phi)^{-1}\|\le 2\pi<8$ and $\|D^2\phi\|\le1$. Write $G=F\circ\phi$.
* Lemma 6.14 controls the possible values of one coordinate. Fix a chart and choose the full box or a radial face. A normal $\eta$ has $\|\eta\|_\infty=1$ and satisfies $\|\eta^T DG\|_\infty\le\sqrt d\,\tau$ on the full box or annihilates the derivative along the face. Every bad point has a corresponding witness with such a normal by (6.12) and (6.13). Restrict $|\eta_i|\in M_i\subseteq[0,1]$ for closed intervals $M_i$, with $\min M_j>0$, and $G_i\in I_i$ for $i\ne j$. The possible values of $G_j$ enlarged by $[-\tau,\tau]$ form a union of at most $2^{O(d\log d)}$ intervals, each of length at most

$$
\frac{H}{\min M_j}
\left(\tau+\frac12\sum_{i\ne j}\max M_i\,|I_i|\right),
\qquad H=2^{n^{k}}
$$

for an absolute integer $k$. The explicit component count follows from the proof of that lemma. In (G1) through (G4) there are $O(d)$ variables and $O(d)$ slack variables. Clearing the common denominator $\prod_i(1+x_i^2)$ and its square gives degree $O(d)$ even after forming the sum of squares in (6.18). The component bound $D(2D-1)^{N-1}$ used there for degree $D$ in $N$ variables gives the stated estimate. Each connected component has connected image.

## Quantitative sparsity

Choose the polynomial $b=b(n)$ in HY (6.22) large enough also that $Q=2^b\ge 16(3d+1)H$. For each word $a=a_1\cdots a_L$, set

$$
t_i(a)=\sum_{r=1}^L a_r Q^{-ir},\qquad
T=4bd(L+2),\qquad \tau=2^{-T}.
$$

These targets belong to the prescribed box by HY (6.24). Let $B_\rho$ be the words whose targets are bad at scale $\rho$. We claim

$$
\log_2(1+|B_\tau|)=O\!\left(d^3\log d\,\log(dL)\right).
$$

Fix a triple, chart, domain and exponents $0\le m_i\le A=4d(L+2)$. For $m_i<A$ take $M_i=[Q^{-m_i-1},Q^{-m_i}]$, and for $m_i=A$ take $[0,\tau]$. These choices cover all normals with some $m_i=0$. They cost $O(d\log(dL))$ bits including the triple, chart and domain.

Suppose the prefix through $r-1$ has been specified. Let $j$ minimize $m_i+ir$ and let $\Delta$ be the gap from the smallest to the second smallest of these values, counting ties. Write $s=m_j+jr\le dL$. For each $i\ne j$ take $I_i$ centered on the known partial sum for $t_i$ with radius $3Q^{-ir}$. The remaining digits and the target tolerance fit in this interval. The preceding width estimate now bounds each interval containing candidate values of $t_j$ by

$$
H Q^{m_j+1}(\tau+3d Q^{-s-\Delta})
\le (3d+1)H Q^{1-jr-\delta},
\qquad \delta=\min(\Delta,dL),
$$

since $A\ge s+dL$. For $\delta<2$ specify one bit directly. Otherwise specify the next

$$
h=\min\left(L-r+1,\ 1+\left\lfloor(\delta-2)/d\right\rfloor\right)
$$

bits by the interval containing $t_j$. Indeed the interval width is at most $Q^{-j(r+h-1)}/16$. Two words differing first at position $p\le r+h-1$ have $j$th coordinates separated by at least $(1-1/(Q^j-1))Q^{-jp}$, which is larger. Thus the number of possible extensions of this prefix is at most $2^{O(d\log d)}$. No algorithm for finding endpoints is needed for this count.

There are only $O(d^2\log(dL))$ blocks. To see this, the lower envelope of the $d$ lines $m_i+ix$ on the whole real line changes slope at most $d-1$ times. At a start with unique minimizer, the line giving the second value meets the minimizing line at distance at most $\Delta$ from $r$ because their slopes differ by at least one. In that direction the minimizing line must cease to minimize by the meeting point. A tie already occurs at a breakpoint. Hence starts with $\Delta<2$ lie within two of some breakpoint. For $2^u\le\Delta<2^{u+1}$, $u\ge1$, and $\Delta<dL$, all starts lie within $2^{u+1}$ of a breakpoint. Any two such starts are separated by at least $2^u/(2d)$ since the earlier block has at least that length unless it ends the word. This gives $O(d)$ starts per breakpoint per scale. A block with $\Delta\ge dL$ has length at least $L$ before truncation and is terminal. Multiplying the extension bounds and summing over the initial choices proves the claim.

## Near-linear verification without an oracle

We construct a set $S_{n,L}$ with

$$
B_{\tau/128}\ \subseteq\ S_{n,L}\ \subseteq\ B_\tau.
$$

Use $q=T+\lceil\log_2(4096dK)\rceil$. Guess the triple, a chart and a point $x$ on its grid of mesh $2^{-q}$ in the rational box. Test

$$
\|G(x)-t(a)\|_\infty\le\tau/2 .
$$

In addition require a radial endpoint, or guess a vector $z\in[-1,1]^d$ on the same grid and test

$$
\|z\|_2\ge1/2,\qquad \|DG(x)z\|_2\le\tau/32.
$$

All tests use rational arithmetic after squaring the Euclidean norms. Soundness follows since $DG=DF\,D\phi$ and $\|D\phi\,z\|_2\ge1/16$, so the vector test implies $\sigma_{\min}(DF)\le\tau/2$.

For completeness choose a chart over a point witnessing badness at $\tau/128$. Keep radial endpoints fixed. If needed, the least singular value of $DG$ there is at most $\tau/128$ by applying $(D\phi)^{-1}$ to a minimizing unit vector for $DF$ and normalizing. Round both the box point and a minimizing unit vector for $DG$ on the grid within Euclidean distance $\epsilon_0=\sqrt d\,2^{-q}$. The vector retains norm at least $1/2$. Since $\|DG\|\le K$ and $\|D^2G\|\le2K$, the image error due to rounding is at most $K\epsilon_0$ and the derivative times vector error is at most $3K\epsilon_0$. These errors fit in the displayed tolerances.

For a fixed word the certificate can be guessed and checked in

$$
L(n+\log L)^{O(1)}
$$

bit steps. Here are details to control the dependence on $L$. Form the integers $2^T t_i(a)$ by copying the bits to positions $T-bir$ counted from the low end. The matrix products of HY (3.4) and (6.11) use polynomially many elementary factors in $n$, each with a common denominator and numerators of $O(q+1)$ bits at a grid point. For a differentiated factor the denominator can be squared. Multiply integer numerator matrices and multiply their scalar denominators separately. Intermediate lengths are bounded by the sum of factor bit lengths plus $O(\log n)$ per factor for matrix summation. Differentiating by the product rule uses polynomially many such products. Clearing denominators across these products, norm tests and comparisons keeps every integer length at $L(n+\log L)^{O(1)}$. There are only $n^{O(1)}$ arithmetic operations, apart from bit copying and counters. The multitape integer multiplication bound of [Harvey and van der Hoeven](https://doi.org/10.4007/annals.2021.193.2.4) proves the time estimate.

The same computation gives a bounded quadratic integer system. For clarity, the external inputs are the ordinary binary integer $[a]$ and the $d$ dilations $2^T t_i(a)$. The triple, signs and finite control of the rank-dependent construction use polynomially many Boolean gates in $n$. One can retain Boolean variables by imposing $u(u-1)=0$, encode AND by multiplication and NOT by $1-u$, and select a scalar with $u v+(1-u)w$. Use a variable for each integer arithmetic output, including intermediate products. Cleared comparisons are affine in these outputs. A disjunction between the radial tests and the vector test can use Boolean selector variables multiplying each selected constraint after naming its two sides. Every variable is bounded by the bit estimate above. Constants that are powers of two can be built by repeated squaring, with $O(\log(q+1))$ gates each. Thus the total variable and monomial counts are $(n+\log L)^{O(1)}$. This describes the verification relation on externally supplied dilations. It does not encode the dilation operation by a fixed number of polynomial equations.

## Isolation and the counting implication

For every $a\in S_{n,L}$ there is a prime $p$ such that $[a]\bmod p$ isolates $a$ among these words and

$$
\log_2 p=O(d^3\log d\,\log(dL)).
$$

Indeed each nonzero difference from another word excludes at most $L$ primes. For $N=1+L|S_{n,L}|$ there are more than $N$ primes up to $2m$ with $m=16(N+1)^2$. The central binomial coefficient is at least $2^m$ and each prime power dividing it is at most $2m$ by the factorial valuation formula. Consequently the number of primes is at least $m/\log_2(2m)>N$. This is the residue isolation method of HY Appendix A.

The printer takes advice $(n,p,r)$, guesses $a$ and a certificate for $S_{n,L}$ and tests $[a]=p h+r$ for a guessed integer $0\le h<2^L$. On success it prints $a$. For the isolating advice $r=[a]\bmod p$ it prints precisely the selected word on every accepting path. It need not verify that the advice is isolating. The congruence test adds one integer product, and the time bound remains $L(n+\log L)^{O(1)}$.

Fix any unambiguously constructible family and any positive integer $D$. Put $L(n)=2^{D\lceil\log_2 n\rceil}$. If $f_{L(n)}$ lies outside $B_{\tau/128}$ for all large $n$, its construction followed by the HY predicate with target $t(f_{L(n)})$ and scale $\tau/128$ counts the coefficient exactly. A counting witness includes the unique accepting construction path, hence contributes no unwanted multiplicity. Standard zero padding makes all bit lengths a fixed polynomial in the input size. Finitely many smaller ranks can use a finite lookup table. This would give the required uniform $\#\mathrm P$ rule.

Thus failure of membership forces infinitely many bad ranks for every $D$, and each supplies isolating advice for the same machine. Take $D$ successively tending to infinity, each time choosing a larger length from those ranks. Since $n\le L^{1/D}$, the advice length is $L^{o(1)}$, the time is $L^{1+o(1)}$ and the quadratic description has the asserted size. This proves the theorem.

## Remaining obstacle

The isolating residue is existential. Several certificates can establish membership of its unique word. Counting those certificates would generally multiply a Schubert coefficient. The proof neither constructs an unconditionally hard family nor removes that multiplicity, so the full uniform counting question remains open here.

[Back to overview](README.md)

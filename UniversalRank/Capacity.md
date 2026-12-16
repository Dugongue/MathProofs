# A sharp square-root separation for entanglement-assisted zero-error communication

On a binary cube of $N=2^n$ vertices, prescribe some positive Hamming distances at which two words can be distinguished. All other pairs are confusable. How large can the Lovász number be when only a few distances distinguish?

**Theorem 1.** For every $\varepsilon>0$ there is a constant $m$ such that, for all sufficiently large $n$, one can choose at most $m$ distinguishing distances so that the resulting graph $G$ satisfies

$$
\vartheta(G)\ge\vartheta'(G)\ge N^{1/2-\varepsilon},
\qquad \Theta_{\ast}(G)\le(\log N)^{O_\varepsilon(1)}.
$$

Here $\vartheta'$ is Schrijver's strengthening of the Lovász bound and $\Theta_{\ast}$ is the entanglement-assisted Shannon capacity in multiplicative units. The same graphs have scalar Haemers bound $N^{o(1)}$ uniformly over **all fields**, and polylogarithmic bound over each fixed field.

**Theorem 2.** On every binary cube with $o(n)$ distinguishing distances one has

$$
\vartheta(G)\le N^{1/2+o(1)} .
$$

Thus the separation exponent $1/2$ is optimal in the stated class, including when entanglement assistance is allowed. Section 5 gives a quantitative sequence approaching the exponent, simultaneously over all fields. We do not claim an upper bound of this order for general graphs.

[Li](https://arxiv.org/abs/2612.15316) showed that the entanglement-assisted capacity can be strictly less than the Lovász number. We use his fitting matrix bound. The construction here chooses several distances whose eigenvalues compensate for one another. The rate at which the distances approach the middle of the cube is controlled by the turning point of the binary Krawtchouk recurrence. The converse uses polynomial interpolation near the middle frequencies. For context on related spectral estimates see [Mergen on Johnson and Hamming graphs](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-capacity-complement-product.pdf).

## 1. Parameters and a fitting matrix bound

Graphs are finite, simple and nonempty. Equal or adjacent inputs are confusable. In the strong product confusability must hold in every coordinate. An entanglement-assisted code of size $M$ has positive semidefinite matrices $\rho_{ix}$ indexed by message $i$ and channel letter $x$, on a common finite-dimensional complex space. They sum over $x$ to the same density matrix $\rho$ for each $i$. For different messages $i,j$ and confusable $x,y$ one requires $\rho_{ix}\rho_{jy}=0$. We use the standard matrix formulation of the model as in [Li, Section II](https://arxiv.org/pdf/2612.15316). The supremum of the $k$th roots of maximum code sizes for the strong powers $G^k$ is $\Theta_{\ast}(G)$.

A fitting matrix has diagonal one and vanishes on distinct nonadjacent pairs. Its minimum rank over a field is the scalar Haemers bound. For any Hermitian fitting matrix $F$, Li's Theorem 7 and Proposition 9 give

$$
\Theta_{\ast}(G)\le \operatorname{rank}(F)\max_x |F|_{xx},
\qquad |F|=(F^2)^{1/2}.
\tag{1}
$$

We give a direct verification. Restrict to the support of $\rho$, let $E_{ix}=\rho^{-1/2}\rho_{ix}\rho^{-1/2}$, and write $v_x=|F|^{1/2}e_x$. With $c=\max_x\|v_x\|^2$ set

$$
S=\operatorname{sign}(F)\otimes\rho,\qquad
X_i=\sum_x v_xv_x^{\ast}\otimes E_{ix}.
$$

Then $0\preceq X_i\preceq cI$, $\operatorname{Tr}(SX_i)=1$, and $X_i S X_j=0$ for $i\ne j$. The last assertion holds termwise since $v_x^{\ast}\operatorname{sign}(F)v_y=F_{xy}$ and $E_{ix}\rho E_{jy}=0$ on confusable pairs for distinct messages.

For each positive eigenvalue $\lambda$ of $X_i^{1/2} S X_i^{1/2}$ take a corresponding unit eigenvector $u$, using orthonormal lists, and put the columns $X_i^{1/2}u$ into a matrix $Y$ over all messages. Then $Y^{\ast}SY$ is the positive diagonal matrix of the selected eigenvalues. Indeed the ranges of $X_i$ and $X_i^{1/2}$ agree. These eigenvalues sum to at least $M$ by the trace identities. The columns are independent and their squared norms are at most $c$. Thus every diagonal entry of $(Y^{\ast}Y)^{-1}$ is at least $1/c$ by Cauchy–Schwarz, giving

$$
M/c\le\operatorname{Tr}\big(SY(Y^{\ast}Y)^{-1}Y^{\ast}\big)
\le\operatorname{Tr}|S|=\operatorname{rank}(F).
$$

Apply this to tensor powers of $F$ to obtain (1).

We use the semidefinite formulation of [the Lovász number](https://arxiv.org/abs/math/9312214), maximizing the sum of entries of a positive semidefinite matrix of trace one vanishing on edges. For $\vartheta'$ also require entrywise nonnegativity. All logarithms below are natural.

## 2. Few distances give small code sizes

For a fixed set $D$ of at most $m$ distinguishing distances, all at least $c_0 n$ for a fixed $c_0>0$, let $u$ denote the distance between two strings. Use the symmetric fitting matrix

$$
F_{xy}=\prod_{d\in D}(1-u/d).
$$

Every row is a polynomial of degree at most $m$ in the column bits, so the rank is at most $\sum_{i=0}^m\binom ni$. The entries are bounded in magnitude by $(1+1/c_0)^m$. Cube translations preserve $F$, hence also $|F|$, so each diagonal entry of the latter equals its trace divided by $N$. This is at most $\sqrt{\operatorname{rank}(F)}\,\|F\|_{\mathrm F}/N$ by Cauchy–Schwarz on singular values. Equation (1) therefore gives a polynomial bound in $n$.

We shall take each distance to be twice the product of two distinct odd primes of order $\sqrt n$. Over characteristic $p>0$ a fitting matrix is still available. For each $d$ use the preceding linear factor if $p\nmid d$. If $p\mid d$, use instead

$$
1-\binom up/\binom dp .
$$

The denominator is nonzero modulo $p$ since the distance is squarefree, by comparing the coefficient of $z^p$ in $(1+z)^d=(1+z^p)^{d/p}$ in the field. Each numerator is an elementary symmetric function of the mismatch bits. Thus the degree of the product is $O_m(\sqrt n)$ uniformly over fields, or $O_{m,p}(1)$ over any fixed field. Counting multilinear monomials gives the rank claims.

## 3. A positive eigenvalue estimate

Write $A_d$ for the cube distance matrix, $K_d(s)=[z^d] (1+z)^{n-s}(1-z)^s$ and $r_d(s)=K_d(s)/\binom nd$. These are respectively the eigenvalues of $A_d$ and its row normalization at Walsh characters of weight $s$, by expanding the product. From the trace of the square of $A_d$,

$$
|r_d(s)|\le \sqrt{\frac{2^n}{\binom nd\binom ns}} .
\tag{2}
$$

For $0\le \sigma=s/n\le1/2$ set

$$
a=a(\sigma)=\tfrac12-\sqrt{\sigma(1-\sigma)},\qquad
z(x,\sigma)=\frac{1-2\sigma+\sqrt{(1-2\sigma)^2-4x(1-x)}}{2(1-x)}
\quad(0\le x\le a).
$$

For $0\le d/n=\lambda\le a$, when $\sigma<1/2$,

$$
r_d(s)\ge \exp\left(n\int_0^\lambda\log z(x,\sigma)\,dx\right)>0 .
\tag{3}
$$

Indeed the generating function gives

$$
(n-i)r_{i+1}(s)=(n-2s)r_i(s)-i r_{i-1}(s).
$$

The larger root $z$ of $(1-x)z^2-(1-2\sigma)z+x=0$ decreases weakly in $x$ up to $a$, by implicit differentiation since $z\le1$. Starting at $r_1/r_0=1-2\sigma$, the recurrence therefore gives $r_{i+1}/r_i\ge z(i/n,\sigma)$ for every step in (3). Multiply and use the left Riemann sum.

Let $H(x)=-x\log x-(1-x)\log(1-x)$ with the continuous endpoint convention, and $E(\sigma)=(\log 2-H(\sigma))/2$. The crucial identity is

$$
\int_0^a\log z(x,\sigma)\,dx=E(\sigma)-H(a)/2 .
\tag{4}
$$

For $0<\sigma<1/2$, the endpoint integrand is $\tfrac12\log(a/(1-a))=-H'(a)/2$. Differentiating inside the integral contributes

$$
-2\int_0^a \frac{dx}{\sqrt{(1-2\sigma)^2-4x(1-x)}}
=-\operatorname{arcosh}\left(\frac1{2\sqrt{\sigma(1-\sigma)}}\right)
=-H'(\sigma)/2.
$$

This differentiation is justified on compact subintervals of $0<\sigma<1/2$ by first stopping at $a-\xi$ and passing to the limit. The omitted derivative integral is uniformly $O(\sqrt\xi)$ and the endpoint terms converge uniformly. The two sides of (4) agree as $\sigma$ tends to zero, since $z$ tends to one and is bounded below by its endpoint value tending to one.

In particular, for any $0<\eta<1/10$ there is a constant $C_\eta$ such that whenever $\eta/2\le\lambda\le a\le1/2-\eta$,

$$
H(\lambda)/2+\int_0^\lambda\log z(x,\sigma)\,dx
\ge E(\sigma)-C_\eta(a-\lambda)^{3/2}.
\tag{5}
$$

Indeed the derivative on the left with respect to $\lambda$ is
$\log\big(z(\lambda,\sigma)\sqrt{(1-\lambda)/\lambda}\big)$. It vanishes at $a$ and is bounded in magnitude by a constant times $\sqrt{a-\lambda}$ on this range by the square root formula. Integrate from $\lambda$ to $a$.

## 4. Combining the distances

Fix a small $\eta>0$ as above. Since $a(\sigma)$ decreases continuously from $1/2$ to zero, the quantity

$$
b_\eta=\eta+\max\{E(\sigma):0\le\sigma\le1/2,\ a(\sigma)\le\eta\}
$$

tends to zero with $\eta$. Divide the interval from $3\eta/4$ to $1/2-2\eta$ into $m-1$ equal steps of length $h$, with $m$ large enough that $h<\eta/10$. Index the mesh points from 1 to $m$. For each point choose an even distance $d_j$ as in Section 2 so that $\lambda_j=d_j/n$ differs from the point by less than $h/10$. Indeed at a point $x$ choose distinct primes in a sufficiently short fixed relative interval about $\sqrt{nx/2}$ by the prime number theorem. The resulting distances are strictly increasing, all in $[\eta n/2,(1/2-\eta)n]$.

Put $\gamma=(4^{3/2} C_\eta+1)h^{3/2}$ and

$$
w_j=\exp\big(n(H(\lambda_j)/2-b_\eta-j\gamma)\big),
\qquad M=I+\sum_{j=1}^m w_j A_{d_j}/\binom n{d_j}.
$$

We claim $M$ is positive semidefinite for all sufficiently large $n$. By evenness $r_{d_j}(n-s)=r_{d_j}(s)$, so consider only $s\le n/2$. Equations (2) and the elementary bound $\binom ni\ge \exp(nH(i/n))/(n+1)$ give

$$
|w_j r_{d_j}(s)|\le(n+1)\exp\big(n(E(\sigma)-b_\eta-j\gamma)\big).
\tag{6}
$$

If $a\le\eta$, the sum of these bounds tends uniformly to zero, so the identity term suffices. If $a\ge\lambda_m$, all terms are positive by (3).

For $\eta<a<\lambda_m$, choose $i$ largest with $\lambda_i\le a$. It exists by the mesh choice and $a-\lambda_i\le 2h$. All terms through $i$ are positive. By (3) and (5) the term at $i$ is at least

$$
\exp\big(n(E(\sigma)-b_\eta-i\gamma-C_\eta(2h)^{3/2})\big).
$$

This dominates the sum of (6) for $j>i$, since $\gamma>C_\eta(2h)^{3/2}$ and $m$ is fixed. All frequencies are covered, proving the claim.

The matrix $M/N$ is feasible for Schrijver's number and its objective is the row sum $1+\sum_j w_j$. In particular

$$
\frac{\log\vartheta'(G)}n
\ge H(1/2-3\eta)/2-b_\eta-m\gamma.
$$

First choose $\eta$ small and then $m$ large, since $m\gamma=O_\eta(\sqrt h)$. This makes the right side at least $(1/2-\varepsilon)\log 2$, proving Theorem 1.

## 5. One sequence and a uniform error bound

There are graphs on each sufficiently large cube satisfying

$$
\begin{aligned}
\log\vartheta'(G)&\ge (n/2)\log 2-O(n^{7/8}),\\
\log\Theta_{\ast}(G)&=O(n^{3/8}\log n),\\
\sup_F\log\operatorname{minrank}_F(G)&=O(n^{7/8}\log n).
\end{aligned}
$$

Here $\operatorname{minrank}$ denotes scalar fitting rank and $F$ runs over all fields.

Take $\eta=n^{-1/8}$ and $m=\lceil n^{3/8}\rceil$ in Section 4. In (5) one can use $C_\eta=2/\sqrt\eta$, since the derivative there equals

$$
\operatorname{arsinh}\sqrt{\frac{(a-\lambda)(1-a-\lambda)}{\lambda(1-\lambda)}}
\le 2\sqrt{(a-\lambda)/\eta}.
$$

Also $b_\eta=O(\eta)$ since $(1/2-\sigma)^2=a(1-a)$ and the entropy has a quadratic maximum. Now $h$ is of order $n^{-3/8}$ and $m\gamma=O(n^{-1/8})$. The comparisons in (6) still hold since $n\eta$ and $nh^{3/2}$ both dominate $\log(nm)$. The entropy loss at the last mesh point is $O(\eta^2)$.

For these varying meshes use a single prime $p$ between $\sqrt n$ and $2\sqrt n$, and round each target distance to the nearest positive multiple of $2p$. The error divided by $n$ is $O(n^{-1/2})< h/10$ for large $n$. Every distance equals $2p b$ with $2b<p$. Hence every exact prime power dividing any distance is at most $2\sqrt n$. For a field of characteristic $\ell$ and a distance divisible by $\ell$, let $q$ be the exact power of $\ell$ dividing it. Use $1-\binom uq/\binom dq$ as the factor in Section 2, with the same coefficient proof of a nonzero denominator. This yields total degree $O(n^{7/8})$ and the stated rank estimate. The Hermitian matrix still has degree at most $m$ and entries bounded by $(1+2/\eta)^m$. Thus (1) gives the second estimate and completes the construction.

## 6. Interpolation at the central frequencies

We prove Theorem 2. We can assume $n$ even and the distinguishing distances even. Indeed one may first extend the cube by one bit with the same list of distances, keeping the original graph as an induced subgraph. When odd distances occur, partition the even-dimensional cube into its two parity classes. The theta number is at most the sum for the two induced graphs, by splitting Gram vectors in a primal certificate into the two groups and using Cauchy–Schwarz with their respective traces. Both induced graphs embed in the full cube with just the even distinguishing distances. These reductions cost at most a factor of two in theta and one extra dimension.

Average a theta certificate over all bit flips and coordinate permutations. After multiplying by $N$, its matrix is $B=\sum_{d\in D_0}c_d A_d$ with $D_0$ the even distinguishing distances together with zero, $c_0=1$. The function on frequency strings

$$
f(\omega)=\sum_{d\in D_0} c_d K_d(|\omega|)
$$

is nonnegative with mean one by the eigenvalue description and trace. The objective is $f(0)$. Write $l=|D_0|-1=o(n)$. At every frequency within Hamming distance $l$ of a fixed string of weight $n/2$ we have

$$
f(\omega)\le 2^n/\binom n{|\omega|}=\exp(o(n)),
$$

uniformly, by nonnegativity and radial symmetry.

Let $A$ be the adjacency operator of the ordinary cube on the **frequency** strings. The function $K_d(|\omega|)$ is a sum of weight-$d$ Walsh characters, so it has eigenvalue $n-2d$ for $A$. Apply the operator

$$
\prod_{j\in D_0\setminus\{d\}}
\frac{A-(n-2j)I}{2(j-d)}
$$

to $f$ and evaluate at the chosen middle string. This uses only the controlled neighborhood. Each numerator has maximum absolute row sum at most $2n$. If $a$ distances in $D_0$ are smaller than $d$, the product of the absolute differences $|j-d|$ is at least $a!(l-a)!$. Consequently

$$
|c_d K_d(n/2)|\le \exp(o(n))\frac{(2n)^l}{l!}
=\exp(o(n)).
$$

The last estimate follows from $l\log(n/l)=o(n)$, with the empty product handled directly. At the middle frequency, $(1-z^2)^{n/2}$ gives
$|K_d(n/2)|=\binom{n/2}{d/2}$. Hence

$$
|c_d|K_d(0)\le\exp(o(n))\frac{\binom nd}{\binom{n/2}{d/2}}
\le\exp(o(n))\,2^{n/2}
$$

by the entropy estimates. Summing over $d$ proves Theorem 2.

## 7. The complementary separation

For completeness, on the same examples the fractional Haemers bound of $\overline G$ is $N^{1-o(1)}$ uniformly over all fields, whereas $\vartheta(\overline G)\le N^{1/2+\varepsilon}$. In fact the diagonal of the strong product $G\overline G$ is an independent set of size $N$. A block fitting matrix with identity blocks of size $b$ on $\overline G$, tensored with the scalar fitting matrix of Section 2 on $G$, must have rank at least $bN$ by restriction to that set. Divide by $b$ and take the infimum over block representations as in [Bukh and Cox](https://arxiv.org/abs/1802.00476).

For theta, the matrix $M$ of Section 4 has diagonal one and is zero at distinct nonadjacent pairs of $\overline G$. With $W$ its row sum, it satisfies $M\succeq (W/N)J$ by positivity and the constant eigenvector, where $J$ is all ones. Its inner product with any primal theta certificate of $\overline G$ is one. Therefore $\vartheta(\overline G)\le N/W$, as asserted.

All proofs are written arguments. The converse concerns sparse lists of distances on binary cubes. It leaves open how large the separation can be without that restriction.

# Integral relations on slices

We give a dual formulation of the comparison problem for **every** fixed nonzero integral target $S$.

## Setup

Work over the rationals with a fixed finite set of legs. The supply $T$ is integral and nonzero. Group corresponding legs in powers. A copy means one product of local maps applied to $T^{\otimes n}$, with the resulting tensors added. Write $S\lesssim T$ when for each $\epsilon>0$ and all large $n$, at most $2^{\epsilon n}$ copies give $S^{\otimes n}$ exactly. The least exact count $j_n$ is submultiplicative, so its rate $\rho=\inf_n n^{-1}\log_2 j_n$ is a limit. One nonzero input coordinate supplies any simple tensor. All logarithms are binary.

Use [Eto, Definitions 4.1–4.2 and Theorem 4.3](https://arxiv.org/pdf/2612.39031#page=20). For $S\preceq_M T$, for every $\epsilon>0$ and integer $c\ge1$, some $K$ works for all large $n$ in
$$
 S^{\otimes n}=M+G+L,\qquad
 G\in 2^{cn}\mathbb Z^{\rm format},\qquad \|L\|_\infty\le2^{-cn}.
$$
Here $M$ uses at most $2^{\epsilon n}$ copies with dyadic local entries of magnitude and reduced denominator at most $2^{Kn}$. On integral tensors this agrees with the arithmetic comparison in (QX).

Fix one distinguished leg. Let $E\subseteq\mathbb Q^N$ be the span of the target slices on it. Here $N$ is the product of all other output dimensions. A list consists of $J$ images of $T^{\otimes n}$ in the target format by matrices with entries in $\{0,1,-1\}$. Let $U$ be the joint rational span of all their distinguished-leg slices. Define
$$
 \lambda(U,E)=\min\{\|y\|_1:y\in\mathbb Z^N,\ y\perp U,\ y\not\perp E\},
 \qquad\min\varnothing=\infty .
$$

**Theorem 1.** For every choice of distinguished leg the following tests are exact.

* $S\preceq_M T$ iff for every $\epsilon>0$ and $c\ge1$, for all large $n$ there exists a list of length at most $2^{\epsilon n}$ with $\lambda>2^{cn}$.
* $S\lesssim T$ iff for every $\epsilon>0$, for all large $n$ there exists such a list with $\lambda=\infty$, equivalently $E\subseteq U$.

Thus a test on any one leg implies the corresponding tests on all legs. The lists can change.

## Finite approximation lemma

Let $H=(U_{\mathbb R}+\mathbb Z^N)/\mathbb Z^N$. It is compact as the image of a torus under the integral matrix of list slices. Its annihilator is $U^\perp\cap\mathbb Z^N$. Fix $0<\delta\le1/2$. If
$$
 \lambda>N\lceil\sqrt N/\delta\rceil,
$$
every point of $E_{\mathbb R}$ is within sup distance strictly less than $\delta$ of $H$ modulo the integer lattice. Conversely uniform distance at most $\delta$ implies $\lambda\ge1/(2\delta)$ by taking a point pairing to $1/2$ with a detecting vector.

For sufficiency set $B=\lceil\sqrt N/\delta\rceil$, $a_j=\sin(\pi j/(B+1))$ for $1\le j\le B$ and zero otherwise. The Fourier coefficients $b_l=\sum_j a_j a_{j+l}$ of
$f(t)=|\sum_j a_j e^{2\pi ijt}|^2$ are nonnegative. The sine recurrence, with inequality outside the support, gives
$(b_{l-1}+b_{l+1})/2\ge\cos(\pi/(B+1)) b_l$.
Use the trigonometric polynomial
$$
 K(t)=\left(\sin^2(\pi\delta)-\sum_i\sin^2(\pi t_i)\right)\prod_i f(t_i).
$$
It is nonpositive outside the open $\delta$ box around zero on the torus. Its coefficient at $y$ is at least
$$
 [\sin^2(\pi\delta)-N\sin^2(\pi/(2(B+1)))]\prod_i b_{y_i},
$$
nonnegative with strictly positive constant term since $\sin(\pi\delta)\ge2\delta$. All frequencies have length at most $NB$. In the Haar average of $K(t-e)$ over $H$, for $e\in E_{\mathbb R}$, every surviving frequency annihilates $e$. Thus the average is positive, proving the lemma.

## Proof of Theorem 1

Expand all local maps of a modular witness at precision $c'>c+1+\log\|S\|_\infty$ in signed binary using $O(n)$ places. Multilinearity gives a list with polynomial overhead, absorbed using $\epsilon/2$ initially. Every slice of $M$ belongs to $U$. Pairing an integral $y\perp U$ of length at most $2^{cn}$ with a target slice gives an integer within $2^{(c-c')n}$ of a multiple of $2^{c'n}$. It equals that multiple. Its magnitude is strictly below $2^{c'n}$, so it vanishes.

For exact comparison pick a fixed block length attaining rate below $\epsilon/2$. Clear denominators on each leg across the full list by a common multiple. Tensor blocks and handle the bounded remainder the same way. The scalar multiplying the target is nonzero and the entries of the resulting integral maps have $O(n)$ bits. The same expansion yields $E\subseteq U$.

Conversely, for infinite $\lambda$, rational linear algebra gives inclusion. Every target slice can be assembled independently from the list slices by changing the matrix on the distinguished leg of each list member. This gives the exact count $J$.

For the finite threshold fix $p=cn$, $\delta=2^{-2p-1}$. Choose a threshold exponent large enough for the finite lemma, possible because $N$ is at most exponential. For each target slice $s$ apply the lemma to $s/2^p$. Express the approximant using list slices with real coefficients in $[0,1)$, reducing coefficients modulo integers. Multiply by $2^p$. The error is less than $2^{-p-1}$ modulo $2^p$. Round each scaled coefficient to a dyadic of denominator $2^b$, choosing
$$
 b=p+2+\left\lceil\log(1+Jd\|T\|_1^n)\right\rceil
$$
where $d$ is the distinguished output dimension. There are $Jd$ terms of sup norm at most $\|T\|_1^n$, so the error remains below $2^{-p}$. Compose these row combinations with the distinguished ternary matrices. Their entries have magnitude at most $d(2^p+1)$ and denominator at most $2^b$. This is a modular witness. In particular the new height exponent is bounded linearly in $1+c+\epsilon$ with constants depending only on the fixed formats and tensors. $\square$

The same list and unchanged maps off the distinguished leg work for arbitrary real rows $e\in E_{\mathbb R}$, each with its own modulus $1\le q\le2^p$. Apply the lemma to $e/q$ and scale by $q$ before rounding. Neither the list nor the height bound depends on the chosen rows.

## A limit to the argument

For the two equal wires put $S=T=X_2$ and $D=2^n$. Write the pairs as $aa',bb'$, with distinguished leg $a$. Set $A_0=I_D$ and $A_j=E_{1,j+1}$ for $1\le j\le h=n^2$ and large $n$. The $h$ images
$$
 I_D\otimes(A_j-2A_{j+1}),\qquad 0\le j<h,
$$
are each ternary images. For $j=0$ use $(I_D-E_{12})^2$ on the second wire. For $j>0$ factor the indicated row as the sum of three signed coordinate rows, using three input coordinates with the same first endpoint.

An integral annihilator, written as matrices $y_i$ on the second wire for each $a'$ index, satisfies
$\langle y_i,I_D\rangle=2^h\langle y_i,A_h\rangle$. Thus finite nonzero detection costs at least $2^h$. It is possible by putting $2^h$ in one diagonal position and $2^{h-j}$ at the entries of $A_j$ in one matrix, taking everything else zero. In fact $U\cap E=0$ by the triangular relations on the $A_j$. Another list of length one captures the target exactly.

Consequently bounded entries, genuine tensor powers, and polynomial list length do not give an exponential upper bound on finite $\lambda$ for individual lists. A proof via Theorem 1 would need to exploit freedom to replace the list or use more structure.

## Sparse block lengths suffice

The modular test in Theorem 1 is unchanged if “for all large $n$” is replaced by “for arbitrarily large $n$”. The cheap maps need only exist along a sequence depending on the requested precision and rate.

To see this, let a block have length $b$. Choose $r$ linearly independent integral list slices spanning $U$, of sup norm at most $Q=\|T\|_1^b$. Suppose the finite lemma gives accuracy $\delta=2^{-Ab}$ uniformly on $E_{\mathbb R}$, for $A$ as large a fixed constant as desired. Subdivide each segment from zero to an integral target slice $s$ into steps of sup norm at most $\delta$. Write each node within $\delta$ of $u+z$ with $z$ integral and $u$ a combination of the chosen basis with coefficients in $[0,1)$, using $u=0$ and the nodes themselves as $z$ at the endpoints. Consecutive differences of the $z$ sum to $s$. Each difference is a vector in $U$ of norm at most $2rQ$ plus an error of norm at most **three** times $\delta$, including the length of the step.

On $m$ blocks let $F$ be the sum of tensor product spaces with $U$ on all but at most $t=\lfloor\gamma m\rfloor$ factors and full space elsewhere, $0<\gamma<1$. An integral relation killing $F$ but detecting a target product detects at least one product of the integral differences. Its value there has magnitude at least one. In the expansion of that product each surviving term uses at least $t+1$ errors. Thus for $3\delta<1$,
$$
 \lambda(F,E^{\otimes m})\ge
 (2\max(1,2rQ))^{-m}(3\delta)^{-t-1}.
$$
This also holds with a bounded remainder block, taking full space on the remainder, since its target slices are sums of signed coordinate vectors.

The full space on one block is available using at most $2^{Cb}$ ternary images, by isolating a nonzero input coordinate and sending it to each output position. Here $C$ is format dependent. Thus the list cost is bounded by $2^m J^m 2^{Cb(t+1)}$, also covering a remainder shorter than $b$. For desired rate $\epsilon$ first take the block rate below $\min(1,\epsilon/4)$ and $C\gamma<\epsilon/4$. Since $r\le Jd$, $\log(2\max(1,2rQ))=O(b)$ with constant independent of $A$. Choose $A$ large enough that $\gamma(A-\log 3)$ exceeds this constant plus the requested threshold exponent and one. Then take a sufficiently long available block, using the finite lemma with a sufficiently high threshold. The bounds give the test for every sufficiently large total length $mb+r_0$ with $0\le r_0<b$. The exact analogue follows directly by tensoring a capturing list.

## A volume bound in the two-wire case

Take equal dimensions $D=2^{kn}$ and remove one-letter helpers. Let $s_i=e_i\otimes I_D$ be the target slices and $U$ any rational subspace containing the slices of $M$. Let $r=\dim U$, $t=\dim(U\cap E)$ and $\Delta(U)$ the Euclidean covolume of $U\cap\mathbb Z^{D^3}$ in $U$. With $p=cn$, write $W=S^{\otimes n}-G=M+L$ and $G_0=2^{-p}G$. Let $\ell$ be the dimension added to $U$ by all slices of $W,G_0$. Take $u$ independent slices of $W$ modulo $U$ spanning its contribution, and $v=\ell-u$ further slices from $G_0$. Then $\ell\ge D-t$. Put $R=r+\ell$. For $\ell>0$,
$$
 \log\Delta(U)\ \ge\ p\ell-\tfrac u2\log R
       -\tfrac v2\log(R/v)-v\log(1+\sqrt v\,2^{-p})
$$
with the $v$ terms omitted if zero.

Indeed project to $R$ coordinates preserving independence of the chosen columns and an integral lattice basis of $U$. The resulting integer determinant is nonzero. Its absolute value is at most $\Delta(U)$ times the product of lengths of the added columns projected orthogonally off the projected $U$, by volume contraction and Hadamard's inequality. Each $W$ length is at most $\sqrt R\,2^{-p}$. For $G_0$ the root mean square length is at most $2^{-p}(\sqrt{R/v}+\sqrt R\,2^{-p})$ by the triangle inequality and disjoint supports of the $s_i$. Apply arithmetic-geometric means.

For a list with $J=2^{o(n)}$, $r\le JD$. If $c>k/2$ and $\log\Delta(U)\le(c-k/2-\eta)nD$ for fixed $\eta>0$, the inequality gives $t=\Omega(D)$, since $v\log(R/v)=o(nD)$. More generally $t=D\,2^{-o(n)}$ suffices for exact comparison at vanishing list rate. Apply the independent row combinations to a basis of $U\cap E$, and compress $a'$ to obtain $I_t\otimes I_D$. At most $\lceil D/t\rceil$ translates complete the target.

Another sufficient test uses any row pivot set of size $r$ in a column basis for $U$. Each other row gives one primitive integral dependence supported on that row and the pivots. These span $U^\perp$ over the rationals. If all but $h$ of them have length below $2^{p-1}$, then $t\ge D-h$ for $p\ge2$, by the integer pairing argument for the zero-one target. Thus failure forces many independent long relations for every pivot choice of every cheap list spanning such an image.

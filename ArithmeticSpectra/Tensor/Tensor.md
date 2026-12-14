# Preparing a number-field catalyst with two simultaneous errors

[Eto, Sections 4–6](https://hexagonmath.org/pdf/2612.01637v1) explains how geometry prices a shared index and why bounds at different places must interact. We apply a related two-error inequality to the multiplication tensor of a number field. A complex change of coordinates diagonalizes this tensor, but can destroy the arithmetic conditions on the errors. The argument below uses a normalized field trace and one common integer multiplier to repair that problem.

## Statement

Let $E/\mathbb Q$ have degree $d$, fix an integral basis, and let $M$ be the tensor of multiplication in $E$, in output, input-dual, input-dual order. Write $V$ for the matrix whose rows evaluate that basis at all complex embeddings, and put

$$
 B=V\otimes V^{-\mathsf T}\otimes V^{-\mathsf T},\qquad
 BM=D_d=\sum_{i=1}^d e_i\otimes e_i\otimes e_i .
$$

The identity follows from coordinatewise multiplication in the split algebra. The inverse transposes are algebraic dual maps. Group like factors of powers and write $B_n=B^{\otimes n}$. Measure archimedean errors by $\|B_n L\|_F$, the Euclidean norm in embedding coordinates. In particular $\|B_n M^{\otimes n}\|_F=d^{n/2}$.

Place the three factors at three distinct points of a plane, with pairwise distances $\ell_{ij}$ and half-perimeter $\Delta=(\ell_{12}+\ell_{23}+\ell_{31})/2$. A wire of size $r$ between two sites is the two-factor diagonal of size $r$ and costs $\ell_{ij}\log_2 r$. Wire products allow arbitrary complex linear maps separately at each site, grouping all local spaces. Price a sum by the maximum cost of a summand.

Consider

$$
 M^{\otimes n}=Z_n+G_n+L_n,\qquad
 Z_n\in 2^{-b_n}\mathbb Z,\quad G_n\in2^{q_n}\mathbb Z
 \quad\text{entrywise},\qquad
 \|B_n L_n\|_F/d^{n/2}\longrightarrow0,
$$

with $b_n\ge0$ and $q_n\ge1$ integers. Individual summands producing $Z_n$ need not have rational coefficients. All logarithms below are binary.

1. **One wire product, unconditional.** If $\log(1+b_n)=o(n)$ and $\liminf q_n/n>\log|\operatorname{disc}(E)|$, the least asymptotic cost per copy is $\Delta\log d$.
2. **Sums, conditional.** Assume [OpenAI, Arithmetic tensor geometry, Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). If $(n+b_n)/q_n\to0$, the same cost holds even for $2^{o(n)}$ summands.

Each lower bound holds as a liminf for every qualifying sequence. An exact construction attains the rate as a limit in both cases. No hypothesis on zeros of zeta functions is used. For $d=1$ the claims follow at zero cost.

## Trace reduction

Let $K$ be the normal closure, $g=[K : \mathbb Q]$, $D=|\operatorname{disc}(E)|$. Each entry of $DB$ is integral over $\mathbb Z$. Indeed $V$ has algebraic integer entries, and the two inverse factors have combined denominator $(\det V)^2=\operatorname{disc}(E)$. For rational tensors $U$ define

$$
 A_n(U)=\frac1g\sum_{\sigma\in\mathrm{Gal}(K/\mathbb Q)}
           \sigma(B_n) U,\qquad H_n=gD^n .
$$

The conjugations just permute embedding rows, simultaneously on the three legs. Thus $A_n(M^{\otimes n})=D_{d^n}$ and $\|A_n(L_n)\|_F\le\|B_n L_n\|_F$. Here $L_n$ is rational by subtraction. The trace of an algebraic integer is integral, so $H_n A_n$ has integer matrix entries. Each of the $g$ summands in $A_n$ acts by local maps. Crucially $g$ is fixed even as $n$ grows.

Set

$$
 h_n=\lceil\log(nH_n)\rceil,\quad
 k_n=\lfloor 2^{h_n}/H_n\rfloor,\quad
 c_n=k_n H_n 2^{-h_n}.
$$

Then $0\le1-c_n<1/n$. Writing $N=d^n$ gives

$$
 D_N=Z'+G'+L',\quad Z'=c_n A_n(Z_n),\quad G'=c_n A_n(G_n),\quad
 L'=c_n A_n(L_n)+(1-c_n)D_N .
$$

The new denominator and congruence exponents are $b'=b_n+h_n$ and $q'=q_n-h_n$, respectively. The relative norm error $\epsilon=\|L'\|_F/\sqrt N$ tends to zero. This rescaling also removes the odd part of the denominator, which a bare power of two might never clear.

For the conditional claim, $b'/q'\to0$, $q'\ge1$ eventually. The number of restricted wire products increases by at most the factor $g$, with no increase in maximum cost. The cited corollary applied to $D_N=D_d^{\otimes n}$ proves the desired bound.

## Individual cuts without a preprint assumption

Here is the determinant argument, included to specify precisely the loss on cuts. It is the method of Theorem 2.1 in the same arithmetic tensor manuscript. Flatten $D_N$ at any one site and take the $N$ columns indexed by equal pairs. The result is $I_N$. On those columns set $J=I_N-L'=Z'+G'$, suppressing the flattening notation. Let $t=\operatorname{rank} J$ and $R=\operatorname{rank} Z'$ on this block. Restricting to the kernel of $J$ gives $N-t\le\epsilon^2N$.

For an invertible $t$-minor of $J$, expand by column multilinearity. Each surviving term uses at most $R$ columns of $Z'$. The determinant is a nonzero multiple of $2^{q'(t-R)-b'R}$ when $q'>0$. Its absolute value is at most $(1+\epsilon\sqrt{N/t})^t$ by the Frobenius triangle inequality on the minor and arithmetic-geometric mean on squared singular values. Consequently

$$
 R\ \ge\ t\,\frac{q'-\log(1+\epsilon\sqrt{N/t})}{q'+b'}.
$$

In particular it suffices that $q'\ge1$ eventually and $\log(1+b')=o(n)$. Then $R\ge d^n 2^{-o(n)}$. The stated precision hypothesis implies this sufficient condition. The original flattening of $Z_n$ has rank at least $R/g$ by the trace formula.

Let $x_{ij}$ be the total log dimension on edge $ij$ of one product producing $Z_n$. For every $i$ the sum of the two incident $x_{ij}$ is at least $n\log d-o(n)$ by the cut bound. Multiply these inequalities by the nonnegative numbers $(\ell_{ij}+\ell_{ik}-\ell_{jk})/2$ for $\{i,j,k\}=\{1,2,3\}$ and add. This yields total cost at least $n\Delta\log d-o(n)$. With different edge profiles in a sum, the largest terms for two cuts could be different. This last step alone would not establish the conditional claim.

## Exact upper bound

The standard progression-free construction suffices. For large $m$, a set $A\subseteq\{1,\ldots,m\}$ of size $m2^{-O(\sqrt{\log m})}$ with no nonconstant three-term progression exists by [Behrend's argument](https://pmc.ncbi.nlm.nih.gov/articles/PMC1078964/). Indeed take $s=\lfloor\sqrt{\log m}\rfloor$ digits below $a=\lfloor m^{1/s}/2\rfloor$ in base $2a$ and translate by one. The most frequent squared digit norm occurs at least $a^s/(1+sa^2)$ times. No addition carries occur, and a sphere has no nonconstant progression.

Use three wires with independent labels $i,j,k$ each in $[3m]$. Keep at the three respective sites just the incident pairs satisfying $j-i\in A$, $k-j\in A$, and $(k-i)/2\in A$. A surviving triple must have $j-i=k-j$. Conversely each $1\le i\le m$ and step in $A$ gives a surviving triple. Every retained pair belongs to at most one surviving triple. Relabel the local pair bases and project to any desired diagonal of size at most $m|A|$. Taking $\log m=\tfrac12 n\log d+O(\sqrt n)$ with sufficiently large positive correction gives $D_{d^n}$. Apply $B_n^{-1}$ locally to recover the exact integral tensor. The cost is $n\Delta\log d+O(\sqrt n)$.

## Why the error norm matters

**Counterexample.** In any fixed number field of degree $d\ge2$, ordinary coefficient Frobenius error in an arbitrarily chosen integral basis can give an asymptotic cost below any prescribed positive number, even for a single product with $G_n=0$ and $b_n=0$. The basis is chosen once before taking powers.

Extend $1$ to an integral basis $1,u,\ldots$ (it is primitive since the rational algebraic integers are the integers). Replace $u$ by $u+J$ for a large positive integer $J$. If $u^2=a+bu+\cdots$, then the constant coefficient of $(u+J)^2$ in the new basis is $a-bJ-J^2$. Every other structure constant is $O(J)$ by expansion. Hence the probability distribution proportional to squared entries of $M$ puts mass tending to one on a single entry.

Fix $0<\eta<1/2$ and choose the basis so this probability exceeds $1-\eta$. In $M^{\otimes n}$ retain only strings with at most $\eta n$ departures from that entry. The relative squared coefficient error tends to zero by the law of large numbers. The retained integral tensor is a sum of at most

$$
 2^{n(h_2(\eta)+\eta\log(d^3-1))+o(n)}
$$

coordinate products, where $h_2$ is binary entropy, by the binomial bound. A sum of $r$ simple tensors can be made from two wires of size $r$ meeting at one site, by enforcing equal labels there and using the prescribed vectors on all three legs. The cost rate tends to zero as $\eta$ tends to zero. Thus the embedding norm protects a genuinely arithmetic feature of the conclusion. It is independent of integral basis because the coordinate changes cancel those of $B$.

## Consequence for solution fields

For a fixed affine polynomial system $X/\mathbb Q$ with a geometric point, let $d_0$ be the least degree of a number field carrying a solution. The minimum of the rates above over those fixed fields is $\Delta\log d_0$. For simultaneous preparation of a witness to each of finitely many systems over one field, apply this to their product. The degree of a common solution field need not be the product of the individual minima.

Here is the precise connection to catalytic tensor restriction. Suppose the encoding of $X$ by a tensor pair has the following two properties.

* Every multiplication tensor $M_E$ of a solution field catalyses the conversion, returning unchanged.
* Every working catalyst restricts over $\mathbb Q$ to one such $M_E$.

These are the hypotheses supplied by the separate catalyst extraction argument in `TensorPrices/Catalysts.md`. Under them the minimum mode ranks are all $d_0$, since the flattenings of $M_E$ have rank $[E : \mathbb Q]$ by unitality. Every simultaneous minimizer is equivalent to a least-degree field tensor on its supporting spaces, since a restriction preserving all three mode ranks is invertible there. Thus the calculation prices preparation of independent copies of these minimal resources in their multiplication coordinates. It concerns the cost of preparing the returned resource. A single field tensor can still catalyse arbitrarily many conversions if the encoding allows reuse. No lower bound linear in the number of reuses follows.

For example, $X$ given by $x^2+1=0$ needs degree two. On a unit equilateral triangle, the minimum rate for preparing its field resource is $3/2$ bits of weighted wire per independent copy. In the basis $1,i$ the embedding matrix is a scalar multiple of a unitary matrix, so the standard relative Frobenius error already agrees with the embedding error. The shear construction explains how another integral basis changes the answer for the ordinary coefficient norm.

Run `python -B Check.py` with assertions enabled to check the trace conversion for the quadratic field of discriminant five through three copies and a small wire example. These finite tests do not certify the asymptotics.

The field trace reduction and the counterexample are informal arguments. No priority or independent formal verification is claimed.

# Prescribing finite zero-error gains with and without entanglement

For a graph $X$, write $\alpha(X)$ and $\alpha_*(X)$ for the largest ordinary and entanglement-assisted zero-error code sizes. Products are strong products. For graphs $X_1,\ldots,X_d$ put $X^v=\prod_i X_i^{v_i}$ and $|v|=\sum_i v_i$. The empty product is a singleton.

**Theorem.** Let $D$ be a finite down-set of $\mathbb N_0^d$ containing the unit vectors. Let $f:D\to[1,\infty)$ take value one at zero and the unit vectors and satisfy

$$
 f(v+w)\ge f(v)f(w)\qquad(v+w\in D).
$$

For every $\epsilon>0$ and every sufficiently large integer $T$, there are connected graphs of a common order $O_{D,f,\epsilon}(T)$, with a common Lovász number, such that for every $v\in D$,

$$
 (1-\epsilon) f(v)
 \le \frac{\alpha(X^v)}{T^{|v|}}
 \le \frac{\alpha_*(X^v)}{T^{|v|}}
 \le (1+\epsilon) f(v).
$$

Where $f(v)=1$ both ratios are **exactly one**. Where $f(v)>1$ both can be made strictly greater than one. Any finite list of such profiles on $D$ can share the same order, Lovász number and $T$.

For example, any upward closed collection of subsets of $[d]$ avoiding singletons and the empty set can specify exactly which coalitions have a strict gain, even if entanglement is allowed on the losing side and forbidden on the winning side. Take $D=\{0,1\}^d$ and $f(v)=2^{|v|}$ on the collection and one elsewhere.

**Delayed separation.** For every $k\ge1$, every $0<c_k<1/((k+1)(2k+1))$ and every sufficiently large order $n$, two connected graphs $X,Y$ have the same Lovász number and

$$
 \alpha(X^j)=\alpha_*(X^j)=\alpha(Y^j)=\alpha_*(Y^j)=T^j
 \quad(1\le j\le k),
 \qquad \alpha(Y^{k+1})^{1/(k+1)}>n^{c_k}\Theta_*(X).
$$

Here $\Theta_*(X)=\sup_{j\ge1}\alpha_*(X^j)^{1/j}=T$. Even all the assisted prefix counts and theta together miss a polynomial factor in the next ordinary per-use rate.

The ordinary prefix problem and stronger ordinary separation exponents appear in [Chen, Chen, Liang, Mao and Zuoning, *Shannon Capacity of Finite Graphs*](https://arxiv.org/abs/2612.24294). We combine the pattern argument of *Which block lengths attain Shannon capacity?* and its several-channel version with the binary cube construction of *A sharp square-root separation for entanglement-assisted zero-error communication*. The additional step is to put two different bounds on **the same probability masses** in an assisted code. Partitioning a list of ordinary words does not by itself justify this step for a quantum strategy.

## Two inequalities for one code

Letters are confusable when equal or adjacent. A join adds all cross edges. In each position offer a join of blocks $B$. Let $b$ be a pattern choosing one block per position. In the standard [Li](https://arxiv.org/abs/2612.15316) model, positive semidefinite matrices $A_{ix}$ for message $i$ and word $x$ sum over $x$ to a common density matrix $\rho$. For different messages and confusable words, $A_{ix} A_{jy}=0$. Restrict to the support of $\rho$. Write

$$
 m_b=\sum_i\sum_{x\text{ of pattern }b}\operatorname{Tr} A_{ix}.
$$

These masses sum to the number of messages. We claim

$$
 \sum_b\frac{m_b}{\prod_{B\in b}p(B)}\le1 \tag{1}
$$

for either of the following systems of positive prices, with occurrences counted separately.

1. Take $p(B)=\vartheta(B)$, the Lovász number.
2. For each block take a Hermitian matrix $S_B$ of trace norm one with a self-adjoint projection $Q_x$ per letter satisfying $Q_x S_B Q_y=0$ on distinguishable pairs and $\|Q_x S_B Q_x\|_1\ge1/p(B)$.

For the first system take real unit vectors $u_x$ for letters in each block orthogonal on distinguishable pairs and with squared overlap at least $1/p(B)$ with a unit handle. This is the [Lovász representation](https://doi.org/10.1109/TIT.1979.1055985). In each position identify the handles, using separate perpendicular spaces for the remaining components. Tensor over positions to obtain word vectors $u_x$ and handle $h$. Put $a_x=u_x^* h$ and

$$
 V_i=\sum_x a_x u_x\otimes A_{ix}\rho^{-1/2}
$$

in the tensor product with Hilbert–Schmidt space. The $V_i$ are mutually orthogonal by the two kinds of zeros. Their inner products with $h\otimes\rho^{1/2}$ are $s_i=\sum_x |a_x|^2\operatorname{Tr}A_{ix}$. Also $\|V_i\|^2\le s_i$. Indeed the row of blocks $\rho^{-1/2} A_{ix}^{1/2}$ has product with its adjoint equal to the identity. Right multiplication by its adjoint contracts the Hilbert–Schmidt norm of the row of blocks $a_x u_x\otimes A_{ix}^{1/2}$ and produces $V_i$. Bessel's inequality gives $\sum_i s_i\le1$, proving (1).

For the second system tensor all the $S_B$ in a position, extending a letter projection by identities on the other blocks. Then tensor over positions to get $S,Q_x$ for words. Trace norms multiply, so each compression has trace norm at least the reciprocal product price. For clarity we give the weighted trace argument from Li's method. Set

$$
 E_{ix}=\rho^{-1/2}A_{ix}\rho^{-1/2},\qquad
 R_i=\operatorname{proj}\left(\sum_x\operatorname{ran} Q_x\otimes\operatorname{ran} E_{ix}\right),\qquad W=S\otimes\rho.
$$

Then $R_i W R_j=0$ for $i\ne j$, since either $Q_x S Q_y=0$ or $E_{ix}\rho E_{jy}=0$. Consequently $\sum_i\|R_i W R_i\|_1\le\|W\|_1=1$. To see this, take orthonormal lists of positive compression eigenvectors within each range and concatenate them as columns of $Y$. Then $Y^*WY$ is positive diagonal, so the columns are independent. The diagonal of $(Y^*Y)^{-1}$ is at least one by Cauchy–Schwarz. Thus the sum of positive eigenvalues is at most $\operatorname{Tr}(WY(Y^*Y)^{-1}Y^*)\le\operatorname{Tr} W_+$. Repeat for $-W$.

Using $\operatorname{sign}(0)=0$, the operator $\sum_x\operatorname{sign}(Q_x S Q_x)\otimes E_{ix}$ is supported in $R_i$ and lies between $\pm I$ because $\sum_x E_{ix}=I$. Pairing with $W$ gives $\sum_x\|Q_x S Q_x\|_1\operatorname{Tr}A_{ix}$, at most $\|R_i W R_i\|_1$. This proves (1).

In either system disjoint copies multiply a price by the copy count, by direct sum with equal normalization. Tensor products multiply prices. An edgeless block of size $T$ has price $T$ in both systems. We use the usual theta laws for products, disjoint unions and joins. For joins, identifying handles gives the maximum of the individual values, since induced subgraphs give the reverse bound.

## Complementary blocks

For every small $\delta>0$ and all sufficiently large $N=2^n$ we use complementary graphs $G,H$ on $N$ letters with prices

| Block | First system | Second system |
|---|---|---|
| $G$ | $A\ge N^{1/2-\delta}$ | $N^\delta$ |
| $H$ | $N/A$ | $N$ |

The binary cube lemma below supplies $G$, with translation invariance giving the first column by the vertex-transitive complement identity of Lovász. The second price for $H$ is trivial. The product $GH$ has the diagonal ordinary code of size $N$.

For an integer $q$ use block $B_q=G^q$ if $q>0$, $H^{-q}$ if $q<0$, and a singleton if $q=0$. Set

$$
 c(q)=|q|/2-q/4.
$$

Given a positive reward $r$, offer $\lfloor T r N^{-c(q)}\rfloor$ disjoint copies of $B_q$ as one block. Thus the first and second prices divided by $T$ are at most

$$
 r(A/N^{1/4})^q,\qquad rN^{-q/4+\delta |q|},
 \tag{2}
$$

respectively. In particular, if a pattern has total label $Q=\sum q=0$, then the first product price divided by $T^{|v|}$ is at most the product of its rewards. Moreover one can pair every factor $G$ in the underlying powers with one of $H$ and use the diagonal codes. This gives an ordinary code of size exactly the first product price including the floors, because $\prod N^{c(q)}=N^{\sum |q|/2}$ in this case.

## Encoding the prescribed gains

Put $K=\max_{v\in D}|v|$. Each channel has a baseline edgeless block of size $T$ with label zero and reward one. For every $v$ with $f(v)>1$ take a list of $|v|$ positions containing channel $i$ exactly $v_i$ times. Give each position except the last a separate formal variable as label. Give the last position the negative sum of the preceding labels of that list. Offer each position as a block in its channel with reward $f(v)^{1/|v|}$. All blocks in a channel are joined.

Also offer one extra block in every channel with the same fresh label and reward one. Replace all variables by different powers of $2K+1$, starting at exponent zero, with the extra label at the highest exponent. In a pattern of length at most $K$, each formal coefficient has absolute value at most $K$. Reduction modulo the base and division successively prove that total label zero is equivalent to all coefficients zero. Such a pattern uses no extra block and consists of whole lists with multiplicities, plus baseline positions. Its product of rewards is at most $f(v)$ at channel count $v$, by repeated supermultiplicativity. Conversely a single full list realizes that target up to the floors, or the baseline realizes one.

Choose $\delta$ so small that $\delta<1/16$ and $\delta K\max |q|<1/16$. At a nonzero total label, at least one of the two normalized product prices is at most $N^{-3/16}$ times the reward product. Use the first if $Q<0$ and the second if $Q>0$. Fix $N$ large and then $T$ sufficiently large that all copy counts are positive. Reward products are bounded independently of $N,T$.

Take the convex combination of the two inequalities (1) with weights $1-N^{-1/16},N^{-1/16}$. For $Q\ne0$ the coefficient of $m_b/T^{|v|}$ exceeds one for large $N$. For $Q=0$ it is at least $(1-N^{-1/16})/f(v)$. When $f(v)=1$, every such pattern is entirely baseline, with coefficient exactly one. This proves the upper bounds since $f(v)/(1-N^{-1/16})\le(1+\epsilon)f(v)$ for large $N$. The ordinary diagonal construction proves the lower bounds, since the finitely many relative rounding errors tend to zero as $T$ increases for fixed $N$.

The extra block has strictly largest theta by (2) and the matching asymptotic for the first price as $T$ grows, since $A/N^{1/4}>1$ grows with $N$. Use the same extra label larger than all others for the entire finite family. Thus theta agrees throughout. All orders are $O(T)$ and at least two nonempty parts are joined. To equalize orders add universal vertices, a further joined clique of both prices one. Equivalently, in each product replace the new letters by a fixed old letter. This takes confusable pairs of images back to confusable pairs, so summing the associated positive matrices over preimages preserves every code. This finishes the theorem.

## Polynomial separation at the next use

In fact any $0<c_k<1/((k+1)(2k+1))$ works. Take $0<\eta<1/4$ small enough that
$$
 c_k(k+1/2)<1/(2(k+1))-\eta.
$$
Use the supply above with $0<\delta<\eta/(2k)$. Put $T=\lceil N^{k-1/2+\eta}\rceil$ and $u=\lfloor N^{k-1/2}\rfloor$. Let $U$ be the disjoint union of $u$ copies of $G$, and let $V=H^k$. Form $X$ by joining the edgeless block of size $T$ and $U$. Form $Y$ by joining $X$ and $V$. The common theta is $uA$, since this is at least $(1-o(1))N^{k-\delta}$, while $\vartheta(V)\le N^{k/2+k\delta}$. The second price of $U$ is at most $TN^{\delta-\eta}$, so $\Theta_*(X)=T$ by (1).

In a pattern for $Y$ of length at most $k$, let $a,b$ count occurrences of $U,V$. When $b=0<a$, the second product price divided by $T$ to the word length is at most $N^{(\delta-\eta)a}$. When $b\ge1$, we have $a<kb$ and the corresponding first price ratio is
$$
 (uA/T)^a((N/A)^k/T)^b
 \le N^{(a-(k-1)b)/2-\eta(a+b)+\delta(kb-a)}
 \le N^{-\eta(a+b)/2}.
$$
The average of the two inequalities (1) therefore bounds the total code size by the baseline exactly, since the pure baseline has coefficient one after normalization and every other coefficient exceeds one for large $N$.

At length $k+1$, use $k$ positions of $U$ and one of $V$. The diagonals give $u^k N^k$ ordinary words, a per-use rate of $(1-o(1))T N^{1/(2(k+1))-\eta}$. Both orders are at most $3N^{k+1/2}$. At target order $n$ take the largest power of two $N$ with $3N^{k+1/2}\le n$ and pad as before. The choice of $\eta$ gives the claimed gap. $\square$

## Binary cube lemma

Here are the details of the cube input from *A sharp square-root separation for entanglement-assisted zero-error communication*, specialized to the real matrices needed here. Distinguish exactly at a bounded number of even Hamming distances $d$ proportional to $n$. For distance $u$ between words use the fitting matrix $F_{xy}=\prod_d(1-u/d)$. It has rank polynomial in $n$ by multilinear expansion in the column bits, and bounded entries. By translation invariance $|F|_{xx}=\operatorname{Tr}|F|/N$ is polynomially bounded by Cauchy–Schwarz on the singular values. Use $S_G=\operatorname{sign}(F)/\operatorname{rank}F$ and projections onto the lines of $|F|^{1/2}e_x$. The compressions have norm $1/(\operatorname{rank}(F)|F|_{xx})$ and cross terms vanish as required.

Write $h$ for binary entropy in natural units, $\sigma=s/n\in[0,1/2]$, $a=1/2-\sqrt{\sigma(1-\sigma)}$, $E=(\log 2-h(\sigma))/2$. The distance-$d$ averaging operator $P_d$ has eigenvalue
$r_d(s)=[z^d]\big((1+z)^{n-s}(1-z)^s\big)/\binom nd$
on characters of weight $s$. Even distances give the same value at $n-s$. Taking the trace of $P_d^2$ gives

$$
 |r_d(s)|\le \sqrt{\frac{2^n}{\binom nd\binom ns}}\le(n+1)\exp(n(E-h(d/n)/2)).
$$

For $0<\lambda=d/n\le a$ the recurrence
$(n-i)r_{i+1}=(n-2s)r_i-i r_{i-1}$
gives $r_d\ge\exp(n\int_0^\lambda\log z(x)\,dx)$, where $z(x)$ is the larger root of $(1-x)z^2-(1-2\sigma)z+x=0$. Indeed it decreases weakly up to $a$, and induction gives $r_{i+1}/r_i\ge z(i/n)$ starting at $1-2\sigma$. Use a left Riemann sum.

For $\eta/2\le\lambda\le a\le1/2-\eta$,

$$
 h(\lambda)/2+\int_0^\lambda\log z(x)\,dx
 \ge E-C_\eta(a-\lambda)^{3/2}.
$$

At $\lambda=a$ equality holds. Differentiating the endpoint expression with respect to $\sigma$, boundary terms cancel since $z(a)=\sqrt{a/(1-a)}$, and the remaining integral is
$-2\int_0^a ((1-2\sigma)^2-4x(1-x))^{-1/2}\,dx=-h'(\sigma)/2$.
The derivative singularity is integrable, with the last interval of width $t$ contributing $O(\sqrt t)$ locally uniformly for $0<\sigma<1/2$. The constant follows by letting $\sigma\downarrow0$. The derivative in $\lambda$ is $\log(z(\lambda)\sqrt{(1-\lambda)/\lambda})=O_\eta(\sqrt{a-\lambda})$ by the quadratic formula, giving the estimate.

Take a mesh of step $l<\eta/10$ from $3\eta/4$ to $1/2-2\eta$, rounding to even distances with ratios $\lambda_j$ within $l/10$ of each mesh point. Index from one to $m$. Set $b=\eta+\max_{a\le\eta} E$ and $\gamma=(8C_\eta+1)l^{3/2}$. The matrix

$$
 I+\sum_{j=1}^m \exp(n(h(\lambda_j)/2-b-j\gamma))P_{d_j}
$$

is positive semidefinite for large $n$. For $a\le\eta$ the absolute bounds sum to $o(1)$. Otherwise let $j$ be the last index with $\lambda_j\le a$. The terms through $j$ are positive. If $j<m$, then $a-\lambda_j<2l$ and $a\le1/2-\eta$, so term $j$ dominates all later absolute bounds by the preceding estimate and the choice of $\gamma$. Dividing by $N$ gives a trace-one matrix vanishing on edges of $G$. Its entry sum is the original row sum, at least $N^{1/2-\delta}$ by the last weight, first choosing $\eta$ small and then $l$ small, since $b\to0$ and $m\gamma=O_\eta(\sqrt l)$. This proves the supply claim by the theta semidefinite program. $\square$

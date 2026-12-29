# Equidistribution from separate congruence conditions in periodic doubling and tripling orbits

**Scope.** We prove cases of the Bourgain–Lindenstrauss periodic equidistribution conjecture, [ProofAtlas 385](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). See [Burton and Panangaden](https://arxiv.org/abs/2410.22701) for the circle problem. We also determine the exact Fourier support of each individual orbit measure. The unrestricted limit conjecture remains open here.

Write $H(q)=\langle 2,3\rangle\subset(\mathbb Z/q)^\times$ for $(q,6)=1$, with the trivial group at $q=1$. Let
$$
\mu_{q,a}=\operatorname{law}(aX/q\bmod 1),\qquad
X\ \text{uniform in } H(q),\qquad (a,q)=1.
$$
These are precisely the jointly ergodic invariant probabilities with finite support. Both maps must permute the support. Each point has purely periodic doubling and tripling orbits so is rational with reduced denominator prime to six. Invariance and ergodicity now give the uniform measure on a single orbit. Escape of the support size to infinity is equivalent to $q\to\infty$, since $q$ divides $2^{|H(q)|}-1$.

Here is one consequence. Suppose
$$
q=p\,s_1\cdots s_r,\qquad
p\to\infty\text{ prime},\qquad |H(p)|>p^\delta
$$
with $\delta>0$ and $r$ fixed, and with all factors pairwise coprime. For every $i$ assume
$$
\frac{|H(ps_i)|}{|H(s_i)|}\longrightarrow\infty. \tag{1}
$$
Then $\mu_{q,a}$ tends to Lebesgue measure uniformly in the unit $a$. There is no required speed in (1), no lower bound of the form $|H(q)|>q^\eta$ in the hypotheses and no growth requirement on $|H(q)|/|H(q/p)|$. For example, in the case $r=2$, separate congruences at $s_1,s_2$ can be used even if their simultaneous imposition leaves no freedom at $p$.

There is a second version. For each $i$ one can replace (1) by the existence of a **fixed** nonzero integer $b_i$ and elements $u_i\in H(q)$ that may vary with $q$, such that
$$
 b_i u_i\equiv 1\pmod {s_i},\qquad
 \operatorname{ord}_p(b_i u_i)\longrightarrow\infty . \tag{2}
$$
This allows comparisons between distinct multiplicative cosets. We give quantitative estimates for (1), an entropy argument for (2), a graph criterion that permits a growing number of prime factors, and a variant for powers of fixed primes.

## 1. The mixed difference estimate

For any modulus $b$ prime to six put
$$
 S_b(t)=\mathbb E_{X\in H(b)} e^{2\pi i t X/b},
 \qquad M(b)=\max_{(t,b)=1}|S_b(t)|,\qquad M(1)=1 .
$$
Reduction to any divisor is onto the corresponding subgroup and sends uniform measure to uniform measure. Thus the effective denominator of $S_q(t)$ is $q/(q,t)$.

Suppose $U_1,\dots,U_r$ are independent random variables of arbitrary laws on $H(q)$ and $V_i$ are independent copies, independent of the $U_i$. Then
$$
 |S_q(t)|^{2^r}\le
 \mathbb E\, M\left(\frac q{(q,t\prod_i(U_i-V_i))}\right).
 \tag{3}
$$
Indeed multiplication by any element of $H(q)$ preserves its uniform measure. Inserting $U_1$ into the phase and applying Cauchy–Schwarz in $X$ gives
$$
 |S_q(t)|^2
 \le\mathbb E_X|\mathbb E_{U_1} e^{2\pi i t X U_1/q}|^2
 =\mathbb E_{U_1,V_1} S_q(t(U_1-V_1)).
$$
Taking absolute values, squaring, applying Jensen and repeating proves (3).

Take $d=p^e$ exactly dividing $q$, let $s_i\mid q/d$ with $\operatorname{lcm}(s_1,\ldots,s_r)=q/d$, and put
$$
 J_i=|\{u\bmod p:u\in H(q),\ u=1\bmod s_i\}|
 =|H(ps_i)|/|H(s_i)|.
$$
Choose $U_i$ uniformly in the kernel at $s_i$. The product of differences in (3) is divisible by $q/d$. Its probability of being a unit at $p$ is $\prod_i(1-J_i^{-1})$. Hence for $p\nmid t$,
$$
 |S_q(t)|^{2^r}\le 1-\prod_i(1-J_i^{-1})+ M(d)
 \le \sum_i J_i^{-1}+ M(d).
 \tag{4}
$$
Allow $r=0$ if $q=d$. The use of a cover follows from the product of differences. Replacing the separate kernels by their intersection can destroy the estimate.

By [Bourgain, Remark (2) following Corollary 3 and equation (1)](https://www.numdam.org/item/10.1016/j.crma.2007.01.019.pdf), for each $\delta>0$ one has $M(d)\le d^{-\tau(\delta)}$ for all sufficiently large $d$ with $|H(d)|>d^\delta$, for some $\tau(\delta)>0$. Throughout, this is the only exponential sum theorem required. Thus (4) proves the first assertion, also with $p$ replaced as the distinguished factor by $p^e$ if $p\to\infty$ and $|H(p^e)|>(p^e)^\delta$. Indeed each fixed nonzero Fourier mode $m$ has $t=ma$ prime to $p$ eventually. The passage to continuous tests is the argument of [WeylCriterionTorus.tendsto_ev](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/Analysis/Equidistribution/WeylCriterion.lean). Trigonometric polynomials have the required convergence by linearity, and the error of a uniform approximation is bounded twice by its uniform norm. All the limits in this note are uniform in $a$, since the proofs work along every choice of units.

## 2. Comparisons with bounded integer coefficients

The bound (3) uses invariance to insert multipliers. For multipliers outside $H(q)$ the following alternative is useful.

**Lemma.** Suppose $\mu_{q,a}\to\mu$ along a sequence and $r\ge1$ is fixed. For each $i$ choose a fixed list of $N_i\ge2$ nonzero integers $c_{ij}$, and for each $q$ choose $u_{ij}\in H(q)$. Put $w_{ij}=c_{ij}u_{ij}$. Suppose that for every choice $j_i\ne k_i$ in each list the probability laws
$$
 \operatorname{law}\left(\frac{aX}{q}
     \prod_i(w_{ij_i}-w_{ik_i})\bmod 1\right)
 \longrightarrow \lambda
 \tag{5}
$$
where $\lambda$ is Lebesgue measure. Let $\beta$ be the mass of the non-Lebesgue components in the joint ergodic decomposition of $\mu$. Then, in any ordering of the lists,
$$
 \beta^{2^{r-1}}\le
 \frac1{N_r}+1-\prod_{i<r}(1-1/N_i).
 \tag{6}
$$
In particular if such lists exist with arbitrarily large minimum size, $\mu=\lambda$.

**Proof.** Index coordinates by $\mathbf j=(j_1,\dots,j_r)$ in the product of the lists. Take a subsequential joint limit of
$$
 Y_{\mathbf j}=\frac{aX}{q}\prod_i u_{ij_i} \pmod1.
$$
Every marginal is $\mu$, and the joint law is invariant under simultaneous doubling and tripling. On any box of two distinct indices per list, the alternating sum of the $Y_{\mathbf j}$ with each term multiplied by $\prod_i c_{ij_i}$ has Lebesgue law by (5). It is essential here that the integer coefficients of this continuous map are fixed along the sequence.

Decompose the joint limit into ergodic components for the two maps together. For almost every component every such alternating sum is still Lebesgue, by ergodicity of Lebesgue measure and finiteness of the boxes. Each coordinate projection is jointly ergodic. On a given component mark all the coordinates whose projected measure differs from Lebesgue. Each marked coordinate has doubling entropy zero by [Rudolph's theorem](https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/2-and-3-invariant-measures-and-entropy/64243AD8323B37089540F911F8CC77EB). No complete box can be marked. Indeed the joint doubling entropy on any finite list of marked coordinates is zero, by subadditivity for binary names, which generate. The integer linear combination would then have entropy zero as a factor, contradicting the entropy $\log 2$ of Lebesgue measure.

For clarity, let $f$ be the indicator of any box-free subset of the index product and $\alpha=\mathbb E f$ for uniform indices. Choose independent pairs with replacement in the first $r-1$ lists, and a single independent index in the last list. The expected product of $f$ over the resulting $2^{r-1}$ corners is at least $\alpha^{2^{r-1}}$. At each step doubling a list replaces a conditional average of the previous product by its square before averaging, so this follows by Jensen. When every chosen pair is distinct, at most one last index can complete all these corners. Otherwise bound the product by one. This gives the right side of (6). The mean density of marked indices over components equals $\beta$ by uniqueness of the ergodic decomposition of each marginal. Another application of Jensen proves (6). $\square$

Apply this with $d=p^e$ as in Section 1, $p\to\infty$, $M(d)\to0$ and lists of any fixed common size $N$. Where $J_i\to\infty$ use $c_{ij}=1$ and elements of the kernel at $s_i$ distinct modulo $p$. Where (2) holds use
$$
 c_{ij}=b_i^j,\qquad u_{ij}=u_i^j,\qquad 0\le j<N .
$$
Again the $w_{ij}$ are one modulo $s_i$ and distinct modulo $p$ eventually. In (5) the denominator reduces to $d$, and every fixed nonzero Fourier coefficient tends to zero since $p\to\infty$. Thus (6) applies to every subsequential limit and proves the second assertion. More generally (5) holds whenever every resulting reduced denominator tends to infinity with its smallest prime divisor and has subgroup size exceeding a fixed positive power of the denominator.

## 3. A graph of congruence obstructions

We give a two-coordinate criterion for (4). Keep $d=p^e$ with $p\to\infty$ and $|H(d)|>d^\delta$. Let $L=\ell^a$ be the full $\ell$-part of $|H(p)|$ for some prime $\ell$, with $L\to\infty$. Both $\ell$ and $a$ may vary. Take the exact prime powers $v$ of $q/d$ as vertices.

For any modulus $b\mid q$ write $\pi_b\colon\mathbb Z^2\to H(b)$ for $(x,y)\mapsto 2^x3^y$ and let $E_b$ be the $\ell$-primary subgroup of characters of $\mathbb Z^2$ factoring through $\pi_b$. These groups are in the common group $(\mathbb Q_\ell/\mathbb Z_\ell)^2$, using additive characters valued in the $\ell$-primary part of $\mathbb Q/\mathbb Z$. For vertices $S$ set
$$
 D(S)=\left[E_p:E_p\cap\sum_{v\in S}E_v\right].
$$
Join two vertices when $D(\{v,w\})<\sqrt L$, permitting a loop when $D(\{v\})<\sqrt L$.

**Graph criterion.** Suppose the graph has no loops and admits a proper colouring with
$$
 r\le(1-\varepsilon)\log_2\log L
$$
colours for some fixed $\varepsilon>0$. Then $\mu_{q,a}\to\lambda$. In particular a sequence with a non-Lebesgue weak limit must eventually have a loop or require more than this number of colours, for every such choice of $p,\ell$ and $\varepsilon$.

To prove it, $D(S)$ is exactly the $\ell$-part of the index $|H(ps)|/|H(s)|$ for $s=\prod_{v\in S}v$. Indeed the annihilator of an intersection of kernels is the sum of the annihilators. For two kernels the inclusion is immediate and equality follows by the index formula for the sum and intersection of two finite-index subgroups, and one proceeds by induction. Taking primary components commutes with sums. Thus $E_{ps}=E_p+E_s$, giving the index identity.

The rank argument behind [the joint restriction bound](../JointObstructions/Joint.md) has a particularly simple form here. For any nonempty $S$, the group $A=\sum_{v\in S}E_v$ is already generated by at most two of its summands. Indeed $\dim_{\mathbb F_\ell}(A/\ell A)=\dim_{\mathbb F_\ell} A[\ell]\le2$, by counting the kernel and image of multiplication by $\ell$ and using the ambient group. Choose a basis among images of elements of the summands. Its lifts generate $A$ since the quotient by their span equals its own multiple by $\ell$ and is killed by a power of $\ell$. Consequently every independent colour class $S$ has $D(S)\ge\sqrt L$. Taking its product as $s_i$ in (4) gives
$$
 |S_q(t)|\le\left(r L^{-1/2}+d^{-\tau(\delta)}\right)^{1/2^r}
 \qquad(p\nmid t).
$$
This tends to zero because $d\ge p>L$ and $2^r\le(\log L)^{1-\varepsilon}$.

One numerical consequence uses no character data beyond $L$. If every vertex has $|H(v)|$ with $\ell$-part at most $\sqrt L$ then $D(S)\ge\sqrt L$ even for the entire set. In fact $E_p$ is cyclic, and an intersection with it has order at most the exponent of the sum of the other groups. More generally put all vertices with $\ell$-part at most $\sqrt L$ in one class, and each remaining vertex in its own class. Thus in the absence of a loop a counterexample requires at least $(1-o(1))\log_2\log L$ distinct prime powers $v$ with $\ell$-part of $|H(v)|$ exceeding $\sqrt L$. Except possibly for a power of $\ell$ itself, the underlying primes are then $1$ modulo $\ell^{\lfloor a/2\rfloor+1}$.

## 4. Exact Fourier support

For any $b\mid q$ put
$$
 K(b)=\frac{|H(b)|}{|H(\operatorname{rad} b)|},
 \qquad \operatorname{rad} b=\prod_{p\mid b}p.
$$

**Theorem.** For every integer $m$,
$$
 \widehat\mu_{q,a}(m)=0\quad\Longleftrightarrow\quad K(q/(q,m))>1.
 \tag{7}
$$
Moreover $\mu_{q,a}$ is the uniform lift of $\mu_{q/K(q),a}$ through multiplication by $K(q)$ on the circle, and $K(q/K(q))=1$. Its discrepancy on arcs is at most $1/K(q)$.

**Proof.** Reduce first to $b=q/(q,m)$ and a primitive frequency. For odd prime powers $p^f$ the kernel of reduction on units to $p$ is cyclic of order $p^{f-1}$, since $1+p$ has this order by the binomial expansion. For distinct primes these orders are coprime. The full kernel of reduction on units modulo $b$ to $\operatorname{rad} b$ is therefore cyclic. Its intersection with $H(b)$ is the unique subgroup of size $K(b)$ and so equals
$$
 \{1+j b/K(b):0\le j<K(b)\}.
$$
Indeed every element displayed reduces to one modulo the radical, and the set is the kernel of reduction to $b/K(b)$ on units. This proves the lift description at every $b$, since multiplying this set by a unit permutes the equally spaced lifts of its reduction. The image on reduction to $b/K(b)$ has order $|H(\operatorname{rad}b)|$ and the radical is unchanged. The discrepancy bound follows by counting equally spaced points on an arc. If $K(b)>1$ the sum at every primitive frequency is zero.

For the converse let $K(b)=1$. Write $\zeta_b=e^{2\pi i/b}$. Vanishing of the sum at any primitive frequency implies vanishing at all, by the Galois action on $\zeta_b$. The sum of their squared absolute values, using unnormalized orbit sums, is
$$
 \sum_{h,h'\in H(b)}\ \prod_{p^f\parallel b}
 \left(p^f\,\mathbf 1_{h=h'\bmod p^f}
       -p^{f-1}\,\mathbf 1_{h=h'\bmod p^{f-1}}\right).
 \tag{8}
$$
This is the Chinese remainder theorem and the prime-power Ramanujan sum, obtained by subtracting the sum over multiples of $p$ from the complete character sum. Compare the two indicator terms in [key_root_of_unity_indicator_identity](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/Curves/CoverOrdinarity/RamanujanSumIdentity.lean).

Group the $h$ by their residues modulo $p$ at all $p^f\parallel b$ with $f\ge2$. Distinct groups are orthogonal in (8). Within a group the remaining tuple of residues at primes of exponent one is injective, since reduction to the radical is injective. The matrix contributed by these latter primes is positive definite. For a single prime it is $p I-\mathbf 1\mathbf 1^t$ on $p-1$ units, and we take a principal submatrix of the tensor product. If there are no such primes the group has one element. The factors for $f\ge2$ give a positive semidefinite matrix with positive diagonal, since they also form a Gram matrix of the character values. The entrywise product is positive definite. Indeed express the second matrix as a sum of rank-one Gram matrices, making the product a sum of diagonal congruences of the first. On each nonzero vector at least one of these congruences gives a positive value by positivity of the diagonal. Thus (8) is strictly positive, including the trivial modulus by the empty-product convention. This proves (7). $\square$

Consequently it suffices for the full conjecture to treat sequences with $K(q)=1$. For an arbitrary sequence take subsequences on which $K(q)$ either tends to infinity or is constant, using the discrepancy bound in the first case and the fixed uniform lift in the second.

## 5. Prime power depth

For $p\ge5$ put
$$
 \lambda_p=\min_{b=2,3}v_p(b^{p-1}-1).
$$
Then $|H(p^e)|/|H(p)|=p^{\max(0,e-\lambda_p)}$. Indeed the $p$-part of the order is unchanged by taking $(p-1)$-st powers, and the principal units are cyclic. For $z=1\bmod p$ with $z\ne1$, binomial expansion gives
$$
 v_p(z^n-1)=v_p(z-1)+v_p(n)\qquad(n\ge1)
$$
by treating $n=p$ and $p\nmid n$ and iterating. This is the odd-prime step of [exists_padicValNat_pow_sub_one_eq_add](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/FieldTheory/RootsOfUnityDegrees/LiftingTheExponent.lean).

In particular, for $p^e\parallel q$ and $A_p=\max_{l\mid q,\ l\ {\rm prime},\ l\ne p}v_p(l-1)$, with empty maximum zero,
$$
 p^{\max(0,e-\lambda_p-A_p)}\mid K(q).
$$
To see this, raise an element of $H(q)$ realizing the full $p$-part at $p^e$ to the exponent of the units modulo the radical. This puts it in the kernel at the radical and costs at most $A_p$ powers of $p$. For instance, when the largest prime divisor $p$ tends to infinity and $e>\lambda_p$, the discrepancy is at most $1/p$ regardless of all the smaller factors.

A separate-kernel argument also handles situations in which other factors can absorb high powers of $p$. With $s_i$ as in Section 1 and $r\ge1$, let $p^{e-\rho_i}$ be the $p$-part of the order of the image at $p^e$ of the kernel at $s_i$, so $1\le \rho_i\le e$. For $t\ne0$ put
$$
 B=e-\lambda_p-v_p(t)-\sum_i\rho_i .
$$
When $B>0$ we have
$$
 |S_q(t)|^{2^r}\le \binom{B+r-1}{r-1}p^{-B}. \tag{9}
$$
For the proof choose $U_i$ in the kernel projecting uniformly onto its principal subgroup at $p^e$, which consists of the residues one modulo $p^{\rho_i}$. Thus
$$
 \Pr[U_i=V_i\bmod p^{\rho_i+j}]=p^{-j},\qquad 0\le j\le e-\rho_i .
$$
After (3) the effective denominator is a power of $p$. Every exponent greater than $\lambda_p$ gives exact cancellation by (7). Otherwise the excess valuations
$$
 \min(e,v_p(U_i-V_i))-\rho_i
$$
sum to at least $B$, taking the valuation of zero to be infinite. They then dominate some ordered list of $r$ nonnegative integers summing to $B$. Each list has probability at most $p^{-B}$ by independence, proving (9).

For fixed $p$ and fixed $r$, the sufficient condition is therefore $e-\sum_i\rho_i\to\infty$. One can again allow fixed integer multipliers. Suppose for each $i$ there is a fixed nonzero $b_i$ and a varying $u_i\in H(q)$ such that $w_i=b_i u_i$ is one modulo $s_i$ and $p$, and $\rho'_i=\min(e,v_p(w_i-1))$ satisfies $e-\sum_i\rho'_i\to\infty$. Then use the powers $w_i^j$ as in Section 2. In a fixed list of size $N$ the differences of distinct powers have valuations at most $\rho'_i+\log_p N$ eventually, so (5) follows from (7) for each fixed Fourier mode. Hence the same convergence holds.

These arguments leave, in particular, the case of prime denominators with subgroup size smaller than every fixed positive power of the prime outside the stated bounds.

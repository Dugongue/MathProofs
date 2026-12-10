# Flattening barriers for the Segre border rank of the row permanent

Prior art. A limited arXiv search (API queries "permanent tensor" with "border rank", and "cactus rank" with "permanent") found no proof of $b_n=2^{n-1}$ for general $n$. The newest relevant item is Han–Ju–Kim (2503.12032): recursive Koszul flattenings give $8,15,29,55$ for $n=4,\dots,7$ in characteristic 0. The companion package on slice defects gives the fuller prior-art survey.

---

## 0. Notation

- $V=K^n$, with $K$ algebraically closed.
- $P_n=\sum_{\sigma\in S_n}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}$, with row $i$ the $i$-th tensor factor.
- $b_n$ is the geometric Segre border rank of $P_n$, and $\kappa(T)$ is the Segre cactus rank of $T$: the least length of a finite subscheme $R\subset(\mathbb P^{n-1})^n$ whose linear span in the Segre embedding contains $[T]$. Write $\kappa_n=\kappa(P_n)$.
- A *rank method* is a linear map $F$ from $V^{\otimes n}$ to matrices with $\operatorname{rank}F(x_1\otimes\cdots\otimes x_n)\le d$ for every simple tensor. It certifies $\lceil \operatorname{rank}F(P_n)/d\rceil\le b_n$.

Known facts used: $b_n\le 2^{n-1}$ in every characteristic (inclusion–exclusion), and $\kappa_n\le 2^{n-1}$ (Section 3).

---

## 1. Best explicit general-$n$ lower bound (a corollary of published results)

**Proposition 1.** For every $n$ and every integer $1\le t<n/2$, in every characteristic,
$$
b_n\ \ge\ \Bigl\lceil H_n(t)\Bigr\rceil+2b_t+\binom{n-2t}{2}-2,
\qquad
H_n(t)=\sum_{u=0}^{t}\binom n{2u}\frac{\binom{2u}{u}\binom{2(t-u)}{t-u}}{\binom{2t}{t}} .
$$
Take $t$ to be the integer nearest to $n/4+s_*\sqrt n$, where $s_*$ is the unique maximiser of $C(s)=\frac{\sqrt2}{\pi}\int_0^\infty y^{-1/2}e^{-8(y-s)^2}dy$ (numerically $s_*\approx 0.19$, $C_*>0.5761$). Then
$$
b_n\ \ge\ \frac{2^n}{n^{1/4}}\Bigl(C_*+\frac{2s_*C_*}{\sqrt n}+o(n^{-1/2})\Bigr).
$$

*Proof.* The "unconditional lower bound in every row count" of `MatchedPairPermanent.md` gives $\beta_n\ge\binom a2+\beta_b+\beta_c-2+\lceil R/d\rceil$ with $R/d=L_n(a,b,p)$. Take $a=n-2t$ and $b=c=p=t$. Then $L_n(n-2t,t,t)=H_n(t)$ (`PermanentExteriorBounds.md`, square-root shift section). The asymptotic statement is the second-order expansion proved there. The additive terms $2b_t+\binom{n-2t}2$ have size $O(2^{n/4})$, which is negligible against the second-order term. $\square$

So the asymptotic state of the art is unchanged. The best known lower bound is $\asymp 0.576\cdot 2^n n^{-1/4}$, which is $1.15\,n^{-1/4}$ times the conjectured $2^{n-1}$.

---

## 2. A total-degree cap on the full exterior-algebra method

`PermanentExteriorGroups.md` (last section) proposes the following route. Let $B$ be the commutative algebra $K[z_{ij}]/(z_{ij}^2)$ on $n^2$ square-zero variables, and let $f=\sum_\sigma\prod_i z_{i\sigma(i)}$. In characteristic 2, $B$ is the exterior algebra and $f$ is the permanent, which equals the determinant there. The route rests on the bound
$$
\beta_n\ \ge\ 2^n\,\frac{\operatorname{rank} m_f}{2^{n^2}}\qquad(\ast)
$$
together with the identity $\operatorname{rank}m_f/2^{n^2}=\tfrac12(1-h_n)$ in characteristic 2, where $h_n=\dim H(B,m_f)/2^{n^2}$. If $h_n\to0$, this would give $(1-o(1))2^{n-1}$.

**Theorem 2.** Over every field, with $N=n^2$,
$$
\operatorname{rank} m_f\ \le\ \sum_{k}\min\Bigl\{\binom Nk,\binom N{k+n}\Bigr\}
=2\sum_{k\ge (N+n)/2}\binom Nk
=2^{N+1}\Pr\Bigl[\operatorname{Bin}(n^2,\tfrac12)\ge \tfrac{n^2+n}2\Bigr].
$$
Consequently:

- the right side of $(\ast)$ is at most $2^{n+1}\Pr[\operatorname{Bin}(n^2,\frac12)\ge\frac{n^2+n}2]$, which tends to $4(1-\Phi(1))\,2^{n-1}\approx 0.6346\cdot 2^{n-1}$;
- the right side of $(\ast)$ is strictly smaller than $2^{n-1}$ for every $n\ge4$;
- in characteristic 2, $h_n\ge 1-4\Pr[\cdots]\to 4\Phi(1)-3\approx0.365$.

So $h_n\not\to0$, and $(\ast)$ cannot prove the conjecture for any $n\ge4$.

*Proof.* Multiplication by $f$ raises the total degree by exactly $n$, and $\dim B_k=\binom Nk$. Hence $\operatorname{rank}m_f=\sum_k\operatorname{rank}(B_k\to B_{k+n})\le\sum_k\min(\dim B_k,\dim B_{k+n})$.

The binomial sequence is symmetric and unimodal about $N/2$. So $\binom Nk\le\binom N{k+n}$ exactly when $k\le (N-n)/2$. The sum therefore equals $\Pr[X\le\frac{N-n}2]+\Pr[X\ge\frac{N+n}2]$ times $2^N$, where $X\sim\operatorname{Bin}(N,\frac12)$. By symmetry this is $2^{N+1}\Pr[X\ge\frac{N+n}2]$.

The standard deviation of $X$ is $n/2$, so the threshold is the mean plus one standard deviation, and the de Moivre–Laplace theorem gives the limit $1-\Phi(1)=0.15866$. For the finite claim, Berry–Esseen with constant $0.4748$ gives $\Pr[\cdot]\le 0.1587+0.475/n<\frac14$ for $n\ge6$. By hand, $\Pr[\operatorname{Bin}(16,\frac12)\ge10]=14893/65536=0.2273$ and $\Pr[\operatorname{Bin}(25,\frac12)\ge15]=7119516/2^{25}=0.2122$, so the cases $n=4,5$ hold too. In characteristic 2, $m_f^2=0$, so $\dim H=\dim B-2\operatorname{rank}m_f$. $\square$

*Controls.* At $n=2$ the true normalised rank is $3/8$, which is at most the cap $5/8$. (Here $H$ is a Künneth product of two copies of a 2-dimensional homology.) At $n=3$ the cap on $(\ast)$ is $4.06$, consistent with $b_3=4$.

*Scope.* The cap applies to the averaged quantity $(\ast)$ only. The method of fixing one source multidegree $(p_1,\dots,p_n)$ and taking the best one is not capped by Theorem 2; Theorem 3 treats part of it. Theorem 2 also leaves open whether $\operatorname{rank}m_f\ge c\,2^{n^2}$ (Question Q2 below). That would remove the factor $n^{-1/4}$, but by Theorem 2 it can give at most about $0.63\cdot 2^{n-1}$.

---

## 3. A weight-block cap for one-factor-per-row Koszul flattenings

Partition the rows into $b$ ordinary input rows, $c$ ordinary output rows and $k$ Koszul rows with degrees $0\le p_i\le n-1$, so that $b+c+k=n$. Give each Koszul row its own copy of $V$, with the identity map or any invertible diagonal map. Let
$$
F:\ (V^{\otimes b})^*\otimes\bigotimes_{i}\Lambda^{p_i}V\longrightarrow V^{\otimes c}\otimes\bigotimes_i\Lambda^{p_i+1}V,
$$
where $F(x_1\otimes\cdots\otimes x_n)$ contracts the input rows, places the output rows, and wedges $x_i$ in Koszul row $i$. The rank on a simple tensor is at most $d=\prod_i\binom{n-1}{p_i}$. This family contains the Landsberg–Ottaviani Koszul flattenings without restriction and the Han–Ju–Kim recursive Koszul flattenings.

**Theorem 3.** Over every field,
$$
\frac{\operatorname{rank}F(P_n)}{d}\ \le\ \sqrt{\binom nb\binom nc}\ \prod_{i}\frac{n}{\sqrt{(n-p_i)(p_i+1)}} .
$$
In particular:

- (a) for a plain flattening ($k=0$) the bound is exactly $\binom nb$;
- (b) if $b=c=0$ and every $p_i$ is central ($p_i=\frac{n-1}2$ for $n$ odd, $p_i\in\{\frac n2-1,\frac n2\}$ for $n$ even), the bound is at most $2^n e^{-1+1/n}$. This is $<2^{n-1}$ for all $n\ge4$, and tends to $\frac2e\,2^{n-1}\approx0.736\cdot2^{n-1}$;
- (c) more generally, with $b=c=0$ and $\delta_i=(2p_i-n+1)/(n+1)$, the bound equals $(2n/(n+1))^n\prod_i(1-\delta_i^2)^{-1/2}$. It stays below $2^{n-1}$ whenever $\sum_i -\tfrac12\ln(1-\delta_i^2)<1-\ln 2-\frac1{2n}$, which roughly means root-mean-square $|2p_i-n|\lesssim0.78\sqrt n$.

*Proof.* As in the earlier results, compress the ordinary input and output rows to subset bases. This keeps the rank, because columns for different orderings of one label set coincide and columns with repeated labels vanish. Source basis elements are pairs $(T,(S_i))$ with $|T|=b$ and $|S_i|=p_i$; target basis elements are pairs $(U,(S'_i))$ with $|U|=c$ and $|S'_i|=p_i+1$.

The diagonal torus of $\mathrm{GL}(V)$, acting on all rows at once, scales $P_n$ by a character. $F$ is equivariant, so $F(P_n)$ is block diagonal for the weight
$$
\omega(T,S)=\textstyle\sum_i\mathbf 1_{S_i}-\mathbf 1_T,\qquad
\omega'(U,S')=\sum_i\mathbf 1_{S'_i}+\mathbf 1_U-\mathbf 1 .
$$
Hence $\operatorname{rank}F(P_n)\le\sum_\omega\min(s_\omega,t_\omega)$, where $s_\omega,t_\omega$ are the block dimensions. By Cauchy–Schwarz, $\sum_\omega\min(s_\omega,t_\omega)\le\sum_\omega\sqrt{s_\omega t_\omega}\le\sqrt{\sum_\omega s_\omega\cdot\sum_\omega t_\omega}$, and
$$
\sum_\omega s_\omega=\binom nb\prod_i\binom n{p_i},\qquad \sum_\omega t_\omega=\binom nc\prod_i\binom n{p_i+1}.
$$
Divide by $d$, using $\binom n{p}/\binom{n-1}{p}=\frac n{n-p}$ and $\binom n{p+1}/\binom{n-1}p=\frac n{p+1}$.

For (b) with $n$ odd: each factor is $2n/(n+1)$, and $n\ln(1+1/n)\ge 1-\frac1{2n}$. For $n$ even, each factor is $2(1+2/n)^{-1/2}$, and $\frac n2\ln(1+\frac2n)\ge1-\frac1n$. Then $2e^{-1+1/n}<1$ exactly when $n>1/(1-\ln2)\approx3.26$. $\square$

*Controls.* At $n=3$ with $(b,k,c)=(1,1,1)$ and $p=1$, the bound is $4.5$; the true value is $L_3(1,1,1)=4$. A single central Koszul row with $b=c=\frac{n-1}2$ gives about $2\binom n{(n-1)/2}$, which recovers the packages' statement that one extra row at most doubles the bound.

*Scope and weakness.* Theorem 3 is effective only for nearly central patterns without plain rows. Even one plain input plus one plain output pushes the bound above $2^{n-1}$ for $n\ge6$. For spread-out (staircase) patterns, the block bound and its freeness variants overestimate badly. At $n=7$, the Han–Ju–Kim pattern gets $163$ from these dimension counts, while its true value is $55$. A uniform cap over all degree patterns is open (Question Q3 below).

---

## 4. Cactus barrier for one-factor-per-row exterior flattenings, and a reduction

**Theorem 4 (cactus barrier).** Fix injective linear maps $D_i:V\to W_i$ and degrees $0\le p_i\le \dim W_i-1$. Let $F$ be the per-row exterior flattening
$$
F(x_1\otimes\cdots\otimes x_n)=\bigotimes_i\bigl(\wedge D_ix_i\bigr):\ \bigotimes_i\Lambda^{p_i}W_i\to\bigotimes_i\Lambda^{p_i+1}W_i,
\qquad d=\prod_i\binom{\dim W_i-1}{p_i}.
$$
Ordinary input rows are the case $W_i=V$, $p_i=n-1$; ordinary output rows are the case $p_i=0$. Then for every tensor $T$, $\operatorname{rank}F(T)\le d\,\kappa(T)$. In particular every such method certifies at most $\kappa_n$ for $P_n$.

*Proof.* Let $R=\bigsqcup_k\operatorname{Spec}A_k$ be a finite scheme with local components, of total length $\sum\dim A_k$, whose span contains $[T]$. Each component is given by vectors $v^{(k)}_i\in V\otimes A_k$ that are unimodular, meaning not in $\mathfrak m_kV\otimes A_k$. A multilinear form vanishes on $R$ exactly when its pairing with every $v^{(k)}_1\cdots v^{(k)}_n\in V^{\otimes n}\otimes A_k$ is zero. Linear duality then gives $T=\sum_k(\mathrm{id}\otimes\lambda_k)(v^{(k)}_1\cdots v^{(k)}_n)$ for some $\lambda_k\in A_k^*$.

Hence $F(T)=\sum_k(\mathrm{id}\otimes\lambda_k)\bigl(F_{A_k}(v^{(k)})\bigr)$, where $F_{A_k}$ is the $A_k$-linear extension. Because $D_i$ is injective and $v_i^{(k)}$ is unimodular, $D_iv_i^{(k)}$ is unimodular in $W_i\otimes A_k$, so it extends to an $A_k$-basis. Wedge multiplication by it therefore factors through the free module $\Lambda^{p_i}\bigl((W_i\otimes A_k)/A_kD_iv_i^{(k)}\bigr)$ of rank $\binom{\dim W_i-1}{p_i}$. Tensoring over the rows, $F_{A_k}(v^{(k)})$ factors $A_k$-linearly through $A_k^{d}$. Composing with $\mathrm{id}\otimes\lambda_k$ gives a $K$-linear map factoring through $A_k^d$, of $K$-dimension $d\dim A_k$. Summing over $k$ gives the claim. $\square$

(This is the elementary form of the known principle that vector-bundle and Young-flattening equations vanish on cactus varieties; cf. Gałązka, and the cactus remark in Garg–Makam–Oliveira–Wigderson.)

**What it says for $P_n$.**

- $\kappa_n\le2^{n-1}$: the Waring cactus scheme of $x_1\cdots x_n$ (Ranestad–Schreyer), embedded diagonally.
- $\kappa_3=4$, by the per-row bound $L_3(1,1,1)=4$.
- In characteristic 0, the Han–Ju–Kim recursive Koszul flattenings have this per-row form with identity maps, so $\kappa_4=8$, $\kappa_5\ge15$, $\kappa_6\ge29$, $\kappa_7\ge55$.
- Therefore no per-row injective Koszul-type flattening can prove $b_n=2^{n-1}$ unless $\kappa_n=2^{n-1}$.
- The unconditional values $b_5=16$, $b_6=32$ and $b_7\ge60$ were reached in earlier results only through border-specific steps: removing marked summands by endpoint projections, and twisted endomorphisms with kernels. Those steps do not bound cactus rank. This is consistent with $\kappa_n<b_n$ for $n\ge5$ but does not prove it.

**Grouped exterior maps are not covered.** When several rows are wedged into one space $W$ (the Vandermonde blocks behind the $C_*2^n n^{-1/4}$ bound), the $A$-linear factorisation fails as soon as the vectors $D_hv_h$ are dependent modulo $\mathfrak m$. Maps with kernels fail the same way. These methods may therefore exceed $\kappa_n$; no proof either way.

**Proposition 5 (algebraic form of $\kappa_n$; reduction).** $\kappa_n$ is the least $\dim_K A$ over finite commutative $K$-algebras $A$ with the following data: elements $a_{ij}\in A$ such that each row vector $(a_{i1},\dots,a_{in})$ is unimodular at every local factor, and $\lambda\in A^*$, with
$$
\lambda\Bigl(\prod_{i=1}^n a_{i,w(i)}\Bigr)=[\,w\in S_n\,]\quad\text{for every word }w:[n]\to[n],
$$
equivalently $\lambda\bigl(\prod_i\sum_j a_{ij}x_{ij}\bigr)=\operatorname{per}(x_{ij})$.

If the rows are identical ($a_{ij}=u_j$ for all $i$), then $\dim A\ge2^{n-1}$ in characteristic 0. Indeed $\lambda(u^c)=\delta_{c,\mathbf 1}$ for all $|c|=n$ makes the image of $\operatorname{Spec}A$ in $\mathbb P^{n-1}$ an apolar scheme for $x_1\cdots x_n$, whose cactus rank is $2^{n-1}$ (Ranestad–Schreyer). The construction $A=K[t_2,\dots,t_n]/(t_j^2)$, $a_{i1}=1$, $a_{ij}=t_j$, $\lambda=[t_2\cdots t_n]$ attains it.

Locally at the point $(e_1,\dots,e_1)$ the condition becomes the following. Put $s_j=\sum_iy_{ij}$ and let $N$ be the ideal generated by products of two variables from the same row. Then the local cactus length is the least dimension of the space of all partial derivatives of some polynomial $G$ with $G\equiv s_2s_3\cdots s_n\pmod N$. Within the natural family $G=[u_2\cdots u_n]\prod_iF_i(\sum_jy_{ij}u_j)$, with $F_i(z)=1+z+O(z^2)$, the minimum is $2^{n-1}$, attained at $F_i=e^z$. *Proof sketch:* the derivative space is spanned by $[u_B]\prod_iF_i^{(d_i)}(L_i)$, so a 1-dimensional span of the derivatives of each $F_i$ is needed to stay at the count $2^{n-1}$ indexed by $B$. Lifts outside this family remain unexplored.

---

## 5. Sanity check of the conjecture $b_n=2^{n-1}$

- **Upper bound.** It holds over every field. In characteristic $\ne2$ there is also an exact rank decomposition with $2^{n-1}$ terms (sign expansion), so $\mathrm R(P_n)\le 2^{n-1}$ as well.
- **Exactness for small $n$.** It is exact for $n\le5$ over every field (`MatchedPairPermanent.md`; Liu for $n=5$ in characteristics 0 and 2). It is exact for $n=6$ in characteristics 0 and 2 and away from finitely many unidentified odd primes. For $n=7$ we know $60\le b_7\le64$. Every exact case agrees with $2^{n-1}$.
- **Symmetric analogue.** The border Waring rank of $x_1\cdots x_n$ is $2^{n-1}$ in characteristic 0 (Han), so the conjecture is the border version of Comon's equality for this tensor. Comon's conjecture is false in general (Shitov 2018, for rank). So no general principle forces Segre and symmetric values to agree; equally, nothing specific to $P_n$ suggests a gap.
- **Small characteristic.** In characteristic 2, $P_n$ equals the determinant tensor. The characteristic-0 bound $\underline{\mathrm R}(\det_n)\ge n^{n-1}/(n-1)!$ of Han–Ju–Kim does not transfer: it uses $\mathrm{SL}_n$-invariance with signs, while $b_n\le2^{n-1}$ in characteristic 2. This is a consistency control: an argument whose characteristic-2 step uses determinant-specific symmetry must transfer to characteristic 0 by an integrality or properness argument, as the six-row proof does, and cannot rely on that symmetry directly. No mechanism found gives a smaller decomposition in characteristic $p$. All lower-bound techniques (flattenings, Koszul flattenings, removal) are characteristic-free or lift from $\mathbb Z$.
- **Large $n$.** All known lower bounds are below $2^{n-1}$ by a factor of order $n^{1/4}$. Theorems 2–4 show that this is not just weak bookkeeping: the averaged full exterior algebra, central per-row Koszul patterns, and every per-row injective method if $\kappa_n<2^{n-1}$ are all genuinely capped. That is evidence about methods, not against the conjecture.
- **Verdict.** No reason found to doubt $b_n=2^{n-1}$. The most plausible place for a surprise is not $b_n$ itself but the Segre cactus rank $\kappa_n$, which might drop below $2^{n-1}$ for $n\ge5$. The Koszul data $15,29,55$ for $n=5,6,7$ fit that, without settling it.

---

## 6. Remaining gap and clean open questions

- **Q1.** Is $\kappa_n=2^{n-1}$? If not, the per-row injective Koszul family, including all recursive Koszul flattenings, cannot reach the conjecture. Any proof would then need border-specific or grouped and kernel-twisted ingredients, as at $n=6$.
- **Q2.** Is $\operatorname{rank}m_f\ge c\,2^{n^2}$ for an absolute $c>0$? By $(\ast)$ this would give $b_n\ge 2c\cdot2^{n-1}$, the first lower bound of order $2^n$. By Theorem 2, $c\le 0.3173+o(1)$.
- **Q3.** Is there a uniform cap $\rho(p)\le c\,2^{n-1}$ with $c<1$ over all per-row degree patterns? Theorem 3 gives it only near the centre.
- **Main gap.** Unchanged. The best general lower bound is $C_*2^nn^{-1/4}(1+O(n^{-1/2}))$, and nothing in this search reaches $(1-\varepsilon)2^{n-1}$.

## 7. References

- A. Garg, V. Makam, R. Oliveira, A. Wigderson, More barriers for rank methods, via a "numeric to symbolic" transfer, arXiv:1904.04299.
- K. Efremenko, A. Garg, R. Oliveira, A. Wigderson, Barriers for rank methods in arithmetic complexity, arXiv:1710.09502.
- C. Han, H. Ju, Y. Kim, Recursive Koszul flattenings of determinant and permanent tensors, arXiv:2503.12032.
- K. Ranestad, F.-O. Schreyer, On the rank of a symmetric form.
- M. Gałązka, Vector bundles give equations of cactus varieties; Multigraded apolarity, arXiv:1601.06211.
- Earlier MathProofs packages: Powers of two and the row permanent; Exterior groups for the geometric Segre border rank of the permanent; Stronger lower bounds for the geometric Segre border rank of the permanent; Matched two-row flattenings of the permanent.

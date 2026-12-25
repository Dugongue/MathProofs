# Thin rectangular matrix multiplication over every field: rank $N^2\,\mathrm{polylog}\,N$ below inner exponent $1/2$

**Status:** written derivation, not independently audited. It is conditional on the correctness of Theorem 3.1 of the AI-generated manuscript *Number-on-the-Forehead Lower Bounds in $\mathsf{E}^{\mathsf{NP}}$ for Polynomially Many Players* (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026; [repository](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players), Hexagon 2612.07901). Its authors describe it as checked only by AI agents. Below, "P3" means that manuscript and "TRR" means the earlier package [JetComplexity_ThinRectangularRank_20261225](../JetComplexity_ThinRectangularRank_20261225/Proof.md).

TRR proved $R_F(\langle N,m,N\rangle)\le N^2(\log N)^{C_\theta}$ for $m\le N^\theta$, $\theta<1/2$, over fields of characteristic $0$. That proof rested on a structural hypothesis (H): that the algorithm of P3 Theorem 3.1 is, line by line, a constant-length chain of tensor restrictions over a polylog-dimensional commutative algebra, together with Laurent coefficient extractions of polylog degree.

This package does two things.

1. **Audit of (H).** Section 1 goes through P3 Section 3 step by step. Every step is of one of the allowed algebraic types, so (H) holds as a description of P3's construction. TRR's conclusion therefore depends only on P3 Theorem 3.1 being correct, with no further gap.
2. **Every field.** Theorem B removes the characteristic-$0$ restriction, answering TRR's first open question (conditionally on P3). The one step of P3 that needs care in positive characteristic is the vector test modulo a power of $2$, which divides by $Q$. In characteristic $2$ it is replaced by a test modulo a power of $3$. The required root-of-unity filter holds in every commutative ring (Lemma 3.1).

Notation: $\langle a,b,c\rangle$ is the matrix multiplication tensor; $R_F$ is tensor rank over $F$. For an $F$-algebra $A$, $R_A$ counts rank-one terms over $A$. $\log$ is binary. $h=\Theta_\theta(\log N)$ is P3's scaling parameter, and $q,R$ are P3's constants.

---

## 1. Audit of hypothesis (H) against P3 Section 3

Each row names a step of P3's construction, what it is as an operation on tensors, and whether it fits the model used in TRR (restriction over $A[e_1^{\pm1},\dots,e_s^{\pm1}]$, followed by coefficient extraction).

| P3 step (Section 3) | Algebraic content | Fits (H)? |
| --- | --- | --- |
| Rule (1), supply of $A(x,y)=C_{XY}(x+1,y+1)$ | polynomial product by evaluation at $0,\dots,x+y$ and interpolation; restriction of $\langle1\rangle^{\oplus(x+y+1)}$ | yes; rational constants depend only on the finite rule list |
| Supply of $D_X(q)$, $D_Y(q)$ | $D_X(q)=\sum_b x_0y_bz_b$ is a restriction of $\langle1\rangle^{\oplus q}$ | yes |
| Rule (2), binary split | the change $p=a+tb$, $h=b-p_{d+1}t^d$ and its output analogue are unitriangular with integer entries; then $h\mapsto e^{-1}h$ and output $\mapsto e\cdot$ output | yes; Laurent entries of degree $\pm1$ per factor |
| Rule (3), ternary split | block scalings by $e^{\pm1}$ and an index argument | yes |
| Rule (4), disposal | restriction to $a=0$, or weights $e^{b}$, $e^{-\max(0,c-x)}$ | yes |
| Tensor power $P^{\otimes l}$ in Lemma 3.3 | the same $e$ in all $l$ factors; degree $O(l)=O(h)$ | yes |
| Multinomial type selection | restriction to a coordinate subset | yes |
| Vector test modulo $Q$ (Lemma 3.3(3)) | twist copy $\xi$ by $\omega^{\xi\cdot v}$, identify the variables of all $I=Q^D$ copies (a restriction from a direct sum), divide by $I$; coefficients in $\mathbb{Q}[\omega]/(\omega^{Q/2}+1)$ | yes, given the filter identity of Section 3 below and invertibility of $Q$ |
| Scalar degree test | a fresh Laurent variable whose degrees are $\|g_t-g_j\|^2\ge 0$ in (1) and $\sum E_{ip}\ge0$ in (2), of size $O(DQ^2)=\mathrm{poly}_R(h)$ | yes; these are exponents, so the argument is independent of the field |
| Pools (P3 Section 3.4) | $D_i(M)\cong D_i(d)\otimes D_i(M/d)$ by reindexing; truncating $D_Z$; padding | yes (reindexing and restriction) |
| Parked supplies, spectators, unused outer pair | tensor-product factors carried along, with the identity on them | yes |
| Initial stock | a tensor product of supplied factors is a restriction of $\langle1\rangle^{\oplus\rho_0}$, where $\rho_0$ is the product of the output sizes, i.e. the initial output volume | yes |
| Backward copy scheduling, tiling | direct sums and restriction to tiles and to the first $m$ inner indices | yes |
| Fresh variables and root symbols per step | P3 uses a new $e$, a new degree variable and a new $\omega$ at each step; there are $O_\theta(1)$ steps ($q$ blocks of a fixed list) | yes, so $s=O_\theta(1)$ |

**Two points needed for TRR's bound and checked here.**

*(a) Extraction commutes with later steps.* If $T_1=[e_1^0](\phi_1)(T_0)$ and step 2 applies maps $\phi_2$ that do not involve $e_1$, then $[e_2^0]\phi_2(T_1)=[e_1^0e_2^0]\,\phi_2\phi_1(T_0)$, because coefficient extraction in $e_1$ is $A[e_2^{\pm1}]$-linear. Each variable appears in the maps of only one step. Hence the composite maps have degree at most $\mathrm{poly}_\theta(h)$ in each variable, which is what TRR's Lemma 2 needs.

*(b) The size of the start tensor.* Rank never increases under restriction, so the start tensor bounds everything. Its size $\rho_0$ is P3's initial output volume. P3 line "every stage, including the initial scalar multiplications and input tiling, has total volume at most $N^2\mathrm{poly}_\theta(h)$" rests on the following: each step has left-to-right output-volume ratio between $1$ and $\mathrm{poly}_R(h)$ (Lemma 3.3(1),(2) and direct steps); the final volume $Mad\le 4N^2$; ceilings in backward scheduling cost a factor $2$ per step; and there are $O_\theta(1)$ steps. So $\rho_0\le N^2\,\mathrm{poly}_\theta(h)$, as TRR used.

**Verdict.** (H) holds: P3's Section 3 construction is exactly a constant-length chain of the allowed type, with $s=O_\theta(1)$ Laurent variables of degree $\mathrm{poly}_\theta(h)$, algebra dimension $r=\prod_t Q_t/2=\mathrm{poly}_\theta(h)$, and start rank $\rho_0\le N^2\mathrm{poly}_\theta(h)$. TRR needs no retraction or correction. Its only remaining dependency is the correctness of P3 Theorem 3.1 itself: Lemma 3.2 (the LP and coupled-concavity argument, adapted from Uznański), the split identities, and the parameter bookkeeping of Lemma 3.3 and Section 3.4. This audit does not re-verify those.

**Minor remarks on TRR.** All the checks in TRR's Corollary A.3 hold: $(1/4-\varepsilon)n\le(1/2-\varepsilon)\lceil n/2\rceil$, and $0.172/2=0.086$ in the ACC remark. TRR's Lemma 1 proof works verbatim for any commutative algebra over any field, and Section 2 below uses that.

---

## 2. Statement

**Theorem B.** Fix $0<\theta<1/2$. There is a constant $C_\theta$ such that for **every** field $F$, every $N\ge2$ and every integer $1\le m\le N^\theta$,
$$
N^2\;\le\;R_F(\langle N,m,N\rangle)\;\le\;N^2(\log N)^{C_\theta}.
$$
The same holds for the cyclic permutations $\langle m,N,N\rangle$ and $\langle N,N,m\rangle$. $C_\theta$ does not depend on $F$.

The lower bound is TRR's flattening argument, which works over every field. The content is the upper bound in positive characteristic, in particular over $\mathbb{F}_2$ and $\mathbb{F}_3$.

---

## 3. The root-of-unity filter in an arbitrary commutative ring

Let $\ell$ be a prime, $j\ge0$ and $Q=\ell^{j+1}$. Let $\Phi_Q(x)=\Phi_\ell(x^{\ell^{j}})=\sum_{i<\ell}x^{i\ell^{j}}$, and let $S$ be any commutative ring.

**Lemma 3.1 (filter).** Let $\omega\in S$ with $\Phi_Q(\omega)=0$. Then for every integer $d\ge 0$:
$$
\sum_{t=0}^{Q-1}\omega^{dt}=\begin{cases}Q\cdot 1_S,& Q\mid d,\\ 0,& Q\nmid d.\end{cases}
$$

*Proof.* Put $\eta=\omega^{\ell^j}$, so $\sum_{i<\ell}\eta^i=0$. Since $(\eta-1)\sum_{i<\ell}\eta^i=\eta^\ell-1$, we get $\eta^\ell=1$ and $\omega^Q=1$. If $Q\mid d$, every term is $1$. Otherwise write $d=\ell^ec$ with $\ell\nmid c$; then $e\le j$. Let $M=\ell^{j-e}$ and $\zeta=\omega^d$, so $\zeta^M=\eta^c$ and $Q=M\cdot\ell^{e+1}$. Writing $t=a+Mb$,
$$
\sum_{t<Q}\zeta^t=\Big(\sum_{a<M}\zeta^a\Big)\Big(\sum_{b<\ell^{e+1}}(\eta^{c})^{b}\Big)
=\Big(\sum_{a<M}\zeta^a\Big)\cdot\ell^{e}\cdot\sum_{b<\ell}\eta^{cb},
$$
using $(\eta^c)^\ell=1$ to fold the second sum into $\ell^e$ periods. Since $\eta^\ell=1$ and $b\mapsto cb\bmod\ell$ permutes $\{0,\dots,\ell-1\}$, $\sum_{b<\ell}\eta^{cb}=\sum_{b<\ell}\eta^b=0$. $\square$

The $D$-dimensional version on $(\mathbb{Z}/Q)^D$ is the product of $D$ one-dimensional sums: $\sum_{\xi}\omega^{\xi\cdot v}=\prod_{r}\sum_{\xi_r}\omega^{\xi_rv_r}$. It equals $Q^D$ if $v\equiv0$ and $0$ otherwise.

For $\ell=2$ we have $\Phi_Q(x)=x^{Q/2}+1$, so this is exactly the identity P3 uses. P3 justifies it by "pairing shifts", which is valid in any ring. So the filter itself never needs characteristic $0$. Only the division by $I=Q^D$ needs $\ell\neq\mathrm{char}\,F$.

---

## 4. Proof of Theorem B

Fix a field $F$ of characteristic $p\ge 0$. Choose $\ell=3$ if $p=2$ and $\ell=2$ otherwise. Then $\ell\ne p$, so $\ell$ is invertible in $F$.

**Step 1: rerun P3 Lemma 3.3 with base $\ell$.** Replace P3's parameters by
$$
f=\lceil\log_\ell h\rceil,\quad L=\ell^{2f},\quad B=\ell^{8Rf},\quad Q=LB,\quad D=\Big\lceil\frac{\log_\ell K}{8Rf}\Big\rceil,\quad I=Q^D .
$$
P3 uses only the following properties of these numbers, and each holds for every $\ell$.

* $L\ge h^2$, so $D/L=O(1/h)\le 1/2$. This gives $(1-1/L)^D\ge 1/2$ and $(1-4/L)^D\ge1/2$.
* $K\le B^D\le BK$. Also $\ln I=(1+\tfrac1{4R})\ln B^D$, so $\ln I\le(1+\tfrac1{4R})\ln K+O_R(\ln h)$.
* In (2), with $A=L-4$ and $T=B/L$, the bound $AB+2AT-3<Q-2B$ holds, so no wraparound occurs. The map $(g,a)\mapsto k(g,a)=g+Ba+AT-1$ with $0\le g<B$ is injective, and $\ln T^D=(1-\tfrac1{4R})\ln B^D$.
* All vector exponents lie in $[0,Q)$, so the congruence test modulo $Q$ forces exact equality. The scalar-degree arguments ($\|g_t-g_j\|^2\ge0$, and $E_{ip}\ge0$ with equality iff $i=p$) concern integer exponents and do not involve $\ell$.

The vector test is realized over the ring $F[\omega]/(\Phi_Q(\omega))$ of dimension $\varphi(Q)\le Q=\mathrm{poly}_R(h)$. It uses Lemma 3.1 in each coordinate and division by $I=Q^D$, which is a power of $\ell$ and invertible in $F$. All the size bounds change by constant factors depending on $\ell\in\{2,3\}$, so the volume ratios stay in $[1,\mathrm{poly}_R(h)]$ and P3 Section 3.4 goes through unchanged.

**Step 2: the remaining steps are characteristic-free.**

* Rules (2)–(4): the coefficient changes are unitriangular with integer entries, and the $e$-weights are exponents.
* Rule (1): the polynomial product $C(x+1,y+1)$ has rank $x+y+1$ over any field with at least $x+y$ elements, by evaluation at $x+y$ points and at $\infty$. Over a small field, work over an extension $E_0\supseteq F$ of degree $O_\theta(1)$, since $x,y$ range over the finite rule list.
* The LP lemma (P3 Lemma 3.2) and the multiplicities are combinatorial.

**Step 3: interpolation and descent.**

* *Interpolation.* TRR's Lemma 2 needs $6D'+1$ distinct nonzero scalars, where $D'=\mathrm{poly}_\theta(h)$ is the degree bound. Take a finite extension $E\supseteq E_0$ with $|E|>6D'+1$. Then $[E:F]=O_\theta(\log\log N)$, or $[E:F]=O_\theta(1)$ if $F$ is infinite.
* *Descent.* Set $A=E\otimes_F\bigotimes_t F[\omega_t]/(\Phi_{Q_t}(\omega_t))$. This is a commutative $F$-algebra of dimension $r\le[E:F]\cdot\prod_tQ_t=\mathrm{poly}_\theta(\log N)$.
* *Combining.* The audit (Section 1) and TRR's Lemma 2 over $A$ give $R_A(\langle N,m,N\rangle)\le(6D'+1)^s\rho_0$. TRR's Lemma 1 holds over $F$ for any commutative $F$-algebra with $1$ as a basis element, with the same proof. It gives
$$
R_F(\langle N,m,N\rangle)\le r^2(6D'+1)^s\rho_0\le N^2(\log N)^{C_\theta},
$$
with $s=O_\theta(1)$ and $\rho_0\le N^2\mathrm{poly}_\theta(\log N)$. None of the exponents depends on $F$. For bounded $N$, use the trivial decomposition and enlarge $C_\theta$. $\square$

---

## 5. Consequences

**Corollary B.1 (characteristic 2).** Over $\mathbb{F}_2$, the product of an $N\times N^{\theta}$ and an $N^\theta\times N$ matrix ($\theta<1/2$) has bilinear complexity $N^2\,\mathrm{polylog}\,N$. In particular, for $s\le 2^{(1/4-\varepsilon)n}$, the bilinear map $(P,Q)\mapsto PQ\bmod 2$ that underlies the parity version of the $\mathsf{SYM}\circ\mathsf{AND}$ evaluation lemma (TRR, Corollary A.3) has bilinear rank $2^n\mathrm{poly}(n)$ over $\mathbb{F}_2$. That is, $\mathsf{MOD}_2\circ\mathsf{AND}$ circuits of that size have all-inputs evaluation by an $\mathbb{F}_2$-bilinear algorithm of size $2^n\mathrm{poly}(n)$, with no lift to $\mathbb{Z}$.

**Corollary B.2 (exponent).** For every field $F$, $\omega_F(1,\theta,1)=2$ for all $\theta<1/2$. Hence the dual exponent satisfies $\alpha_F\ge 1/2$ over every field. Over characteristic $0$ this is Uznański's statement as cited in P3. The rank bound here is stronger, since the overhead is polylogarithmic rather than $N^{o(1)}$.

**Remark (what is not claimed).** The construction is not shown to give $\theta=1/2$. Its constants degrade as $\eta\to1/4$ in P3 Lemma 3.2. Nothing here bounds the border rank below $N^2$, which is impossible anyway, or improves the dependence $C_\theta$.

---

## 6. Open questions

1. Is $C_\theta$ bounded as $\theta\to0$? Coppersmith (1982) gives exponent $2$ for $\theta<0.172$, at least in characteristic $0$.
2. Is $R_F(\langle N,N^\theta,N\rangle)\ge (1+c)N^2$ for some $c>0$ in this range, or is it $N^2(1+o(1))$? The gap between the trivial $N^2$ and $N^2\,\mathrm{polylog}\,N$ is open.
3. Can the polylog overhead be made explicit (for example $(\log N)^{O(1/(1/2-\theta))}$) by tracking P3's constants $q,R$?

## Credits

Theorem 3.1 of P3 and its construction are from the JetBrains Research Algorithms and Complexity Theory Lab manuscript. P3 adapts Uznański's polynomial-splitting method. The descent and interpolation lemmas are classical (Bini, Strassen) and were stated in TRR. The audit, the base-$\ell$ modification, Theorem B and the ring-level filter lemma are new here.

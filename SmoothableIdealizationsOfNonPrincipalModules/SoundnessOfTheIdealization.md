# Soundness of the idealization: necessary conditions and what remains

> Informal written proofs for review; not independently audited, not formalised. References: **ALG**, "the input report" and "the idealization report" mean [AlgebrasAndHilbertSchemes.md](../ConciseMinimalBorderRankConsequences/AlgebrasAndHilbertSchemes.md); "the square-zero-modules report" means [CommutingMatricesAndQuot.md](../ConciseMinimalBorderRankConsequences/CommutingMatricesAndQuot.md); "the core report" means [CoreTheorem.md](../ConciseMinimalBorderRankConsequences/CoreTheorem.md) (its Theorem 4 is the collision lemma). **HI** (or **H**) is the hardness input: NP-hardness of principal-component membership for concise square-zero modules, from the unaudited packages [ConciseUniversality](../ConciseUniversality/) and [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/). The other notes of this package are referred to by topic: soundness ([SoundnessOfTheIdealization.md](SoundnessOfTheIdealization.md)), encodings ([Encodings.md](Encodings.md)), counterexamples ([SmoothingsAvoidingTheModule.md](SmoothingsAvoidingTheModule.md)), binding tensors ([BindingTensors.md](BindingTensors.md)).



**Setting.** The field is $\mathbb C$. $\tau=(\tau_1,\dots,\tau_r)$ is a concise, linearly independent tuple in $\mathrm{Hom}(M_0,M_1)$, with $\dim M_0=a$, $\dim M_1=b$ and $a+b=n=r+1$. Write $U_0=\mathrm{span}\,\tau$ and $U=\mathrm{span}(y_1,\dots,y_r)$. The idealization is $A=A(\tau)=\mathbb C\oplus U\oplus M_0\oplus M_1$, with $u\cdot x=\tau(u)x$ for $u\in U$, $x\in M_0$, and every other product of two elements of $\mathfrak m=U\oplus M_0\oplus M_1$ equal to zero. It is local of length $2n$, with $\mathfrak m^2=M_1$ and $\mathfrak m^3=0$. It is bigraded by $\deg U=(1,0)$, $\deg M_0=(0,1)$, $\deg M_1=(1,1)$. $M=M_0\oplus M_1$ is an ideal with $A/M=B=\mathbb C\oplus U$. $M$ is *principal* if $(\iota(\tau_k))_k$ is a limit of simultaneously diagonalizable tuples; for $\dim U_0=n-1$ this is equivalent to border rank $n$ of $T_\tau=f_0\otimes\mathrm{Id}+\sum_kf_k\otimes\iota(\tau_k)$.

*Collision shape* means that the rank-one scheme of $\mathbb P(U_0)$ consists of at most $r$ reduced isolated points. The hard no-instances have this shape. In the NAE/lift-lemma instances, $U_0$ has a basis $\tau_k=\gamma_k\beta_k^{\mathsf T}$ of rank-one matrices, and on no-instances these are the only rank-one points ("rank-one-basis no-instances").

Known from the input: $M$ principal $\Leftrightarrow$ $(A,M)$ is a smoothable pair $\Rightarrow$ $A$ is smoothable. Moreover, $A$ is smoothable iff some bigraded $n$-dimensional ideal $L=K\oplus L_0\oplus L_1$ ($K\subseteq U$, $L_i\subseteq M_i$) gives a smoothable pair. If $K=0$ then $L=M$.

## 1. Verdict table

| # | Claim | Status | Rests on | New relative to the input report |
|---|---|---|---|---|
| 1 | Order form: $M$ principal iff some smoothing of $A$ (by $2n$ points) has $n$ points on which $1,y_1,\dots,y_r$ span the functions over $O$; equivalently, a minor of the evaluation matrix attains the minimal valuation | PROVED (modulo the classical curve-selection lemma) | §2.1, torus lemma | partly (a restatement of the torus lemma) |
| 2 | Complementary-ideal lemma. For every smoothing and every split of the points into $n+n$, the two limit ideals satisfy $LL'=0$, $L\cap L'\ni f\ne0$ with $f^2=0$ and $fA\subseteq L\cap L'$, and $\dim\mathrm{Ann}(L)\ge n$. The pair can be made jointly bigraded. $L\cong I/\varepsilon I$ for a full-rank ideal $I$ of a smoothing of $A/L'$ | PROVED | §2.2 | yes |
| 3 | Bigraded necessary conditions. $\dim\mathrm{Ann}(L)=b+\alpha+\beta$, with $\alpha=\dim\mathrm{Ann}_U(L_0)$ and $\beta=\dim\ker\tau(K)$, so $\alpha+\beta\ge a$. The module $L$ has slice space $W_L$ of dimension $r+a-\alpha-\beta$ and is principal. $A/L$ is smoothable. $K\ne0$ implies $K\ne U$ and $L_0\ne M_0$ | PROVED | §2.3 | yes |
| 4 | Minimal-format exclusion. If $\dim\mathrm{Ann}(L)=n$ (equivalently $\alpha+\beta=a$), then $W_L$ is a minimal-format slice space ($\dim W_L=n-1$). If its rank-one scheme is at most $r$ reduced points, $(A,L)$ is not smoothable | PROVED-MODULO the collision lemma (core report Thm 4; statement and proof read) | §2.4 | yes |
| 5 | Rank-one-basis no-instances. The ideals $L_j=\mathbb Cy_j\oplus\ker\beta_j\oplus M_1$ are self-annihilating. $W_{L_j}$ is a degeneration of $U_0$. The zero tangent of $U_0$ at $\tau_j$ is exactly what makes the new rank-one point of $W_{L_j}$ reduced and excludes all mixed rank-one points. $L_j$ is excluded under two explicit "hereditary collision" conditions $(C_j),(D_j)$ | PROVED (the exclusion is conditional on $(C_j),(D_j)$) | §2.5 | yes |
| 6 | Obstruction. For every $\tau$, and every $J$ with $|J|=a$ and $\{\beta\text{-data}\}$ suitable (e.g. rank-one basis with $\beta_J$ a basis of $M_0^*$), $L=\mathrm{span}(y_J)\oplus M_1$ with $L'=L$ passes every necessary condition in 2–3. So no argument using only those conditions proves soundness. Such a smoothing would be two $n$-point clusters converging to the same first-order fat point. The gluing would then be of order $\ge2$ ($L$ is not free over $A/L$) | PROVED | §3 | yes |
| 7 | Soundness on collision-shaped no-instances ($A(\tau)$ smoothable $\Rightarrow$ $M$ principal) | OPEN | missing: exclusion of the non-minimal-format candidates of row 6 | — |
| 8 | Kill attempt by direct sums $\tau'\oplus\mathrm{Hom}(\mathbb C^2,\mathbb C^2)$ (the wedge of smoothable schemes is smoothable) | KILLED as a counterexample route | smallest case has $M$ principal (square-zero tuples with $\le7$ matrices are principal, quoted in the input report, not re-read); also not collision shape | yes (the wedge lemma is standard) |

## 2. Results and proofs

### 2.1 Order form (row 1)

Let $O=\mathbb C[[\varepsilon]]$ and $F$ its fraction field (pass to a finite extension when needed). By curve selection (classical; not re-read), $A$ is smoothable iff there are $N=2n$ points $p_1,\dots,p_N\in F^D$, $D=r+a$, with coordinates $y_k$, $x_j$, such that the $O$-algebra $\mathcal A\subseteq F^N$ of values of $O[y,x]$ at the points satisfies $\mathcal A/\varepsilon\mathcal A\cong A$ by the natural map. Since $\mathcal A$ is finite over $O$, it lies in $O^N$. Each coordinate projection $\pi_i\colon\mathcal A\to O$ reduces to the unique character of $A$, so $\mathfrak m_{\mathcal A}=\mathcal A\cap\varepsilon O^N$.

For a set $P$ of points, put $J_P=\{g\in\mathcal A: g|_P=0\}$ (saturated) and $\mathcal A_P=\mathcal A|_P\cong\mathcal A/J_P$. Write $\mathfrak J_P\subseteq A$ for the reduction of $J_P$. It is an ideal of codimension $|P|$, and $A/\mathfrak J_P=\mathcal A_P\otimes\mathbb C$ is the flat limit of the points of $P$.

**Proposition 1.** $M$ is principal iff some such family and some $P$ with $|P|=n$ have $\mathcal A_P=O\cdot1+\sum_kO\cdot y_k|_P$. Equivalently, if $V$ is the $N\times N$ matrix of the values at the points of the basis $1,y,x,w$ (with $w$ lifting a basis of $M_1$), then $\mathrm{val}\det V_{R_0,P}=\min_R\mathrm{val}\det V_{R,P}$, where $R_0=\{1,y_1,\dots,y_r\}$ and $R$ runs over the $n$-sets of rows.

*Proof.* $\mathfrak J_P\cap U=0$ iff $(\mathbb C\oplus U)\cap\mathfrak J_P=0$, because a proper ideal contains no unit. Since $\dim A/\mathfrak J_P=n=r+1$, this holds iff $1,y$ form a basis of $\mathcal A_P\otimes\mathbb C$, which by Nakayama means they form an $O$-basis of $\mathcal A_P$. The torus lemma of the input report then gives $M$ principal. Conversely, if $M$ is principal then $(A,M)$ is a smoothable pair, and $M\cap U=0$.

The index of $\mathcal A_P$ in $O^P$ is the minimal valuation of the maximal minors of the generators $V_{\cdot,P}$. The rows $R_0$ form a basis iff their minor attains this minimum. $\square$

### 2.2 Complementary ideals (row 2)

**Proposition 2.** Let $P\sqcup P^c$ split the points with $|P|=n$, and put $L=\mathfrak J_P$, $L'=\mathfrak J_{P^c}$. Then:

- (i) $LL'=0$; hence $L'\subseteq\mathrm{Ann}(L)$ and $\dim\mathrm{Ann}(L)\ge n$.
- (ii) There is $f\in L\cap L'$ with $f\neq0$, $f^2=0$ and $fA\subseteq L\cap L'$.
- (iii) $L\cong I/\varepsilon I$ as $A$-modules, where $I=J_P|_{P^c}$ is a full-rank ideal of the order $\mathcal A_{P^c}$ (a smoothing of $A/L'$).
- (iv) The set of pairs $(L,L')$ arising this way is closed and $\mathrm{Aut}(A)$-stable. It therefore contains jointly bigraded pairs, and (i)–(iii) hold for them.

*Proof.* (i) $J_PJ_{P^c}=0$ exactly, and the relation passes to reductions.

(ii) Let $e\in F^N$ be the indicator of $P^c$ and $v\ge0$ minimal with $\varepsilon^ve\in\mathcal A$. The case $v=0$ is impossible: $e$ would reduce to an idempotent of the local ring $A$, so to $0$ or $1$, and then $e$ or $1-e$ would lie in $\varepsilon O^N$, which is false. So $v\ge1$. Now $\varepsilon^ve\in J_P$, and its reduction $f$ is nonzero by minimality. Also $\varepsilon^v(1-e)\in J_{P^c}$ reduces to $-f$, so $f\in L\cap L'$. Next, $f^2$ is the reduction of $\varepsilon^v\cdot\varepsilon^ve\in\varepsilon\mathcal A$, so $f^2=0$. Finally $fA\subseteq L\cap L'$ because both are ideals.

(iii) $(J_P)\cap\varepsilon\mathcal A=\varepsilon J_P$ by saturation. $\mathcal A$ acts on $J_P$ through $\mathcal A_{P^c}$.

(iv) The set is the fibre over $A$ of the closure of the orbit of $(\mathbb C^{2n},L_S,L_{S^c})$, so it is closed and stable. Every point of it is again reached by a curve, so (i)–(iii) apply. The torus limit is a fixed point, hence bigraded. $\square$

### 2.3 Bigraded necessary conditions (row 3)

Let $L=K\oplus L_0\oplus L_1$ be a bigraded ideal of dimension $n$ giving a smoothable pair. Then:

- $\tau(K)M_0+\tau(U)L_0\subseteq L_1$;
- $\mathrm{Ann}(L)=\mathrm{Ann}_U(L_0)\oplus\ker\tau(K)\oplus M_1$. It is bigraded because $L$ is torus-stable. The element $u$ annihilates $L$ iff $\tau(u)L_0=0$, and $x\in M_0$ does iff $\tau(K)x=0$.

So Proposition 2(i) gives $\alpha+\beta\ge a$.

$L$ is a square-zero module, with $P_0=K\oplus L_0$ and $P_1=L_1$. Here $u$ acts by $(\kappa,l)\mapsto\tau(u)l$ and $x$ acts by $(\kappa,l)\mapsto\tau(\kappa)x$. Its slice space is $W_L=W'\oplus W''$, with $W'=U_0|_{L_0}\subseteq\mathrm{Hom}(L_0,L_1)$ and $W''=\{\tau(\cdot)x|_K\}\subseteq\mathrm{Hom}(K,L_1)$. The kernel computation gives $\dim W_L=r+a-\alpha-\beta$.

$L$ is principal by the argument of the input report's nested theorem (multiplication operators on $L_t$ are simultaneously diagonalizable). $A/L$ is smoothable, as a limit of $\mathbb C^n$.

If $K\ne0$ and $L_0=M_0$, then $L_1\supseteq\tau(U)M_0=M_1$, so $k=n-a-b=0$, a contradiction. If $K=U$ then $L_1=M_1$ and $r+b\le n$, which forces $b\le1$. $\square$

### 2.4 Minimal-format exclusion (row 4)

If $\alpha+\beta=a$, then $\dim W_L=r=n-1$. Since $L$ is principal, the tensor $f_0\otimes\mathrm{Id}_L+\sum f_k\otimes\iota(w_k)$, for a basis $w_k$ of $W_L$, is a limit of tensors of rank $\le n$. Indeed, a simultaneously diagonalizable tuple $PD^kP^{-1}$ gives $n$ rank-one terms. So it lies in $V_n$.

The collision lemma (core report, Theorem 4) allows zero padding to the support of $W_L$. It says this is impossible when the rank-one scheme of $\mathbb P(W_L)$ is at most $r$ reduced points. In this case also $L'=\mathrm{Ann}(L)$, by equality of dimensions. $\square$

### 2.5 Rank-one-basis no-instances: the self-annihilating ideals (row 5)

Let $\tau_k=\gamma_k\beta_k^{\mathsf T}$, with the $\beta_k$ pairwise independent and the $\gamma_k$ pairwise independent, and let the rank-one points of $\mathbb P(U_0)$ be exactly the $[\tau_k]$. For each $j$, $L_j=\mathbb Cy_j\oplus\ker\beta_j\oplus M_1$ is an ideal of dimension $n$.

$\mathrm{Ann}(L_j)\cap U=\{u:\tau(u)=g\beta_j^{\mathsf T}\}=\mathbb Cy_j$, by the collision shape and pairwise independence, and $\ker\tau(y_j)=\ker\beta_j$. So $\mathrm{Ann}(L_j)=L_j$. This is the minimal-format case, and $L'=L_j$.

Choose $\xi$ with $\beta_j(\xi)=1$ and identify $y_j\leftrightarrow\xi$. Then
$$W_{L_j}=\mathbb C\,\gamma_j\xi^*\ \oplus\ \{\tau(u)\circ\mathrm{pr}_{\ker\beta_j}\}=\lim_{s\to0}U_0\cdot\mathrm{diag}(s,\mathrm{Id}_{\ker\beta_j}),$$
a degeneration of $U_0$. (So $M$ principal $\Rightarrow$ $L_j$ principal. A no-instance may degenerate to a principal space, which is why $L_j$ must be checked.)

Rank-one points of $W_{L_j}$:

- **Mixed points** $c\gamma_j\xi^*+X$, $c\ne0$, $X\ne0$. Being rank one forces $X=\gamma_jh^{\mathsf T}$ on $\ker\beta_j$. Then $\sum_{i\ne j}c_i\tau_i\in\hat T_{\tau_j}\mathrm{Seg}=\{\gamma_jh^{\mathsf T}+g\beta_j^{\mathsf T}\}$. Zero tangent of $U_0$ at $\tau_j$ makes this $0$, so there are no mixed points.
- **The point $E=\gamma_j\xi^*$.** The same computation shows that $W_{L_j}\cap\hat T_E=\mathbb CE$, so $E$ is reduced.
- **Remaining points.** These are the restrictions $\tau_i|_{\ker\beta_j}$ ($i\ne j$), together with any $X\in\mathrm{span}(\tau_i)_{i\ne j}$ whose restriction to $\ker\beta_j$ has rank one.

Hence $W_{L_j}$ has exactly $r$ reduced rank-one points, and $L_j$ is excluded by row 4, under the following conditions:

- $(D_j)$: $\{X\in U_0:\mathrm{rk}\,X|_{\ker\beta_j}\le1\}=\bigcup_i\mathrm{span}(\tau_i,\tau_j)$;
- $(C_j)$: for $i\ne j$, $U_0\cap(\hat T_{\tau_i}+M_1\otimes\beta_j)=\mathrm{span}(\tau_i,\tau_j)$.

These say that $U_0$ meets the joins $\{gh^{\mathsf T}+g'\beta_j^{\mathsf T}\}$, of codimension $(a-2)(b-1)$, only in the forced lines. That is the expected behaviour once $(a-2)(b-1)>a+b-2$, but it is not implied by the collision shape. The same analysis applies to $L_J=\mathrm{span}(y_J)\oplus\bigcap_J\ker\beta_j\oplus M_1$ for $\beta_J$ independent, whenever it is self-annihilating. $\square$

## 3. The obstruction (rows 6–7)

**Proposition 3.** Let $J$ have $|J|=a$, let $\{\beta_j\}_{j\in J}$ be a basis of $M_0^*$, and let $\tau_j=\gamma_j\beta_j^{\mathsf T}$ for $j\in J$ (true for rank-one-basis instances; the general version needs only that $\tau(K)$ acts on $M_0$ as a diagonal family). Then $L=K\oplus M_1$ with $K=\mathrm{span}(y_J)$, together with $L'=L$, satisfies every condition of Propositions 2–3:

- $L^2=0$, and $L\cap L=L\neq0$.
- $\mathrm{Ann}(L)=U\oplus M_1\supseteq L$, so $\dim\mathrm{Ann}(L)=r+b>n$.
- $A/L=\mathbb C\oplus U/K\oplus M_0$ is square-zero, hence smoothable.
- The module $L$ is principal. Its slices $\{\sum_jd_j\gamma_jy_j^*\}$ are spanned by $a$ rank-one maps. Adding $\le b$ rank-one summands of $-\sum_j\gamma_jy_j^*$ gives $\le a+b=n$ rank-one maps with zero sum. Theorem 2.1 of the input report then applies after a generic perturbation for conciseness.

So these conditions cannot prove soundness, for any $\tau$.

A smoothing through this pair would consist of two $n$-point clusters $P,P^c$, both converging to the same first-order fat point $\mathrm{Fat}_1(\Pi)$, $\Pi=\{y_J=0\}$, of length $r+1$. It is not first order. By Proposition 2(iii), the gluing module $Q=\mathcal A_P/I$ satisfies $Q\otimes\mathbb C=A/(L+L')=A/L$ of dimension $n$, so $I\subseteq\varepsilon\mathcal A_P$. If every elementary divisor of $Q$ were $1$, then $I=\varepsilon\mathcal A_P$ and $L\cong A/L$ would be free. But $\mathfrak m_{A/L}\cdot g\subseteq M_1$ has dimension $\le b<r$ for every $g\in L$, so $L$ is not cyclic. Hence the gluing has order $\ge2$.

The units $U/K$ act by zero on $L$. So for lifts $\tilde y$ of $U/K$, the elements $\tilde y/\varepsilon$ lie in the multiplier order $(I:I)\supsetneq\mathcal A_{P^c}$, a strictly larger order.

**What is missing for row 7:** exclude every bigraded smoothable pair with $\dim\mathrm{Ann}(L)>n$, the model case being Proposition 3, on collision-shaped no-instances; and, for the minimal-format ones, establish hereditary collision as in $(C_j),(D_j)$ for all candidates. Neither the annihilator and principality conditions, nor tangent-space counts, can do the first. Tangent spaces are useless here: the bipartite locus has dimension $\sim2s^3$ (input report Prop 4.1), far above $2nD$, so every tangent space is large.

## 4. Kills and obstructions

- **Direct sums.** For $\tau=\tau'\oplus\tau''$, $A(\tau)=A(\tau')\times_{\mathbb C}A(\tau'')$. The union of two smoothable schemes meeting transversally at one point is smoothable: translate one smoothing so that one point coincides; the flat limit contains both, and the lengths agree. With $\tau''=\mathrm{Hom}(\mathbb C^2,\mathbb C^2)$ (CEVV: Hilbert function $(1,d,2)$ is smoothable), $A(\tau)$ is smoothable while $M''$ alone is not principal. But in the smallest case ($r=5$) $M$ itself is principal (the $\le7$-matrices theorem, quoted). Direct summands of principal modules need not be principal. This is not a counterexample, and it is not collision shape anyway.
- **Simple double-point smoothings of rank-one-basis $A(\tau)$.** Take $r$ double points at $\varepsilon y_k$ with tangents $\beta_k$, plus points. These produce exactly the quadrics $\sum c_ky_k\beta_k$ with $c$ a relation of the $\beta$'s. Reaching all of $A(\tau)$ forces the hyperplane condition, which makes $\sum_k\tau_k$ rank one: an extra full-support rank-one point, i.e. a yes-instance. This is consistent with soundness.

## 5. Prior art

- **Read:**
  - The input report in full, including Lemma 3.1, Theorem 3.2, Lemma 3.3, §4.1 and Proposition 4.1.
  - The core report: Theorems 2 and 4, and §2.4 (statements and proofs).
  - CEVV 0803.0341: Theorem 1.3 (the $(1,4,3)$ Pfaffian criterion) and §7. For $(1,d,3)$ there is only a conjectured rank bound, so it is not usable.
- **Abstracts only:**
  - Gałązka–Keneshlou–Šivic 2512.09428: components for $d=9,10$; socle dimension 2 is smoothable.
  - Sheshadri 2612.00999: smoothability of Hilbert functions $(1,e,\binom{e+1}2,g)$.

  Neither concerns idealizations.
- **Searched:** the arXiv API returned empty responses for queries on smoothable with idealization, trivial extension, nested Hilbert scheme and fibre product. I also ran one web search. No result on soundness of idealization for smoothability, nor on NP-hardness of smoothability, was found.
- **Not read:** Jelisiejew–Šivic and JLP beyond what the input report quotes. Curve selection is used as classical.
- **Dependence:** row 4 uses the collision lemma, which was read. The hardness input itself is unaudited and is not used in rows 1–6.

## 6. Open questions, most promising first

1. **Double-cluster exclusion.** Show that two $n$-point clusters converging to $\mathrm{Fat}_1(\{y_J=0\})$ cannot have union-limit $A(\tau)$ when $\tau$ has collision shape. The structure of Proposition 2(iii) — an ideal $I$ of a smoothing of a square-zero algebra, with gluing of order $\ge2$ and multiplier order containing $\tilde y/\varepsilon$ — is the handle. A second-order analogue of the collision lemma (limits of $\tilde y/\varepsilon$ acting on $I$) is the natural tool.
2. **Hereditary collision for the lift gadget.** Check $(C_j),(D_j)$, and their analogues for all self-annihilating bigraded candidates, on the NAE/lift-lemma instances. This is a statement in the style of the lift lemma's (L2) about joins with $M_1\otimes\beta$.
3. **Encoding fix (shared with the encoding).** Pad the instance so that every bigraded $L$ with $K\ne0$ has $\dim\mathrm{Ann}(L)=n$. Rows 4–5 would then reduce soundness to hereditary collision.

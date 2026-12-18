# Border rank is APX-hard over every field

## Headline

**Theorem 2.** For every field $K$, and with one polynomial-time construction serving all fields simultaneously, it is NP-hard to distinguish order-three $0/1$ tensors whose rank over $\mathbb Z$ is at most $r$ from those whose border rank over $\overline K$ exceeds $\rho r$, for some absolute constant $\rho>1$. Explicitly, a gap of $\rho_3$ for vertex cover in graphs of maximum degree three becomes a gap of $(3+\rho_3)/4$. As far as we know this is the first inapproximability result for border rank. It also gives rank inapproximability over every field with a constant that, under the usually quoted 3-regular constant, is $577/576$, better than the $1+1/1852$ of Swernofsky. It rests on Theorem 1, a characteristic-free proof that the graph tensor has rank and border rank $m+\tau(G)$ over every field.

**Theorem 4.** It also proves that rank over $\mathbb Q$ of integer tensors is undecidable, even under the promise that real rank and complex rank are at most $r$. Border rank over $\mathbb Q$, in both its Euclidean and its Zariski sense, is decidable. Theorem 4 relies on the announced 2026 theorem that $\mathbb Z$ is Diophantine in $\mathbb Q$.

**Ranking.** Theorem 4 answers Bläser's Open Problem 2 and the rational case of the 1980 Gonzalez–Ja'Ja' question. It could enter the top 20, around #12–#18, but it is a short combination of two external theorems, so its weight comes from the question it closes rather than from new technique. Theorem 2 is a genuine strengthening of the repository's #8, which gives decision hardness over $\mathbb C$ only. We would place it near #20–#25.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every graph $G$ with $m$ edges and minimum vertex cover $\tau$, and every field $K$: $\operatorname{rank}_K T_G=\underline{\operatorname{rank}}_{\overline K}T_G=\operatorname{rank}_{\mathbb Z}T_G=m+\tau$. This includes characteristic 2, where the published normalization fails. | PROVED |
| 2 | Gap transfer: a VC gap $\rho$ on max-degree-$\Delta$ graphs gives a gap $(\Delta+\rho)/(\Delta+1)$ between $\mathbb Z$-rank $\le r$ and border rank $>$ that factor times $r$, over every field at once. Hence border rank and rank are APX-hard over every field. | PROVED (parametric and APX-hardness). The explicit numerical constant is CONDITIONAL on the cited constant from the literature. |
| 3 | Graph tensors satisfy additivity under direct sum for rank, border rank (every field) and integral rank. | PROVED |
| 4 | Rank over $\mathbb Q$ of integer tensors is undecidable, even under the promise $\operatorname{rank}_{\mathbb R},\operatorname{rank}_{\mathbb C}\le r$. The same holds over every number field. Border rank over $\mathbb Q$ (Euclidean and Zariski) is decidable. | PROVED, using the announced theorem that $\mathbb Z$ is Diophantine in $\mathbb Q$ (Bhargava–Burungale, arXiv 2611.16130) and its number-field analogue, both treated as established |
| 5 | Complex border rank $\le r$ is fixed-parameter tractable in $r$, so no W[1]-hardness in $r$ is possible unless FPT $=$ W[1]. | PROVED |

### Conventions

Tensors are order three, $T\in A\otimes B\otimes C$. The rank $\operatorname{rank}_K T$ is the least $s$ with $T=\sum_{l\le s}\alpha_l\otimes\beta_l\otimes\gamma_l$, factors over $K$. For $K$ algebraically closed, the border rank $\underline{\operatorname{rank}}_K T$ is the least $s$ such that $T$ lies in the Zariski closure of the set of tensors of rank at most $s$. Equivalently, by Bürgisser–Clausen–Shokrollahi, *Algebraic Complexity Theory*, Thm. 20.24 (Alder, Strassen), there are factors with entries in $K[\varepsilon]$ and an $h\ge0$ such that
$$\sum_{l\le s}\alpha_l(\varepsilon)\otimes\beta_l(\varepsilon)\otimes\gamma_l(\varepsilon)=\varepsilon^hT+O(\varepsilon^{h+1}).$$
For an arbitrary field $K$, border rank over $K$ is defined by the same $\varepsilon$-formula with factors over $K[\varepsilon]$. It is at least $\underline{\operatorname{rank}}_{\overline K}$. Real Euclidean border rank is at least complex border rank. In every case $\operatorname{rank}\ge$ border rank $\ge$ the rank of each flattening.

**The graph tensor** (the repository note UniversalEngineTransfer/Export.md, "A sparse complex tensor"). Let $G$ have vertices $1..N$ and edges $1..m$, each edge oriented as $(a_i,b_i)$. Take $A=K^N$ with basis $e_v$, $B=K^{m+1}$ with basis $f_1..f_m,z$, and $C=K^m$ with basis $c_i$:
$$T_G=\sum_{i=1}^m\big((e_{a_i}+e_{b_i})\otimes f_i+e_{b_i}\otimes z\big)\otimes c_i .$$
Its entries are in $\{0,1\}$ and it has $3m$ ones.

### 1. Rank equals border rank equals $m+\tau$ over every field (PROVED)

**Theorem 1.** For every field $K$,
$$m+\tau(G)=\operatorname{rank}_{\mathbb Z}T_G=\operatorname{rank}_KT_G=\underline{\operatorname{rank}}_{\overline K}T_G .$$
Here $\operatorname{rank}_{\mathbb Z}$ means integral factors. The border rank over $K$ in the $\varepsilon$-sense, and the real Euclidean border rank, also equal $m+\tau$.

*Upper bound.* We use the cover decomposition of Export.md. Let $S$ be a vertex cover with $|S|=\tau$.
- For an edge with $b_i\in S$, write the slice as $(e_{a_i}+e_{b_i})\otimes f_i$ plus the correction $e_{b_i}\otimes z$.
- Otherwise $a_i\in S$, and the slice is $(e_{a_i}+e_{b_i})\otimes(f_i+z)$ minus $e_{a_i}\otimes z$.
- Gather the corrections at each $v\in S$ into the single term $e_v\otimes z\otimes(\sum\pm c_i)$.

This gives $m+\tau$ terms with coefficients in $\{0,\pm1\}$, valid over $\mathbb Z$ and hence over every field. So every rank and border rank in the statement is at most $m+\tau$.

*Lower bound.* We have $\operatorname{rank}_{\mathbb Z}\ge\operatorname{rank}_{\mathbb Q}$, $\operatorname{rank}_K\ge\operatorname{rank}_{\overline K}\ge\underline{\operatorname{rank}}_{\overline K}$, and every border rank over $K$ is at least $\underline{\operatorname{rank}}_{\overline K}$. So it suffices to show $\underline{\operatorname{rank}}_{\overline K}T_G\ge m+\tau$ for every algebraically closed $K$ of arbitrary characteristic. Assume $m>0$.

Write $K$ for the algebraically closed field. For $y\in K^N$, contract the first mode to get an $(m+1)\times m$ matrix $T(y)$. Its top block is $B(y)=\operatorname{diag}(y_{a_i}+y_{b_i})$ and its last row is $b(y)=(y_{b_i})_i$.

*Step 0: choice of $u$.* Pick $u\in K^N$ with $u_{a_i}+u_{b_i}\neq0$ for every edge. This is possible because $K$ is infinite and the conditions avoid finitely many hyperplanes. In characteristic 2 the condition says $u$ is a proper colouring by field elements. The choice $u=(1,\dots,1)$ of Export.md fails in characteristic 2; this is the only point where that proof is characteristic-dependent. $B(u)$ is invertible, so the flattening gives border rank at least $m$. Write the border rank as $s=m+k$ with $k\ge0$. If $k\ge N$ then $k\ge\tau$ and we are done. Assume $k<N$.

*Step 1: an approximation over a valuation ring.* Let $R=K[[\varepsilon]]$ and $F=K((\varepsilon))$. By the $\varepsilon$-characterization and division by $\varepsilon^h$, there are $\alpha_l\in F^N$, $\beta_l\in F^{m+1}$, $\gamma_l\in F^m$ ($l\le s$) such that $T_\varepsilon:=\sum_l\alpha_l\otimes\beta_l\otimes\gamma_l$ has entries in $R$ and $T_\varepsilon\equiv T_G\pmod\varepsilon$.
- Drop terms with $\alpha_l=0$; this only lowers $s$.
- Each remaining $\alpha_l\cdot y$, as an element of $F$ depending linearly on $y\in K^N$, is a nonzero linear form in $y$ for a suitable power of $\varepsilon$. So the conditions $\alpha_l\cdot u\neq0$ remove finitely many further hyperplanes, and we may assume them in Step 0.
- Rescale $\alpha_l\mapsto\alpha_l/(\alpha_l\cdot u)$ and $\beta_l\mapsto(\alpha_l\cdot u)\beta_l$.
- Write $D(y)=\operatorname{diag}(\alpha_l\cdot y)$, so $D(u)=I_s$.

*Step 2: normalized pencil and the commuting identity.* Let $B_\varepsilon(y)$ and $b_\varepsilon(y)$ be the top block and last row of $T_\varepsilon(y)$. For $y\in R^N$ they have entries in $R$. $B_\varepsilon(u)\equiv B(u)\pmod\varepsilon$ is invertible over $R$. Put
$$M_\varepsilon(y)=B_\varepsilon(u)^{-1}B_\varepsilon(y),\qquad w_\varepsilon(y)=b_\varepsilon(y)-b_\varepsilon(u)M_\varepsilon(y).$$
Define:
- $P$, the $m\times s$ matrix with columns $B_\varepsilon(u)^{-1}\beta_l^{\rm top}$;
- $Q$, the $s\times m$ matrix with rows $\gamma_l$;
- $p=(\beta_l^{\rm last})_l-b_\varepsilon(u)P$.

Then $M_\varepsilon(y)=PD(y)Q$ and $w_\varepsilon(y)=pD(y)Q$. At $y=u$ these give $PQ=I_m$ and $pQ=0$.

Hence $QP$ is idempotent of rank $m$, and $\Phi=I_s-QP$ is idempotent of rank $k$. The $F$-linear map $y\mapsto pD(y)\Phi$ from $F^N$ lands in the $k$-dimensional row space of $\Phi$. Its kernel therefore contains an $F$-subspace $L$ of dimension $N-k$. For $y,t\in L$, using $pD(y)=pD(y)QP$ and the fact that diagonal matrices commute,
$$w_\varepsilon(y)M_\varepsilon(t)=pD(y)QPD(t)Q=pD(y)D(t)Q=pD(t)D(y)Q=w_\varepsilon(t)M_\varepsilon(y).\tag{$*$}$$

*Step 3: specialization.* Let $\Lambda=L\cap R^N$. If $\varepsilon x\in\Lambda$ with $x\in R^N$, then $x\in L$. So $R^N/\Lambda$ is torsion-free, hence free over the discrete valuation ring $R$, and $\Lambda$ is a direct summand of rank $\dim_FL=N-k$. Its reduction $L_0=\Lambda/\varepsilon\Lambda\subset K^N$ therefore has dimension $N-k$.

Given $y_0,t_0\in L_0$, lift them to $y,t\in\Lambda$. Both sides of $(*)$ are polynomial over $R$ in $(y,t)$. Reducing modulo $\varepsilon$ gives the identity for the normalized pencil of $T_G$ itself:
$$M(y)=\operatorname{diag}\Big(\tfrac{y_{a_i}+y_{b_i}}{u_{a_i}+u_{b_i}}\Big),\qquad w(y)_i=\frac{u_{a_i}y_{b_i}-u_{b_i}y_{a_i}}{u_{a_i}+u_{b_i}} .$$
Entry $i$ of $w(y_0)M(t_0)-w(t_0)M(y_0)$ is $(u_a+u_b)^{-2}$ times
$$(u_ay_b-u_by_a)(t_a+t_b)-(u_at_b-u_bt_a)(y_a+y_b)=(u_a+u_b)(y_bt_a-y_at_b),$$
writing $a=a_i$, $b=b_i$ and dropping the subscript 0. Since $u_a+u_b\ne0$, we get $y_bt_a=y_at_b$ for all $y,t\in L_0$ and every edge. So the coordinate functionals $x_{a_i}|_{L_0}$ and $x_{b_i}|_{L_0}$ are linearly dependent for every edge.

*Step 4.* The restrictions of the $N$ coordinate functionals span $L_0^*$. Choose $N-k$ of them forming a basis, indexed by a vertex set $I$. No two vertices of $I$ can be adjacent, so $I$ is independent and its complement, of size $k$, is a vertex cover. Hence $k\ge\tau$ and $s\ge m+\tau$. ∎

*Remark on the source.* The argument is the commuting-identity degeneration of Export.md, made algebraic: Grassmannian limits become saturation over $K[[\varepsilon]]$. We checked the reverse inequality, Steps 2–4, line by line, including the case where terms vanish at $u$. The only defect we found in Export.md is the characteristic-2 failure of $u=\mathbf 1$; over $\mathbb C$ that proof is correct.

### 2. Inapproximability, simultaneously for rank and border rank over every field (PROVED; explicit constant CONDITIONAL on a cited value)

**Gap-VC$(\Delta,\rho)$.** For $\rho>1$ and $\Delta\ge3$, Gap-VC$(\Delta,\rho)$ is the promise problem: given a graph of maximum degree at most $\Delta$ and an integer $t$, distinguish $\tau\le t$ from $\tau>\rho t$.

**Theorem 2.** Suppose Gap-VC$(\Delta,\rho)$ is NP-hard. Put $\rho'=(\Delta+\rho)/(\Delta+1)$. Then there is a polynomial-time map $(G,t)\mapsto(T_G,r)$, with $T_G$ a $0/1$ tensor and $r=m+t$, such that:
- *yes instance:* $\operatorname{rank}_{\mathbb Z}T_G\le r$, so every rank and border rank over every field is at most $r$;
- *no instance:* $\underline{\operatorname{rank}}_{\overline K}T_G>\rho' r$ for every field $K$, so every rank and border rank over every field exceeds $\rho' r$.

In particular, for every field $K$ it is NP-hard to approximate $\operatorname{rank}_K$ within any factor below $\rho'$. The same holds for border rank in each of the senses above (over $\overline K$, over $K$ via $K[\varepsilon]$, and real Euclidean).

*Proof.* The yes case follows from Theorem 1. For the no case, every vertex covers at most $\Delta$ edges, so $m\le\Delta\tau$ for every graph. In a yes instance $m\le\Delta\tau\le\Delta t$. The map $x\mapsto(x+\rho t)/(x+t)$ is decreasing on $x\ge0$ when $\rho>1$.

The reduction must handle no instances without knowing whether a yes instance would have $m\le\Delta t$. So output $(T_G,m+t)$ when $m\le\Delta t$. When $m>\Delta t$, $\tau\ge m/\Delta>t$, so this is a no instance; output a fixed no instance, for example $T_{K_2}$ with $r=0$. In the remaining no instances $m\le\Delta t$, and Theorem 1 gives border rank $m+\tau>m+\rho t$. Then
$$\frac{m+\rho t}{m+t}\ \ge\ \frac{\Delta t+\rho t}{\Delta t+t}=\rho'.$$
So border rank $>\rho'(m+t)=\rho' r$. ∎

**Corollary 2a (APX-hardness, PROVED).** For every field, rank and border rank of $0/1$ order-three tensors are APX-hard: there is an absolute $\rho'>1$ as above.

*Proof.* Vertex cover on graphs of maximum degree 3 is APX-complete (Alimonti–Kann, "Some APX-completeness results for cubic graphs", Theoret. Comput. Sci. 237 (2000)). Combined with the PCP theorem this yields NP-hardness of Gap-VC$(3,\rho)$ for some $\rho>1$. Theorem 2 then applies with $\Delta=3$. ∎

**Corollary 2b (explicit constant, CONDITIONAL on the cited value).** If Gap-VC$(3,\rho_3)$ is NP-hard, then rank and border rank over every field are NP-hard to approximate within $(3+\rho_3)/4$.

The value usually quoted is $\rho_3=145/144-\delta$ for 3-regular graphs (Berman–Karpinski, "On some tighter inapproximability results", ICALP 1999 / ECCC TR98-029). It gives $577/576-\delta/4$. We could not extract that constant from a readable copy of the paper. A secondary account of the same construction (arXiv 1406.3512, §3.1) quotes independent-set bounds of $97n$ and $98n$ on $176n$ vertices. These exceed the bound $N/2=88n$ that holds in every 3-regular graph, so that account is garbled and we do not use it.

For comparison, the best previous explicit constant we know for rank alone is $1+1/1852$ (Swernofsky, "Tensor rank is hard to approximate", APPROX 2018). For border rank we know of no previous inapproximability result.

The yes instances of Theorem 2 have integral rank $r$ with coefficients in $\{0,\pm1\}$, and the no instances have complex border rank $>\rho' r$. So the gap holds between the strongest upper notion and the weakest lower notion at once.

### 3. Direct-sum additivity for graph tensors (PROVED)

**Corollary 3.** For graphs $G,H$ and every field $K$:
- $\operatorname{rank}_K(T_G\oplus T_H)=\operatorname{rank}_KT_G+\operatorname{rank}_KT_H$;
- the same holds for $\underline{\operatorname{rank}}_{\overline K}$ and for $\operatorname{rank}_{\mathbb Z}$;
- each common value is $m_G+m_H+\tau_G+\tau_H$.

*Proof.* "$\le$" holds by concatenating decompositions. For "$\ge$", let $\varphi:B_G\oplus B_H\to B_{G\sqcup H}$ be the identity on all the $f$'s and send both $z_G$ and $z_H$ to $z$. Then $(\mathrm{id}\otimes\varphi\otimes\mathrm{id})(T_G\oplus T_H)=T_{G\sqcup H}$, and linear maps do not increase any of these ranks. By Theorem 1, $T_{G\sqcup H}$ has all three ranks equal to $m_G+m_H+\tau_{G\sqcup H}=m_G+m_H+\tau_G+\tau_H$. ∎

This places the graph tensors on the additive side of the integral non-additivity of the repository note GapTwoCounterexample (#33). The mechanism there, an integer slice lattice that is not saturated, cannot occur here, because the cover decompositions are already unimodular.

### 4. Rational tensor rank is undecidable; rational border rank is decidable (PROVED, using the announced theorem of Bhargava–Burungale, arXiv 2611.16130, that $\mathbb Z$ is Diophantine in $\mathbb Q$)

**Input (Shitov, "How hard is the tensor rank?", arXiv 1611.01559, Theorem 2).** Let $R\subseteq S$ be integral domains and $f_1,\dots,f_p\in R[x]$. A polynomial-time algorithm constructs an order-three tensor $\mathcal T$ over $R$ and an integer $r$ such that the system has a solution in $S$ if and only if $\operatorname{rank}_S\mathcal T\le r$. Moreover $\mathcal T$ and $r$ do not depend on $S$.

**Theorem 4.**
(a) No algorithm decides, for integer tensors $T$ and integers $r$, whether $\operatorname{rank}_{\mathbb Q}T\le r$. This remains so under the promise that $\operatorname{rank}_{\mathbb R}T\le r$ and $\operatorname{rank}_{\mathbb C}T\le r$, and hence that every real or complex (border) rank is $\le r$.
(b) The same holds for $\operatorname{rank}_L$ over every number field $L$, for tensors with entries in $\mathcal O_L$, under the promise $\operatorname{rank}_{\mathbb C}\le r$. This assumes the corresponding announced undecidability of Hilbert's tenth problem over $L$.
(c) Border rank over $\mathbb Q$ is decidable for rational tensors in both of the following senses:
- *Euclidean:* $T$ is a limit of rational tensors of $\mathbb Q$-rank $\le r$;
- *Zariski:* $T$ lies in the Zariski closure of the set of such tensors.

*Proof of (a).* By the announced theorem (Bhargava–Burungale, arXiv 2611.16130) there is $g\in\mathbb Q[t,w_1..w_q]$ with $t\in\mathbb Z\iff\exists w\in\mathbb Q^q\,g(t,w)=0$.

Given $h\in\mathbb Z[x_1..x_n]$, the system $h(x)=0$, $g(x_j,w^{(j)})=0$ for $j\le n$ is solvable over $\mathbb Q$ exactly when $h$ has an integer zero. Over $\mathbb Q\subset\mathbb R$ the system is equivalent to the single equation $f=h^2+\sum_jg(x_j,w^{(j)})^2=0$. Clear denominators. By Matiyasevich's theorem, rational solvability of $f\in\mathbb Z[x]$ is undecidable.

Put $F(x,y)=f(x)\,(y^2-2)\in\mathbb Z[x,y]$:
- $F$ has a rational zero iff $f$ does, since $y^2=2$ has no rational root;
- $F$ always has real and complex zeros: take $x$ arbitrary and $y=\sqrt2$.

Apply Shitov's Theorem 2 with $R=\mathbb Z$ to $F$, obtaining $(\mathcal T,r)$ with integer entries. With $S=\mathbb R$ or $\mathbb C$ we get $\operatorname{rank}_S\mathcal T\le r$ for every input. With $S=\mathbb Q$ we get $\operatorname{rank}_{\mathbb Q}\mathcal T\le r$ iff $f$ has a rational zero, which is undecidable. ∎

*Proof of (b).* Run the same argument with $R=\mathcal O_L$, $S=L$ and $S=\mathbb C$. Replace $2$ by a rational prime $d$ with $\sqrt d\notin L$. Such a $d$ exists because $L$ has only finitely many quadratic subfields, while the fields $\mathbb Q(\sqrt d)$ for distinct primes $d$ are distinct. Use the fact, treated as established in this project, that solvability over $L$ of polynomials over $\mathcal O_L$ is undecidable. ∎

*Proof of (c), Euclidean sense.* Let $X_{\mathbb Q}$ and $X_{\mathbb R}$ be the tensors of $\mathbb Q$-rank and $\mathbb R$-rank at most $r$. Then $X_{\mathbb Q}\subseteq X_{\mathbb R}\subseteq\overline{X_{\mathbb Q}}$, because rational factor tuples are dense and the parametrization is continuous. So $T\in\overline{X_{\mathbb Q}}$ iff $T$ has real Euclidean border rank $\le r$. This is the first-order sentence $\forall\epsilon>0\,\exists$ factors $\|\sum\alpha_l\otimes\beta_l\otimes\gamma_l-T\|^2<\epsilon$ with rational parameters, which is decidable by Tarski–Seidenberg.

*Proof of (c), Zariski sense.* Rational factor tuples are Zariski dense in complex ones. So the Zariski closure of $X_{\mathbb Q}$ is the $\mathbb Q$-points of the complex variety $\sigma_r=\overline{\{\operatorname{rank}_{\mathbb C}\le r\}}$, whose ideal is defined over $\mathbb Q$. That ideal is the elimination ideal of the parametrization (closure theorem; computable by Gröbner bases over $\mathbb Q$). Membership is decided by evaluating its generators at $T$. ∎

So over $\mathbb Q$ the existential notion, rank, is undecidable, while its closure, border rank, is decidable. Moreover (a) shows that undecidability already lives inside the decidable region $\{\text{real/complex border rank}\le r\}$.

For context: Shitov's paper explicitly records rational rank as conditional on Hilbert's tenth problem over $\mathbb Q$ (Bläser's Open Problem 2). The question of Gonzalez and Ja'Ja' (1980) was answered by Shitov over $\mathbb Z$.

### 5. No parameterized hardness in $r$ (PROVED; likely folklore)

**Proposition 5.** There are a computable $f$ and an algorithm deciding complex border rank $\le r$ of a rational tensor of bit size $n$ in time $f(r)\cdot\mathrm{poly}(n)$.

*Proof.*
1. Compute the three flattening ranks. If any exceeds $r$, answer no, since border rank is at least every flattening rank.
2. Otherwise compute rational bases of the flattening images $A'\subseteq A$, $B'\subseteq B$, $C'\subseteq C$, each of dimension $\le r$. Then $T\in A'\otimes B'\otimes C'$.
3. Border rank is the same in $A'\otimes B'\otimes C'$ and in $A\otimes B\otimes C$. One direction comes from the inclusion. For the other, apply any projections $A\to A'$, $B\to B'$, $C\to C'$ that restrict to the identity on the subspaces: they map approximating sequences to approximating sequences and fix $T$.
4. Pad with zeros to an $r\times r\times r$ rational tensor, which preserves border rank by the same inclusion and projection argument.
5. Evaluate a fixed finite generating set of the ideal of $\sigma_r(\mathbb P^{r-1}\times\mathbb P^{r-1}\times\mathbb P^{r-1})$, computable once from $r$ as in Theorem 4(c). Each evaluation is polynomial in $n$ for fixed $r$.

Every step except the precomputation is polynomial-time Gaussian elimination. ∎

The parameter that Theorem 1 makes hard is $r-m$, the excess over the flattening bound. On graph tensors that parameter is vertex cover, which is itself FPT, so W[1]-hardness from this family is impossible as well.

## What is new relative to the sources

1. Theorem 1: the identity rank $=$ border rank $=m+\tau$ was proved only over $\mathbb C$ by Euclidean limits (Export.md) and fails in characteristic 2 as written. The new proof is algebraic over $K[[\varepsilon]]$ with an adapted base point, valid over every field and for integral rank.
2. Theorem 2 and its corollaries: the first inapproximability statement for border rank (the repository note GeometryForecasts/Border.md, #8, gives decision hardness over $\mathbb C$ and $\mathbb R$ only), valid over every field including finite fields, with a rank$_{\mathbb Z}$ versus border-rank gap.
3. Corollary 3: additivity under direct sum for an explicit NP-hard family, for rank, border rank and integral rank, contrasting with the repository note GapTwoCounterexample (#33).
4. Theorem 4: undecidability of rational and number-field tensor rank, from Shitov's equivalence and the announced Diophantine definition of $\mathbb Z$ in $\mathbb Q$. The new ingredient is the $y^2-2$ device giving the promise $\operatorname{rank}_{\mathbb R},\operatorname{rank}_{\mathbb C}\le r$, together with the decidability of rational border rank, which gives the rank/border-rank decidability dichotomy.
5. Proposition 5: fixed-parameter tractability in $r$, recorded to close the parameterized direction; probably folklore.

## Enumeration-only data

`gf2rank.cpp` (C++17, run under 2 s):
- Exhaustive tensor rank over $\mathbb F_2$ (characteristic 2) of $T_G$ for $P_3$, the triangle, $K_{1,3}$, $P_4$ and $2K_2$ gives $3,5,4,5,4$. These equal $m+\tau$ in every case.
- Exact integer expansion of the cover decomposition for 51,755 (graph, vertex cover) pairs on random graphs with up to 9 vertices and random edge orientations: 0 failures.

## Open questions

1. Is the border rank of an arbitrary order-three $0/1$ tensor NP-hard to approximate within some factor $\rho\to2$ (or any factor) under Unique Games or another standard conjecture? The graph tensors cap the achievable gap below $(\Delta+2)/(\Delta+1)$, because of the additive $m$.
2. Is border rank over $\mathbb Q$ in the $\varepsilon$-sense ($\mathbb Q[\varepsilon]$-approximations) decidable? It lies between the Zariski notion of Theorem 4(c) and rank over $\mathbb Q$.
3. For Shitov's tensors in Theorem 4(a), is $\operatorname{rank}_{\mathbb R}$ exactly $r$? If so, "$\operatorname{rank}_{\mathbb Q}T=\operatorname{rank}_{\mathbb R}T$" is itself undecidable.
4. Is border rank over $\overline{\mathbb F}_p$ of $0/1$ tensors NP-hard to approximate within the same constant uniformly in $p$? Theorem 2 gives this. The open question is whether the constant can depend favourably on $p$, for example whether a larger gap is possible in characteristic 2.
5. Does Theorem 1 extend to hypergraph tensors, giving rank $=m+$ transversal number? That would transport the $k-1-\varepsilon$ hypergraph vertex-cover hardness of Dinur–Guruswami–Khot–Regev.

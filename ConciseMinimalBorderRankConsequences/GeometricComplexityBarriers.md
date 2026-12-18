# Geometric complexity theory and complexity fallout of concise minimal border rank hardness

> Informal written proofs for review; not independently audited, not formalised. Abbreviations: **CU** is the repository package [ConciseUniversality](../ConciseUniversality/); **2P** is the package [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/) (its Theorem 3.2 is called **H4**); **HI** is the hardness input, the NP-hardness of minimal border rank on concise square-zero tensors proved in CU (Hardness.md) and independently in 2P. "The earlier package" is 2P. Both are unaudited, so every result stated modulo them inherits that status.

## Conventions

$K$ is a field with prime field $\mathbb F\in\{\mathbb Q,\mathbb F_p\}$ and algebraic closure $\overline K$. Closures are Zariski closures. For $q\ge1$,
$$V_q\subset \overline K^{\,q}\otimes\overline K^{\,q}\otimes\overline K^{\,q}$$
is the set of tensors of border rank at most $q$: the closure of the image of $\Phi(A,B,C)=\sum_{i=1}^q A_i\otimes B_i\otimes C_i$ (columns of three $q\times q$ matrices), equivalently the closure of the $\mathrm{GL}_q^3$-orbit of the unit tensor $\langle q\rangle=\sum_i e_i\otimes e_i\otimes e_i$, since invertible triples are dense. $\kappa_q\supseteq V_q$ is the border cactus locus (closure of the union of linear spans of subschemes of length at most $q$ of the Segre variety). $Z_{n,m}\subset M_n(\overline K)^m$ is the principal component of commuting $m$-tuples: the closure of the simultaneously diagonalizable $m$-tuples. Concise, $1_A$-generic, binding, A-Strassen, A-End-closed and 111-equations are as in Jelisiejew–Landsberg–Pal (JLP, arXiv 2205.05713, §1.1 and §2.1).

An *equation* of a closed set $X$ is a nonzero polynomial over $\overline K$ vanishing on $X$; it *separates* a point $T\notin X$ if it is nonzero at $T$. A *circuit* is a constant-free arithmetic circuit (gates $+,-,\times$, the constant $1$); it defines a polynomial over every field, and size is the number of gates. A rational constant of bit length $\ell$ costs $O(\ell)$ gates, so this also covers circuits with rational (in characteristic $p$: prime-field) constants written in binary. A *division circuit* also has division gates. Reductions are deterministic polynomial-time many-one unless stated. Inputs are tensors with entries in $\{0,1\}$, read in the prime field.

**The square-zero class.** For $b,c\ge1$ with $b+c\le q$, let $\iota$ place a $b\times c$ matrix in rows $1,\dots,b$ and columns $q-c+1,\dots,q$ of a $q\times q$ matrix. Let $\mathcal K_q(b,c)$ be the set of tensors
$$T=e_0\otimes I_q+\sum_{j=1}^{q-1}e_j\otimes \iota(R_j),\qquad R_1,\dots,R_{q-1}\ \text{linearly independent},$$
written by their first-factor slices. Then $\iota(R)\iota(R')=0$ for all $R,R'$. Write $\mathcal K_q$ for the union over $b,c$ and $\mathcal K_q^{1}$ for the members whose $R_j$ are binary rank-one matrices.

**Hardness input (HI).** There is a deterministic polynomial-time reduction from graph 3-colourability that maps a graph $G$ to $q=q(G)$ and a tensor $T_G\in\mathcal K^1_{q}(b,c)$ with $b,c<q/2$, such that over the algebraic closure of **every** field: if $G$ is 3-colourable then $T_G\in V_q$, and otherwise $T_G$ has border rank and border cactus rank $q+1$. Moreover, in the colourable case the tuple $(R_j)$ is a limit of linearly independent tuples whose span is spanned by $q$ rank-one matrices with a single linear relation, all of whose coefficients are nonzero (a *rank-one circuit*). Source: the repository package ConciseUniversality (decision theorem and corner lemmas: unrefereed, not independently audited); over $\mathbb C$ an independent second proof is the package MinimalBorderRankOfConciseTensorsIsNPHard. Every statement below marked "modulo HI" depends on this.

## 1. Verdict table

| # | Claim | Status | Rests on | New relative to ConciseUniversality and the earlier package MinimalBorderRankOfConciseTensorsIsNPHard |
|---|---|---|---|---|
| 1 | Every $T\in\mathcal K_q$ is concise and $1_A$-generic and satisfies the A-Strassen, A-End-closed and 111-equations; if $\max(b,c)\le q-2$ it is neither $1_B$- nor $1_C$-generic, hence not binding | PROVED | §2.1; JLP Prop. 1.2 (statement read) | partly (Strassen and End-closed were stated; non-binding and the 111 consequence are new) |
| 2 | Barrier lemma for rationally parametrized families with NP-hard membership: $\mathrm{coNP}\subseteq\mathrm{MA}$ if every no-instance has a polynomial-size separating equation; every characteristic | PROVED | §2.2; generalizes Bläser–Ikenmeyer–Lysikov–Pandey–Schreyer Thm 8.13 + Lemma 8.14 (statements and proofs read) | partly |
| 3 | **Barrier for the minimal border rank locus on the concise square-zero class.** If $\mathrm{coNP}\not\subseteq\mathrm{MA}$: for every polynomial $s$, infinitely many $q$ have $T\in\mathcal K^1_q\setminus V_q$ (satisfying the 111-equations) with no separating equation of circuit size $\le s(q)$; over $\overline{\mathbb F}$ for every prime field | PROVED-MODULO HI | §2.3 | yes (the padded, non-concise version over $\mathbb C$ is in the repository package GeometryForecasts) |
| 4 | Same barrier for the principal component $Z_{q,q-1}$ of commuting tuples (square-zero rank-one inputs) | PROVED-MODULO HI | §2.3 | yes |
| 5 | Same barrier, relative: for the closure $Y$ of tuples whose span is spanned by a rank-one circuit (equations in the $(q-1)bc$ slice entries only; implies 3) | PROVED-MODULO HI | §2.3 | yes |
| 6 | Polynomially many polynomial-size equations (or rank conditions, or any $\mathrm{P/poly}$ test) cutting out $V_q$ or $\kappa_q$ on $\mathcal K^1_q$ imply $\mathrm{NP}\subseteq\mathrm{P/poly}$; a polynomial-time computable such family of polynomial degree implies $\mathrm P=\mathrm{NP}$; polynomial-time checkable non-membership certificates imply $\mathrm{NP}=\mathrm{coNP}$ | PROVED-MODULO HI | §2.4 | yes (elementary) |
| 7 | Hence no completion of the 111-equations, and no rank method (Koszul–Young flattenings of polynomial size, any polynomial-size rank test), characterizes minimal border rank on concise $1_A$-generic 111-abundant tensors, unless $\mathrm{NP}\subseteq\mathrm{P/poly}$ | PROVED-MODULO HI | §2.4 | yes |
| 8 | The cactus barrier (vector-bundle equations vanish on $\kappa_q$) and the rank-method barrier of Efremenko–Garg–Oliveira–Wigderson do not apply on this class; the only obstruction to rank methods there is complexity-theoretic | PROVED-MODULO HI | §2.4 | yes |
| 9 | **Unconditional degree.** For $k\ge4$ and $q=9025(k+1)(k+2)+2$ the 111-equations together with all equations of $V_q$ of degree $<2^k$ do not cut out $V_q$ on concise $1_A$-generic binary tensors; $I(V_q)$ is not generated in degree $<2^k=2^{\Omega(\sqrt q)}$ | PROVED-MODULO the one-entry theorem | §3.1 | partly (corollary and the 111 remark are new) |
| 10 | **GCT obstructions.** For that tensor $P$ (char. 0): no multiplicity obstruction, hence no occurrence obstruction, of degree $<2^k$ certifies $\overline{\mathrm{GL}_q^3\cdot P}\not\subseteq V_q$; same for conjugation orbit closures inside $Z_{q,q-1}$ | PROVED-MODULO the one-entry theorem | §3.2 | yes |
| 11 | Transfers to the algebra side: the barrier of row 3 holds for the principal component of the nested Hilbert scheme (frame model), given its NP-hardness from the idealization; and for smoothable algebras, as soon as smoothability is NP-hard | PROVED (as implications) | §3.3 | yes |
| 12 | Fixed explicit families (matrix multiplication, determinant versus permanent): no hardness consequence unless $\mathrm P=\mathrm{NP}$ | PROVED (cites Mahaney) | §4.1 | yes |
| 13 | Algebras of minimal border rank (Bläser–Lysikov): the hard instances are module tensors over the smoothable algebra $k\oplus N$, $N^2=0$; no smoothability or $\omega$ consequence | KILLED as a direct route | §4.2 | partly |
| 14 | Unconditional barrier for $V_q$ from the border lower bound for the Hamiltonian cycle polynomial, by the generator method | OPEN (obstruction stated) | §4.3 | yes |
| 15 | Quasipolynomial isotypic conversion (van den Berg–Dutta–Gesmundo–Ikenmeyer–Lysikov) does not apply at this group size | PROVED (observation) | §4.4 | yes |
| 16 | Orbit membership easy, closure membership hard (concise yes-instances lie on the boundary of the unit tensor orbit) | PROVED | already in the earlier package MinimalBorderRankOfConciseTensorsIsNPHard (Prop. 4.1) | no |

## 2. Barriers on the square-zero class

### 2.1 The class satisfies the classical equations

**Lemma 2.1.** Let $T\in\mathcal K_q(b,c)$. (i) $T$ is concise and $1_A$-generic. (ii) Its normalized slice space $E=\mathrm{span}(I_q,\iota(R_j))$ is a commutative subalgebra of $M_q$; hence $T$ satisfies the A-Strassen and A-End-closed equations and, by JLP Proposition 1.2, the 111-equations. (iii) If $\max(b,c)\le q-2$, every $B$-slice and every $C$-slice has rank $\le q-1$; so $T$ is neither $1_B$- nor $1_C$-generic, and not binding. (iv) $T$ is not in the $\mathrm{GL}_q^3$-orbit of $\langle q\rangle$.

*Proof.* (i) The slices are independent (a nonzero multiple of $I_q$ is not nilpotent) and one is invertible. (ii) All products $\iota(R)\iota(R')$ vanish, so $E=\overline K I\oplus N$ with $N^2=0$. For $1_A$-generic tensors with identity slice, the A-Strassen equations say that $E$ is commutative and the A-End-closed equations that $E$ is closed under composition (JLP §2.1). (iii) For $\beta\in B^*$ the slice $T(\beta)$ has rows $\beta^{\mathsf T}$ and $\beta^{\mathsf T}\iota(R_j)$; the latter are supported in the last $c$ coordinates, so the rank is at most $1+c\le q-1$. Symmetrically for $C$ with $b$. (iv) In the orbit, normalized slices are simultaneously diagonalizable; $N\ne0$ is nilpotent. $\square$

Thus on the class, the 111-equations (and everything they imply) vanish identically: they carry no information about membership in $V_q$. This is the regime singled out by JLP Theorem 1.4, which characterizes minimal border rank on 1-generic concise tensors by these equations for $m\le6$ and fails for $m\ge7$. It is consistent with JLP Proposition 1.5 (Strassen's equations suffice for tensors generic in all three factors up to $m\le13$, and for binding ones up to $m\le7$) because the class is $1_A$-generic only.

### 2.2 The barrier lemma

A *rationally generated family* is a sequence of closed sets $X_n\subseteq\overline K^{\,p(n)}$, $p$ polynomial, together with a polynomial-time algorithm that on input $1^n$ outputs circuits $P_1,\dots,P_{p(n)},Q$ in $t(n)$ variables, $Q\ne0$, such that $X_n$ is the closure of $\{(P_i(u)/Q(u))_i: Q(u)\ne0\}$. When $Q=1$ this is the notion "uniformly generated" of BILPS Definition 8.12, and an orbit closure whose generic orbit point has coordinates given by polynomial-time constructible circuits is uniformly generated (BILPS Lemma 8.14).

**Lemma 2.2.** Let $(X_n)$ be rationally generated over the prime field $\mathbb F$. Suppose a language $L$ reduces to membership: there is a polynomial-time map $x\mapsto(n(x),T_x)$ with $T_x\in\{0,1\}^{p(n)}$ and $x\in L\iff T_x\in X_{n(x)}$. Suppose there is a polynomial $s$ such that for all but finitely many $x\notin L$, some equation of $X_{n(x)}$ computed by a circuit of size $\le s(|x|)$ separates $T_x$. Then the complement of $L$ is in $\mathrm{MA}$. In particular if $L$ is NP-hard then $\mathrm{coNP}\subseteq\mathrm{MA}$.

*Proof.* Merlin sends a circuit $C$ of size $\le s(|x|)$ in $p(n)$ variables. Arthur performs two tests.

(a) Is $C(P/Q)$ identically zero? Each gate of $C(P/Q)$ has the form $N_g/Q^{e_g}$ with $N_g$ a polynomial given by a circuit of size polynomial in $|C|+|P|+|Q|$, so $C(P/Q)\equiv0$ iff its numerator $N\equiv0$. Arthur evaluates at a random point, avoiding $Q=0$, using random modular arithmetic in characteristic zero and a random extension field of degree polynomial in the circuit size in characteristic $p$. This is the standard identity test for circuits of possibly exponential degree; it never declares a zero rational function nonzero, and declares a nonzero one zero with probability $\le 1/6$.

(b) Is $C(T_x)\ne0$? In characteristic $p$ this is exact evaluation over $\mathbb F_p$. In characteristic zero $C(T_x)$ is an integer of possibly exponential bit length; evaluate it modulo random integers of polynomial bit length. A zero value is never reported nonzero; a nonzero value is reported zero with probability $\le1/6$.

Arthur accepts iff (a) reports zero and (b) reports nonzero. If $x\notin L$, the promised separating equation $C$ vanishes on $X_n$, so $C(P/Q)\equiv0$, and $C(T_x)\ne0$: Arthur accepts with probability $\ge5/6$. If $x\in L$, take any $C$. If $C(P/Q)\equiv0$ then $C$ vanishes on a dense subset of $X_n$, hence on $X_n\ni T_x$, so $C(T_x)=0$ and (b) rejects with certainty. Otherwise (a) rejects with probability $\ge5/6$. The finitely many exceptions are hard-wired. For every witness the predicate is decided with bounded error, which is the definition of MA. $\square$

*Remarks.* (1) BILPS state the conclusion of Theorem 8.13 as $\mathrm{coNP}\subseteq\mathrm{BPP}$ in the available text, but the algorithm guesses a circuit; Bläser–Ikenmeyer–Jindal–Lysikov (ECCC 2018-064) write the class as an existential class and say it may be replaced by MA. MA is what the proof gives. (2) By Boppana–Håstad–Zachos (classical; cited, not read), $\mathrm{coNP}\subseteq\mathrm{MA}\subseteq\mathrm{AM}$ implies $\mathrm{PH}=\Sigma_2^p$. So every conditional statement below with hypothesis $\mathrm{coNP}\not\subseteq\mathrm{MA}$ holds if the polynomial hierarchy does not collapse to its second level. (3) Constants from a number field of degree $e$ over $\mathbb Q$: if $f$ separates $T$ and is defined over such a field, the product of its Galois conjugates is a rational equation (the families here are defined over $\mathbb Q$) that still separates the rational point $T$, at size $O(e\cdot\mathrm{size})$; so the conclusion persists for constants of polynomial degree given by minimal polynomials. Arbitrary complex constants are not covered (open question 4).

### 2.3 Three uniformly generated varieties with NP-hard membership

**(i) The minimal border rank locus.** $V_q$ is the closure of the image of $\Phi$, a polynomial map with a circuit of size $O(q^4)$ constructible in polynomial time.

**(ii) The principal component.** $Z_{n,m}$ is the closure of the image of
$$(g,D_1,\dots,D_m)\longmapsto (gD_1\,\mathrm{adj}(g),\dots,gD_m\,\mathrm{adj}(g)),\qquad D_j \text{ diagonal}.$$
For invertible $g$ this equals $(g\,(\det g)D_j\,g^{-1})_j$, a simultaneously diagonalizable tuple, and every simultaneously diagonalizable tuple arises (replace $D_j$ by $D_j/\det g$). The adjugate has a division-free constant-free circuit of polynomial size over every commutative ring (Berkowitz's characteristic polynomial algorithm plus Cayley–Hamilton). So $(Z_{n,m})$ is uniformly generated.

For $T\in\mathcal K_q$ with nonidentity slices $X_j=\iota(R_j)$: $T\in V_q\iff (X_1,\dots,X_{q-1})\in Z_{q,q-1}$. If the tuple is a limit of $(g_tD_{j,t}g_t^{-1})_j$, then $T$ is a limit of $e_0\otimes I+\sum_je_j\otimes g_tD_{j,t}g_t^{-1}$, which is the image under $\mathrm{id}\otimes g_t\otimes g_t^{-\mathsf T}$ of a sum of $q$ simple tensors. Conversely, if $T=\lim T_t$ with $T_t$ of rank $\le q$, then for $t$ near the limit the first slice of $T_t$ is invertible, so $T_t$ has rank exactly $q$ with independent second and third factors; right multiplication of each slice by the inverse of the first gives simultaneously diagonalizable tuples converging to $(X_j)$. (This is Lemma 1 of the corner lemmas of ConciseUniversality, restated.)

**(iii) The circuit-span variety.** Fix $b,c,r$ with $b+c\le r+1$. Let $Y_{b,c,r}\subseteq (\overline K^{\,b\times c})^r$ be the closure of the set of linearly independent tuples $(\tau_1,\dots,\tau_r)$ whose span is spanned by a rank-one circuit of $r+1$ matrices. It is uniformly generated. Take $H\in \overline K^{(r+1)\times(r+1)}$, $A\in\overline K^{b\times b}$, $B\in\overline K^{c\times c}$, $M\in\overline K^{r\times r}$. Let $X=A\cdot(\text{first } b \text{ rows of } H)$ and $W=B\cdot(\text{last } c \text{ columns of }\mathrm{adj}H)^{\mathsf T}$. Since $H\,\mathrm{adj}H=\det H\cdot I$ and the row and column index sets $\{1..b\}$, $\{r+2-c..r+1\}$ are disjoint, $XW^{\mathsf T}=0$: the columns $x_i,w_i$ give $\sum_{i=0}^{r}x_iw_i^{\mathsf T}=0$. Put
$$\Psi(H,A,B,M)=\Big(\sum_{i=1}^rM_{ki}\,x_iw_i^{\mathsf T}\Big)_{k=1}^r .$$
For generic parameters the $r+1$ matrices $x_iw_i^{\mathsf T}$ form a rank-one circuit and $M$ is invertible, so the image of a dense open set lies in $Y$, and so does the closure of the whole image. Conversely, a rank-one circuit $(x_iw_i^{\mathsf T})$ has $XW^{\mathsf T}=0$. By the perturbation in the proof of Lemma 1 of the corner lemmas, it is a limit of circuits with $X,W$ of full row ranks $b,c$. For those, choose $H$ invertible with first $b$ rows $X$ and with $H^{-1}$ having last $c$ columns $W^{\mathsf T}$ (the construction in that proof), so $A=I$, $B=(\det H)^{-1}I$. Changing the basis of the span gives $M$. Hence $Y=\overline{\mathrm{im}\,\Psi}$.

By the corner Lemma 1, every independent tuple $\tau$ in $Y$ gives $T_\tau:=e_0\otimes I+\sum e_k\otimes\iota(\tau_k)\in V_{r+1}$, and $Y\subseteq\{\tau: T_\tau\in V_{r+1}\}$ because the latter set is closed. By the last clause of HI, the colourable instances have $(R_j)\in Y$. The non-colourable ones have $T_G\notin V_q$, hence $(R_j)\notin Y$.

**Theorem 2.3.** Assume HI and $\mathrm{coNP}\not\subseteq\mathrm{MA}$. Let $\mathbb F$ be any prime field. For every polynomial $s$ there are infinitely many $q$ and a tensor $T\in\mathcal K^1_q(b,c)\setminus V_q(\overline{\mathbb F})$ (binary, concise, $1_A$-generic, satisfying the 111-equations, with a supplied basis of square-zero rank-one slices) such that:
1. every equation of $V_q$ separating $T$ has circuit size $>s(q)$;
2. every equation of $Z_{q,q-1}$ separating the tuple $(\iota(R_j))_j$ has circuit size $>s(q)$;
3. every equation of $Y_{b,c,q-1}$ separating $(R_j)_j$ has circuit size $>s(q)$.

Statement 3 implies 1 and 2 up to polynomial changes of $s$: an equation $f$ of $V_q$ or of $Z$ that separates gives the equation $\tau\mapsto f(T_\tau)$, respectively $\tau\mapsto f(\iota(\tau))$, of $Y$, which separates.

*Proof.* Apply Lemma 2.2 to each of the three families, with $L$ = 3-colourability, which is NP-complete. If the conclusion failed, some polynomial $s$ would work for all large $q$ and all no-instances. The index $n$ in Lemma 2.2 is the triple $(b,c,q)$, and the input length bounds $q$ polynomially and conversely. $\square$

The tensors are explicit and binary, but the theorem does not name which one fails for which $q$. The hypothesis is about every circuit of size $s(q)$, at every degree. A degree bound plays no role here.

### 2.4 Polynomially many equations, rank methods and certificates

**Theorem 2.4.** Assume HI. Let $X_q$ be $V_q$ or $\kappa_q$ (over $\overline{\mathbb F}$).
0. If the set of non-colourable outputs had certificates of polynomial length checkable in polynomial time (for instance obstructions of any kind whose verification is polynomial), then $\mathrm{NP}=\mathrm{coNP}$.
1. If for all large $q$ there are polynomials $f_1,\dots,f_m$, with $m$ and all circuit sizes bounded by a polynomial in $q$, such that $\{f_i=0\ \forall i\}\cap\mathcal K^1_q=X_q\cap\mathcal K^1_q$, then $\mathrm{NP}\subseteq\mathrm{P/poly}$, and so $\mathrm{PH}=\Sigma_2^p$ by Karp–Lipton. The $f_i$ need not vanish on all of $X_q$.
2. If moreover the $f_i$ are produced by a polynomial-time algorithm from $1^q$, then $\mathrm{NP}\subseteq\mathrm{BPP}$; if also their degrees are polynomially bounded, or the characteristic is positive, then $\mathrm P=\mathrm{NP}$.
3. The same conclusions hold with "polynomials $f_i$" replaced by rank conditions $\mathrm{rank}\,M_i(T)\le\rho_i$, with $M_i$ matrices of polynomial size whose entries are affine-linear forms in $T$ with polynomial-bit integer coefficients (or polynomials of polynomial degree given by polynomial-size circuits). In this case the conclusion of 1 and 2 is $\mathrm{NP}\subseteq\mathrm{P/poly}$, respectively $\mathrm P=\mathrm{NP}$, in every characteristic.

*Proof.* On the class, HI gives the same gap for border rank and for border cactus rank, so $X_q\cap\mathcal K^1_q$ is the same set for both choices. 0 is immediate. For 1, the advice for input length $\ell$ consists of the circuits for the polynomially many $q\le\mathrm{poly}(\ell)$. Deciding colourability means computing $T_G$ and testing $f_i(T_G)=0$ for all $i$: exactly in characteristic $p$, and in characteristic zero by random modular evaluation (one-sided error). This puts 3-colourability in $\mathrm{BPP/poly}=\mathrm{P/poly}$ (Adleman). For 2, the same algorithm runs without advice; with polynomial degree the integer values have polynomially many bits and are computed exactly. For 3, rank over $\overline{\mathbb F}$ of a matrix over $\mathbb F$ equals its rank over $\mathbb F$ and is computed in deterministic polynomial time (fraction-free elimination over $\mathbb Q$, Gaussian elimination over $\mathbb F_p$). $\square$

**Corollary 2.5 (the classical equations cannot be completed).** Assume HI.
1. Since the A-Strassen, A-End-closed and 111-equations vanish on $\mathcal K_q$ (Lemma 2.1), adding them to any family changes nothing on the class. If $\mathrm{NP}\not\subseteq\mathrm{P/poly}$, no family of polynomially many polynomial-size equations completes the 111-equations to a set-theoretic description of minimal border rank on concise $1_A$-generic tensors. If $\mathrm{coNP}\not\subseteq\mathrm{MA}$, no family of equations of $V_q$ each of polynomial circuit size, in any number, does so (Theorem 2.3).
2. **Rank methods.** For fixed $p$ the Koszul–Young flattenings $T\mapsto T_A^{\wedge p}$ (and their $B$, $C$ versions) are matrices of polynomial size, linear in $T$. More generally a rank method in the sense of Efremenko–Garg–Oliveira–Wigderson (arXiv 1710.09502, abstract read) is a linear map $L$ to matrices, and certifies border rank $>q$ when $\mathrm{rank}\,L(T)>q\cdot\max\mathrm{rank}\,L(\text{rank one})$. By Theorem 2.4(3), no finite collection of rank methods of total polynomial size decides minimal border rank on $\mathcal K^1_q$ unless $\mathrm{NP}\subseteq\mathrm{P/poly}$ (uniform collections: unless $\mathrm P=\mathrm{NP}$).

**Proposition 2.6 (the known barriers to rank methods do not apply here).** (a) Gałązka (arXiv 1605.08005, abstract read) shows that equations coming from vector bundles, Koszul–Young flattenings among them, vanish on cactus varieties. On $\mathcal K^1_q$ the no-instances have border cactus rank $q+1$ (HI), so this barrier does not stop such equations from separating them. (b) The barrier of Efremenko–Garg–Oliveira–Wigderson caps rank-method lower bounds at about $8n$ for $n\times n\times n$ tensors. Here only $q+1$ must be certified. So on this class, the only known reason why rank methods fail is complexity-theoretic (Corollary 2.5). $\square$

## 3. Unconditional degree bounds and GCT obstructions

### 3.1 Degree

The one-entry theorem of ConciseUniversality (read in full, not audited) gives, for $k\ge4$, $\ell=95$, $s=(k+1)(k+2)/2$, $q=2\ell^2s+2=9025(k+1)(k+2)+2$, a binary tensor $P\in\mathbb C^{q\times q\times q}$. Its slices are $I_q$, $q-2$ rank-one matrices and one rank-two matrix, all in one upper corner with all pairwise products zero. Border rank and border cactus rank are $q+1$. On an affine line $t\mapsto P(t)$ changing one coordinate, the pulled-back ideal of $V_q$ is $(t^{2^k}-1)$.

**Theorem 3.1.** For this $P$:
1. $P$ is concise, $1_A$-generic, satisfies the 111-equations, and is not in $V_q$.
2. Every equation $f$ of $V_q$ separating $P$ has degree $\ge2^k$, already in the single varying coordinate.
3. The common zero set of the 111-equations and of all equations of $V_q$ of degree $<2^k$ contains $P\notin V_q$. In particular $I(V_q)$ is not generated, even up to radical, in degree $<2^k=2^{\Omega(\sqrt q)}$.

*Proof.* 1: Lemma 2.1 applies verbatim: the slice space is $\mathbb C I\oplus N$ with $N^2=0$, and the corner sizes are below $q/2$. 2: $f(P(t))$ lies in $(t^{2^k}-1)$ and is nonzero at $t=0$, so it is a nonzero multiple of $t^{2^k}-1$. 3 follows. $\square$

Already $m\ge7$ breaks the 111 characterization (JLP). What is new here is that equations of all degrees below $2^{\Omega(\sqrt q)}$ do not repair it, on tensors of the same type.

### 3.2 Representation-theoretic obstructions

Work over $\mathbb C$ with $G=\mathrm{GL}_q^3$. Put $\mathcal X=V_q$ and $\mathcal Y=\overline{G\cdot P}$, so $\mathcal Y\not\subseteq\mathcal X$. With $S=\mathbb C[\mathbb C^{q^3}]$, a *multiplicity obstruction of degree $d$* is an irreducible $G$-module $\lambda$ with $\mathrm{mult}_\lambda\,\mathbb C[\mathcal Y]_d>\mathrm{mult}_\lambda\,\mathbb C[\mathcal X]_d$. An occurrence obstruction is the special case $\mathrm{mult}_\lambda\mathbb C[\mathcal X]_d=0<\mathrm{mult}_\lambda\mathbb C[\mathcal Y]_d$.

**Theorem 3.2.** There is no multiplicity obstruction, and so no occurrence obstruction, of degree $d<2^k$ for $\mathcal Y\not\subseteq\mathcal X$. The same holds for $Z_{q,q-1}$ and the closure of the $\mathrm{GL}_q$-conjugation orbit of the nonidentity slices of $P$.

*Proof.* Let $d<2^k$ and $f\in I(\mathcal X)_d$. If $f\notin I(\mathcal Y)$, then $f(gP)\ne0$ for some $g\in G$. Since $\mathcal X$ is $G$-stable, $f\circ g\in I(\mathcal X)_d$ separates $P$ in degree $<2^k$, contradicting Theorem 3.1. So $I(\mathcal X)_d\subseteq I(\mathcal Y)_d$, and $\mathbb C[\mathcal Y]_d=S_d/I(\mathcal Y)_d$ is a $G$-equivariant quotient of $\mathbb C[\mathcal X]_d=S_d/I(\mathcal X)_d$. By complete reducibility, multiplicities can only drop. For commuting tuples, the one-entry theorem gives the identical degree bound for $Z_{q,q-1}$, which is stable under simultaneous conjugation. $\square$

So the unit tensor orbit closure, tested against a concise target with no padding, needs obstructions of degree $2^{\Omega(\sqrt q)}$. In the GCT treatment of determinant versus permanent, the failure of occurrence obstructions is attributed to padding (Kadish–Landsberg; Ikenmeyer–Panova; Bürgisser–Ikenmeyer–Panova; cited, not read). The concise square-zero class shows that removing padding removes neither the computational hardness of membership (Theorem 2.3) nor the high degree of obstructions (Theorem 3.2). That transfer to determinant versus permanent is only suggestive.

### 3.3 Transfers to the algebra side

Lemma 2.2 allows rational parametrizations, so it applies to closures of $\mathrm{GL}_N$-orbits acting on structure constants, where $g\cdot\mu(x,y)=g\,\mu(g^{-1}x,g^{-1}y)$ has denominator $\det g$.

**Corollary 3.3.** (a) **Nested Hilbert scheme, frame model.** Let $\mathcal H_n$ be the closure of the set of pairs (structure constants of an algebra isomorphic to $\overline K^{2n}$; a basis of an $n$-dimensional ideal). It is the closure of the image of the rational map $(g,h)\mapsto(g\cdot\mu_{2n},(ge_1,\dots,ge_n)h)$. Suppose deciding $(A,\text{basis of }I)\in\mathcal H_n$ is NP-hard by a reduction whose outputs are rational. (Over $\mathbb C$ this is asserted, modulo HI, by the idealization theorem of AlgebrasAndHilbertSchemes.md: the pair (idealization of the square-zero module, the module) is a limit of pairs (split algebra, ideal) iff the module is principal.) Then the conclusion of Theorem 2.3(1) holds for $\mathcal H_n$ in place of $V_q$. (b) **Smoothable algebras.** If deciding smoothability of algebras given by rational structure constants is NP-hard, then the variety of smoothable algebras, the orbit closure $\overline{\mathrm{GL}_N\cdot\mu_N}$ (Bläser–Lysikov Definition 2.3), has, unless $\mathrm{coNP}\subseteq\mathrm{MA}$, non-smoothable instances with no polynomial-size separating equation. By Bläser–Lysikov Corollary 3.6 (statement read), the same then holds for binding tensors at minimal border rank.

*Proof.* Lemma 2.2 with the stated parametrizations. A frame of an ideal of $\overline K^{2n}$ is a frame of a coordinate subspace, so every point of the defining set is in the image. Passing from subspaces to frames costs only the right action of $\mathrm{GL}_n$, which is in the parametrization. $\square$

Statement (b) is a pure implication; the hardness of smoothability is open.

## 4. Kills and obstructions

### 4.1 No consequence for fixed explicit families

Let $(T_n)$ be any polynomial-time uniform sequence, for instance matrix multiplication $\langle n,n,n\rangle$ or a padded permanent. The language $\{(1^n,1^r):\underline{\mathrm R}(T_n)\le r\}$ is a tally language. By Mahaney's theorem (1982; cited, not read), a sparse NP-hard set under many-one reductions gives $\mathrm P=\mathrm{NP}$. So NP-hardness of the general problem, on the square-zero class or anywhere, transfers no hardness to a fixed explicit family. Likewise Theorems 2.3 and 2.4 say that some unnamed instance has no small separating equation. Neither says anything about a lower-bound proof for one explicit sequence, which is the GCT situation (compare BILPS §2.6). The matrix multiplication tensor is not of minimal border rank and does not belong to the class.

### 4.2 Algebras of minimal border rank and $\omega$

The hard instances are structure tensors of modules $M=\overline K^{\,q}$ over $E=\overline K\oplus N$, $N^2=0$, $\dim E=\dim M$, and they are not binding (Lemma 2.1(iii)). Bläser–Lysikov (arXiv 1606.04253; Theorem 3.2, Corollaries 3.3 and 3.6, statements read) identify binding tensors at minimal border rank with smoothable algebras. The algebra $E\cong\overline K[y_1,\dots,y_{q-1}]/(y)^2$ is monomial, hence smoothable (their list in §3.3). So the hardness lives in the module, not the algebra, and gives nothing directly about smoothability. The idealization route to algebras is the open converse of AlgebrasAndHilbertSchemes.md; an earlier cube-zero encoding was killed in the earlier package MinimalBorderRankOfConciseTensorsIsNPHard.

For $\omega$: Wojtala (arXiv 2110.01684, Theorem 1 read) proves that powers of structure tensors of non-semisimple modules of bounded size cannot prove $\omega=2$ by restrictions. The yes-instances are of this type, so for each fixed $q$ they are irreversible, and the hardness concerns only growing $q$. JLP note that $1_A$-generic non-binding minimal border rank tensors are candidate laser-method seeds outside the binding barriers. The theorem makes recognising such seeds NP-hard, which is a restatement, not an $\omega$ consequence. KILLED as a source of results about $\omega$ or about algebras.

### 4.3 The unconditional generator route does not reach $V_q$ directly

The repository's unconditional barrier (Hamiltonian-cycle border lower bound, Kabanets–Impagliazzo generator on a design) gives "every equation of $X$ has large border size" for varieties $X$ that contain the image of a design generator $G$ whose coordinates are hard polynomials on nearly disjoint variable sets. For $V_q$:
- any generator of the form $\Phi\circ H$ (through the defining parametrization) is useless, because $f\circ\Phi\equiv0$ for every $f\in I(V_q)$. Such a generator hits no equation of $V_q$, and the hybrid argument starts from the zero polynomial;
- placing hard polynomials in coordinates of a linear subspace contained in $V_q$, for example $T=\sum_i a_i(y)\otimes e_i\otimes e_i$, is useless for the same reason: equations of $V_q$ vanish identically there;
- what is needed is that $G(\mathbb A^t)\subseteq V_q$ for a design generator with all $q^3$ coordinates of design type. A sub-box of side about $\sqrt{3q}$ has generic border rank above $q$. So this fails as soon as $G$ is dominant on such a box, and dominance would follow from private variables. The available design parameters do not guarantee private variables: overlaps of $\kappa\approx(\log N)^{1-a}$ times about $N^{1/2}$ coordinates against $m^2=2^{2(\log N)^a}$ variables. Undecided.

By Lemma 2.2, any proof of an unconditional barrier for $V_q$ on the class would follow from $\mathrm{coNP}\not\subseteq\mathrm{MA}$; the converse is not known. OPEN.

### 4.4 Isotypic conversion

van den Berg–Dutta–Gesmundo–Ikenmeyer–Lysikov (arXiv 2411.03444; Theorem 1.1, Corollary 1.2, Theorem 2.4 read) show that isotypic projections of metapolynomials cost a quasipolynomial factor when the group is $\mathrm{GL}_k$ with $k$ logarithmic in the number of coordinates. Their bound has the form $s\,k^{O(k^2)}d^{O(k^4)}$. For $\mathrm{GL}_q^3$ acting on $q^3$ coordinates, $k=q$ and the bound is $2^{\mathrm{poly}(q)}$. So the statement "natural proofs may be taken isotypic" does not transfer to this setting. Only the trivial direction is used: highest weight vector equations with small circuits are covered by Theorem 2.3.

### 4.5 Border cactus locus and the barrier lemma

Theorem 2.4 covers $\kappa_q$, but Lemma 2.2 does not: no polynomial dense parametrization of $\kappa_q$ is known, and verifying that a circuit vanishes on $\kappa_q$ is not known to be in $\mathrm{coRP}$. OPEN (question 3).

## 5. Prior-art notes

- **Read in full:** repository packages ConciseUniversality (README, decision theorem, corner lemmas, affine section theorem, one-entry theorem), UnconditionalNaturalProofsBarrier, NaturalProofsBarrierTradeoff (README and proofs); the earlier package MinimalBorderRankOfConciseTensorsIsNPHard (verdict table, §2, §4.1). Unaudited packages throughout.
- **Read (statements and proofs):** BILPS (arXiv 1911.02534) §8.3: Definitions 8.11–8.12, Theorem 8.13 with proof, Lemma 8.14, Corollary 8.15. Bläser–Ikenmeyer–Jindal–Lysikov (ECCC 2018-064): the natural-proof definition, Lemma 16 and the proof of Theorem 4.
- **Read (statements):** JLP Prop. 1.2, Prop. 1.3, Thm 1.4, Prop. 1.5, Thm 1.6, §2.1; Bläser–Lysikov Thm 3.2 and Cor. 3.3, 3.6; Wojtala Thm 1; van den Berg et al. Thm 1.1, Cor. 1.2, Thm 2.4. Abstracts only: Chatterjee–Kumar–Ramya–Saptharishi–Tengse (arXiv 2004.14147); Gałązka (1605.08005); Efremenko–Garg–Oliveira–Wigderson (1710.09502); Björklund–Kaski (2310.11926); Jagiełła–Jelisiejew (2409.06025).
- **Cited from general knowledge, not read:** Boppana–Håstad–Zachos; Karp–Lipton; Adleman; Mahaney; Berkowitz; the identity test for circuits of exponential degree (Ibarra–Moran, Schönhage); the padding literature on determinant versus permanent.
- **Closest prior art:** the repository package GeometryForecasts (its separating-equations note) already specializes BILPS 8.13 to $V_n$ over $\mathbb C$, with hypothesis $\mathrm{coNP}\not\subseteq\exists\mathrm{BPP}$, using padded, non-concise integer instances. It has no concise class, no 111 statement, no positive characteristic, no commuting-tuple or relative version, and no polynomially-many or rank-method variants. JLP already show that the 111-equations fail to characterize minimal border rank for $m\ge7$, and a $7\times7\times7$ instance of exactly the square-zero type is easy to write down. That unconditional insufficiency is not ours.
- **Searched, not found:** arXiv full-text and abstract search for "natural proofs" with "border rank"; "algebraic natural proofs" (five hits, listed above); "principal component" with "commuting matrices"; "minimal border rank" (ten hits; none on complexity barriers). Repository package list grepped for natural, barrier, GCT, secant, occurrence, orbit closure, matrix multiplication, minimal border rank and smoothable. Repository folders grepped for "natural proof", "coNP", "occurrence obstruction" and "highest weight". No barrier on a concise class, no barrier for the principal component of commuting matrices, and no degree bound for obstructions to the unit tensor orbit closure were found. Searches were not exhaustive.

## 6. Open questions (most promising first)

1. **Degree of separators on the NP-hard family.** Do the non-colourable instances have separating equations of degree polynomial in $q$? A negative answer gives an unconditional degree lower bound on an NP-hard family and upgrades Theorem 3.2 from one sequence to the hard class. A positive answer locates the barrier of Theorem 2.3 in circuit size alone.
2. **An unconditional barrier for $V_q$.** Does $V_q$, or the circuit-span variety $Y$, contain the image of a design generator with hard coordinates (§4.3)? This would make the paper's central variety carry an unconditional natural-proofs barrier.
3. **Barrier lemma for the cactus locus.** Find a polynomial-size dense parametrization of $\kappa_q$, or another way to verify vanishing on it. Border cactus rank has the same gap on the class, and it is the natural limit of all vector-bundle methods.
4. **Arbitrary complex constants.** Can Lemma 2.2 be extended to circuits with transcendental constants? Bläser–Ikenmeyer–Jindal–Lysikov assert a version with a weaker class, without proof in the text read. This decides whether the barrier is about constant-free proofs only.
5. **Smoothability hardness.** It would activate Corollary 3.3(b) and move the barrier to the Hilbert scheme of points and to binding tensors.
6. **Asymptotic rank of the algebraic no-instances.** Is it $q$? Over $\mathbb R$ the package proves this. Under the general asymptotic rank conjecture, border rank at every finite power would then be NP-hard while the asymptotic value is trivial.

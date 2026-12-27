# Linear shift systems over the integers are decidable, and exact positions for discovery problems

Status: Informal, for review.

**Summary.** Integer sequences $x\in(\mathbb Z^n)^{\mathbb N}$ subject to a constant-coefficient linear shift system $L(\sigma)x=b$ with $L\in\mathrm{Mat}_{s\times n}(\mathbb Z[\sigma])$ and $b\in\mathbb Z^s$ a constant vector were listed as an open cell of the window-properness dichotomy. We prove that their solvability is **decidable**, both one-sided and two-sided. The proof turns a solution into a homomorphism to $\mathbb Z$ from a finitely generated $\mathbb Z[t]$-module $E$. Fatou's lemma on integer rational power series then reduces the question to a primitivity test in a finitely generated free abelian group. The same reduction shows that the **local–global principle fails**. The single equation $4x_{k+1}-x_k=1$ is solvable over $\mathbb Q$, over $\mathbb R$, over every $\mathbb Z_p$ and on every finite window, yet it has no integer solution. Second, we settle Open Question 2 of the field-invariants map. The field $\mathbb Q(\sqrt p:p\in S)(t)$, with $S$ a c.e. set of primes of degree $0'$, has $\mathbb Z$ Diophantine, and its $\mathrm{H10}\le_T\mathrm{Root}$. Third, we place the discovery problems of the Universal Engine exactly in the hierarchy:
- solvability is $\Sigma^0_1$-complete;
- "optimum $=v$" is $D_2$-complete;
- over arithmetical theories everything shifts to $\Sigma^0_n$;
- over the non-elementary class of $\omega$-models, the Engine's finite-witness theorem fails, solvability becomes $\Pi^1_1$-complete and "optimum $=v$" becomes $\Pi^1_1\wedge\Sigma^1_1$-complete.

Last, the Engine run over algebraic fields with root questions has a finite optimum exactly when a system has finitely many minimal fields of solvability. This again violates the finite-witness theorem, although its hypothesis (1) holds.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Solvability of $L(\sigma)x=b$ in $(\mathbb Z^n)^{\mathbb N}$ (constant $b$) is decidable. Criterion: a computable element $z$ is primitive in a computable f.g. free group $P$ | PROVED (modulo standard effective commutative algebra over $\mathbb Z[t]$) |
| 1′ | Same for two-sided sequences $(\mathbb Z^n)^{\mathbb Z}$ over $\mathbb Z[t,t^{-1}]$ | PROVED (same proof, two-sided Fatou) |
| 1a | Universal reduction: for every commutative ring $R$, $L(\sigma)x=b$ is solvable in $(R^n)^{\mathbb N}$ iff some $\mathbb Z$-linear $h:E\to R$ has $h(z)=1$ | PROVED |
| 1b | Local–global fails: $4x_{k+1}-x_k=1$ is solvable over $\mathbb Q,\mathbb R$, every $\mathbb Z_p$ and on every finite window, but not over $\mathbb Z$ | PROVED |
| 1c | If $E\otimes\mathbb Q$ is $\mathbb Q[t]$-torsion (e.g. $s=n$, $\det L\ne0$), every solvable system has an integer solution that is a linear recurrence with monic integer characteristic polynomial | PROVED |
| 2 | A characteristic-0 field $K$ with $\mathbb Z$ Diophantine in $K$ (parameter $t$) and $\mathrm{H10}(K)\equiv_T\mathrm{Root}(K)\equiv_T0'$: $K=\mathbb Q(\sqrt{p}:p\in S)(t)$ | PROVED (modulo Denef 1978) |
| 3a | Engine discovery over c.e. theories: $V<\infty$ and $V\le b$ are $\Sigma^0_1$-complete; $V=v$ ($v\ge1$) is $D_2$-complete; $V$ is upper semicomputable and $\le_T0'$ | PROVED |
| 3b | Over $\Sigma^0_n$ axiom sets: $\Sigma^0_n$-complete, resp. $D_2(\Sigma^0_n)$-complete | PROVED |
| 3c | Over $\omega$-models of a c.e. $T\supseteq\mathrm{ACA}_0$: hypothesis (1) does not give a finite strategy; $V\le b$ is $\Pi^1_1$-complete; $V=v$ is complete for $\{A\cap\bar B: A,B\in\Pi^1_1\}$ | PROVED |
| 4 | Engine over algebraic extensions of $\mathbb Q$ with root questions and answer "system $\Sigma$ solvable": (1) always holds; $V<\infty$ iff $\Sigma$ has finitely many minimal fields of solvability up to conjugacy; this set is $\Sigma^0_2$. E.g. $x^2+1=0$ has $V=1$, $x^2+y^2+1=0$ has $V=\infty$ | PROVED (upper bound); exact level OPEN |

## 1. Linear shift systems over $\mathbb Z$

**Setting.** We use unknown sequences $x_1,\dots,x_n\in\mathbb Z^{\mathbb N}$, the left shift $(\sigma x)_k=x_{k+1}$, and equations
$$\sum_{j}L_{ij}(\sigma)\,x_j=b_i\qquad(1\le i\le s),$$
holding at every index $k$, with $L_{ij}\in\mathbb Z[t]$ and $b_i\in\mathbb Z$. Every linear window system $Ax_k+Bx_{k+1}=c$ has this form, and every such system is equivalent to a window system (Lemma 0.1 of WindowPropernessDichotomyForShiftDiophantineProblems). Write $r_i=(L_{i1},\dots,L_{in})\in F:=\mathbb Z[t]^n$.

**Step 1: solutions are functionals.** A tuple $x$ is the same thing as a $\mathbb Z$-linear $\varphi:F\to\mathbb Z$, with $\varphi(t^ke_j)=x_{j,k}$. Then $(L(\sigma)x)_{i,k}=\varphi(t^kr_i)$. So $x$ solves the system iff
$$\varphi(t^kr_i)=b_i\quad\text{for all }i,k. \tag{$*$}$$

**Step 2: the module $E$.** Let $\mathbb Z_{\rm triv}$ be $\mathbb Z$ with $t$ acting as $1$. Put
$$E=(F\oplus\mathbb Z_{\rm triv})/U,\qquad U=\mathbb Z[t]\text{-span of }(r_i,-b_i),\qquad z=[0,1]\in E .$$
$E$ is a finitely presented $\mathbb Z[t]$-module and $tz=z$.

**Lemma 1.1.** Let $R$ be any abelian group with $1\in R$ replaced by an element $\rho$. Sequences in $R$ solving $L(\sigma)x=b\rho$ correspond to $\mathbb Z$-linear $h:E\to R$ with $h(z)=\rho$. In particular, for a ring $R$ the system is solvable in $(R^n)^{\mathbb N}$ iff some $\mathbb Z$-linear $h:E\to R$ has $h(z)=1$.

*Proof.* Given $\varphi$ with $(*)$, put $h[f,m]=\varphi(f)+m\rho$. The $\mathbb Z$-span of $U$ is spanned by $t^k(r_i,-b_i)=(t^kr_i,-b_i)$, because $t$ acts trivially on the second summand. Hence $h$ vanishes on $U$, and $h(z)=\rho$. Conversely, put $\varphi(f)=h[f,0]$. From $h[t^kr_i,-b_i]=0$ we get $\varphi(t^kr_i)=b_ih(z)=b_i\rho$. $\square$

Every pair $(E,z)$ with $E$ a f.g. $\mathbb Z[t]$-module and $tz=z$ arises this way. Present $E$ by generators $g_1,\dots,g_n$ together with $z$. Every relation then has the form $(r,-m)$.

**Step 3: reduction to the torsion-free, $\mathbb Q[t]$-torsion part.** Let $T_{\mathbb Z}$ be the $\mathbb Z$-torsion of $E$, and $E'=E/T_{\mathbb Z}$. Every $h:E\to\mathbb Z$ kills $T_{\mathbb Z}$, so we may work in $E'\subseteq V:=E\otimes\mathbb Q$, a f.g. $\mathbb Q[t]$-module. Let $V_{\rm tor}$ be its $\mathbb Q[t]$-torsion and $E'_1=E'\cap V_{\rm tor}$. Because $E'$ is $\mathbb Z$-torsion-free, $E'_1$ is the $\mathbb Z[t]$-torsion submodule of $E'$. Also $z\in E'_1$, since $(t-1)z=0$.

**Lemma 1.2.** $E'/E'_1$ is a free abelian group. Hence $E'\cong E'_1\oplus E'/E'_1$ as groups, and some $h:E'\to\mathbb Z$ has $h(z)=1$ iff some $h_1:E'_1\to\mathbb Z$ has $h_1(z)=1$.

*Proof.* $E'/E'_1$ embeds in $V/V_{\rm tor}\cong\mathbb Q[t]^r$. It is generated over $\mathbb Z[t]$ by finitely many vectors. A common denominator $m$ of their coordinates in a $\mathbb Q[t]$-basis gives $E'/E'_1\subseteq\frac1m\mathbb Z[t]^r$, a free abelian group, and subgroups of free abelian groups are free. A free quotient splits. Extend $h_1$ by $0$ on a complement. $\square$

**Step 4: Fatou.** $V_{\rm tor}$ is finite-dimensional over $\mathbb Q$, with $t$ acting by a matrix $T$. Split $V_{\rm tor}=\bigoplus_fV_f$ into primary components, $f$ running over the monic $\mathbb Q$-irreducible factors of the minimal polynomial of $T$. Put $V_{\rm int}=\bigoplus_{f\in\mathbb Z[x]}V_f$ and $V_{\rm non}=\bigoplus_{f\notin\mathbb Z[x]}V_f$, with $\mathrm{pr}$ the projection onto $V_{\rm int}$. Since $f=x-1$ is integral, $z\in V_{x-1}\subseteq V_{\rm int}$.

**Lemma 1.3.** Every $h_1:E'_1\to\mathbb Z$ is $\lambda\circ\mathrm{pr}$ for a $\mathbb Q$-linear $\lambda:V_{\rm int}\to\mathbb Q$ with $\lambda(P)\subseteq\mathbb Z$, where $P:=\mathrm{pr}(E'_1)$. Conversely, every such $\lambda$ gives an $h_1$.

*Proof.* $E'_1$ spans $V_{\rm tor}$: if $v\in V_{\rm tor}$ then $mv\in E'$ for some $m\ge1$, and $mv\in V_{\rm tor}$. So $h_1$ extends to a $\mathbb Q$-linear $\lambda$ on $V_{\rm tor}$. For $w\in E'_1$, the sequence $a_k=\lambda(T^kw)$ is integral, because $E'_1$ is $t$-stable, and it satisfies a linear recurrence over $\mathbb Q$. By Fatou's lemma (Fatou 1906), its generating function is $P(x)/Q(x)$ with $P,Q\in\mathbb Z[x]$ and $Q(0)=1$. So the minimal recurrence polynomial $m_a$ of $(a_k)$ is monic in $\mathbb Z[x]$. Write $w=\sum_fw_f$, so that $a=\sum_fa^{(f)}$ with $a^{(f)}_k=\lambda(T^kw_f)$. The minimal polynomials of the $a^{(f)}$ are powers of distinct irreducibles. Hence $m_a$ is the product of those of the nonzero $a^{(f)}$. By Gauss's lemma each monic irreducible factor of a monic integer polynomial is integral, so $a^{(f)}=0$ for $f\notin\mathbb Z[x]$. Thus $\lambda$ vanishes on all $\mathrm{pr}_f(E'_1)$ with $f$ non-integral, and these span $V_{\rm non}$. The converse is immediate. $\square$

**Lemma 1.4.** $P$ is a finitely generated free abelian group containing $z$.

*Proof.* $E'_1$ is a f.g. $\mathbb Z[t]$-module, and $\mathrm{pr}$ is $t$-equivariant. The minimal polynomial $\mu$ of $T|_{V_{\rm int}}$ is monic in $\mathbb Z[x]$. So the action of $\mathbb Z[t]$ on $V_{\rm int}$ is spanned over $\mathbb Z$ by $1,T,\dots,T^{\deg\mu-1}$, and $P$ is generated as a group by $T^i\mathrm{pr}(w_l)$ for finitely many generators $w_l$. $P$ is torsion-free, hence free. Finally, $z=\mathrm{pr}(z)\in P$. $\square$

**Theorem 1.** $L(\sigma)x=b$ has a solution in $(\mathbb Z^n)^{\mathbb N}$ iff $z$ is primitive in $P$ (that is, $z\notin dP$ for every $d\ge2$; in particular $z\ne0$). This is decidable.

*Proof.* By Lemmas 1.1–1.3 a solution exists iff some $\lambda$ with $\lambda(P)\subseteq\mathbb Z$ has $\lambda(z)=1$. In a free group $P\cong\mathbb Z^r$ this holds iff $z$ is primitive, since every homomorphism $P\to\mathbb Z$ extends $\mathbb Q$-linearly to $V_{\rm int}=\mathbb QP$. Each step is effective:
- presenting $E$;
- the $\mathbb Z$-torsion and the $\mathbb Z[t]$-torsion submodules of f.g. $\mathbb Z[t]$-modules, by Gröbner bases over $\mathbb Z[t]$ and saturation (Adams–Loustaunau, *An Introduction to Gröbner Bases*, Ch. 4; Seidenberg's constructive commutative algebra);
- factoring over $\mathbb Q[x]$;
- the primary projections, by linear algebra;
- generators of $P$;
- primitivity, from the Smith normal form of the coordinates of $z$ in a basis of $P$. $\square$

**Theorem 1′ (two-sided).** For $x\in(\mathbb Z^n)^{\mathbb Z}$, replace $\mathbb Z[t]$ by $\mathbb Z[t,t^{-1}]$. Now $T$ is invertible and each $a_k$, $k\in\mathbb Z$, is integral. Fatou applied in both directions makes $m_a$ monic in $\mathbb Z[x]$ with constant term $\pm1$. So $V_{\rm int}$ becomes the sum of the components with $f\in\mathbb Z[x]$ and $f(0)=\pm1$, on which $T^{-1}\in\mathbb Z[T]$. Lemma 1.2 holds with $\frac1m\mathbb Z[t,t^{-1}]^r$. The criterion and its decidability are the same.

**Corollary 1a (the example).** Take $4x_{k+1}-x_k=1$. Here $E\cong\mathbb Z[t]/((t-1)(4t-1))$ with $z=[4t-1]$. Via $f\mapsto(f(1),f(1/4))$ we have $V=V_{x-1}\oplus V_{x-1/4}$. The second component is non-integral, $P=\{f(1)\}=\mathbb Z$ and $z\mapsto3$, so there is no integer solution. Directly: $|x_{k+1}-\tfrac13|=\tfrac14|x_k-\tfrac13|$ forces eventually $x_k=0$, and then $x_{k+1}=\tfrac14$. However:
- $x\equiv\tfrac13$ solves it over $\mathbb Q$, $\mathbb R$ and every $\mathbb Z_p$ with $p\ne3$;
- over $\mathbb Z_3$, $4$ is a unit, so any $x_0$ works; by Lemma 1.1 the witness is $h(f)=(f(1)-f(1/4))/3$;
- every finite window has an integer solution, by choosing $x_K$ and running $x_k=4x_{k+1}-1$ backwards.

So neither local solvability nor finite truncation decides the problem. The example $(2\sigma-1)x=b$ quoted with the open cell is always solvable, by $x\equiv b$.

**Corollary 1c.** If $V=V_{\rm tor}$ then $E'=E'_1$, and the solution $x_{j,k}=\lambda(T^k\mathrm{pr}(g_j))$ is a linear recurrence whose characteristic polynomial divides the monic integer polynomial $\mu$. In general the free summand of Lemma 1.2 carries an arbitrary complement, and we make no recurrence claim.

**Remarks.**
- Over a field $k$, $k^{\mathbb N}$ is an injective cogenerator for $k[t]$, so solvability is pure linear algebra (Oberst's duality for behaviours; Willems). Over $\mathbb Z$, $\mathbb Z^{\mathbb N}=\mathrm{Hom}_{\mathbb Z}(\mathbb Z[t],\mathbb Z)$ is not injective. The obstruction sits in $\mathrm{Ext}^1_{\mathbb Z}(E/\mathbb Zz,\mathbb Z)$ and is detected by Fatou's lemma.
- With the inequalities $x\ge0$ added, the problem becomes a non-termination question for integer linear-constraint loops (Ben-Amram, Genaim and Masud 2012). We do not settle it.

## 2. A field with $\mathbb Z$ Diophantine and $\mathrm{H10}\le_T\mathrm{Root}$

Open Question 2 of HilbertTenthFieldInvariantsMap asks for a characteristic-0 field with $\mathbb Z$ Diophantine and $\mathrm{H10}(K)\le_T\mathrm{Root}(K)$. The package suggested looking among algebraic fields, where it remains open (see item 5 of H10EveryNumberFieldOpenProblemsAfterSevenRounds). A transcendental field suffices.

**Theorem 2.** Let $S=\{p_e:e\in K_{\rm halt}\}$, where $p_e$ is the $e$-th prime and $K_{\rm halt}$ is the halting set. Put $F=\mathbb Q(\sqrt p:p\in S)$ and $K=F(t)$. Then $\mathbb Z$ is Diophantine in $K$ with the parameter $t$, and $\mathrm{H10}(K)\equiv_T\mathrm{Root}(K)\equiv_T0'$. This holds both for the plain language and for the language with $t$.

*Proof.*
1. *$\mathbb Z$ is Diophantine.* $F\subseteq\mathbb R$ is formally real. Denef (Trans. AMS 242, 1978) defines $\mathbb Z$ existentially in $F(t)$ over $\mathbb Z[t]$ for every formally real $F$.
2. *$\mathrm{Root}(K)\equiv_TS\equiv_T0'$.* $F$ is algebraically closed in $F(t)$, so $\mathrm{Root}(K)=\mathrm{Root}(F)$. Then $x^2-p\in\mathrm{Root}(F)$ iff $p\in S$: the positive squarefree $m$ with $\sqrt m\in F$ are exactly the products of primes in $S$, by Kummer theory. So $S\le_m\mathrm{Root}(F)$. Conversely, given $f$, compute the fields $\mathbb Q(\alpha)$ for its roots $\alpha$. Test whether $\mathbb Q(\alpha)$ is elementary-abelian of exponent 2 and real, and compute its quadratic subfields $\mathbb Q(\sqrt{m_i})$. Then $\alpha\in F$ iff all prime factors of the $m_i$ lie in $S$, which takes finitely many queries to $S$.
3. *$\mathrm{H10}(K)\le_T0'$.* $S$ is c.e., so $F$ is a c.e. subfield of a computable copy of $\bar{\mathbb Q}$ and has a computable presentation. Hence $K$ is computably presentable, and $\mathrm{H10}(K)$, with or without $t$, is c.e. by search.
4. *$\mathrm{H10}(K)\ge_T0'$.* Since $\mathbb Z$ is Diophantine, $\mathrm{H10}(\mathbb Z)\le_m\mathrm{H10}(K;t)$. For the plain language the bound is not needed: plain $\mathrm{H10}(K)\le_T0'\equiv_T\mathrm{Root}(K)$ already holds. $\square$

So property (g) is compatible with a Diophantine $\mathbb Z$, and the row "(¬e) ∧ (g)" of the map is realised. The parameter-free version with $\mathbb Z$ parameter-free Diophantine, and the algebraic version, remain open.

## 3. Exact positions for Engine discovery (UniversalEngineDiscovery × hierarchy)

A presentation $\Pi$ consists of:
- a theory $T$;
- effective question and answer menus, with finitely many answers;
- formulas for bits and validity;
- computable natural-number prices.

$V(\Pi)=V(\mathrm{Mod}\,T)$ as in UniversalEngineDiscovery §1.

**Theorem 3a.** For c.e. $T$:
- $\{\Pi:V<\infty\}$ and $\{(\Pi,b):V\le b\}$ are $\Sigma^0_1$-complete;
- for each $v\ge1$, $\{\Pi:V=v\}$ is $D_2$-complete;
- $\{V=0\}$ is $\Sigma^0_1$-complete;
- the optimum is upper semicomputable ($V=\lim_sV_s$, nonincreasing) and $V\le_T0'$, but it is bounded by no computable function of $\Pi$ on solvable presentations.

*Proof.* *Upper bounds.* $V\le b$ iff some finite tree of price $\le b$ has finite deductions of all its leaf implications from $T$ (Discovery Thm 1 and completeness). This is $\Sigma^0_1$. Then $V=v$ is $\Sigma^0_1\wedge\Pi^0_1$.

*Lower bounds.* For $V<\infty$ and $V\le b$ use Discovery barrier 1. For $D_2$, take machines $e,e'$ and independent atoms $P,P',B$. Include the axiom $P$ (respectively $P'$) at the halting stage of $e$ (respectively $e'$). Ask one question $B$ of price $v$. Use two answers, valid under $P'\vee(P\wedge B)$ and $P'\vee(P\wedge\neg B)$.
- If $e'$ halts, the first answer is always valid, so $V=0$.
- If $e'$ does not halt and $e$ halts, asking $B$ is correct. No price-0 tree works, since $B$ is independent and $P'$ is not forced. So $V=v$.
- If neither halts, a model of $\neg P\wedge\neg P'$ admits no valid answer, so $V=\infty$.

Thus $V=v$ iff $e\in K_{\rm halt}$ and $e'\notin K_{\rm halt}$, the $D_2$-complete set. The last clause is barrier 3. $\square$

**Theorem 3b.** If the axiom set of $T$ is $\Sigma^0_n$ ($n\ge1$), the same statements hold with $\Sigma^0_n$ and $D_2(\Sigma^0_n)$. For the upper bound, a proof uses finitely many axioms, each a $\Sigma^0_n$ fact. For hardness, include $P$ iff $x\in A$ for a $\Sigma^0_n$-complete set $A$.

**Theorem 3c (ω-models).** Use the two-sorted language of second-order arithmetic. Let $T\supseteq\mathrm{ACA}_0$ be c.e. and $S$ the class of $\omega$-models of $T$.
1. Hypothesis (1) of Discovery Thm 1 no longer gives a finite strategy. Take questions "$n\in X$" at price 1 and answers "$X$ infinite" and "$X$ finite". Each record determines the answer, but $V(S)=\infty$: every finite tree reads finitely many bits, and the arithmetical-in-$X$ $\omega$-models for a finite and an infinite $X$ that agree on those bits are both in $S$.
2. $\{(\Pi,b):V(S)\le b\}$ is $\Pi^1_1$-complete.
3. $\{\Pi:V(S)=v\}$ is complete for the differences $A\setminus B$ with $A,B\in\Pi^1_1$.

*Proof.* *Upper bound.* $V\le b$ says that some finite tree is correct in every countable coded $\omega$-model of $T$; by downward Löwenheim–Skolem, countable models suffice. Correctness in a coded model is arithmetical in the code, so the statement is $\Pi^1_1$.

*Hardness.* A $\Pi^1_1$ sentence $\sigma=\forall X\theta(X)$ holds iff it holds in every $\omega$-model of $\mathrm{ACA}_0$. Truth passes down by absoluteness of arithmetical $\theta$, and a counterexample $X$ lies in the $\omega$-model of sets arithmetical in $X$. With no questions and one answer valid iff $\sigma$, we get $V=0$ iff $\sigma$ is true. For item 3, repeat the construction of 3a with the sentences $\sigma,\sigma'$ in place of $P,P'$. In the third case an $\omega$-model containing counterexamples to both $\sigma$ and $\sigma'$ exists. $\square$

*Cross.* The unsolvability side of the analytic compiler, a $\Pi^1_1$-complete problem by Ganz (Hexagon 2612.00734) and UniversalSigmaOneOneDiophantineEquations, sits at exactly the level of Engine optimisation over $\omega$-models. The compactness hypothesis flagged in UniversalEngineDiscovery §1 is the whole gap between $\Sigma^0_1$ and $\Pi^1_1$.

## 4. The Engine over algebraic fields

Let the worlds be the algebraic extensions $K$ of $\mathbb Q$. The questions are "$f$ has a root in $K$" ($f\in\mathbb Z[x]$, price 1), and the answer is "the system $\Sigma$ is solvable in $K$".

**Theorem 4.**
1. (1) holds: the root record determines which number fields embed in $K$, hence $K$ up to isomorphism (a classical fact for algebraic fields).
2. $V<\infty$ iff the set $U_\Sigma=\{K:\Sigma\text{ solvable in }K\}$ is a finite union $\bigcup_{j\le m}\{K\supseteq L_j\}$ for number fields $L_j$, i.e. iff $\Sigma$ has finitely many minimal fields of solvability up to conjugacy. Then $V\le m$.
3. $\{\Sigma:V<\infty\}$ is $\Sigma^0_2$.

*Proof of 2.* Suppose a finite tree reads $f_1,\dots,f_r$. For $K\in U_\Sigma$, let $K_0$ be generated by one chosen root in $K$ of each $f_i$ that has a root in $K$. Then $K_0\subseteq K$ has the same record, so $K_0\in U_\Sigma$, and $U_\Sigma$ is upward closed. There are finitely many such $K_0$. Conversely, a scan of minimal polynomials of primitive elements of the $L_j$ works. For item 3: there exist $L_1,\dots,L_m$ in which $\Sigma$ is solvable, such that for every number field $L$ and every candidate solution in $L$, $L$ contains a conjugate of some $L_j$. $\square$

*Examples.* $x^2+1=0$ has $U=\{K\ni i\}$, so $V=1$. For $x^2+y^2+1=0$ the minimal fields include infinitely many imaginary quadratic fields in which $(-1,-1)$ splits, those where $2$ does not split, so $V=\infty$. So Discovery Theorem 1 fails on this non-elementary class although (1) holds, mirroring the enumeration reduction $\mathrm{H10}(K)\le_e\mathrm{Root}(K)$ of AlgebraicFieldsHilbertTenthSpectrum.

## Earlier packages affected

- **WindowPropernessDichotomyForShiftDiophantineProblems:** Open Question 2 / table row "linear constant-coefficient shift systems over $\mathbb Z$" is settled: decidable (Theorem 1). The quoted 2-adic example is always solvable; the genuine obstruction is Corollary 1a. The coefficient-ring line of the dichotomy now reads "linear systems over $\mathbb Z$: decidable, with no local–global principle".
- **HilbertTenthFieldInvariantsMap:** Open Question 2 is answered yes (Theorem 2), with $\mathbb Z$ Diophantine with a parameter. The algebraic and parameter-free versions stay open.
- **UniversalEngineDiscovery:** §5–6 barriers sharpened to exact completeness (Theorem 3a–b). The "single intended structure / separate compactness" caveat of §1 is quantified (Theorem 3c, Theorem 4).
- **TensorRankChartsAreExactlyTheExistentiallyDefinableSets, TensorLadderRealisesTheArithmeticalAndAnalyticHierarchy:** the "$\mathbb F_q(t)$ class unidentified" and "higher levels over $\mathbb F_q(t)$" entries were already settled by Goel (Hexagon 2612.04094, Thm C) and PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM. We record the change; there is no new work here.

## Open questions

1. Linear shift systems over $\mathbb Z$ with nonnegativity $x\ge0$, or with $b$ an arbitrary integer linear recurrence.
2. Theorem 1 over $\mathbb Z[t_1,\dots,t_d]$ ($d\ge2$ commuting shifts on $\mathbb Z^{\mathbb N^d}$), where the free part need not be free abelian in the same way.
3. A characteristic-0 field with $\mathbb Z$ parameter-free Diophantine and $\mathrm{H10}\le_T\mathrm{Root}$, or an algebraic one.
4. The exact level of $\{\Sigma:V<\infty\}$ in Theorem 4 (decidable? $\Sigma^0_2$-complete?).

## Credits

- P. Fatou (1906, rational power series with integer coefficients).
- C. F. Gauss (Gauss's lemma).
- U. Oberst and J. C. Willems (duality for linear shift-invariant behaviours over fields).
- W. Adams and P. Loustaunau; A. Seidenberg (effective commutative algebra).
- A. M. Ben-Amram, S. Genaim and A. N. Masud (integer linear-constraint loops).
- J. Denef (Trans. AMS 242, 1978: $\mathbb Z$ Diophantine in $F(t)$ for formally real $F$).
- E. Kummer theory for multiquadratic fields.
- D. Goel (Hexagon 2612.04094).
- D. Ganz (Hexagon 2612.00734).
- The UniversalEngineDiscovery package (finite-witness theorem and barriers).
- The earlier packages named above.

Authored by AI; not verified by humans.

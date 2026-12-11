# Proofs — Ghost transport equals provable soundness

## 0. Conventions

A frame on an instance $I=(W,C)$ is $(A,\mathbf 1,\mathrm{ev},(A_\alpha,K_\alpha))$ as in GhostFramesFoundations: $A$ a real vector space, $\mathrm{ev}_w(\mathbf 1)=1$, increasing subspaces $A_\alpha\ni\mathbf 1$, increasing convex cones $K_\alpha\subseteq A_\alpha$ with $\mathrm{ev}_w\ge 0$ on $K_\alpha$ for $w\in C$. We assume $\mathbf 1\in K_0$ (the constant 1 is known to be non-negative). Ghosts: $G_\alpha(I)=\{E\in A_\alpha^\sharp: E(\mathbf 1)=1,\ E|_{K_\alpha}\ge 0\}$. Obstruction rank $\rho(I)=\min\{\alpha: G_\alpha(I)=\emptyset\}$.

**(OU) at α:** for every $a\in A_\alpha$ there is $\lambda\ge 0$ with $\lambda\mathbf 1-a\in K_\alpha$.

**Archimedean closure:** $K^{\rm arch}=\{a: a+\varepsilon\mathbf 1\in K\ \forall\varepsilon>0\}$. It is a convex cone containing $K$.

A **transfer** with shift $h$ is a linear unital $\varphi: A'\to A$ with $\varphi(A'_\alpha)\subseteq A_{h(\alpha)}$. It is a **ghost morphism at α** if $E\circ\varphi|_{A'_\alpha}\in G_\alpha(I')$ for all $E\in G_{h(\alpha)}(I)$.

## 1. Archimedean separation

**Lemma 1.** Let $V$ be a real vector space, $K\subseteq V$ a convex cone with $\mathbf 1\in K$, and assume (OU): for every $a$ there is $\lambda\ge0$ with $\lambda\mathbf 1-a\in K$. Let $G=\{E\in V^\sharp: E(\mathbf 1)=1, E|_K\ge 0\}$.

(a) $G=\emptyset$ iff $-\mathbf 1\in K$, iff $K^{\rm arch}=V$.

(b) If $G\ne\emptyset$, then $K^{\rm arch}=\{a: E(a)\ge 0\ \forall E\in G\}$.

*Proof.* (a) If $-\mathbf 1\in K$ and $E\in G$ then $E(-\mathbf 1)=-1\ge 0$, impossible. If $-\mathbf 1\in K$ then for any $a$ choose λ with $\lambda\mathbf 1+a\in K$ (OU applied to $-a$); then $a+\varepsilon\mathbf 1=(\lambda\mathbf 1+a)+(\lambda-\varepsilon)(-\mathbf 1)$ if $\varepsilon\le\lambda$ and $=(\lambda\mathbf 1+a)+(\varepsilon-\lambda)\mathbf 1$ otherwise, both in $K$; so $K^{\rm arch}=V$. If $K^{\rm arch}=V$ then $-\mathbf 1+\tfrac12\mathbf 1\in K$, so $-\mathbf 1\in K$ by scaling. The remaining implication ($G=\emptyset\Rightarrow-\mathbf 1\in K$) follows from (b)'s construction: suppose $-\mathbf 1\notin K$; we build a ghost below.

(b) and the construction. Assume $-\mathbf 1\notin K$. By scaling, $-s\mathbf 1\notin K$ for all $s>0$. Define $\sigma(a)=\inf\{t\in\mathbb R: a+t\mathbf 1\in K\}$. The set is non-empty by (OU) and upward closed (since $\mathbf 1\in K$). Properties:

* $\sigma(a+b)\le\sigma(a)+\sigma(b)$ and $\sigma(\lambda a)=\lambda\sigma(a)$ for $\lambda>0$ (cone).
* $\sigma(a)>-\infty$: if $a+t\mathbf 1\in K$ for arbitrarily negative $t$, then with $\lambda\mathbf 1-a\in K$ we get $(\lambda+t)\mathbf 1\in K$ for arbitrarily negative $\lambda+t$, contradicting $-s\mathbf 1\notin K$.
* $\sigma(0)=0$, $\sigma(\mathbf 1)=-1$, $\sigma(-\mathbf 1)=1$, by the same fact.
* $\sigma(k)\le 0$ for $k\in K$.

Let $p(a)=\sigma(-a)$, a real sublinear functional. Now let $a_0\notin K^{\rm arch}$: there is $\varepsilon>0$ with $a_0+\varepsilon\mathbf 1\notin K$. Then $\sigma(a_0)\ge\varepsilon$: if $a_0+t\mathbf 1\in K$ with $t<\varepsilon$ then $a_0+\varepsilon\mathbf 1=(a_0+t\mathbf 1)+(\varepsilon-t)\mathbf 1\in K$. On $\mathbb R a_0$ put $E_0(sa_0)=-s\sigma(a_0)$. Domination $E_0\le p$: for $s\ge0$, $-s\sigma(a_0)\le s\sigma(-a_0)=p(sa_0)$ because $0=\sigma(0)\le\sigma(a_0)+\sigma(-a_0)$; for $s<0$, $E_0(sa_0)=|s|\sigma(a_0)=\sigma(|s|a_0)=p(sa_0)$. (If $a_0$ is a multiple of $\mathbf 1$ the same formulas are consistent.) By Hahn–Banach (sublinear-functional form, no topology) extend to $E\in V^\sharp$ with $E\le p$. Then for $k\in K$: $E(-k)\le p(-k)=\sigma(k)\le 0$, so $E(k)\ge 0$. $E(\mathbf 1)\le p(\mathbf 1)=\sigma(-\mathbf 1)=1$ and $-E(\mathbf 1)=E(-\mathbf 1)\le p(-\mathbf 1)=\sigma(\mathbf 1)=-1$, so $E(\mathbf 1)=1$. And $E(a_0)=-\sigma(a_0)<0$. So $E\in G$ separates $a_0$.

Applied to $a_0=-\mathbf 1$ when $-\mathbf 1\notin K$ (then $-\mathbf 1\notin K^{\rm arch}$ by (a)'s scaling remark), this produces a ghost, finishing (a). For (b): if $a\in K^{\rm arch}$ and $E\in G$ then $E(a)+\varepsilon\ge 0$ for all ε, so $E(a)\ge 0$; conversely if $a\notin K^{\rm arch}$ the construction gives $E\in G$ with $E(a)<0$. ∎

This is the standard state-space separation for order-unit spaces (Kadison); it is written out because the draft's T1 used an unspecified closure.

## 2. Theorem A

**Theorem A.** Let φ be a transfer, β = h(α), and assume (OU) at level β of the source frame. Then φ is a ghost morphism at α iff $\varphi(K'_\alpha)\subseteq K_\beta^{\rm arch}$.

*Proof.* (⇐) Let $E\in G_\beta(I)$ and $k'\in K'_\alpha$. Then $\varphi(k')+\varepsilon\mathbf 1\in K_\beta$ for every ε, so $E(\varphi(k'))\ge-\varepsilon$ for all ε, so $E\circ\varphi(k')\ge 0$. Also $E\circ\varphi(\mathbf 1)=E(\mathbf 1)=1$. So $E\circ\varphi|_{A'_\alpha}\in G_\alpha(I')$.

(⇒) If $G_\beta(I)=\emptyset$, $K_\beta^{\rm arch}=A_\beta$ by Lemma 1(a) and there is nothing to prove. Otherwise suppose $\varphi(k')\notin K^{\rm arch}_\beta$ for some $k'\in K'_\alpha$. Lemma 1(b) gives $E\in G_\beta(I)$ with $E(\varphi(k'))<0$, so $E\circ\varphi$ is not a ghost of $I'$. ∎

**Corollary A1 (the witness clause is idle).** Theorem A involves neither $W$, $C$, nor a map $f: W\to W'$. If $C=\emptyset$ the clause $f(C)\subseteq C'$ is vacuous, and every soundness condition on $K_\alpha$ is vacuous too. So on unsolvable instances, being a ghost morphism is purely the cone condition. For a reduction $R$ between classes with transfers $\varphi_I$, $R$ is a uniform ghost morphism with shift h iff, for every instance and every generator $k'$ of every $K'_\alpha(R(I))$, $\varphi_I(k')$ lies in $K_{h(\alpha)}(I)^{\rm arch}$. When the cones are generated by a calculus (GhostFramesFoundations §9), this says the correctness of $R$ on each target axiom is derivable at level $h(\alpha)$ up to ε·1. ∎

## 3. Negative results

**N1 (shift lower bound).** If $G_\alpha(R(I))=\emptyset$ then, by the ghost-morphism property, $G_{h(\alpha)}(I)=\emptyset$ (a ghost of $I$ would push to one of $R(I)$). Take $\alpha=\rho(R(I))$: $\rho(I)\le h(\rho(R(I)))$. With $\rho(I_n)\ge\varphi(n)$ and $\rho(R(I_n))\le\psi(n)$ and $h$ monotone, $\varphi(n)\le h(\psi(n))$. ∎

**N2 (degree barrier).**

*(a) The transfer is forced.* Suppose evaluations separate $A$: $a\ne0\Rightarrow\exists w\ \mathrm{ev}_w(a)\ne0$ (true when $A=\mathbb R^W$). If $f$ and φ satisfy $\mathrm{ev}_{f(w)}=\mathrm{ev}_w\circ\varphi$ for all $w$, then $\mathrm{ev}_w(\varphi(a'))=a'(f(w))$ for all $w$, so $\varphi(a')=a'\circ f$. ∎

*(b) Support filtrations.* Let $W=\{0,1\}^V$, $A=\mathbb R^W$, $A_d$ = span of functions depending on at most $d$ coordinates (equivalently: multilinear polynomials of degree ≤ d). This is the filtration of the Sherali–Adams and sum-of-squares frames (see LocalReductionsAreGhostMorphisms). Let $W'=\{0,1\}^{V'}$ with the same filtration, and let $f: W\to W'$ with forced transfer $a'\mapsto a'\circ f$. The coordinate function $y_{v'}$ lies in $A'_1$, and $y_{v'}\circ f=f_{v'}$. So $\varphi(A'_1)\subseteq A_{h(1)}$ forces $\deg f_{v'}\le h(1)$ for every $v'$.

*(c) Junta lemma (Nisan–Szegedy).* A function $g:\{0,1\}^n\to\{0,1\}$ of multilinear degree $t\ge1$ depends on at most $t2^{t-1}$ coordinates.

*Proof.* Step 1 (multilinear Schwartz–Zippel): a non-zero multilinear polynomial $p$ of degree ≤ s in $n$ variables is non-zero at ≥ $2^{n-s}$ points of $\{0,1\}^n$. Induction on $n$; write $p=x_np_1+p_0$ with $p_0,p_1$ free of $x_n$. If $p_1=0$, $p_0\ne0$ has degree ≤ s in $n-1$ variables and is non-zero at ≥ $2^{n-1-s}$ points $y$, each giving two points $(y,0),(y,1)$. If $p_1\ne0$, it has degree ≤ s−1, so it is non-zero at ≥ $2^{n-s}$ points $y$, and at each such $y$ at least one of $p(y,0)=p_0(y)$, $p(y,1)=p_0(y)+p_1(y)$ is non-zero.

Step 2: if coordinate $i$ is relevant, $D_ig(x)=g(x^{i\leftarrow1})-g(x^{i\leftarrow0})$ is a non-zero multilinear polynomial of degree ≤ t−1 (in the other $n-1$ variables), so $\mathrm{Inf}_i:=\Pr_x[D_ig(x)\ne0]\ge 2^{1-t}$.

Step 3: with $\chi_S(x)=\prod_{i\in S}(-1)^{x_i}$ and $g=\sum_S\hat g(S)\chi_S$ ($\hat g(S)=0$ for $|S|>t$, since the change of variables $x_i=(1-(-1)^{x_i})/2$ preserves degree), $D_ig=-2\sum_{S\ni i}\hat g(S)\chi_{S\setminus i}$. As $D_ig\in\{-1,0,1\}$, $\mathrm{Inf}_i=\mathbb E[(D_ig)^2]=4\sum_{S\ni i}\hat g(S)^2$. Summing, $\sum_i\mathrm{Inf}_i=4\sum_S|S|\hat g(S)^2\le 4t\sum_{S\ne\emptyset}\hat g(S)^2=4t\,\mathrm{Var}(g)\le t$, since a $\{0,1\}$-valued function has variance ≤ 1/4. So the number of relevant coordinates is ≤ $t/2^{1-t}=t2^{t-1}$. ∎

*(d) Consequences.* Every output coordinate of a ghost morphism between support-filtered Boolean frames depends on at most $h(1)2^{h(1)-1}$ inputs. If some output coordinate is the parity of $N$ inputs, its degree is $N$ (parity $=\tfrac12-\tfrac12\prod(-1)^{x_i}$ has the top monomial), so $h(1)\ge N$. ∎

**N3 (same solution set, no transport).** Let Φ be an unsatisfiable system of equations $x_{a}+x_b+x_c=s$ over $\mathbb F_2$ on variables $V$, in the sum-of-squares frame (cones: squares of degree ≤ e and multiples of constraint-violation indicators, as in the companion package). Gauss–Jordan elimination produces an equivalent system $\hat\Phi$ on the same variables whose last row is $0=1$, an arity-0 constraint with empty relation. Its violation indicator is the constant 1, so $-\mathbf 1$ is a level-0 generator of the cone of $\hat\Phi$ and $G_0(\hat\Phi)=\emptyset$. The identity $W\to W$ has forced transfer $\mathrm{id}$ (N2(a)), maps witnesses to witnesses (there are none), and satisfies every filtration condition with any $h$. If it were a ghost morphism $\Phi\to\hat\Phi$ at level 0 with shift $h(0)$, N1 would give $\rho(\Phi)\le h(0)$. For random 3-XOR with a large constant clause density, $\rho(\Phi)=\Omega(n)$ with high probability (Grigoriev 2001; Schoenebeck 2008; this input is not reproved here). ∎

The point is that ρ is not an invariant of the pair $(W,C)$. It depends on the presentation, and the identity map between two presentations of the same solution set is a ghost morphism with small shift iff each presentation's axioms are derivable at small level from the other's (Theorem A).

**N4 (complexity imposes nothing).** Let 𝒫 be a decidable class. Let 𝒬 = {Y, N}, with Y a one-candidate instance with a witness and N a one-candidate instance without one, each with the frame $A=\mathbb R$, $K_\alpha=\mathbb R_{\ge0}$ for Y and $K_\alpha=\mathbb R$ for N (sound, since N has no witness). Then $\rho(N)=0$. The map $R(I)=Y$ if $I$ is solvable and $N$ otherwise is a computable many-one reduction, polynomial-time if 𝒫 ∈ P. If $R$ were a uniform ghost morphism with shift h, N1 would give $\rho(I)\le h(0)$ for every unsolvable $I$. So on any class with unbounded ρ (random 3-XOR in the SoS frame; any class covered by T2) this $R$ is not a ghost morphism with any shift function, and the same argument applies to any reduction into any class whose ranks are bounded. ∎

**N5 (T4 corrected).** Suppose every image instance $R(I)$ has $G_\alpha(R(I))\ne\emptyset$ for every α. Then T5's hypothesis "$G_\alpha(R(I))=\emptyset$" never holds, so $R$ transports no refutation, whatever transfer is attached to it. For the Σ¹₁ compiler and local frames (completions, germ rings), the image instances are solvable locally everywhere (packages AlgebraicCriteriaCannotSeeAnalyticCompleteness and InvariantsOfCompiledSystemsSeeOnlyArithmeticalShadows), so this is the case. Whether a given reduction *is* a ghost morphism is decided by Theorem A. Usefulness needs more: a morphism into a frame where the target rank is finite. ∎

**N6 (truth-table reductions).** *Conjunctive:* $I$ solvable iff every $R_j(I)$ solvable, with candidate maps $f_j$ and transfers $\varphi_j$, each a ghost morphism with shift h. A ghost of $I$ at level $h(\alpha)$ pushes to a ghost of every $R_j(I)$ at level α. So if some $R_j(I)$ has no level-α ghost, neither does $I$ at level $h(\alpha)$: $\rho(I)\le h(\min_j\rho(R_jI))$.

*Disjunctive:* $I$ solvable iff some $R_j(I)$ solvable. The coproduct frame of $I_1,\dots,I_q$ has $W=\bigsqcup W_j$, $C=\bigsqcup C_j$, $A=\prod_j A_j$ with unit $(\mathbf 1,\dots,\mathbf 1)$, $\mathrm{ev}_w(a)=\mathrm{ev}_w(a_j)$ for $w\in W_j$, $A_\alpha=\prod A_{j,\alpha}$, $K_\alpha=\prod K_{j,\alpha}$. A functional on $A_\alpha$ non-negative on $K_\alpha$ is $E(a)=\sum_jE_j(a_j)$ with $E_j\ge0$ on $K_{j,\alpha}$ and $\sum_jE_j(\mathbf 1)=1$. Under (OU) on each factor, $E_j(\mathbf 1)=0$ forces $E_j=0$ (from $\lambda\mathbf 1\pm a\in K_j$, $|E_j(a)|\le\lambda E_j(\mathbf 1)$). So ghosts of the coproduct are convex combinations of ghosts of the factors, and $G_\alpha\ne\emptyset$ iff some $G_\alpha(I_j)\ne\emptyset$: the coproduct has rank $\max_j\rho(I_j)$. A disjunctive reduction with a candidate map $W\to\bigsqcup W_j$ and a transfer into $\prod A_j$ satisfying Theorem A gives $\rho(I)\le h(\max_j\rho(R_jI))$.

*Adaptive:* the queries depend on earlier answers and there is no single candidate map, so D5 does not apply. N4 shows that a reduction relation as weak as "computable" constrains nothing. ∎

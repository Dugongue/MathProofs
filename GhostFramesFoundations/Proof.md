# Ghost frames: proofs

Notation as in README. $A^\sharp$ is the algebraic dual. "Cone" means convex cone containing 0. Under (OU) at α, $\mathbf 1\in K_\alpha$: apply (OU) to $a=-\mathbf 1$ to get $(\lambda+1)\mathbf 1\in K_\alpha$.

## §1. Theorem 1 (duality, corrected)

**Lemma 1.1.** Under (OU) at α, $\mathbf 1$ is a core point of $K_\alpha$: for every $a\in A_\alpha$ there is $t_0>0$ with $\mathbf 1+ta\in K_\alpha$ for $0\le t\le t_0$.

*Proof.* (OU) applied to $-a$ gives $\lambda\ge0$ with $\lambda\mathbf 1+a\in K_\alpha$. For $0<t\le 1/(\lambda+1)$ we have $\mathbf 1+ta=t\big((1/t-\lambda)\mathbf 1+(\lambda\mathbf 1+a)\big)$, and $1/t-\lambda\ge1>0$, so this lies in $K_\alpha$. ∎

**(a)** Suppose (OU) holds at α. If $-\mathbf 1\in K_\alpha$, every ghost would satisfy $E(-\mathbf 1)=-1\ge0$, so $G_\alpha=\emptyset$. Now suppose $-\mathbf 1\notin K_\alpha$. Then $K_\alpha$ is a convex set with non-empty core (Lemma 1.1) and $-\mathbf 1\notin K_\alpha$. By the basic separation theorem in real vector spaces (algebraic Hahn–Banach: a point outside a convex set with non-empty core can be separated by a non-zero linear functional), there is $f\ne0$ with $f(-\mathbf 1)\le f(k)$ for all $k\in K_\alpha$. Since $K_\alpha$ is a cone, $f\ge0$ on $K_\alpha$: if $f(k)<0$, scaling $k$ makes $f$ unbounded below. If $f(\mathbf 1)=0$, then for every $a$ and small $t>0$ both $\mathbf 1\pm ta\in K_\alpha$, so $\pm t f(a)\ge0$, so $f=0$, a contradiction. Hence $f(\mathbf 1)>0$, and $E=f/f(\mathbf 1)\in G_\alpha$.

Compactness. For $a\in A_\alpha$ choose $\lambda_a$ with $\lambda_a\mathbf 1\mp a\in K_\alpha$. Every ghost satisfies $|E(a)|\le\lambda_a$. So $G_\alpha$ is a subset of $\prod_a[-\lambda_a,\lambda_a]$ cut out by the pointwise-closed conditions "linear, $E(\mathbf 1)=1$, $E(k)\ge0$". It is therefore compact by Tychonoff, and it is clearly convex. ∎

**(b)** Give $A_\alpha$ the finest locally convex topology τ. Every seminorm is τ-continuous, so every linear functional is τ-continuous. If $-\mathbf 1\notin\overline{K_\alpha}$, the Hahn–Banach separation theorem for a point and a closed convex set in a locally convex space gives a continuous $f$ with $f(-\mathbf 1)<\inf_{\overline{K_\alpha}}f$. That infimum is 0 because the set is a cone. So $f\ge0$ on $K_\alpha$ and $f(\mathbf 1)>0$, and we normalise. Conversely, a ghost is τ-continuous and $\ge0$ on $K_\alpha$, hence $\ge0$ on $\overline{K_\alpha}$. So $-\mathbf 1\in\overline{K_\alpha}$ would give $-1\ge0$. In finite dimension τ is the Euclidean topology. ∎

**(c)** Take $A=\mathrm{span}\{\mathbf 1,y\}$ and $K=\mathrm{cone}\{y-n\mathbf 1:n\in\mathbb N\}$. A ghost needs $E(y)\ge n$ for all $n$, so there is none. A general element of $K$ is $(\sum\lambda_n)y-(\sum n\lambda_n)\mathbf 1$ with $\lambda_n\ge0$. Equal to $-\mathbf 1$ forces $\sum\lambda_n=0$, so all $\lambda_n=0$, a contradiction. So $-\mathbf 1\notin K$, but $-\mathbf 1=\lim_n \tfrac1n(y-n\mathbf 1)$ lies in $\overline K$, in line with (b). (OU) fails because $-y$ is not bounded. ∎

## §2. Theorem 2 (phantoms)

**(a)** Under (OU) at every $\alpha<\Lambda$, each $G_\alpha$ is non-empty and compact (Thm 1(a)). For $\alpha<\beta$, restriction maps $G_\beta$ into $G_\alpha$ because $K_\alpha\subseteq K_\beta$, and it is weak-* continuous. An inverse system of non-empty compact Hausdorff spaces over a directed set has a non-empty limit. A point of the limit is a compatible family $(E_\alpha)$, which defines a linear $E$ on $A_\Lambda=\bigcup A_\alpha$ with $E(\mathbf 1)=1$. Each $k\in K_\Lambda$ lies in some $K_\alpha$, so $E(k)=E_\alpha(k)\ge0$. Thus $E\in G_\Lambda$. ∎

**(b)** Take Λ = ω+1 (levels $0,1,\dots,\omega$), $A_n=\mathrm{span}\{\mathbf 1,y\}$ for all $n$, $K_n=\mathrm{cone}\{y-m\mathbf 1:m\le n\}$ and $C=\emptyset$, so soundness is vacuous. Level $n$ has the ghost $E(y)=n$. Level ω has $K_\omega=\bigcup K_n$, which is the cone of 1(c), so $G_\omega=\emptyset$. The inverse limit over finite levels is $\bigcap_n G_n=\emptyset$, because the restriction maps are identities. ∎

## §3. Theorem 3 (measure form) and Example 3

Assume (OU) at level 0. Every witness gives a ghost, so $S(C)\subseteq G_0$, which is weak-* compact. Put $Y=\overline{S(C)}$, which is compact. Define the barycentre map $b:\mathcal P(Y)\to A_0^\sharp$ by $b(\mu)(a)=\int_Y s(a)\,d\mu(s)$. Each $s\mapsto s(a)$ is continuous on $Y$, so $b$ is affine and continuous from the weak-* topology on Radon probability measures. Its image is compact and convex and contains every $s\in Y$ (as $b(\delta_s)$). Hence $b(\mathcal P(Y))\supseteq H(C)$. Conversely, finitely supported measures are weak-* dense in $\mathcal P(Y)$, and $b$ maps them into $\mathrm{conv}\,Y\subseteq H(C)$, so by continuity $b(\mathcal P(Y))\subseteq H(C)$.

If $C$ is compact and $w\mapsto\mathrm{ev}_w|_{A_0}$ is continuous, then $S(C)$ is compact, so $Y=S(C)$. Pushforward of Radon probability measures along a continuous surjection of compact Hausdorff spaces is onto, so $H(C)=\{\int_C\mathrm{ev}_w\,d\mu\}$. ∎

**Example 3.** Take $W=\mathbb R$, $C=[0,\infty)$, $\mathrm{ev}_w(p)=p(w)$, $A=A_0=\mathrm{span}\{1,x,x^2\}$, and the omniscient cone $K_0=\{p: p\ge0\text{ on }C\}$ at every level. By the bipolar theorem in the finite-dimensional space $A_0^\sharp$, $H(C)=\{E: E(p)\ge\inf_C p\ \forall p\}$. If $E\in G_0$ and $m=\inf_Cp$ is finite, then $p-m\in K_0$ gives $E(p)\ge m$. So $G_0\subseteq H(C)$, and the reverse inclusion is clear. Hence $r=0$. Now consider $E=(E(1),E(x),E(x^2))=(1,0,1)$. If $p=a+bx+cx^2\ge0$ on $[0,\infty)$ then $a\ge0$ and $c\ge0$, so $E(p)=a+c\ge0$ and $E\in G_0=H(C)$. A probability measure on $[0,\infty)$ with first moment 0 is $\delta_0$, whose second moment is 0, not 1. So $E$ is not a moment functional on $C$, and the variant of $r$ that demands representing measures on $C$ is $\infty$ in this constant frame. (OU) fails here, since $x$ is unbounded on $C$. ∎

## §4. Theorem 4 (T2 corrected) and Example 4

Let 𝒫 be a class with uniformly c.e. cones $K_n(I)$ for $n<\omega$, (OU) at each finite level, continuity at ω, and c.e. undecidable solvability. Suppose every unsolvable $I$ had $G_\omega(I)=\emptyset$. (OU) holds at ω, because any $a\in A_\omega$ lies in some $A_n$, which gives a bound in $K_n\subseteq K_\omega$. By Thm 1(a), $-\mathbf 1\in K_\omega=\bigcup_nK_n$, so $-\mathbf 1\in K_n$ for some $n$, and this is found by a uniform search. A solvable instance has witness ghosts at every level, so $-\mathbf 1\notin K_n$ for all $n$. Thus unsolvability would be c.e., and solvability decidable, a contradiction. The resulting $G_\omega(I)\neq\emptyset$ with $C=\emptyset$ is a phantom. ∎

**Example 4 (without (OU) the theorem fails).** Instance $e$ (a program index): $W=\mathbb N$, $C_e=\{t: \text{program } e \text{ halts at exactly stage } t\}$, $\mathrm{ev}_t(y)=t$, $A=\mathrm{span}\{\mathbf 1,y\}$, $K_0=\mathrm{cone}\{\mathbf 1\}$, $K_n=K_0+\mathrm{cone}\{y-m\mathbf 1: e\text{ has not halted by stage } m\}$ for $n\ge1$. The cones are uniformly c.e. If $e$ halts at $t$, the generators are $y-m$ with $m<t$, all positive at the witness $t$, so the frame is sound and has the ghost $E(y)=t$. If $e$ never halts, $K_1$ contains every $y-m$, so $G_1=\emptyset$ and $\rho=1$. Every unsolvable instance has rank 1 although solvability is the halting problem. The refutation "$-\mathbf 1\in\overline{K_1}$" is not c.e., which is exactly the gap that (OU) closes. ∎

## §5. Theorem 5 (functoriality)

For $E\in G_{h(\alpha)}(I)$, the functional $E\circ\varphi$ on $A'_\alpha$ is linear and unital, and it is $\ge0$ on $K'_\alpha$ because $\varphi(K'_\alpha)\subseteq K_{h(\alpha)}$. Composition with a fixed linear map is weak-* continuous and affine. Compatibility with restriction holds since $\varphi(A'_\alpha)\subseteq A_{h(\alpha)}$. If $G_\alpha(I')=\emptyset$, then $G_{h(\alpha)}(I)$ maps into the empty set and is therefore empty. This is T5. The map $f$ on candidates is not used anywhere. Its only role is the remark that if $w\in C$ then $\mathrm{ev}_w\circ\varphi=\mathrm{ev}_{f(w)}$ is a witness ghost of $I'$.

*Duality.* Let $A$ be finite-dimensional with (OU), and Archimedean: $a+\varepsilon\mathbf 1\in K$ for all $\varepsilon>0$ implies $a\in K$. Then states separate points, and $a\mapsto\hat a$, $\hat a(E)=E(a)$, is an order isomorphism of $A$ onto the space $\mathcal A(S)$ of continuous affine functions on the state space $S=S(A)$. It is injective by separation, and its image is all of $\mathcal A(S)$ because $\dim\mathcal A(S)\le\dim A$ when $S$ spans an affine space of dimension $\dim A-1$. (This is Kadison's representation theorem in finite dimension.) A unital positive $\varphi:A'\to A$ gives $\varphi^*:S(A)\to S(A')$, which is continuous and affine. Conversely, a continuous affine $\psi:S(A)\to S(A')$ gives $a'\mapsto (E\mapsto\psi(E)(a'))\in\mathcal A(S(A))\cong A$, which is unital and positive. The two constructions are mutually inverse. ∎

## §6. Theorem 6 (universality)

Let $X_\alpha\supseteq C$ be decreasing in α. Put $A=A_\alpha=\ell^\infty(W)$, $\mathrm{ev}_w=\delta_w$, and $K_\alpha=\{f: f\ge0\text{ on }X_\alpha\}$. These cones increase, they are sound because $C\subseteq X_\alpha$, and (OU) holds with $\lambda=\|f\|_\infty$.

*ρ.* If $x\in X_\alpha$ then $\delta_x\in G_\alpha$. If $X_\alpha=\emptyset$ then $K_\alpha=A\ni-\mathbf 1$.

*r* (with $A_0=A$). By the bipolar theorem for $(A^\sharp,\sigma(A^\sharp,A))$, whose dual is $A$, $H(C)=\{E: E(f)\ge\inf_Cf\ \forall f\}$. If $X_\alpha\subseteq C$ and $E\in G_\alpha$, then for each $f$ with $m=\inf_Cf$ finite we have $f-m\ge0$ on $X_\alpha$, so $E(f)\ge m$, and $G_\alpha\subseteq H(C)$. If $x\in X_\alpha\setminus C$, then $f=-1_{\{x\}}$ has $\inf_Cf=0$ while $\delta_x(f)=-1$, so $\delta_x\in G_\alpha\setminus H(C)$. Hence $r=\min\{\alpha:X_\alpha\subseteq C\}$.

*Morphisms.* If $f:W\to W'$ has $f(X_\alpha)\subseteq X'_{h'(\alpha)}$ and $f(C)\subseteq C'$, then $\varphi(g)=g\circ f$ is unital and maps $K'_{h'(\alpha)}$ into $K_\alpha$. So every map of over-approximation systems is a ghost reduction. ∎

## §7. Theorem 7 (omniscient frame)

With $K_0=\{a\in A_0:a\ge0\text{ on }C\}$ at all levels: if $C=\emptyset$ then $-\mathbf 1\in K_0$ and $\rho=0$. For $r$, the argument of §6 with $X_\alpha=C$ gives $G_0\subseteq H(C)$, provided that for every $a\in A_0$ with $\inf_Ca$ finite we have $a-\inf_Ca\in K_0$. That is true by definition. So $r=0$. For the second claim, given an ordinal β take $X_\alpha=W$ for $\alpha<\beta$ and $X_\alpha=C=\emptyset$ for $\alpha\ge\beta$ in §6, with $W\neq\emptyset$. Then $\rho=\beta$. ∎

## §8. Theorem 8 (Boolean frames)

Let $B$ be a Boolean algebra of subsets of $W$ and $N\subseteq B$ an ideal with $U\cap C=\emptyset$ for $U\in N$. Let $A=\mathrm{span}\{1_U:U\in B\}$ (the $B$-simple functions) and $K$ the cone generated by $\{1_U:U\in B\}\cup\{-1_U:U\in N\}$. A simple function is non-negative iff it is a non-negative combination of indicators of disjoint sets in $B$. So a functional $E$ is $\ge0$ on $K$ iff $\mu(U)=E(1_U)$ is a finitely additive probability on $B$ vanishing on $N$, that is, a finitely additive probability on $B/N$. Such measures correspond to Radon probability measures on the Stone space $\mathrm{St}(B/N)$: a clopen set gets the value of its class, and Carathéodory extension plus regularity from compactness give the rest. The extreme finitely additive probabilities are the two-valued ones, namely ultrafilters, which are points of $\mathrm{St}(B/N)$. Finally, $G\neq\emptyset$ iff $B/N$ is non-trivial iff $W\notin N$. ∎

In the logical row, $B$ is the Lindenbaum algebra of formulas modulo a theory and the ultrafilters are complete types. The ghost structure there is the type space, and the convex hull adds Keisler measures, which carry no extra existence information.

## §9. Theorem 9 (calculus frames)

**Definition.** Fix a class 𝒫 of finitely presented instances. A *calculus frame* on 𝒫 consists of the following.
* A computable assignment $I\mapsto(A(I),(A_n(I))_{n<\omega})$ with computable bases.
* A computable finite axiom set $\mathrm{Ax}(I)$ of elements that are $\ge0$ on $C(I)$.
* A fixed finite set $R$ of computable rules, each *pointwise sound*: for every $I\in\mathcal P$ and every $w\in W(I)$, if the premises are $\ge0$ at $w$ then so is the conclusion.
* $K_n(I)$ is the set of elements of $A_n(I)$ derivable from $\mathrm{Ax}(I)$ by rules in $R$, combined conically, where $n$ bounds a declared resource such as degree or rounds.

Pointwise soundness makes every derived element $\ge0$ on $C$, so the frame is sound.

**(i)** The cones are uniformly c.e. By Thm 1(a), under (OU), $\rho(I)\le n\iff-\mathbf 1\in K_n(I)$, which is uniformly c.e. If 𝒫 has c.e. undecidable solvability, Theorem 4 gives unsolvable instances of rank $\ge\omega$. The omniscient frame has $\rho=0$ on every unsolvable instance, so it is not a calculus frame on 𝒫.

**(ii)** Suppose moreover that membership of a derivation in $K_n(I)$ is certified by strings of size $\le p_n(|I|)$, checkable in polynomial time. If $\rho\le n_0$ on all unsatisfiable instances of an NP-complete class, then unsatisfiability has polynomial certificates, so coNP ⊆ NP. This is the Cook–Reckhow observation, restated: a calculus frame is a proof system, and ρ is its degree or rank measure.

**(iii)** No rank invariant across calculi exists. T3 of the draft (random 3-XOR: SoS degree Ω(n) by Grigoriev and Schoenebeck, while a calculus with $\mathbb F_2$-linear rules refutes it at bounded level) already exhibits two calculi on the same class with bounded and with linear rank. ∎

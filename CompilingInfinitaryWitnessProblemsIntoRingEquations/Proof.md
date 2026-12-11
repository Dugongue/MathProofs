# Compiling infinitary witness problems into ring equations

Status: informal, not independently audited.

We use the universal equations of the companion package *UniversalSigmaOneOneDiophantineEquations* (written [U]): the relation $R_{k,a}=\{(x,y):\pi_3(a,x,y)\in W_k\}$, the core $\mathcal P$ (Lemma 2.1 of [U]), the Witt equation $\mathfrak U_{k,a}$ over $(W(\mathbb Z);+,\cdot,F_2,V_2)$ (Thm 3.2) and the system $\Phi_{k,a}$ over $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$ (Thm 4.2). Each is solvable iff $R_{k,a}$ has an infinite chain.

## 1. The compiler

**Definition 1.1.** A **local-rule presentation** of a family of problems $(\mathsf P_e)_{e\in\mathbb N}$ is a relation $\mathrm{Rule}(e;x,y)$ on $\mathbb N^3$, c.e. uniformly in $e$, such that
$$\mathsf P_e\ \text{holds}\iff\text{there is an infinite sequence }(d_t)\text{ with }\mathrm{Rule}(e;d_t,d_{t+1})\text{ for all }t .$$
(For a promise problem the equivalence is required only for $e$ satisfying the promise.)

**Theorem 1.2 (compiler).** Let $\mathrm{Rule}$ be a local-rule presentation of $(\mathsf P_e)$ and let $k_{\mathrm{Rule}}$ be an index of the c.e. set $\{\pi_3(e,x,y):\mathrm{Rule}(e;x,y)\}$. Then for every $e$:
$$\mathsf P_e\iff\mathfrak U_{k_{\mathrm{Rule}},e}\text{ is solvable in }W(\mathbb Z)\iff\Phi_{k_{\mathrm{Rule}},e}\text{ is solvable in }\mathcal O(\mathbb C^2).$$
The compiled objects have constant size (242 unknowns, one equation, degree $\le32$ over $W(\mathbb Z)$; 1730 unknowns, 742 equations, degree 18 over $\mathcal O(\mathbb C^2)$, modulo the Jones figures; in general the sizes of [U]). The instance $e$ enters only through the integer coefficients, polynomially.

*Proof.* $R_{k_{\mathrm{Rule}},e}=\mathrm{Rule}(e;\cdot,\cdot)$; apply [U, Thms 3.2, 4.2]. $\square$

**Direct compilation (sizes as functions of the rule).** If instead $\mathrm{Rule}(e;\cdot,\cdot)$ is given by its own integer system $\mathcal P^{\mathrm{Rule}}_e(x,y;\bar w)$ with $r$ equations, $m$ witnesses and degree $D$, and it already forces $x,y\ge0$, then the construction of [U] gives:

* over $W(\mathbb Z)$: $m+2$ unknowns, one equation, degree $\le2\max(D,1)$;
* over $\mathcal O(\mathbb C^2)$: $7m+44+2r$ unknowns, $3m+19+r$ equations, degree $\max(4,D+2)$.

The proofs are those of [U, Thms 3.2, 4.2] with $\mathcal P^{\mathrm{Rule}}_e$ in place of $\mathcal P$.

**Theorem 1.3 (factorisation).** Every compiled equation is $\mathfrak G\big(\mathcal P^{\mathrm{Rule}}\big)$, where $\mathfrak G$ is a fixed gadget, the same for all problems:

* over $W(\mathbb Z)$: the scaling element $N$, the substitution $(x,y,\bar w)\mapsto(\Delta_1/N,\Delta_2/2N,\bar\Xi/N)$ followed by clearing denominators, and the sum of squares;
* over $\mathcal O(\mathbb C^2)$: the integrality lifts $\zeta^h,\zeta^v$, the diagonal coupling and the shifted coupling.

$\mathcal P^{\mathrm{Rule}}$ is an ordinary integer Diophantine representation of the c.e. relation $\mathrm{Rule}$. Through the universal form, all instances of all $\Sigma^1_1$ problems lie on the single integer-parameter family $\{\mathfrak U_{k,e}\}$, whose coefficients are polynomials in $(k,e)$.

*Proof.* Read off from Definitions 3.1 and 4.1 of [U]. $\square$

So the part of a compiled equation that depends on the problem is a Diophantine representation over $\mathbb Z$ of a *decidable or c.e. finite-step relation*. The "infinite witness" part is carried by the gadget, and the gadget is the same for every problem.

## 2. Family 1: ill-founded computable linear orders

Instances: indices $e$ such that $\varphi_e$ is total and $x<_ey: \iff\varphi_e(\pi(x,y))=1$ is a strict linear order on $\mathbb N$ (promise). Question: is $<_e$ ill-founded?

**Rule.** $\mathrm{Rule}_{\mathrm{LO}}(e;x,y):\iff\varphi_e(\pi(y,x))\downarrow=1$, i.e. $y<_ex$. It is c.e. uniformly in $e$.

**Proposition 2.1.** Under the promise, $<_e$ is ill-founded iff $\mathrm{Rule}_{\mathrm{LO}}(e;\cdot,\cdot)$ has an infinite chain. Hence ill-foundedness compiles to $\mathfrak U_{k_{\mathrm{LO}},e}$ and $\Phi_{k_{\mathrm{LO}},e}$.

*Proof.* A chain is an infinite descending sequence. $\square$

**Proposition 2.2 (hardness, Kleene–Brouwer).** The ill-founded computable linear orders form a $\Sigma^1_1$-complete set (under the promise). Their complement, the computable well-orders, is $\Pi^1_1$-complete.

*Proof.* For a computable tree $T\subseteq\mathbb N^{<\mathbb N}$, let $<_{KB}$ on $T$ be: $\sigma<_{KB}\tau$ iff $\sigma\supsetneq\tau$, or at the first $i$ where both are defined and differ, $\sigma(i)<\tau(i)$. This is a computable strict linear order, uniformly in $T$. Let $L_T=(T,<_{KB})+\omega$ (a copy of $\omega$ placed on top). Its domain $T\sqcup\mathbb N$ is an infinite decidable set, so its increasing enumeration transports $L_T$ to a computable order on $\mathbb N$, uniformly in $T$, and $L_T$ is ill-founded iff $<_{KB}$ is. (Adding $\omega$ avoids having to decide whether $T$ is finite.)

If $f$ is a path of $T$, then $f\restriction(n+1)<_{KB}f\restriction n$ for all $n$.

Conversely let $\sigma_0>_{KB}\sigma_1>_{KB}\cdots$ in $T$. We build $f$ with the property that, for each $n$, $f\restriction n\sqsubseteq\sigma_i$ for all sufficiently large $i$. For $n=0$ this is trivial. Suppose $\tau=f\restriction n\sqsubseteq\sigma_i$ for all $i\ge i_0$. At most one $i\ge i_0$ has $\sigma_i=\tau$: every later term is $<_{KB}\tau$ and extends $\tau$, so it is a proper extension. Hence for $i\ge i_1$ all $\sigma_i$ properly extend $\tau$. For two such consecutive terms, $\sigma_{i+1}<_{KB}\sigma_i$ forces $\sigma_{i+1}(n)\le\sigma_i(n)$, since a larger entry at position $n$ would make $\sigma_{i+1}$ larger. A non-increasing sequence of naturals is eventually constant; let $f(n)$ be its final value. Then $f\restriction(n+1)\sqsubseteq\sigma_i$ for large $i$. Since $T$ is closed under initial segments, every $f\restriction n\in T$. So $T$ is ill-founded iff $<_{KB}$ is, and Kleene's theorem gives hardness. $\square$

## 3. Family 2: infinite cliques in computable graphs

Instances: c.e. graphs $G_e=(\mathbb N,E_e)$ with $\{u,v\}\in E_e: \iff\pi(\min,\max)\in W_e$. (Decidable graphs are a special case.) Question: does $G_e$ contain an infinite clique?

**Rule.** Code finite sets by canonical indices $\lceil F\rceil=\sum_{v\in F}2^v$. $\mathrm{Rule}_{\mathrm{Cl}}(e;x,y)$ holds iff $x=\lceil F\rceil$ and $y=\lceil F\cup\{v\}\rceil$ for some $v>\max F$ (any $v$ if $F=\emptyset$) with $\{u,v\}\in E_e$ for all $u\in F$. It is c.e. uniformly in $e$.

**Proposition 3.1.** $G_e$ has an infinite clique iff $\mathrm{Rule}_{\mathrm{Cl}}(e;\cdot,\cdot)$ has an infinite chain.

*Proof.* Given a chain $\lceil F_0\rceil,\lceil F_1\rceil,\dots$ with $F_{t+1}=F_t\cup\{v_{t+1}\}$, the vertices $v_1<v_2<\cdots$ are pairwise adjacent: $v_{t+1}$ is adjacent to every element of $F_t\supseteq\{v_1,\dots,v_t\}$. ($F_0$ itself need not be a clique.) Conversely, list an infinite clique as $v_1<v_2<\cdots$ and put $F_t=\{v_1,\dots,v_t\}$. $\square$

**Proposition 3.2 (hardness).** The set of (indices of decidable) graphs with an infinite clique is $\Sigma^1_1$-complete.

*Proof.* For a computable tree $T$, let $G_T$ be the comparability graph on $T$, $\sigma\sim\tau$ iff $\sigma\sqsubsetneq\tau$ or $\tau\sqsubsetneq\sigma$, together with a disjoint copy of $\mathbb N$ carrying no edges (so that the vertex set $T\sqcup\mathbb N$ is infinite and can be enumerated computably as $\mathbb N$, uniformly in $T$). Infinite cliques lie inside $T$. A path gives an infinite clique. Conversely, an infinite clique $C$ is linearly ordered by $\sqsubseteq$. Being infinite, it contains nodes of unbounded length, and any two of them are comparable. So $f=\bigcup C$ is an infinite sequence whose initial segments are initial segments of members of $C\subseteq T$, hence lie in $T$. $\square$

By Ramsey's theorem every infinite graph has an infinite clique or an infinite independent set. Deciding *which* is the $\Sigma^1_1$-complete part.

## 4. Family 3: isomorphism of computable structures

Instances: pairs $(e,e')$ of indices of decidable graphs $A=(\mathbb N,E_A)$, $B=(\mathbb N,E_B)$ (promise: the characteristic functions $\varphi_e,\varphi_{e'}$ are total). Question: is $A\cong B$?

**Rule (back and forth).** Nodes are codes $\langle t,p\rangle$ of a stage $t$ and a finite partial map $p: \mathbb N\rightharpoonup\mathbb N$. $\mathrm{Rule}_{\mathrm{Iso}}(e,e';\langle t,p\rangle,\langle t',p'\rangle)$ holds iff $t'=t+1$, $p\subseteq p'$, $\{0,\dots,t'\}\subseteq\mathrm{dom}\,p'\cap\mathrm{ran}\,p'$, and $p'$ is injective and preserves edges and non-edges on its domain. Under the promise this is decidable (finitely many values of $\varphi_e,\varphi_{e'}$), and as stated it is c.e. uniformly in $(e,e')$.

**Proposition 4.1.** Under the promise, $A\cong B$ iff $\mathrm{Rule}_{\mathrm{Iso}}(e,e';\cdot,\cdot)$ has an infinite chain.

*Proof.* Along a chain the maps increase. Their union $h$ has domain and range $\mathbb N$ (stage $t$ forces $0,\dots,t$ into both), is injective, and preserves edges and non-edges. So it is an isomorphism. Conversely, given an isomorphism $h$, let $p_t=h\restriction\{0..t\}\cup\big(h^{-1}\restriction\{0..t\}\big)^{-1}$. $\square$

**Hardness (cited).** The isomorphism problem for computable graphs (also for computable trees) is $\Sigma^1_1$-complete. See the survey S. S. Goncharov, J. F. Knight, *Computable structure and non-structure theorems*, Algebra and Logic 41 (2002). We cite this result and do not re-derive it.

The same rule works for any finite relational signature. For structures that are only c.e., "preserves non-edges" is not c.e. and the rule is $\Pi^0_1$. The problem is still $\Sigma^1_1$, but it must first be put into chain form through Kleene's normal form ([U, Thm 1.1]).

## 5. Family 4: infinite orbits of real algebraic correspondences

Instances: finite systems $\Sigma=(\sigma_1,\dots,\sigma_r)$, $\sigma_i\in\mathbb Q[x_1..x_n,x'_1..x'_n]$. Question $\mathrm{Orb}(\Sigma)$: is there a sequence $(\xi_t)_{t\ge0}$ in $\mathbb R^n$ with $\sigma_i(\xi_t,\xi_{t+1})=0$ for all $i,t$? This is the existence of a global forward solution of a discrete-time algebraic dynamical system, with no compactness.

**Proposition 5.1 (hardness).** $\mathrm{Orb}$ is $\Sigma^1_1$-complete.

*Proof.* Upper bound: an existential real-sequence quantifier over a closed condition. Lower bound: Hilbert's tenth problem for $(\mathbb R^{\mathbb N},+,\cdot,\text{shift})$ is $\Sigma^1_1$-complete (companion package ShiftCoupledSequenceRingsExactLevels, row $\mathbb R$; undecidability is due to Pogudin–Scanlon–Wibmer). A system of shift order $\le s$ in sequences $x^{(1)},\dots,x^{(q)}$ becomes an order-one correspondence on the stacked vectors $\xi_t=(x^{(j)}_{t+i})_{j\le q,\,i\le s}$. One adds the equations identifying overlapping coordinates of $\xi_t$ and $\xi_{t+1}$. Solutions correspond bijectively. $\square$

**Rule (dyadic box tree).** A node of level $L$ is a tuple $(I^L_0,\dots,I^L_{L-1})$ of closed dyadic boxes of side $2^{-L}$ in $\mathbb R^n$. $\mathrm{Rule}_\Sigma(x,y)$ holds iff $x$ codes a level-$L$ node, $y$ codes a level-$(L+1)$ node, $I^{L+1}_t\subseteq I^L_t$ for $t<L$, and for every $t<L$ the sentence
$$\exists(\eta,\eta')\in I^{L+1}_t\times I^{L+1}_{t+1}\ \ \textstyle\bigwedge_i\sigma_i(\eta,\eta')=0$$
is true in $\mathbb R$. This is decidable by Tarski–Seidenberg, uniformly in $\Sigma$.

**Proposition 5.2.** $\mathrm{Orb}(\Sigma)$ holds iff $\mathrm{Rule}_\Sigma$ has an infinite chain.

*Proof.* Given an orbit, let $I^L_t$ be the dyadic box $\prod_j[\lfloor2^L\xi_{t,j}\rfloor2^{-L},(\lfloor2^L\xi_{t,j}\rfloor+1)2^{-L}]$. These are nested in $L$, and $(\xi_t,\xi_{t+1})$ witnesses every sentence. Conversely, along a chain the boxes for each fixed $t$ are nested with side $\to0$; let $\xi_t$ be the intersection point. For each $t$ and each large level there is a zero $(\eta,\eta')$ of $\Sigma$ within distance $\sqrt n\,2^{-L}$ of $(\xi_t,\xi_{t+1})$. By continuity, $\sigma_i(\xi_t,\xi_{t+1})=0$. $\square$

**Proposition 5.3 (compact case).** If the orbit is required to stay in a fixed box $[-B,B]^n$, $B\in\mathbb Q$, the problem is $\Pi^0_1$.

*Proof.* The rule restricted to boxes inside $[-B,B]^n$ is finitely branching with a computable bound on the number of nodes per level. By König's lemma a chain exists iff nodes exist at every level, and each level is checked by a finite Tarski computation. $\square$

So, for the dynamical family, the boundary between $\Pi^0_1$ and $\Sigma^1_1$-complete is exactly compactness of the phase space.

**Remark 5.4 (finite-dimensional real quantifiers).** Separability alone does not lower the level. A single real quantifier over an effectively $G_\delta$ set is already $\Sigma^1_1$-complete in general: through continued fractions the irrationals are homeomorphic to Baire space, and $\Pi^0_1$ classes of Baire space become effectively $G_\delta$ subsets of $\mathbb R$. The collapse to the arithmetical hierarchy needs a closed condition on a $\sigma$-compact space: nonemptiness of an effectively closed subset of $\mathbb R^n$ is $\Sigma^0_2$. Proposition 5.1 shows that a closed condition on the non-$\sigma$-compact space $(\mathbb R^n)^{\mathbb N}$ does not collapse.

## 6. The compile boundary

**Proposition 6.1.** For $S\subseteq\mathbb N$ the following are equivalent:
(i) $S\le_m\{\text{solvable }W(\mathbb Z)\text{-systems with }F_2,V_2\}$;
(ii) $S\le_m\{\text{solvable }\mathcal O(\mathbb C^2)\text{-systems with }z_j,e^{2\pi iz_j}\}$;
(iii) $S$ has a local-rule presentation;
(iv) $S\in\Sigma^1_1$.
The equivalence persists if many-one reductions are replaced by hyperarithmetical many-one reductions.

*Proof.* (iv)⇒(iii) is [U, Thm 1.1]; (iii)⇒(i),(ii) is Theorem 1.2. (i) or (ii) ⇒ (iv): the solvable sets are $\Sigma^1_1$ ([W], [A]), and $\Sigma^1_1$ is closed under preimages by hyperarithmetical functions. $\square$

**Corollary 6.2.**
1. A $\Pi^1_1$-complete family, such as well-foundedness of computable trees or orders, compiles only into *unsolvability*. No hyperarithmetical map sends it into solvability, since that would put $\Pi^1_1$ inside $\Sigma^1_1$.
2. A $\Pi^1_2$-hard or $\Sigma^1_2$-hard family compiles neither into solvability nor into unsolvability.

**Proposition 6.3 (arithmetical statements compile with trivial witnesses).**
1. For a $\Pi^0_1$ statement $\forall s\,\theta(s)$ with $\theta$ decidable, take $\mathrm{Rule}(x,y):\iff y=x+1\wedge\forall s\le x\,\theta(s)$. A chain exists iff $\forall s\,\theta(s)$, and every chain has the form $d_t=d_0+t$.
2. For a $\Pi^0_2$ statement $\forall n\,\exists m\,\theta(n,m)$, take $\mathrm{Rule}(x,y):\iff y>x\wedge\forall n\le x\,\exists m\le y\,\theta(n,m)$. A chain exists iff the statement holds. If it holds, there is a computable chain: $d_0=0$, $d_{t+1}=\max\big(d_t+1,\max_{n\le d_t}\mu m\,\theta(n,m)\big)$.

Thus every $\Pi^0_1$ or $\Pi^0_2$ sentence becomes solvability of an explicit equation over $W(\mathbb Z)$ and over $\mathcal O(\mathbb C^2)$. Examples are Goldbach's conjecture, the Riemann hypothesis in its $\Pi^0_1$ form (Davis–Matiyasevich–Robinson), and the twin prime conjecture. If such an equation is solvable, it has a computable solution (Theorem 5.1 of [U]).

*Proof.* (1) A chain has $d_{t}=d_0+t\to\infty$ and certifies $\theta$ below each $d_t$; conversely $d_t=t$. (2) If $(d_t)$ is a chain, it is increasing; any $n$ is $\le d_t$ for some $t$, and then a witness $m\le d_{t+1}$ exists. The converse construction is as displayed. $\square$

So the "infinite witness" form is a property of the compilation, not of the problem. Arithmetical problems acquire one just as easily, and their compiled witnesses are computable. The number of quantifier alternations is what Σ¹₁-completeness measures; the presence of an infinite object in the statement is not.

**Remark 6.4 (invariant subspaces).** For a computable bounded operator $T$ on $\ell^1$ or $\ell^2$, "$T$ has a nontrivial closed invariant subspace" is equivalent to: there is $x\neq0$ whose orbit $\{T^nx\}$ has non-dense linear span. Non-density is "$\exists j,\varepsilon\ \forall$ rational combinations $\|e_j-\sum c_nT^nx\|\ge\varepsilon$", which is arithmetical in $x$. So the statement has the form $\exists x\in X$ followed by an arithmetical condition: it is $\Sigma^1_1$, and it compiles. We do not know any class of computable operators on which this family is $\Sigma^1_1$-hard. By Remark 5.4 the existential quantifier over $x$ cannot simply be discarded. Whether it collapses for invariant subspaces is a separate question. It is not settled here.

## References

* S. C. Kleene (normal form; ill-founded trees $\Sigma^1_1$-complete); L. E. J. Brouwer and the Kleene–Brouwer ordering; N. Lusin, W. Sierpiński.
* S. S. Goncharov, J. F. Knight, Algebra and Logic 41 (2002) (isomorphism problems, cited).
* F. P. Ramsey (1930); D. König (1927).
* A. Tarski; A. Seidenberg (decidability of real closed fields).
* G. Pogudin, T. Scanlon, M. Wibmer, Forum Math. Sigma 8 (2020), arXiv 1909.03239.
* M. Davis, Y. Matiyasevich, J. Robinson, *Hilbert's tenth problem: Diophantine equations: positive aspects of a negative solution*, Proc. Symp. Pure Math. 28 (1976) ($\Pi^0_1$ form of RH).
* Companion packages: UniversalSigmaOneOneDiophantineEquations, DiophantineProblemsOverWittVectors [W], AnalyticCompletenessOfDiophantineProblemsInTwoVariables [A], ShiftCoupledSequenceRingsExactLevels.

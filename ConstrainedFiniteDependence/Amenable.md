# One full-support law suffices over amenable groups

Let $G$ be any countably infinite amenable group. Let $X\subset A^G$ be a nonempty strongly irreducible shift of finite type on a finite alphabet. We use left shifts. Strong irreducibility means that for some finite symmetric neighborhood $K$ of the identity, any two globally admissible patterns on finite $E,F$ with $EK\cap F=\varnothing$ occur together. The same assertion for arbitrary sets follows by compactness.

**Theorem.** Assume there exists one invariant finitely dependent probability $\beta$ with support $X$. Then the full-support invariant finitely dependent probabilities are weak-star dense among all invariant probabilities on $X$. Moreover, for any finite list of continuous observables $f:X\to\mathbb R^b$, put

$$
L(\mu)=\int f\,d\mu,\quad V=L(M(X)),\quad H(v)=\max\{h(\mu): \mu\in M(X),\ L(\mu)=v\},
$$

where $M(X)$ is the set of invariant probabilities and $h$ denotes entropy per site. For every $v\in\operatorname{relint} V$ and $0<a<H(v)$,

$$
\overline{\{\nu\in M(X): \operatorname{supp}\nu=X,\ \nu\text{ finitely dependent},\ L(\nu)=v,\ h(\nu)=a\}}
=\{\mu\in M(X):L(\mu)=v,\ h(\mu)\ge a\}.
$$

Thus in [Chandgotia and Thorat, Question 9.3](https://arxiv.org/pdf/2605.02226v2#page=63), existence of a single fully supported finitely dependent process would imply the density assertion, with the additional exact constraints above. This applies because the finite extension property implies strong irreducibility. Indeed, enlarge the two patterns by the extension neighborhood using their individual realizations. If the initial separation is sufficiently large, no forbidden pattern meets both enlarged sets, so the extension property applies to their union. The existence assertion for arbitrary finite-extension shifts over arbitrary amenable groups remains open here.

## Proof by replacing separated patches

We prove the uniform approximation lemma of [Exact entropy and continuous constraints for finitely dependent processes](Proof.md) in this generality. The entropy facts and the argument in its final section then apply unchanged. They use only amenability, bounded finite alphabets, continuity of the approximating laws and their entropies, and the estimates of that lemma. In particular, the uniform approximation of integrals itself gives weak-star density.

Fix a compact parameter space, a weak-star continuous family of invariant laws $\mu_q$, finitely many integral tests and an error $\epsilon>0$. By uniform approximation and rescaling it suffices to handle $b$ tests in $[-1,1]$ read on a common finite window $W$ containing the identity. We construct full-support finitely dependent invariant laws $\nu_{q,t}$ for $0\le t\le 1$, continuously in both weak-star topology and entropy, with integral errors less than $\epsilon$ and

$$
h(\nu_{q,0})<\epsilon,\qquad h(\nu_{q,1})\ge h(\mu_q)-\epsilon.
$$

Take $0<\delta<1/4$ sufficiently small and $M$ sufficiently large that

$$
4\delta<\epsilon,\quad 2\delta\log_2|A|<\epsilon,\quad
H_2(2\delta)+2\delta\log_2|A|+\sup_{n\ge M}\frac{\log_2(n(b+1))}{n}<\epsilon.
$$

Use a word metric on left cosets of a finitely generated subgroup, taking distance infinity between cosets. Choose its symmetric generating set large enough that the unit ball contains $K,W$, all forbidden supports in one finite presentation, and at least $M$ sites. In particular the forbidden diameter is at most two. Denote balls about the identity by $B_i$.

Use the minimum-priority construction in [the first-layer argument](Proof.md) with threshold $5$. Specifically choose a finite left Følner set $F$ such that with probability greater than $1-\delta$ the minima of iid continuous priorities on $yF$ coincide as sites for all $y\in B_6$. This is possible since the ratio of intersection size to union size approaches one. Retain the sites $x$ for which the minimizing site is constant over the translates $yF$ with $y\in xB_5$. Form components using edges of length at most five. Every component has a common minimizing site $c$, hence is contained in $cF^{-1}$ and has size at most $|F|$. The components have uniformly bounded diameter and can be found by a fixed finite-window rule. Keep only components $C$ with $|C|\ge M$. The identity belongs to $I_C=\{x\in C:xW\subset C\}$ for some kept $C$ with probability greater than $1-\delta$, because on the common-minimum event its whole unit ball lies in one component.

Take an independent field $Z$ of law $\beta$. Root the kept components using fresh iid continuous priorities. Given the geometry and roots, sample independent globally admissible words on the components $C$, independently of $Z$. With probability $\delta$ use the uniform distribution on all globally admissible $C$-words. Otherwise use weights $1-t,t$ on the following two laws.

* The first is a compression of the $\mu_q$ marginal on $C$ preserving the expected vector of sums of the tests over $I_C$. It uses at most $b+1$ words and varies continuously with $q$ for each rooted shape. To obtain it, triangulate the polytope of possible expected vectors using its vertices, choose one word for each vertex, and take the barycentric distribution at the target expectation. The face restrictions agree.
* The second is the $\mu_q$ marginal itself.

Keep $Z$ outside all expanded components $CB_1$. Inside each $CB_1$ keep the sampled word on $C$ and fill $CB_1\setminus C$ uniformly among the ways that introduce no forbidden translate meeting $CB_1$, when completed outside by $Z$. This test needs only $Z$ in $CB_3\setminus CB_1$. There is always a filling by strong irreducibility applied to the word on $C$ and the restriction of $Z$ to the complement of $CB_1$, since $K\subseteq B_1$. Different expanded components are farther than two apart, so no forbidden translate can meet two of them. Their choices can therefore be made independently given the words, geometry and background. The result belongs to $X$.

The construction uses equivariant finite-window operations on independent iid inputs and $Z$. In particular all component searches stop at a deterministic bound, and rooted sampling tables range over finitely many shapes. If the reading window is $J$ and the joint input has dependence set $D$ containing the identity, then $JDJ^{-1}$ is a dependence set for the output. Independent auxiliary inputs preserve the original dependence bound. Thus the law is invariant and finitely dependent.

For full support take a finite target from $z\in X$. Conditional on the geometry and roots, there are only finitely many expanded components meeting its sites. Require the background to agree with $z$ at the uncovered target sites and on the exterior test neighborhoods of these components. This has positive probability by independence and full support of $\beta$. Require the sampled component words to match $z$ by the uniform choices. On this event the corresponding collars from $z$ are available in the filling tables and can be selected with positive probability. This proves positivity of the target. Shared uniforms and the same background and geometry couple nearby parameters with disagreement probability tending to zero at the identity, by continuity of the finitely many sampling tables. This implies the two continuities by the elementary entropy estimate in [Proof.md](Proof.md).

Finally use right Følner windows. Components crossing the window boundary affect only a fixed-width boundary, of vanishing relative size. On complete kept components the integral sums on $I_C$ have the requested expectations up to $2\delta$ per site. The remaining expected fraction is at most $\delta+o(1)$, giving error at most $4\delta$. At $t=1$ the complete components sampled from $\mu_q$ have expected fraction at least $(1-\delta)^2-o(1)$ and, conditional on geometry, roots and uniform-choice indicators, carry independent words of entropy at least $|C|h(\mu_q)$ each. This gives the high endpoint. At $t=0$ encode the mask of kept components without uniform override at cost at most $H_2(2\delta)$ bits per site. Its complete components away from the boundary are read directly by the distance-five rule. On a component of size $n$ there are at most $n(b+1)$ possibilities including the root. Record the remaining symbols at expected cost at most $(2\delta+o(1))\log_2|A|$ bits per site. This gives the low endpoint by the displayed choices, proving the lemma and theorem.

## A class where existence is automatic

Suppose a finite symmetric set $D$ containing the identity has the following property. In each minimally forbidden finite pattern, every two sites $x,y$ satisfy $x^{-1}y\in D$. Here minimally forbidden means not globally admissible although each proper restriction is globally admissible. This is the bounded first-offender formulation of [topological strong spatial mixing](https://arxiv.org/abs/1411.2289). In particular, if two admissible patterns agree on an overlap and their exclusive parts are $D$-separated, any minimal obstruction in their union would need to meet both exclusive parts, which is impossible. Conversely that gluing property applied to deletions of two distant sites rules out every minimal obstruction of larger diameter. Finiteness of $D$ gives only finitely many minimal obstructions up to translation, so this is a strongly irreducible shift of finite type.

Use an invariant finitely dependent proper finite coloring of the graph joining $x$ to $xs$ for $s\in D\setminus\{e\}$. The cyclic-coset construction in [Proof.md](Proof.md) works on every countable group. Process color classes in order. At each site of the current class choose uniformly and independently among symbols that create no minimally forbidden pattern with the earlier labels. The test is local, and a choice exists because the earlier assignment is globally admissible. Every minimal obstruction would contain at most one current site, so the enlarged assignment remains globally admissible by compactness. This proves the induction and gives a finitely dependent law after a bounded number of local rounds. For any target finite pattern take a realizing global configuration and require agreement on all earlier sites used recursively in making those choices. There are finitely many such sites, and agreement with the configuration is an available choice at each step. Thus the law has full support. The theorem consequently applies to this entire class on every countably infinite amenable group.

# Exact entropy and continuous constraints for finitely dependent processes

## The theorem

Let $G$ be a countably infinite group in which every finitely generated subgroup is virtually nilpotent. Let $X\subset A^G$ be a nonempty subshift over a finite alphabet with the finite extension property. We use left shifts, $(gx)_s=x_{g^{-1}s}$. The finite extension property means there are a finite list of forbidden patterns defining $X$ and a finite neighborhood $K$ of the identity such that a pattern on any finite $E$ is globally admissible if it extends to a pattern on $EK$ containing no forbidden translate. By compactness this implication also works for infinite $E$.

Write $M(X)$ for the invariant probabilities, $h$ for entropy per site in bits, and fix an arbitrary continuous map $f:X\to\mathbb R^d$. Put

$$
L(\mu)=\int f\,d\mu,\qquad V=L(M(X)),\qquad
H(v)=\max_{L(\mu)=v}h(\mu).
$$

A process is finitely dependent if for some finite $D\subset G$ its restrictions to $E$ and $F$ are independent whenever $ED\cap F=\varnothing$. The dependence set can vary between processes.

**Theorem.** For every $v$ in the relative interior of $V$ and every $0<a<H(v)$, let $P(v,a)$ consist of the invariant, finitely dependent probabilities with support $X$, integral vector $v$ and entropy exactly $a$. Then the weak-star closure satisfies

$$
\boxed{\overline{P(v,a)}=\{\mu\in M(X): L(\mu)=v,\ h(\mu)\ge a\}.}
$$

In particular, one can match an entire prescribed finite-window distribution in the relative interior of the set of attainable distributions, prescribe any strictly intermediate entropy in that fiber, and approximate every law in the fiber having at least that entropy. The observable need not be local. Taking no constraints gives a separate density result at every strictly intermediate entropy.

[Chandgotia and Thorat, Theorem 1.6, Remark 5.7 and Question 9.3](https://arxiv.org/pdf/2605.02226v2) prove unconstrained weak-star density for $\mathbb Z^d$ and ask about countable amenable groups. This proves density for the group class above, including all infinite finitely generated groups of polynomial growth by the theorem of Gromov. The general amenable case is left open here. We adapt their successive filling argument. We separate the geometry needed to complete a pattern from the geometry needed to control its statistics. A random partition chosen by minima gives the statistics, while a second partition with a bounded number of layers completes the pattern. Compressing averages on each component and varying the filling laws continuously gives the exact constraints.

## Entropy facts

The group is amenable, since each finite set lies in a finitely generated subgroup of polynomial growth. Write $E$ for nonempty finite sets along a right Følner sequence, so $|ET\setminus E|=o(|E|)$ for each fixed finite $T$. Finite-alphabet entropy satisfies

$$
h(\mu)=\lim_E |E|^{-1}H_\mu(X_E)
=\inf_{0<|B|<\infty}|B|^{-1}H_\mu(X_B).
$$

Indeed the sets $E\cap gB$ for $g\in EB^{-1}$ cover each site $|B|$ times. The chain rule in the same order on all sets and conditioning reducing entropy give $|B|H_\mu(X_E)\le |EB^{-1}|H_\mu(X_B)$. This proves the formula and upper semicontinuity, giving the maximum in the statement and the inclusion from left to right. Concavity follows by taking limits. Compactness and Følner averaging give $M(X)\ne\varnothing$.

For any stationary coupling of two laws with disagreement probability $p$ at the identity, the entropy rates differ by at most $H_2(p)+p\log_2|A|$, by recording the disagreement indicators and the replacement symbols. Here $H_2$ is binary entropy.

## A uniform approximation lemma

Fix a finite list of continuous functions, an error $\epsilon>0$, a compact parameter space $Q$ and a weak-star continuous family $(\mu_q)_{q\in Q}$ of invariant laws. We construct invariant finitely dependent laws $\nu_{q,t}$ of full support for $0\le t\le 1$, continuous both in weak-star topology and in entropy. Uniformly in the parameters they approximate the given integrals of $\mu_q$ to within $\epsilon$, with

$$
h(\nu_{q,0})<\epsilon,\qquad
h(\nu_{q,1})\ge h(\mu_q)-\epsilon.
$$

By uniform approximation and rescaling it suffices to treat $b$ local functions $f_j:X\to[-1,1]$ read on one finite window $W$ containing the identity. Use the same functions of allowed $W$-words throughout. Choose $0<\delta<1/4$ sufficiently small and a positive integer $M$ sufficiently large. More precisely take

$$
4\delta<\epsilon,\qquad 2\delta\log_2|A|<\epsilon,\qquad
H_2(2\delta)+2\delta\log_2|A|+\sup_{n\ge M}\log_2(n(b+1))/n<\epsilon .
$$

### The bounded layers

Choose a finitely generated subgroup $J$ containing $K$, all forbidden supports, $W$, and at least $M$ elements. Enlarge a finite symmetric generating set of $J$ so its closed unit ball contains these sets and has size at least $M$. Use the left invariant word metric on each left coset of $J$, with infinite distances between cosets. Denote closed balls at the identity by $B_s$. All forbidden supports have diameter at most $2$, and a collar of radius $1$ suffices for the extension property.

We use a finitely dependent invariant proper coloring of the graph of any fixed finite distance threshold $u$ in these cosets. For each $s\in B_u\setminus\{e\}$ separately, color every left coset of $\langle s\rangle$ independently. In the infinite cyclic case use the stationary 1-dependent proper 4-coloring of [Holroyd and Liggett](https://arxiv.org/abs/1403.2448) in the direction of right multiplication by $s$. For a finite cycle choose a uniform random bijection to its own palette of size equal to the order of $s$. These laws are independent of the chosen origins. Take the tuple over the finitely many $s$, with independent choices for each direction. This is proper and invariant. Its finite dependence follows from the one-dimensional dependence and the finite diameters of the finite cycles.

There exists an integer $D$ independent of the integer $r\ge 1$ such that we can generate a finitely dependent stationary partition $U_1,\ldots,U_D$ of $G$ with uniformly bounded $r$-components in every class. Here an $r$-component uses edges of length at most $r$. To see this, use a proper coloring at threshold $3r$. In color order greedily select a maximal $r$-separated set of centers, accepting a site when all preceding centers are at distance greater than $r$. The centers cover by radius-$r$ balls. By polynomial volume growth with matching upper and lower powers for finitely generated virtually nilpotent groups (the [Bass–Guivarc'h formula](https://doi.org/10.1112/plms/s3-25.4.603)), the ratio $|B_{4r}|/|B_{\lfloor r/2\rfloor}|$ is bounded uniformly in $r$. This also holds for finite $J$. Disjoint balls of radius $\lfloor r/2\rfloor$ show that each center has at most $D-1$ other centers within $3r$ for some fixed $D$. Greedily recolor centers in the original color order with $D$ colors at threshold $3r$. Assign each site to a nearest center, breaking ties by original color, and give the site the new center color. Distinct cells of the same color are more than $r$ apart. Each operation has bounded range since the original palette is finite. This proves the partition claim.

Fix $r>2D+2$ and this partition. All subsequent auxiliary randomness is independent of it.

### A first layer with large interiors

Take iid continuous uniform priorities at the sites. For a finite nonempty $F\subset G$, let $c(x)$ be the site of minimum priority in $xF$. For every fixed finite $T$ containing the identity,

$$
\Pr(c(y)=c(e)\text{ for all }y\in T)
\ \ge\ \frac{|\bigcap_{y\in T}yF|}{|\bigcup_{y\in T}yF|}.
$$

The minimum on the union suffices if it belongs to the intersection. Choose $F$ left Følner enough that the right side exceeds $1-\delta$ for $T=B_{r+1}$. Put $U_0=\{x:c\text{ is constant on }xB_r\}$, removing those sites from all later $U_i$. Each $r$-component $C$ of $U_0$ has constant center $c$ and is contained in $cF^{-1}$, so has uniformly bounded size. Its diameter is bounded in the coset metric by $r|F|$ along component paths. Call it large if $|C|\ge M$, and put $I_C=\{x\in C:xW\subset C\}$. With probability greater than $1-\delta$ the identity lies in $I_C$ for a large component, since on the minimum event above its entire unit ball lies in that component. In particular the complement of the union of large components has density in expectation at most $\delta$.

### Sampling and completing the pattern

For every first-layer component $C$ sample a globally admissible pattern on $CB_D$. These expanded sets are pairwise at distance greater than $2$. Root each component by independent continuous site priorities, using the least one in the component. The rooted shapes translated to their roots range over a finite list. All choices below are made in these translated coordinates. Use independent uniforms at the roots to sample independently conditional on the geometry and roots.

On each large component take the distribution of the $CB_D$-word under $\mu_q$. Its vector of empirical sums

$$
\left(\sum_{x\in I_C} f_j(x^{-1}z)\right)_{1\le j\le b}
$$

is determined by the word $z$ there. Compress the distribution to one on at most $b+1$ globally admissible words having the same expected vector. This can be done continuously in $q$. Triangulate the convex hull of the finitely many vectors using its vertices, pick one representative word for each vertex and use barycentric coordinates on each simplex. These agree on common faces, including in lower dimension. A triangulation of a convex polytope using its vertices exists, for example by a pulling triangulation with a fixed vertex order.

Use the mixture with weights $1-t,t$ of the compressed and original laws. With probability $\delta$ override that choice by a uniform globally admissible word on the expanded component. On small components just use a uniform globally admissible word. All these conditional distributions give positive probability to every globally admissible word.

The resulting pattern on $U_0 B_D$ is locally allowed. To specify the remaining steps, put $S_i=\bigcup_{j=0}^i U_j$. Before step $i=1,\dots,D$, restrict the current locally allowed pattern on $S_{i-1}B_{D-i+1}$ to $S_{i-1}B_{D-i}$. This restriction is globally admissible by the extension property. Expand each $r$-component of $U_i$ by $B_{D-i}$ and fill the new sites in it uniformly among the fillings locally consistent with the retained pattern. Such fillings exist by global admissibility, and different expansions are farther apart than the forbidden diameter. They can be sampled independently at new roots using fresh priorities and uniforms. The result is locally allowed on $S_i B_{D-i}$. The last step gives a point in $X$ without changing any symbol on $U_0$.

All choices are equivariant bounded-range operations on finitely dependent inputs and iid randomness. Indeed, components have a deterministic size bound and their neighboring layers are read in fixed finite sets. Admissibility of finite words is just a finite table. Hence the output law $\nu_{q,t}$ is invariant and finitely dependent. For full support, fix a desired finite word from $z\in X$. Trace the finitely many filling choices influencing that word back through the layers, including all retained neighbors used to decide local consistency at each step. Conditional on the geometry and roots, one can require those choices to agree with $z$, in forward order, each with positive probability. This proves full support. Using the same geometry and inverse distribution functions with shared uniforms couples nearby parameters with vanishing disagreement at the identity, since the finitely many sampling tables vary continuously. This proves both asserted continuities by the entropy bound above.

### The estimates

Take right Følner windows $E$. First-layer components meeting $E$ but not contained in $E$ occupy $o(|E|)$ sites of $E$, uniformly by bounded diameter. For complete large components the expected sums on $I_C$, conditional on geometry and roots, equal $|I_C|\int f_j\,d\mu_q$ up to $2\delta |I_C|$ from the override. The remaining sites have expected fraction at most $\delta+o(1)$. Summing and using invariance gives errors at most $4\delta$.

At $t=1$, condition on the geometry, roots and override indicators. On every complete large component without override the output on $C$ has entropy at least $|C|h(\mu_q)$, independently across such components. Their expected fraction is at least $(1-\delta)^2-o(1)$. Conditioning reduces entropy, giving the high endpoint.

At $t=0$, record the mask of all sites of $E$ belonging to large components without override. Its entropy is at most $|E|H_2(2\delta)$ since each site is omitted with probability at most $2\delta$. The marked $r$-components in $E$ whose entire $r$-neighborhood lies in $E$ are complete components. Any discarded marked sites lie in a fixed-width boundary by the diameter bound. Record the symbols on the omitted and discarded sites directly, at conditional entropy cost at most $(2\delta+o(1))|E|\log_2|A|$. On each retained component of size $n$ there are at most $n(b+1)$ possible words since the root has $n$ choices and the compressed law for its rooted shape uses at most $b+1$ words for fixed $q$. Summing the log counts gives the low endpoint by the choice of $M,\delta$. This completes the lemma.

## Enforcing all equalities at once

Fix $\mu\in M(X)$ with $L(\mu)=v$ and $h(\mu)\ge a$. Fix a weak-star neighborhood of $\mu$, specified by finitely many strict integral tolerances. By mixing in a sufficiently small positive fraction of a maximizing law over $v$, obtain a law $\mu_*$ inside the neighborhood with $L(\mu_*)=v$ and $h(\mu_*)>a$.

Use orthonormal coordinates on the affine hull of $V$, taking $v$ as origin, of dimension $k$. If $k>0$, choose a $k$-simplex in $V$ containing $v$ in its relative interior. Pick one invariant law above each vertex and interpolate affinely on the simplex by barycentric coordinates, giving a continuous family $\rho_y$ of integral vector $y$. For sufficiently small $\lambda>0$, the family

$$
\mu_q=(1-\lambda)\mu_*+\lambda\rho_{q/\lambda}
$$

is defined on some closed cube $[-s,s]^k$ with $s>0$, and has vector $q$. It stays inside the neighborhood with uniform slack and has entropy uniformly above $a$ by concavity. For $k=0$ use just $\mu_*$, with no vector conditions to check.

Apply the lemma to the coordinate functions and the neighborhood tests with error smaller than the available slack, the entropy margin, $a$, and, when applicable, $s$. On the product of the cube and $[0,1]$ consider the continuous map

$$
(q,t)\longmapsto \big(L(\nu_{q,t})-v,\ h(\nu_{q,t})-a\big)
$$

in the chosen coordinates. Each component is strictly negative on the corresponding lower face and strictly positive on the upper face. It has a zero by the Poincaré–Miranda theorem. Indeed subtract the displayed map from the identity and project coordinatewise back onto the box. Brouwer gives a fixed point, and the strict signs exclude boundary points. The output at this zero lies in $P(v,a)$ and in the prescribed neighborhood, proving the reverse inclusion.

Finally, applying the lemma to a single law and arbitrary neighborhood tests already yields unconstrained density, even when there is no strictly intermediate entropy. The endpoint assertions of the lemma are approximation statements. The exact equality theorem does not require attainment by a finitely dependent law at entropy zero or at the maximum.

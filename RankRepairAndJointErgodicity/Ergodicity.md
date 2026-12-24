# A tree criterion for joint ergodicity

When do the product and difference tests together characterize joint ergodicity on every system? We give a criterion on arbitrary tuples of integer sequences. Each finite test uses a single periodic coloring of a finite torus. The side length is specified in advance from the tested portion of the sequences. The classification asks whether the resulting tree has an infinite branch.

For each fixed tuple length the class is **effectively coanalytic**. Every analytic family contained in it admits a common countable bound on the ranks of its test trees. The [matching lower bound](Hardness.md) rules out a single countable bound for the full class whenever the tuple length is at least two.

## 1. The property

We use the conventions of [Borys Kuca, *Joint ergodicity — 40 years on*, Definitions 1.10 and 4.1–4.2, Problem 17](https://arxiv.org/pdf/2603.18974#page=34). Fix $\ell\ge1$ and sequences $a_i\colon\mathbb N\to\mathbb Z$ indexed from one. A system consists of commuting invertible probability-preserving transformations $T_1,\ldots,T_\ell$ on a standard probability space $(X,\mu)$. Put $U_i(n)f=f\circ T_i^{a_i(n)}$.

All limits below are in $L^2$. For a given system define the following assertions.

* **Joint test $J$.** For every tuple of bounded measurable functions on $X$,

  $$
  \frac1N\sum_{n=1}^N\prod_{i=1}^{\ell}U_i(n)f_i
    \longrightarrow \prod_{i=1}^{\ell}\int f_i\,d\mu .
  $$

* **Product test $P$.** On $(X^\ell,\mu^{\otimes\ell})$ the averages of the operators $\bigotimes_i U_i(n)$ converge on every bounded measurable function to its integral.
* **Difference test $D_{ij}$**, for $i\ne j$. On $X$ the averages of $U_i(n)U_j(n)^{-1}$ converge on every bounded measurable function to its integral.

Let $B$ mean $P$ and all $D_{ij}$ together. The class $\mathcal E_\ell$ consists of those tuples for which $J\Longleftrightarrow B$ holds on each system. A system on which both sides fail satisfies the equivalence. This distinction matters when comparing the question with global joint ergodicity. [Thomas Coverdale, *A global criterion for joint ergodicity*, Proposition 3.4 and its corollary in Section 3.4](https://hexagonmath.org/pdf/2612.04523v1#page=13) gives a sufficient class for this equivalence under an absolute continuity hypothesis. We impose no such hypothesis and use no result from that proof.

## 2. Tests on colorings

Write $\Omega=(\{0,1\}^{\ell})^{\mathbb Z^\ell}$. Translation by the $i$th coordinate vector $e_i$ acts by $(S_i\omega)(u)=\omega(u+e_i)$. A cylinder event specifies conditions on finitely many sites. Use all such events, including unions of patterns on a common finite set. Put $b_i(\omega)=\omega(0)_i$.

For any shift-invariant probability $\nu$ we can run all three tests on this space. One test at time $N$ means one choice of functions and one of the types $J,P,D_{ij}$. For $P$ we take the input $\bigotimes_i f_i$, so its target is $\prod_i\int f_i\,d\nu$. The error is the **squared** $L^2$ norm of the average minus its target, using $\nu^{\otimes\ell}$ for $P$ and $\nu$ otherwise.

For each of the two implications $A\Rightarrow C$ in $J\Longleftrightarrow B$, make the following choices.

1. Choose a failure type from $C$. For $J$ use the tuple $(b_i)_i$, for $P$ their tensor product, and for $D_{ij}$ use $b_1$. Call this the distinguished test.
2. Choose a positive rational $\epsilon$.
3. Fix once and for all an effective enumeration of the success tests for $A$, using every tuple of cylinder indicators for $J$ or $P$ as applicable, and every single cylinder indicator for each required $D_{ij}$.

In the first two choices we will consider all possibilities. For each choice a node candidate is a strictly increasing finite list of positive integers $(N_1,\ldots,N_m)$. For each nonempty prefix of length $r$ require a coloring of a finite torus, with side specified in Section 3. Extend that coloring periodically to $\mathbb Z^\ell$ and give it the law of a uniform translate. The law must meet both conditions below.

* At every $N_i$ for $i\le r$, the distinguished error is at least $\epsilon$.
* For each $j\le r$, each of the first $j$ success tests has error at most $1/j$ at **every integer** $N_j\le N\le N_r$.

One coloring must work throughout the prefix. Different prefixes may use different colorings. Take the empty list and all candidates satisfying the requirement at every nonempty prefix. This is a tree under initial segment. Join these trees into one tree $\mathcal T(a)$ by adding a root whose immediate children encode the direction, failure type and rational margin.

**Theorem.** The tuple $a=(a_1,\ldots,a_\ell)$ belongs to $\mathcal E_\ell$ if and only if $\mathcal T(a)$ is well founded, meaning that it has no infinite branch.

## 3. Explicit size of each finite test

For a prefix expand every required error as

$$
\mathbb E G^2-2c\,\mathbb E G+c^2,
$$

where $G$ is the average for the chosen indicators and $c$ is its target. The expectation of a product of indicators on one copy is the probability of their intersection. For the product system, multiply the corresponding single-copy probabilities. Include also the probabilities used for the integrals in $c$. This gives a finite list of single-copy cylinder events, all specified by the first $N_r$ terms of the sequences and the tests in the prefix.

Let $H$ be the number of events in that list, and let $R\ge0$ be the smallest integer such that all the site sets used lie in $[-R,R]^\ell$. Replacing each probability by another in $[0,1]$ within $\delta$ changes each error by at most $8\ell\delta$. Indeed each of the three terms before the numerical coefficients is a convex combination of products of at most $2\ell$ probabilities. A telescoping sum bounds the change in each product by $2\ell\delta$.

Use the choices

$$
\delta=\frac{\min(\epsilon,1/r)}{32\ell},\qquad
L=\left\lfloor\frac{4\ell R}{\delta}\right\rfloor+1,\qquad
K=\min\{k\ge1:k^\ell>4(H+1)/\delta\}.
$$

The torus is $(\mathbb Z/(KL)\mathbb Z)^\ell$.

**Approximation lemma.** Every invariant probability on $\Omega$ can be matched within $\delta$ on the whole event list by the uniform translate law of a coloring of this torus.

**Proof.** For each colored block on $\{0,\ldots,L-1\}^\ell$, record the $H$ frequencies of the events seen from sites whose coordinates lie between $R$ and $L-1-R$ inclusive. Those sites form a nonempty set, and all the observations there stay inside the block. For a block cut from an invariant random coloring the expected frequency vector is the desired probability vector. It lies in the convex hull of the finitely many block vectors.

At most $H+1$ vectors suffice. Indeed, if more occur with positive weights, an affine dependence permits changing the weights along the dependence until one becomes zero, preserving their sum and the vector. Iterate. Round the remaining weights down to multiples of $K^{-\ell}$ and assign the shortfall to one weight. The sum of absolute changes is at most $2(H+1)/K^\ell$.

Tile the torus with $K^\ell$ blocks using these multiplicities. The fraction of sites omitted from the interior counts is at most $2\ell R/L$ by a union bound over coordinates. The total error in each probability is therefore at most

$$
\frac{2(H+1)}{K^\ell}+\frac{2\ell R}{L}<\delta .
$$

This proves the lemma. In particular, every required squared error changes by at most $\min(\epsilon,1/r)/4$. $\square$

## 4. Proof of the criterion

**Reduction to indicators.** Convergence of the joint averages on all tuples of indicators suffices. Multilinearity gives convergence for simple functions. If $|f_i|,|g_i|\le M$ with $M\ge1$, telescoping and invariance bound the change of the average in $L^2$ by

$$
M^{\ell-1}\sum_i\|f_i-g_i\|_2 .
$$

The same bound holds for the target. Bounded simple approximation therefore gives the assertion for all bounded functions. For $P$, finite linear combinations of tensor products of indicators are dense in the product $L^2$ space. The averages and the projection onto constants are contractions. The same argument with single indicators applies to $D_{ij}$. On $\Omega$ one can use cylinder events throughout, since conditional expectations on increasing finite boxes converge in $L^2$ and preserve the uniform bound.

**From a failure of equivalence to a branch.** Suppose $A$ holds on a system and $C$ fails. By the reduction some indicator test of a type in $C$ has errors that do not tend to zero. Let $f_1,\ldots,f_\ell$ be the corresponding indicators, using the first track for a single indicator and padding with zeros. Map a point $x$ to its orbit coloring

$$
\omega_x(u)_i=f_i(T_1^{u_1}\cdots T_\ell^{u_\ell}x).
$$

The map intertwines all transformations with the shifts, up to null sets. The countably many relations can be imposed on a common conull set. The image law $\nu$ is invariant. Pullback preserves integrals and $L^2$ norms, also on the product via the product map. Thus $A$ holds on the shift with law $\nu$, and the failing error is precisely the distinguished error.

Choose rational $\epsilon>0$ such that infinitely many distinguished errors are at least $2\epsilon$. Recursively choose $N_j$ from these times, strictly increasing, late enough that the first $j$ success errors are at most $1/(2j)$ for every $N\ge N_j$. At prefix $r$ apply the approximation lemma to $\nu$. The distinguished errors stay above the required margin. For $j\le r$ the success errors are at most $1/(2j)+1/(4r)\le1/j$. Each prefix therefore passes and we obtain a branch.

**From a branch to a failure of equivalence.** Fix a branch and choose one periodic law for each prefix. The coloring space is compact metrizable, so a subsequence of those laws converges weakly to a probability $\nu$. The limit is shift invariant. Each fixed test at each fixed time is continuous in the law since its error is a polynomial in probabilities of clopen events.

Every distinguished error at $N_i$ remains at least $\epsilon$. Fix a success test of index $s$, any $j\ge s$, and any $N\ge N_j$. Every sufficiently long prefix has $N_r\ge N$ and imposes the bound $1/j$ at $N$. Passing to the limit proves the same bound for $\nu$. Letting $j$ grow shows convergence for the test of index $s$. By the indicator reduction $A$ holds, whereas the distinguished errors witness failure of $C$. This gives the required counterexample on a standard probability space. $\square$

## 5. Descriptive complexity and uniform ranks

Give $\mathscr S=(\mathbb Z^\ell)^{\mathbb N}$ the product of the discrete topologies, and code trees by their membership bits on finite lists of natural numbers. A given node of $\mathcal T(a)$ depends only on finitely many coordinates of $a$, with a bound determined by the node itself. The root and the nodes selecting a test need no sequence terms. At every subsequent node one can check the conditions by finite enumeration of torus colorings and rational comparisons. Thus $a\mapsto\mathcal T(a)$ is continuous and effective for the ordinary integer coding.

In particular, the complement of $\mathcal E_\ell$ is the projection of the effectively closed set

$$
\{(a,b)\in\mathscr S\times\mathbb N^{\mathbb N}:
      b\!\upharpoonright m\in\mathcal T(a)\text{ for every }m\}.
$$

This gives the lightface $\Pi^1_1$ upper bound. In a well-founded tree set $\operatorname{rk}(s)=\sup_{t\text{ child of }s}(\operatorname{rk}(t)+1)$, taking the empty supremum to be zero. The rank of the tree is that of its root. These ranks are countable since each tree is countable.

**Uniform bound.** If $\mathscr A\subseteq\mathcal E_\ell$ is analytic, one countable ordinal strictly bounds $\operatorname{rk}(\mathcal T(a))$ for every $a\in\mathscr A$.

**Proof.** The empty case is immediate. Write $\mathscr A$ as the projection of a closed set $F\subseteq\mathscr S\times\mathbb N^{\mathbb N}$. Make a single countable tree whose level $m$ contains the triples

$$
(a\!\upharpoonright m,u\!\upharpoonright m,s)
\quad\text{with}\quad (a,u)\in F,\quad
|s|=m,\quad s\in\mathcal T(a).
$$

Here a triple is included if it has at least one such witness. Order by simultaneous initial segment. A branch would yield limits $(a,u)\in F$ and $b\in\mathbb N^{\mathbb N}$. Indeed the witnessing pairs converge to the pair determined by the branch, and $F$ is closed. For each fixed $j$, witnesses at levels $m\ge j$ have $b\!\upharpoonright j$ in their test trees. Continuity of that membership bit puts $b\!\upharpoonright j$ in $\mathcal T(a)$ as well. This gives a branch for a tuple in $\mathscr A$, a contradiction.

For any fixed witness $(a,u)\in F$ the tree $\mathcal T(a)$ embeds into the triple tree by adjoining the two prefixes of the corresponding lengths. Induction on ranks bounds its root rank by that of the triple tree. The successor of the latter rank works uniformly. $\square$

For each countable ordinal $\alpha$, the tuples with well-founded tree of rank below $\alpha$ form a Borel set. At stage zero take the empty set of nodes. At a successor stage include the nodes of the tree all of whose children were included at the preceding stage, and at a limit take the union. For each fixed node these are Borel conditions by countable intersections and unions, starting with the continuous membership tests. The root enters by stage $\alpha$ exactly when the tree is well founded of rank below $\alpha$.

It follows that $\mathcal E_\ell$ is Borel if and only if the ranks of its trees admit a common countable bound. Indeed a bound gives one Borel stage containing the whole class, and the converse follows from the uniform bound since every Borel set is analytic.

# Prescribing line distances and successive incidence over a field lattice

On a single smooth rational cubic we can independently prescribe a graph on point marks and a sequence of point-existence problems starting with a marked plane. Both markings have the same parameter line. Universality persists after thin exceptional sets are discarded, even for joint tests on several parameters at once.

## 1. Statement and hypotheses

Fix a finitely generated characteristic-zero field $F$ and a depth $m\ge0$. Let $k$ be the algebraic closure of $\mathbb Q$ in $F$. It is a number field. Form the finite poset $\mathcal P$ of isomorphism classes of subfields of $k$, ordered by existence of a $\mathbb Q$-embedding. For $\mathbb Q\subseteq E\subseteq F$ write $\kappa(E)$ for the class of $E\cap k$. In particular this includes every intermediate number field when $F$ is a number field.

Use the following inputs, with no claim of proving them here.

* **Arithmetic definition.** The integers have an existential polynomial definition in the one auxiliary number field $L$ specified in §2. For $F=\mathbb Q$ only [Bhargava and Burungale](https://arxiv.org/abs/2611.16130) is needed here. For general $F$ this follows from the number-field assertion of [Jaswal and Ryan](https://hexagonmath.org/2612.01489v1), with its arithmetic dependencies.
* **Height inequality.** [Ganz, Hypothesis 13.3](https://hexagonmath.org/2612.01836v1), a bounded-degree truncated Vojta inequality. We invoke it only through the [tower theorem](Towers.md). In particular, no effective constants or primitive-recursive bounds are assumed.

A positive answer at a smaller field persists at a larger one. A rational line supplies a rational point, so a positive answer at a deeper level implies one at every earlier level. Subject to these restrictions we have the following realization.

**Theorem.** There are a single smooth rational Fano cubic $X/\mathbb Q$, a rational normal quartic of points $p(t)$ and a rational normal curve of planes $L(t)$ in Plücker space, each parametrized by $\mathbb P^1$. All these data are fixed before specifying the following sets. For each $D\in\mathcal P$ take

* a computably enumerable simple graph $G_D$ on $\mathbb N$,
* computably enumerable sets $A_{D,0}\supseteq\cdots\supseteq A_{D,m}$.

Require inclusion of edge sets and of each $A_{D,i}$ along the order. There are uniformly computably selectable, pairwise disjoint infinite sets of rational parameters, one set of representatives for each integer $n$, with these properties.

1. For any representative $t$ of $n$, let $H_0(t)=E_X(L(t))$ be the entire scheme of extensions by one dimension. Let $H_{i+1}(t)$ be the scheme of lines of $H_i(t)$ in the **primitive ample polarization**, for $i<m$. Then
$$
 H_i(t)(E)\ne\varnothing\quad\Longleftrightarrow\quad n\in A_{\kappa(E),i}
$$
for every intermediate field $E$. Each $H_i(t)$ is isomorphic over $\mathbb Q$ to a smooth geometrically integral hypersurface of dimension at least four with ample canonical bundle, trivial geometric fundamental group and geometric Picard group $\mathbb Z$. Its index is one and its full nonempty adelic set survives étale Brauer–Manin descent, also after every number-field extension. $H_m(t)$ has no geometric lines. The additional stable-map conclusions of the tower theorem hold for any bounds fixed at the outset.
2. Over any **orderable** intermediate field $E$, distinct representatives $t,t'$ of different integers $n,n'$ satisfy
$$
 d_E(p(t),p(t'))=
 \begin{cases}
 2 & \{n,n'\}\in G_{\kappa(E)},\\
 3 & \text{otherwise}.
 \end{cases}
$$
The distance is always two at every completion of $\mathbb Q$. The whole rational line graph has diameter three and polynomial height bounds for chains of at most three lines. There is no computable upper bound in terms of endpoint heights for the least junction height when two lines suffice.
3. For any fixed finite list of integers one may select their distinct representatives **jointly outside any prescribed thin set** in the corresponding product of parameter lines. They can simultaneously meet arbitrary nonempty open boxes at finitely many places, with the real coordinate of each parameter in the interval $I=(9/20,1/2)$. Real boxes must meet $I$ in each coordinate. These assertions hold with repetitions of the integers, with the distance assertion used for different integers. Selection is effective given the Hilbert conditions and rational basic boxes described in §3. For an arbitrary thin subset one may fix such conditions avoiding a thin superset.

Consequently, for example, after deleting any thin exceptional set of parameters, solubility of the extension scheme remains undecidable even under the promise that it is smooth, has index one and has no étale Brauer–Manin obstruction. Deciding two-line existence remains undecidable after deleting any thin exceptional set of **pairs**, under the promise of local two-line chains. The smoothness and descent conclusions concern the extension schemes. Thin sets here refer to the parameter spaces. We do not assert a density statement in the entire Grassmannian or in $X^2$.

## 2. A projective family that retains and separates fields

We detail a variant of [Ganz, proof of Theorem 15.6, pp. 86–87](https://hexagonmath.org/pdf/2612.01836v1#page=86). It is important that the labels on the projection are retained exactly. For any computably enumerable set $S$ of rational points of a fixed projective space there is a projective morphism $Y_S$ to that space over $\mathbb Q$ such that
$$
 \operatorname{im}Y_S(E)\cap P(E\cap k)= S
 \quad\text{for all }\mathbb Q\subseteq E\subseteq F.
$$
Here $P$ is the label space and we restrict the image to algebraic labels.

Take a smooth geometrically integral projective model $M/k$ of $F$ and a finite $L/k$ with $M(L)\ne\varnothing$, using resolution and a closed point. In dimension zero take $L=k$. The extension $F/k$ is regular. Finiteness of $k$ over $\mathbb Q$ follows by adjoining a transcendence basis and bounding the degrees of all finite constant extensions by the resulting finite field degree.

By Davis–Putnam–Robinson–Matiyasevich and the integer definition over $L$, the set $S$ is the image of an affine $L$-variety on $L$-points. Use integer numerators and nonzero denominators in affine charts, and a finite disjoint union to cover the charts. Compactify its graph and apply [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) to the original affine open. This gives a projective morphism $Y$ with exactly the desired image on $L$-points. If the label space is $P$, put
$$
 Y_S=P\times_{\operatorname{Res}_{L/\mathbb Q} P_L}
               \operatorname{Res}_{L/\mathbb Q}Y
$$
using the diagonal. These Weil restrictions are projective by descent of exterior products of conjugate ample bundles. Every desired label already has a rational lift.

For the converse an $F$-lift gives a point of $Y$ over the quotient $F\otimes_k L=L(M_L)$ of $F\otimes_{\mathbb Q}L$. Its label may *a priori* vary on $M_L$. The rational map $M_L\dashrightarrow Y$ need not specialize to the same label in that case. We therefore use the displayed image equality **for algebraic labels in $F$** only. At an algebraic label the coordinates belong to $k$, and the map lands in a fixed proper fibre over $L$. Lang–Nishimura at a smooth $L$-point gives an $L$-point of this fibre, so the label belongs to $S$. This proves the claimed equality on algebraic labels. No assertion is needed on nonconstant labels.

For a list of such sets $S_D$ increasing under embeddings, take the disjoint union of $Y_{S_D}\times\operatorname{Spec}D$ over representatives of $\mathcal P$. Over $E$ the tag $\operatorname{Spec}D$ has a point exactly when $D$ embeds in $E\cap k$. Thus the image on algebraic labels is precisely $S_{\kappa(E)}$.

## 3. Representatives that survive Hilbert restrictions

We construct a computable partition of $I\cap\mathbb Q$ into colours indexed by pairs $(e,n)$ of natural numbers. For every $j\ge1$, every prescribed list of $j$ colours occurs on distinct coordinates in every rational basic local box as in the theorem, subject to any finite list of the following tests on $T=(T_1,\ldots,T_j)$.

* A nonzero polynomial over $\mathbb Q$ must stay nonzero.
* A polynomial irreducible and separable in $Z$ over $\mathbb Q(T)$ must stay irreducible of the same positive degree in $Z$, with its coefficients defined.

Enumerate the countably many finite requirements. Validity of the symbolic tests is decidable by factoring over a rational function field in characteristic zero. Take basic boxes using rational endpoints and congruence balls, refining the real restrictions inside $I$. At each stage impose also distinctness and avoidance of the finitely many previously assigned rationals. Hilbert irreducibility with weak approximation on affine space guarantees a solution. Searching rational tuples terminates because all tests at a tuple are decidable. Assign the requested colours and assign the first unused rational in a fixed enumeration of the interval to a default colour. This last step makes the colouring total computable. No numerical result from a search is being used as evidence.

Such tests avoid every thin set in the sense of Serre, *Topics in Galois Theory*, Chapter 3. Remove proper closed images, shrink the base for each integral generically finite cover of degree greater than one, and present its function field by a primitive element. On a sufficiently small open a rational lift would yield a rational root of the specialization, excluded by irreducibility. All discarded loci are covered by nonvanishings. This also explains the distinction between a promised thin subset and a supplied finite description.

## 4. Universal lists

Enumerate programs $e$ printing vertex memberships at levels $0,\ldots,m$ and edges, with field tags in $\mathcal P$. Discard malformed data and loops. Close each enumeration upwards under embeddings and memberships downwards in level. All prescribed systems occur. Use a nondefault program index when desired by padding.

For each level and field tag enumerate the parameters of colours $(e,n)$ satisfying that membership in program $e$. Form the tagged projective families $W_i$ over the parameter line by §2. We only need the admissibility bound for $F$ itself. At a rational base point any $E$-point lying in the specified closed subscheme after extension to $F$ lies in it already by faithful flatness. Thus it suffices to take $b$ to be the degree of $F$ over **one** rational function field. Apply [Towers](Towers.md) over $\mathbb P^1$. Its point formula at rational parameters holds over every intermediate field by this descent, since the three disjoint blocks are defined over $\mathbb Q$. The finite local scheme has no $F$-points. The resulting disjunction over levels $\ell\ge i$ is exactly membership at $i$. Take a projective closure of $H_0$ over the line before using the simultaneous construction. This changes none of the fibres at rational parameters.

For the graph put $v(t)=(1-t^2)/(1+t^2)$ on $I$. It is injective and gives exactly the arc needed in [the quadratic-label construction](../EveryEnumerableGraphOnOneSmoothCubic/README.md) with $u(t)=2t/(1+t^2)$. At field tag $D$ enumerate the monic labels
$$
 (T-v(t))(T-v(t'))
$$
for the edges printed by a common program on the integers of the two colours. Use §2 for this list in the plane of binary quadratics. We must exclude *all* witnesses at nonmonic labels over $F$, even with nonconstant coordinates. For this purpose apply Poonen's construction with the monic chart and observe the following. The inverse image in $Y$ of the hyperplane at infinity is proper over $L$ and has no $L$-points. By the same Lang–Nishimura argument it has no $L(M_L)$-points. Thus there are no such labels in the diagonal restriction over $F$. A monic quadratic with the specified two distinct rational roots is itself rational, so the algebraic-label assertion suffices.

Adjoin the product of the full label plane with the finite scheme $Z$ of [Towers, §2](Towers.md), taking its primes larger than $b$. This adds no $F$-points, and supplies local witnesses for every label. Use [the simultaneous realization](Simultaneous.md) with this family and the projective closure just constructed. The two polar conditions recover precisely the quadratic witnesses at the two rational roots over ordered fields. The forward direction supplies local chains without an order. The rational three-step upper bound persists over extensions. A program printing an edgeless graph shows that the diameter is three. A program printing an edge relation complete among computably enumerable sets under many-one reductions rules out a computable height bound by finite enumeration. Selecting the colours of a given program proves the theorem.

## 5. Two boundaries

The fixed cubic, maps and degree data are chosen existentially for fixed $F,m$ and curve bounds. Once chosen they are finite rational data. The reductions do not require computing a Vojta constant or recognizing the truth of an input hypothesis. For a computably enumerable complete set, even one fixed level can carry that set while all earlier levels are everywhere positive and all later levels everywhere negative on its selected representatives. With two coordinates use a graph whose edge $\{2n,2n+1\}$ encodes the same set. The joint selection argument still works after arbitrary thin exclusions.

If the height inequality is omitted, §2 and the colouring still give the graph conclusion and arbitrary field-monotone computably enumerable solubility of the **first extension scheme**. Use the projective family $W_0$ directly in [Simultaneous](Simultaneous.md) and the elementary finite local scheme for the labels. One may add the same finite scheme to $W_0$ for local points and index one. This weaker construction makes no smoothness or descent claim for the extension schemes. Smoothness and rationality of the ambient cubic persist.

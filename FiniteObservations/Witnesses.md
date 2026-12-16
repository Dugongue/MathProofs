# The same finite witnesses in a channel, a tensor and an incidence locus

## 1. A transfer theorem with a statistical converse

Fix the three-mark renewal clock of [the control theorem](Control.md) of any chosen order $r\ge2$. A bank of experiments uses independent training traces from this clock. The underlying stationary sign laws may differ between experiments but have the **same** unknown $p=\Pr(S_0=S_1)$, so all experiments concern the same fresh control problem. The learner knows the reporting matrices. A setting $x$ in a unit cube determines all their entries affinely. Each experiment uses a constant matrix for its whole trace. We call a setting bad if two different $p$ values can give the same joint training law at every sample size. The nuisance laws are essential in this definition.

Let $D$ be a Boolean circuit with $c$ accepting inputs. Write $X$ for the affine scheme of its accepted assignments with all gate values included, over $\mathbb Z$. Then $X$ is $c$ disjoint copies of $\operatorname{Spec}\mathbb Z$.

**Theorem 1.** There are simultaneous constructions with the following properties.

1. With three outputs per experiment and any sufficiently small positive signal amplitude $\eta$, the bad settings are exactly $X(\mathbb R)$. All entries of the matrices are strictly positive. After division by a common nonzero scalar, the determinants defining simultaneous failure give precisely the equations of $X$, including the scheme structure.
2. If $c>0$, at a bad setting the minimax squared value error and control regret stay bounded below by a positive constant independent of circuit size, amplitude and sample size. If $c=0$, **every** setting admits both risks at most
$$
 C_r \min\{1,1/(n\eta^{2r})\}
$$
with $n$ gaps per experiment. In this case one trace suffices after inspecting the matrices. The constant is independent of circuit size. In either case each experiment costs $O(\eta^2)$ nats in mark information per gap and can improve transmission capacity by at most $O(\lambda\eta^2)$ nats per site.
3. A sparse binary tensor with certified border rank $s$ has ordinary rank $s$ precisely when a bad setting exists and $s+1$ otherwise, over **every field**. Its grouped power of order $a$ has a specified chart of rank-one slice lines equal to $X^a$. The corresponding complex Hom incidence on any fixed curve of genus at least two has exactly $c^a$ points on this chart. When no bad setting exists the excess rank can be made at least $(s^a)^{1-\epsilon}$ simultaneously for all $a\ge\lceil4/\epsilon\rceil$, by choosing the padding for a fixed $0<\epsilon<1$.
4. A second binary tensor has the same feasibility test using **integral** rank. Its ordinary rank over every field, each local integer ring and each finite congruence ring is always the flattening bound. The integral excess when no bad setting exists can again be made at least the flattening bound to power $1-\epsilon$ at all sufficiently high powers.

The bank and the two base arrays have polynomial size for fixed $\epsilon$. There is no complexity assertion about writing a high power or computing moduli spaces from the input. The statistical statements count samples per sensor, with no fixed bound on the size of the bank.

### Proof

Use AND and NOT gates and a variable for each input and wire value. Impose $x_i^2=x_i$ on **all** of them, $xy=z$ for each AND, $x+z=1$ for each NOT and $o=1$ at the output. Constants if present are fixed by linear equations. Splitting idempotents by the Chinese remainder theorem, then imposing these gates, proves the assertion about $X$.

Put $U=(1,1,1)/3$, $e=(1,-1,0)$ and $f=(0,1,-1)$. For an equation $xy=z$ use the following three rows of a reporting matrix,
$$
 U,\qquad U+\eta(xe+zf),\qquad U+\eta(e+yf).
$$
For a linear equation $L=0$ use the same formula with $(x,y,z)=(0,0,-L)$. On the cube all coefficients have magnitude at most one, so $0<\eta\le1/12$ suffices. Row subtraction and $\det(U,e,f)=1$ give determinant $\eta^2(xy-z)$ or $\eta^2L$. Thus these determinant equations recover the very same integral presentation after normalization. Comparing each row with $U$ by chi-square divergence bounds the mark information by a universal multiple of $\eta^2$. Apply Section 7 of the control theorem to bound capacity gains.

If all determinants vanish, Section 5 of that proof gives, separately for each matrix, two positive hidden chains with $p=1/2\pm1/512$ whose trace signs are iid fair and independent of their labels. Use the same choice of sign across the bank, drawing the chains independently. The two joint laws coincide. Strong curvature and the separation of optimal values in Section 2 of that proof give both constant lower bounds. A single nonsingular matrix, conversely, recovers $p$ from the trace law.

Suppose the circuit is unsatisfiable. Some absolute residual is at least $1/16$ at every setting. Indeed if every idempotent residual is smaller, rounding each coordinate to the nearest bit changes it by less than $1/8$, since $x(1-x)\ge\min(x,1-x)/2$. Each rounded gate residual is then strictly less than one in absolute value by the triangle inequality, including for products on the unit interval. The rounded integers would satisfy the circuit. Select the sensor with largest absolute determinant. Its inverse entries are $O(1/\eta)$ since the cofactors vanish at zero amplitude and the determinant is at least $\eta^2/16$ in absolute value. Insert the inverse entries as weights in the unbiased statistic of Section 3 of the control proof. That proof uses only the inverse identity, the weight bound and the common mixing constants. Thus it gives the asserted rate, including small $n$ by the constant estimate.

Apply [the exact chart construction](Incidence.md), Theorem 1, to this integral presentation. The points over any field consist of precisely the accepting assignments, since a field has no nontrivial idempotents. Apply [the integral normalization and direct sum estimates](Rank.md), Theorems 6 and 8, separately to the same equations. An integral point is again exactly an accepting assignment. These give the two tensor statements. This proves the theorem.

**Sharpness for a fixed bank.** If the circuit is unsatisfiable and the number of experiments is $m$, the two risks at every setting are also at least
$$
 c_r\min\{1,1/(mn\eta^{2r})\}.
$$
In Section 6 of the control proof use the same sign-source parameter $\theta$ for each independent trace. The divergences to the common reference add to at most $C_r mn\theta^2\eta^{2r}$. Take $|\theta|$ a small constant times $\min(1,(mn\eta^{2r})^{-1/2})$ and compare the two signs as there. Thus the exponent in amplitude is exact for fixed bank size. A uniform matching constant in $m$ is not asserted.

**Complexity consequence.** Existence of a bad setting is NP-hard even at a fixed rational amplitude with strictly positive entries. On these circuit presentations it is NP-complete by guessing a Boolean setting. The reduction gives a uniform quantitative separation, bypassing any issue of a matrix being invertible yet arbitrarily poorly conditioned relative to $\eta$.

## 2. A graph code as a change in all three problems

For a graph $J$ with given independent alphabet $I$ of size $R$, fix a positive length $l$. One bit for each word in $V(J)^l$ specifies a subset. Build a circuit accepting exactly subsets of size $R^l+1$ with no adjacent pair in the strong power. Use a binary adder for the count and an exclusion test for each edge. This costs polynomial size in the **explicit power graph**, possibly exponential in $l$. Each code gives precisely one input and the gate values are forced. Denote the number of such codes by $c_l$. A larger code contains one of that size.

**Theorem 2.** For each $l$, the following events coincide.

* There is a strict code gain at length $l$.
* The associated bank admits a bad setting.
* The first tensor attains its flattening bound, equivalently it attains the bound at any specified positive power.
* The specified Hom incidence chart is nonempty.
* The second tensor has an optimal integral decomposition at its rational flattening bound.

At length $l$ the number of bad settings is $c_l$ and the number of geometric points in the chart at power $a$ is $c_l^a$. There is also a version with a known optimal decomposition at every power in which the chart has length $(1+2c_l)^a$ and is nonreduced exactly at lengths with a gain.

**Proof.** The first assertions follow from Theorem 1. For the last one adjoin a known assignment and thicken each accepting branch to the dual numbers, as in Corollary 2 of the incidence proof. Products multiply lengths. On the all-active component the product of the $a$ distinct infinitesimal variables is nonzero but the $(a+1)$st power of the nilradical vanishes. This also records the distinction when the numerical rank data are fixed.

For the pairs in [the delay theorem](Delay.md), the minus graph never changes status. The plus graph changes for the first time at a length between $cR/\delta$ and $CR/\delta$. In particular, the algebraic change $\delta$ controls the first appearance of bad settings, rank attainment and nonreduced charts in these explicit sequences. The observation length $l$, tensor power $a$ and number $n$ of statistical training gaps are independent indices.

For a finite list of lengths one can even read off the **number of lengths without gains** from one rank. Use the list of circuits as inputs to Theorem 3 of the rank proof with scalar padding $P\ge 8Am(S+m)$, where $m$ is the list size, $S$ the sum of the unpadded flattening ranks and $A$ the largest desired tensor power. At any $1\le a\le A$ divide the excess by $aP^{a-1}$ and round down. This counts failures, without counting the number of codes per successful length.

## 3. Two different questions about algorithms

**Corollary 3.** Fix the finite structural conditions, horizon $h$ and allowance $w$ in [the capacity decision problem](Capacity.md). For the sequence built from the plus graph, under its zero-or-unit promise, deciding whether a bad setting **ever** appears is equivalent to computing Shannon capacity uniformly. The same holds for eventual appearance in any of the other tests of Theorem 2, where appearance means occurrence at some positive index.

Indeed the zero case permits no gain. In the unit case $\Theta(J_+)\ge R+1$, so some power improves. Apply the capacity equivalence. At any one index the question is decidable by enumeration of subsets. This is a sequence of finite tests, with size growing with the index.

There is even a computable reduction of the **whole** strict-gain question to one integral tensor. For a coded pair $(J,R)$ the predicate
$$
 \exists l\ge1\quad \alpha(J^l)>R^l
$$
is computably enumerable by searching the positive integers. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) it has a fixed Diophantine representation in a natural-number code for the input and auxiliary unknowns. Replace each nonnegative unknown by a sum of four integer squares. Substitute the input code and use Theorem 6 of the rank proof. The resulting single binary tensor attains its flattening bound integrally exactly for a strict gain, though it always attains that bound over every field and locally. This argument gives a computable construction, with no useful size estimate claimed here.

For clarity, applying the **same** representation theorem to a universal halting predicate gives unconditional undecidability over integral factors. The reduction for graph gains goes from graph gains **to** the integral problem. The reverse implication would need a further theorem.

**A fixed geometric family with an arithmetic restriction.** Keep the input code as a variable in the Diophantine representation of the universal halting predicate. Apply the exact chart construction once to the resulting affine scheme, retaining the code coordinate. The complex chart then lies in one fixed Hom incidence of stable quotients on one fixed curve. For each natural number $e$, its fibre at code $e$ contains a point whose displayed affine coordinates are integers exactly when the encoded computation halts. Indeed the chosen chart retains the integral equations, all gate values at integers are integral, and the auxiliary variables represent natural witnesses by four squares. This statement concerns integer coordinates in a designated presentation. It does not assert an integral model for the curve, undecidability of complex nonemptiness or singularity of an ambient moduli space.


## 4. A small example with exact multiplicities

Take the five-cycle with $R=2$. At length one there is no three-word code. At length two a five-word code contains one point in each first-coordinate row. Indeed two consecutive rows together have at most two points since their second coordinates must form a code on the five-cycle without repetitions. Summing gives at most five points. Equality forces all consecutive row sums to be two and hence every row count to be one by oddness. The second coordinate must step by $+2$ or $-2$ modulo five. To close after five steps the signs must all agree. There are five starting points and two orientations.

Thus the length-two bank has **ten** bad settings, the ordinary incidence chart at power three has $10^3=1000$ points, and the version with an always supplied decomposition has length $21^3=9261$ and nilradical of index four. Already at the first length, giving a known optimal decomposition in the thickened version changes the numerical test, which is why the chart is specified.

## 5. A single tensor distinguishes three ranges of the first gain

There is a way to combine two consecutive scale tests in **one** binary tensor. Let $n_*$ be the first strictly improving length, or infinity when there is none. For a positive integer $l$ write $D_l$ for the circuit in Section 2. Concatenating with pure words preserves strict improvement, so $D_l$ accepts some input precisely when $n_*\le l$.

Apply the classical polynomial reduction from circuit satisfiability to [graph three-colorability](https://doi.org/10.1016/0304-3975(76)90059-1) to $D_{2l}$, and take the integral equations of $D_l$. Use **both** as the inputs of [Theorem 10 on binary tensors](Rank.md). If $b$ is the resulting flattening rank and $P$ its scalar padding, then simultaneously for every tensor power $a\ge1$ we obtain the following table.

| First improving length | Complex border rank | Integral rank |
|---|---|---|
| $n_*>2l$ | $>b^a$ | $>b^a$ |
| $l<n_*\le2l$ | $b^a$ | at least $b^a+\lceil aP^{a-1}/2\rceil$ |
| $n_*\le l$ | $b^a$ | $b^a$ |

The first row includes infinity. In the middle row every field and every local integer ring attains $b^a$ in ordinary rank. For fixed $\epsilon>0$ small, polynomial padding makes the middle discrepancy at least $(b^a)^{1-\epsilon}$ for every $a\ge\lceil4/\epsilon\rceil$. This follows directly from the three rows of that theorem, since integral circuit points and Boolean assignments coincide. The construction is polynomial in the explicit graph at length $2l$ for fixed $\epsilon$.

For a plus graph of the delay theorem with $n_*>1$, **exactly one** dyadic window $(l,2l]$, $l=1,2,4,\ldots$, gives the middle row. It occurs at $l\asymp R/\delta$. At this scale the short experiment has no bad sensor setting and the longer experiment has one. Equivalently the shorter Hom chart is empty while the longer one has a complex point. The minus graph stays in the first row forever. This locates the first gain by comparing the geometric and integral costs of the same binary array at each scale. It uses different arrays across scales and does not identify integral rank with ordinary rank over a field.

## 6. Three thresholds in the very same array

**Theorem 4.** For each $l$ there is one binary tensor $T_l$ with split flattening rank $b$ such that, for **every** $a\ge1$,
$$
 \begin{aligned}
 \underline R_{\mathbb C}(T_l^a)=b^a &\iff n_*\le4l,\\
 R_{\mathbb C}(T_l^a)=b^a &\iff n_*\le2l,\\
 R_{\mathbb Z}(T_l^a)=b^a &\iff n_*\le l .
 \end{aligned}
$$
Here the underline denotes border rank. In the two intermediate ranges the first failing ordinary rank, complex or integral respectively, exceeds $b^a$ by at least $\lceil aP^{a-1}/2\rceil$. In the range $l<n_*\le2l$ even ordinary ranks over **every field**, all local integer rings and finite congruence rings attain the bound. The base tensor has polynomial size in the graph at length $4l$ and the chosen unary padding $P$.

**Proof.** We give a more general construction with three independent Boolean circuits $D,E,F$. In the notation of [the rank proof](Rank.md), take the following factors.

* Let $H$ be the binary coloring tensor of Section 11 for the graph encoding $D$.
* Let $A$ be the unmodified binary circuit tensor of Sections 3–4 for $E$.
* Let $C$ be the integral tensor of Theorem 6 for the gate equations of $F$.

Use grouped products and put
$$
 B=C\otimes A\otimes H,\qquad T=I_P\oplus B,\qquad
 h=r(C)r(A)r(H),\qquad b=P+h,
$$
where $r$ denotes split third flattening rank. Products and sums preserve splitness here by products and sums of left inverses. All entries remain binary.

If $D$ fails, the slice space of $H$ has no nonzero complex simple matrix. The argument of Section 11.4 applies unchanged with the extra factor $A$. Every block involving $B$ excludes simple matrices by restriction to an $H$ slot. The remaining scalar lines admit no collision of simple basis elements in a limiting slice space. Thus even border rank exceeds the flattening bound in every power.

If $D$ succeeds, $H$ has a unimodular simple basis. The degeneration of $A$ and the rational optimal decomposition of $C$ give complex border equality in every power. If now $E$ fails, Lemma 2 of the rank proof forces positive complex defect in $B$. Lemma 7 over the field, as in Corollary 11, counts at least $aP^{a-1}$ obstructed summands of $T^a$, those with one $B$ factor and the rest scalar units. This proves the complex lower bound.

If both $D,E$ succeed, $H,A$ each have unimodular simple bases. For $A$ use a Boolean integral assignment and replace its exceptional slice by the normalized simple witness. Theorem 6 for $C$ therefore gives equality over all the indicated fields and local rings in every power. If $F$ fails, apply equation (10) of the rank proof with auxiliary tensor $A\otimes H$. It is nonzero with split slice lattice, so $B$ cannot attain its bound integrally. Apply Lemma 7 over the integers to the same one-factor summands. If all three succeed, tensoring and summing the integral decompositions proves equality throughout.

Thus the three equality tests compute success of $D$, of $D\land E$, and of $D\land E\land F$ respectively, where success of different circuits uses independent witnesses. Set $(D,E,F)=(D_{4l},D_{2l},D_l)$. Monotonicity collapses each conjunction to its last test. Taking $P=(2h)^L$ for any fixed integer $L\ge4/\epsilon$ gives the near-linear lower discrepancies at $a\ge\lceil4/\epsilon\rceil$ as before. This proves the theorem.

For the five-cycle and $l=1$ this array has minimal complex rank but strictly larger integral rank. For the path transfers the same test separates the two adjacent intermediate dyadic windows whenever $n_*>2$. Reading the three equalities in order is equivalent to reading nonemptiness of the three specified Hom charts, or existence of bad settings for the three corresponding training experiments. The charts are constructed from the individual circuits. They are not claimed to parametrize all decompositions of the combined tensor.

## 7. Carrying the incidence to a fixed surface

The Hom tests in this paper also have a surface model which does not require a stability conjecture for kernels. Fix $S=C\times\mathbb P^1$ and write $\pi:S\to C$. Pull back all the bundles from the incidence theorem. Use the polarization which is the sum of a fibre of each projection. For a stable bundle $E$ on $C$, the bundle $\pi^*E$ is stable. Indeed for a saturated subsheaf of smaller positive rank, restriction to a general copy of $C$ has strictly smaller slope than $E$ and restriction to a general vertical fibre has slope at most zero by triviality. Add the two inequalities. Conversely a destabilizing subbundle on $C$ pulls back to one on $S$.

In fact the fixed-determinant moduli space $SU_C(k,L)$ for degree one identifies with an open and closed union of components of the moduli of stable bundles on $S$ of determinant $\pi^*L$ and second Chern class zero. Here are the family details. Triviality on each vertical fibre is open in a family on $S$. On an individual fibre it is equivalent, by splitting on the projective line and degree zero, to vanishing of $H^0$ after twisting by $-1$. Semicontinuity gives a closed failure set over the product of $C$ and the parameter space. Its projection is closed by properness of $C$. On the open of triviality, cohomology and base change give a bundle by pushing down along $\pi$, and evaluation is an isomorphism by the fibre test. This construction commutes with base change, including on nonreduced bases, and inverts pullback. It preserves determinant up to base twist by restriction to a horizontal section. These natural inverse operations identify the corresponding open on moduli, using local universal families or equivalently descent from the stable moduli stacks. The open is also closed by projectivity of the curve moduli and separatedness of stable moduli.

Finally $\mathbf R\pi_*\mathcal O_S=\mathcal O_C$ by fibre cohomology. The projection formula identifies the relative Hom complexes for pulled-back families with the curve complexes. Hence the determinantal ideals, source restrictions and all the scheme structures in the incidence theorem are unchanged. The ambient spaces above are entire unions of components. The **specified Hom loci** lie inside them. This argument gives no assertion that arbitrary singular schemes are themselves whole components on this surface, or that the surface is simply connected.

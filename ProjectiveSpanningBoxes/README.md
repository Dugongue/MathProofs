# The exact density of spanning boxes in finite projective spaces

Fix a prime power $q$ and integers $m\ge1$ and $r_1,\ldots,r_m\ge1$. Let $X$ be the points of $\operatorname{PG}(k-1,q)$, and let $Y_i$ be finite matroids. A relation
$$
 W\subseteq X\times Y_1\times\cdots\times Y_m
$$
contains a successful box if it contains the product of a spanning point set of $X$ and sets of ranks at least $r_i$ in all the other parts. Write $S_y$ for the neighborhood in $X$ of the tuple $y=(y_1,\ldots,y_m)$.

**Theorem 1.** For every $\epsilon>0$ there is a finite $N=N(q,\epsilon,r_1,\ldots,r_m)$ such that if no successful box exists, the set
$$
 \{y: |S_y|>(1/q+\epsilon)|X|\}
$$
contains no product of independent sets of size $N$ in the respective matroids. The bound is independent of $k$ and all ground sizes.

**Theorem 2.** When the other parts are also projective point spaces over $\mathbb F_q$ with dimensions tending to infinity, the upper limiting density is at most $1/q$. For equal dimensions tending to infinity this bound is sharp even if success in **any** orientation is prohibited, with arbitrary fixed positive opposite targets. In this symmetric regime the sharp limiting forbidden cost divided by the product of the least spanning deletion sizes is
$$
 \left(\frac{q}{q-1}\right)^m.
$$

The one-opposite-part result of [spanning rectangles](../ProjectiveSpanningRectangles/README.md) uses short lists of exceptional hyperplanes. With several opposite parts, changing a single vertex changes a full slice of the box. A witness common to all its remaining tuples need no longer belong to a short list. We instead study mixed differences of the **linear forms defining the witnesses**. A maximal nonzero difference has to use at most one position in each part. In those directions, completing small occupied cubes to larger boxes forces a sharp inequality between a cube moment and its one-corner deletion.

## 1. Elementary product facts

We use uniform probability on finite sets unless specified otherwise. A box of shape $(u_1,\ldots,u_d)$ uses $u_i$ choices on part $i$ and all their products. The average product of a nonnegative function $f$ on a box of independent draws, allowing repetitions, is at least
$$
 (\mathbb E f)^{\prod_i u_i}.
$$
Indeed duplicate each coordinate in turn, conditioning on all other entries and applying Jensen to the corresponding power. In particular a set of density bounded away from zero contains a box of any prescribed fixed shape with distinct entries in each part once all part sizes are sufficiently large. The probability of a collision tends to zero. We will use this also on ordered sets of labels, where distinct entries can subsequently be sorted.

We use the finite product version of Ramsey's theorem. For a fixed finite list of shapes and finite color counts, sufficiently large ordered parts contain subsets of any prescribed fixed size on which, for each shape separately, the coloring of products of subsets of those sizes is constant. For one shape this follows by induction on the number of parts. Choose enough labels in all but the last part to carry out the induction. On the last part use the ordinary finite Ramsey theorem with the whole vector of colors indexed by choices on the reserved labels. After this selection the color depends only on choices in the first parts and induction applies. Handle a finite list by successive selections with starting sizes chosen backwards.

We also use the following elementary form of repeated Cauchy–Schwarz. Let $z=(z_1,\ldots,z_s)$ be independent variables, let $w$ be independent extra parameters and let $|g_i(w,z_{-i})|\le1$. For a complex function $f$ of $w,z$ we have
$$
 \left|\mathbb E f(w,z)\prod_i g_i(w,z_{-i})\right|^{2^s}
 \le \mathbb E_{w,z^0,z^1}
 \prod_{\omega\in\{0,1\}^s}\mathcal C^{|\omega|}
 f(w,z^\omega). \tag{1}
$$
Here $\mathcal C$ is conjugation and $z^\omega$ chooses coordinate $\omega_i$ from two independent draws in each part. Apply Cauchy–Schwarz over $w$ and the variables other than $z_i$, discarding the bounded factor missing $z_i$ and duplicating $z_i$ in the remaining terms. Repeat for each variable. Multiple factors missing the same variable can first be grouped.

For a fixed nonnegative function $f(z)$ put $B(f)=\mathbb E\prod_\omega f(z^\omega)$ and let $B^-(f)$ omit just the all-zero corner. We have
$$
 B^-(f)\le B(f)^{1-2^{-s}}. \tag{2}
$$
In fact the mixed box average with nonnegative entries $f_\omega$ is bounded by $\prod_\omega B(f_\omega)^{1/2^s}$. Condition on the coordinates other than one part and apply Cauchy–Schwarz to the two conditional face averages. Each square repeats that face in both positions. Iterating across parts leaves one repeated function per term, proving the assertion. Use the constant one at the deleted corner for (2).

## 2. A completion observation

Let $V_1,\ldots,V_m$ be ordered sets of equal size $n$ and $E\subseteq\prod_i V_i$ arbitrary. Fix a nonempty set $I$ of parts and for each $i\in I$ a position $a_i\in\{1,\ldots,r_i\}$. Draw two distinct labels on each part in $I$ and a single label on every other part. On $I$ write the smaller and larger labels as a pair. This is a small cube with the other coordinates fixed.

**Lemma 3.** Apart from a proportion $o(1)$ of all draws, uniformly over $E$, every such cube contained in $E$ admits a completion as follows. Add $a_i-1$ labels below the pair and $r_i-a_i$ above it on each part $i\in I$. In each other part enlarge the single label to an $r_i$-set. The entire enlarged product is in $E$.

*Proof.* Suppose the bad draws have positive density along a sequence. Regard them as a subset of the product with two separate copies of the coordinate set on each $i\in I$, always writing the smaller entry first. Its density in this product stays bounded away from zero. By the product fact in Section 1, this bad set contains a product of large constant-size subsets, say of size $2+\max_i r_i$ in each slot. Every element of a lower slot set is smaller than every element of the corresponding upper slot set.

The product in the original $m$ parts, taking the union of the two slot sets on each doubled part, lies in $E$. Indeed each tuple in that product is a corner of some bad draw in the selected product. Now choose a bad draw using the largest lower label and smallest upper label in each doubled part. The remaining labels supply all the requested additions inside $E$, a contradiction. $\square$

The estimate is still valid for independent draws with replacement if coincidences are counted as exceptions, since the collision probability is $O_m(1/n)$.


## 3. Homogeneous grids of witnesses

Suppose Theorem 1 is false for a fixed $\epsilon>0$. Work along a sequence with arbitrarily large independent grids consisting entirely of tuples of the indicated high degree. We may use uniform vectors $x\in\mathbb F_q^k$ in place of projective points by putting the zero vector in every neighborhood and taking all nonzero representatives of every point. This only increases densities and preserves containment in each linear hyperplane. Write $W(x,y)$ for the resulting indicator and $\rho=1/q$.

For every product of $r_i$ distinct labels chosen from the grid, the intersection of its neighborhoods in the vector space is contained in a hyperplane. Otherwise its projective points span and the opposite sets are independent of the prescribed sizes. Choose a nonzero linear functional $v$ vanishing on this intersection for each such product. Its scalar normalization is arbitrary but fixed.

Order each part. Regard $v$ as a function of the slots
$$
 \mathcal P=\{(i,a):1\le i\le m,\ 1\le a\le r_i\},
$$
whose arguments in each part must be strictly increasing. For $S\subseteq\mathcal P$, provide each slot in $S$ two alternatives, in increasing order, and every other slot one. Within a part all the entries of each slot precede all those of the next slot. Define
$$
 \Delta_S v=\sum_{\omega\in\{0,1\}^{S}}(-1)^{|\omega|} v(\text{choices }\omega)
$$
in the space of linear functionals. The empty difference is $v$ itself.

Apply product Ramsey selection from Section 1 to obtain ordered parts of equal size $n\to\infty$ on which each of the following colorings is constant.

- For each $S$, record whether $\Delta_S v$ is zero. This uses the shape with $r_i$ plus the number of doubled slots in part $i$, in the indicated order.
- For the original shape $(r_1,\ldots,r_m)$ record the measure of the full neighborhood intersection to within a fixed interval of length $\beta=\rho^{\prod r_i}/4$, by a partition of $[0,1]$ into such intervals or shorter ones.

These choices use only finitely many colors and shapes. Throughout the selected parts every original box has intersection measure at least $\beta$ for large $n$. Indeed the average over independent label draws of the measure is at least $(\rho+\epsilon)^{\prod r_i}$ by Section 1 applied for each $x$ and then Jensen in $x$. Collisions contribute $o(1)$, and the measures on distinct boxes differ by at most $\beta$.

Choose an inclusion-maximal $S$ for which $\Delta_S v$ is nonzero throughout. It exists since $v$ is never zero. Pass to a subsequence with the same $S$.

If $S$ is empty, changing any one slot without disturbing order leaves $v$ unchanged. All increasing tuples in a part are connected by such moves, by lowering the entries successively to the first possible values. Thus a single hyperplane witnesses every box. Outside it, each $x$ gives a relation on the label parts containing no box of the specified shape. Its density is $o(1)$ uniformly by Section 1. This bounds the mean density by $\rho+o(1)$, a contradiction.

## 4. A maximal difference uses at most one slot per part

Suppose $S$ contains two slots of one part. Divide each ordered part into $r_i$ consecutive disjoint intervals of nearly equal sizes and draw one label independently from the corresponding interval at each slot. Denote the full assignment by $u$. For a fixed nontrivial additive character $\chi$ of $\mathbb F_q$ we have
$$
 \mathbb E_{x,u}\chi(v(u)(x))\prod_{y\in\text{box}(u)} W(x,y)
 =\mathbb E_{x,u}\prod_{y\in\text{box}(u)} W(x,y)\ge\beta. \tag{3}
$$
This follows from the defining hyperplane containment. Every factor in the product uses just one slot from each part and hence misses some slot of $S$.

Apply (1) with variables the slots of $S$ and parameters $x$ and all remaining slots. The bound for the $2^{|S|}$-th power of the absolute value in (3) is the mean of
$$
 \chi\bigl((\Delta_S v)(x)\bigr)
$$
on independent alternatives for those slots. With probability $1-o(1)$ there are no coincidences, and sorting alternatives only changes the sign of the difference. The resulting functional is nonzero by homogeneity. Its character averages to zero over $x$, because a nonzero linear functional is onto. Thus the bound tends to zero, contradicting (3).

We conclude that $S=\{(i,a_i):i\in I\}$ with $I$ nonempty and with one slot in each of these parts.

## 5. Moving the undoubled slots

In every part take a middle interval $V_i$ of equal size tending to infinity, reserving at least $\max_j r_j$ labels on either side. For $i\in I$ let the chosen slot vary over $V_i$ and fill the slots to its left and right from the reserved labels in order. Fill all slots in the other parts by arbitrary fixed increasing labels. This defines a function
$$
 g: \prod_{i\in I}V_i\longrightarrow (\mathbb F_q^k)^*
$$
by evaluating $v$ on these assignments.

For two distinct alternatives in each of these variable slots, their mixed difference of $g$ is nonzero. Moreover it is the same difference as that of $v$ with **any** compatible choice of all other labels. Indeed replacing one other label while keeping order changes the difference by a signed difference on a strict superset of $S$, which vanishes by maximality. With the pairs fixed, the permitted fillings in each segment between reserved slots are connected by single-entry changes, again by successive lowering. This proves independence of the filling. The argument also works when the two alternatives are presented in reverse order, with the same common sign change.

For each vector $x$ and each tuple $y$ of the coordinates outside $I$ in the middle intervals, put
$$
 f_{x,y}(z)=W(x,(z,y)),\qquad z\in\prod_{i\in I}V_i ,
$$
using the indicated coordinates in their original parts. Take two independent draws $z^0,z^1$ and write
$$
 D(z^0,z^1)=\sum_{\omega\in\{0,1\}^I}(-1)^{|\omega|}g(z^\omega).
$$
Apart from an event of probability $o(1)$, uniform in the ambient vector dimension, we have the implication
$$
 \prod_{\omega} f_{x,y}(z^\omega)=1\quad\Longrightarrow\quad D(z^0,z^1)(x)=0. \tag{4}
$$
Indeed fix $x$ and use Lemma 3 on its relation in the middle intervals. For an occupied cube admitting a completion, the added labels fill the other slots of a common grid. In each part outside $I$ use the entire enlarged list containing the original label from $y$. For each choice of one alternative per doubled slot the resulting original box is occupied by $x$, so its linear form vanishes at $x$. Take their signed sum and use independence of the other labels. The completion error tends uniformly to zero after averaging over $y,z^0,z^1$, hence also over $x$.


## 6. The one-corner estimate

Set $s=|I|$ and $B=\mathbb E_{x,y} B(f_{x,y})$. By (4) and nonnegativity,
$$
 B\le\mathbb E\,
 1_{\{D(z^0,z^1)(x)=0\}}\prod_{\omega\ne0} f_{x,y}(z^\omega)+o(1).
$$
Expand the indicator as the average of all $q$ additive characters evaluated on $D(z^0,z^1)(x)$. We claim that every nontrivial character contributes $o(1)$ to this expectation.

Indeed its factor at the zero corner is $\chi(g(z^0)(x))$. Every other character factor and every occupancy factor in the product misses some coordinate of $z^0$. Apply (1) in $z^0$, with $x,y,z^1$ as parameters. The resulting bound on the $2^s$-th power is the average of the character on the mixed difference of $g$ evaluated at $x$, using fresh pairs of independent draws. As before this is at most the collision probability, since every difference with distinct alternatives is nonzero and averages to zero over $x$. This proves the claim, including in characteristic two.

Only the trivial character remains. By (2) and concavity,
$$
 B\le \rho\,\mathbb E_{x,y} B^-(f_{x,y})+o(1)
 \le \rho\,B^{1-2^{-s}}+o(1).
$$
On the other hand Section 1 and Jensen give
$$
 B\ge (\mathbb E_{x,y,z} f_{x,y}(z))^{2^s}
 \ge(\rho+\epsilon)^{2^s}.
$$
These inequalities contradict each other for large $n$. This proves Theorem 1. $\square$

## 7. Density, sharpness and deletion normalization

Suppose the opposite parts carry probability measures for which the maximum measure of any set of rank at most $h$ tends to zero for every fixed $h$. This includes uniform measures on projective point spaces of growing dimension. A fixed number $N$ of independent draws from one part is matroid independent with probability $1-o(1)$, by avoiding the closure of all previous draws at each step. If the heavy tuples of Theorem 1 had density bounded below by $\alpha>0$ along a subsequence, the product moment bound of Section 1 would give a full heavy grid on $N$ draws per part with probability at least $\alpha^{N^m}$. With positive probability all the parts would also be independent. This contradicts Theorem 1. Thus for each $\epsilon>0$ the heavy tuples have vanishing density. The asserted upper bound follows. At equality the normalized neighborhood sizes also converge in mean absolute deviation to $1/q$, by the positive-part bound and convergence of the mean.

For the matching construction identify every vector space with $K=\mathbb F_{q^k}$ over $\mathbb F_q$. Choose any nonzero $\mathbb F_q$-linear functional $\lambda$ on $K$. Put a tuple of projective points in the relation exactly when
$$
 \lambda(x_0 x_1\cdots x_m)=0
$$
for representatives of the points. The zero test is independent of the representatives. In every orientation and at every fixed opposite tuple the neighborhood is a hyperplane, since multiplication by a product of nonzero elements is a linear bijection. Consequently no successful box exists even with opposite targets all one. The density is
$$
 h_k=\frac{q^{k-1}-1}{q^k-1}\longrightarrow 1/q.
$$
The smallest deletion preventing spanning has size $(1-h_k)$ times the point count on each side. Dividing the forbidden fraction by $(1-h_k)^{m+1}$ proves the sharp ratio in Theorem 2. $\square$

The proof gives no dimension-uniform rate for growing target ranks. The grid sizes in the Ramsey selection depend on the fixed targets, and the one-corner argument uses the exact orthogonality of nontrivial characters under uniform vector sampling.

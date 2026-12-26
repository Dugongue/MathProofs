# Sharp growth of partial joins near a projection minimum

Let $\mathcal F$ be a family of $k$-subsets of $[d]$, $1\le k<d$, with positive weights satisfying the exact fractional cover condition
$$
 \sum_{S\ni i} w_S=1\quad(i\in[d]).
$$
Write $w=\sum_S w_S=d/k$. For a nonempty finite set of tuples $E$ write $E_S$ for its projection onto $S$ and put
$$
 t=|E|^{1/d},\qquad g=\sum_{S\in\mathcal F}w_S |E_S|-wt^k.
$$
The excess $g$ is nonnegative by the uniform cover inequality. Choose any subfamily $\mathcal G\subseteq\mathcal F$ covering $[d]$, without a fractional regularity requirement on $\mathcal G$. We ask how many tuples outside $E$ satisfy just these projected constraints:
$$
 J=\{x:x_S\in E_S\text{ for all }S\in\mathcal G\}\setminus E.
$$

**Theorem 1.** For each rational $0\le\alpha<k$, a finite list of linear programs given below determines an exponent $\Lambda(\alpha)$ such that

- $g\le A t^\alpha$ implies $|J|\le C_A t^{\Lambda(\alpha)}$ for $t$ sufficiently large,
- there are examples with $t\to\infty$, $g=\Theta(t^\alpha)$ and $|J|=\Theta(t^{\Lambda(\alpha)})$.

The implied constants may depend on the fixed cover, weights, subfamily and exponent. The upper bound holds also for real $\alpha$ in this range. The examples show how a nearly minimal full collection of projections can coexist with a large number of missing tuples in a partial join. In particular all projections must arise from a single common relation in the sharpness assertion.

The method combines entropy stability with the coordinate capacity bounds of [Atserias, Grohe and Marx on relational joins](https://arxiv.org/abs/1711.03860). For stability of uniform covers in symmetric difference see [Ellis, Friedgut, Kindler and Yehudayoff](https://arxiv.org/abs/1510.00258). Here the essential additional estimate counts atypical **projection entries**. It generalizes the two-shadow argument of [intersections of coordinate shadows](../CoordinateShadowIntersections/README.md). We give all proofs.

## 1. The programs

Merge coordinates that occur in exactly the same members of $\mathcal F$ into a single block, taking the tuple of their labels as its label. Use $I$ for the resulting index set and still write $S$ for its corresponding set of blocks. All projections, tuple counts and joins are unchanged. The parameters $d,k,w$ retain their original values. For each pair of different blocks $i,j$ there is a member containing $i$ but not $j$, since their distinct incidence lists have the same total positive weight.

For every nonempty $R\subseteq I$ let $\lambda_R(\alpha)$ be the maximum of $\sum_i x_i$ over the following constraints in the two vectors $c,x$:
$$
 \begin{aligned}
 &c_i\ge0,\qquad \sum_{i\in S} c_i=k &&(S\in\mathcal F),\\
 &x_i\ge0,\qquad x_i\le c_i &&(i\notin R),\\
 &\sum_{i\in S}x_i\le\alpha &&(S\in\mathcal G,\ S\cap R\ne\varnothing).
 \end{aligned}
$$
Here $x_i\ge0$ applies to every block, including $R$. The first equations imply $\sum_i c_i=d$ by the weighted cover. They are feasible by choosing block sizes for $c_i$. The feasible set is bounded since $\mathcal G$ covers every block. Define
$$
 \Lambda(\alpha)=\max\left(d-k+\alpha,\ \max_{\varnothing\ne R\subseteq I}\lambda_R(\alpha)\right).
$$

The $c_i$ allow the main part of the set to have unequal side lengths even when all projections have nearly the same size. The $x_i$ measure the possible number of choices in a family of missing tuples. The set $R$ records which of their coordinates are atypical. A constraint in $\mathcal G$ meeting $R$ can use only $O(g)$ entries of its projection. This is what gives $\alpha$ in the final inequalities.

## 2. Entropy estimates

Take $X$ uniform on $E$ in the block coordinates and let $P$ be its law. Put $P_S$ for the projected law and $U_S$ for uniform probability on $E_S$. Write $P_i$ for individual marginals, $Q=\prod_{i\in I}P_i$ for their product and $Q_S$ for its restrictions. Entropy and relative entropy use natural logarithms. Constants below may depend on the fixed cover and weights.

Put $\epsilon=g/t^k$ and
$$
 \Delta=\sum_S w_S\mathcal H(X_S)-\mathcal H(X).
$$
For every ordering of the blocks the chain rule gives
$$
 \Delta=\sum_{i}\sum_{S\ni i} w_S
 \bigl(\mathcal H(X_i\mid X_{S\cap B_i})-\mathcal H(X_i\mid X_{B_i})\bigr)\ge0,
$$
where $B_i$ is the set of predecessors of $i$. Thus $\prod_S |E_S|^{w_S}\ge |E|$ and weighted arithmetic-geometric mean gives $g\ge0$. Moreover
$$
 \Delta+\sum_S w_S D(P_S\|U_S)
 =\sum_S w_S\log|E_S|-\log |E|
 \le w\log(1+\epsilon/w)\le\epsilon .
$$
In particular $D(P_S\|U_S)=O(\epsilon)$ for every $S$. For $\epsilon\le1$ the projection sizes are all between positive constant multiples of $t^k$. The upper estimates follow directly from the weighted sum and the lower ones from the product bound and the other upper estimates.

We also have $D(P\|Q)=O(\epsilon)$. Indeed fix $i$ and any subset $B$ of other blocks. The displayed chain expression using an ordering with predecessors $B$ bounds
$$
 \mathcal H(X_i\mid X_{S\cap B})-\mathcal H(X_i\mid X_B)\le\Delta/w_S
$$
for every $S$ containing $i$. Intersect $B$ successively with all these $S$. The final intersection is empty by separation. Telescoping gives $\mathcal H(X_i)-\mathcal H(X_i\mid X_B)=O(\epsilon)$. Summing along one ordering proves the assertion. Consequently $D(P_S\|Q_S)=O(\epsilon)$ by the chain rule for relative entropy, and
$$
 Q(E^c)\le D(P\|Q)=O(\epsilon)
$$
by applying Jensen to $\log(Q/P)$ on $E$.


## 3. Typical coordinate scales and rare shadow entries

We use a simple probability observation. If $D(P'\|Q')\le\zeta$ on a finite space, then outside a set of mass $O(\zeta)$ under both laws the pointwise ratio of the two probabilities lies between $1/2$ and $2$. Indeed
$$
 \sum_x(\sqrt{P'(x)}-\sqrt{Q'(x)})^2\le D(P'\|Q')
$$
by $-\log u\ge 1-u$ applied to $\sqrt{Q'/P'}$ and summation. Off the indicated ratio range each summand bounds a constant times the larger probability. In particular an event of probability $O(\zeta)$ under one law has probability $O(\zeta)$ under the other.

For each $S$ compare $Q_S$ and $U_S$ through $P_S$ by this observation. On a set of $Q_S$-measure $1-O(\epsilon)$ we have
$$
 \prod_{i\in S} P_i(X_i)\asymp t^{-k}, \tag{1}
$$
meaning upper and lower bounds by fixed positive multiples. Here the variables are drawn independently according to their marginals. For each $i$ choose a member containing it and condition on a choice of all other variables in that member for which the conditional success probability in (1) is at least $1-O(\epsilon)$. Such a choice exists by averaging. Independence gives an interval of probabilities of bounded multiplicative width containing $P_i(X_i)$ with probability $1-O(\epsilon)$. Choose one attained positive probability in that interval and write it as $1/n_i$, so $n_i\ge1$.

Call labels whose probabilities lie in that interval ordinary, the others rare. We have

1. each block has $O(n_i)$ ordinary labels, each of probability comparable to $1/n_i$,
2. for each $S$, $\prod_{i\in S}n_i\asymp t^k$, and $\prod_i n_i\asymp t^d$,
3. in each $E_S$, at most $O(g)$ entries contain any rare label.

Indeed the first property follows from total mass. For the second choose a simultaneous realization of (1) with ordinary labels, possible for sufficiently small $\epsilon$ by a union bound. Then use the weighted cover identity. For the third the event that a projection contains a rare label has probability $O(\epsilon)$ under $P_S$ by its marginals, and therefore under $U_S$. Multiply by $|E_S|=O(t^k)$. These estimates hold also at $\epsilon=0$ with zero exceptional mass.

## 4. Bounding the partial join

Among tuples made entirely of ordinary labels each missing tuple has product probability at least a constant times $t^{-d}$. Therefore the number of such missing tuples is $O(\epsilon t^d)=O(g t^{d-k})$. This gives the first exponent in $\Lambda$.

For a nonempty $R$ let $J_R$ be tuples in $J$ with exactly these coordinates rare. Ignore an empty class and let $Y$ be uniform on $J_R$. Fix any ordering of the blocks. Define
$$
 c_i=\frac{\log n_i}{\log t},\qquad
 x_i=\frac{\mathcal H(Y_i\mid Y_{B_i})}{\log t}.
$$
Then $\sum_i x_i=\log |J_R|/\log t$. The first equations of the program hold within $O(1/\log t)$ by property 2. For $i\notin R$ we have $x_i\le c_i+O(1/\log t)$ by property 1. For $S\in\mathcal G$ meeting $R$, the chain rule, conditioning and property 3 give
$$
 \sum_{i\in S}x_i
 \le\frac{\mathcal H(Y_S)}{\log t}
 \le\frac{\log(C g)}{\log t}
 \le\alpha+O_A(1/\log t).
$$
If $g=0$ no such nonempty class exists. Both vectors are nonnegative. By linear programming duality the objective is at most $\lambda_R(\alpha)+O_A(1/\log t)$. More explicitly, use any optimal dual multipliers for the fixed unperturbed program, writing equations as pairs of inequalities. Their fixed combination bounds the perturbed objective and increases the right side by at most the stated amount. Exponentiating and summing over the finitely many classes proves the upper bound.

## 5. Constructions realizing every exponent used in the maximum

For the first exponent, start with a box of side $n$ in all original $d$ coordinates. Remove $\lfloor n^{d-k+\alpha}\rfloor$ tuples from the product of the first halves of the sides. For large $n$ these fit because $\alpha<k$. Every prescribed projection remains full since a coordinate outside it can be chosen in the second half. All removed tuples belong to the partial join. The new $t$ is asymptotic to $n$ and $g=\Theta(n^\alpha)$ by the mean value theorem applied to the volume to the power $k/d$.

Now fix nonempty $R$ and a rational optimal solution $(c,x)$ of its program. Such a solution exists for rational $\alpha$. Take integers $n$ tending to infinity through powers with a common exponent clearing all denominators, including that of $\alpha$. In the merged coordinates start with a main box of side sizes $n^{c_i}$. It has size $n^d$ and each prescribed projection has size $n^k$. To realize any block alphabet in the original coordinates, let just one constituent coordinate carry the labels and keep the others constant. This preserves the required projections and counts.

Prepare a target box of side sizes $n^{x_i}$. In each block outside $R$ take a subset of the main labels. In each block in $R$ take entirely new labels. The target is disjoint from the main box. For each $S\in\mathcal G$ meeting $R$, adjoin one tuple per target projection entry on $S$, filling all other blocks with auxiliary labels outside the target. Every such $S$ omits some block. Thus no added tuple belongs to the target, and at most $n^\alpha$ tuples were needed for this $S$. For members of $\mathcal G$ disjoint from $R$ the main box already supplies the required entries.

Finally adjoin $n^\alpha$ tuples with fresh labels everywhere, distinct in every block across these tuples. They increase each prescribed projection by at least $n^\alpha$. The total size is $n^d+O(n^\alpha)$, so $t\sim n$ and
$$
 t^k-n^k=O(n^{\alpha+k-d})=o(n^\alpha).
$$
All prescribed projection sizes lie between $n^k+n^\alpha$ and $n^k+O(n^\alpha)$. Hence $g=\Theta(t^\alpha)$ and the entire target box of size $n^{\lambda_R(\alpha)}$ lies in $J$. Choosing the largest exponent finishes the proof of Theorem 1. $\square$


## 6. Two examples

For all $(d-1)$-coordinate shadows with $\mathcal G$ any two distinct ones, the equations force $c_i=1$. If just one chosen shadow meets $R$, the omitted coordinate costs at most one and the rest cost at most $\alpha$. If both meet $R$ the sum is at most $2\alpha$, attained by putting $\alpha$ on each of their two distinct omitted coordinates and zero elsewhere, taking $R$ to be all coordinates. Thus the exponent is $\max(1+\alpha,2\alpha)$, consistent with the two terms in the pair bound.

For all two-coordinate shadows on four labels take uniform weights $1/3$ and let $\mathcal G$ be the three edges of a star. Again $c_i=1$. If the center belongs to $R$, adding the three edge constraints bounds the objective by $3\alpha$, attained for $R$ all coordinates by giving zero to the center and $\alpha$ to each leaf. If only $j$ leaves form $R$, the bound is $j\alpha+3-j$ by adding their constraints and the other leaf bounds. Consequently
$$
 \Lambda(\alpha)=\max(2+\alpha,3\alpha).
$$
In particular for $4/3<\alpha<2$ a set of size $t^4$ with vanishing relative excess in its full pair projections can generate more than its own order of magnitude in spurious tuples from the three specified pairs alone.

# Recovering branches from indistinguishable marks

Let a finite tree have positive integer vertex weights and $k\ge3$ distinct vertices bearing an identical mark. Sum over all subsets of the tree edges, retaining isolated vertices, with one variable $y_{r,j}$ for each component of total weight $r$ containing $j$ marks. Denote this polynomial by $U$. A mark can be placed on an internal vertex.

Assume that every edge has a side with at most one mark. This is visible in the terms of $U$ with two factors. Orient each edge towards the side with more marks. A vertex has at most one outgoing edge, since two disjoint sides cannot both contain at least $k-1$ marks. There are $|V|-1$ edges in total, so the orientation has a unique sink $c$. Equivalently each component at $c$ contains at most one mark. Call the components with a mark the **arms**, rooted at their neighbors of $c$. The center together with the unmarked components forms the **central tree**, rooted at $c$. If $c$ itself is marked, add an empty arm to the list. There are now $k$ arms.

**Reconstruction theorem.** Any condition below suffices for $U$ to determine the marked weighted tree up to isomorphism among all such trees, with no extra promise on the rival.

1. The maximum arm weight occurs at most $k-3$ times.
2. Weights are all one, $k\ge5$, and at least one maximum arm has the following form. On the path from its root to its mark, each vertex has at most one neighbor off that path within the arm, and every such neighbor is a leaf.
3. At least six distinct ordered lists of weights, as defined in Section 4, occur among the arms, with arbitrary repetitions. This permits arbitrary positive weights, arbitrary branches, and a tie among all maximum arms.

The second condition permits all arms to tie for maximum weight and requires that form on only one of them. The other arms and the unmarked components at $c$ may have arbitrary branching. Sections 3–5 give stronger versions. Section 6 applies the result to ordinary chromatic symmetric functions, including trees with two highly repeated leaf counts.

## 1. The forest layers

Write $w$ for weight, summed over the vertices of a subtree when applied to one. Write $x_r=y_{r,0}$ and $T_r=y_{r,1}$. Use $s$ to record the weight of the component at $c$, so this component contributes $s^r$ in place of a component variable. Count the forests of the central tree in this convention, ignoring the possible mark at $c$, to obtain $C(s)$. In particular $s^{w(c)}$ divides $C$.

For a nonempty arm $i$ of weight $q_i$, vary the retained edges freely, including the attachment edge to $c$. The portion attached to $c$ contributes $s$ raised to its weight, including $s^0$ for a cut attachment edge. Count every other component by its usual variable. Let $A_i$ be the sum when the mark is attached to $c$, and $B_i$ the sum when the mark is detached. Thus $A_i$ lies in $\mathbb Q[x,s]$ and $B_i$ is a linear form in the $T_r$ over that ring. Positivity of vertex weights gives

$$
 A_i \text{ monic of degree } q_i \text{ in }s,\qquad
 \deg_s B_i\le q_i-1,\qquad [T_{q_i}] B_i=1.
$$

The last coefficient counts the whole arm detached intact. No greater $T$ index occurs. For an empty arm set $q_i=0$, $A_i=1$, $B_i=0$.

Define
$$
 W=C\prod_i A_i,\qquad g_i=B_i/A_i.
$$
Work over the field $F=\mathbb Q(x,s)$, with $g_i$ linear forms in $T$ over $F$. All lists of variables can be truncated at the total tree weight.

For $0\le j\le k-2$ take the terms with a component containing $k-j$ marks and $j$ further components each containing one mark. The first of these components must contain $c$. Replacing its variable by $s$ raised to its weight gives precisely
$$
 W e_j(g_1,\dots,g_k).
$$
Indeed the choice of the detached marks specifies which $B_i$ enter the product. In particular $W$ is known. Newton's identities give all power sums $P_\ell=\sum_i g_i^\ell$ for $1\le\ell\le k-2$.

Define $L_x$ and $L_T$ on polynomials divisible by $s$ by sending $s^r$ to $x_r$ and $T_r$, respectively, linearly over $\mathbb Q[x,T]$. The remaining layer, with all marks in separate components, is
$$
 L_x(W e_k)+L_T(W e_{k-1}). \tag{1}
$$
The two alternatives correspond to zero or one mark in the component at $c$. Both arguments of these linear maps are polynomials divisible by $s$, by the product expressions. This also covers the case of a marked center.

Write $q=\max_i q_i$. The highest $T$ index in $P_1$ is $q$, because
$$
 [T_q]P_1=\sum_{i:q_i=q} \frac1{A_i}.
$$
In the expansion at $s=\infty$, the coefficient of $s^{-q}$ on the right is the multiplicity $m$ of the maximum, by monicity. Thus $q$ and $m$ agree for any two candidates.

## 2. The singleton layer completes a shared arm

**Lemma.** Suppose two candidates with the same $U$ have a common nonzero form $g$ of arm weight $u$. If $u+\min(w(c),w(c'))>q$, they are isomorphic. In particular one shared maximum arm suffices for every $k\ge3$.

A nonzero $g_i$ reveals $q_i$ from its highest $T$ index and $A_i$ by inverting that coefficient. Hence it reveals $B_i$ as well. Index the common form first, and call its denominator $A$. The elementary functions on the remaining $k-1$ forms agree through degree $k-2$, by division of generating polynomials by $1+g t$ as formal series in $t$. Put
$$
 D=W\left(\prod_{i=2}^k g_i-\prod_{i=2}^k g_i'\right).
$$
This is a polynomial divisible by $s^{\min(w(c),w(c'))}A$ since each of its two terms is a product of the central factor, $A$, and the remaining numerators. Equation (1) implies
$$
 0=L_x(gD)+L_T(D).
$$
Neither $D$ nor the polynomial $gD$ uses $T_r$ with $r>q$. Thus the coefficient of such a $T_r$ in this equality is exactly $[s^r]D$. Consequently $\deg_s D\le q$ if $D\ne 0$. The divisor just exhibited has larger degree, forcing $D=0$. All elementary functions of the remaining forms now agree. Factoring the monic polynomial with those roots recovers the multiset, including zeros since its degree is known.

Here are details that turn equality of forms into tree isomorphism. For a rooted tree $H$ let $R_H$ be its forest polynomial omitting the variable for the root component. The sum of weights and the number of marks of $H$ are recorded separately. For a nonempty arm, $[s^0]B_i$ counts precisely the forests with cut attachment. Therefore
$$
 R_i=\left.(A_i+B_i-[s^0]B_i)\right|_{s=1}.
$$
For any rooted tree $H$ with child subtrees $J$,
$$
 R_H=\prod_J (R_J+U_J).
$$
The factor for $J$ is monic linear in $y_{w(J),\,\#\mathrm{marks}(J)}$, with every other variable having strictly smaller weight index. This makes it irreducible in the polynomial ring, and its normalization is fixed by that leading variable. Unique factorization recovers the child factors and the weight and mark count of each child subtree. Giving $y_{r,j}$ degree $r$, the terms in a factor of degree below $w(J)$ are precisely $R_J$, because the omitted root component has positive weight. Inducting recovers every child subtree, and subtraction of child totals identifies the weight and mark status of the root. This also proves the base case of a single vertex.

Finally the central tree with the center mark ignored has $R=C(1)$, where $C=W/\prod_i A_i$. Its total weight follows by subtraction. The zero form, if present, marks its root. Attaching the recovered arms finishes the proof.

## 3. Separating repeated maxima

Suppose $m\le k-2$. Write $b_i=[T_q]g_i$, which is $1/A_i$ on maximum arms and zero elsewhere. The known coefficients $[T_q^\ell]P_\ell$ for $\ell=1,\dots,m$ give all $m$ nonzero values $b_i$ with multiplicity, by Newton's identities. Let $a$ be the number of distinct nonzero values and let $t$ be the least multiplicity among them.

**Criterion.** If $a+t\le k-2$, reconstruction holds.

For $1\le h\le t$ and $1\le r\le a$, replace $T_q$ by $T_q+v$ in $P_{r+h}$, keeping the other variables fixed. Divide the coefficient of $v^r$ by $\binom{r+h}{r}$ to get
$$
 \sum_{b\ne0} b^r\sum_{i:b_i=b}g_i^h.
$$
The outer sum is over distinct values. Its coefficient matrix is invertible, being a Vandermonde matrix times a nonsingular diagonal matrix. For a class of size $t$ this recovers its first $t$ power sums, hence the multiset of its forms. The lemma applies to any of them. In particular $m\le k-3$ suffices since $a+t\le m+1$.

## 4. The full multiset of path data

For each arm, list its path vertices from the neighbor of $c$ to the mark. Delete the path edges in the arm. Each resulting piece contains one path vertex. Write its total weight at that vertex. The set $S_i$ of nonempty suffix sums of this ordered list determines the list by successive differences in increasing order, followed by reversal. An empty arm gives the empty set.

**Theorem.** If $k\ge5$, the polynomial $U$ determines the multiset of all $k$ such ordered lists, with no restriction on the number or shapes of the maximum arms.

Set $x_r=0$ for all $r$ in the forms. This is legitimate since $A_i$ becomes $s^{q_i}$. For $B_i$ every detached component must contain the single mark of the arm. Thus there is exactly one cut, along the path from $c$ to the mark, including the attachment edge. This gives
$$
 \left.g_i\right|_{x=0}=\sum_{r\in S_i} T_r s^{-r}.
$$
The coefficient of $\prod_{r\in I}T_r$ in the specialized $P_{|I|}$, multiplied by $s^{\sum_{r\in I}r}/|I|!$, counts the arms with $I\subseteq S_i$ for every nonempty set $I$ of size at most $k-2$. The empty set count is $k$.

For completeness, if two different multisets of subsets of a finite ground set agree on these containment counts through size $d$, each has at least $2^d$ members after cancellation of common terms. For $d=0$, equality of total size proves the claim. Otherwise a coordinate varies among sets in the support of the nonzero signed difference, since that difference has total zero. Split into sets containing the coordinate and those omitting it, removing the coordinate in the first group. Each difference is nonzero and annihilates containment counts through size $d-1$, by using tests with the coordinate and subtracting these from the unrestricted tests. Induction gives positive mass at least $2^{d-1}$ on each side. This proves the bound. Here $k<2^{k-2}$ for $k\ge5$, so the multiset is unique.

If one list of maximum weight determines its rooted marked arm, the lemma now gives the entire tree. In the unit-weight case, the all-edges-cut monomial forces unit weights also in the rival, as the term with most factors records all vertex weights and marks. Any list with entries at most two then describes a unique arm, since an entry two adds one leaf at the corresponding path vertex. This proves condition 2.

A stronger criterion follows from $W(1)$, meaning evaluation at $s=1$. The paths from $c$ to all marks form a subtree $H$. Its edges must be present when all marks are connected. Thus
$$
 W(1)=\prod_J(R_J+U_J)
$$
over the components outside $H$, rooted at their respective attachment vertices within those components. Section 2 recovers the multiset of these rooted trees. For unit weights one can therefore use the following test. Choose a maximum arm list and allocate disjoint submultisets of these rooted trees to its vertices, giving each vertex the indicated list entry minus one in total weight. If there is only one possible allocation up to identical rooted trees, this arm is shared. This includes the case where all components outside $H$ are isomorphic as rooted trees, regardless of the number at each vertex.

For $k=4$ the assertion on ordered lists also holds if the number of maximum arms is one or three. Indeed split on the coordinate $q$. In a nonzero difference after cancellation, either both halves are nonzero and require at least two members each, or the remaining half alone requires at least four (the full degree-two tests remain available on that half). Both contradict the group sizes.

## 5. Lifting from path data to all arm shapes

The lists can also distinguish arbitrary branches through higher coefficients, even if no single list specifies the shapes hanging from its path. Partition the arms into classes of identical lists. Write $a$ for the number of classes, indexed by the distinct Boolean incidence vectors $p$ of the sets $S_i$. Write $h_p$ for the size of a class.

**Theorem.** Suppose $k\ge5$. Each of the following is sufficient to reconstruct the full tree.

* $a\ge6$, with arbitrary multiplicities.
* Functions on the $a$ distinct incidence vectors can be interpolated in degree $d$ with $d+4\le a$. This includes every affinely independent set of at least five vectors.
* For each $p$, every other class $r$ satisfies $h_p+h_r\le k-3$, and $k-h_p\ge a+3$. This holds, for instance, if $a\ge3$ and every class has size at least three.

To prove all three statements we use the following sufficient condition. For every $p$ and every multi-index $\alpha$ with $1\le |\alpha|\le h_p$, there is a polynomial $f_{p,\alpha}(z)$ of degree at most $k-2$ whose lowest term in the displacement from $p$ is $(z-p)^\alpha$, and which vanishes to order at least $h_r+1$ at every other point $r$. Vanishing to order $b$ means that every term in the displacement from that point has degree at least $b$.

First, interpolation on $a$ distinct Boolean vectors is possible in degree $d=\lfloor\log_2 a\rfloor$. Otherwise a nonzero linear combination of point evaluations on those vectors vanishes on every monomial through degree $d$. Its support has size at least $2^{d+1}$, by the same splitting induction as in Section 4 applied to **support size**. The base case needs at least two points because constants are tested. This contradicts $2^{d+1}>a$. This argument works over $\mathbb Q$, with no integrality assumption on the coefficients of the relation. The bound $\lfloor\log_2 a\rfloor+4\le a$ holds at six and persists because the left side increases by at most one at each step. Thus the first case implies the second.

For the second case choose an interpolating polynomial $I_p$ equal to one at $p$ and zero at the other points. For every $r\ne p$ take an affine linear function $\ell_r$ equal to zero at $r$ and one at $p$. Choose any coordinate $j$ with $\alpha_j>0$, and let $e_j$ be the corresponding standard basis vector. Use
$$
 f_{p,\alpha}(z)=
 I_p(z)\left(\prod_{r\ne p}\ell_r(z)^{h_r-1}\right)
 (z-p)^{\alpha-e_j}\frac{z_j(z_j-1)}{2p_j-1}.
$$
The last factor vanishes at every Boolean point, and its first term at $p$ is $z_j-p_j$. Thus at each other point the order is at least $1+(h_r-1)+1=h_r+1$. The degree is at most
$$
 d+k-h_p-(a-1)+|\alpha|+1\ \le\ k+d+2-a\ \le\ k-2.
$$

For the third case take $h_r+1$ copies of each other point $r$. Cover them by pairs of different points and singletons. If the total is $N$ and the maximum count is $B$, this takes at most $\max(B,\lceil N/2\rceil)$ groups. When one type is a strict majority, pair each minority entry with it. Otherwise list the copies in consecutive blocks of like types and pair the first $\lfloor N/2\rfloor$ entries with the entries $\lceil N/2\rceil$ places later, leaving at most one singleton. The length of each block guarantees distinct types in every pair. No three distinct Boolean vectors are collinear, since a coordinate on which two differ forces any Boolean point of their line to be an endpoint. Hence each group admits an affine linear function vanishing there and equal to one at $p$. Call their product $J_p$. It has degree at most $k-2-h_p$, because $B\le k-2-h_p$ and $N=k-h_p+a-1\le 2(k-2-h_p)$. Hence $f_{p,\alpha}(z)=J_p(z)(z-p)^\alpha$ works.

For every arm form make a vector $v_i$ with coordinates $s^r[T_r]g_i$, $1\le r\le q$. Work in the formal power series ring in the $x$ variables over $\mathbb Q(s)$. All denominators are units there, and the constant vector $p_i=v_i|_{x=0}$ is the incidence vector of $S_i$. By Section 4 the two candidates have identical multisets of $p_i$. Polarizing the known power sums, or just reading their coefficients, gives equality of $\sum_i f(v_i)$ for every polynomial $f$ of total degree at most $k-2$ over $\mathbb Q(s)$.

For a base point $p$ and multi-index $\alpha$ consider the class moments
$$
 H_{p,\alpha}=\sum_{i:p_i=p}(v_i-p)^\alpha.
$$
Suppose two candidates differ on one of these moments with $1\le|\alpha|\le h_p$. Let $b$ be the smallest total degree in the $x$ variables of any such difference. All moments of degree $|\alpha|>h_p$ also agree through order $b$ in $x$. Indeed, form the scalars $u\cdot(v_i-p)$ with independent variables $u$. For a class of size $h=h_p$, every power sum of exponent above $h$ is a polynomial in the first $h$ power sums by Newton's identities. Giving the $j$th power sum degree $j$, this polynomial is homogeneous of the required exponent and every monomial has at least two factors. Each factor vanishes at $x=0$, and corresponding factors agree below order $b$. Products therefore agree through order $b$. Reading coefficients of $u$ proves the assertion for all mixed moments.

For $1\le|\alpha|\le h_p$, test $f=f_{p,\alpha}$. Its degree is at most $k-2$. Around any other base point $r$ this polynomial has only terms of degree above $h_r$ in the displacement. Around $p$ its lowest term is $(z-p)^\alpha$ and all other terms have greater degree. Comparing the sums through order $b$ in $x$, descending from $|\alpha|=h_p$ to one, proves that every class moment agrees through order $b$. This contradicts the choice of $b$.

Hence all class moments through the size of their class agree. Applying Newton's identities to the projected scalars again gives equality of their multisets in each class, via the monic polynomial with those roots. Factoring over the fraction field with the $u$ adjoined identifies the vectors, since the coefficients of the independent $u$ recover every coordinate. Equality of the formal expansions gives equality of the rational functions by clearing the unit denominators. Thus every $g_i$ has been recovered up to permutation. The reconstruction in Section 2 finishes the proof.

## 6. Consequences for ordinary trees

Let $K$ be a tree with $k\ge3$ indistinguishable marks and the edge condition of the introduction. Give each unmarked vertex $a-1$ new leaf neighbors and each marked vertex $b-1$ new leaf neighbors, with
$$
 a\ge2,\qquad b\ge1,\qquad a/\gcd(a,b)>k .
$$
If $b=1$, require the marked vertices to have degree at least two in $K$.

**Corollary.** Under any of the reconstruction conditions above for $K$ with unit weights, the ordinary chromatic symmetric function determines the resulting tree among all trees.

For example, every arm may have the same order. With at least six distinct path lists there is no restriction on the unmarked branches within the arms. One can take six or more different path lengths and add arbitrary rooted branches with enough vertices to bring each arm to the chosen common order. Distinct lengths force distinct lists. The two leaf counts can both occur arbitrarily often.

Here are details of the transfer, including the possible absence of leaves at the marked sites. We use the [power-sum expansion of Stanley](https://doi.org/10.1006/aima.1995.1020) and the leading-partition principle from the [star-basis approach](https://arxiv.org/abs/2404.06002). The arguments are included to keep track of what is certified about rivals.

For any ordinary tree of order $n\ge3$, the chromatic symmetric function gives its ordinary forest polynomial in variables $x_r$. Indeed inclusion-exclusion on monochromatic edges gives the terms in the power sums with sign $(-1)^{n-j}$ for a forest with $j$ components. The nonleaf vertices induce its core. Their weights are one plus the number of adjacent leaves.

To read the core weight multiset, use coordinates
$$
 Y_j=\sum_{i=0}^{j-1}\binom{j-1}{i}x_1^i x_{j-i}.
$$
This change is triangular and $Y_1=x_1$. For a fixed core forest, a core component with $r$ vertices and total weight $w$ contributes after summing over its leaf edges
$$
 \sum_{i=0}^{w-r}\binom{w-r}{i}x_1^i x_{w-i}
 =\sum_{h=0}^{r-1}(-1)^h\binom{r-1}{h}Y_1^hY_{w-h}.
$$
The identity follows from $(1+t)^{w-1}(1-t/(1+t))^{r-1}=(1+t)^{w-r}$.

Order the partitions of indices decreasingly within a monomial and lexicographically across monomials. The least choice for this component has $h=r-1$. It combines the weights in excess of one into the single part $w-r+1$ and adds $r-1$ ones. Compared with the original weights this strictly increases the partition unless at most one weight exceeds one, when it leaves it unchanged. Adjoining a common multiset preserves this comparison.

The coefficient at the original weight multiset is therefore the alternating sum over retained core edge sets with at most one vertex of weight above one per component. Identify all vertices of weight above one to a single vertex in the core, allowing loops and parallel edges. The permitted edge sets are precisely the acyclic ones in the resulting multigraph, since identification produces a cycle exactly when a retained path joins two such vertices. The multigraph has no bridge, since both sides of each core edge contain a core leaf and all such leaves have weight above one.

For any bridgeless multigraph the alternating sum over acyclic edge sets is nonzero of sign $(-1)^{|V|-\#\text{components}}$. To see this, a bridge makes the sum zero by toggling it, and loops can be dropped. For a nonloop nonbridge edge the sum is the deletion sum minus the contraction sum. Contraction preserves bridgelessness because every remaining edge is on a cycle, possibly a loop. Deletion preserves $|V|-\#\text{components}$, while contraction decreases it by one. The sign follows by induction from edgeless graphs. Thus the least partition appearing gives the entire core weight multiset.

For our trees this multiset forces every rival to have the same core weights, marking the vertices of weight $b$. Every subset sum $w$ uniquely determines its number $j$ of marked vertices, since $w\equiv bj\pmod a$ and $0\le j\le k<a/\gcd(a,b)$. It then determines its cardinality $r(w)=(w-bj)/a+j$. If $V$ denotes the core forest polynomial with components recorded by weight alone, the ordinary forest polynomial is obtained from it by
$$
 x_w\longmapsto
 \sum_{i=0}^{w-r(w)}\binom{w-r(w)}i x_1^i x_{w-i}.
$$
Every term other than the original variable increases the number of factors. Thus if two possible $V$ differed, the lowest nonzero degree of their difference would survive the substitution. The ordinary invariant consequently determines $V$. Relabeling $x_w$ by $y_{r(w),j}$ gives exactly $U$ for the unit-weight marked core. The preceding results recover that core, and the original leaf bundles can now be restored.

For context, see the proper-tree reductions of [Orellana and Tomba](https://arxiv.org/abs/2611.18940) and [Awan](https://arxiv.org/abs/2609.13464), and [Zeng's multiplicity criterion](https://arxiv.org/abs/2608.18179). Here the residue hypothesis and the edge condition on the marks are genuine restrictions. No general reconstruction result for arbitrary trees follows from these arguments.

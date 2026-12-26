# Undecidable sharpness of all-field Haemers bounds at known Shannon capacity three

**Theorem.** There is an effective family of finite simple graphs $G$ for which
$$
\alpha(G^{\boxtimes n})=3^n\quad(n\ge1),\qquad
\alpha(G)=\vartheta(G)=\Theta(G)=3.
$$
On this family it is not semidecidable whether
$$
\inf_{k\ \mathrm{field}}\mathcal H_f(G;k)=\Theta(G),
$$
where $\mathcal H_f$ denotes the fractional Haemers bound. The same holds with any one fixed field of characteristic different from two, or with the projective rank $\xi_f(\overline G)$ in place of the all-field bound.

In the affirmative case all fields of characteristic different from two give value three, as does complex projective rank of the complement. In the negative case the gap above three is positive **uniformly over all fields**, including characteristic two. There is no computable positive lower bound on that gap in terms of graph order.

Thus even an exact formula for the independence numbers of all strong powers does not settle whether the best fractional Haemers bound is sharp. We use a partition system having an elementary vector realization but no idempotent realization in any nonzero unital ring. It supplies a Lovász certificate independently of the algebraic decision instance.

## 1. A vector realization impossible for idempotents

A partition system specifies lists of events summing to identity with pairwise orthogonal idempotents in each list. Specified conflicting events also annihilate each other in both orders. Its vector version assigns real vectors to the events so that every list sums to one common unit vector $h$, with zero inner products for the required orthogonalities. In particular $\langle h,p\rangle=\|p\|^2$ for every event vector $p$.

Take one three-event list for every two-element subset $S$ of six labels, writing its events as $(S,c)$ for $c=1,2,3$. For disjoint $S,T$ impose conflicts of $(S,c)$ with $(T,c)$ for all colors $c$.

**Vector model.** Let $v_S$ be the normalized centered indicator of $S$ in $\mathbb R^6$, so $v_S\cdot v_T=-1/2$ for disjoint pairs. Let $w_1,w_2,w_3$ be unit vectors summing to zero with pairwise inner product $-1/2$. For $h$ perpendicular to the tensor product space put
$$
p_{S,c}=\tfrac13 h+\tfrac{\sqrt2}{3}v_S\otimes w_c .
$$
These sum to $h$ in each list and give the required orthogonalities.

**Algebraic impossibility.** Suppose there is a model in a nonzero unital ring. Write $P_{S,c}$ for the events. For disjoint $S,T,U$ the three vertices form a triangle of three-color partitions. For any adjacent pair of partitions $P_i,Q_i$ with $P_iQ_i=Q_iP_i=0$, all their events commute. Indeed $P_iQ_aP_j=0$ for $i\ne j$ and $a=i,j$, hence also for the third color by summing. On a triangle the three partitions therefore commute, and expanding the product of their sums leaves only permutations of colors. Thus
$$
P_{S,c}+P_{T,c}+P_{U,c}=I.
$$

Fix $c$ and abbreviate $P_{\{i,j\},c}$ by $P_{ij}$. The sum $P_{ij}+P_{ab}$ for four distinct labels depends only on those four labels, since it equals identity minus the event of the remaining pair. Consequently
$$
D_{ij}=P_{it}-P_{jt}
$$
is independent of $t\ne i,j$. It is killed on both sides by $P_{ab}$ when $\{a,b\}$ avoids $i,j$, by choosing $t$ outside all four labels. It is fixed on both sides by $P_{ij}$, by completing $\{i,j\}$ to a perfect matching and using the sum of the three events. Also $D_{ij}D_{ab}=0$ for four distinct labels by choosing the first auxiliary label outside all four.

For distinct $i,j,k$ put $E_i=D_{ij}D_{ik}$. This is independent of $j,k$. Changing either auxiliary label gives a difference product on disjoint pairs since $D_{ij}+D_{jt}=D_{it}$, and these changes connect all ordered choices. In particular the factors may be reversed. Choosing the auxiliary label in or outside a pair as appropriate gives
$$
P_{ab}E_i=E_iP_{ab}=\mathbf 1_{\{i\in\{a,b\}\}}E_i.
$$
This implies $D_{ij}E_i=E_i$, so $E_i$ is idempotent. Distinct $E_i$ annihilate each other by separating their labels with a pair.

To see that $P_{ij}=E_i+E_j$, put $R_{ij}=P_{ij}-E_i-E_j$. These are idempotents annihilating one another on disjoint pairs. Every difference $R_{ia}-R_{ja}$ is the restriction of $D_{ij}$ to the complementary idempotent $I-\sum E_i$. All products of two such restricted differences vanish. Disjoint index pairs were treated above, one common label gives a signed $E_i$ before restriction, and $D_{ij}^2=D_{ij}(D_{ik}+D_{kj})=E_i+E_j$. Thus for disjoint pairs $(R_{ij}-R_{ab})^2=0$ by two successive exchanges. The square also equals $R_{ij}+R_{ab}$, so multiplication by $R_{ij}$ gives $R_{ij}=0$.

Restore the color index. For each $i$ the three idempotents $E_{i,c}$ annihilate one another since each is supported by the corresponding event $P_{\{i,j\},c}$ in the same list. Hence $F_i=\sum_c E_{i,c}$ is idempotent. The list sums imply $F_i+F_j=I$ whenever $i\ne j$. Thus all $F_i$ agree, and $2F_i=I$. Multiplying by $F_i$ gives $2F_i=F_i$, forcing $F_i=0$ and $I=0$. This proves the impossibility without any restriction on characteristic.


## 2. A word instance and the role of characteristic two

Use the finite presentation of a solvable group with undecidable word problem from O. G. Kharlampovich, [A finitely presented solvable group with unsolvable word problem](https://doi.org/10.1070/IM1982v019n01ABEH001405). For a word $w$ take the partition system in Sections 1 and 2 of [The exact threshold three for fractional Haemers bounds is not semidecidable](../HaemersThresholdThree/README.md), before the palette construction. Its properties used here are the following.

* For $w\ne1$ it has approximate models over each prime field of characteristic different from two and symmetric real models over the rationals. The ranks of all residuals divided by dimension tend to zero. The proof uses signed permutations on copies of Følner sets and block formulas for conjugacies.
* For $w=1$ there is no model in any nonzero unital ring in which two is invertible. Evaluated relators commute with the generating involutions and the test sign $F$. Thus $w$ commutes with $F$ and $A=wFw^{-1}F$ equals identity, contradicting the requirement that an involution conjugate $A$ to $-A$. The passage back from the partition relations to these word relations uses only identities in the ring.
* The underlying binary linear system, obtained after replacing the conjugacies by commuting product equations, is classically inconsistent for **every** word. Indeed a scalar sign solution would give the original involutions as commuting scalar signs, by the backward identities in Section 3 of [the conjugacy construction](../UndecidableFractionalHaemers/README.md). Then conjugation could never negate the sign $A$.

The last property excludes the partition system over any nonzero unital ring of characteristic two. For each binary variable take its negative event idempotent $p_i$. In each equation's partition by local sign assignments, $p_i$ equals the sum of the parts assigning that variable a negative sign, by the consistency conflicts. Therefore an equation with sign $(-1)^b$ gives
$$
\sum_{i\text{ in equation}}p_i=bI
$$
in characteristic two. The inconsistent binary linear system has a sum of equations giving $0=1$ over the binary field. The same sum forces $0=I$ in the ring. This uses the original sign-assignment partitions, recoverable by the list splitting identities before any divisions by two.

## 3. Supplying a vector model independently of the word

Combine the word system with the six-label system by a selector partition $(P,Q)$. Append a copy of $Q$ to every list of the word system, and a copy of $P$ to every list of the six-label system. A copy of an event can be identified by conflicts with every other event in its original list and by conflicts of the original event with all other entries in the copy list. Multiplication by the two sums then forces equality. The two systems act on the corners $P,Q$, respectively. In particular every algebraic model has $Q=0$ by Section 1, so $P=I$. For approximate word models use $P=I,Q=0$ and zero events for the six-label system.

For vector models take $P=0,Q=h$ instead, with all word events zero and the vector model of Section 1 for the six-label system. Thus the combined system has a vector model for every word.

Reduce lists to length at most three by binary lists for suffix sums and triples consisting of the current event, the next suffix and the complement of the current suffix. Identify copies as above and keep conflicts between original events of each list. End the recursion with the last event, and take the first suffix to be the unit. This preserves the vector solution by adding orthogonal vectors within lists and using $h-p$ for complements. It preserves algebraic models in both directions by the partition equalities.

## 4. Passing the vector model through three colors

Use the graph $X$ of Sections 2–3 of [the ratio-three construction](../HaemersThreeAttainment/README.md) on the combined partition instance. We recall why its algebraic and vector properties both apply here. A color model assigns to every vertex a partition with three events. Equal colors conflict on adjacent vertices.

The palette is a triangle with vertices $A,B,C$. For each event $p$ there are two pairs of complementary binary vertices, one pair using colors $A,B$, the other $A,C$. Each binary vertex is matched to its forbidden palette vertex in a triangular prism whose opposite face is the palette. In an algebraic color model the prism ensures commutation with the palette. Indeed for a fixed color on one triangle and another fixed color on the other, their two triples are partitions $(a,b,c),(x,y,z)$ with matching entries commuting by adjacency. Thus $ayc=a(I-x-z)c=0$ and $cya=0$. Since $y$ commutes with $b$, it commutes with all three. This holds at every matching position.

Restricting to a nonzero palette permutation corner fixes the palette colors. The two copies of $p$ are identified by cross edges between opposite binary choices. A conflict of $p,q$ is imposed by an edge between their positive vertices with different binary palettes. A triple $(p,q,r)$ uses a triangle on the $A,B$ copy of $p$, the $A,C$ copy of $q$ and a new vertex with events $(I-p-q,p,q)$. The last vertex is adjacent to both negative copies of $r$, forcing $r=I-p-q$ as in the cited construction. Singletons and binary lists impose the unit and complement rules. Thus any algebraic color model gives the combined partition system in a nonzero corner. The reverse formulas use a scalar palette, and work modulo negligible rank.

For the vector version use $(h,0,0)$ and its permutations for the palette. Each binary pair has entries $p,h-p$ in its allowed colors, in opposite orders. Extend each prism by combining its two proper scalar colorings on the orthogonal vectors $p,h-p$. Specifically when the matched vertex forbids $C$, order its triangle with the other two vertices matched to $A,B$. The two colorings in that order are $(A,B,C)$ and $(B,C,A)$. Relabel for the other binary palette. A conflict edge between positive copies tests only $p\cdot q=0$. The third vertex in a list triangle uses the vectors $(r,p,q)$. Its two extra edges to the negative copies of $r$ hold because $r$ is perpendicular to $h-r$ and to $p,q$. These prescriptions give the vector color model.


## 5. Exact capacity and the all-field gap

Form $H$ on vertices $(x,i)$ for $x\in V(X)$ and three colors $i$, joining the three colors of each $x$ in a triangle and joining equal colors on edges of $X$. Take $G=\overline H$. For the real vector color model let
$$
u_{x,i}=(p_{x,i},p_{x,i+1},p_{x,i+2}),\qquad
z=(h,h,h)/\sqrt3,
$$
with cyclic indices. Each $u$ is a unit vector since the three events are orthogonal with sum $h$. Adjacent vertices of $H$ have orthogonal vectors and $\langle z,u\rangle=1/\sqrt3$. This is a Lovász orthonormal representation and handle of value three for $G$. For each independent set in $G^{\boxtimes n}$ the corresponding tensor products are orthogonal unit vectors with squared overlap $3^{-n}$ against $z^{\otimes n}$. Bessel's inequality gives the upper bound $3^n$. Products of an independent triple give equality. The same handle and the independent triple give $\vartheta(G)=3$.

The fractional Haemers bound is the infimum of $n/l$ over rank-$l$ idempotents in dimension $n$ annihilating one another in both orders on edges of $H$. Equivalently one factors a fitting matrix of $G$ and takes each column block times its corresponding row block, or factors each idempotent through its image. For projective rank require complex orthogonal projections. The triangles give $n\ge3l$.

When $w\ne1$ the approximate algebraic color models give ratio tending to three. To recall the passage from [the threshold proof](../HaemersThresholdThree/README.md), replace each approximate event $P$ by its restriction on $\ker(P^2-P)$ extended by zero on a complement, at negligible rank cost. For real models symmetrize first and use the orthogonal complement. The sum of the three event ranks at each vertex is the ambient dimension $d$ up to $o(d)$. Indeed the sum relation gives the lower estimate and intersecting each image with the kernels of the other two loses $o(d)$ dimensions and gives independent images. Use cyclic direct sums of the three events at each $(x,i)$ as for the vectors above. This gives rank $d+o(d)$ in dimension $3d$ with product errors of rank $o(d)$ on edges. Intersect each image with the kernels of all neighbors and restrict to a common dimension $d+o(d)$, projecting onto that subspace after its original idempotent. The given products now vanish exactly. In the orthogonal case the selected images are orthogonal on edges.

For $w=1$, if the all-field infimum were three, choose a sequence of representations with ratios tending to three, allowing the fields to vary. Pass to a subsequence of characteristic two or a subsequence where two is invertible. Form the product ring of the matrices modulo the ideal of sequences of vanishing relative rank. This is nonzero and retains the indicated scalar condition. The three idempotents of each triangle sum to identity there, since their sum has rank $3l$ in dimension $n$ with $3l/n\to1$. This supplies a color model and hence a partition model in a nonzero corner. Its selector forces the word model in that corner, impossible in either case by Section 2. This proves the strict uniform gap, which also applies to projective rank.

Finally the nontrivial words of the chosen presentation are not recursively enumerable, since the trivial words are recursively enumerable and the word problem is undecidable. The graph construction is effective and the equality test would accept exactly the nontrivial words. A computable positive lower gap by graph order would also semidecide them by enumerating representations over the three-element field with ratio less than three plus that gap. These witnesses suffice in the affirmative case and a uniform gap precludes them in the negative case. One can decrease a positive computable real estimate to a positive rational before testing. This proves the theorem. $\square$

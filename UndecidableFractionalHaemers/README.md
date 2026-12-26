# Undecidable attainment of fractional Haemers bound four

For a finite simple graph $G$ let $h_l(G;k)$ be the least rank over a field $k$ of a block matrix indexed by its vertices, with identity blocks of order $l$ on the diagonal and zero blocks on distinct nonadjacent pairs. Its fractional Haemers bound is the infimum of $h_l/l$. For a graph $H$ let $\xi_f(H)$ be its projective rank, the infimum of $n/l$ over assignments of $l$-dimensional subspaces of $\mathbb C^n$ that are orthogonal on edges.

**Theorem.** There is an effective family of undirected graphs $G$ satisfying, simultaneously over every field $k$ of characteristic different from two,
$$
\alpha(G)=\Theta(G)=\inf_l h_l(G;k)/l=\xi_f(\overline G)=4.
$$
Here $\Theta$ is Shannon capacity. Moreover
$$
4l\le h_l(G;k)\le 4l+O_G(1).
$$
For each graph either both infima are attained, with a common witnessing block length over all these fields and for projective rank, or neither is attained over any of them. Deciding between the two cases is undecidable.

In particular there is an undirected graph for which these bounds are sharp but no finite block length realizes them. The construction uses a four-part decomposition to encode partitions by idempotents without assuming that the parts of a partition have equal ranks. A separate fixed system gives bounded rank errors with no exact finite model.

For background on the bound see Bukh and Cox, [On a fractional version of Haemers' bound](https://arxiv.org/abs/1802.00476). We use Slofstra's [The set of quantum correlations is not closed](https://arxiv.org/abs/1703.08618), specifically its undecidability theorem and the algebraic constructions of Section 4. Approximation in this proof is measured by ranks of residuals. Small normalized Hilbert–Schmidt error alone would not imply the rank estimates needed here.

## 1. Partitions and conflicts

A finite instance consists of lists of events, each list forming a partition, and specified conflicting pairs of events. Events in different lists have separate names. A model on $k^d$ assigns idempotents to events, summing to identity within each list, with products zero in both orders within a list for distinct events and on conflicting pairs. We also use real models by orthogonal projections. A bounded-error family has all these residuals of rank bounded independently of $d$ along a sequence of dimensions. In real models we also require symmetry modulo bounded rank.

The following transformations work exactly and modulo bounded rank. Indeed sequences of bounded rank are a two-sided ideal in the product of the matrix rings, so fixed algebraic identities apply in the quotient. The ideal is also invariant under transpose.

An event $P$ in a list can be copied as the first event $Q$ of a binary partition $(Q,I-Q)$ by requiring conflicts of $P$ with $I-Q$ and of every other event in its list with $Q$. These give $P=PQ=Q$. Thus events can be identified across lists by copying to common binary partitions. In particular a large partition can be split into partitions of size at most three. For a list $P_1,\dots,P_m$ introduce suffix sums $S_i$ and use triples
$$
(P_i,S_{i+1},I-S_i)\qquad(1\le i<m),
$$
identifying $S_m=P_m$ and $S_1=I$ via a singleton list. Binary lists supply each sum and complement, with copies as needed. Retain pairwise conflicts between the original events. These equations force the sums by subtraction, and any partition gives the extension. Empty required partitions, if present, mean $I=0$ and can be represented by conflicting singleton lists.

Color the occurrences in each list with distinct labels from $\{1,2,3\}$. We can require that the two ends of every conflict have different labels as well. To see this, replace each external conflict by one between binary copies of its endpoints. An event of label $a$ can first be copied to a binary list whose positive event has label $a$ and whose other event has any different label. All copying conflicts respect distinct labels. Two binary lists may be identified in order by cross conflicts between opposite events if they share the same first label or the same second label. The ordered pairs of distinct labels are connected under these moves, since they run around the cycle
$$
12,\ 13,\ 23,\ 21,\ 31,\ 32,\ 12.
$$
Hence transport the positive events to any two different labels before imposing the conflict. The added copies are unconstrained apart from these identifications and the intended conflict. This proves the reduction to labeled instances.

## 2. An undirected graph at ratio four

Construct a graph $H$ of required orthogonalities. Start with a clique of four anchors $E,F_1,F_2,F_3$. Add a vertex for each event of label $i$, adjacent to all anchors except $E,F_i$. Join conflicting events. For a partition with label set $J$, make its events a clique and add one further vertex adjacent to its events, to $E$, and to every $F_i$ with $i\notin J$. Put $G=\overline H$.

A fitting matrix of rank $4l$ gives idempotents of rank $l$ in dimension $4l$ with products zero in both orders on edges of $H$. Indeed factor the matrix with block rows $R_v$ and block columns $C_v$, and take $C_vR_v$ since $R_vC_v=I_l$. Conversely any such idempotents give a fitting factorization by choosing bases of their images and coordinate maps after projection. The anchors force rank at least $4l$. In dimension $4l$ each clique of four sums to identity by independence of the images.

The anchors therefore split the space into four summands. An event idempotent $P$ of label $i$ is supported on $E+F_i$, meaning $P=(E+F_i)P(E+F_i)$. Compress to $p=EPE$ on the image of $E$. For distinct events of the same list or a conflicting pair, the labels are different, so
$$
(EPE)(EQE)=EPQE=0.
$$
Each list together with its further vertex and the unused filler anchors $F_i$ forms a clique of four. Its compression gives $\sum p=I$ on the image of $E$. The zero products and this sum force $p^2=p$. We have extracted a model in order $l$. Conversely, from any model in order $l$ use four coordinate summands of that dimension. Put $p$ on $E$ and $I-p$ on $F_i$ for each event of label $i$, zero elsewhere. For the further vertex of a list put its event projections on their respective $F_i$, zero elsewhere. Their ranks sum to $l$. This gives all required idempotents, preserving orthogonal projections for real models.

### Bounded rank errors

Suppose a family of models exists modulo bounded rank in dimensions $d$. Each event can be replaced separately by a genuine idempotent at bounded rank cost. Restrict $P$ to $\ker(P^2-P)$, an invariant subspace of bounded codimension on which it is idempotent, and extend by zero on a complement. In the real symmetric case first symmetrize at bounded rank cost and use an orthogonal complement.

Within a list the sum of the ranks is $d+O(1)$. The lower bound follows from the sum equation. For the upper bound restrict each image to its intersection with the kernels of the other list members. The dimension loss is bounded by the sum of the product ranks, and the restricted images are independent by applying each idempotent. Thus the graph construction gives genuine idempotents in order $4d$ of ranks $d+O(1)$ with bounded product ranks on edges. This includes the further vertex, which is block diagonal on distinct summands.

Intersect each vertex image with the kernels of all its neighbors. Choose a subspace of dimension $d-C$ in each intersection, for a common fixed $C$ and sufficiently large $d$. Projection onto this subspace after the original idempotent gives exact orthogonality in both orders on each edge. For orthogonal projections the chosen subspaces are already orthogonal on edges. This gives
$$
h_{d-C}(G;k)\le 4d,\qquad \xi_f(H)\le 4d/(d-C)
$$
when both types of models are available. If the dimensions have bounded gaps, restriction to smaller equal dimensions gives $h_l\le4l+O(1)$ for all $l$.


## 3. From involutions to partitions

Consider binary linear systems in multiplicative notation. Variables are involutions, and each equation is a product of mutually commuting variables equal to $I$ or $-I$. These can be expressed by partitions over any field with two invertible. Take a binary partition for each variable, corresponding to its positive and negative eigenspaces. For each equation take a partition indexed by its local sign assignments with the prescribed product. Require conflicts with inconsistent variable signs. The sum of the equation parts with a given variable sign is then its variable projection, by multiplying the two partition sums. Conversely the products of commuting sign projections $(I\pm X)/2$ give the equation parts. Inconsistent sign products vanish because they would give opposite actions of the same scalar product. These arguments apply in the bounded-rank quotient and preserve transpose symmetry there.

We also allow conjugacy relations $aba=c$ on involutions. We record the two enlargements of Slofstra, Lemma 4.4 and Proposition 4.2 of [the cited paper](https://arxiv.org/abs/1703.08618), to make precise why bounded rank errors suffice. Each doubles dimension in the forward direction, and exact solutions restrict in the backward direction.

First, for every involution $x$ introduce involutions $y_x,z_x,w_x$ and one shared involution $f$. Require
$$
x=y_xz_x=fw_x,\qquad [y_x,z_{x'}]=1,\qquad fy_xf=z_x.
$$
Here the bracket denotes the group commutator. Require commutation inside each displayed product defining $x$. Replace $aba=c$ by $w_a y_b w_a=z_c$. Since $f$ commutes with $w_a$, this also gives $w_a z_b w_a=y_c$ and hence the original relation. For the forward construction duplicate each $x$ diagonally, set
$$
y_x=\operatorname{diag}(x,I),\quad z_x=\operatorname{diag}(I,x),
\quad f=\begin{pmatrix}0&I\\ I&0\end{pmatrix},
\quad w_x=\begin{pmatrix}0&x\\ x&0\end{pmatrix}.
$$
The remaining conjugacies $iji=k$ all have $jk=kj$. Isolated commutations can be expressed as commuting product equations by naming the product.

For each such conjugacy introduce seven involutions $u_1,\ldots,u_7$ and require the following triples to commute internally and have product identity:
$$
(i,u_1,u_2),\quad(j,u_2,u_3),\quad(u_3,u_4,u_5),\quad
(i,u_5,u_6),\quad(k,u_6,u_7),\quad(u_1,u_4,u_7).
$$
They imply $iji=u_1u_3u_5u_6=u_1u_4u_6=u_7u_6=k$. Conversely duplicate the original variables diagonally and write $T(a,b)$ for the off-diagonal block matrix with upper block $a$ and lower block $b$. Use, in order,
$$
T(i,i),\ T(I,I),\ T(j,j),\ T(ji,ij),\
\operatorname{diag}(jij,i),\
\operatorname{diag}(jk,I),\
\operatorname{diag}(j,k).
$$
These are involutions, using $jk=kj$. The products of the first two members in the six triples are respectively $u_2,u_3,u_5,u_6,u_7,u_7$, using $iji=k$ and $kj=jk$. This proves all relations. The formulas preserve symmetry when the inputs are symmetric involutions, with commutations and symmetry interpreted modulo bounded rank when necessary.

## 4. A fixed system with no exact finite model

We construct a variant of the squaring obstruction in Section 5 of Slofstra's paper. Use involutions $s,t,b,u,v$, write $x=uv$, and require
$$
sbs=-b,\qquad tbt=b,\qquad xsx^{-1}=s,\qquad xtx^{-1}=tst.
$$
These are of the allowed type by naming intermediate conjugates and using the commuting product relation $b(-b)=-I$ for a named negative.

Write $y=st$. Then $xyx^{-1}=y^2$ and $yby^{-1}=-b$. There is no exact solution in positive dimension over any field of characteristic different from two. Indeed specialize the finitely generated ring of matrix entries with $1/2$ adjoined to a finite residue field. Such a field exists by taking a maximal ideal. A field finitely generated as a ring is finite, since by Zariski's lemma it is finite over its prime field, and in characteristic zero the generators would lie in the ring of integers of a number field with only finitely many primes inverted. After specialization the order of $y$ is odd, since squaring preserves its order. Conjugation by $y$ cannot then take $b$ to $-b$.

For every even $N$ use basis indices modulo $N$, and define signed permutation matrices by
$$
s(i)=-1-i,\qquad t(i)=-2-i,\qquad b e_i=(-1)^i e_i .
$$
Then $st$ translates by one and the two sign relations hold. Take $x$ to multiply by two modulo $N-1$ on the first $N-1$ indices, fixing the last. It is a product of two involutory permutations, since on each cycle the shift is a product of two reflections. The two remaining relations hold modulo bounded rank. Indeed replace $s,t$ on the first $N-1$ indices by $i\mapsto-i$ and $i\mapsto-1-i$ modulo $N-1$ and fix the last index. Each replacement changes only boundedly many columns. For the replacements, doubling conjugates the first reflection to itself and the second to $i\mapsto-2-i$, which is the product $tst$ for those replacements. Hence the original permutation relations have bounded rank errors. All starting involutions are real symmetric and the construction works over every field of odd or zero characteristic.

Sections 1 and 3 therefore give a fixed partition system with no positive-dimensional model and bounded-error models in dimensions $4N$ for all even $N$, also with real symmetry modulo bounded rank. Section 2 already yields the nonattainment example.


## 5. Undecidability with the same asymptotic value

By Corollary 1.4 and Theorem 3.2 of Slofstra's paper it is undecidable whether a given binary linear system has a finite-dimensional unitary solution with central sign $-I$. In the solution-group formulation, a nontrivial central involution acts as $-I$ on its nonzero negative eigenspace. This decision problem is unchanged if one asks for an involution solution over any fixed field of characteristic different from two.

Indeed any matrix solution specializes as in Section 4 to a finite group image in which the central involution $J$ remains nontrivial. Conversely take the regular permutation representation of that finite image over any such field and restrict to the negative eigenspace of $J$. This has a basis $e_g-e_{Jg}$ indexed by representatives of the pairs. The resulting matrices are signed permutations, and over the reals they are orthogonal. Involutions are therefore symmetric there. This yields a common solution size across fields, including a complex unitary solution.

Convert this undecidable input to a partition system by Section 3. Form a disjunction with the fixed system of Section 4 as follows. Use a selector partition $(P,Q)$. Append a copy of $Q$ to every list of the input and a copy of $P$ to every list of the fixed system, identifying the copies by the conflicts of Section 1. Thus the two systems act on complementary corners. In any exact finite model the $Q$ corner must vanish, because the fixed system has no positive-dimensional model. Conversely any exact input model extends by $P=I,Q=0$ and zero original events in the fixed system. For bounded-error models take $P=0,Q=I$ and use the approximations of Section 4. This works independently of the input. Apply the labeling reduction after this disjunction.

Section 2 now proves the asserted bounds and the simultaneous exact attainment criterion. An exact projective model in ratio four also gives a fitting matrix over the complex field, so it cannot exist in the negative case. The independent four anchors in $G$ give $\alpha(G)\ge4$. For any fitting matrix of rank $r$ in block size $l$, its tensor powers, after grouping indices, fit the strong powers $G^{\boxtimes n}$ with rank at most $r^n$ in block size $l^n$. Restriction to an independent set gives an identity submatrix. Thus $\alpha(G^{\boxtimes n})\le(r/l)^n$. Taking the infimum proves $\Theta(G)\le4$, completing the proof. $\square$

The characteristic restriction enters in the sign decomposition and specialization. The argument does not decide the analogous binary-field assertion for these undirected graphs.

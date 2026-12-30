# Exact Shannon schedules bounded by quadratic irrationals

## The result

For two nonempty finite graphs $G,H$, use $G[a,b]=G^{\boxtimes a}\boxtimes H^{\boxtimes b}$ for the strong product, with a single vertex for the empty product. Write $\alpha$ for independence number and $\Theta$ for Shannon capacity. We consider the question of [Shah, Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17), following [Ganz, §18](https://hexagonmath.org/pdf/2612.06949v1#page=54).

**Theorem.** Let $0\le s\le t\le 1$ be rational or real quadratic irrational numbers, independently. There are connected finite graphs $G,H$ and an integer $K\ge 2$ with
$$
\Theta(G[a,b])=K^{a+b}\quad\text{for all }a,b\ge0,
$$
and for $a+b>0$,
$$
\alpha(G[a,b])=K^{a+b}
\quad\Longleftrightarrow\quad
s\le \frac{a}{a+b}\le t .
$$
One can in addition require $\alpha(G[a,b])\ge (1-C^{-a-b})K^{a+b}$ for any prescribed integer $C\ge2$.

There is no multiplier on the counts. For example, every pair satisfying $0\le a\le\sqrt 2\, b$ attains already at the given block length, and no other pair does, for one fixed pair of graphs. This monoid is not semilinear. In any finite union of translates of finitely generated additive monoids the supremum of the first-coordinate fractions is rational if there are nonzero members. Within each translate all fractions are weighted averages of those of its nonzero starting point and generators, and each generator fraction can be approached by repetition. Here the supremum is $\sqrt 2/(1+\sqrt 2)$.

We will use a finite substitution whose generations have variable lengths. The key to the upper bound is a common fixed vector in the code-to-operator argument. Its pullback to a previous generation remains horizontally invariant even though the two directions of motion do not commute.

## 1. Finite permutation rules

A rule system has finitely many labels, each with one of two colors, and finitely many named permutations. A realization is a finite nonempty set of labeled sites with such permutations. The rules are of two forms.

* For each permutation specify the allowed ordered pairs of labels at a site and its image.
* For a specified set of labels require a fixed word in the permutations and their inverses to fix every site with such a label. Words are read in travel order.

We write $P_A$ for the sum of label projections in a label set $A$. In formulas, a predicate on sites also denotes its label set.

**Transfer lemma.** There are graphs with the stated capacity identity, connectivity and approximation bound having the following properties.

1. The counts in every realization attain exactly.
2. An attaining nonzero count vector $(a,b)$ gives a finite-dimensional complex Hilbert space with an orthogonal resolution of the identity by label projections and a unitary $U_g$ for each permutation $g$. It gives a common fixed unit vector $\xi$ whose squared norms in the two color projections are $a/(a+b), b/(a+b)$. For every allowed-transition rule, $U_g$ maps the space of a label into the sum of its permitted successor spaces. For a word conditional on a set of labels, the corresponding action fixes that entire subspace pointwise.

Unused colors can be supplied by a dummy label of each color required to have a successor with a further label which has no allowed successor. These project to zero. Use at least one permutation, adding an unconstrained one if needed.

**Proof.** We detail the changes to [Channel directions, §§4–5](../AttainmentDirectionsAndRealization/ShahCone30.md), which develops the transfer of [Shah, §§5–7](https://hexagonmath.org/pdf/2612.11774v1) from [Goel's matrices](https://hexagonmath.org/pdf/2612.07224v1). We use exactly its port matrices, tag tests, and capacity construction. In particular the statement here requires modifying the transfer proof, since the operator model for commuting translations alone would not suffice.

Use the free group on the permutation names. Let $W$ be its word ball of radius $r$ at least two and at least the lengths of the conditional words. The array of a letter extends over radius $r+1$. Use index set
$$
I=\{(u,v)\in W^2:u^{-1}v\in W\}.
$$
The patch consists of the central label and the labels at all positive generators, subject to all transition rules. For each conditional word $w$ activated by the central label, also require the displayed **tag** at $w$ to coincide with the central tag, both slots. This last restriction is on letters, separate from the patch compared by the detection tests. Dummy letters ensure each color is available; one can set all displayed tags equal and impose only a legal outgoing patch at the center.

Use one outgoing and one incoming port per generator $g$. In the record, arrays at center $v$ are indexed by $vw$ for $w\in W$. Use the same free tag group prescription with the new $W,I$, replacing displacement $v-u$ by $u^{-1}v$, reversal by inversion and zero displacement by the identity. The connected labeling of unordered pairs uses the elements of $W$ as labels just as before. For $h$ generators, $N$ tags, record prime products $M_g$ and free alphabet size $R$, the bounds become
$$
Q_0=R^h\prod_g M_g,\qquad Q=NQ_0.
$$
The fitting matrices at 41 and 83 tensor one outgoing and incoming pair per generator, with equality tests for outgoing symbols and central tag, giving rank at most $Q$ and at most $Q_0$ at fixed central tag.

A realization gives a full code by freely choosing tags and edge symbols. Conditional loops ensure every choice respects the extra tag restrictions. Indeed, if two words pass field tests at all sites, a switch of fields on an edge forces agreement of the full port record. Within radius $r$ of any changed central tag the tests must therefore all be real, by considering the first switch. The blank versus D change is forbidden. A blank versus $a_{uv}$ change in the first slot at $x$ requires a blank versus $b_{uv}$ change on the opposite side in the other slot at $x u^{-1}v$, giving the forbidden joint detection at $x u^{-1}$. The reverse is identical with the slots exchanged. A blank versus L change requires a blank versus D change somewhere, so all blank statuses agree. This rules out D versus L as well. A group change labeled $w$ is detected at $xw^{-1}$. Patches agree in all these comparisons since the realization is fixed. Thus all tags coincide and the matching records force equality of symbols by the same-field edge tests or by a switch. These are $Q^n$ independent words for $n$ sites.

Conversely, on a full code the two-component guessing argument of Channel directions §4 applies unchanged: if $\eta$ is the product of record primes raised to outgoing minus incoming counts, the two retention probabilities at fixed central tags are $(\prod_g M_g)^{-n}\eta^{\pm1}$. Each retained family has size at most $R^{hn}$. Equality of the two summed bounds forces $\eta=1$ word by word. Match equal records, giving permutations on the sites of each word. Following a reduced path of length at most $r$ from any site recovers its displayed data by overlap. Each path permutes the sites and the reverse path gives the inverse.

At fixed outgoing symbols, the single-marker and double-marker bases of §4 now have dimension $R^{hn}$. The same proof works because each displaced marker appears just once for any given displacement, so that in any one of these arrays the real tests have no possible detection. The upper bound $Q_0^n$ for each central tag array is reached by fullness, and each of the indicated arrays must reach the real bound for every choice of outgoing symbols. The extra letter restrictions do not weaken these upper bounds.

For precision, let $P(w,i,x)$ denote the projection onto occurrence of a marker at $x$ at displacement $w$ from $i$, diagonal in the basis marked at $x$. As in §4, connectivity of the pair label $w$ makes this independent of the marker value. At identity displacement the patch at $x$ is likewise independent of the value, in the sense of equality of its projections. Inserting L and then changing to D in the other slot gives reversal $P_B(w,i,x)=P_C(w^{-1},x,i)$ by the inverse-path property. The joint comparison of markers $a_{uv}$ at $x$ and $b_{uv}$ at $y$ applies on the common range of
$$
\Gamma=P_C(u^{-1}v,x,y)=P_B(v^{-1}u,y,x).
$$
On this range only the joint detection can distinguish nonorthogonal basis vectors. The appearance sites and the patches there must agree. This gives $P_B(u,i,x)\Gamma=P_C(v,i,y)\Gamma$. Taking $u=v$ and $x=y$ identifies the slots, including the patches at identity displacement. In the block space indexed by sites, $T_w=(P(w,i,x))_{i,x}$ is unitary by the column partitions and reversal. Summing the joint comparison gives $T_u T_{u^{-1}v}=T_v$, so that $T_w$ is the ordered product of the $T_g$ along its reduced path, with inverse for a reverse step. No commutation has been used.

The forward actions are $U_g=T_g^*$. The patch comparison with $u$ the identity and $v=g$ gives $T_g P_A T_g^*$ as the reading of predicate $A$ at $g$ in the central patch bases, exactly as in §4. This proves the transition assertion. For a conditional loop $w$ at label set $A$, in the basis with one marker at $i$, whenever the central label at $i$ belongs to $A$ its marker must reappear at $w$ by the letter restriction. Hence $P(w,i,i)$ is identity on that central subspace. Orthogonality of the remaining row entries shows $T_w^*$ fixes this subspace pointwise. This is precisely the forward loop action.

Finally a common unit vector is obtained by repeating the same vector of norm $1/\sqrt n$ at all sites, since both rows and columns of each block unitary sum to the identity. The site colors are prescribed by the product, so this vector gives the required proportions. Passing from full codes to connected graphs with integer capacity and exponential approximation uses §5 verbatim: only the two field rank bounds and the full code threshold $Q^n$ enter. This proves the lemma.

## 2. A variable-length expansion

Use two internal letters 1,2. Let $M$ be a strictly positive integral two-by-two matrix of determinant one and trace greater than two. Let $p$ be its positive eigenvector for eigenvalue $\rho>1$, let $\lambda=1/\rho$, and let $L$ be a nonzero real linear form vanishing at $p$. Thus $LM=\lambda L$. Write $w_c$ for a word with counts the $c$-th column of $M$, and $\ell_c$ for its length. Fix a nonzero nonnegative integral vector $v$ with $L(v)>0$. Set $b=(M-I)v$, a nonzero nonnegative vector.

We give rules with two properties.

* There are ordinary realizations with counts $M^jv$ for every $j\ge0$.
* For every operator model in the transfer lemma, any vector fixed by all generator unitaries has squared color masses $z$ satisfying $L(z)\ge0$.

A separate finite cycle with prescribed colors gives the case $j=0$. Such a cycle means distinct serial labels permuted in a given order, with prescribed color for each label. For a fixed vector the mass at every position is the same by unitarity, so these rules have the required inequality. Here and below a disjoint choice of finitely many systems is implemented by keeping the choice unchanged under all permutations. Their projections then reduce every generator, and their masses add.

For the other cases the sites are nodes and compensators. Nodes are roots or children. A node is terminal or a parent. Each child records a parent letter $c$ and a slot $k$ from 0 to $\ell_c-1$, with internal color the letter at that position of $w_c$. Roots are serial positions in a fixed word of counts $b$, and compensators are serial positions of counts $v$.

Use three permutations with forward actions denoted by $U,V,H$.

1. $H$ cycles the combined list of root and compensator positions. It preserves the complementary class of children.
2. $U$ cycles the list of root positions, preserves compensators and children separately, and on nodes preserves parent versus terminal. A child slot $(c,k)$ with $k<\ell_c-1$ is followed by $(c,k+1)$; after a last slot comes a first slot.
3. $V$ carries the parents of color $c$ onto the first child slots of type $c$. All other sites go to the remaining positions. On parents of color $c$ require the conditional relation
$$
 VU=U^{\ell_c}V .
$$
In travel order the loop is $U,V,U^{-\ell_c},V^{-1}$. The transition rules impose the stated bijections onto classes by requiring the indicated predecessor and successor types in both directions. For unitaries the same assertion follows from the orthogonal partitions and surjectivity.

To realize depth $j\ge1$ start with the root word and form $j-1$ further layers by substitution. Take one copy of the compensators. Make $U$ cyclic along each layer. Send each nonterminal node under $V$ to the first slot of its child interval, extending arbitrarily to a permutation on the remaining sites and images. The conditional relations hold also at each cyclic wrap. Take the indicated $H$. The total count vector is
$$
 v+\sum_{i=0}^{j-1} M^i b=M^j v .
$$

### The invariant-vector inequality

For a vector $\xi$, let $m_A(\xi)$ be the two-component vector of squared norms projected to the respective colors in class $A$, and $m(\xi)$ its unrestricted version. Take any $U$-fixed vector $\xi$. Write $P$ for the parent projection and $P_c$ for its component in color $c$. Put
$$
 \eta=P V^*\xi .
$$
Then $\eta$ is again $U$-fixed. Indeed $P$ commutes with $U$, and taking adjoints of $VU P_c=U^{\ell_c}V P_c$ gives
$$
 P_c U^*\eta=P_c U^* V^*\xi=P_c V^* U^{-\ell_c}\xi=P_c\eta .
$$
Summing over $c$ proves the assertion. Moreover
$$
 m_{\rm children}(\xi)=M m(\eta).
$$
The first-slot masses are the masses of $\eta$ in the two parent colors by the rule for $V$. Every other slot in a fixed word has the same mass as its first slot by $U$-invariance. Root masses are a nonnegative multiple of $b$ by the root cycle.

Consequently
$$
 L(m_{\rm nodes}(\xi))\le \lambda L(m_{\rm nodes}(\eta))
$$
because $L(b)=(\lambda-1)L(v)<0$ and $\eta$ is supported on nodes. Iterate. The norms never increase, so the right side tends to zero as the number of iterations tends to infinity. Hence the node defect is nonpositive for every $U$-fixed vector. Applying this to the terminal projection of $\xi$, which commutes with $U$, shows
$L(m_{\rm terminal}(\xi))\le0$.

Now take $\xi$ fixed by all three generators. Its compensator and root masses are $h v$ and $h b$ for the same scalar $h\ge0$ by the $H$ cycle. Also $\eta=P\xi$. Summing gives
$$
 z=m(\xi)=h Mv+M m_{\rm parents}(\xi)
           =M(z-m_{\rm terminal}(\xi)).
$$
It follows that
$$
 (1-\lambda)L(z)=-\lambda L(m_{\rm terminal}(\xi))\ge0.
$$
This proves the bound without requiring a classical decomposition of a code into substitution trees.

## 3. All lattice points on one side

Consider the sector from an axis ray $e$ to the positive eigenray $p$ of $M$. Choose the sign of $L$ positive on $e$. The closed cone from $e$ to $Me$ has finitely many integral additive generators. Indeed subtract integer multiples of its two primitive generators by rounding both nonnegative real coordinates down, leaving only the finitely many lattice points of the bounded remaining parallelogram. Discard zero. Every resulting seed $v$ satisfies $L(v)>0$.

Take the finite choice of systems of §2 on these seeds. All common fixed-vector masses are in the desired sector. The rays $M^je$ converge monotonically to $p$, since $M$ preserves orientation, moves $e$ toward $p$ and has distinct positive eigenvalues with a strictly dominant positive eigenvector. More explicitly the second eigenline has entries of opposite sign, so the dominant coefficient of $e$ is nonzero and positive. The ray $p$ is irrational: the eigenvalue is an irrational root of $x^2-\operatorname{tr}(M)x+1$, since a rational root would be $\pm1$. Therefore every nonzero integral vector in the sector lies between $M^je$ and $M^{j+1}e$ for some finite $j$. Pulling back by $M^{-j}$ preserves integrality. A decomposition into the chosen seeds pushes forward to a sum of vectors $M^jv$. Disjoint unions of realizations realize sums, so all these counts occur exactly.

## 4. Arbitrary quadratic endpoints

We can apply any nonnegative unimodular integral matrix $F$ to the counts of a system. Replace each site of internal color $c$ by a packet of serial positions of actual color counts $F e_c$, with one distinguished position carrying the original label. All old permutations preserve the distinguished positions and implement the old rules there. On other sites they may be identities. A new permutation cycles the serial types within each packet type, requiring predecessor and successor serial classes. Positions are distinct label types even when their actual colors agree. Thus for any common fixed vector its restriction to distinguished sites is fixed by the old actions and its actual mass vector is $F$ times the internal mass vector there. Ordinary realizations expand with exactly these counts. Unimodularity ensures that every lattice point of the transformed sector pulls back to a lattice point.

Let an endpoint be irrational quadratic and let $\alpha>0$ denote its slope in the second coordinate divided by the first. Choose a pair of bounding nonnegative integral rays, as close as desired, whose primitive columns form a matrix $F$ of determinant one, and whose closed sector excludes the conjugate slope. For example, start with the axes and replace one endpoint by the sum of the two primitive vectors while retaining the bracket. The normalized first-coordinate gap is the reciprocal of the product of their lengths in the sum norm, tending to zero. Irrationality prevents equality at a subdivision. In the $F$ coordinates the target slope $\beta$ is positive quadratic and its conjugate $\beta'$ is negative, since the conjugate line lies outside the original closed sector.

There is a strictly positive integral determinant-one matrix fixing $(1,\beta)$ with dominant eigenvalue greater than one. To see this, write $A\beta^2+B\beta+C=0$ with integers $A>0>C$, and put $D=B^2-4AC$. Choose positive integers $x,y$ with $x^2-Dy^2=1$ by the classical Pell theorem. Then
$$
 M=\begin{pmatrix}x+By&2Ay\\-2Cy&x-By\end{pmatrix}
$$
has the required properties. Its diagonal entries are positive since $D>B^2$, and its eigenvalue on the specified line is $x+y\sqrt D$.

Use §3 with the axis mapping to the rational bracket endpoint inside the requested interval. The packet substitution gives exactly the integral points from that endpoint to the irrational boundary. For two distinct endpoints choose brackets sufficiently narrow and disjoint. The remaining middle sector has rational endpoints, so finitely many generators suffice by the parallelogram argument. Realize each by its own serial cycle. The same argument works for a single rational ray. For a singleton irrational interval no positive count is wanted, and the dummy labels alone suffice.

Finally use the disjoint choice of these systems. Every fixed-vector mass is in the desired closed convex sector and every desired integral count has an ordinary realization. The two directions of the transfer lemma prove the theorem.

**Scope.** This is an informal proof about one-shot equality. It covers saturated sectors with the indicated endpoints and leaves arbitrary additive submonoids unresolved.

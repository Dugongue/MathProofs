# Eight independent degrees of graph ranks and packings

For a nonempty finite simple graph $G$ put
$$
 F(G)=(P(G),s(G),H(G),R(G)).
$$
Here $P$ is projective packing, $s$ is packing by arbitrary idempotents, $H$ is the fractional Haemers bound, and $R(G)=\xi_f(\overline G)$ is projective rank of the complement. Use complex matrices unless specified.

**Theorem.** The possible ordered Turing degrees of the eight entries
$$
 (F(G),F(\overline G))
$$
are precisely all octuples of computably enumerable degrees. For any finite list of octuples and any $k\ge0$ one can choose one graph per octuple so that

* the full list of real values is algebraically independent over $\mathbb Q$, and every entry is a Liouville number,
* each graph and its complement have diameter two after any deletion of at most $k$ vertices,
* all values hold simultaneously over the rationals, reals and complex numbers, with the idempotent and Haemers values the same over all characteristic-zero fields.

There is also an exact transfer statement independent of any computability input. Given eight graphs, one per coordinate, we can realize their respective coordinate values simultaneously up to separate **integer translations** on one graph with the same diameter property. In the transfer statement the projective values are translated by the same constants for all three fields, even if the initial values differ between fields.

The main issue is masking the other three parameters on the **same** side of complementation. In particular a strict separation of projective and algebraic packings alone would be insufficient for the construction below if the winning value introduced an uncontrolled offset. We construct a separation with an integer algebraic packing optimum.

## 1. Operations

A packing assigns idempotents in ambient dimension $m$ to vertices, annihilating each other in both orders along edges. Take the supremum of the rank sum divided by $m$ to obtain $s$, imposing self-adjointness for $P$. Projective rank is the infimum of $m/r$ with all projections of common rank $r>0$. Over $\mathbb Q$ use the standard positive definite form. The analogous equal-rank cost with arbitrary idempotents on $\overline G$ is $H(G)$. Indeed, factor each as $U_i V_i$ with $V_i U_i=I_r$. The blocks $V_iU_j$ give a fitting matrix, with identity diagonal and zero blocks on distinct nonedges. Conversely a rank factorization of any fitting matrix supplies these factors.

Every entry lies between one and the number of vertices, is monotone for induced subgraphs and cannot increase on addition of edges. Each adds on disjoint union and takes the maximum on join. For $H$ use block diagonality on unions and pad to the larger space on joins after equalizing $r$ by repetition. For $R$ use orthogonality of the spans across the parts for unions, and take the larger dimension for joins. For packings on unions repeat to equalize dimensions. For a join let $U,V$ be the two spans of the images. Each idempotent kills the opposite span. Restrict each part to its span and pass to the quotient by $U\cap V$. No rank is lost since no individual image intersects this common kernel nontrivially. The two resulting dimensions sum to at most $m$, proving the maximum rule, attained in the limit using zero on one part. With projections the spans are orthogonal.

For rational orthogonal subspaces used here, passing to a span with its induced positive rational form costs nothing in a ratio. Diagonalize the form rationally. Four copies of each positive rational diagonal entry are congruent over $\mathbb Q$ to the identity by the four-square identity, writing a positive rational as a sum of four rational squares and using the multiplication matrix of a quaternion. Thus use four copies of the restricted representation. For $s,H$ the field transfer in characteristic zero follows by polynomial feasibility at fixed dimensions and ranks over the algebraic closure of $\mathbb Q$, then restriction of scalars from a number field, multiplying all ranks and dimensions by the same factor.

## 2. Three strict steps

We construct graphs $T_i$ for $i=2,3,4$ such that $F_i(T_i)$ is a positive rational and
$$
 F_j(T_i)<F_i(T_i)\qquad(j<i).
$$
All bounds below hold over the fields specified above.

### The outer step

Use labels $a_i,b_i$ for $1\le i\le6$ and $c_{ij}=c_{ji}$ for distinct pairs. Let $S$ be the Schläfli graph described by vectors in the form $\operatorname{diag}(1,-1,\ldots,-1)$ on the basis $h,e_1,\ldots,e_6$.
$$
 a_i=e_i,\qquad b_i=2h-\sum_{j\ne i}e_j,\qquad c_{ij}=h-e_i-e_j.
$$
Join distinct labels when their pairing is zero. All self-pairings are $-1$, and all distinct nonadjacent pairs have pairing one. In particular each label gives a rank-one idempotent $x\mapsto -v\langle v,x\rangle$ in a packing of $S$. Hence $H(\overline S)\le7$.

In contrast $P(S)\le3$. Put $w=3h-\sum e_i$. Each label pairs to one with $w$, of norm squared three. The vectors $v-w/3$ on the negative definite orthogonal complement, with the form negated and vectors normalized, give unit vectors $z_v$ of inner product $-1/2$ on nonedges. Then
$$
 u_v=(1/\sqrt3,\sqrt{2/3}\,z_v)
$$
are orthogonal on nonedges. For any projective packing of $S$ the projections $u_vu_v^*\otimes P_v$ are pairwise orthogonal. Compress their sum to the first coordinate and take traces to obtain the bound. Consequently $R(\overline S)\ge9$. Equality follows by using one coordinate per independent triple in the following list.
$$
 \{a_i,b_j,c_{ij}\}\quad(i\ne j),\qquad
 \{c_{ij},c_{kl},c_{mn}\}\quad\text{for each perfect matching of the six indices}.
$$
There are 45 coordinates and every label occurs five times. On $\overline S$, both packing numbers are at most seven as well. Indeed a packing tensored vertex by vertex with the above rank-one idempotents of $S$ gives mutually annihilating idempotents. Thus take $T_4=\overline S$. This uses the classical Schläfli separation underlying [Haemers bounds](https://arxiv.org/abs/1802.00476).

### The middle step

Take $T_3=C_5$ in cyclic order. For a packing with ranks $r_i$ the images at 1 and 3 lie in the kernel at 2, hence their intersection has dimension at least $r_1+r_2+r_3-m$. It lies in the joint kernel at 4 and 5, of dimension $m-r_4-r_5$. Thus $P,s\le2$. By self-complementarity $H\ge5/2$, with equality by using one coordinate per edge of the original cycle and assigning at each vertex the two coordinates of its incident edges, which are disjoint for adjacent vertices of the complement.

### An integer packing step

Use three pairs of signs $X_i,Y_i$ with cyclic indices $i=1,2,3$. Introduce three Mermin–Peres squares. In square $i$ the upper left block is
$$
 \begin{pmatrix}A&B\\C&D\end{pmatrix}
 =
 \begin{pmatrix}X_i&X_{i+1}\\Y_{i+1}&Y_i\end{pmatrix}.
$$
Use new distinct symbols in the five remaining positions of each square. Each row and column is a context of commuting signs with prescribed product $+1$ except for the last column with product $-1$. Add one context $(X_1,X_2,X_3)$ without a product constraint. For background see [Coladangelo and Stark on linear constraint system games](https://arxiv.org/abs/1709.09267). We give the relations needed here directly.

For each of the 27 labels of $S$ take a separate copy of these 19 contexts. Within one copy make each context a clique with one vertex per allowed assignment of signs. Add edges across contexts for inconsistent values of shared symbols. Finally, between copies joined in $S$, join their all-positive assignments in the last, unconstrained context. This defines $T_2$. Every packing has value at most $q=27\cdot19$ by the context cliques.

There is a rational idempotent packing of value $q$. On $(\mathbb Q^2)^{\otimes3}$ use the sign diagonal $\operatorname{diag}(1,-1)$ and the coordinate swap for $X_i,Y_i$ in factor $i$. Fill the first two rows and columns by products, and the bottom right by the product of its two row neighbors. In the notation of the square, $A,D$ anticommute as do $B,C$, and every other pair commutes. Thus $AC,BD$ commute, as do $AB,CD$, and $(AC)(BD)=-(AB)(CD)$. This gives all prescribed products. Use the simultaneous sign projections in each context, namely the products of $(I\pm X)/2$ for its signed symbols $X$. The unconstrained all-positive projection has rank one. Conjugate the whole copy separately at each label to send this idempotent to the corresponding rank-one idempotent of $S$ padded by a zero coordinate. This is possible over $\mathbb Q$ by choosing bases of the image and kernel. The conjugations retain all internal relations and impose the required cross-copy annihilations.

Suppose projective packings approached $q$ in dimensions $m_n$. Use equality modulo sequences of normalized rank tending to zero. This is a two-sided ideal by rank subadditivity and the product bound. In this quotient the sum in every context equals the identity since each missing dimension divided by $m_n$ tends to zero. A sign marginal, the sum over assignments giving a fixed sign to a shared symbol, is the same in any two contexts in its copy. Indeed multiplication by the other context's sum on the appropriate side shows both marginals equal their product, by inconsistency edges. Taking positive minus negative marginals yields involutions satisfying all the context commutations and products.

In each square the bottom right now gives
$$
 (AC)(BD)=-(AB)(CD).
$$
Cancel $A$ on the left and $D$ on the right to see that $B,C$ anticommute. Thus $Y_i$ anticommutes with $X_i$ and commutes with both other $X_j$ by the first two rows and columns of the squares. The eight projections in the last context are the products of their three sign marginals there. Conjugation by $Y_i$ flips exactly one sign. It follows that their normalized ranks all tend to $1/8$. Indeed equalities in the quotient imply differences of normalized ranks tend to zero, and multiplication by a unit in the quotient preserves normalized ranks up to such an error by applying the product bound in both directions. But the all-positive projections give projective packings of $S$ approaching $27/8>3$. This contradiction proves $P(T_2)<q=s(T_2)$. No compactness assumption on fixed matrix sizes was used.

## 3. Separating four coordinates

Let $A_i$ carry the desired value of $F_i$, for $1\le i\le4$. Set $T_1=K_1$. Choose positive even integers $l_i$ successively. Just before choosing $l_i$ fix the target height by $h_1=0$ and, when $i>1$,
$$
 h_i=1+\max_{j<i}\big(h_j+ |V(A_j)|+l_j |V(T_j)|\big).
$$
Require
$$
 l_i(F_i(T_i)-F_j(T_i))>h_i+|V(A_i)|+1\qquad(j<i).
$$
The complex bounds suffice also over the rationals for the projective coordinates since rational packing cannot be larger. No value of $R$ appears as a lower-index coordinate. We can use a fixed positive rational lower bound on each of the finitely many strict gaps above, with existence sufficient and no numerical claim about the magic-square gap. Write $b_i=l_i F_i(T_i)$, an integer since the only nonintegral winning value is $5/2$, and choose an integer $N$ larger than every $b_i$. Form
$$
 B_i=A_i\sqcup l_i T_i\sqcup I_{N+h_i-b_i},
$$
where the coefficient denotes disjoint copies and $I_t$ is edgeless. All its lower coordinates are below $N$, and every coordinate of any earlier branch is below $N+h_i$. Thus the join of the four branches has exactly
$$
 F_i=N+h_i+F_i(A_i).
$$
All offsets are integers. This is a simultaneous construction for all specified fields.

## 4. Both sides and diameter

Build graphs $A,B$ by §3 for the direct and complementary targets respectively. Take
$$
 L=A\sqcup K_t,\qquad M=B\sqcup K_u,\qquad
 G_0=L\sqcup\overline M
$$
with $t>|V(A)|$ and $u>|V(B)|$. Every entry of $F(\overline L)$ is $t$, and every entry of $F(\overline M)$ is $u$. Hence $F(G_0)=F(A)+(1+u)\mathbf1$. Since $\overline{G_0}=\overline L\vee M$, choosing $N$ in the construction of $B$ greater than $t$ gives $F(\overline{G_0})=F(B)+\mathbf1$.

Use the five-cycle substitution of [Ganz, §14.3](https://hexagonmath.org/pdf/2612.11018v1#page=33) with modified groups. Choose $r\ge\max(2,k+1)$ and make $G_0$ have at least $r$ vertices by the choices above. In cyclic order substitute
$$
 G_0,\ I_r,\ I_{2r},\ I_r,\ K_{2r}
$$
with consecutive groups completely joined. Denote the result by $G$. For every coordinate the induced $G_0\sqcup I_{2r}$ gives a lower bound $F_i(G_0)+2r$. For an upper bound retain only the edges between groups 0 and 4, 1 and 2, 2 and 3, and all internal edges. The two components have values $F_i(G_0)$ and $2r$ by the join rule. In the complement the analogous lower bound comes from groups 0 and 4. For the upper bound retain only the cross edges between groups 0 and 3, 4 and 1, 4 and 2, retaining internal edges. The two components have values $F_i(\overline{G_0})$ and $2r$ since groups 1 and 2 are now cliques. This proves the transfer statement. In both graphs all five groups survive the deletions and the quotient remains a five-cycle. Thus the diameter is exactly two.

## 5. Arithmetic

The one-sided approximations show that every entry has c.e. degree. Indeed over the rationals enumerate witnesses and over the reals or complex numbers use real closed field decision at fixed ranks and dimensions. The resulting real has a c.e. strict upper or lower cut. The cut and the real compute each other for irrational values, and both are computable for each fixed rational value.

For the converse use [Ganz, Theorem 1.4](https://hexagonmath.org/pdf/2612.11018v1#page=2) to choose all the projective inputs jointly independent over the rationals with the desired degrees and Liouville values agreeing over the three fields. Complement the rank inputs as needed. For $H,s$ use [Algebraic dependence and Turing degrees of fractional Haemers bounds, Theorem 1 and equations (1) and (2)](../GraphRanksAndUniversality/Haemers.md), building on [Grenfell](https://hexagonmath.org/2701.00550v1). For each prescribed degree there are arbitrarily many algebraically independent candidates of the required type. Indeed place copies of an infinite c.e. representative on pairwise disjoint infinite computable columns with computable inverses, taking the full set of integers as representative of degree zero. Their indicator sequences are independent modulo finite support. The digit sums are Liouville since the exponents have successive ratios tending to infinity and there are infinitely many nonzero positions. Truncations with denominators $B^{h_n}$ give nonzero errors $O(B^{-h_{n+1}})$, and rational affine changes with nonzero slope preserve this property.

Select one such value at a time transcendental over the field generated by those previously chosen. Otherwise the arbitrarily large independent tuples would be algebraic over a field of fixed finite transcendence degree. Applying §§3–4 to each octuple preserves independence, Liouville approximation and Turing degree by rational translation. This proves the theorem.

*Status.* Informal proofs. The translation and separation statements use finite-dimensional linear algebra and the normalized-rank quotient argument above. The degree realizations rely on the cited projective and Haemers constructions, including their preprint inputs and the fixed but unspecified repetition threshold in the latter.

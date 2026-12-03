# Exact realization of finite constraints by Whitehead products

**Theorem.** Fix $k\ge2$ and a finite $(k-1)$-connected simplicial complex $Y$ with a nonzero pairing
$$
B\colon\pi_k(Y)\times\pi_k(Y)\longrightarrow\pi_{2k-1}(Y),
\qquad
B(u,v)=[u,v].
$$
There is one fixed finite simplicial complex $A$ and one fixed simplicial map $f:A\to Y$ with the following property. Given a finite-domain constraint instance, construct in polynomial time a finite simplicial complex $X\supseteq A$ of dimension at most $2k$, with one distinct marked top simplex for each constraint. Write $L$ for $X$ with the interiors of all marked simplices omitted. For every subset $F$ of the constraints, $f$ extends continuously over $L$ with the marked simplices of $F$ restored if and only if the constraints in $F$ are simultaneously satisfiable.

Moreover, the minimum number of deletions among *all* open $2k$-simplices outside $A$, keeping their boundaries, equals the minimum number of violated constraints. For nonnegative rational constraint weights, assigning that constraint's weight to each eligible simplex in its block gives exact equality of the two weighted minima. Every source assignment constructs an extension upon omission of the marks of its violated constraints. An extension after arbitrary deletions determines an assignment satisfying every untouched block. When the map is given as an explicit simplicial representative on a refinement, the assignment is recoverable in polynomial time in that representation. A fixed finite template gives linear-size output, and a supplied relation can have any arity when given by a table or by a Boolean circuit on the label bits.

The hypothesis permits both torsion and nontorsion Whitehead products. The construction applies to the specific torsion target with $\pi_2=(\mathbb Z/2)^2$ and $\pi_3=\mathbb Z/2$, and to the integral Whitehead square of $S^2$. The original fixed-target extension construction represents quadratic equations by attaching spheres. The present result preserves every constraint subset and the numeric loss, and uses one simplex to decide the output of a whole private circuit. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, §5](https://arxiv.org/abs/1302.2370)

## An arithmetic interpretation with pinned generators

Write $U$ and $V$ for the two copies of $\pi_k(Y)$ modulo the left and right radicals of $B$. Their induced pairing, still denoted $B$, has zero radicals. The two groups are finitely generated abelian, since the homotopy group is finitely generated. Choose generators $e_i$ for $U$ and $f_j$ for $V$. Each generator is represented by a fixed based map of a $k$-sphere to $Y$. On a wedge of these pinned spheres, these maps form part of the fixed prescribed map. The values of $B$ are independent of representatives in the radical quotients.

Consider the ring
$$
\mathcal R=\{(P,Q)\in\operatorname{End}(U)\times\operatorname{End}(V):
   B(Pu,v)=B(u,Qv)\text{ for all }u,v\},
\qquad
(P,Q)(P',Q')=(PP',Q'Q).
$$
Composition in the second coordinate is reversed because $B(PP'u,v)=B(u,Q'Qv)$. Addition is coordinatewise. Each adjoint is determined by the other through nondegeneracy. The additive group $\mathcal R$ is finitely generated, since the two endomorphism groups are finitely generated abelian and $\mathcal R$ is an additive subgroup. Its center $C$ is a nonzero commutative ring with identity, since $(1_U,1_V)$ is nonzero by $B\ne0$. The use of rings of scalars and their equational interpretations in bilinear maps has a broader algebraic precedent. [Garreta–Miasnikov–Ovchinnikov](https://arxiv.org/abs/1805.02573)

Represent a prospective ring element by a tuple $u_i\in U$, $v_j\in V$. The equations
$$
B(u_i,f_j)=B(e_i,v_j)\qquad(\text{all }i,j)
\tag{1}
$$
force unique endomorphisms $P,Q$ with $Pe_i=u_i$ and $Qf_j=v_j$. Indeed, if $\sum_i a_i e_i=0$, then every $f_j$ pairs to zero with $\sum_i a_i u_i$ by (1), so the latter sum is zero by nondegeneracy. The same argument applies to relations among the $f_j$. The resulting endomorphisms are adjoints since (1) holds on generators. Conversely, an adjoint pair satisfies (1).

For each member $(R,S)$ of a fixed finite additive generating list of $\mathcal R$, also require
$$
B\!\left(\sum_h r_{hi}u_h,f_j\right)=B(u_i,Sf_j),
\qquad
Re_i=\sum_h r_{hi}e_h.
\tag{2}
$$
Express the fixed vector $Sf_j$ as an integral linear combination of the pinned $f_\ell$. The left-hand side of (2) is $B(PR e_i,f_j)$ and the right-hand side is $B(RP e_i,f_j)$. Nondegeneracy gives $PR=RP$, and uniqueness of the second adjoint gives commutation of the pairs. Commutation with the additive generators gives commutation with all of $\mathcal R$. Thus (1)–(2) characterize precisely the wire encodings of $C$.

For an encoded element $x\in C$, denote the left and right generators' images by $u_i^x$ and $v_j^x$. Addition and multiplication are expressed by
$$
\begin{aligned}
z=x+y&\quad\Longleftrightarrow\quad
B(u_i^z,f_j)=B(u_i^x,f_j)+B(u_i^y,f_j) \quad(\text{all }i,j),\\
z=xy&\quad\Longleftrightarrow\quad
B(u_i^z,f_j)=B(u_i^y,v_j^x) \quad(\text{all }i,j).
\end{aligned}
\tag{3}
$$
In the second formula the right side equals $B(P_xP_y e_i,f_j)$. The equivalences follow because the left endomorphism determines the pair. Constants $0,1$ use images of the zero and identity endomorphisms, and subtraction uses the corresponding signs in (3). Each resulting group equation is a sum of a bounded number of signed Whitehead products, with the bound fixed by $Y$.

## Boolean readout by a single product

There is a nonzero idempotent $e\in C$ minimal with respect to $a\le b$ defined by $ab=a$ for idempotents. To see this, start from $1$ and suppose there is an infinite strict descent $e_1>e_2>\cdots$. The ideals $C(1-e_i)$ would then strictly increase. Inclusion follows from $(1-e_{i+1})(1-e_i)=1-e_i$. If $1-e_{i+1}$ belonged to $C(1-e_i)$, multiplication by $e_i$ would give $e_i-e_{i+1}=0$, contradicting strictness. An ascending chain of additive subgroups of the finitely generated abelian group $C$ stabilizes. Consequently a minimal nonzero $e$ exists. For any idempotent $x\in C$, the product $ex$ is an idempotent below $e$, and hence $ex=0$ or $ex=e$. Decode $x$ as bit $0$ or $1$ respectively.

On an idempotent input, $1-x$ is idempotent. Two idempotents $x,y$ have idempotent product $xy$, and $x+y-xy=1-(1-x)(1-y)$ is idempotent as well. Their decoded bits are NOT, AND and OR of the inputs, since multiplication by $e$ is a ring map $C\to eC$ with identity $e$ in the codomain. Thus any Boolean circuit runs on encoded idempotents by (3). One may enforce OR directly by summing its three terms in each equation of (3). The gate for $x^2=x$ forces the input wire to be idempotent. Instantiating the bit $0$ by $0_C$ and the bit $1$ by $1_C$ realizes every ordinary bit assignment.

Since $e\ne0$, its left endomorphism $P_e$ is nonzero. Choose $i_*,j_*$ with $B(P_e e_{i_*},f_{j_*})\ne0$, using the generating lists and nondegeneracy. Add to $A$ one more fixed sphere with class lifting $t_*=Q_e f_{j_*}$ in $V$. The readout of an idempotent output wire $z$ is the single equation
$$
B(u_{i_*}^{z},t_*)-B(e_{i_*},t_*)=0.
\tag{4}
$$
Its left term before subtraction equals $B(P_e P_z e_{i_*},f_{j_*})$, and its fixed right term equals $B(P_e e_{i_*},f_{j_*})\ne0$. Equation (4) therefore holds exactly when $ez=e$, which is exactly decoded acceptance.

## From relations to private circuits

Number a nonempty domain by $0,\ldots,q-1$. Use $\lceil\log_2 q\rceil$ shared wire tuples per source variable. Decode an idempotent bit string as its binary number if this number is less than $q$, and as $0$ otherwise. This is a total surjection. For $q=1$ the unique empty word suffices.

For each constraint, use its own circuit testing the relation on the decoded input labels. Given the list of accepted tuples, take the OR over the list of the AND of each tuple's coordinate equality tests. Equality to a nonzero label is a bit comparison with its binary word. Equality to label zero is the test that the word is zero or at least $q$. These are Boolean circuits of size polynomial in the relation table and label description. Empty relations use the constant false circuit and nullary relations use the appropriate constant. When a predicate circuit is supplied on canonical words, prepend the comparison with $q$ and replace every out-of-range input word by the zero word. This gives the circuit on the total decoding.

All equations for internal wires, gates, input idempotence and input membership in $C$ belong to this constraint's private block. An occurrence of a shared wire is checked by a fresh copy of (1)–(2) and the idempotence equations inside that block, using the same shared spheres. In particular no deletable equation forces a shared precondition for several blocks. The circuit can be completed for every actual source labeling by taking the chosen bit encodings and evaluating each private wire. For any satisfying structural assignment, the bits decoded from a given shared tuple are the same in every block that uses it. The sole test for satisfaction of the source constraint is (4) in that block.

## Simplicial blocks and deletion accounting

Take the wedge of the pinned spheres, shared wire spheres and private wire spheres, with all dimensions equal to $k$. Every pin has a fixed based simplicial representative after choosing a sufficiently fine fixed triangulation of the $k$-sphere. Every group equation above has an attaching map from a triangulated $(2k-1)$-sphere into the subwedge of its indicated variables and pins. It represents the signed sum of the corresponding Whitehead products of sphere inclusions. Since each equation has bounded size, finitely many templates suffice. They are obtained by simplicial approximation of the based products and sums, with variable occurrences substituted by the corresponding wedge inclusions. Repetitions simply fold wedge summands. The map on the wedge assigns an element of $\pi_k(Y)$ to each free sphere. Naturality and bilinearity make the composite with each attaching map represent exactly the corresponding group expression. Thus the composite is null-homotopic precisely when the equation holds. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, §§4–6](https://arxiv.org/abs/1302.2370)

For each attaching map $g:S\to W_0$, use the order complex on the disjoint union of the two nonempty face posets. Keep the internal orders and place $\tau\in W_0$ below $\sigma\in S$ exactly when $\tau\subseteq g(\sigma)$. The order map fixing target faces and sending $\sigma$ to $g(\sigma)$ retracts the cylinder to the subdivided target subwedge. Its composite with inclusion is pointwise below the identity, giving a homotopy relative to that subwedge. On the subdivided source sphere the retraction represents $g$ up to the natural subdivision identification. In a mixed chain with smallest source face of dimension $j$, there are at most $j+1$ target faces and $2k-j$ source faces, so the dimension is at most $2k$. Cone off the private subdivided source sphere. This gives a triangulated PL $2k$-ball. The cylinder and ball for a full equation block allow extension exactly when its equation holds. A fixed simplicial last-vertex map on the pinned wedge subdivision supplies the prescribed simplicial map in the output.

Each constraint block consists of its private wire spheres and these equation complexes, touching other blocks only along the pinned and shared wire spheres of dimension $k$. Mark an arbitrary top simplex in the ball of (4). If its open interior is omitted, any map on the attaching boundary fills the remainder of the ball. Indeed choose an interior point of that simplex. In a PL identification with the standard ball, radial projection from that point retracts the punctured ball to its boundary. The remaining subcomplex lies in the punctured ball. Its boundary map therefore extends over the remaining subcomplex.

A labeling satisfying $F$ extends over all structural equations and the balls of (4) for the constraints in $F$. For other constraints omit their marks and use the punctured-ball filling when their readout is false. Conversely, an extension with marks of $F$ restored satisfies every structural equation and the readout of each restored block. The decoded bits supply a single assignment satisfying $F$. This also proves all instances are feasible after deleting marks of all constraints.

For arbitrary top-simplex deletions, call a block touched when any of its top simplices was deleted. Top simplices lie in unique blocks because their overlap has dimension $k$. An extension forces the equations of every untouched block, including its readout. Each variable incident to an untouched block has consistent decoded bits, and every other variable may receive an arbitrary label. The assignment can violate only touched constraints, and their number is at most the number of deleted simplices. With weights, the sum of their weights is at most the total deletion cost because every top simplex in a block has that block's weight. The forward omission of the marks of the violated constraints attains the reverse inequality. The shared subwedge can be assembled once, and each template is attached along its bounded-size input subwedge. This gives the stated size bounds.

## Witnesses, valued costs, and paired promises

A source assignment yields maps from fixed templates. Use fixed representatives of the classes for $0_C$ and $1_C$ on wire spheres, followed by local calculations in Boolean circuits. For each fixed structural equation template there are finitely many such input states. Choose a fixed null-homotopy whenever its evaluated class vanishes, using the common boundary maps. Puncture the marked ball for each violated readout. Apply relative simplicial approximation to each fixed continuous filling on a ball or punctured ball, preserving its already piecewise-linear boundary map. Choose compatible fixed boundary refinements for the finitely many templates. This gives a polynomial-size piecewise-linear description of an extending map, with subdivision allowed and the prescribed map kept on $A$. A supplied simplicial extension on an explicit refinement can be decoded by computing the homology class of the map on each shared $k$-sphere. Hurewicz gives $\pi_k(Y)\cong H_k(Y;\mathbb Z)$ under the connectivity hypothesis. The radical quotients and the endomorphism $P_e$ use fixed finitely generated abelian group presentations. A wire that validates in an untouched block is decoded by applying $P_e$ to its left generator images and comparing with zero or the images of $P_e$. These calculations take polynomial time in the explicit witness. For a Unique Games input, a deletion set alone also permits recovery by propagating permutations on the untouched graph. The general theorem uses an extending-map witness for recovery on arbitrary CSPs.

For a nonnegative finite-valued cost table with positive values $c_1<\cdots<c_t$, set $c_0=0$. Replace it by the predicates $\operatorname{cost}\le c_{j-1}$ with penalties $c_j-c_{j-1}$, for $1\le j\le t$. A tuple of cost $c_\ell$ violates exactly the first $\ell$ of these predicates, whose penalties sum to $c_\ell$. Apply the weighted construction to these predicates. This preserves every assignment's total cost in the canonical marked deletion construction and preserves the minimum against arbitrary deletions. Unit-weight blocks can replace integer weights by repetition when their total is polynomial in the source encoding.

For a promise CSP with templates $\mathcal A,\mathcal B$ and a specified homomorphism $\varphi:\mathcal A\to\mathcal B$, use common domain $D=A_{\rm lab}\sqcup B_{\rm lab}$ and projection $\pi:D\to B_{\rm lab}$ equal to $\varphi$ on the first part and the identity on the second. Use two tests per occurrence. The strong test accepts the tuples in the relation of $\mathcal A$ on the first part. The weak test accepts the inverse image under $\pi$ of the relation of $\mathcal B$. The homomorphism implies that every strong tuple is weak. Take a domain restoring all weak marks, and a nested larger domain also restoring all strong marks. Extension on the smaller domain is equivalent to $\mathcal B$-satisfiability. Extension on the larger is equivalent to $\mathcal A$-satisfiability, taking arbitrary labels from $A_{\rm lab}$ for isolated variables. A witness on the smaller domain decodes a $\mathcal B$-assignment by applying $\pi$. This gives simultaneous soundness and completeness for the two promise cases. [Barto–Bulín–Krokhin–Opršal, promise CSP formulation](https://arxiv.org/abs/1811.00970)

Every robustness statement above concerns weights or deletion counts at constraint blocks. An extension after $b$ arbitrary eligible deletions yields a labeling violating at most $b$ unit-weight constraints. The marked satisfaction score is $1-D/m$ for $m$ unit-weight constraints and optimal loss $D$. The factor for maximizing the fraction of all simplices retained is a different objective; the circuit has additional structural simplices. The homotopy and circuit arguments here are written proofs.

## Parsimonious quotient assignments and partition polynomials

Suppose the nonzero pairing has finite image. Then $U,V$ are finite, since the maps sending $u$ to the list of all $B(u,f_j)$ and $v$ to the list of all $B(e_i,v)$ are injective with finite codomains. A quotient assignment records one value in $U$ for each left wire sphere and one value in $V$ for each right wire sphere. It counts these tuples once regardless of the choice of representative in $\pi_k(Y)$ or of fillings across attaching balls.

Use canonical bit wires for this construction. In addition to (1)–(2), impose $w^2=w$ and $ew=w$. These equations force $w\in\{0,e\}$ by minimality of $e$. The constant $e$ has fixed generator images, so equations with $e$ use integer combinations of the pinned generators. For each source variable use $q$ canonical bit wires and impose that their sum is $e$ and that their pairwise products vanish. At most one bit can equal $e$, because $e^2=e\ne0$. At least one equals $e$, because their sum is $e$. Thus each label determines exactly one input tuple and vice versa. Include these structural validators in the common domain $L$, also for isolated variables.

Run each private circuit in $\{0,e\}$, using $e-w$ for NOT, $ww'$ for AND, and $w+w'-ww'$ for OR. For typed wires, every gate forces its output element uniquely by (3), and that element determines its entire generator tuple. All constant wires are similarly fixed. Consequently taking the input labels gives a bijection from the quotient assignments satisfying the structural equations and the restored readouts to the source labelings satisfying the corresponding selected constraints. This is a parsimonious count of finite quotient assignments. It counts each such tuple independently of any continuous realization choices or choice of deletions. Finite pairing and ring tables allow verification of a tuple in polynomial time for fixed $Y$.

The same bijection preserves formal monomials. For example, give soft constraint $i$ a formal variable $z_i$ and multiply a quotient assignment's weight by $z_i$ precisely when its readout would fail if restored. The partition polynomial is exactly
$$
Z(\mathbf z)=\sum_a\ \prod_{i\colon\,R_i(a)\ {\rm false}}z_i,
$$
where $a$ ranges over source labelings satisfying any fixed hard constraints. Each source labeling contributes exactly its monomial once. For integer costs $c_i$ given as tables, apply the threshold decomposition and substitute $z_i^{c_j-c_{j-1}}$ at threshold $j$ for constraint $i$. The resulting exponent of $z_i$ equals the cost of that labeling at constraint $i$. The formal monomial formula records multiplicities by quotient assignments even when two labelings have the same cost.

For a permanent polynomial, take $n$ row variables with domain $[n]$ and hard pairwise inequality constraints. The surviving labelings are bijections $\sigma:[n]\to[n]$. For each $(i,j)$, add an auxiliary marked unary readout testing whether row $i$ has label $j$. Leave those readouts optional and give a quotient assignment a factor $t_{ij}$ when that readout accepts. There is one such accepted unary readout for each row. The partition polynomial is exactly $\sum_{\sigma\in S_n}\prod_i t_{i,\sigma(i)}$. Hence these fixed-target quotient partition polynomials include the permanent family and yield VNP-hardness under polynomial projections over coefficient fields of characteristic different from two, by Valiant's permanent theorem. The coefficient field for this formal polynomial can be chosen independently of the torsion in the fixed target. [Valiant, Completeness Classes in Algebra](https://doi.org/10.1145/800135.804419)
## The sphere and torsion examples

For $Y=S^2$, bilinearity gives $B(x,y)=xy[\iota,\iota]$ with $[\iota,\iota]$ of infinite order. The adjoint ring consists of pairs of equal integer scalars, so $C=\mathbb Z$ and $e=1$. The gate construction thus runs in integer arithmetic with idempotence forcing bits. The integral nonnegative constraint encoding for $S^2$ combined all terms into one quadratic attachment. The present construction uses local quadratic gate attachments and one marked readout, and the same method also applies in finite characteristic.

For the target with $U=V=(\mathbb Z/2)^2$ and the nonsingular pairing $B((x,y),(z,w))=xw+yz$ in $\mathbb Z/2$, let $J$ be the matrix interchanging the two coordinates. Every matrix $P$ has the unique adjoint $J^{-1}P^\mathsf{T}J$. The adjoint ring is isomorphic to $M_2(\mathbb F_2)$ through the first coordinate, its center consists of scalar matrices, and $C=\mathbb F_2$. This recovers the binary gate structure in that target.

## Other attaching degrees and the zero pairing

The arithmetic construction uses a nonzero bilinear operation of finitely generated abelian groups. If a finite simply connected $Y$ has a nonzero Whitehead pairing $\pi_a(Y)\times\pi_b(Y)\to\pi_{a+b-1}(Y)$ with $a,b\ge2$, put dimension $a$ on left spheres and dimension $b$ on right spheres. The same equations are realized by balls in dimension $a+b$. The marked subsets and weighted costs have the same exact correspondence. Decoding is computable for explicit refinements using homotopy group algorithms, while the polynomial witness-recovery bound above uses the first-degree Hurewicz isomorphism. [Filakovský–Franek–Wagner–Zhechev, effective representatives of homotopy classes](https://arxiv.org/abs/1706.00380)

At dimension $2k$, the nonzero first pairing gives universal exact realization as proved above. If the first pairing is zero, ordinary relative extension through that dimension is polynomial-time by suspension and the stable-range extension algorithm. In fact suspension is injective on $\pi_{2k-1}(Y)$ when its Whitehead kernel is zero. A suspended extension lifts up to homotopy on the lower skeleton by Freudenthal connectivity, and injectivity makes each remaining top boundary null. Therefore a polynomial-size, polynomial-time all-subset realization of 3-SAT into such a target would put 3-SAT in P by restoring every mark. This concerns the full-subset realization property, which is stronger than hardness of minimizing the number of deleted simplices. [Kawamura, Theorem 2.1](https://www.impan.pl/shop/en/publication/transaction/download/product/88471#page=2) · [Čadek et al., Theorem 1.4](https://arxiv.org/pdf/1211.3093#page=5)

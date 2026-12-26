# First-order recovery and finite spectra in strongly regular graphs

Given a structure $X$ in a finite relational signature, let $X^+$ have the original sort and a second sort of **finite subsets** of the first, with membership and a unary predicate for odd size. Thus its first-order logic amounts to weak monadic second-order logic with parity on finite sets.

We encode $X^+$ using just adjacency. On finite inputs all resulting graphs have symplectic parameters. The image on finite structures is itself definable, and only an absolute constant number of first-order variables is needed even to transfer arbitrary sentences after allowing the encoding dimension to vary.

## Results

Take nonempty domains. All relation symbols have positive arity. For any finite signature and any integer $k$ at least one and at least the largest arity, the following construction works for all sufficiently large integers $r$, effectively.

**Theorem 1.** There is an assignment $X\mapsto G(X)$, for arbitrary cardinalities, with the following properties.

* For $|X|=n$ finite, put $N=4^{kn+r}$. The graph is strongly regular with parameters
$$
(N-1,N/2,N/4,N/4).
$$
* Induced substructures give induced subgraphs. Intersections are respected, using the same construction also on the empty intersection. Every finite set of vertices belongs to a finite stage.
* $G(X)$ and $X^+$ are uniformly first-order bi-interpretable without parameters. In particular the original elements and all finite subsets are recoverable, and there are no additional automorphisms. Isomorphisms of inputs correspond bijectively to graph isomorphisms. Elementary embeddings of $X^+$ into $Y^+$ correspond bijectively to elementary embeddings of $G(X)$ into $G(Y)$.
* There is a first-order graph sentence whose finite models are exactly these finite graphs up to isomorphism.

**Theorem 2.** Let $\varphi$ be any sentence about $X^+$ and let $k$ also be at least the number of variable names used by $\varphi$. There is an effective first-order sentence $\psi$ in a single binary relation using at most **32 variable names** whose finite models are exactly the $G(X)$ with $X^+\models\varphi$, up to isomorphism. In particular
$$
\operatorname{Spec}(\psi)=
\{4^{kn+r}-1\mid n\ge 1,\ \exists X,\ |X|=n,\ X^+\models\varphi\}.
$$
Here a spectrum is the set of finite model sizes. The transformation also preserves the number of isomorphism types at corresponding sizes and their individual automorphism groups. All the target graphs at a given size have the same parameters and adjacency eigenvalues with multiplicities. Indeed the adjacency matrix $A$ satisfies $A^2=(N/4)(I+J)$ with $J$ all ones. The degree and zero trace then determine the multiplicities.

For related spectrum transformations to undirected bipartite graphs see [A note on first-order spectra with binary relations](https://arxiv.org/abs/1706.08691). Our price in size is exponential. The additional requirements here include the common strongly regular parameters, definable recovery of all finite sets, and preservation of the individual structures. For the geometry see [Abiad and Haemers on switching symplectic graphs](https://arxiv.org/abs/1412.2945). We use the three projections of *Restriction diagrams of automorphism groups in symplectic parameters*, with new bounded-degree label graphs. The essential issue for logic is to recognize addition intrinsically by a formula on the unlabelled graph.

## 1. A bounded-degree switch

Work over the binary field. A half-space has $r$ marker coordinates and $k$ copies of the vector space with basis $X$, always with finite support. Write $e_{i,x}$ for its nonmarker basis vectors with $1\le i\le k$ and $x\in X$. Use coordinates $(a,b,c)$, with $b,c$ two blocks of four marker bits each and $a$ everything else. Add a primed copy of the half-space to obtain $W$. Let $B$ be the alternating form pairing corresponding basis vectors of opposite halves, zero on each half. Consider the projections
$$
P_1=(a',b',c'),\qquad P_2=(a',b,c),\qquad P_3=(a,b',c).
$$
Each kernel is totally isotropic and equals its own orthogonal complement. A projected label consists of a marker $t$ and a word $w$ on the $k$ copies of $X$.

Choose four marker bits in $a'$. On these four bits or on the four bits of $b'$ or $c$, call weights one and two low, and weights three and four high. Allow labels only under the following conditions.
$$
\begin{array}{c|cc}
P_1 & a'\text{ low} & b'\text{ low}\\
P_2 & a'\text{ high} & c\text{ low}\\
P_3 & b'\text{ high} & c\text{ high}
\end{array}
$$
The inverse images of the three allowed sets are disjoint. For each projection the allowed markers contain a basis of the marker space. Indeed each of the two weight ranges affinely spans its four-dimensional space, since differences give every unit vector. All other bits are free.

In each projection construct a graph $M_j$ on labels. Use the following classes of centers, each with its own allowed marker. The list specifies the permitted words in each class.

1. For each member of a chosen basis of allowed markers use that marker and the single word $0$.
2. For each $i$ use one class of words $e_{i,x}$ over $x\in X$.
3. For each $i>1$ use one class of words $e_{1,x}+e_{i,x}$ over $x\in X$.
4. For every relation symbol $R$ of arity $l$ use the class of all words
$$
\sum_{i=1}^l e_{i,x_i},\qquad R^X(x_1,\ldots,x_l).
$$
Positions have separate coordinates, so repetitions in a tuple are harmless.

Number all classes across the three projections by distinct consecutive integers $h\ge1$. At each center of class $h$ attach a triangle and a cycle of length $2h+5$ sharing only the center. For the other positions use fresh distinct allowed markers of that projection and keep the same word as at the center. Reuse these markers for different words of the same class. Give $M_j$ no further edges. These choices are possible since the number of markers requested in each projection is quadratic in $r$ for fixed signature and $k$, whereas a positive fraction of all markers is allowed. Require also $r\ge 40$.

Each nonisolated label now has degree two or four. Distinct nonisolated labels have distinct open neighborhoods. This follows within each component from the two cycles of lengths three and at least seven, and different components are disjoint.

Use all nonzero vectors of $W$ as vertices with adjacency
$$
A(u,v)= B(u,v)+\sum_{j=1}^3 M_j(P_ju,P_jv).
\tag{1}
$$
This is a simple graph. The constructions on induced substructures agree exactly because the entire word is used at every position of each cycle. Finite supports give the union and intersection assertions.

For finite $X$, adjoin zero provisionally and take signs $(-1)^{A(u,v)}$. Without switches the rows are orthogonal by nondegeneracy. With one projection, two rows with the same label undergo identical sign changes. For different labels the original row products sum to zero on each column fibre since the difference vector is outside the kernel, which is its own orthogonal complement. Their signs change constantly on each fibre, preserving the zero sums. With all three switched at once, expand the row Gram matrix of the original sign matrix plus the three changes. The cross products between distinct changes vanish by disjoint column supports. Thus the rows remain orthogonal. The zero row has constant positive sign so every other row has $N/2$ ones in binary, and two distinct nonzero rows have $N/4$ common ones. This proves the parameters.

## 2. A clique test for linear equations

We continue to use zero as a formal extra point with zero row. This involves no parameters. A quantifier over the enlarged space is a case split between zero and an ordinary graph variable.

**Lemma.** Given three vectors $x,y,z$, let $D$ consist of the vertices $v$ with
$$
A(x,v)+A(y,v)+A(z,v)=1.
$$
Then $x+y+z=0$ if and only if $D$ contains no clique of size 25.

**Proof.** Each row differs from its linear part on at most four fibres, since at most one projection is active there. On each such fibre all the switches vanish between members of the fibre. The one relevant label has no loop and the other two projections are disallowed. On a coset $u+K$ of the isotropic kernel the form on two vectors is
$$
B(u+p,u+q)=B(u,p)+B(u,q).
$$
Thus the induced graph there is bipartite. For vector sum zero, $D$ lies in at most twelve such fibres, giving clique number at most 24.

For nonzero sum $d$, take a basis vector $f$ with $B(d,f)=1$. Exclude the twelve marker pairs involved in the weight conditions, and also the pair containing $f$ if a marker pair. The remaining marker pairs span a nondegenerate symplectic space of dimension at least $2(r-13)$. In this space the kernel of $B(d,-)$ contains at least 25 hyperbolic pairs $p_i,q_i$ mutually orthogonal across pairs. Indeed a nonzero functional is pairing with a vector, which one can put into a hyperbolic pair and discard that pair. Now put
$$
v_i=f+p_i+\sum_{j<i}q_j,\qquad 1\le i\le25 .
$$
Each has at most one nonzero bit among the twelve tested bits. Thus none can be switched, either as row or column. They satisfy $B(d,v_i)=1$ and $B(v_i,v_j)=1$ for distinct indices, since $f$ is orthogonal to the chosen pairs. This gives the required clique. $\square$

Consequently addition in $W$ is first-order definable. Call a row linear if it respects addition in its column argument. These are exactly the unswitched rows. In fact a nonzero linear difference from $B(x,-)$ would have support containing a clique of size 25 by the second part of the proof, impossible on four fibres. Even for a functional not represented by a vector in infinite dimension, choose a basis vector on which it is one and restrict the functional to the finite spare marker space in that argument. Every vector is the sum of thirteen vectors having linear rows. Split off the twelve tested bits one at a time and leave the rest as a thirteenth summand, allowing zero. The sum of those thirteen rows is exactly the linear part of the given row. Thus $B$ and the binary difference $A+B$ are first-order definable. The sum-of-rows test can equally be defined recursively by splitting off one linear row and carrying a bit of parity.

## 3. Recovering all coordinates

In the graph of $A+B$, identify equal nonzero rows. The resulting classes are exactly the fibres of active labels. Different projections have disjoint active supports and distinct active labels in one projection have distinct neighborhoods. Adjacency on the classes is the disjoint union of the active parts of the three label graphs. The centers are distinguished by degree four, and a center's class number $h$ by the length of the longer cycle through it.

In particular the fibre of each chosen marker basis label is individually definable. The sum of any such fibre with itself gives the corresponding kernel. This recovers each projection as a quotient by a definable subgroup. We can now name each pure marker label in the quotient by adding basis labels. Removing the center marker in classes 2–4 of the construction recovers their word sets in the respective quotients.

Here are the coordinate details to avoid any need for choosing bases by parameters.

* In $W$, every pure marker unit is definable by giving its three projected pure marker labels. The three kernels intersect trivially.
* The unprimed units of role $i$ are the vectors projecting to the recovered role-$i$ word set under $P_3$ and to zero under $P_1,P_2$. The primed units project to that role's word sets under $P_1,P_2$ and to zero under $P_3$. In the latter case the two words use the very same $a'$ coordinates.
* Use the unprimed role-one units as $X$. For each other unprimed role, the diagonal class from step 3 identifies the matching unit by testing the projection of the sum. The matching primed unit is determined by pairing to one with the unprimed unit in its role.
* The bit of any vector in any position is its pairing with the opposite unit. The relations on $X$ are read by the projected sums in step 4 under $P_3$.

The second sort of $X^+$ is the set of vectors supported only on unprimed role one, including zero. Membership is the corresponding bit test. Odd size is tested by pairing with the vector having the identical subset on primed role one alone.

Conversely, in $X^+$, a vector is given by $2r$ bits and $2k$ finite subsets. The bits are a fixed finite collection of cases. Dot products are definable by parity of intersections, and (1) is definable by the finite label rules. These interpretations are inverse up to definable isomorphisms. On the graph side the isomorphism assigns precisely the recovered coordinates. On the structure side it assigns to each element its singleton on role one, and to each finite subset the vector supported there on that subset. Fixed finite tags or a formal zero can if desired be encoded by tuples of the two distinct kinds of subsets, empty and nonempty, modulo equality of these tags.

Every elementary embedding between finite-set expansions acts on finite subsets by direct image. A particular set has some finite size, stated by a formula with that many witnesses. Preservation of that size and of membership suffices. Thus the interpretation facts give the bijections in Theorem 1. The isomorphisms also respect pointwise convergence on automorphism groups since a vector uses only finitely many underlying elements and each original element is a single vertex.

## 4. Defining the finite image

We spell out a first-order guard and keep the number of variables independent of arity. All decoding predicates above can be evaluated as formulas on any simple graph, with the same convention for a formal zero. A decoded predicate need not have its intended meaning off the image. The following tests ensure that the graph is isomorphic to one on the image.

Call the proposed domain of role-one units $U$ and require it to be nonempty. For every point, including formal zero, read a bit string by the proposed marker bit predicates and $2k$ subsets of $U$ by the proposed role bit predicates. These form its **code**, regardless of whether the proposed projections are genuine quotients.

1. Require a simple graph, code zero at the formal zero, and distinct codes for distinct points. Require that from every code one can toggle any one marker bit or any one role bit at any $u\in U$, leaving all other bits unchanged. On a finite graph this gives every code, each exactly once.
2. Use the decoded pairing as a Boolean predicate $H(v,w)$. Require $H(0,w)=0$ and require that toggling one position of $v$ changes $H(v,w)$ precisely when the opposite position of $w$ is one. Thus on finite graphs $H$ is forced to be the intended alternating form by induction on the number of nonzero positions of $v$.
3. For a relation $R$ of arity $l$, a tuple code is a point with a singleton in each of the first $l$ unprimed roles and zero elsewhere. Declare its truth value to be membership of its proposed $P_3$ projection in the recovered word set for $R$, using the formula from Section 3. This defines an actual relation on $U$ in the finite case by step 1.
4. Require that the adjacency predicate on every pair agrees with (1), using $H$ and reconstructing the switches **directly from codes** and the tuple predicates of step 3. Namely, for an edge of a label graph the two projected marker strings must be the two specified strings of an edge in one of the finitely many cycle templates. The projected word slots must agree in every bit. Check that this word is zero, a singleton in the specified slot, a matching pair of singletons in the two specified slots, or the word of a true tuple code, according to the class. In the last case quantify one tuple code and compare its unprimed slots with the projected word.

These tests hold on all the constructed graphs. Conversely in a finite graph satisfying them, the codes identify its points with the entire encoded vector space on $U$. By the last two tests the relation defined on $U$ for each symbol yields exactly the given graph when constructed by (1). This proves the finite image assertion. The argument deliberately uses finiteness to conclude surjectivity from toggles.

## 5. Bounding the number of variables

The formulas use ordinary first-order logic without counting quantifiers. We give details about variable reuse. Whenever a defined predicate is used as an atom, its definition can reuse all outer variables **except its actual arguments** by shadowing them locally. In particular the maximum variable count over a collection of nested definitions suffices if each call is counted as an atom with its displayed arguments. Expressions involving sums below use relational tests, with intermediate results bound locally.

The clique test uses three arguments and 25 further variables. Every other defining step can be made with fewer than 20 names per definition, counting arguments, as follows.

* Testing row linearity uses a row and three column points. The recursion for a sum of linear rows with specified parity uses the two inputs and two summands, with separate formulas for the two parities. Equality of rows uses two inputs and one test point.
* For the quotient label graph use representatives, testing inequality by different rows. Degree four can use four neighbors and a universal neighbor check. To read a cycle length through a center take a walk without immediate reversal returning to that center, requiring all internal vertices to have degree two. In the two-cycle bouquet this determines a single traversal of a petal. The recursion keeps only the center, previous point, current point and next point. No unbounded list of vertices is needed.
* For a kernel test use a sum of two points in the designated fibre. Equality modulo the kernel tests a single sum. A fixed marker label in a quotient is tested by splitting off one basis label at a time, with two summands and the total. A word class is tested by adding its marker. Each pure unit uses a conjunction of three projection tests on one point. A role correspondence uses two units and a sum, and opposite units use a pairing test. Bit tests bind only the required unit and its mate.
* Code comparison uses two points and one domain variable for each separate universal comparison. A toggle uses those plus the designated domain element. The pairing recurrences add a second argument for the pairing. Singleton and matching tests use a witness and one universal domain variable. Each template in step 4 uses two points, at most one tuple code and one universal domain variable for each separate comparison. Template cases are disjoined, not stored together.

Finally put a valuation for all names in $\varphi$ into **one point**. Use one unprimed role per name, requiring singletons for element names and arbitrary subsets for set names. Require zero in unused slots and markers. Each quantifier ranges over replacement valuations agreeing outside its slot. An existential or universal formula then recursively tests its subformula on the replacement valuation. This realizes exactly the usual semantics by surjectivity of codes. Use sorted distinct names for different sorts in counting the names of $\varphi$.

Equality and membership compare two slots. Parity pairs two auxiliary points copying the same chosen slot to opposite role-one positions with all other bits zero. To test an atom $R(x_{i_1},\ldots,x_{i_l})$, quantify a single tuple code and compare its successive slots separately with those of the valuation in the indicated order. Use the tuple predicate on that point. This handles repeated arguments. No operation binds all the arguments of a long atom at once. Quantify an initial valuation, which exists since $U$ is nonempty, and conjoin the guard. These steps also use fewer than 20 names each. Case splitting for the formal zero adds no names, so 32 suffice throughout. This proves Theorem 2. $\square$

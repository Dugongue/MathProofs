# A sharp four-variable threshold in strongly regular graphs

Let $\mathcal S_D$ be the class of strongly regular graphs with parameters
$$
(v,d,\lambda,\mu)=(4^D-1,4^D/2,4^D/4,4^D/4),\qquad D\ge 2.
$$
Write $\mathrm{FO}^s$ for first-order logic with equality and adjacency using at most $s$ variable names, with rebinding permitted. All graphs are finite and simple.

**Theorem 1.** Fix any finite group $\Gamma$.

* Every $\mathrm{FO}^3$ sentence has the same truth value on all graphs in the union of the $\mathcal S_D$, even across different $D$. With counting quantifiers the same holds at each fixed $D$ and the truth value is eventually constant as $D$ grows.
* From an arbitrary first-order sentence $\varphi$ over a binary relation one can effectively produce an $\mathrm{FO}^4$ sentence $\psi$ such that all its finite models belong to the union and have full automorphism group $\Gamma$. If $\varphi$ has no finite nonempty model, neither does $\psi$. If $\varphi$ has a finite nonempty model, then **every sufficiently large $D$** has a model of $\psi$ in $\mathcal S_D$.

Consequently on the graphs with any one prescribed full automorphism group, including the rigid graphs, satisfiability stays undecidable at four variables even if the permitted exponents are restricted to an arbitrary fixed infinite subset. This follows from [Trakhtenbrot's theorem](https://arxiv.org/abs/2104.14445). Even distinguishing the two stated alternatives under their promise is undecidable. At three variables without counting just evaluate on one graph with these parameters. Such graphs exist for all $D$, for instance the nonzero vectors of a binary symplectic space of dimension $2D$, joined for pairing one. The construction below ensures the restricted class is nonempty on every infinite set of exponents.

The second assertion uses the following stronger interpretation result. For a nonempty structure $X$ in a finite relational signature of positive arities, let $X^+$ include a second sort of subsets with membership and a predicate for odd size.

**Theorem 2.** Given a sentence $\eta$ about $X^+$, let $k$ be at least one, the maximum relation arity and the number of variable names used in $\eta$, counting names of different sorts separately. For every sufficiently large $r$, effectively, there is an $\mathrm{FO}^4$ graph sentence with finite models exactly the encodings of the finite $X$ satisfying $\eta$ on $X^+$. At size $n$ of $X$ the encoding is in $\mathcal S_{kn+r}$. Every isomorphism of inputs extends uniquely to the encodings, and all graph isomorphisms arise this way. Thus the spectrum, meaning the set of finite model sizes, is exactly
$$
\{4^{kn+r}-1\mid |X|=n,\ X^+\models\eta\}.
$$

For related spectrum transformations see [Kopczyński and Tan](https://arxiv.org/abs/1706.08691). We improve the 32-variable interpretation of *First-order recovery and finite spectra in strongly regular graphs*. Its large clique test recognized addition directly. Here a small clique test first recognizes the **uncorrected rows**, after which addition costs just one test variable besides its three arguments.

## 1. Three variables

After fixing two distinct vertices the numbers of choices for a third with any prescribed adjacency pattern to them are determined by the parameters and whether the first two are adjacent. Put $b=4^D/4$. The counts excluding the given vertices are $b$ for two neighbors, $b-a$ for each mixed pattern and $b-3+2a$ for neither, with $a$ the adjacency bit of the first two. These are all positive. With one or no vertex fixed the assertion is immediate. Induction on formulas now gives dependence only on equality and adjacency patterns of the free variables, since rebinding one name leaves at most two others. For counting, the same induction at fixed $D$ uses the exact counts. For any fixed sentence, once $D$ is large all the counts of fresh choices exceed every threshold used, and equality choices have fixed counts. This proves the first assertion of Theorem 1.

## 2. The switched graphs

We recall the construction to specify the formulas. Use a binary vector space with two halves, unprimed and primed. Each half has $r$ marker positions and $k$ blocks indexed by $X$, with units $e_{i,u}$ in block $i$ for $u\in X$. The alternating form $B$ pairs corresponding units in opposite halves, with no other nonzero basis pairings. Write the unprimed half as $(a,b,c)$ with $b,c$ each four marker bits and $a$ everything else. Take
$$
P_1=(a',b',c'),\qquad P_2=(a',b,c),\qquad P_3=(a,b',c).
$$
Each kernel is its own orthogonal complement. In the projected labels write $t$ for the marker bits and $w$ for all other bits, called the word. Choose four marker bits in $a'$. On them or on the bits of $b'$ or $c$, call weight one or two low and weight three or four high. Allow labels only as follows.
$$
\begin{array}{c|cc}
P_1 & a'\text{ low} & b'\text{ low}\\
P_2 & a'\text{ high} & c\text{ low}\\
P_3 & b'\text{ high} & c\text{ high}
\end{array}
$$
No point is allowed in two projections. In each projection choose a basis of allowed markers, possible because each allowed range affinely spans its four bits, as seen by taking differences.

For each projection create a graph $M_j$ on the projected labels. Use a separate allowed marker for each of the following classes of centers.

1. One class for each basis marker with that marker and zero word.
2. One per block $i$, with words $e_{i,u}$ for $u\in X$.
3. One per $i>1$ with words $e_{1,u}+e_{i,u}$ for $u\in X$.
4. One per relation symbol $R$ of arity $l$ with words $\sum_{i=1}^l e_{i,u_i}$ for every tuple in $R^X$.

Number all classes across the three projections consecutively by $h\ge1$. Through each center of class $h$ put a triangle and a cycle of length $2h+5$ sharing just that center. Use new allowed markers for the other positions independently per class and position, keeping the word fixed around both cycles. Use the same choice of markers across different words in the same class. Include no further edges. For fixed signature and $k$ there are at most $C(r+1)^2$ used markers in total for a computable $C$, whereas each projection has a fixed positive proportion of all markers available. Take $r$ large enough for the choices and
$$
6C(r+1)^2<2^{r-4}.
\tag{1}
$$

On all nonzero vectors put
$$
A(x,y)=B(x,y)+\sum_{j=1}^3 M_j(P_jx,P_jy)
$$
over the binary field. Use zero as a formal extra point with zero row, eliminating quantification over it by a case split. The sign matrix $(-1)^{A(x,y)}$ including zero is Hadamard. Indeed this holds for $B$ by nondegeneracy. Switching just one projection preserves orthogonality since rows with the same projection undergo identical sign changes, and for rows with different projections the original row products sum to zero in each column fibre by orthogonality to characters on the kernel. For all switches together, expand the row Gram matrix in terms of the original matrix and the three changes. Mixed terms between changes vanish by disjoint column supports. The zero row then gives weight half the order in each other binary row and pairwise distance also half, proving the parameters.

## 3. Recovering clean rows

Write $A_x$ for a row and $C_x=A_x+B(x,-)$ for its correction. A row with zero correction is clean. All nonzero corrections from a given projection are pullbacks of neighborhood indicators of its active labels. These indicators are distinct, and no sum of one, two or three distinct ones is zero. Indeed on a component with two odd cycles sharing their center the kernel of the binary adjacency matrix consists of constant vectors. At a vertex of degree two the two neighboring values must agree, and going around each odd cycle identifies all values with the center's. The constant vectors do lie in the kernel since all degrees are even. Each component has more than three vertices. Pullback preserves the assertion and different projections have disjoint supports.

A correction is supported on at most four fibres of one projection. Thus the sum of any three corrections cannot be a nonzero linear form because its support has size at most $12\cdot 2^{kn+r}$, less than half the space. Consequently
$$
A_x+A_y=A_z\quad\Longrightarrow\quad
x+y=z,\qquad C_x+C_y=C_z .
\tag{2}
$$

Say $R(x,y)$ if some $z$ satisfies that row equation. This takes only four variables, using the fourth to inspect every column. For a nonzero $x$ test for three pairwise adjacent vertices $y_1,y_2,y_3$, all adjacent to $x$, with all $R(x,y_i)$ true. This too uses four names since each call to $R$ has only two arguments and locally reuses the other names.

**Lemma.** This test detects exactly the clean nonzero rows.

**Proof.** Suppose $C_x\ne0$ with projection kernel $K$. If $R(x,y)$ then (2) and independence of any three distinct nonzero corrections show that either $C_y=C_x$ or $C_y=0$ and $C_z=C_x$. Equality of nonzero corrections is equality of projected labels in the same projection. Thus $y\in(x+K)\cup K$. There are no edges in $K$ since it is isotropic and all three switches vanish there. In fact each projection condition shares a tested bit block with each other condition, and those blocks in the given projection vanish on its kernel. On $x+K$ the switches also vanish between members, as the label is constant and no other projection is allowed. This fibre induces a bipartite graph since
$$
B(x+p,x+q)=B(x,p)+B(x,q)\qquad(p,q\in K).
$$
So the union cannot contain the four-clique required by the test.

Suppose now $x$ is nonzero and clean. Choose $f$ with $B(x,f)=1$. The orthogonal complement of their span contains three hyperbolic pairs $p_i,q_i$ mutually orthogonal across pairs. Set $v_i=f+p_i+\sum_{j<i}q_j$ for $1\le i\le3$. Then $x,v_1,v_2,v_3$ are pairwise paired to one. Translate the last three by a common vector $t$ orthogonal to all four. The pairings remain unchanged. For $t$ uniform in this subspace of codimension at most four, the linear map to the $r$ marker bits of each projection has rank at least $r-4$. Hence for a given translate, the probability that its marker equals any specified used marker is at most $2^{4-r}$.

We need all six rows at $v_i+t$ and $x+v_i+t$ to be clean. By (1), a union bound over the six vectors and all used markers gives a suitable $t$. With $y_i=v_i+t$, the three row equations hold by linearity on the clean rows and all required adjacencies hold by the pairings. This proves the lemma. $\square$

We can thus define the equation $x+y=z$ by checking
$$
A(x,w)+A(y,w)=A(z,w)
$$
at every clean $w$. Indeed the clean points span, since every basis unit has at most one nonzero tested bit and so is clean. This definition costs four names. Every vector is a sum of two clean vectors by the same union bound with an unrestricted translate. Thus $B(x,y)$ is definable by choosing clean $u,v$ with $x=u+v$ and using $A(u,y)+A(v,y)$. Only four names are needed again.

## 4. A four-variable finite image test

We give the remaining syntax explicitly. In what follows each defined predicate is counted as an atom at a call site. A four-name definition can always be expanded there by locally shadowing names other than its arguments. For repeated arguments, first use distinct local names for bound variables and substitute the actual arguments without capture. The formal zero convention requires case splits but no new names.

**Labels.** Use $A+B$ and identify identical nonzero rows of this difference matrix. Adjacency on these classes recovers the disjoint union of the nonisolated parts of the three label graphs, by the distinctness proved above. Use representatives throughout. The centers have at least three distinct neighbors, a four-name test, and every other active class has degree two. To recognize class $h$, test for a nonbacktracking walk from the center returning there after exactly $2h+5$ steps, with all internal vertices noncenters. This must traverse the longer cycle once. The recursion retains only the center, previous and current points and one next point. Each basis marker fibre is therefore named.

**Coordinates.** A projection kernel is the sum of a named basis marker fibre with itself. Equality modulo it uses the sum of two arguments. Test for any fixed pure marker label in that quotient by successively splitting off basis labels, using just a sum and its two summands. Remove each center marker by addition to recognize the corresponding word set with zero marker. These unary predicates also use at most four names. In the ambient space every pure marker unit is defined by its three labels, since the kernels intersect trivially. An unprimed unit of role $i$ has zero projections under $P_1,P_2$ and the corresponding unit word under $P_3$. A primed one has zero $P_3$ label and the corresponding unit word type under $P_1,P_2$, necessarily the same word since their $a'$ coordinates agree.

Use the unprimed units of role one as domain $U$. For $i>1$ match to an unprimed unit of role $i$ by the diagonal class in $P_3$ applied to their sum. Match opposite units by pairing to one in their respective roles. A bit of a point is its pairing with the opposite unit. Thus for each role and side the bit test needs the point, domain element and a witness for the opposite unit, using binary matching predicates. The marker bits are unary tests.

**Guard.** On arbitrary graphs use these very formulas, whether or not the proposed interpretation is correct. Each point including formal zero has a code of $2r$ marker bits and $2k$ subsets of $U$. Apply the following guard.

* Require a simple graph, nonempty $U$, zero code at formal zero and different codes at distinct points. Require that at any point one can toggle any single bit, leaving the others unchanged. Toggling in a role uses two points, the domain index and a fourth name to compare all bits. Finite conjunctions handle the different roles and marker positions. Thus all codes occur exactly once by finiteness.
* Require the proposed pairing to vanish in its first argument at zero and, on toggling one bit of its first argument, to change just when the opposite bit of its second argument is one. This uses the point, its replacement, the second argument and the index. By induction on weight this forces the correct pairing.
* Represent an $l$-tuple by a point with a singleton in each of the first $l$ unprimed roles and zeros elsewhere. Its truth bit for $R$ is the recovered word-set test in $P_3$ for that symbol. This defines a relation on $U$ because all codes are present. Checking a singleton uses a point, a witness and a universal domain variable.
* Require the given adjacency to agree at all pairs with the pairing plus the switches reconstructed **from the codes**. For each potential switched edge check the two specified marker strings, equality of the projected words, and their required word type. The zero, unit and diagonal types need only equality and singleton tests on slots. For a relation type, quantify a single true tuple point and compare each slot of its word with the required slot by a universal domain variable. At most the two given points, a tuple point and one index are needed.

This guard holds on the constructed graphs. Conversely on every finite graph passing the guard the codes identify it with the given construction for the decoded structure. All recovered coordinates on constructed graphs were canonical. Consequently isomorphisms give exactly the coordinate permutations induced by original isomorphisms, and all these permutations do work.

**Sentence.** Use one graph point for an entire valuation of $\eta$. Put one variable per unprimed role with a singleton for each element variable and an arbitrary subset for each set variable. All remaining bits are zero. Quantify a replacement point agreeing on every slot except the one being bound. Equality and membership are slot tests. For parity, pair two auxiliary points copying the required subset to opposite role-one slots alone. Matching a slot uses one universal index. To test a relation atom use one tuple point with its slots copied in the prescribed order, including repetitions, and test its truth bit. Thus each step uses at most four names. Start with an existentially chosen valid valuation, possible since $U$ is nonempty. Induction gives precisely the intended semantics. Conjoining the guard proves Theorem 2.

## 5. Prescribing the group and removing gaps in the exponents

Given $\varphi$, make a first-order sentence in an enlarged signature. Require a disjoint union of a linearly ordered part and a part with the right multiplication relations of $\Gamma$, one binary relation per group element. The latter finite structure can be prescribed exactly by listing its elements and its whole diagram. Its full group is left multiplication by $\Gamma$ since a commuting permutation is determined by its value on the identity. In the ordered part mark a nonempty subset and place an arbitrary model of $\varphi$ there, relativizing quantifiers to the mark. Require all relation symbols to be empty outside their specified parts. No compatibility of the order with the marked model is required. Every finite model of this sentence has group exactly $\Gamma$. If a finite model exists then all sufficiently large sizes occur by adding unmarked points to the order.

Choose $k$ once for this enlarged sentence and apply Theorem 2 with $k$ consecutive sufficiently large values of $r$. Disjoin the resulting four-variable sentences using the same names. The resulting exponents $kn+r$ cover every sufficiently large integer when $\varphi$ has a finite nonempty model. Otherwise there are no finite models. This proves Theorem 1. $\square$

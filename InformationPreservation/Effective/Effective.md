# Finite observations and infinite integral trajectories

A translation can preserve every finite stage, including its maps to earlier stages, yet fail to preserve infinite witnesses. The point is the quantifier order. A single map working simultaneously at all depths has more content than an algorithm which produces a map up to each requested depth.

## 1. Preservation at the limit

Let $P_n$ be the length-$n$ prefixes of a search problem, with maps dropping the last step. Allow prefixes which cannot be continued. Assume there is one root. Write $[P]$ for the space of compatible infinite prefixes with the product topology from discrete levels.

* A compatible family of maps $P_n\to Q_n$ acts on infinite witnesses coordinate by coordinate. Compatible sections give sections on infinite witnesses. If the operations are uniformly computable on codes, so are the induced operations. More generally one may read a computably increasing unbounded depth $h(n)$ of the input to produce depth $n$ of the output, provided the operations agree after truncation. These assertions follow directly by taking the indicated prefixes.
* If both towers have finite levels, isomorphism at every finite horizon implies simultaneous isomorphism. The finite families of compatible bijections form a finitely branching tree with nodes at every height. Apply König's lemma. This argument supplies existence without a uniform effective choice of a branch.

The next theorem shows how far both finite-horizon tests and local arithmetic observations can fall short with infinite branching.

## 2. One stationary correspondence

There is **one** affine scheme $E$ of finite presentation with two functions $u,v$ to the affine line over $\mathbb Z$. The joint map to the affine plane is smooth and surjective with geometrically integral rational fibres. The equations may all have degree at most two, including auxiliary coordinates. Think of an integral point as a certified step from $u$ to $v$. For $e\in\mathbb N$ start at $4e$. Let $P_n(e)$ be the scheme of $n$ successive steps, identifying the end of each with the start of the next. Put $P_0(e)=\operatorname{Spec}\mathbb Z$. The only change with $e$ is the initial value.

**Theorem.**

1. Every truncation $P_{n+1}(e)\to P_n(e)$ is smooth and surjective with geometrically integral rational fibres. Each $P_n(e)$ is smooth affine with geometrically integral rational fibres over $\mathbb Z$. On finite commutative rings with all unital maps, and separately on local rings with local maps, the point functors of the entire towers are naturally isomorphic for all inputs. These bijections commute with all prefix maps.
2. Every finite horizon of the **integral** point tower is nonempty. For any $e,f,N$, there are computable bijections between the integral levels for $e$ and $f$ through level $N$ commuting with all prefix maps, uniformly in $e,f,N$. Here the integral diagrams are sets with prefix maps, without state labels or reduction maps to finite rings.
3. As $e$ varies, the spaces of infinite integral trajectories include, up to computable homeomorphism, every space $[T]\times\mathbb N^{\mathbb N}$ for $T$ a recursive rooted tree on $\mathbb N$. The equivalence preserves the number of steps read. In particular every such branch space is a computable retract. Existence of an infinite integral trajectory is $\Sigma^1_1$-complete.
4. Even existence of an **abstract simultaneous isomorphism** of the two integral point towers is $\Sigma^1_1$-complete in the pair of inputs. Isomorphism here means levelwise bijections commuting with all prefix maps. This refers to the full towers, without a change of time or a requirement of computable bijections. A simultaneous isomorphism can exist with no hyperarithmetic one.
5. Existence of a computable integral trajectory and existence of a trajectory bounded in height by some computable function are each $\Sigma^0_3$-complete. The two conditions differ. Every computably enumerable Turing degree occurs as the least degree of a trajectory in a suitable instance.

All completeness assertions use computable many-one reductions and the effective hierarchies. The analytical class $\Sigma^1_1$ permits an existential quantifier over a whole function on the natural numbers followed by an arithmetical predicate. The arithmetical class $\Sigma^0_3$ permits number quantifiers $\exists i\,\forall n\,\exists s$ with a decidable matrix. The familiar tree and index-set phenomena have extensive precedents, including [Cenzer and Remmel, Effectively Closed Sets, Chapter 5](https://people.clas.ufl.edu/cenzer/files/Closed-Sets-Book-2017.pdf#page=152). The assertion here concerns their simultaneous realization under the arithmetic, smoothness and finite-observation conditions above.

## 3. Encoding the transition relation

Use a uniform enumeration of computably enumerable rooted trees $T_e$ of finite strings of natural numbers. Include the empty string and close the output of an enumerating program under prefixes. Every recursive rooted tree can be given such an index, uniformly from a decision program. Use the following integer states.

* A state of the first kind records $(e,s)$, with $s$ a finite string. The empty string has code $4e$. Nonempty strings use codes $4k+2$, via a fixed computable bijection from pairs $(e,s)$ with $s$ nonempty to $\mathbb N$.
* A state of the second kind is a countdown $k$ coded by $2k+1$.
* Negative integers are unused.

From $(e,s)$ allow a step to $(e,s^\frown i)$ if the longer string belongs to $T_e$. Also allow a step to **any** countdown. From countdown $k$ allow exactly the steps to countdowns $j<k$. This is one computably enumerable relation on pairs of integers. By the Davis–Putnam–Robinson–Matiyasevich theorem it is represented by $\exists z\ F(u,v,z)=0$ for one fixed integer polynomial. More explicitly one uses its nonnegative version and imposes nonnegativity of both inputs and all auxiliary natural numbers by sums of four squares, combining the integer equations by a sum of squares. See also [Jones, Universal Diophantine equation](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/universal-diophantine-equation/113EBF3D928DFC6011C52BECAE81A087).

Use the construction in ArithmeticSpectra/Periodic/Periodic.md. We give the details to check what survives on iteration. Put

$$
 c=6F(u,v,z),\qquad d=2y+c,\qquad
 x,y,x+d\ \text{units},\qquad A(x-c)+Bd=1.
$$

These equations define $E$ with inverse coordinates for the units. Quadratic gates computing $F,c,d$ have uniquely determined values over every ring, hence adjoining such coordinates does not change the scheme. For any integral point, $|c|\le 4$ since the three units are signs. Thus $F=0$. Conversely any zero lifts with $x=1$, $y=-1$, $B$ arbitrary and $A=1+2B$. Each legal pair therefore has countably infinitely many integral certificates. No finite-fold Diophantine representation is needed.

The scheme over $(u,v,z,x,y)$ is an affine-line bundle on the open set given by the three unit conditions and the condition that $x-c,d$ generate the unit ideal. On either principal open of this last pair one solves for one coordinate. Over every geometric $(u,v)$ the open set is dense in affine space, since $x,y,x+d,x-c$ are nonzero polynomials there. This proves the smoothness, surjectivity and fibre assertions for $E$. In the length-$n$ case take the free state coordinates after the initial state, the $n$ independent $z,x,y$ blocks and the intersection of these opens, again dense by the same product of nonzero polynomials. The remaining variables form successive affine-line bundles. A single truncation is a base change of the source projection of $E$, which has the same properties by freeing $v$.

For local rings take arbitrary $u,v,z$, a unit $y$, and $h$ arbitrary. If $2$ is a nonunit take any unit $r$. Otherwise require $r$ and $1-r$ units. These choices parametrize the remaining coordinates bijectively.

| Case | First coordinates | Remaining one |
|---|---|---|
| $2$ nonunit | $x=r,\ B=h$ | $A=(1-hd)/(x-c)$ |
| $2,d$ units | $x=-dr,\ A=h$ | $B=(1-h(x-c))/d$ |
| $2$ unit, $d$ nonunit | $x=cr,\ B=h$ | $A=(1-hd)/(x-c)$ |

In the first case $c,d$ lie in the maximal ideal. In the last, $c$ is a unit and the equation forces $x-c$ to be a unit. These give the inverses, and local maps preserve the three cases. Finite rings decompose canonically into local factors up to ordering. Every map from such a product to a nonzero finite local ring factors through one component by idempotents, then is local since nonunits of a finite local ring are nilpotent. The zero ring has singleton point sets. Thus the bijections are natural on finite rings. At every step keep the freely chosen next state and $z,y,r,h$. This description is independent of the initial state and commutes with truncation.

## 4. Effective agreement up to every finite depth

Code a one-step witness by its next integer state and all auxiliary integer coordinates. Legality **with** these coordinates is decidable by direct evaluation. At remaining depth $m$ label a first-kind state by $m$, and a countdown $k$ by $\min(k,m)$. For $m>0$, a state of label $j$ has countably infinitely many certified children of each label $0,\ldots,j-1$ at remaining depth $m-1$, and no others. Indeed countdowns supply all these possibilities already, and each edge has infinitely many certificates. First-kind children can only add to the last class.

Match two roots at horizon $N$. At each matched pair and for each child label, match children by increasing index in a fixed computable enumeration without repetitions of all possible coordinate tuples, filtering by legality and label. Given a child, its position is computable by finite scanning. The corresponding search on the other side terminates because the label class there is infinite. Recurse through depth $N$. This proves assertion 2, including computable inverses. Every finite depth can also be reached by taking a sufficiently large countdown.

An infinite trajectory can never enter a countdown. Its first-kind states therefore determine an element of $[T_e]$. For each successive legal pair enumerate the certificates in the same effective manner. The choices are identified with $\mathbb N$ by their positions. Conversely a branch and one number per edge recover a unique trajectory. Both directions read exactly the corresponding finite prefixes, giving the claimed computable homeomorphism with $[T_e]\times\mathbb N^{\mathbb N}$. Choosing certificate number zero gives the section. This explains precisely the extra factor in the witness space.

For completeness, a recursive tree's ill-foundedness is $\Sigma^1_1$-complete by the effective normal form. To see the reduction, Skolemize the number existentials in an arithmetical predicate after its existential function quantifier. Pack those Skolem functions and the original function into one function $f$. What remains is a list of computable oracle checks that must all accept. At length $m$ reject a candidate prefix if one of the first $m$ checks rejects within $m$ steps using only oracle positions in the prefix. These are finite decidable tests, and a rejecting computation on a total function is eventually detected. The checks terminate on total functions since their matrices are decidable. This gives the desired recursive tree uniformly, including the empty prefix. Conversely existence of a trajectory is itself existential quantification of a function followed by the step checks.


## 5. The cost of finding a simultaneous isomorphism

We adapt the order-doubling test of [Sánchez Terraf, Bisimilarity is not Borel, Corollaries 21 and 24](https://arxiv.org/pdf/1211.0967#page=12). Here multiplicity of certificates makes the comparison an actual isomorphism test, and countdowns make every finite horizon uniform.

Let $L$ be a nonempty computable linear order on a computable subset of the natural numbers. Use the tree of finite strictly descending strings in $L$, and separately the analogous tree for the order sum $L+L$. Both indices are obtained effectively. An empty string has the whole order still available. At any nonempty string the available order is the initial segment strictly below the last entry.

If $L$ has order type $\alpha$ and is well-ordered, the integral tower regarded as a rooted tree is well-founded. A countdown $k$ has ordinal rank $k$ with the convention that rank is the supremum of the child ranks plus one taken separately for each child. A first-kind state with available order type $\beta$ has rank $\omega+\beta$. Indeed it has all countdown children and children with every smaller available order type. Transfinite induction gives the formula, also when $\beta=0$. Thus the two root ranks are $\omega+\alpha$ and $\omega+\alpha+\alpha$, which are different because $\alpha>0$.

If $L$ is ill-founded, let $\gamma$ be the type of its maximal well-ordered initial segment. The remaining final segment is nonempty and has no least element. The well-ordered initial segment in $L+L$ is exactly the same. Classify reachable first-kind states in both trees by their remaining well-order type $\beta<\gamma$ when well-ordered, and by a single symbol $\infty$ otherwise. Both roots have type $\infty$. A node of this type has children of every type $\beta<\gamma$, type $\infty$, and every countdown type. A node of ordinal type $\beta$ has children of every smaller ordinal type and every countdown type. Each listed type occurs countably infinitely often, with the same countdown rules as before. Matching children of equal type recursively gives an isomorphism of the entire trees. No effective recognition of these types is required.

Ill-foundedness of these orders is $\Sigma^1_1$-hard. Given a rooted recursive tree use its Kleene–Brouwer order, putting proper extensions first and comparing incomparable strings by the first differing entry in increasing order. An infinite branch is descending. For a well-founded tree each subtree is well-ordered by induction, as the ordinal sum of its child subtrees in increasing index order followed by its root. Our order is nonempty because the empty string is present. This proves hardness of tower isomorphism. For membership quantify functions on codes for nodes in both directions and require mutual inversion, level preservation and commutation with truncations. Those tests are arithmetical. This proves assertion 4.

**Even a positive instance can require a non-hyperarithmetic isomorphism.** Choose a computable ill-founded linear order $L$ with no hyperarithmetic descending sequence by [Harrison's theorem](https://math.berkeley.edu/~antonio/CSTpart2.pdf#page=118). Given a simultaneous isomorphism from the tower for $L+L$ to that for $L$, make a first step into the second copy of $L$ at any element. Its image must end at a first-kind node, say with last order element $x_0$. Indeed first-kind nodes have arbitrarily long finite continuations, while each countdown node has bounded remaining height. Now extend the original prefix by $x_0$ in the **first** copy of $L$. Read the image, which ends at $x_1<x_0$. Extend the original prefix by $x_1$ in that first copy, and iterate. All required legal certificates can be found by searching. This computes an infinite descending sequence in $L$ using only the isomorphism. Thus even on this positive instance the uniformly computable finite isomorphisms in §4 cannot be replaced by a hyperarithmetic coherent choice.

## 6. Effective height and selection

Fix the displayed affine presentation. At each step take height to be the maximum absolute value of the integer coordinates of that step. A computable height bound means a total computable function of the step index, with no monotonicity requirement.

**Bounded trajectories.** For a proposed program computing bounds, require that for each $n$ some finite computation time suffices for its first $n$ outputs and that there exists a length-$n$ trajectory respecting those bounds. The latter condition is decidable by finite search once the outputs are given. König's lemma in the bounded tree yields an infinite trajectory, and the converse is immediate. Existentially quantifying the program gives a $\Sigma^0_3$ upper bound. With a specified primitive recursive bound the test is $\Pi^0_1$. Existence of a computable trajectory is separately $\Sigma^0_3$ by requiring a program to produce consistent legal prefixes at all lengths.

For hardness of both unrestricted program tests write any $\Sigma^0_3$ predicate as $\exists i\,\forall n\,\exists s\ R(t,i,n,s)$ with decidable $R$. Use a recursive tree first choosing $i$, then supplying one successful $s$ for each successive $n$. A true instance has a computable branch by fixing one successful $i$ and searching for each $s$. This gives a computable trajectory, which automatically has a computable height bound. A false instance has no trajectory. This proves both completeness claims.

For a separation take a binary recursive tree of strings $\sigma$ that disagree at coordinate $i<|\sigma|$ with program $i$ on input $i$ whenever that computation has halted with a bit within $|\sigma|$ steps. There is a branch by choosing bits opposite the eventual convergent bits, and no computable branch by diagonalization. For each $n$ list all legal length-$n$ binary strings and lift them by the first certificate at every edge. Taking the maximum height of the last step across this finite list gives a computable bound. Every branch given these canonical certificates obeys it, and none has a computable lift.

**Degree spectra.** The degrees of trajectories for $T_e$ are exactly the upward closure of the degrees of its paths. The homeomorphism in §4 gives projection in one direction and lets the independent certificate positions carry any extra oracle in the other. For any computably enumerable set $A$, take the recursive tree in which a positive value in coordinate $i$ specifies one plus the exact first enumeration stage of $i$ into $A$, and zero asserts no entry through the length of the current string. Positive values can be checked by finite simulation even if they exceed the current length. There is just one branch. Its degree is that of $A$, since membership answers allow a search for the first stage and the branch records membership. This proves assertion 5.

## 7. The same problem in a tensor pencil

This corollary uses the earlier product theorem in GeometricConstraintSolvers/Arithmetic.md, §§1–4. Precisely, for a fixed quadratic presentation with input coefficient $u$, it gives a fixed binary source $S$, a target $T_0+uT_1$ and a regular identification over $\mathbb Z$ of the witness scheme with the presented scheme times fixed factors of types affine space, multiplicative group and general linear group. A witness consists of three matrices $L,R,C$ satisfying

$$
 (T_0+uT_1)_j=\sum_i C_{ij} L S_i R^{\mathsf T},
 \qquad C\ \text{invertible}.
$$

Treat the old source state as an internal variable set equal to the input by one equation. Use the output $v$ read by the regular projection from a witness as the next input. The additional factors are smooth, geometrically integral and rational, with specified integral points. They preserve the local comparisons, and every legal integral step still has countably infinitely many certificates with decidable verification. Thus the whole theorem holds for this repeated transformation problem with its specified output rule. A single finite transformation remains an ordinary existential question. The analytical complexity comes from requiring a coherent infinite run.

## 8. One omitted prime, chosen after fixing the correspondence

The same theorem holds with stronger local compatibility, using a slightly different correspondence and initial-state encoding. Fix **one** correspondence first. Then choose any prime $p$ and use initial states $p^{e+1}$. Consider all finite rings and maps, and separately all nonzero local rings and every unital ring map between them **except** maps on which $p$ changes from a nonunit to a unit. The entire local tower is still naturally isomorphic across inputs. In particular one may retain all comparison arrows at every other prime. We combine the single-prime construction of the descent theorem in this collection with §3.

Use every positive prime power $q^{e+1}$ as a code for the root $(e,\varnothing)$, whichever prime $q$ occurs. This is unambiguous and computable by factorization. Encode nonempty first-kind states and countdowns bijectively by the positive integers that are not prime powers. Take the same legal edges as before, requiring positive targets and allowing the sign of a nonzero source to vary freely. Choose a fixed Diophantine polynomial $F$ for this relation. In the correspondence add a unit coordinate $w$ and use

$$
 c=6uw F(uw,v,z),\qquad d=2y+c
$$

in the equations of §3. Over the integers every reachable source is positive, so $|c|\le4$ forces $F=0$, and $w=\pm1$ leaves the encoded relation unchanged. The spurious possibilities at $u=0$ are unreachable. Every legal edge still has infinitely many decidably checked certificates. Geometry is unchanged except for the additional free unit in each ambient open.

Compare initial values $a=p^{e+1}$ and $a'=p^{f+1}$. If $p$ is a unit, take $w'=aw/a'$ at the first step, preserving $uw$ and hence $c$. If $p$ is a nonunit, both choices put $c$ in the maximal ideal. For $p=2$ use the first chart in §3, and for odd $p$ the second since $d$ is a unit. Keep $w,v,z,y,r,h$ unchanged in these charts. These are regular formulas using only inverses of the indicated units. They commute even with nonlocal maps within each case. The next state $v$ is preserved, so use the identity at every later step. The product argument covers finite rings. All computability and isomorphism proofs carry over because they use only the decoded transitions and their countably infinite effective fibres.

This is sharp on the stated local category. If all local homomorphisms and even one comparison from a ring centred at each prime to a ring centred at zero are retained, natural isomorphism of the entire towers induces simultaneous isomorphism of the integral towers. Indeed, for any affine level, transport the points over $\mathbb Z_{(p)}$ and $\mathbb Q$. The chosen comparison forces agreement over its target, a nonzero rational algebra, by naturality via the two canonical local maps. Thus there is agreement over $\mathbb Q$ itself by injectivity. Intersecting the localizations inside $\mathbb Q$ recovers the integer coordinates. This recovery commutes with all truncations and with inverses. Thus the loss of one prime comparison can hide even the failure of **infinite** integral compatibility with every finite horizon individually preserved.

## Audit scope

The arguments are informal. The numerical hierarchy results use unrestricted integer coordinates and unbounded time. Finite-horizon integral bijections can depend on the horizon and need not respect reductions. Local bijections commute with the indicated ring maps and all truncations, but they carry no comparison with integral points. An isomorphism preserving states, heights, reduction maps or an algebraic group action is a different test. Running `python -B Check.py` with assertions enabled illustrates the countdown mechanism using a bounded sample of child multiplicities and a finite relational model. No finite test certifies the transfinite arguments or the Diophantine representation.

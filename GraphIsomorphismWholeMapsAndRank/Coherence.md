# Short tests with common lifts can require exponential rank

We construct a translation group in which small subsets of the prescribed outputs lift to actual group elements, but the full prescription does not lift. Every short test may require a single common lift for its entire list, including all ancestors. Pair tests already recognize the exact output space on the full system. The obstruction persists.

The example fits the one-block setting of [Xuda Ye, *A Faster Deterministic Algorithm for Graph Isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Chapters 58–60. We also realize the group, the input records and the output action by ordinary simple graphs. These are lower bounds for a particular method of generating equations. They give no lower bound on the running time of graph isomorphism algorithms. In particular we do not claim the recursion leading to Chapter 61 must choose this comparison on those graphs.

## 1. Statement

Let $r\ge2$, $b\ge2r+2$ and set

$$
t=(b-r+1)2^{r-1}-1.
$$

Let $V$ be an $m$-dimensional vector space over $E=\mathbb F_2$, with $m$ sufficiently large in terms of $b,r$. Write $V^\times=V\setminus\{0\}$. An output is a bit at each index in $V^\times$. A row is a linear equation on these bits. Its support rank is the dimension of the span of the indices with nonzero coefficients.

**Theorem 1.** There is an elementary abelian group $C$ with an action of $\mathrm{SL}(V)$ and an equivariant output homomorphism $d:C\to E^{V^\times}$ with the following properties.

1. Every assignment on the nonzero vectors of a subspace of dimension at most $t$ is the restriction of a single $d(c)$. There is a global assignment with no lift.
2. The image $d(C)$ consists exactly of the restrictions of Boolean polynomials of degree at most $t$ with zero constant term. The least rank needed to generate the space of output equations $d(C)^\perp$ is $t+1$.
3. There is a system of whole maps in the sense of Ye with one component, one block and record ranks at most $b$. For every fixed list bound $\ell\ge2$, testing common lifts on all augmented lists of length at most $\ell$ recognizes exactly $d(C)$. At the initial output stage, locality fails through radius $t$. This also holds on a sufficiently large supported special linear block, with the output marks projected to that block.
4. There is a simple graph with automorphism group $C\rtimes\mathrm{SL}(V)$ realizing the records and the output pairs. Its order $n$ satisfies $\log_2 n=O(mb+b^t+b^2)$.

For $b=2r+2$ the lower bound is exponential in the maximum record rank. The group fixing the top is abelian. No tower of nonabelian corrections occurs.

## 2. The group of coherent functionals

All tensor products below are over $E$. For $U\le V$ write

$$
M_r(U)=\sum_{\substack{A\le U\\ \dim A\le r}} A^{\otimes t}
\ \subseteq\ U^{\otimes t}.
$$

Take $C$ to be the additive group of families $(\lambda_U)_{\dim U\le b}$ with $\lambda_U\in M_r(U)^*$ satisfying

$$
\lambda_U|_{M_r(A)}=\lambda_A\qquad(A\le U,\ \dim U\le b).
$$

The zero space has a unique reading. All changes of coordinates act by transporting these families. Define

$$
d(\lambda)(v)=\lambda_{Ev}(v^{\otimes t}).
$$

Any functional on $V^{\otimes t}$ gives such a family by restriction. In particular every assignment on $X^\times$ with $s=\dim X\le t$ lifts to one element of $C$. To obtain a point indicator on $X^\times$, take a basis beginning at the desired point and use the homogeneous polynomial

$$
x_1^{t-s+1}\prod_{j=2}^s (x_1+x_j).
$$

Every degree $t$ monomial is the evaluation of a tensor functional on $x^{\otimes t}$. Extend the coordinate forms to $V$ and add the functionals for the desired points. This also shows that the image contains the restrictions of all Boolean polynomials of degree at most $t$ with zero constant term, since a positive-degree squarefree monomial can be padded to degree $t$ by repeating a variable.

## 3. The cancellation on a subspace

We prove that every $h=d(\lambda)$, extended by zero at the origin, satisfies

$$
\sum_{v\in W}h(v)=0\quad\text{for every }W\le V\text{ of dimension }t+1.
\tag{1}
$$

The proof keeps at most $r$ distinct vectors in one tensor. It will be important that we can split a vector in different ways for different summands.

For a word of $t$ vectors spanning at most $r$ dimensions, write its value for the evaluation of its pure tensor by the functional on their span. Coherence permits evaluation in any larger space of dimension at most $b$. A word with a zero entry has value zero.

At depth $j$, $0\le j\le r-1$, fix at most $j$ vectors and one variable $x$ ranging over a space $W_j$ of dimension

$$
s_j=2^{r-1-j}(b-r+1).
$$

Fill the $t$ slots with these fixed vectors and $c<s_j$ occurrences of $x$ in any order. We claim the sum of the values over $x\in W_j$ is zero.

At depth $r-1$, the span of the fixed vectors together with the whole variable space has dimension at most $(r-1)+(b-r+1)=b$. Consequently a single functional evaluates every term of the sum. Extend it linearly to the full tensor power of this span if necessary. The value is a polynomial in the coordinates of $x$ of degree at most $c<s_j$. Its sum over the binary space is zero since each monomial omits a coordinate.

For the induction step, write $W_j=W'\oplus W''$ with both parts of dimension $s_{j+1}$ and $x=x'+x''$. At fixed $x',x''$ all the vectors used in the expansion lie in a common space of dimension at most $j+2\le r$. Expand the $c$ occurrences multilinearly in that space. Each resulting word has $c'$ occurrences of $x'$ and $c''$ of $x''$, with

$$
c'+c''=c<2s_{j+1}.
$$

At least one count is below $s_{j+1}$. Freeze the vector from the other half and sum over the half with the smaller count. The induction hypothesis at depth $j+1$ gives zero for every choice of the frozen vector. This proves the claim. At depth zero all $t$ slots contain $x$ and $s_0=t+1$, proving (1).

## 4. The exact output space

Write each function on $V$ as its unique squarefree polynomial. Equation (1) implies the sum vanishes on all larger spaces. Indeed each point in a higher dimensional binary space lies in an odd number of its hyperplanes, including the zero point. Induct on dimension by summing the hyperplane equations. The sum on a coordinate space indexed by $S$ is precisely the coefficient of $\prod_{i\in S}x_i$, so all coefficients of degree above $t$ vanish. The constant term is zero by the extension convention. The opposite inclusion was proved in Section 2.

By finite-dimensional duality the parity equations on punctured $(t+1)$-spaces generate the annihilator. Since all assignments on punctured $t$-spaces lift, no nonzero equation has rank at most $t$. The point indicator of any nonzero $e$ violates (1) on a space containing $e$. This proves the exact threshold.

## 5. A single component and a single block

We verify the common-lift formulation using Ye's Definitions 38.1–38.3, 39.20–39.21, 58.1–58.3 and 58.7–58.17. To allow unused axes, split $V=Z\oplus Z'$ and let $S=\mathrm{SL}(Z)$ act by the identity on $Z'$. Write $h=\dim Z$ and $\pi_Z$ for projection along $Z'$. Take $h$ sufficiently large, in particular $h\ge t+1$. Use the split cover

$$
G_0=C\rtimes S,\qquad K_0=C,\qquad H_1=J=S.
$$

The same group can be used for the high cover. In the tree of components there is just the root. The group of passing tuples is $C$, the output is $d$, and the operating transports act through $S$. All requirements concerning edges are empty. Use just one physical block with dummy address, no labels, and fresh records the injections $j:E^s\to V$ for $1\le s\le b$. The action on these bare records factors through $S$. The intended reading at $j$ is the functional $\lambda_{jE^s}$ transported to the indicated coordinates. The initial output positions are the nonzero vectors with static bit coefficients.

### Reading a whole map

Put $U=jE^s$, $A=\pi_Z U$, and let $T_A$ be the pointwise stabilizer of $A$ in $S$. The least signed mark at $j$ is $(A,0)$. Indeed the stabilizer projects to $T_A$, and a small signed mark whose pointwise group fixes $A$ must contain $A$ on its primal side. For the latter fact, in any such mark $(P,L)$ and for $v\notin P$ choose $f$ vanishing on $P$ with $f(v)=1$. A nonzero $u$ annihilated by $L$ and $f$ gives a transvection $1+uf$ preserving the mark pointwise and moving $v$. The size bounds below leave room for $u$.

The pointwise group $T_A$ is perfect. In a basis beginning at $A$ it is generated by transvections adding a basis vector to a different basis vector outside $A$, where the vector being changed is outside $A$. Each generator is a commutator using a third direction outside $A$. Equivalently the matrices have the identity on $A$, an arbitrary upper rectangular block and a special linear lower block. The terminal at this record is

$$
D_A=(C\rtimes T_A)^\infty=[C,T_A]\rtimes T_A .
$$

Here $[C,T_A]$ is the span of $gc-c$ for $g\in T_A$ and $c\in C$. To see the equality, quotient $C$ by $[[C,T_A],T_A]$. For fixed $c$ the differences $gc-c$ in that quotient define a homomorphism on $T_A$ since their values are fixed. Perfection kills it, giving $[[C,T_A],T_A]=[C,T_A]$. Thus the first derived group is already perfect.

Since $T_A$ fixes $U$ pointwise, evaluation at $U$ kills $[C,T_A]$. The whole map of $c\in C$ at $D_A$ is its coset modulo $C\cap D_A=[C,T_A]$, so it determines the required reading. This remains true when different records give the same key. The group $C$ normalizes $D_A$ and the quotient $C/[C,T_A]$ is static under $T_A$. The kernel grades therefore have moving count zero. The node rank is $\dim A$, since $T_A$ fixes exactly $A$ on the primal side and zero on the dual side.

### Ancestors and the rank caps

All ancestors of $D_A$ have the form $D_B$ for $B\le A$. Indeed an ancestor projects to a pointwise scalar containing $T_A$, hence is over such a $T_B$ by the fixed spaces just described. Perfection places it inside $D_B$. Its intersection with $C$ contains $[C,T_A]$ and is invariant under $T_B$. The normal closure of $T_A$ inside $T_B$ is $T_B$. In a basis adapted to $B\le A$, permutations of the basis vectors outside $B$ conjugate the available elementary transvections to all those generating $T_B$. These permutations have determinant one over $E$. The intersection therefore contains $[C,T_B]$, proving equality with $D_B$. The converse follows directly from $T_A\le T_B$.

The dummy address gives $D_0=G_0^\infty$ of rank zero. In Ye's Definition 58.7 take $w_0=b$, $R_0=\ell b$, the test increment $\ell b$, and chart cap $R_{\rm chart}=3(\ell+1)R_0$. Require $h\ge100(R_{\rm chart}+1)+100$. Every fresh rank is at most $w_0$. Augmentation closes a list under the ancestors just identified. For any $\ell$ principal keys the sum of their marks has dimension at most $\ell b$ and its node lies below every required ancestor. All movement orbits are singletons since $C$ normalizes every node used. The loop groups are elementary abelian since they are subquotients of $C$.

### Recognition by short tests

At the unique endpoint, test every list of at most $\ell$ principal entries, each an output or a key. Require one element of $C$ to realize the entire list and its prerequisites. A true element always passes. Conversely the singleton tests make each reading well defined at its assigned whole map. For every $U$ use a basis record to recover $\lambda_U$. Different bases give the same functional in ambient coordinates, since they use the same key. For each inclusion $U'\le U$ the two records use at most two keys, so the common lift proves that the restriction of $\lambda_U$ equals $\lambda_{U'}$. The same argument with an output and its line record forces that output to be $\lambda_{Ev}(v^{\otimes t})$. Hence the recovered family belongs to $C$ and its output is exactly the proposed one. This is the recognition condition of Definition 58.17. No assertion that a single element recovers every assigned whole map is needed.

### The initial stars

Prescribe the initial output exactly and leave every later reading free, as in Definitions 58.19, 59.21 and 60.1. Choose $e\in Z^\times$ and prescribe

$$
h_*(v)=\mathbf 1_{\{\pi_Z v=e\}}.
$$

The least mark at $v$ is $(E\pi_Zv,0)$ by the same transvection argument. Thus on a paired frame $X$ in $Z$ the retained outputs have $\pi_Z v\in X^+$. For rank at most $t$ these prescribed values lift to a single element of $C$. If $e\notin X^+$ use zero. Otherwise pull the polynomial from Section 2 back by projection onto $X^+$ through $Z$, extending a basis of $X^+$ to choose the projection. The polynomial has positive degree and vanishes at zero, as required also for vectors of projection zero. A single tensor functional on $V$ now supplies all the retained outputs. Use that same group element for **every** remaining map, including the future keys. It passes every retained augmented list.

There is no global witness. Indeed one may choose a $(t+1)$-space in $Z$ containing $e$, and $h_*$ fails (1). Recognition then excludes a witness. Moreover every output row fixed term by term by a subgroup projecting onto the complementary scalar off $X$ is supported on indices with $\pi_Zv\in X^+$. The complementary scalar has no nonzero fixed vector on its natural space. Hence every such row at rank at most $t$ annihilates $h_*$ while (1) on that space does not. This proves the obstruction also for generation by individually fixed terms on a supported block.

## 6. A simple graph carrying the comparison

First use a finite structure with unary colors and ordered relations of arity at most three. Its base sort is $V$ with the relation $x+y=z$. For $1\le s\le b$ include the anchors $j:E^s\hookrightarrow V$, linked to their ordered basis images by binary relations with the coordinate number recorded. Give the anchors distinct sorts by $s$. Over each $j$ put a fiber with elements

$$
(j,\theta),\qquad \theta\in M_r(E^s)^*.
$$

Link each element to its anchor. Use separate relations for the following two kinds of data.

* In each fiber record the difference between two elements using a binary relation indexed by $s$ and the nonzero difference. Omit equal pairs.
* For each injection $\alpha:E^a\hookrightarrow E^s$ of positive-dimensional spaces, join $(j,\theta)$ to $(j\alpha,\theta\circ\alpha^{\otimes t})$ by the ordered binary relation for $\alpha$. The pullback is restricted to $M_r(E^a)$. Include changes of basis when $a=s$.

An automorphism on $V$ is linear and determines all anchor images. Every linear map in $\mathrm{GL}(V)$ acts by transport of the anchors with unchanged local coordinates. After removing this action an automorphism fixes every anchor. The difference relations force a translation on each fiber, determined by the image of its zero. The second kind of relation makes these translations compatible under all basis changes and inclusions. They therefore give one element of $C$, and every such element acts. The automorphism group is exactly $C\rtimes\mathrm{SL}(V)$. For $s=1$ the fibers are pairs and their translations are the output bits.

Encode the structure by a colored simple graph with one vertex per element, a vertex of the relation color for each true ordered tuple, and separately colored port vertices for the argument positions. Join the tuple vertex to each of its ports and that port to its argument. Each structure automorphism extends uniquely, also for repeated arguments. Conversely the colors and incidence recover all tuples. Finally enumerate the colors by positive integers $i$ and at each vertex of color $i$ attach three fresh pendant paths of lengths $1,2,i+2$. The original vertices are exactly those of degree at least three. The three path lengths recover the color, and the paths have no independent automorphisms. This gives an uncolored simple graph with the same automorphism group.

There are at most $b2^{mb}$ anchors and at most $2^{b^t}$ values per fiber. There are at most $b^2 2^{b^2}$ choices of the injection type and at most $b2^{b^t}$ difference types. The addition relation has $2^{2m}$ tuples. Counting the pairs within each fiber, the restriction tuples and the attached paths gives $\log_2 n=O(mb+b^t+b^2)$. Conversely the rank $b$ anchors alone number at least $2^{(m-1)b}$. For $m$ sufficiently large compared with $b^t+b^2$ this gives $\log_2 n=\Theta(mb)$.

## 7. Scale and scope

For the comparison take the linear action on the base as both top and shared map. The entire group is the envelope and there are no previous private comparisons. The top and shared kernels both equal $C$, and the displacement on the bit pairs is $d$. In this split action a Sylow $2$-subgroup of the kernel is the whole kernel. The standard supported lift $S$ has trivial kernel over its scalar, so the Hall subgroup removed in the corresponding marked construction is trivial. If an individual output must be fixed by the lift, leave one unused axis carrying that output. The projected calculation in Section 5 still applies.

Here are the numerical comparisons with Ye's field parameters. Use $K=\lceil\log_2 n\rceil$ for the comparison scale. The compact linear group acts faithfully on $2^m$ points and has order at most $2^{m^2}$. Take $h=m-1$ or $m-2$. Each fresh record has log orbit at most $mb$ and each output at most $m$, also before restricting the scalar. Thus the conditional orbit hypothesis (58.1) holds. With $q=2$ the width $w=1+K/h$ is $\Theta(b)$, so $w_0$ and $R_0$ above fit the prescribed orders for fixed $\ell$. The full linear group has log order at least $m(m-1)$ by counting ordered bases. For fixed $b,r$, as $m$ grows the heavy threshold $C_{\rm test}\alpha^2K^2$ is smaller than this order on the logarithmic scale once $x$ is sufficiently large compared with $b^2$, since $\alpha\asymp x^{-1/2}$. The lower requirement $\log_2 K\ge c_* x^4$ is compatible by increasing $m$. The support dimension can exceed all fixed chart margins and the entrance threshold of order $\sqrt K$.

These verifications exhibit a common-lift comparison with the required rank and orbit bounds, and an ordinary graph carrying its actions. They do not establish that a particular execution of the earlier graph decomposition produces this literal envelope. A smaller upper bound could exploit restrictions imposed before the one-block tests, or avoid generating the output equations by small supports.

# Finding a decomposition for simultaneous tensor determinants

Fix an odd finite field $k$ of characteristic $p$. For two bilinear tensors $A,B$ of the same format consider all triples of invertible maps satisfying

$$
 H A(x,y)= B(Fx,Gy).
$$

We want the possible $(\det F,\det G,\det H)$ on the same comparison, with witnesses. In particular the triple of ones tests special-linear isomorphism. In natural tensor coordinates the first two determinants are inverted.

**Theorem.** There is a deterministic algorithm taking time

$$
 \operatorname{poly}(N)\,p^{O(d+b)}
$$

on the quadratic equations for this problem, with parameters defined below. Here $N$ includes the equations and the affine output maps. The algorithm **finds its own tree**. It needs neither generators of the automorphism group nor an isomorphism oracle.

* The number $d$ is the largest dimension, over the prime field, of a summand obtained from the common polar form by a canonical linear algebra calculation.
* The number $b$ is the least branch-width of the intersections of residual coefficient spans on those summands. The optimum need not be supplied.
* Both numbers are unchanged by invertible affine reparametrization and invertible linear recombination of the equations. The algorithm also accepts other exact presentations. One can use a presentation by explicit local lists and dispense with the polar form entirely.

Logarithmic $d$ and $b$ suffice for polynomial time. No such bounds are proved on general tensor inputs. This is an informal sufficient result toward [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135).

There are two ingredients. First we find a tree on which small vector sums suffice to express all the local choices. Then we recover determinant information by changing at most two local rules at a time. The latter argument needs both the matrices and their inverses as additive outputs, but puts no rank bound on them.

## 1. Independent choices with a common linear constraint

Write $P=\mathbb F_p$. There are $m$ lists. An entry $x$ of list $i$ contributes a vector $v_i(x)$ in a common $P$-space and a tuple $M_i(x)$ of matrices over $k$. Repetitions are allowed. Choose one entry per list, require

$$
 \sum_i v_i(x_i)=t,
$$

and output $M_0+\sum_i M_i(x_i)$. Require the outputs on satisfying assignments to consist of pairs $(X_j,Y_j)$ with $X_jY_j=1$. For an arbitrary such problem we compute the **coset hull** of the determinant vectors, meaning the least translate of a subgroup containing them, with an empty-set answer if there is no assignment. We retain actual outputs generating the hull. The lists can have arbitrary lengths, and the running time in this version is polynomial in their total description length times $p^{O(b)}$.

For each list let $U_i$ be the span of differences of its constraint vectors. Put $U(S)=\sum_{i\in S} U_i$ and

$$
 f(S)=\dim (U(S)\cap U(\bar S)).
$$

Use an unrooted tree of maximum degree three whose leaves are the lists. An edge measures $f$ on either of its two sides. Let $b$ be the minimum over trees of the largest such value, using zero when there is only one list. Empty lists and instances with at most one list can be treated directly.

A simple general presentation illustrates the scope. Give each scalar variable its own list of possible values. Give each nonlinear term of bounded arity a list of assignments to its arguments. In fresh scalar coordinates require each argument occurrence to agree with its variable by adding opposite signed values from the two lists. In the remaining coordinates add the actual equation contributions, evaluated locally. Charge the outputs to their variable lists when affine. This also works with additional polynomially many bounded-arity gates for intermediate values. The resulting width depends on the chosen presentation. Section 5 gives an alternative independent of a displayed monomial basis.

## 2. Finding the tree

The function $f$ is symmetric, vanishes on the empty set and is submodular. Indeed

$$
 f(S)=\dim U(S)+\dim U(\bar S)-\dim U([m]),
$$

and the dimension of a sum is a submodular set function. Arbitrary connectivity functions admit the [Korhonen–Oum exact branch-width algorithm](https://arxiv.org/abs/2601.04756), with dependence $2^{O(b^2)}$. Here a constant approximation is enough and we use single exponential dependence. We detail the conversion because the values $f(\{i\})$ need not be bounded by one.

**Lemma.** For a nonnegative integer-valued symmetric submodular function $f$ with $f(\varnothing)=0$ and polynomially bounded singleton values, one can find a tree of width $O(b+1)$ in time $2^{O(b)}$ times a polynomial in the input size and the time for a value query.

**Proof.** Use $r_i=\max(1,f(\{i\}))$ copies of element $i$ and let $D(S)$ be the set of all copies of elements of $S$. On the new ground set use

$$
 g(X)=\min_S\bigl(f(S)+|X\mathbin{\triangle}D(S)|\bigr).
$$

This is symmetric and normalized, and $g(\{x\})\le1$. Each mismatch cost is submodular in the two membership bits. Taking minimizing sets for two arguments and using their intersection and union proves submodularity after minimization. Computing $g$ uses ordinary [submodular function minimization](https://doi.org/10.1145/502090.502096) since the mismatch term is modular in $S$ for fixed $X$. A width $b$ tree for $f$ gives one for $g$ of width at most $\max(1,b)$ by expanding each leaf into its copies. A cut internal to one such expansion separates at most $r_i$ copies from the rest and can use $S=\varnothing$ on that side.

Apply [Oum and Seymour, Corollary 5.4 and its proof](https://web.math.princeton.edu/~pds/papers/rankwidth/paper.pdf) to $g$, trying successive positive integer bounds until a tree is returned. At bound $j$ the guarantee is width at most $3j+1$ or a correct conclusion that the optimum exceeds $j$. The variable-parameter cost is $2^{O(j)}$ times a polynomial, as the proof enumerates bipartitions of sets of size at most $3j+1$ with polynomially many other operations and submodular minimizations. Suppress degree-two vertices. Write $K\le3\max(1,b)+1$ for the width bound obtained.

Place each original element $i$ at a median vertex of its copies. Removing that vertex leaves at most $r_i/2$ of these copies in each component. Such a vertex exists by moving toward any component containing more than half. For an edge with copy side $X$, let $S_X$ be the elements placed on that side. If a minimizing set $S$ for $g(X)$ disagrees with $S_X$ on $i$, at least $r_i/2$ copies of $i$ contribute to the mismatch. Changing the membership of $i$ affects $f$ by at most $f(\{i\})$, by submodularity and symmetry. Hence

$$
 f(S_X)\le f(S)+2|X\triangle D(S)|\le 2K.
$$

At any internal vertex $v$ the sum of $r_i$ over elements placed there is at most $6K$. Indeed for each incident edge take the side away from $v$. For every $i$ placed at $v$ this side contains at most half of its copies, and therefore at least the number it contains contributes to the mismatch for that edge, regardless of the minimizing set. Summing over the at most three edges counts all those copies. In fact this gives $3K$, and the stated weaker bound suffices.

Attach separate labeled leaves at the chosen vertices and resolve each high-degree vertex by a subcubic tree. For an edge within such a resolution one side contains at most one of the old incident branches, together with a subset of the labels at that vertex. Its value is at most $2K+6K$ by the singleton change bound. At an old leaf only its own label could have been placed there. Prune unlabeled leaves and suppress degree-two vertices. This yields the required tree. $\square$

## 3. Determinants on a Boolean cube in odd characteristic

Suppose $X_s$ and $Y_s=X_s^{-1}$ are both affine functions of $s\in\{0,1\}^3$. Then

$$
 \prod_{|s|\ {\rm even}}\det X_s
 =
 \prod_{|s|\ {\rm odd}}\det X_s. \tag{1}
$$

Here affine refers to matrix entries in $k$, with independent direction matrices. This identity does not presume that determinants separate into a product of individual contributions.

To prove it put

$$
 J_s=\begin{pmatrix}0&X_s\\Y_s&0\end{pmatrix}=J_0+\sum_i s_i D_i.
$$

These operators interchange the two summands, called plus and minus. From $J_s^2=1$ at all eight vertices,

$$
 D_iD_j+D_jD_i=0\ (i\ne j),\qquad
 J_0D_i+D_iJ_0=-D_i^2 .
$$

Each $D_i^2$ therefore commutes with every $J_s$ and $D_j$. Extend scalars to an algebraic closure and take the simultaneous generalized eigenspaces of the three commuting squares. They respect plus and minus and are preserved by all displayed operators. It suffices to prove (1) separately there, using fixed bases on the two parts, since $J_s$ identifies the parts and the fixed changes of bases cancel in (1).

Write $\alpha_i$ for the three eigenvalues on the current space. On an edge starting at $s_i=0$ put $R=J_{s+e_i}J_s$. On plus its determinant is the ratio of the two determinants being compared. We have

$$
 R+R^{-1}=2-D_i^2.
$$

If some $\alpha_i=0$, every such ratio for that direction is one, since all eigenvalues of $R$ equal one. Otherwise there are distinct $j,l$ with $\alpha_j+\alpha_l\ne0$ by odd characteristic. Take $i$ to be the remaining index. For each edge in direction $i$ let $\epsilon_j=2s_j-1$ and define $\epsilon_l$ in the same way. The odd operator

$$
 U=\epsilon_l D_l^2D_j-\epsilon_j D_j^2D_l
$$

anticommutes with $D_i$ and with $J_s$, using $J_sD_j+D_jJ_s=\epsilon_jD_j^2$. Its square is $D_j^2D_l^2(D_j^2+D_l^2)$, which is invertible. Thus $U$ interchanges the two parts and commutes with $R$. Also $J_s$ interchanges them and conjugates $R$ to $R^{-1}$. Consequently $R$ on plus is similar to its inverse there.

All eigenvalues on plus solve $z+z^{-1}=2-\alpha_i$. For two distinct roots the multiplicities are equal and the determinant is one. For a repeated root the determinant is that root to the dimension of plus. Either way the ratio is independent of the other two bits. This proves (1) by pairing vertices along direction $i$. Different generalized eigenspaces may use different directions.

The restriction on characteristic in this argument matters. Over $\mathbb F_4$ let $\omega$ have order three and take the scalar $X_s=1+(\omega-1)\sum s_i$. Its inverse has the same formula with $\omega^{-1}$, yet the products in (1) are $1$ and $\omega^4$.

## 4. Local replacements suffice

Root the tree by subdividing one edge. For each oriented edge and either component on removing it, group the assignments on that component by their sum of constraint vectors. Keep sums which, when subtracted from $t$, lie in the affine span of the possible opposite sums. The affine span for a set $S$ is the sum of fixed local base values plus $U(S)$, since varying one leaf at a time generates all the differences. The retained sums on an edge lie in the intersection of two affine spaces with direction intersection of dimension $f(S)$. Hence there are at most $p^{f(S)}$ states.

Compute tables in both orientations. For a fixed state store every possible local rule. At a leaf this specifies an entry. At an internal vertex it specifies the states of its other branches, with the required sum. Use direct evaluation for the final root sum. All required tests are linear algebra and addition. A state may be paired with the complementary state when both occur. Any two fillings of such a pair give a full solution. No full solution is lost by the affine-span filters. Pruning and local rules precisely retain all full solutions at the root by induction on subtrees.

Choose one canonical rule for each nonempty state and use it recursively to get a canonical filling. For any fixed state a basic change replaces the canonical filling by one alternative rule, filling its branches canonically. Any filling can be reached by such changes from the top down, choosing the wanted rule before descending into its branches.

We specify polynomially many actual assignments whose determinant vectors generate the coset hull. Use one canonical root assignment. For each basic change on a rooted subtree which occurs in a full solution, take both endpoints with the canonical complementary filling. Include root changes directly. For a nonroot change the complement is itself a tree rooted at the cut and with fixed sum. For each basic change reachable within that complementary tree take the four combinations of the two changes, in any one compatible filling of the remaining leaves. All four exist by disjointness and preservation of the two component sums. Reachability and a compatible filling are found by following the rules from the complementary root state, keeping one path to each reachable state and completing siblings canonically. Thus the selections use only polynomial time in the tables and list lengths.

To verify sufficiency, write determinant vectors additively in the abelian group of nonzero field coordinates. The difference made by the first change with arbitrary complementary filling equals its difference with canonical complement plus a sum of mixed second differences. Indeed reach the desired complement by successive basic changes as above. Each mixed difference is unchanged if we replace the filling of the remaining leaves by the chosen compatible one. The two changed components have fixed sums, so the two possible remaining fillings give an independent third binary choice. All eight total assignments are feasible. The output matrices **and inverses** are affine on this cube by additivity over leaves. Identity (1) gives exactly the claimed invariance. Thus every difference along a path from the canonical root assignment is generated by differences of the selected actual assignments. The reverse inclusion is immediate.

For tensor comparisons the nonempty image is already a coset. Relative to one base comparison $g_0$ the maps $g_0^{-1}g_i$ from the selected comparisons are actual source automorphisms. Their determinant vectors generate the whole difference subgroup by the preceding argument. Search this group of size at most $(|k|-1)^3$ by multiplication and translate by $g_0$. This gives all triples and witnesses. More generally Section 4 computes only a hull for sets without the coset property.

## 5. A presentation obtained without a choice of coordinates

Use the entries of $F,G,H$ and three further matrices, with the tensor equations on basis pairs and equations making the further matrices right inverses. All equations are quadratic. Retain affine output maps to the six matrices. Restrict scalars to $P$, and write the vector equation as $R(z)=0$ on a $P$-space $V$ with values in $W$. The argument also works after exact affine substitutions, for example parametrizing the solution space of all linear equations first.

Let

$$
 T(x,y)=R(x+y)-R(x)-R(y)+R(0),\qquad
 D=\{x:T(x,V)=0\}.
$$

The map $L(u)=R(u)-R(0)$ on $D$ is linear over $P$, and $R(z+u)=R(z)+L(u)$ there. Take a section of $V/D$ in $V$. Let $\pi:W\to W/L(D)$ be the quotient map. On $V/D$ the form $T$ with values in the **original** $W$ is nondegenerate in the sense of having zero common radical.

We describe a canonical orthogonal splitting on $V/D$. The use of adjoints here is related to [Ivanyos and Qiao on algebras with involution](https://arxiv.org/abs/1708.03495). Compute the algebra of linear maps $a$ admitting an adjoint $a^*$ for all scalar coordinates of $T$, that is,

$$
 T(ax,y)=T(x,a^*y).
$$

Solve simultaneously for $a,a^*$ by linear equations. Nondegeneracy gives uniqueness, and symmetry gives an involution reversing products. In the center of this algebra take the self-adjoint part, a commutative unital algebra. Its primitive idempotents give the splitting. For explicit polynomial-time computation take the fixed vectors of $z\mapsto z^p$, a linear operation in the commutative algebra. Simultaneously split the representation space into eigenspaces of a basis of these fixed vectors. Each satisfies $z^p=z$ so it is diagonalizable over $P$, and all commute. The projectors belong to the algebra by interpolation over $P$. These are exactly the primitive idempotents since every idempotent is Frobenius-fixed and consequently scalar on each final part. Distinct parts are orthogonal for $T$ by self-adjointness of their projectors. In dimension zero use the empty decomposition.

Write $V_i$ for these parts, $d=\max_i\dim V_i$, taking zero for no parts. For $x_i\in V_i$ use the chosen section and set $w_i(x_i)=R(x_i)-R(0)$. Orthogonality implies

$$
 R\left(\sum_i x_i\right)=R(0)+\sum_i w_i(x_i).
$$

The lists have constraint contributions $\pi w_i(x_i)$ with target $-\pi R(0)$. Use the optimum width $b$ from Section 1 on these lists. Take a linear right inverse of $L$ on its image and extend linearly to $J:W\to D$. On any feasible choice the full set of parameters is

$$
 -J R(0)+\sum_i\bigl(x_i-J w_i(x_i)\bigr)+u,\qquad u\in\ker L.
$$

Thus the matrix outputs are additive over the lists with a fixed offset. Supply each coefficient of $u$ in a basis as a separate free list with zero constraint contribution. These zero spaces do not increase the width, as their leaves can be attached by subdividing edges. The table sizes per original summand are at most $p^d$. This proves the running time, including preparation of the lists.

Finally, a different section changes $w_i$ only by values of $L$. Invertible linear parameter changes transport the adjoint algebra by conjugation and the radical by the given change. Invertible recombinations of equations change only output coordinates and induce an isomorphism on the residual quotient. A translation in parameter space preserves the polar form. Decompose the shift into the summands and a radical element. On each summand its new list of projected constraint vectors is just a permutation of the old list followed by a constant translation. Thus the difference spans, and hence the two claimed parameters, are unchanged.

## 6. An example with a global relation

Let $r\ge2$, with parameters $x_i,y_i\in P$ for $1\le i\le r$. Impose $x_i y_i=1$ for every $i$ and $\sum_i x_i=0$. Output the diagonal matrix of the $x_i$ and its inverse given by the $y_i$. One scalar equation uses all $r$ variables $x_i$. Nevertheless the automatic splitting finds the $r$ coordinate planes. Indeed the scalar polar form of the $i$th product has radical the sum of all other planes. An adjointable map preserves each such radical and therefore each plane. Conversely arbitrary endomorphisms within the planes have adjoints for the respective nondegenerate pairings, so the central projections are precisely the plane projections and their sums.

We have $d=2$. In the constraint space each list spans its private product coordinate and the common sum coordinate, by taking differences. Thus every proper nonempty cut has $f=1$. Both conclusions persist after dense invertible affine changes of the input variables and dense invertible row operations on the equations. The example illustrates the decomposition of an equation system. The extra sum constraint need not define a transporter coset, so the general conclusion in this example concerns only the hull.

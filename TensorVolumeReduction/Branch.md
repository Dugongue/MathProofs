# Reading tensor volumes across a tree of cuts

We give a sufficient condition for reducing special-linear tensor isomorphism to **one ordinary three-tensor comparison over the same field**. The construction finds its own tree. It allows many moving spaces, large individual generators, and branching interactions. The determinant computation uses a quotient of the exterior space on each side of a cut. Its dimension can be small even when both exterior spaces have superpolynomial dimension.

## The input and the theorem

Use covariant tensor coordinates. For tensors $T,T'$ over $k$, retain the original three-mode comparison and any polynomial-size system of named spaces, vectors, linear and bilinear maps for which every ordinary transporter extends, with the indicated action on the original spaces. A tensor itself can be included by taking its first two dual spaces as inputs to a bilinear map into the third, marking the dual pairings. Below we give a construction from raw tensors. The trivial choice uses only the three spaces and their tensor.

For each mode $W$ of dimension $n$ requiring a volume constraint, use $n$ columns in $W$ defined as follows.

* Use variable groups $x_i\in B_i$ in named spaces, allowing distinct variables in the same space. Their maps $b_i$ are the corresponding system maps. Omit unused variables and mark inclusions of each summand for direct sums. Each column is a matrix product along a word of variables. Start with a fixed vector, multiply successively by matrices whose entries are linear forms in the indicated variable, and apply a fixed output map into $W$. Constants and arbitrary repetitions are allowed. All words and dimensions agree between the inputs. All data have polynomial size in the dense input length $N\ge2$.
* The column rules must intertwine the system maps. If the map on $W$ is $u$, each target column at $(b_i x_i)_i$ equals $u$ times its source column at $(x_i)_i$. It suffices that this hold formally, or pointwise if every variable uses the finite function version below. With mixed representations require a formal identity in the polynomial variables for each assignment of the finite function variables. Require a known assignment giving a basis on the source. The bases inside the matrix products need no transport rules.
* Let $d_i$ count all occurrences of variable $i$ across the columns. Require $\binom{\dim B_i+d_i-1}{d_i}$ polynomial in $N$ for each positive-dimensional variable space. Over $\mathbb F_q$ one may instead require $q^{\dim B_i}$ polynomial, with no degree restriction beyond the size of the words. A group may be a direct sum of several spaces.

Place all occurrences of a variable at one leaf labelled by that variable. Assign a column to the leaf of its last letter. Absorb its output map into the last matrix and its initial vector into the first. Constants can be placed at a dummy leaf. Join consecutive occurrences in each word by an edge weighted by the ceiling of the binary logarithm of the intermediate dimension. Ignore loops and keep parallel edges. For a leaf set $A$ let $S_A$ be the span of the columns assigned there allowing **independent** substitutions at each occurrence, including occurrences outside $A$. Propagating spans along the individual words computes these spaces. Reject if the total span on either input is proper. This is safe since the source assignment transports.

For each input set

$$
 f(A)=\dim(S_A\cap S_{\bar A})+\sum_{e\text{ crossing }A}\mathrm{weight}(e).
$$

**Theorem.** If for each required determinant the branch-width of $f_T+f_{T'}$ is $O(\log N)$, the constrained comparison reduces deterministically in polynomial time to ordinary TI. This means a tree of maximum degree three with the variables as leaves and the stated bound on the value of every edge cut. No tree is needed as input. With a supplied tree one may use the sharper bound below. The result uses field operations and equality tests, with polynomial bit complexity for explicitly presented finite fields. All polynomial bounds and the constant in the width threshold are fixed for the reduction.

The function $f$ is symmetric submodular, zero at the empty set. Indeed the intersection dimension is $\dim S_A+\dim S_{\bar A}-n$ and the dimension of the sum of fixed leaf spaces is submodular. The graph term is a weighted cut. For width threshold $k_0=O(\log N)$ first test all singleton cuts. Then apply the Oum–Seymour approximation in [Korhonen and Oum, Theorem 5.3](https://arxiv.org/pdf/2601.04756#page=9) to the sum function. It gives width at most $4k_0$ in polynomial time under the hypothesis, using the polynomial value oracle. A single leaf needs no search. The algorithm can report outside the stated domain if it certifies width greater than the threshold. A tree it actually finds suffices independently of the optimum.

## The exact exterior space to retain

Take a cut $A$, with $l$ columns assigned inside. Put $S=S_A$, $R=S_{\bar A}$, $I=S\cap R$, $r=\dim I$ and $d=\dim S-l$. If $l>\dim S$ or $n-l>\dim R$, the column determinant vanishes, so reject. Otherwise $0\le d\le r$. Restrict the top wedge pairing to

$$
 \bigwedge^l S \ \times\ \bigwedge^{n-l} R\longrightarrow \det W .
$$

Its rank is **exactly** $\binom rd$. Indeed choose complements to $I$ in both spaces. A left basis wedge survives only if it contains the entire left complement. It uses $r-d$ basis vectors of $I$ and pairs with the unique complementary right wedge including the entire right complement. The surviving matrix is a scaled signed permutation in every characteristic. In particular we can represent the left quotient modulo the pairing kernel by just these surviving basis wedges. For example two subspaces of dimension $n/2+s$ spanning $W$, with half the columns on each side, require only $\binom{2s}s$ entries when $s$ is logarithmic.

For a single leaf use its scalar output directly. Otherwise root the tree by subdividing one edge. Across a cut retain a matrix index for each crossing word edge and the quotient just computed. The sharper sufficient size bound on every cut, separately for both inputs, is

$$
 \binom rd \prod_{e\text{ crossing }A} \dim_e \ \le\ N^{O(1)},
$$

where $\dim_e$ is the actual intermediate dimension. The branch-width hypothesis implies it.

To justify these states, cut each matrix product at the crossing indices. At fixed indices, every inside run contributes a scalar or, when it ends its column, a vector. Project the terminal vector to that column's independent-substitution span by a fixed linear projection acting identically on the span. This leaves the contracted answer unchanged by linearity and makes each individual summand lie in the required span. Wedge the inside outputs in column order and multiply by the scalar factors. At an internal node match the common edge indices of the children and sum over them. Wedge the child contributions with the sign for merging their ordered columns, then pass to the parent quotient. Replacing any child contribution by a representative modulo the pairing kernel leaves the parent class unchanged. Indeed the other child and the exterior of the parent together contribute only wedges in the complementary span of that child.

All required projection coordinates are minors in the adapted bases. Even at a leaf with many completed columns, compute only the surviving minors, directly by determinants. At a leaf the entries are homogeneous polynomials in this leaf's variable, of total degree $d_i$ after multiplying all contributions. Use a division-free determinant algorithm and ordinary coefficient arithmetic through that degree. The number of monomials through degree $d_i$ is at most $(d_i+1)$ times the specified homogeneous count. In the finite function version simply evaluate at every point of $B_i$. Internal products of representative wedges are computed by the same selected minors on concatenated lists. Thus all intermediate tables have polynomial size. At the root the output is the top wedge coordinate, the determinant polynomial $P_T$, or its function on the finite product.

## Enforcing just the determinant

Let $H_i$ be the homogeneous polynomial space of degree $d_i$ on $B_i$, or the full function space on $B_i$ in the finite version. The resulting tree represents $P_T$ as a coefficient tensor in $\bigotimes_i H_i$. Transport on $H_i$ is by substitution with $b_i^{-1}$. Force that action on polynomial spaces by marking duality and all successive multiplications from degree one, whose images span. In the finite version use the algebra of functions with pointwise multiplication and mark the inclusion of linear coordinate functions from $B_i^\vee$. Its primitive idempotents are the point indicators. The resulting permutation of points must agree with $b_i$ since linear functions separate points. In either case mark the scalar field with its unit and multiplication.

The computational tree may have redundant states. Here is the required intrinsic replacement. Regard each subtree as a multilinear evaluation on the leaf dual spaces with output in its state space. From the leaves up compute the span of possible outputs, using the bilinear transitions on bases of the two child spans. From the root down compute the span of possible outside functionals, starting at the scalar output and composing with the transition against a basis of the sibling span. At each edge divide the output span by the annihilator of its outside functionals. The transitions descend since every outside test of the parent combined with a sibling value is an outside test of the child. The quotient is exactly the image of contraction of the full coefficient tensor by the inside dual factors, as a space of tensors on the outside. This follows by evaluating a state against all outside inputs. Both passes are polynomial.

Keep the induced linear leaf maps and bilinear transitions as named maps, with rigid scalar output. Any transportation of the coefficient tensor induces isomorphisms on the contraction images making these maps commute. Conversely composing the named maps forces that transportation. A zero target tensor or differing intrinsic dimensions reject since the source has a nonzero value. Finally

$$
 P_{T'}((b_i x_i)_i)=\det(u)\, P_T((x_i)_i).
$$

Equality under substitution therefore imposes exactly $\det(u)=1$, including in the function version. Attach the separate trees to the **same** original system for all required modes. There is no independence assumption on their witnesses.


## An explicit choice on raw inputs

First compress to intrinsic supports, rejecting unequal corresponding ranks and deciding zeros directly. A deficient mode needs no determinant condition because any support map extends with arbitrary determinant on an unused direction. For a full mode $V$ pick a different mode $V_j$ and compute

$$
 E=\{X\in\operatorname{End}(V): X_iT=Y_jT\text{ for some }Y\in\operatorname{End}(V_j)\}.
$$

This is an algebra by composition in opposite orders on the two modes. One may instead take the transpose algebra on $V^\vee$, inverting the determinant under study. The tensor transporter conjugates these algebras. Let $J$ be the kernel of the trace pairing $\operatorname{tr}_V(xy)$ on $E$. Require $J^{\dim V}V=0$. The trace identity makes $J$ a two-sided ideal. Form $B=J/J^2$ and $C=V/JV$. These calculations, including the choices of partner and dualization, can be tried in fixed order. Name $E,J$, their inclusions, the multiplication and action, the powers, and all needed quotient maps. Every transporter extends to these data.

Take two variable groups, the images of complete ordered frames of $B,C$, respectively, with arbitrary vector entries permitted. Omit empty groups. In level $t$ use words of $t$ letters from the first group acting on one letter of the second. Their values modulo $J^{t+1}V$ span $J^tV/J^{t+1}V$ at the original frames, by definition of ideal powers. Select a basis greedily, starting at level zero and prefixing retained words by every generator letter for the next level. Discarded suffixes can always be replaced modulo the next power, so only polynomially many candidates are examined. Use the source lists also on the target. Take as outputs the classes in these successive quotients. Their direct sum has the same dimension as $V$. Any change of lifts adds a term one level deeper, so these are equivariant column rules computable by matrix products using arbitrary linear sections.

For precision about volume, identify the direct sum with $V$ by concatenating lifted quotient bases in level order and expressing them in the original coordinates. Use on that sum the transported graded action conjugated by these identifications. Its determinant equals the original determinant because the original map is block triangular in the lifted bases. Thus the theorem applies to the direct sum with exactly the original volume. The construction needs no splitting respected by the original transporter.

A useful separate consequence follows over **varying explicitly presented finite fields**. With $b=\dim B$ and $c=\dim C$, suppose each constrained mode admits the above nilpotent trace kernel and

$$
 q^{b^2+c^2}\le N^{O(1)}.
$$

Put both frames together in a single leaf and use the function version. This gives a deterministic polynomial many-one reduction from these raw inputs with no restriction on the number, widths or multiplication tables of their layers beyond the stated tests. One can always use $B=0,C=V$ directly when $V$ is small enough. For example take the multiplication tensor of a truncated free associative algebra on $b$ generators over a fixed finite field of characteristic $p$, with words of length $b^2$ and higher killed and $b$ any positive multiple of $p$. Its dimension $1+b+\cdots+b^{b^2-1}$ is one modulo $p$. The regular trace of multiplication by an element is the dimension times its constant coefficient, since positive-degree multiplication is nilpotent. The relevant partner algebras are regular or opposite regular after dualizing the two input modes. Indeed $X(x)y=Z(xy)$ forces common left multiplication by setting $y=1$ and then $x=1$, and the other input gives right multiplication. Thus the test has generator dimension $b$, top dimension one and unbounded depth. The same bound applies to arbitrary finite-dimensional local associative unital algebras with residue field $k$, dimension prime to $p$ and the displayed frame bound, by the radical filtration and the same regular trace calculation.

## Packing the named data

For completeness here is an elementary packing argument. Replace linear maps by bilinear maps with one scalar argument and vectors by maps from the rigid scalar line. Form a space $D$ with one master summand per named space, private copies of the two arguments of each operation, and a fresh line $ke$. Make a table $X\times Y\to Z$ on three copies of $D$ with $ed=de=d$. Put each operation on its private pair into its master output and set other unspecified products to zero. On each of $X,Y$ prescribe all summands and graphs identifying private copies with masters. For an equivalence $(F,G,H)$ of such tables preserving the prescriptions, write $\alpha,\beta$ for the scalars on the fresh lines. The unit identities yield $H=\alpha G=\beta F$. The common normalized map $H/(\alpha\beta)$ respects the graphs and exactly the named operations. Conversely every system isomorphism extends with both scalars one.

Realize the table as the products of arrows $X:a\to b$ and $Y:b\to c$ into $Z:a\to c$ in a unital algebra, writing products in traversal order. For each prescribed $U\subseteq X$ add a private sink $s$, a line $b\to s$ and $X/U:a\to s$ with the natural quotient product. For each $U\subseteq Y$ use a private source $s$, a line $s\to b$ and $Y/U:s\to c$ likewise. Add distinct positive numbers of loops at the vertices, from one through the vertex count. All other arrow products vanish. Use orthogonal vertex idempotents acting by endpoints and summing to one. Triple arrow products vanish so the multiplication is associative. The arrow ideal $R$ is the radical because its cube vanishes and the quotient is a product of fields. The diagonal corners of $R/R^2$ distinguish the vertices by loop counts. The transported vertex idempotents $f_i$ can be conjugated to the designated $e_i'$ since $\sum_i f_i e_i'$ intertwines them and is a unit modulo $R$. The off-diagonal corners now recover the table and the auxiliary product kernels give its prescriptions. Conversely the quotient maps and arbitrary matching loop bases extend the table equivalence.

An ordinary TI comparison of the two multiplication tensors gives $H(xy)=F(x)G(y)$ with invertible linear maps. Substituting the unit shows $F(1),G(1)$ are units by finite dimensionality. Then $H(xy)=H(x)H(1)^{-1}H(y)$, so $H(1)^{-1}H$ is a unital algebra isomorphism. Every such isomorphism also gives a tensor comparison. All constructions have polynomial size and early decisions can use fixed yes and no pairs.

The theorem supplies a sufficient condition with explicit width and local-size bounds. On an unrestricted free mode one could use a separate variable for every basis column and the identity as its word. At a balanced cut both spans would then be the full mode, and the retained exterior space would be exponential. This choice does not give an unrestricted reduction.

# When every cut has the same price and one more location restores hardness

Consider a symmetric tensor whose $d$ inputs can be grouped among several locations. We compare three resources.

1. On a cut, a message space of dimension $r$ represents the tensor as a sum of $r$ products of functions linear on the two grouped input spaces. The least dimension is matrix rank, by rank factorization. Its base-two logarithm is the two-location bit price at unit distance.
2. On a tree, each edge has its own message space, and each vertex has an arbitrary local tensor. Contract the edge indices. This permits different bases on different links.
3. A single shared index of size $r$ broadcasts a common label to all locations in the algebraic sense that the tensor is a sum of $r$ products, one factor per location per label. Allowing limits gives ordinary border rank after grouping. A grouped factor can be any vector on that entire block.

These are costs of multilinear representations. No claim about unrestricted interactive Boolean protocols follows from identifying an edge dimension. The placement interpretation uses the normalization of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (November 2026). For tree tensor ranks see [Ye and Lim, *Tensor network ranks*](https://www.stat.uchicago.edu/~lekheng/work/tnr.pdf). The amplification below takes inspiration from the tensor product argument in OpenAI, *The Tate conjecture for divisors in positive characteristic* (December 2026). It requires no arithmetic conjecture or theorem from that work.

## 1. The placement theorem

Use the smooth hypersurfaces of the [accompanying proof](Tensor.md), with $d=2s+1\ge3$, a simple graph with adjacency matrix $A$ of order $n$ and at least one edge, and symmetric tensor $T_A$ represented by
$$
 z^d+\sum_i\sum_{j=0}^{2s-2}\binom dj\mu_j x_i^{d-j}z^j
       +\binom d2 z^{d-2}x^\top A x .
$$
The binary choice has $\mu_j=1$ for $j\in\{0,s-1\}$ and zero otherwise. The only moment hypothesis for the cut calculations is invertibility of $H=(\mu_{i+j})_{0\le i,j<s}$ with the indicated zero diagonal of $A$. Work over $\mathbb C$ or $\mathbb R$ for real data.

**Theorem.**

* For every cut with smaller side of size $a$, the exact message dimension is
$$
 \rho(0)=1,\qquad \rho(1)=n+1,\qquad
 \rho(a)=na+2\quad(2\le a\le s).
$$
Every tree achieves all its edge minima simultaneously. At $k$ grouped copies replace $\rho$ by $\rho^k$. Thus the entire collection of these prices, even at every power, is independent of the graph for given $n,d$.
* If one location receives a strict majority of slots and the remaining $a$ slots are partitioned arbitrarily, the shared-index **border** cost is exactly $\rho(a)$. At every grouped power it is exactly $\rho(a)^k$.
* Whenever the locations can be merged into blocks of sizes $1,s,s$, the shared-index border cost retains the NP-hard constant gap of the accompanying proof. This includes the separated placement. In the complex case all the hard inputs may be symmetric binary arrays defining smooth projective hypersurfaces with good reduction at 2. For the stronger real affirmative guarantee use the moment choices there.
* For cubics and quintics these rules exhaust the placements. For $d=5$ any partition with parts at most two can be collected into $1,2,2$. For $d=3$ the only placement without a majority is $1,1,1$. In higher degrees the rules leave other cases, for example $3,2,2$ in degree seven.

In particular moving **one slot** of $1,s,s$ to a neighboring block gives a majority. The separated three-location problem has a constant hardness gap, while the two-location result after the move is the explicit number $\rho(s)$. For any fixed cost assigned to each edge of any tree, the sum of costs times logarithmic message dimensions is given by the cut formula. Optimizing over a specified collection of trees can depend on that collection and the placement, but for given $n,d$ it receives no graph information from these prices.

### Computing the cut

For $1\le a\le s$ put $b=d-a$. Treat $a$ slots as rows and $b$ slots as columns. Repeated ordered tuples with the same counts give identical rows. Besides the row $z^a$ there are $na$ possible rows $x_i^{a-j}z^j$ for $j<a$ with only one non-$z$ index type. All rows using distinct $x$ indices vanish except those with just two non-$z$ entries, which are multiples of the single row supported at the column $z^b$. This gives the upper bound.

Use columns $x_i^{b-\ell}z^\ell$ with $0\le\ell<s$. They have at least two non-$z$ entries. On the $na$ rows the resulting matrix is block diagonal, with each block the first $a$ rows of $H$. It has row rank $na$. For an edge $ij$ the column $x_i x_j z^{b-2}$ vanishes on all those rows and is nonzero on $z^a$. For $a\ge2$ the row $x_i x_j z^{a-2}$, supported at $z^b$, adds another dimension, since it vanishes on the displayed columns. This gives the formula. Matrix rank multiplies under tensor product.

For completeness, root a tree whose nodes carry the locations, allowing empty nodes. For each subtree take the image of the flattening obtained by contracting all slots outside it. This subspace has dimension the edge rank and is contained in the tensor product of the child subspaces with the local physical space. Indeed the tensor belongs to each such child subspace times all remaining factors. In bases adapted to the child subspaces the intersection is exactly the product of the restrictions. Expand each subtree basis in these product bases and expand the tensor at the root. These coefficient tables realize the tree, and cutting any edge proves the matching lower bound, even in a limit.

### Why a majority suffices

Only the upper bound for separated small slots needs proof. Contractions of the large block give symmetric forms of degree $a$ on the other side, lying in
$$
 \operatorname{span}\left(z^a,\ x_i^j z^{a-j}\ (1\le j\le a),\
                           z^{a-2}x^\top A x\right)
$$
for $a\ge2$. The cases $a=0,1$ follow directly. We show that this space is a limit of spans of $na+2$ pure powers. By the cut calculation it has exactly this dimension.

Change the diagonal of $A$ to make the quadratic $q$ nonsingular, without changing the indicated span. Over the reals take a sufficiently large positive diagonal to make it positive definite. Choose $n+1$ spanning linear forms $v_i$ with $\sum_i v_i=0$ and $\sum_i v_i^2=q$. For instance realize the quadratic as the pullback of the sum of squares on the hyperplane of zero coordinate sum. This restriction is nonsingular in characteristic zero. Use the $n+2$ powers
$$
 z^a,\qquad (z+\epsilon v_i)^a\quad(1\le i\le n+1).
$$
First differences divided by $a\epsilon$ give all first derivatives in the limit. Summing the differences and dividing by $\binom a2\epsilon^2$ gives $z^{a-2}q$. For each axis add $a-1$ fixed powers $(z+t x_i)^a$ at distinct nonzero $t$. Modulo the constant and first derivative, the remaining coefficient matrix in degrees two through $a$ is invertible by Vandermonde after removing nonzero factors. Thus $n+2+n(a-1)=na+2$ powers suffice. Each desired basis element is a limit of explicit linear combinations of the powers. Absorb the coefficients into the arbitrary large-block factors. This represents the original tensor in the limit, and merging any remaining small locations preserves the bound. Taking tensor products and using the multiplicative cut lower bound proves exactness at every power.

## 2. Why independent hard messages add even when terms can mix

Take graphs $A_1,\ldots,A_L$, of orders $n_i$, with the same moment choices, and take the direct sum of the $T_{A_i}$ in all modes. Group its modes into $1,s,s$. The lower bound is
$$
 \underline R\left(\bigoplus_{i=1}^L T_{A_i}^{[1,s,s]}\right)
 \ \ge\ \sum_{i=1}^L\left(n_i s+b_K(A_i)\right),
 \qquad
 b_K(A)=\min_{S,D}\big(n-|S|+\operatorname{rank}_K(A_{SS}-D)\big),
 \tag{1}
$$
where $D$ is diagonal. Use ordinary complex border rank or real Euclidean border rank with the corresponding field $K$. We identify the grouping of a direct sum with the direct sum of groupings by dropping unused mixed-block coordinates. This makes no general additivity assumption about border rank.

Here is the compression responsible for (1). Contract the singleton mode only in the $x$ coordinates, independently in each block. In each $s$-slot group retain the tuples $x_j^{s-\ell}z^\ell$ for $0\le\ell<s$ using the private $z$ and axes of that block. In the row group keep **one** extra direction, the sum of the private $z^s$ tuples. All the surviving mixed entries between distinct blocks are zero. Normalize the leading columns by the separate copies of $H^{-1}$ and subtract the reference value of the extra row times the leading rows. With $N=\sum n_i$, $A=\bigoplus_i A_i$ and $e$ the last basis vector of length $s$, this gives the single pencil
$$
 M(y)=\operatorname{diag}(y)\otimes I_s,\qquad
 w_j(y)=((Ay)_j-y_j(A\mathbf1)_j)e^\top H^{-1}.
$$
The leading block has size $Ns$. If the rank budget is $Ns+h$, the normalized decomposition argument of [§1 of the accompanying proof](Tensor.md) gives a plane of dimension at least $N-h$ on which $w(y)M(t)=w(t)M(y)$. Briefly, after normalizing at a nearby generic reference the approximating blocks are $P D(y)C$ and $pD(y)C$ with $PC=I$, $D$ diagonal. The kernel of $pD(y)(I-CP)$ has codimension at most $h$, and commuting diagonals give the identity there. It passes to a Grassmannian limit. The identity forces $(Ay)_j$ proportional to $y_j$ on every coordinate of the plane's support. Removing the other indices and correcting the diagonal therefore costs at most $h$. The cost $b_K$ adds exactly by splitting the retained set and diagonal over the blocks. This proves (1).

In particular for $L=1$ the lower bound used by the hard negative instances is already present at $1,s,s$. The affirmative upper bound in the accompanying proof uses pure powers, so it works before any grouping. This proves the remaining placement claim in §1. More generally the same negative lower bound adds over independent blocks even if a different shared label can mix all blocks in every factor. For the affirmative graphs each block needs at most its own affirmative budget $r_i$, by summing those decompositions. The comparison holds for any refinement of the three locations, by merging local factors on the lower-bound side.

## 3. Rank fractions and noisy message labels

One can protect this separation against a sum of unwanted tensors whose individual **matrix** ranks are small at suitable locations. No bound on their own three-way border ranks is needed. We first isolate the linear algebra.

Use three label spaces $K^D$ and put $\Delta_I=\sum_{i\in I} e_i\otimes e_i\otimes e_i$ for $I\subseteq[D]$. Each location can also have a payload space. For an error tensor take its support dimension on one label space alone, flattening that label against *everything* else including its own payload. This is the least dimension of a subspace of the label space containing that factor of the tensor. It is matrix rank, with no restriction on the other factors.

**Label lemma.** Given
$$
 Y=\Delta_I\otimes B + \sum_j E_j
$$
with factors grouped by location and with $E_j$ having label support dimension $h_j$ at some location of its own choosing, local linear maps on the labels alone recover at least
$$
 L=\max(0,|I|-\sum_j h_j)
$$
independent copies of $B$, exactly. Here and below recovery of zero copies denotes a vacuous assertion.

For one error, quotient its selected label space by its support. The images of the surviving coordinate vectors indexed by $I$ span dimension at least $|I|-h_j$. Select an independent subset of those images. At each of the other locations project onto precisely the matching coordinates, and at the selected location send the independent images to that same coordinate basis. The desired part has returned to diagonal form and the error is zero. The label support dimension of any other error cannot increase under any of these label maps. Repeat. Nonzero diagonal weights on the desired labels can likewise be absorbed by rescaling. The same proof works with a different payload $B_i$ for every diagonal index if the maps never touch payloads, in which case the retained subset determines the output.

**Power amplification.** Let the labels have $k$ slots of common size $D_0$. In each slot $\ell$ the desired label is diagonal on $I_\ell\subseteq[D_0]$, so the retained fraction before errors is $\prod_\ell p_\ell$, where $p_\ell=|I_\ell|/D_0$. For each unwanted alternative $j$ let its label tensor be a product $\bigotimes_\ell W_{j\ell}$, with any joint payload $B_j$. Pick one of the three locations for this alternative and put
$$
 q_{j\ell}=\frac{\operatorname{rank}\operatorname{Flat}_{\text{chosen location}}(W_{j\ell})}{D_0}.
$$
The choice may vary with $j$ and is fixed across slots for that $j$. With corresponding label factors grouped, the unwanted support dimension is at most $D_0^k\prod_\ell q_{j\ell}$ by Kronecker multiplicativity. Thus the fraction of clean copies recovered is at least
$$
 \left(\prod_\ell p_\ell-\sum_j\prod_\ell q_{j\ell}\right)_+
 \ \ge\ \left(1-\sum_\ell(1-p_\ell)-\sum_j\prod_\ell q_{j\ell}\right)_+ .
 \tag{2}
$$
The same bound holds for arbitrary joint errors obeying those label-support upper bounds. This is why multiplication applies before summation. Expanding a power of a sum may introduce many mixed alternatives that must all be charged.

For instance, with full diagonal signal and at most $\exp(\alpha k)$ wrong alternatives each having fraction at most $q<1$ in each slot, the lost fraction is at most $\exp(-k(\log(1/q)-\alpha))$ for $\alpha<\log(1/q)$. The correct label may also lose $o(1/k)$ fraction per slot and still retain $1-o(1)$ overall. A fixed fractional loss per correct slot would instead decay exponentially. A large single flattening of an arbitrary desired tag would not imply this diagonal conclusion. The simultaneous matching of the three labels is used in the proof.

## 4. A hardness theorem after optimal erasure

For a three-location tensor $Y$ with $D$ labels at each location and arbitrary payload spaces define
$$
 C_t(Y)=\min_{E}\underline R(Y-E),
$$
where $E$ is a sum of errors with total label support dimension at most $t$, charging each error at its chosen location. This is a minimization over *all* choices of the disturbances, including those most favorable for compression. It is also exactly the smallest border rank after applying arbitrary label quotient maps whose kernel dimensions sum to at most $t$.

To verify equality, for any allowed $E$ quotient each label by the sum of the supports charged there. The quotient kills $E$ and cannot increase border rank. In reverse, choose linear sections of the three quotients and let $P_1,P_2,P_3$ be the resulting idempotents on labels, extended by identity on the remaining factors. The tensor $(P_1P_2P_3)Y$ has precisely the quotient's border rank by restriction in both directions. The difference from $Y$ is
$$
 (I-P_1)Y+P_1(I-P_2)Y+P_1P_2(I-P_3)Y .
$$
Each summand costs at most the corresponding kernel dimension. This proves the equality, and the minimum exists since the attainable costs are integers.

**Exact erasure law.** If $0\le t\le D$ and $B$ is any three-location payload, then
$$
 C_t(\Delta_{[D]}\otimes B)=
 \underline R\big(\Delta_{[D-t]}\otimes B\big).
 \tag{3}
$$
The label lemma gives the lower bound, and erasing $t$ coordinate directions at one location attains it. Thus using arbitrary linear combinations across messages, and distributing the losses among the parties, cannot improve upon simply deleting whole messages. No additivity conjecture enters (3).

**Hardness consequence.** For any polynomially bounded positive label count $D$ and any prescribed computable-in-polynomial-time loss budget $0\le t<D$ of polynomially bounded value, the constant-gap promise of §1 transfers to $C_t$ on the inputs
$$
 Y=\Delta_{[D]}\otimes T_A^{[1,s,s]} .
$$
Here $D$ is also chosen in polynomial time as a function of source size. Use the threshold $(D-t)r$. In the affirmative case the upper bound comes from adding $D-t$ separate decompositions. In the negative case (3) and (1) give a lower bound of $(D-t)(ns+b_{\mathbb C}(A))$, strictly greater than $\gamma_d(D-t)r$ on the constructed inputs. The same argument yields the stronger real-versus-complex distinction with the corresponding moment choices. Even the optimum after losing all but one message in total label dimension has this hardness.

These inputs arise by grouping the symmetric direct sum of $D$ copies of the same smooth form. Drop mixed-label coordinates within each grouped block since the tensor is zero there. The direct-sum form remains smooth, including modulo 2, since the gradient vanishes only if every block vanishes. Its symmetric array stays binary in the binary family. Every original nonempty proper mode cut has rank $D\rho(a)$, by disjoint row and column supports. Thus the hardness is compatible with a completely explicit common tree cost, and the quotient result concerns the labels in the grouped representation.

A further consequence holds for actual corrupted data. Suppose $Y$ differs from $\Delta_{[D]}\otimes B$ by errors of total cost at most $u$, and allow a further loss budget $t\ge u$ with $u+t<D$. Then
$$
 \underline R(\Delta_{[D-u-t]}\otimes B)
 \ \le\ C_t(Y)\ \le\
 \underline R(\Delta_{[D-t+u]}\otimes B).
$$
For the lower bound charge both sets of errors. For the upper bound undo the original errors and use (3) with the remaining budget. Hence the negative-to-affirmative separation ratio on the graph promise is greater than
$$
 \gamma_d\frac{D-u-t}{D+u-t}.
$$
For $u=o(D)$ and $t=u$ this approaches the original gap factor. In (2) charge missing diagonal labels as errors too, so exponentially many low-fraction wrong alternatives can be covered by this estimate. These are rank and support guarantees. They require no small norm, but a tiny norm alone does not imply small label support.

The results separate two issues. A tree transports all mode cuts efficiently using the calculated dimensions. A common label shared by three locations has to support the same choices at all three ends, and the graph constraint survives in that requirement even under the preceding erasures.

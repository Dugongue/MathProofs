# Gluing recursive realizations over fiber products of local rings

Let $A_1,\ldots,A_t$ be commutative local rings with specified common residue field $k$. Put
$$
R=A_1\times_k\cdots\times_k A_t.
$$
An element of $R$ is a tuple with common residue. A behavior consists of scalar answers on all observed ground terms of a fixed finite sorted signature. A realization uses one finite free module per sort, multilinear operations and linear observations.

**Theorem 1.** Suppose the projected behavior over each $A_i$ has a realization with ranks $n_{i,s}$ at sort $s$. Write $r_s$ for the Hankel rank of the common residue behavior at that sort. Then there is a free realization over $R$ with simultaneous ranks
$$
n_s=r_s+\sum_{i=1}^t(n_{i,s}-r_s). \tag{1}
$$
The same bound holds simultaneously on prescribed tree bonds if the branch realizations use those layouts and one takes the residual Hankel ranks of the partially expanded operations.

**Theorem 2.** Suppose every branch is Artinian Gorenstein of Loewy length at least three. Let $D_i$ denote the largest number of generators needed by an ideal of $A_i$. For realizations over $R$ the sharp worst-case factor relative to individual Hankel inner ranks is
$$
D_1+\cdots+D_t.
$$
This holds even for a single unary transition with one constant and one observation. The same sharp factor occurs on stars relative to individual flattening inner ranks. In particular the factor can be arbitrarily large even when all the branches are principal ideal rings.

Here the Hankel matrix pairs terms with observed one-hole contexts by substitution, and inner rank is least free factorization size, taking the supremum on finite submatrices. Formula (1) saves one copy of the common residue realization for every branch beyond the first, including when residual reachability and observability are both lost in the given models.

## 1. Sharing the residue states

At each sort of the reduced $i$-th realization let $F_i$ be its state space over $k$, $P_i$ the span of ground evaluations and $K_i\subset P_i$ the common kernel of context functionals there. The quotient $P_i/K_i$ is canonically the row space $V$ of the residue Hankel matrix. A term value maps to its row, giving a well-defined surjection with the indicated kernel. Operations descend because inserting an operation with fixed reachable siblings into a context gives a context on the remaining input. Thus on these quotients every branch induces the same operations and observations.

Choose bases realizing
$$
F_i=V\oplus K_i\oplus E_i,\qquad P_i=V\oplus K_i
$$
and lift the changes of bases to $A_i$. A matrix invertible modulo the maximal ideal is invertible over the local ring. Suppress sort indices when unambiguous. The common residue space to be constructed is
$$
F=V\oplus\bigoplus_i K_i\oplus\bigoplus_i E_i.
$$
Let $S_i$ contain all these summands except the $E_j$ with $j\ne i$, and let $\pi_i:S_i\to F_i$ keep just $V,K_i,E_i$.

Choose a common residual transition on each tuple of basis vectors by the following rules.

* If no argument belongs to an $E_j$, use the common quotient operation for the $V$ component. For each $K_i$ component take the corresponding component of the $i$-th operation after applying $\pi_i$ to every argument. Set all $E_i$ outputs to zero. This also specifies constants.
* If exactly one distinct index $i$ occurs among the $E$ arguments, use the $i$-th operation on the projections, with output in $V\oplus K_i\oplus E_i$.
* If two different $E$ indices occur, take zero.

For observations use the common quotient observation on $V$, zero on the $K_i$, and the branch observation on $E_i$. These choices preserve each $S_i$ and intertwine its operations with the $i$-th reduced realization under $\pi_i$. In the first rule this uses closure of $P_i$ and the fact that $K_i$ is exactly the invisible subspace on reachable inputs. In the second rule only $S_i$ imposes a requirement. The third rule is unconstrained.

Now lift over $A_i$ in these same coordinate blocks. On tuples in the coordinate submodules $S_i$ require the projected entries to agree **exactly** with the given branch operations on the projections and require zero outside $S_i$. Lift the other entries arbitrarily subject to the chosen common residue. The preceding verification guarantees consistency. Impose the corresponding observation conditions. These lifts for all $i$ give arrays over $R$. By induction the evaluation in branch $i$ stays in $S_i$ and projects to its given state, so every observation agrees in every branch. Equality in $R$ is coordinatewise. The ranks are (1).

For internal bonds, insert a separate sort at every prescribed internal edge of an operation tree and one label at every local vertex, oriented toward the output. Each original term has a unique expansion and every complete observed term in the expanded signature contracts to an original term. Apply the construction to the resulting realizations and retain the local arrays. Ordinary tree tensors use the same argument with slot basis labels at leaves and scalar output at the root. This proves Theorem 1.

## 2. Upper bounds from the individual branches

For a commutative Artinian local ring $A$ of Dilworth number $D$, every submodule of $A^b$ needs at most $Db$ generators. Project onto one coordinate and proceed by induction on the kernel. This bound passes to subquotients. A Hankel matrix of finite inner rank $b$ therefore has a row module generated by at most $Db$ rows. Indeed any finite row list is faithfully detected on a finite set of columns by the descending chain condition on its span, intersecting coordinate kernels. Hence each such span has length at most $b\ell(A)$ by the finite submatrix factorization. The bound on length gives finite generation and a final faithful finite restriction gives the generator bound by taking a minimal generating subset modulo the maximal ideal.

Operations on the row modules descend by one-hole substitution. Lift their values on chosen tuples of row generators to free coordinates and extend multilinearly. Projection to the row modules intertwines evaluations. Thus the free ranks $Db$ suffice simultaneously with the appropriate $b$ at each sort, also after expanding prescribed layouts. For more detail see [the Dilworth realization factor](../DilworthRealizationFactor/README.md).

Let $b_{i,s}$ be the branch inner ranks and $b_s$ the inner ranks over $R$. Projection of any factorization gives $b_{i,s}\le b_s$. By Theorem 1 the required ranks are bounded by
$$
\sum_i D_i b_{i,s}-(t-1)r_s\le b_s\sum_i D_i.
$$
The individual bounds can be improved before gluing whenever a stronger branch theorem is available. For example the [square-zero Hankel theorem](../SquareZeroHankelRealizations/README.md) permits replacing $D_i$ by one on an Artinian branch whose radical has square zero.


## 3. Packing a branch identity into one radical coordinate

For each branch put $\mathfrak m_i=\operatorname{rad}(A_i)$ and take a nonzero socle generator $e_i$. There exist lists $u_{i,a},v_{i,a}\in\mathfrak m_i$ of length $D_i$ with
$$
u_{i,a}v_{i,b}=\delta_{ab}e_i. \tag{2}
$$
For $D_i>1$ choose a proper ideal $I$ attaining $D_i$ and representatives $u_{i,a}$ of a basis modulo $\mathfrak m_i I$. The annihilator quotient
$$
\operatorname{ann}(\mathfrak m_i I)/\operatorname{ann}(I)
$$
pairs perfectly with this basis space by multiplication into the socle. Indeed along a composition series from zero to $A_i$ passing through the two ideals, each reversed annihilator step has length at most one by multiplying by a representative of a generator of the ideal step. The total length forces equality at every step. This gives the required dimension, and injectivity into the socle-valued dual follows by the definition of annihilator. Lift the dual basis to obtain (2). No dual lift is a unit because it kills another nonzero $u_{i,a}$. For $D_i=1$, write $h_i$ for the least exponent with $\mathfrak m_i^{h_i}=0$. A nonzero product from $\mathfrak m_i\mathfrak m_i^{h_i-2}$ belongs to the socle. Both factors are radical as $h_i\ge3$, and unit scaling gives (2).

We can regard all these radical elements as elements of $R$ supported on one branch. Products across different branches are zero. In particular a diagonal matrix listing $e_i$ exactly $D_i$ times per branch has inner rank one over $R$.

## 4. One sequence forcing the sum of all costs

Choose distinct monic irreducibles $f_i\in k[X]$ of a common degree $l$, all different from $X-1$. For infinite fields take linear factors. Over a finite field of size $q$ take a sufficiently large prime $l$. All $q^l-q$ elements outside the ground field in the extension of degree $l$ have degree $l$, yielding $(q^l-q)/l$ choices.

Put $g_i=f_i^{D_i}$ and $m_i=lD_i$. In $k[X]/(g_i)$ let $\lambda_i$ extract the coefficient of $X^{m_i-1}$ in the reduced representative. The scalar sequence
$$
c_{i,j}=\lambda_i(X^j),\qquad j\ge0,
$$
has annihilator ideal $(g_i)$ for the forward shift. Indeed any nonzero residue of degree $a$ pairs nontrivially with $X^{m_i-1-a}$ under $\lambda_i$ of the product. Thus a polynomial annihilating the sequence is zero modulo $g_i$.

Consider the sequence over $R$ whose $i$-th branch is $e_i c_{i,j}$, using the canonical residue scalar action on the socle. Its Hankel inner rank is at most $l$. To see this, first factor each scalar Hankel matrix over $k$ through $m_i$ coordinates by pairing the powers of $X$ with the product functional. Group these coordinates into $l$ groups of $D_i$. In each group lift the left factors arbitrarily to $A_i$ and sum them against the $u_{i,a}$. On the right lift and sum against the $v_{i,a}$. Equation (2) gives precisely the socle multiple of the desired group contribution. Both new factors have zero residue, so they can be combined branchwise in the same $l$ free coordinates over $R$.

In a rank-$b$ realization with one constant, one unary operation and one observation, the monic characteristic polynomial $P$ of the transition gives a recurrence of degree $b$ by Cayley–Hamilton. Its reduction in $k[X]$ annihilates every $c_i$, since multiplication on each nonzero socle generator detects exactly the residue scalar. Thus
$$
b\ge\deg\prod_i g_i=l\sum_i D_i.
$$
The upper bound of Section 2 proves equality and also proves the Hankel inner rank is exactly $l$. For a sufficiently large residue field it is one.

The saving in (1) can also be sharp with common residue rank one. Add the constant sequence $1$ to the example. Any recurrence reduces to a multiple of $X-1$. Applying the extra shift polynomial $X-1$ to the recurrence removes the constant sequence and shows that each $g_i$ divides $(X-1)\bar P$, hence divides $\bar P$ by coprimality. Thus the minimum rank is at least $1+\sum_i m_i$. In branch $i$ a lift of the $m_i$-dimensional multiplication-by-$X$ system with the observation scaled by $e_i$ realizes its socle sequence. Adjoin one coordinate for the constant sequence. The same lower bound branchwise shows the ranks $1+m_i$ are minimum, and (1) gives precisely the joint lower bound.

## 5. Stars with every flattening of inner rank one

Put $D=\sum_i D_i$ and choose $h$ with $\operatorname{rad}(R)^h=0$. Use a star with $m>\max\{D(h-1),h\}$ leaves, each of physical dimension $D$. Form the diagonal tensor with coefficient $e_i$ on the $D_i$ labels belonging to branch $i$. Every nontrivial flattening has inner rank one by (2), since it is the same diagonal matrix padded by zeros up to permutations.

If every leaf had bond rank less than $D$, at each leaf choose an input nonzero modulo the radical but with message zero modulo the radical. Mark one coordinate where that input is a unit. Some coordinate is marked at least $h$ times. Use those inputs on $h$ such leaves and the marked basis vector everywhere else. The central value vanishes by nilpotence, whereas the tensor gives a unit multiple of a nonzero $e_i$. Thus a bond of rank at least $D$ is unavoidable, and identity leaves attain this bound. This proves Theorem 2. $\square$

# The Dilworth number is the sharp simultaneous realization factor over Artinian Gorenstein local rings

Let $R$ be a nonzero commutative Artinian local ring with maximal ideal $\mathfrak m$ and residue field $k$. Define its Dilworth number by
$$
D=\max_{I\triangleleft R}\mu(I),\qquad \mu(M)=\dim_k M/\mathfrak m M
$$
for finite modules. Thus $\mu(M)$ is the least number of generators, since spanning modulo $\mathfrak m$ suffices by nilpotence. The maximum exists by finite length. The inner rank of a matrix over $R$ is its least free factorization size. For an infinite matrix use the supremum of inner ranks over finite submatrices.

**Main theorem.** For any such ring, finite Hankel inner ranks suffice for a free tree realization with every state rank at most $D$ times its own Hankel inner rank, simultaneously. The same guarantee holds for prescribed internal transition bonds and for all edges of an ordinary tree tensor network compared with their individual flattening inner ranks.

If $R$ is Gorenstein, meaning $\dim_k\operatorname{ann}(\mathfrak m)=1$, the factor $D$ is best possible separately in each of the following settings.

1. A single sort with one constant, one unary transition and one scalar observation.
2. A single sort with binary multiplication, even for behaviors realized by associative commutative multiplication.
3. A finite tensor on a star, comparing all leaf bonds simultaneously.

In every sharp example the relevant individual Hankel or flattening inner ranks are **one**. Consequently, among Artinian Gorenstein local rings, exact free realization at the separate lower bounds for every instance is equivalent to being a principal ideal ring, already for the unary problem and separately for the star problem.

## 1. The universal upper bound

Every submodule of $R^b$ needs at most $Db$ generators. Project onto the last coordinate, lift a minimum generating set of the image ideal and apply induction to the kernel. The same bound holds for any subquotient of $R^b$, by taking preimages before projecting.

Consider a sorted signature of constants and finite-arity operations with scalar observations on specified sorts. A behavior gives answers on observed finite ground terms. Its Hankel matrix $H_s$ on sort $s$ pairs terms of that sort with observed contexts having one hole of that sort by insertion. A finite free realization evaluates operations multilinearly and observations linearly. Thus it factors every Hankel matrix through the corresponding state space.

Suppose $H_s$ has finite inner rank $b_s$. The entire row module $B_s$ is finitely generated. In fact for any finite list of rows the generated module has finite length, so some finite set of column evaluations is injective on it. Choose coordinates successively decreasing the intersection of their kernels until zero. By the finite matrix factorization the length is at most $b_s\ell(R)$. This uniform bound prevents a longer strictly increasing chain formed by adjoining rows. Select finitely many generating rows and a faithful column set for their span. Applying the subquotient bound to this finite restriction gives
$$
\mu(B_s)\le D b_s.
$$

All operations descend to the row modules. Indeed a relation among rows still gives zero in any observed context after inserting one operation with the other children fixed, because the resulting expression is a one-hole context. Extend multilinearly. Choose a surjection from a free module of rank $\mu(B_s)$ onto each row module. On every tuple of free basis inputs lift the resulting operation value arbitrarily to the output free module, then extend multilinearly. Use the induced observations composed with the surjections. Projection to row modules commutes with every evaluation, proving the simultaneous bound. No splitting of a module surjection is needed.

For prescribed tree layouts insert a fresh sort at each internal transition bond and a separate operation label at each local vertex, oriented toward the output. Use the Hankel ranks of the resulting partial-operation sorts. The original observed terms are in bijection with the expanded observed terms by contraction of the inserted trees. Finiteness on original sorts implies finiteness at the new sorts. In a partial operation, expand each complete child term in its finite row generators. This preserves every completed answer by the one-hole relation, so finitely many partial tuples generate the new rows. A free realization in the expanded signature is exactly a collection of local arrays with the chosen bonds.

For an ordinary tensor on a finite tree, orient edges toward a root. The partial assignments on a subtree are the terms at its outgoing edge and the complementary assignments are the contexts. Use separate labels for the basis choices at every physical slot. The corresponding row modules are exactly those of the flattenings. At the root take the scalar answer directly. The same lift construction gives the claimed simultaneous bound.

## 2. A rank-one identity matrix with a socle coefficient

Assume from now on that $R$ is Gorenstein. Fix a nonzero $e\in\operatorname{ann}(\mathfrak m)$ and identify the socle with $k$ by this generator. Take an ideal $I$ attaining $D$ and elements $u_1,\ldots,u_D$ representing a basis of $I/\mathfrak m I$. There exist $v_1,\ldots,v_D\in R$ such that
$$
u_i v_j=\delta_{ij}e. \tag{1}
$$

To see this, take a composition series of ideals from $0$ to $R$ through $\mathfrak m I$ and $I$. If $A\subset B$ is one step, multiplication by a representative of a generator of $B/A$ embeds $\operatorname{ann}(A)/\operatorname{ann}(B)$ into the socle. Each such quotient has length at most one. The full annihilator chain goes from $R$ to $0$ in exactly $\ell(R)$ steps, so all these lengths are one. Hence
$$
\dim_k \operatorname{ann}(\mathfrak m I)/\operatorname{ann}(I)=D.
$$
Multiplication maps this quotient injectively into the socle-valued dual of $I/\mathfrak m I$, therefore bijectively. Lift the dual basis to obtain (1). In particular $eI_D$, with $I_D$ the identity matrix, has inner rank one.

## 3. Sharpness already for a single sequence

Give the unary term of depth $j\ge0$ the value
$$
a_j=\begin{cases} e & j=D-1,\\0 &\text{otherwise}.\end{cases}
$$
Its Hankel matrix $(a_{i+j})_{i,j\ge0}$ is the reversed identity of size $D$ times $e$, extended by zero rows and columns. Formula (1) gives inner rank one.

A realization of state rank $b$ would have $a_j=\lambda M^j x$ for a $b$ by $b$ matrix over $R$. If $b<D$, the first $b$ answers vanish. Cayley–Hamilton over the commutative ring forces every subsequent answer to vanish, a contradiction. Rank zero is excluded directly. The shift on $D$ coordinates starting at the first basis vector, with observation $e$ times the last coordinate, attains rank $D$.

Thus failure of exact Hankel realization can occur without any branching, compatibility across several sorts, or dependence on a prescribed network layout.


## 4. Sharpness for binary products

Use $D$ constants and one binary product. An observed term gives $e$ if every leaf has the same label and zero otherwise. This is realized by the coordinate idempotents of $R^D$, coordinatewise multiplication, and $e$ times coordinate sum.

Every term contributes either the zero row or a row indexed by its common label. A context either selects a single label, selects none, or, for the bare observation, selects all. Hence the Hankel matrix is assembled by row and column combinations from $eI_D$. Its inner rank is one.

Let $\mathfrak m^h=0$ with $h\ge1$. In any free realization of smaller rank the constant states are dependent after reduction modulo $\mathfrak m$. Choose lifted coefficients $c_i$ of such a dependence with some $c_j$ a unit. Their combination $x$ of constant states belongs to $\mathfrak m$ times the state space. In a fixed product tree evaluate $h$ leaves at $x$ and one further leaf at constant $j$. Multilinearity forces zero since $\mathfrak m^h=0$. Expanding into constant terms gives the observed value $c_j^h e\ne0$. This proves the lower bound even for competitors without associativity or commutativity.

## 5. Sharpness for independent leaf bonds

Let $m>D(h-1)$ with $m\ge3$ and consider the $m$-way tensor on $D$ coordinates at every site with entries
$$
T_{i_1\ldots i_m}=
\begin{cases}
e & i_1=\cdots=i_m,\\
0 & \text{otherwise}.
\end{cases}
$$
Every nontrivial flattening consists of $eI_D$ padded by zeros up to permutations. Thus every individual inner rank is one. A star with identity leaves has every bond rank $D$.

Suppose all leaf bonds in some star realization had ranks less than $D$. At each leaf choose an input vector whose reduction is nonzero but whose leaf message lies in $\mathfrak m$ times the bond module. Mark one coordinate where that input is a unit. Some coordinate $j$ is marked at least $h$ times. Since $m\ge h+1$ whenever $D\ge2$ and $h\ge2$, take $h$ such inputs and put the $j$-th basis vector at every remaining site. The center contracts to zero by nilpotence, whereas the specified entry rule gives $e$ times a unit. For $D=1$ the lower bound is immediate from nonvanishing. This proves the sharp simultaneous factor even when each leaf is independently designed.

## 6. Consequences and scope

The equivalence with principal ideal rings follows from $D=1$ exactly when every ideal is principal. The factor is unbounded even with $\mathfrak m^3=0$. For any $d\ge1$ take the $k$-algebra with basis $1,x_1,\ldots,x_d,e$, relations $x_i x_j=\delta_{ij} e$, and all products of $e$ with the radical zero. Its socle is $ke$ and its radical needs $d$ generators. Every proper ideal containing a nonzero linear part contains $e$ by multiplication, so needs at most $d$ generators. The remaining proper ideals lie in $ke$. Thus $D=d$.

The Gorenstein qualification on sharpness matters. Over arbitrary local rings with radical square zero the [exact Hankel theorem](../SquareZeroHankelRealizations/README.md) gives simultaneous factor one even if the radical needs many generators. For background on the module invariant see [Local-global properties of the Dilworth number](https://arxiv.org/abs/2612.17244).

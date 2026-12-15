# Counting tensor witnesses in every power and the exact cost of affine queries

For a family of binary tensors, full subrank is guaranteed and the single-copy count of normalized witnesses over a field is either two or three. In every positive grouped power, distinguishing the two possibilities by queries that test arbitrary unions of affine subspaces of codimension at most $w$ takes **exactly** $\lceil n/w\rceil$ queries on a hidden $2n$-bit parameter. The same answer holds for the parity of a Smith multiplicity. We specify the query access precisely below. The result is about information from the parameter, with no runtime lower bound for an explicitly supplied tensor.

Three ingredients enter. The normalized rank-one section is the one used for *Exact tensor subrank and polynomial feasibility over a field*. The integer presentation extends the pairing argument in *Counting colorings at fixed prime, scale and accuracy*. The query argument uses freezing and degree drop from Lance Fortnow, *An Oracle Where No #P Function f Has P^f = P^NP* (December 2026), which credits the proof to an AI system in Kolin Huang's open-math-results archive. Here the queries can constrain dense linear combinations of input bits. We give all three arguments.

## 1. The product of normalized sections

Let $W$ be a space of symmetric matrices with a distinguished index $0$. Over a commutative ring take a submodule of symmetric matrices and, after a change of scalars, use the span of the images of its generators. Put

$$
 X(W)=\{x:x_0=1,\ xx^\top\in W\}.
$$

Equivalently one may use a symmetric matrix of corner one with all two-by-two minors zero. Its column zero determines the matrix by the minors involving the corner.

**Product theorem.** For $W,V$ as above, write $W\boxtimes V$ for the span of the Kronecker products. Then

$$
 X(W\boxtimes V)=\{x\otimes y:x\in X(W),\ y\in X(V)\}
$$

with unique factors, naturally over every commutative ring. Indeed $zz^\top$ in this span is unchanged by transposing either pair of indices separately. Against the corner this gives

$$
 z_{ij}z_{00}=z_{0j}z_{i0}.
$$

Taking both second indices zero restricts $zz^\top$ to a member of $W$, and similarly for $V$. The two axes thus give the factors, and the reverse inclusion is multiplication. These formulas commute with ring maps. For split submodules the membership equations represent affine schemes and the formulas give a scheme isomorphism, including nilpotents. In particular over a finite ring the count in power $k$ is exactly the $k$th power of the count. No multiplicity for rescaling appears.

Here is a construction realizing any Boolean circuit. Use a variable for every input and gate, with equations $x_i^2=x_i$, AND as multiplication, NOT as $x_i+x_j=1$, and output one. Fix any parameter bits by equations. Use the symbols $0$ for the distinguished constant-one index and $i>0$ for wire indices. For each product in the equations use two fresh positive occurrence indices, even for a square. In detail write the equations as $uv=w\cdot1$, $u\cdot1+v\cdot1=1\cdot1$, equality of products with a constant, or $u\cdot1=0$. In the first row of a symmetric matrix copy the entry of each wire to all its occurrences, and copy the corner for the literal one. At the designated off-diagonal pairs require equal entries for equal products, entries $(s,t,s+t)$ for an addition, or a zero entry for a zero test. All other positive-index entries are free. These rules define $W$ by split linear equations. In $xx^\top$ with $x_0=1$ the first row forces the copies and the pair equations give exactly the circuit equations.

Take a tensor whose third slices are a basis for $W$. There is a binary basis of matrix ranks at most two. Use one first-row and matching column pattern per independent first-row variable, with all other entries zero. Write $P_{ij}=(e_i+e_j)(e_i+e_j)^\top$. For each common pair parameter sum the two $P_{ij}$ where it occurs, using separate parameters for the two inputs of an addition. Their supports are disjoint within each sum. Use $P_{ij}$ for each remaining free positive pair and $E_{ii}$ for every positive diagonal. Off-diagonals and the first row recover all coefficients except the diagonal corrections, then the diagonals recover those too. The construction has polynomial size.

Over a field the tensor has full subrank, meaning restriction by three linear maps to the diagonal tensor of size equal to the matrix side, exactly when $X(W)$ is nonempty. The first two maps must be invertible by flattening ranks. Pulling back the diagonal slices gives rank-one matrices in $W$ with left and right vectors each forming a basis. Some left vector has nonzero zeroth coordinate. Symmetry forces the right vector proportional, and dividing by the corner gives a witness. Conversely a normalized witness together with the positive coordinate vectors gives a basis whose outer squares are available. Use the inverse basis in the first two modes and select these slices in the third. A positive instance remains full in every power by tensoring the maps. The product theorem counts normalized points, not all triples of restriction maps.

Over any field the idempotent wires are bits, with unique gate extensions. Over arbitrary rings the Boolean coordinate algebra before circuit constraints is the product of one copy of the base ring per bit assignment, by the complementary idempotents $x_i,1-x_i$ in each variable. Each wrong gate or pin on a bit assignment has some residual $1$ or $-1$, so the quotient retains precisely the accepting factors.

## 2. An integer matrix with a degree bound independent of the power

Use the original $m\ge1$ Boolean wires including gates, without the auxiliary occurrences. Let $C$ be the number of satisfying assignments including the pins. Fix $k\ge1$, $b\ge2$. We give an integer matrix with cokernel

$$
 (\mathbb Z/b\mathbb Z)^{C^k}
 \quad\text{in every degree } d\ge\lceil m/2\rceil+1. \tag{1}
$$

The matrix may have exponentially many rows. The bound on degree does not assert polynomial size.

Use commuting degree-one variables $Y_{uv}$ indexed by ordered words $u,v\in\{0,\ldots,m\}^k$. Denote the all-zero word by $o$. Start with the following homogeneous relations.

* Impose symmetry and all two-by-two minors of $Y$.
* In one entry one may exchange $u_j,v_j$ in any one lane $j$. If the two letters in a lane coincide and are positive, replace one by zero. In both cases equate the two entries.

In a degree-$s$ monomial there are $2s$ word slots. The minors and symmetry allow any permutation of whole words, since words can be exchanged within one pair or between pairs. To swap two letters in just one lane, bring their slots together as one pair, swap in that lane, then undo the whole-word permutation. Repeated nonzero letters in each lane can therefore be reduced to one. The quotient in degree $s$ is spanned by lists $(S_1,\ldots,S_k)$ of subsets of $[m]$ of sizes at most $2s$, with zeros filling all unused slots.

Evaluate on $k$ arbitrary bit assignments by interpreting each entry as the product of the indicated bits in their respective lanes, with letter zero read as one. The relations vanish. The spanning elements evaluate to inclusion indicators on the product of Boolean lattices. For $2s\ge m$ all subsets occur and the matrix is triangular with unit diagonal in inclusion order. Thus the quotient is integrally the space of **all** integer functions on assignment tuples. In particular there is no hidden torsion in this step.

Now impose linear forms for the circuit constraints in each lane. Represent a product of two wires by the corresponding single entry with zeros in all other lanes, padding shorter products by zero letters. Use $Y_{oo}$ for one, and add the relation $bY_{oo}=0$. The integer matrix has one row per degree-$d$ monomial and columns the coefficient vectors of the relations multiplied by all monomials of complementary degree. In degrees $d-1$ and $d$ the function-space description holds. Multiplying by each new form acts pointwise between these spaces. A failing tuple has a unit residual, and at a satisfying tuple the residual ideal is exactly $(b)$. This proves (1). The integral presentation also describes the projective scheme before imposing $bY_{oo}$. Indeed in all degrees from the stated bound on, the quotient is the full product of $C^k$ copies of $\mathbb Z$, and multiplication by $Y_{oo}$ acts as the identity in evaluation coordinates. Thus the irrelevant ideal has a power contained in $(Y_{oo})$, so the entire projective scheme is covered by that one chart. Its degree-zero localization is exactly the product ring, by the direct limit under this multiplication. The same description holds after arbitrary base change since each graded presentation is a cokernel and the evaluation maps are integral isomorphisms. In particular the projective construction has no additional points or infinitesimal structure at infinity.

With the relation $bY_{oo}=0$ restored, in particular $b=2$ yields exactly $C^k$ Smith entries equal to two and all others equal to one, counting one entry per row.

## 3. Freezing affine queries

Over a finite field $\mathbb F$ a width-$w$ test asks membership in any union of affine flats of codimension at most $w$. The empty union is allowed. The input is hidden and no other information about it is provided. Cost counts yes-or-no tests along a worst path of a deterministic adaptive tree. There is no bound on the description length of a test.

**Simulation theorem.** If a function on $\mathbb F^N$ has a polynomial representation of total degree at most $D$ with values in the field and a height-$q$ tree of width-$w$ tests, it has an ordinary field-linear measurement tree using at most $D$ batches of at most $qw$ rows each.

Work inside the current affine domain. At each node, if some accepting flat meets the domain, intersect with that flat and go right. Otherwise go left unchanged. This gives a constant flat of relative codimension $c\le qw$. Use affine coordinates $(x,y)$ making the flat $x=0$ with $c$ normal coordinates, and query all of $x$ in parallel, subtracting known constants as needed. In these coordinates reduce polynomials by $z^{|\mathbb F|}=z$ in each variable, which never raises degree. The reduced representative is unique by successive univariate interpolation. For $D>0$, coefficients of pure $y$ monomials of degree $D$ are independent of $x$ and vanish at $x=0$ by constancy. Thus every parallel fiber has degree at most $D-1$. Restriction preserves test width. Induction proves the claim, with constant functions costing zero.

## 4. A sharp family

Let the parameter be $(x,y)\in\mathbb F_2^n\times\mathbb F_2^n$. Form a Boolean circuit with these pinned inputs and a free two-bit selector. Accept selectors $00,01$ always and $10$ just when $x\cdot y=1$. Reject $11$. AND and NOT suffice and the circuit has linear size. Thus $C=2+[x\cdot y=1]$. In every positive power the tensor has full subrank. The parity of its normalized point count over $\mathbb F_2$, and also the parity of the number of twos in (1) for $b=2$, equal $x\cdot y$. Even exact counting on this family is equivalent to that bit.

**Exact query cost.** For every $w\ge1$ the cost of any of these three tasks (the two parities and exact normalized counting) is $\lceil n/w\rceil$.

A constant flat for the dot product has dimension at most $n$. Indeed taking mixed differences in its direction space shows that the space is totally isotropic for the nondegenerate form $x\cdot y'+x'\cdot y$. It is contained in its orthogonal complement. Freezing therefore gives $qw\ge n$.

Conversely partition the pairs into blocks of size $t\le w$. One test per block recognizes dot product zero there. For every subspace $U$ of $\mathbb F_2^t$ take the flat $U\times U^\perp$ on that block, unrestricted elsewhere. Each has codimension $t$, and their union is the zero set since one can take $U$ spanned by the first vector. Add the block answers modulo two after complementing them. This proves the bound even for nonadaptive upper bounds. A flat here may mix many bits, so treating each test as a disjunction of short coordinate patterns would give a weaker model.

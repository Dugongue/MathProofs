# A single variable entry can encode the halting problem in tensor rank

**Theorem.** Fix a totally real number field $K$, including the case $\mathbb Q$, and a computably enumerable set $E\subseteq\mathbb Z$. There is a fixed three-tensor $T(t)$ over $\mathbb Z[t]$ with **one entry $t$ and every other entry in $\{-1,0,1\}$**. It has a fixed number $r$ of slices, linearly independent over every field at every specialization. For every unital subring $R\subseteq K$, every $c\in R$ and every positive integer $a$,
$$
 \operatorname{rank}_R(T(c)^{\otimes a})=r^a
 \quad\Longleftrightarrow\quad c\in E.
$$
At one copy the only ranks are $r$ and $r+1$. Rank over a ring means the minimum number of simple tensors in an exact sum over that ring. Powers group corresponding modes together.

At the same time the **entire polynomial family** has a decomposition of length $r$ over each of the following coefficient rings, with $t$ still indeterminate.

* $\mathbb R[t]$ and $\mathbb Z_p[t]$ for every prime $p$.
* $A[t]$ for every nonzero commutative ring $A$ with identity of positive characteristic.
* $\mathbb Z[\sqrt q][t]$ for one fixed prime $q$ with $\sqrt q\notin K$.

Consequently the threshold can be undecidable in fixed format even with exact local solutions everywhere and a fixed quadratic extension supplying optimal decompositions. At every power the minimum returned catalyst size in each mode over $K$ is one on members and two on nonmembers. Every local topological border rank reaches the flattening bound, even using simultaneous approximations with rational coefficients at any finite set of places of $\mathbb Q$ when $c$ is rational.

The simultaneous subring statement uses the **preprint result** of [Bhargava and Burungale, Corollary 1.1(1)](https://arxiv.org/pdf/2612.08971#page=2). The tensor construction itself applies unconditionally to any integral polynomial system with a parameter. We give the reduction in full.

## 1. Equations with uniform local solutions

By [Davis, Putnam, Robinson and Matiyasevich](https://www.scholarpedia.org/article/Matiyasevich_theorem) there is a finite system of integral polynomial equations in $x$ and witnesses whose integer projection is $E$. The natural-number version suffices by representing integers as differences and nonnegative variables as sums of four squares. Use the cited Corollary 1.1(1) to constrain each original variable, including $x$, to be an integer. Its additional witnesses can themselves be taken integral on integers. Thus for the resulting system $F(x,v)=0$ we have
$$
 \{x\in K\mid\exists v\ F(x,v)=0\}=E,
$$
and every member has integral witnesses. No explicit bound on the number of variables of the preprint's polynomial is needed. For $E$ contained in the nonnegative integers one may equivalently require $x$ to be a sum of four squares over the integers before imposing these constraints.

Choose distinct primes $q,l$ unramified in $K$ with $q\equiv1\bmod 8$ and $l\equiv1\bmod 8q$. Existence follows from Dirichlet's theorem and finiteness of ramification. The polynomial
$$
 G(w)=(w^2-q)(w^2-l)(w^2-ql)
$$
has no root in $K$ by odd valuation at a prime above $q$ or $l$. It has a root over $\mathbb Z[\sqrt q]$, over $\mathbb R$, and over every $\mathbb Z_p$. Indeed at $q$ use $l$, at $l$ use $q$ by quadratic reciprocity, and at every other odd prime at least one of the three units is a square modulo $p$. The roots lift since the derivative of the chosen quadratic is a unit. At two, $q$ is a square since $q\equiv1\bmod 8$. An odd root modulo $2^s$ for $s\ge3$ can be adjusted by $2^{s-1}$ to toggle the next square digit, giving a convergent sequence. Reducing the local roots modulo prime powers and using the Chinese remainder theorem gives a root over every positive-characteristic ring by its structure map.

Add a variable $b$ and impose
$$
 b^2=b,\qquad bx-tb=0,\qquad bF(x,v)=0,\qquad (1-b)G(w)=0.
$$
Over $K$ the only possible branch is $b=1$, forcing $x=t$. Every $c\in E$ gives integral solutions at $t=c$. Over a ring with a root of $G$, take $b=0$ and $x,v=0$, independently of $t$.

Keep $bx-tb=0$ as a distinguished equation. Convert all others into quadratic equations using fresh variables at arithmetic gates and retaining the outputs as variables. Generate constants from zero and one by additions and subtractions. To add two equal operands first introduce a fresh copy of one of them. Thus each equation has coefficients $0,\pm1$ after like terms are collected. New variables are determined by the old ones.

## 2. From equations to a one-entry tensor

Let $I$ index all variables and an extra symbol $u$ for the constant one. Introduce a matrix $H$ and use its coordinates on $I^2$ as placeholders for products. Replace $v_i v_j$ by $H_{ij}$, $v_i$ by $H_{iu}$ and $1$ by $H_{uu}$. Include the equations $H_{iu}=H_{ui}$ for variable indices. The distinguished equation uses specifically
$$
 H_{xb}-tH_{bu}=0.
$$
Write the resulting list of forms as $\sum_{ij}d_{hij}H_{ij}$ with equation indices $h\in J$. Denote the distinguished index by $h_*$.

On rows and columns labelled by the disjoint union of $\{0\},I,J$, use the following slices, with $E_{ij}$ denoting a matrix unit.

1. $D=E_{00}+E_{u0}+E_{0u}$, and $E_{i0},E_{0i}$ for each variable $i$.
2. For every ordered pair $i,j\in I$ put $J_{ij}=\{h:d_{hij}\ne0\}$, using polynomial coefficients before specialization. Include
   $$
   P_{ij}=\Big(e_i+\sum_{h\in J_{ij}}e_h\Big)
          \Big(e_j-\sum_{h\in J_{ij}}d_{hij}e_h\Big)^{\mathsf T}.
   $$
3. Include every unit in $(I\cup J)^2$ touching $J$ except the diagonal units $E_{hh}$ for $h\in J$.

The list has length $r$ independent of $t$. The entry $00$, the variable entries on its row and column, the entries on $I^2$, and then the extra unit positions give a triangular minor of determinant one in the slice flattening. Its span satisfies
$$
 H_{u0}=H_{0u}=H_{00},\qquad H_{h0}=H_{0h}=0,\qquad
 H_{hh}=-\sum_{ij}d_{hij}H_{ij}.
$$
These identities characterize the span over any coefficient ring by matching the same positions in order.

Only $P_{bu}$ depends on $t$. Apply the same invertible integer row operation throughout, subtracting row $b$ from every row in $J_{bu}$. It sends the first vector of $P_{bu}$ to $e_b$. Its second vector has entry precisely $t$ at $h_*$, and all other entries belong to $\{-1,0,1\}$. On every other $P_{ij}$ the first vector had only zeros and ones, so the new entries are still $0,\pm1$. The units and $D$ have the same bound. This is the required tensor $T(t)$, and the operation can be undone over every ring.

## 3. Exact rank at every power

Given a solution, form a vector $z$ with coordinates one at $0,u$, the solution values at the variables, and zero at every $h\in J$. The matrix $zz^{\mathsf T}$ belongs to the span by the identities and has coefficient one at $D$. Replacing $D$ by it is an invertible change of slice basis. All slices in the new list are outer products, giving a decomposition of length $r$ using the inverse change of basis in the third mode. This argument works over rings, also with $t$ indeterminate. The original $D$ is a sum of two simple matrices, giving the unconditional one-copy upper bound $r+1$.

Conversely work over $K$, undo the row operations and suppose a power has rank $r^a$. Its slice space is the tensor power of the original span, with dimension $r^a$. It must have a basis of rank-one matrices from the decomposition, as their span contains the whole slice space and has dimension at most $r^a$. Some such basis matrix has nonzero entry on the all-zero row and column because $D^{\otimes a}$ does. Fix all but one pair of letters there and normalize that entry to one. The result is a rank-one matrix in the original span. It is the outer product of its pivot column and pivot row. Both have value one at $u$ and zero on $J$. Thus $H_{hh}=0$, all linearized forms vanish, and $H_{iu}=H_{ui}$ identifies their variable values. This recovers a solution.

For any subring $R$ a decomposition extends to $K$, and on members integral solutions already give the required decomposition. Over any nonzero coefficient ring the lower bound follows by reduction to a residue field and the triangular minor. This proves the rank assertions.

## 4. Consequences for approximation, cancellation and effectivity

For rational $c$ fix any finite list of places of $\mathbb Q$. At each one the tensor has a length-$r$ decomposition. Approximate all the factor coordinates simultaneously by rationals. This uses only weak approximation. For example clear denominators at the selected finite places, impose ordinary congruences for the desired precisions, and if the real place is present use an arbitrarily large extra denominator coprime to those primes, choosing the numerator in the resulting arithmetic progression. By continuity this proves simultaneous topological border rank $r$, and similarly $r^a$ at powers. A nonzero minor excludes smaller limits. No claim about convergence of factors to a common rational tuple is involved.

Write $\Delta_r$ for the diagonal tensor with $r$ unit entries. A catalyst $C\ne0$ permits a restriction
$$
 \Delta_r^{\otimes a}\otimes C\longrightarrow T(c)^{\otimes a}\otimes C
$$
by three linear maps, grouping like modes. A length-$r$ decomposition is a restriction from $\Delta_r$. Let $M$ be multiplication in the free quadratic algebra $\mathbb Z[\sqrt q]$, in the basis $1,\sqrt q$. Apply the decomposition over $\mathbb Z[\sqrt q][t]$ at the desired power, replacing each scalar in the first map by its multiplication matrix and in the other two by its transpose. This gives a restriction over $\mathbb Z[t]$ with $M$ returned unchanged. Indeed on the multiplication tensor the actions of three such blocks with scalars $\alpha,\beta,\gamma$ equal multiplication by $\alpha\beta\gamma$ on the output alone, by evaluating on the two inputs. This catalyst has support dimension two in each mode over $K$.

Suppose conversely one of the three support dimensions of a working catalyst over $K$ is one. Let $P$ be its third slice space. All its nonzero matrices then have the same rank $s$. If either of the first two supports has dimension one then $s=1$, and otherwise $\dim P=1$. Write $W$ for the original slice span before the row operation. The first two maps carry the block diagonal space of $r^a$ copies of $P$ onto $W^{\otimes a}\otimes P$, since the third map gives containment of this target in the image and the dimensions agree. The all-zero pivot block projects the target onto $P$. Some generator supported on one source block therefore has image with nonzero pivot block. This image has rank at most $s$ and its pivot block has rank $s$.

Apply common row and column maps to every block making the pivot block $I_s$ by an invertible minor. Every compressed block is a scalar multiple of $I_s$, either because $s=1$ or because $\dim P=1$. Hence the resulting matrix is $H\otimes I_s$ with $H\in W^{\otimes a}$, of total rank $s$. This forces $H$ to have rank one with pivot entry one. Section 3 recovers a point, proving that on nonmembers all three supports have dimension at least two.

Taking $E$ to be a complete computably enumerable set gives one fixed pencil whose exact rank test and cancellation test are complete for computably enumerable sets under computable many-one reductions on integer parameters. There can be no computable bound in the bit length of the input on the rational factor heights needed on yes instances for $K=\mathbb Q$. Such a bound would allow exhaustive decision by checking the finitely many tuples of bounded numerators and denominators. These conclusions use the cited number-field input. No numerical value of the fixed format is asserted.

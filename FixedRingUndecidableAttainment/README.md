# Undecidable attainment over one fixed finite commutative local ring

**Theorem 1.** There is one commutative algebra $\mathcal R$ free of finite rank over the integers, local with radical cube zero and residue field $k$ after extension to each field $k$, with the following property. From a finite group presentation one can effectively form a positive integer $s$ and a $2s$ by $2s$ matrix $H$ over $\mathcal R$. Write $b_l$ for the inner rank of $l$ direct copies after extension to $k$, meaning the least width of a free matrix factorization. Simultaneously for every field and all $l\ge1$ one has
$$
sl\le b_l\le sl+1.
$$

* If the group has no nontrivial finite quotient then $b_l=sl+1$ for all $l$.
* If it has a nontrivial finite quotient then $b_l=sl$ for every sufficiently large $l$, with a threshold independent of the field.

In particular, over **one fixed finite commutative local ring** obtained by taking the binary field, it is undecidable whether the asymptotic inner rank is attained, even with the indicated rank promise and known asymptotic value $s$. The positive attaining set is promised to be empty or cofinite. The same reduction works over every fixed field.

The key is a fixed finite list of multiplication rules for $\mathcal R$. The presentation affects only the matrix $H$. We first show how to express unbounded systems using a fixed number of polynomial constraints, while preserving the rank of localized errors.


## 1. A fixed list of equations with matrix parameters

Consider finite systems in matrices of size $l$, given by gates
$$
X+Y=Z,\qquad XY=Z,\qquad X=I,\qquad X=0.
$$

An arbitrary list of integer noncommutative polynomial relations can be written in this form. Add variables for intermediate operations, express a subtraction via addition and require a final zero result for each residual polynomial. Thus approximate assignments with sum of error ranks at most $c$ across the original relations extend with the same bound, since all intermediate gates can be exact. Exact solutions correspond in both directions.

**Lemma.** There is a fixed finite list of polynomial relations in a fixed number of unknowns and parameters with the following property. For each gate system one can choose integral zero-one matrices of a common order $N$ for its parameters. After tensoring each parameter with $I_l$, the fixed list in order $Nl$ admits a solution if and only if the gate system has a solution in order $l$. A gate assignment with sum of error ranks at most $c$ yields an assignment for the list with each error rank at most $c$.

**Proof.** Assign a separate slot to every occurrence of an operand or output in a gate, even when the same variable occurs twice. Assume the slot count $m$ is positive, adjoining a dummy zero gate if needed. Put $d=\max(1,\lceil\log_2 m\rceil)$ and give each slot a distinct binary word of length $d$. Take $N=md$. Use one unknown $M$ on the space
$$
k^m\otimes k^d\otimes k^l .
$$


Suppress the factor $I_l$ in parameters. Require $M$ to commute with the following three matrices.

* The common cyclic shift $I_m\otimes S_d$ on the middle factor.
* The projection $Q=I_m\otimes E_{11}$.
* The diagonal matrix whose entries on each slot are that slot's binary word.

The first two generate all common middle matrix units by multiplying powers of the shift on the two sides of $Q$. Therefore each slot-to-slot block has the form $I_d\otimes X_{ij}$. The third forces $X_{ij}=0$ for distinct slots, since two different words differ at some position by a unit. Write $X_i=X_{ii}$.

Require also commutation with the permutation on slots cycling all occurrences of each variable, acting trivially on the other factors. Thus the $X_i$ consistently assign one value to each variable. Put $D=QMQ$, which records the values only at the first middle coordinate of each slot.

For each binary gate mark its output slot and for each unary gate mark its sole slot. For each of the two input positions choose a slot permutation taking the corresponding input of every binary gate to its output slot. Such permutations exist since all occurrences have separate slots. Use their matrices and inverses as parameters, and denote the two corresponding conjugates of $D$ by $D_1,D_2$. Use four further diagonal projections $Q_+,Q_\times,Q_I,Q_0$ onto the marked slots of the indicated gate types, restricted to the first middle coordinate. Require

$$
Q_+(D_1+D_2-D)=0,\quad Q_\times(D_1D_2-D)=0,\quad
Q_I(D-Q)=0,\quad Q_0D=0.
$$

These equations read precisely the individual gate residuals on disjoint blocks, **once per gate**. The use of $Q$ prevents the error rank from being multiplied by $d$. This proves both assertions. $\square$


## 2. Directed equations with constants

We give the parameter version of the rank translation in [One integral matrix with asymptotic inner rank unattained over every field](../UniversalUnattainedRank/README.md). Fix a nonnegative integer $c$ once for all systems under consideration.

**Theorem 2.** For any gate system, with $N$ as above, a matrix $H$ of order $2s$ with $s=3N$ can be formed over a single integral algebra depending only on $c$. For all fields and all $l\ge1$,

* $b_l\ge sl$ and equality is equivalent to a gate solution in dimension $l$.
* If a gate assignment in dimension $l$ has total residual rank at most $c$, then $b_l\le sl+1$.

To prove this first expand the fixed list of Section 1 into product equations $XY=Z$ and homogeneous linear equations, with the parameters and identity regarded as variables having prescribed values. Introduce intermediate product variables evaluated exactly. Each remaining residual has rank at most $c$ in the approximate case. The number of equations and variables is absolute.

Write $p=Nl$ and $u=3p=sl$. On three copies of $k^p$ prescribe projections $P_i$ onto the copies and exchanges $S_{ij}$ swapping two copies and zero on the third. Each of these matrices is an integral parameter of size $s$ tensored with $I_l$. For a variable $X$ use three variables $X_{ij}$, $i<j$. Impose
$$
P_i X_{ij}=X_{ij}P_j,\qquad X_{ij}P_i=P_j X_{ij},\qquad
P_aX_{ij}=X_{ij}P_a=0 \quad(a\ne i,j).
$$
These permit just the two indicated opposite blocks. For prescribed variables set the upper block to the prescribed value and the lower block to its transpose by prescribing the entire variable. Impose
$$
X_{12}S_{23}+S_{23}X_{12}=X_{13}
=S_{12}X_{23}+X_{23}S_{12}.
$$
Thus all three upper blocks agree and all three lower blocks agree. A product gate is now imposed by
$$
X_{12}Y_{23}+Y_{23}X_{12}=Z_{13}.
$$
Use the $13$ variables in linear equations. Reading upper blocks recovers all directed equations, and conversely taking lower blocks to be transposes gives the extension. Residual ranks in the approximate case are at most $2c$.

All these relations are invariant as a list under reversing the two factors of every product, up to signs of whole relations. Convert linear terms $X$ to $XJ$ with $J$ prescribed to be $I_u$. Thus the required constraints are prescriptions $X_i=C_i\otimes I_l$ and pairs
$$
\sum a_{ij}X_iX_j=0,\qquad
\sum a_{ij}X_jX_i=0. \tag{2}
$$
Only the prescribed values vary with the original gate system.


## 3. A fixed algebra

Use the algebra $\mathbb Z\oplus V\oplus W$ with ordinary scalar action, free finite coordinate modules $V,W$ and a symmetric bilinear product $V\times V\to W$. All products of $W$ with $V\oplus W$ vanish. This gives commutativity and associativity, and after base change $V\oplus W$ is the radical with cube zero. Each coordinate of $W$ is specified by a symmetric bilinear form on $V$, and a target matrix for that coordinate of $H$. The scalar and $V$ parts of $H$ vanish. Write $B_i(v,w)=v_iw_i$ and $B_{ij}(v,w)=v_iw_j+v_jw_i$ for distinct symbols.

Use symbols $e,f$, two symbols $x_i,y_i$ for each variable in (2), including all prescribed ones, and additional symbols specified below. Give $W$ the following coordinates, writing targets in two-by-two blocks of order $s$.

1. Take $B_e+B_f$ with target $I_{2s}$, $B_e$ with target the first block projection, and $B_{ef}$ with target the block exchange.
2. Take $B_{e x_i}, B_{f y_i}, B_{f x_i}+B_{e y_i}$ with zero targets for each $i$.
3. For each prescription take $B_{f x_i}$ with target $\left(\begin{smallmatrix}0&C_i\\ -C_i&0\end{smallmatrix}\right)$.
4. For each pair (2) use $4c$ fresh symbols $z$ private to that pair. Take $\sum a_{ij} B_{x_i y_j}+\sum_z B_z$ with target zero. Add $B_{ez},B_{fz}$ with target zero for every fresh symbol.

The forms specifying multiplication are fixed independently of the gate system. On $l$ copies the targets tensor with $I_l$ after a rearrangement of coordinates.

Suppose $FG$ gives a factorization of width $q$ of those copies. Use subscript zero for scalar coefficients, and let $a,b$ be the ranks of $F_0,G_0$. Then $F_0G_0=0$ and $F_0G_i+F_iG_0=0$ for every symbol. Restrict the first target to $\ker G_0$ and project modulo $\operatorname{im}F_0$. Its rank is at least $2u-a-b$. Scalar terms disappear, and the two remaining products for $e,f$ each factor through the space $\ker F_0/\operatorname{im}G_0$ by the coefficient identities. Hence
$$
2u-a-b\le 2(q-a-b).
$$
This gives $q\ge u$, with both scalar parts zero at equality.

At equality $(F_e\ F_f)$ is invertible with inverse the stack of $G_e,G_f$. The projection and exchange targets force it to commute with the first projection and exchange, so it is diagonal in blocks with equal diagonal blocks. Change hidden basis to make it identity. Then item 2 gives
$$
F_{x_i}=\binom{X_i}0,\quad G_{x_i}=(-X_i\ \ 0),\quad
F_{y_i}=\binom0{X_i},\quad G_{y_i}=(0\ \ {-X_i}).
$$
Indeed the first two equations give the supports and signs, and the third matches the two unknown blocks. Likewise each fresh symbol has both coefficients zero since it satisfies both support requirements. Item 3 now gives the prescribed $X_i$ and the two off-diagonal blocks of item 4 are the negatives of the two sums in (2). Conversely these assignments with all other coefficients zero give a factorization at equality for any solution.

For an approximate assignment use the same coefficients on the first $u$ hidden coordinates. Only item 4 can have errors, each of rank at most $4c$ from the two off-diagonal blocks. Express each correction as a sum of $4c$ column-row products with zero padding. Place each product's vectors as the two coefficients for its fresh symbol, supported only on the single extra hidden coordinate. This supplies precisely the corrections and gives zero mixed products with $e,f$. Theorem 2 follows. $\square$


## 4. A uniform bound on total residual rank

Use the system of Sections 1–3 of [Undecidable attainment with only one unit of rank uncertainty](../UndecidableInnerRankAttainment/README.md), **before** translating it into a ring. Its matrix solutions in positive dimension exist only if the input group has a nontrivial finite quotient, and if a quotient of order $h>1$ exists it has solutions in all dimensions at least $h$ over every field.

For clarity, the system separates into two complementary idempotent corners. In one corner it imposes a representation with a full-rank sum of multiples of generator differences on a subspace of at least half the corner dimension. The other corner uses a fixed list $\mathcal B$ requiring $A^2=B^3$, $TA=BT$ and invertibility of $A,B,T,AB-BA$. The latter has no positive-dimensional solution but admits assignments in dimensions divisible by six with error ranks at most eight, by Sections 1 and 2 of [the uniform nonattainment construction](../UniversalUnattainedRank/README.md).

In every size $l$ take the representation corner zero and all its variables zero. Every relation there is exact. On the other corner use the assignments in the largest dimension divisible by six at most $l$ and pad the matrices by zero, taking the corner identity to be the full identity. This adds at most five to the rank of each residual. Support and idempotent equations are exact. Hence $c=13|\mathcal B|$, counting all inverse equations, bounds the **sum** of residual ranks independently of the presentation. The conversion to gates preserves this bound.

Theorem 2 with this one constant yields exactly Theorem 1. Undecidability follows from the finite quotient theorem of Bridson and Wilton, [The triviality problem for profinite completions](https://arxiv.org/abs/1401.2273). $\square$

In fact the construction uses only a fixed finite collection of integral entries of $\mathcal R$, since the prescribed parameter matrices use zero and one. The ring and entry set can therefore be held constant as the matrix order grows. The argument concerns attainment of an explicitly known limit.

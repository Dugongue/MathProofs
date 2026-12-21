# NP-hardness of membership in the matrix multiplication orbit closure

**Theorem.** Over $\mathbb C$ it is NP-hard, given an explicit binary tensor of format $(N^2,N^2,N^2)$, to decide whether it belongs to
$$
             \overline{\mathrm{GL}_{N^2}^{\,3}\cdot \mathrm{MM}_N},
$$
where $\mathrm{MM}_N$ is the multiplication tensor of the full $N$ by $N$ matrix algebra. The target tensors are multiplication tables of unital associative algebras. Their radicals have cube zero and the quotient by the radical is a product of copies of the ground field. The same construction proves NP-hardness of deciding whether such an algebra lies in the algebra-law orbit closure of $\operatorname{Mat}_N$.

The two orbit questions have different groups. The first allows three independent changes of basis. In the second a single basis change acts on the algebra law. The proof first relates the two, then uses primitive idempotents of the limit algebra to recover simultaneous products of matrices up to independent scalars. Projective constraints on those products suffice to encode homogeneous quadratic equations. Compactness is used only after normalizing a common coordinate system.

## 1. A criterion using partial lists of projective products

Choose two finite disjoint sets $I,J$, a positive integer $r$ and some specified pairs $(i,j)\in I\times J$. At each specified pair give a nonzero $r$ by $r$ matrix $W_{ij}$. Put $N=r+|I|+|J|$. Define a unital algebra $A$ with mutually orthogonal idempotents indexed by a central vertex $*$ and the vertices in $I,J$, summing to the unit. Give $*$ size $r$ and the others size one, writing $d_a$ for these sizes. The corner $e_a A e_b$ has dimension $d_a d_b$. In each diagonal corner reserve one basis vector for its idempotent. The remaining basis vectors, including all off-diagonal ones, span an ideal $R$.

Idempotents act by the corner labels. Within $R$ the only products allowed to be nonzero are
$$
            (e_i A e_*)\times(e_* A e_j)\longrightarrow e_i A e_j
$$
for specified pairs. In the chosen bases these are the bilinear forms $W_{ij}$, valued in the one-dimensional output corner. This defines an associative law by the corner rule and $R^3=0$. The quotient is split semisimple, so $R$ is the radical. The table is binary whenever the specified matrices are binary.

**Criterion.** The following are equivalent.

1. The tensor of $A$ belongs to the orbit closure of $\mathrm{MM}_N$.
2. The law of $A$ is a limit of laws isomorphic to $\operatorname{Mat}_N$.
3. There are sequences of invertible $r$ by $r$ matrices $P_i,Q_j$ such that simultaneously on the specified pairs
$$
                         [P_i Q_j]\longrightarrow [W_{ij}]
$$
in projective matrix space. No comparisons are imposed at missing pairs.

We use ordinary complex limits, which compute the Zariski closures here by constructibility of the orbits. The implication from 2 to 1 is immediate. For the converse let $T$ be a bilinear map approaching the given law, with $e$ the fixed unit of the limit. The maps $P=T(-,e)$ and $Q=T(e,-)$ approach the identity. Normalize the law to $(x,y)\mapsto T(P^{-1}x,Q^{-1}y)$. For $T(x,y)=c(a(x)b(y))$ with $a,b$ invertible coordinates into the matrix algebra and $c$ an invertible output change, the normalized product in output coordinates is
$$
                       X\, b(e)^{-1}a(e)^{-1}\,Y .
$$
Both matrices being inverted are invertible by the two one-sided tests. This product is isomorphic to matrix multiplication by absorbing the middle factor. The normalized maps converge to the original law, proving 2.

Suppose 2 holds. In the approaching algebras choose complete systems of orthogonal idempotents converging to the $e_a$. Here are details. The units converge, since the unit is obtained by solving $T(u,e)=e$ near the limit. Take the fixed element $\sum_a \alpha_a e_a$ with distinct complex coefficients. Left multiplication converges to an operator diagonal on the corner decomposition. Its spectral projectors around disjoint small circles enclosing the $\alpha_a$ converge to left multiplication by the $e_a$, by the resolvent integral. Each projector is left multiplication by an element since it is a polynomial in that left multiplication operator, by interpolation on its Jordan blocks. Applying to the varying unit gives the desired elements and left multiplication is faithful.

The corner projections by left and right multiplication therefore converge. Their ranks are eventually constant by the trace of an idempotent. In the full matrix algebra the diagonal corner dimension is the square of the idempotent rank, so these ranks of the underlying idempotents are the prescribed $d_a$. Take bases of the varying corners converging to the given bases by projecting the fixed basis vectors. In matrix coordinates adapted to the orthogonal idempotents, a basis of the $(i,*)$ corner is a basis of row vectors, stacked as $P_i$. A basis of the $(*,j)$ corner consists of columns, concatenated as $Q_j$. The output basis in the $(i,j)$ corner is one nonzero scalar. Consequently the product coefficients converge to $W_{ij}$ after scalar division, proving 3.

Conversely, at each stage choose the indicated row and column bases inside $\operatorname{Mat}_N$. For each specified pair choose its output basis scalar so the coefficients converge to $W_{ij}$. Complete the remaining bases arbitrarily respecting the idempotents and corners. Assign weight zero to the idempotents, two to the chosen row and column bases, four to the specified output bases, and three to all remaining vectors. Multiply each basis vector by $t$ to its weight. The desired products are unchanged. All other structure constants inside $R$ acquire a strictly positive exponent, since the only possible equality of weights there is $2+2=4$ and only the specified products can contribute to such a corner. Products involving idempotents already have the required values. At each stage choose $t>0$ sufficiently small that all undesired coefficients are smaller than the reciprocal of the stage index, even if the earlier basis changes were unbounded. This proves 2 and the criterion.

## 2. Prescribing a product of two unknown matrices

Select an anchor row $i_0$ and column $j_0$ with $W_{i_0j_0}=I_r$. Take one free row and one free column, with matrices denoted $P,Q$. Other rows and columns can be fixed projectively at any given nonzero matrices by specifying their products against the opposite anchor. Indeed apply the common gauge $P_i\mapsto P_iP_{i_0}^{-1}$ and $Q_j\mapsto P_{i_0}Q_j$, and rescale individual representatives. The row anchor becomes the identity and the column anchor tends to the identity, forcing the claimed limits. Neither free matrix is paired with its opposite anchor.

Take convergent subsequences of projective representatives of $P,Q$, with nonzero limits denoted $P_*,Q_*$. A test against a fixed column matrix $B$ with prescribed result $C$ forces $P_*B\in\mathbb C C$, **allowing zero**. This follows by closedness of the line condition, even when the projective product loses scale. Similarly we may test $Q_*^{\mathsf T}$ by transposing a row test. Use a new fixed vertex for every test. The free pair itself will be required to have one specified matrix unit as projective result.

## 3. A binary construction for simultaneous bilinear equations

Consider a finite list of equations
$$
                 f_l(x,y)=\sum_{\nu\in S_l}\sigma_\nu
                              x_{i(\nu)} y_{j(\nu)}=0 ,
                     \qquad \sigma_\nu\in\{1,-1\},
$$
with both vectors required nonzero. Use occurrences, so repetitions are permitted. Assume each variable appears somewhere, adding cancelling pairs if necessary. Use a distinct slot for each occurrence. For every pair $(i,j)$ of variables add two more slots, positive and negative, representing $x_i y_j$ and $-x_i y_j$ in an extra cell. Take $r$ to be the number of slots, adding further cancelling pairs to the equations if needed to accommodate the coordinate labels below. Take distinct coordinate indices $a_l$ and $a_0$ for the equations and the extra cell, and two distinct indices $b_1,b_0$ for columns.

We force the following forms of the limiting free matrices. At slot $\nu$ of equation $l$, require
$$
         P_* e_\nu=\sigma_\nu x_{i(\nu)} e_{a_l},\qquad
         Q_*^{\mathsf T} e_\nu=y_{j(\nu)} e_{b_1}.
$$
For extra slots use $a_0,b_0$ with the indicated signs on the first side. The two vectors are nonzero since the limiting matrices are nonzero.

Here are all the tests. For either unknown matrix $Z=P_*$ or $Q_*^{\mathsf T}$ we can require the columns of $ZB$ to be proportional **as a single array** to those of $C$. Only the first one or two columns of $B,C$ are used, padding by zeros. First require each slot to map into its designated coordinate line by testing the slot vector alone. To equate the coefficients of two slots with distinct labels $a,b$, test the sum of the two slot vectors against $e_a+e_b$. To force opposite coefficients at two slots $\nu,\mu$ with the same label $a$, test
$$
                   [e_\nu+e_\mu,\ e_\nu]\quad\text{against}\quad[0,e_a].
$$
All tests have binary entries. Transpose both arrays for tests on the second side.

On the first side force opposite coefficients within each extra pair. For a fixed variable link all positive extra slots to a common occurrence in the equations if that occurrence is positive. If the chosen occurrence is negative link all negative extra slots to it instead. Then link every equation occurrence of this variable to an extra slot of its own sign. The compared labels in equality tests are distinct. On the second side link all extra slots for each variable to one equation occurrence and every equation occurrence to a common extra slot for it. These tests give precisely the displayed coefficient rules, including at zero coefficients.

Prescribe $E_{a_0 b_0}$ for the free pair. At the limit the extra slots cancel, and
$$
                      P_*Q_*=\sum_l f_l(x,y)E_{a_l b_1}.
$$
The forced line condition implies all equations. This proves soundness despite the possibility that the whole product goes to zero.

Conversely suppose $x,y$ solve the system. Perturb each zero coordinate to $\epsilon^2$ for positive $\epsilon\to0$ and use the displayed slot formulas. Choose $i,j$ with $x_i y_j\ne0$ before perturbation. Increase the coefficient in the positive extra slot for $(i,j)$ on the first side by $\epsilon$. All tests still have the prescribed projective limits. Indeed the changed slot is tested only against occurrences of the same originally nonzero variable, and all tests for originally zero coordinates are now exact with nonzero outputs. The free product is
$$
                \epsilon y_j E_{a_0 b_0}+O(\epsilon^2).
$$
Use identity anchors and the prescribed test matrices literally for the fixed vertices. At each small $\epsilon$ all specified products are nonzero. Approximate the matrices by invertible ones sufficiently closely to change every specified projective product by less than $\epsilon$ in a fixed projective metric. This is possible by density and continuity at nonzero products. It gives condition 3.

## 4. Hardness

Impose $x_i y_j-x_j y_i=0$ for all pairs on two nonzero vectors of equal length. They are proportional, so homogeneous quadratic systems are included. For a connected graph take one coordinate per vertex and require
$$
                  x_i y_i+x_i y_j+x_j y_j=0
$$
for each edge, with either orientation. No coordinate of $x$ can vanish, since a zero propagates across every edge. The ratio across each edge is a primitive cube root of unity. Normalizing one coordinate to one therefore gives a proper coloring by the three cube roots, and every such coloring gives a solution with $y=x$. This is the classical roots-of-unity encoding of graph coloring. General graphs can be connected by bridges without changing three-colorability, by permuting colors within components. We use the standard NP-hardness of [three-colorability](https://doi.org/10.1016/0304-3975(76)90059-1).

All sizes are polynomial, including the explicit array with $N^6$ entries. This proves both assertions. The reduction even uses **only two free matrix vertices** before passage to the algebra.

## 5. Periodic networks

On three vertices the closure of the network with uniform bond $N$ and output dimensions $N^2$ is precisely the orbit closure above, since local maps are square and invertible maps are dense. The same hardness holds for any fixed graph containing a cycle. Use the shortest cycle and the extra boundary registers of [the exact construction](Cycles.md). Subdividing with physical dimension one merely inserts matrices and does not change the set or its closure.

To justify the boundary step for limits, flatten across the cut between the cycle and the remaining vertices. Let $d$ be the product of crossing dimensions. The target flattening has rank $d$. In the approaching realizations the outside square map is eventually invertible. The $d$ columns on the cycle side after feeding product basis inputs thus span the same space as the columns of the total flattening. The spaces converge to the target column space by constant rank. Take the first cycle-side basis column and normalize to norm one. Along a subsequence it converges to the desired cycle tensor tensored with some nonzero boundary vector. A product coordinate functional nonzero there gives the desired cycle tensor up to scale as a limit of cycle realizations. The forward inclusion follows directly by tensoring with the extra wires. For forests the usual flattening rank conditions are closed. This proves the corresponding polynomial-time versus NP-hard dichotomy for complex border feasibility.

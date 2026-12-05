# A torus reduction from aligned tangent row spaces

Let $K$ be an algebraically closed field of characteristic zero or two, let $n\ge3$, and put $C=2^{n-1}$. Keep all $nk$ row slots in $P_n^{\otimes k}$. A finite evaluation algebra $A$ supported at the common anchor $e_1$ in every row has a unique maximal ideal $\mathfrak m$. Normalize the anchor coordinate in every row to one and write $u_{bij}\in\mathfrak m$ for the non-anchor coordinates, indexed by copy $b$, row $i$, and label $2\le j\le n$. Let $\lambda:A\to K$ evaluate the tensor and put $D=k(n-1)$.

**Theorem.** Suppose $\lambda(\mathfrak m^{D+1})=0$. In a set of $g$ copies suppose there are $n-2$ rows for which the spans of the classes of $u_{bij}$ in $\mathfrak m/\mathfrak m^2$ coincide. Then

$$
\dim_K A\ \ge\ C^g L_n^{\,k-g},
\qquad L_n=\binom{n}{\lfloor n/2\rfloor}.
$$

Here $L_n$ may be replaced by any proved unrestricted linear flattening ratio for $P_n$. Consequently the canonical torus-invariant apolar scheme has length at most $(C/L_n)^{k-g}\dim_K A$. In particular there is no length penalty for $g=k$, and the penalty is subexponential along any fixed-$n$ sequence with $k-g=o(k)$.

## Passing to the associated graded algebra

Use $\operatorname{gr}_{\mathfrak m} A$, with the original normalized anchor and the classes of the non-anchor coordinates in degree one. Give it the functional $\lambda_D$ that agrees with $\lambda$ on $\mathfrak m^D/\mathfrak m^{D+1}$ and is zero in all other degrees. A word with exactly $D$ non-anchor letters has the same value under the two evaluations, by the hypothesis on $\lambda$. The other words have value zero under the new functional, and also in $P_n^{\otimes k}$, because each permutation uses its anchor exactly once. Thus the associated graded algebra still evaluates $P_n^{\otimes k}$ and has dimension $\dim_K A$.

## Rigidity of aligned rows

Concision of the permanent in each row implies that the row coordinate map into the associated graded algebra is injective: any linear relation would vanish on every contraction of the tensor in that row. Consequently the positive-degree row coordinate maps each have dimension $n-1$. In one of the indicated blocks, choose one of its aligned rows as reference. In the aligned rows the vectors of non-anchor coordinates are related by invertible $(n-1)$-square matrices over $K$. These extend to linear changes in $K^n$ fixing the anchor and the non-anchor subspace separately.

Making the indicated changes to turn all those row coordinate lists into the reference list produces a tensor symmetric in the aligned slots. If $g_i,g_\ell$ are the changes for two aligned slots, this symmetry implies

$$
(h\otimes h^{-1})P_n=P_n
\quad\text{on slots }i,\ell,\qquad
h=g_i^{-1}g_\ell.
$$

Indeed the evaluations on the other slots can be contracted to recover any chosen contraction of a single copy, and swapping the changed slots commutes with changes on the other slots. A contraction by complementary distinct letters isolates every slice $e_a\otimes e_b+e_b\otimes e_a$ with $a\ne b$. The matrix of each slice has image $\langle e_a,e_b\rangle$ in the first factor in every characteristic. Hence $h$ preserves each coordinate two-plane. Since $n\ge3$, their intersections give all coordinate lines, so $h$ is diagonal. The slice equality now gives $h_a/h_b=1$ for every pair, forcing $h$ scalar. As the changes fix $e_1$, $h$ is the identity. Thus the selected normalized row coordinate lists already agree in the associated graded algebra. When there is only one selected row the alignment condition is automatic.

## A linear flattening controls nonreduced algebras

In an aligned copy use the linear flag flattening of Liu with $q=2$ and the two unrestricted slots at the endpoints. It has ratio at least $C$ on $P_n$, with the simple cap taken on factors that have a common vector in all other slots. The general linear map is defined on the entire tensor space. In the other copies use any stated unrestricted linear flattening with ratio $L_n$, in particular the balanced matrix flattening. The tensor product of these maps has rank divided by simple cap at least $C^gL_n^{k-g}$. [Liu, Theorem 2 and Lemma 3](https://hexagonmath.org/pdf/2611.01115v1)

To apply the cap to a finite possibly nonreduced evaluation algebra, use the map's polynomial matrix on the allowed lists of vectors. Its rank over a field of scalars is bounded by the cap, so the minors beyond the actual maximum vanish identically as polynomials on those lists. Perturb the evaluated coordinates by adding a generic scalar point times a parameter, using one common perturbation for every set of aligned rows. At every residue point the perturbed matrix reaches the actual maximum over the generic parameter field. In each local factor it then has a unit minor of maximal size, and elimination factors it through a free module of that rank. Applying the evaluation functional gives a scalar matrix factoring through a vector space of dimension at most the cap times the length. Specializing the perturbation parameter preserves this rank bound. This proves the theorem even when the algebra has nilpotents.

The replacement scheme has one square-zero variable $z_{bj}$ for each copy and each non-anchor label. Its coordinates in row $i$ of copy $b$ are $1,z_{b2},\dots,z_{bn}$, and the functional takes the coefficient of the product of all its variables. Simultaneous diagonal scaling of the rows of a copy preserves its defining ideal. Its length is $C^k$, which gives the stated replacement cost.

## A version for arbitrary support

Start with an arbitrary finite apolar scheme, and choose affine charts independently in the rows. Suppose that in $g$ copies there are $n-2$ rows whose full spaces of normalized coordinate functions in $A$ coincide. These spaces now include the constant one. Concision and equality of the spaces give invertible row changes on the full $K^n$ that turn all selected lists into one list. The rigidity argument above applies directly and proves that the changes differ by scalars, since preservation of the coordinate two-planes did not use preservation of the anchor. The normalized selected row vectors are therefore proportional by constant scalars, which can be absorbed into $\lambda$. The flattening gives the same lower bound for the original scheme and the same replacement factor $(C/L_n)^{k-g}$. This version concerns full coordinate functions rather than classes in the cotangent space and requires no assumption on initial support.

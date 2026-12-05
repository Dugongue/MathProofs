# Repeated-row integrality at length four for the three-row permanent

Let a length at most four Laurent-series arc specialize to the three-row permanent. Suppose that the normalized row factors have $e_1$ coordinate one and their $e_2,e_3$ coordinates vanish at $t=0$. Then every repeated-row moment, allowing any number of coordinate factors from each row, is integral. This statement holds over any field.

Write $R=K[[t]]$, $L=K((t))$. For each arc summand use its weight $\lambda_s$. Remove any identically zero weights, and write $B(x,y)=\sum_s\lambda_s x_s y_s$ on $L^r$. Let $\mathbf1$ denote the all-ones vector. Put $U_i=(u_{i2},u_{i3})$, with the two columns recording the chosen row coordinates across terms. The specialization implies $B(\mathbf1,\mathbf1)\in tR$ and $B(\mathbf1,u_{ij})\in tR$.

First subtract $B(\mathbf1,\mathbf1)$ from a weight of minimum valuation. This weight has valuation at most zero, since otherwise the entire tensor would reduce to zero. It stays nonzero, and the modification of every moment is in $tR$. Now for that same term subtract $B(\mathbf1,u_{ij})/\lambda_s$ from its coordinate in row $i$ at letter $j$. These corrections make all $B(\mathbf1,u_{ij})$ identically zero. The coordinate changes belong to $tR$ and their contributions after multiplying by $\lambda_s$ belong to $tR$, so every moment again changes only by an element of $tR$. This argument concerns the difference of two moments and applies even if integrality is still unknown.

The adjusted $B$ is nondegenerate and $\mathbf1$ is isotropic. Its orthogonal complement modulo $L\mathbf1$ is nondegenerate of dimension $r-2$. The cross pairing $B(U_i,U_j)$ for $i\ne j$ is an integral two-square matrix and reduces to the matrix with zero diagonal and off-diagonal entries one. Hence $r-2\ge2$, so $r=4$ and the two coordinates in any row form a basis of this quotient. For row 2, its change of basis from row 1 in the quotient is $B(U_3,U_1)^{-1}B(U_3,U_2)$, which is integral and reduces to the identity. For row 3 use the pairing with row 2. The remaining coordinate differences are constant vectors in $L\mathbf1$. Evaluating at any one summand shows that their constants belong to $tR$. Thus invertible affine changes in rows 2 and 3, integral and reducing to the identity, identify the row configurations with row 1. All repeated-row moments in the adjusted arc are then integral linear combinations of moments in the two common coordinates $u,v$.

Put $q=uv$, with multiplication taken componentwise on $L^4$. The vectors $\mathbf1,u,v,q$ form a basis, since the first three span $\mathbf1^\perp$, and $B(\mathbf1,q)$ is a unit. In this basis write

$$
u^2=a_0\mathbf1+a_1u+a_2v+a_3q,\qquad
v^2=b_0\mathbf1+b_1u+b_2v+b_3q.
$$

Pairing with $\mathbf1$ gives $a_3,b_3\in tR$, because the repeated-letter coefficients of the permanent are zero. Pairing with $u,v$ gives $a_1,a_2,b_1,b_2\in R$, since the matrix on $u,v$ is integral invertible and all the pairings on the right are moments of degree at most three. Every such moment is an actual coefficient of the arc with the three row configurations identified. Evaluation in any term then gives $a_0,b_0\in R$.

The $R$-span of the four basis vectors is preserved by multiplication by $u$ and by $v$. Indeed the only products left to check are $u q$ and $v q$. Multiplying the two displayed square identities by $v$ and $u$ gives the relations $u q-a_3 v q$ and $v q-b_3 u q$ in the span. The determinant $1-a_3b_3$ is a unit, so both products belong to the span. The linear functional $B(\mathbf1,-)$ is integral on the span, giving integrality of every moment. Retracing the row changes and the two corrections proves the assertion for the original arc.

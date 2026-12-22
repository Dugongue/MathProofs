# Triangular tensors over rings and holomorphic restrictions

These informal proofs combine the circuit idea of [Theorem N1](../SubrankIsPolynomialFeasibilityInOneChart/README.md) with the viewpoint of [transporter schemes](../UniversalityConsequences/ExactTransporterSchemes.md) and the [entire-function equations](../HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/Paper.md). The first three results are self-contained. The last uses the indicated analytic input.

## 1. Every affine system as a scheme of restrictions

Let $S$ be a commutative ring with identity and $X$ the solution scheme of finitely many polynomial equations in finitely many variables over $S$. There is a tensor with upper triangular slices of size $n$ whose scheme of ordered restrictions to the size $n$ diagonal tensor is isomorphic to

$$
\coprod_{\pi\in\mathfrak S_n} X\times\mathbb G_m^{2n}\times\mathbb A^b
$$

for a computable $b$. This includes infinitesimal solutions. The three linear maps in a restriction act independently.

**Construction.** Use an arithmetic circuit with variables $x_1,\ldots,x_m$ for inputs and gate values. Write the constraints as affine linear equations and equations $x_i x_j=x_k$. Reuse the output for repeated ordered pairs. Add a wire $c$ fixed to one and for each linear condition $L(x)=0$ a distinct wire $d$ fixed to one. These dedicated wires occur in no multiplication gates. All added values are uniquely determined, so the solution functor is unchanged.

Order the indices as $A_1,\ldots,A_m,0,B_1,\ldots,B_m$. Allow arbitrary diagonal entries and off-diagonal entries only at $A_i0,0B_i,A_iB_j$. Put $a=M_{00}$ and impose

$$
M_{A_i0}=M_{0B_i}=u_i,\qquad u_c=u_d=a
$$

for all dedicated wires. For each multiplication prescribe $M_{A_iB_j}=u_k$. For each linear condition prescribe

$$
M_{A_c B_d}=a+L^{\rm hom}(a,u),
$$

where homogenization multiplies the constant term by $a$. These positions are distinct. Unassigned cross entries are free. Take as slices the coordinate basis obtained by setting each independent parameter in turn to one and the others to zero. This parametrization remains a basis of the prescribed space after any base change. The construction has polynomial size in the circuit description.

**Frames.** Over any commutative $S$-algebra $R$, a full restriction gives invertible matrices $U,V$ on the square modes. Indeed its output slices satisfy $E_{ii}=U M_i V^t$ for slice combinations $M_i$. Summing gives a factorization of the identity, so both determinants are units. Equivalently we need two bases of columns $v_i,w_i$ of $U^{-1},V^{-1}$ with $v_i w_i^t$ in the slice space. These determine the third map uniquely by the slice basis.

In the product of the two basis determinants a term indexed by permutations $\pi,\rho$ vanishes unless $\pi(i)\le\rho(i)$ for every $i$, by triangularity. Thus only equal permutations survive. The surviving products

$$
p_\pi=\prod_i v_{\pi(i),i} w_{\pi(i),i}
$$

are pairwise orthogonal, since mixing the first factors of one with the second of another gives a forbidden term. Dividing each by their unit sum gives orthogonal idempotents summing to one. On each resulting ring factor the assigned pivot entries are units. This is exactly the decomposition of an $R$-point of a disjoint union, even for disconnected bases.

**Coordinates.** Reorder by pivots and normalize each column of each basis to have pivot one, retaining the $2n$ unit scales. At pivot zero triangularity leaves only $v=(x,1,0)$ and $w=(0,1,y)$ in block notation. The tied entries give $x=y$, the dedicated constants equal one, and the prescribed cross entries give exactly the circuit equations.

At pivot $A_i$, the column of the outer product at $A_i$ forces $v=e_{A_i}$ since the only allowed entry there is diagonal. Then $w_0=0$ by the tied entries, and the only optional coordinates of $w$ are the $B_j$ at unassigned positions in that row. At pivot $B_j$ the row forces $w=e_{B_j}$ and the optional coordinates of $v$ are the unassigned $A_i$ in that column. All choices work because the normalized basis matrices are triangular with diagonal one. Hence $b$ is twice the number of unassigned cross positions. All operations commute with base change, proving the scheme assertion.

## 2. Adjacent subrank with a uniform degeneration

For every nonzero commutative $S$-algebra $R$, subrank (largest size of an exact diagonal restriction) is $n$ if $X(R)$ is nonempty and $n-1$ otherwise. The diagonal of size $n$ is always attainable as the constant term of a Laurent restriction with no negative powers in its output.

**Proof.** Full restriction is equivalent to solvability by Section 1, since solutions on orthogonal factors glue coordinatewise by addition. Every diagonal matrix unit except the central one occurs as a slice. Projecting away the center gives size $n-1$. Larger than $n$ is impossible after reduction to a residue field by flattening. Select the noncentral units and the slice of the parameter $a$. Scale the first mode at position $i$ by $t^{-i}$ and the second by $t^i$ using consecutive positions in the displayed order. Every strictly upper entry gains a positive power and the diagonal is unchanged.

## 3. No activation under grouped products

For any finite nonempty list of these tensors, their tensor product regrouped into three modes has subrank equal to the product of the square sizes exactly when **every** system has a solution over $R$.

**Proof.** Tensoring restrictions proves sufficiency. Conversely the product slices are triangular in lexicographic order. Apply the determinant argument to a full frame and work on each nonzero idempotent factor. The column pair assigned to the all-central pivot gives an outer product with a unit there. Fix every row and column index except those of a chosen factor to the center. This submatrix belongs to that factor's slice space, since each pure tensor of slices contracts to a scalar multiple of a slice. The two central entries of the restricted vectors remain units. Normalizing yields a solution by the central calculation of Section 1. Repeat for each factor and glue. In particular no positive grouped power repairs a missing solution.

## 4. Analytic completeness in fixed format with one varying entry

Assume the complex tree encoding of Theorem A in the linked entire-function manuscript, including its uniform successor construction. Over $R=\mathcal O(\mathbb C^2)$ there is a fixed triangular tensor format with coefficients in

$$
\mathbb Z[z_1,z_2,\exp(2\pi i z_1),\exp(2\pi i z_2)]
$$

and just one varying integer entry $e$ for which full subrank is lightface $\Sigma^1_1$-complete. This persists for the predicate that some positive grouped power has full subrank. A solvable instance can have no full restriction with hyperarithmetical Taylor coefficient names.

**Proof.** Use a uniformly recursive family of rooted trees with complete ill-foundedness index set, including a tree with a path but no hyperarithmetical path. One may use primitive recursive trees, recording finite computation traces in the nodes to turn recursive tests into bounded tests. This preserves paths under effective projection and extension. Include the empty root in every tree.

In the cited construction apply the Davis–Putnam–Robinson–Matiyasevich theorem once to the single integer relation on triples $(e,a,b)$ saying that $b$ codes a child of $a$ in tree $e$. This gives one polynomial with $e$ as an input. The remaining line restrictions, integer tests, initial condition and transverse matching equations are fixed. Thus there is one fixed finite system with a parameter wire $x_p$ and the single additional linear condition $x_p=e$. The input theorem identifies its solutions with path existence and recovers a path from integer samples of a solution.

Keep the parameter wire free before imposing that last condition. For this condition alone replace the special position $(A_c,B_d)$ by $(A_p,B_d)$ with fresh dedicated $d$ and prescribe $M_{A_p B_d}=e a$. The central equation becomes $x_p=e$. Only the slice for $a$ varies, in one position. The other pivot calculations are unchanged.

Section 2 gives hardness and Section 3 gives the power assertion. Membership follows by writing the restriction identities as polynomial equations in entire functions and applying the analytic upper bound of Theorem A. Finally, hyperarithmetical names for the three maps give such names for the inverse matrices by formal power series inversion at the origin, since the determinants are units. The ring is a domain, so a single pivot permutation works globally. The normalized center recovers the circuit solution. Entire evaluations at integer samples are hyperarithmetical by taking limits of Taylor partial sums with an arithmetic jump. This would give a hyperarithmetical path for the exceptional tree, a contradiction.

## 5. Local full subrank everywhere with an analytically complete global test

Under the same analytic input there is a fixed format and one varying integer entry as in Section 4 for which **every** instance has holomorphic full restrictions on each member of a fixed two-open cover of complex two-space. Nevertheless existence of a global holomorphic full restriction remains lightface $\Sigma^1_1$-complete. The local restrictions can be chosen independently of the tree apart from the parameter wire and its arithmetic consequences.

**Proof.** Write the fixed equations of the tree system as $F_i(x,p)=0$, separating out $p=e$. Introduce three pairwise orthogonal idempotents $b_0,b_1,b_2$ summing to one. Keep $p=e$ unconditional and impose

$$
b_0 F_i(x,p)=0,\qquad
b_1(y^2-z_1)=0,\qquad b_2(y^2-(z_1-1))=0.
$$

Apply the same circuit and one-entry construction. On the open set where $z_1$ avoids the nonpositive real axis take $b_1=1$ and the principal square root of $z_1$. On the open set where $z_1$ avoids the real ray $[1,\infty)$ take $b_2=1$ and $y=i\sqrt{1-z_1}$ using the principal branch. The excluded rays are disjoint. Set unused unknowns to zero and evaluate the circuit. Section 1 gives full restrictions on both opens.

Globally the entire-function ring is a domain, so exactly one idempotent is one. Neither square-root branch is possible, since restriction to $z_2=0$ would give a square with a simple zero. Thus $b_0=1$ and the global problem is exactly the original tree problem. The upper bound again follows from polynomial restriction identities. By Section 3 the same local versus global distinction persists at every positive grouped power.

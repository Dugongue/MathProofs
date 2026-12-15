# From bilinear equations to independent matrix sums

Here is a sufficient width test for applying [Theorem 1 on sums](Sums.md). The test charges only the equations. The matrices whose determinants are requested can have arbitrary row and column intersections.

Let $z$ range over a finite product of copies of a fixed finite field $k=\mathbb F_q$. Take vector equations

$$
 R(z)=0
$$

of degree at most two. Suppose the desired matrices and their inverses are given by affine expressions in $z$ on all solutions. In particular use the entries of $F,G,H$ and three further matrices as variables, the bilinear tensor equations $H A(x,y)=B(Fx,Gy)$ on basis pairs, and the quadratic equations making the further matrices the respective inverses. One may first eliminate any linear consequences by affine substitution, retaining the remaining equations.

**Theorem.** Given a rooted binary tree on the parameters, define $w$ by Sections 1 and 2. A deterministic algorithm of cost $\operatorname{poly}(N)2^{O_q(w)}$ constructs a circuit of unions and independent sums for the exact set of simultaneous matrices and inverses. Here $N$ includes the tree and the equations. Consequently logarithmic $w$ suffices for polynomial-time recovery of the joint determinant coset hull. For unrestricted tensor comparisons this gives the exact determinant set and witnesses for every member. The same holds for comparisons preserving additional fixed tensor data.

This is an informal sufficient result. The bound requires no choice of projection spaces by the user. It does depend on the tree and on the presentation of the equations. No logarithmic bound for the general case is established.

## 1. Compatible projections from optimal vanishing spaces

Write $E_I$ for the coordinate space on a set $I$ of leaves, embedded in the full space by zero extension. Use the bilinear polar form

$$
 T(s,t)=R(s+t)-R(s)-R(t)+R(0).
$$

All identities hold in characteristic two as well. For each nonroot subtree $I$ minimize

$$
 a_I+b_I=\operatorname{codim}_{E_I} K_I+
             \operatorname{codim}_{E_{\bar I}} L_I,
 \qquad T(K_I,L_I)=0,
$$

where $K_I\subseteq E_I$ and $L_I\subseteq E_{\bar I}$. Among optimal pairs take the least $K_I$ by inclusion. Write $P_I,Q_I$ for the quotient maps by $K_I,L_I$ in chosen coordinates, respectively.

**Compatibility.** For $I\subseteq J$ one has $K_I\subseteq K_J$ and $L_J\subseteq L_I$. For disjoint $I,J$ one has $K_I\subseteq L_J$ and $K_J\subseteq L_I$.

To see existence and compatibility, first allow any optimal pairs for nested sets. The pairs

$$
 (K_I\cap K_J,L_I+L_J),\qquad
 (K_I+K_J,L_I\cap L_J)
$$

are feasible on $I$ and $J$ respectively. The sum of their four dimensions equals the old total, so both are still optimal. With $I=J$ this gives closure under intersection of first spaces, hence a unique least one. Each optimal second space is the full annihilator of the first within the opposite side. If $K_I$ is least, the first intersection must equal $K_I$. This proves both nested inclusions, even for an arbitrary optimum at $J$. For disjoint sets use $I\subseteq\bar J$ with the reversed pair $(L_J,K_J)$ and interchange $I,J$.

The minimum $a_I+b_I$ is a symmetric submodular function of $I$. Symmetry follows by transposing the pair. For arbitrary $I,J$ the same intersection and sum construction gives feasible pairs on $I\cap J$ and $I\cup J$, respectively. Their total codimension equals the original total, proving the submodular inequality. This claim concerns only the projection term.

**Computation.** The vanishing-space calculation is a form of noncommutative rank. Here are details including the tie break. For any vector-valued bilinear map $T:X\times Y\to D$, take the matrix space $\mathcal B\subseteq\operatorname{Hom}(X,Y^*)$ spanned by its scalar coordinates. For a first space $K$ the largest second space is $(\mathcal B K)^\perp$, so maximizing the dimension sum is equivalent to maximizing $\dim K-\dim\mathcal B K$. For square matrices a maximizing subspace is furnished by [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5 and Corollary 1.7(2)](https://arxiv.org/pdf/1512.03531), including over small finite fields. Indeed for a rank $rd$ matrix in the $d$-fold blow-up, its restriction to $d$ copies of $K$ has image in $d$ copies of $\mathcal B K$, giving the upper bound $n-r$ in size $n$. The algorithm returns a subspace attaining it. Rectangular matrices may be padded by zero rows or columns. Extra domain coordinates contribute exactly their dimension to the optimum and projecting an optimum back gives an optimum. This follows by dimension of the projection kernel and the fact that the image under the matrices is unchanged.

Choose $D_0>\dim X+\dim Y$ of linear size. Apply this calculation with $D_0$ copies of $X$ and $D_0+1$ copies of $Y$, recording $T(x_i,y_j)$ separately for every pair of copies. The spans of the projections of the two returned spaces onto individual copies give a feasible pair $K,L$ in $X,Y$ because all pairs were tested. Replacing the two spaces by the full products of $K$ and $L$ only enlarges them. Thus the projected spans maximize

$$
 D_0(\dim K+\dim L)+\dim L.
$$

This first maximizes the dimension sum and then minimizes $\dim K$. The least first space proved above is therefore returned. All these calculations take deterministic polynomial time. They minimize the projection dimension, without asserting optimality for the residual dimension below.

## 2. States on an edge

Suppress the index $I$ and use $s$ inside and $t$ outside. Write

$$
 R(s+t)=A(s)+B(t)+T(s,t),\qquad A(s)=R(s),\qquad B(t)=R(t)-R(0).
$$

For $p=Ps,u=Qt$ let $s_0,t_0$ be fixed linear lifts. On this pair of fibers the equation separates into

$$
 R(s+t)=C_u(s)+D_{p,u}(t),\qquad
 C_u(s)=A(s)+T(s,t_0),\qquad
 D_{p,u}(t)=B(t)+T(s_0,t)-T(s_0,t_0).
$$

This holds since $T(s-s_0,t-t_0)=0$. Let $U_{p,u}$ and $V_{p,u}$ be the spans of the respective vector coefficients, constants included, in formal kernel coordinates $s=s_0+\xi,t=t_0+\eta$. Set

$$
 h_I=\max_{p,u}\dim(U_{p,u}\cap V_{p,u}),\qquad
 w=\max_I(a_I+b_I+h_I).
$$

Use zero for an empty maximum. All spaces use only coefficient extraction and linear algebra, with $q^{a_I+b_I}$ projected pairs to try.

An edge state is $(p,u,c)$ with $c\in U_{p,u}\cap V_{p,u}$. It describes inside assignments satisfying $Ps=p$ and $C_u(s)=c$ under the stated outside projection $u$. A full solution necessarily produces such a state since $c=-D_{p,u}(t)$. The number of possible states is at most $q^w$. For any two inside assignments in the state and **every** outside assignment projecting to $u$, the vector $R$ has the same value, including when it is nonzero.

## 3. Compiling the tree

At each leaf keep the values that satisfy the indicated inside conditions for each state. Store a representative for every nonempty state. For a parent with children $I,J$ write $M=I\cup J$. Consider a pair of nonempty child states and a proposed parent outside projection $u_M$. Use a fixed lift $t_0$ of $u_M$ and child representatives $s_I,s_J$. Check

$$
 Q_I(s_J+t_0)=u_I,\qquad Q_J(s_I+t_0)=u_J.
$$

Both tests are independent of the representatives and the chosen lift because $K_J,L_M\subseteq L_I$ and $K_I,L_M\subseteq L_J$. The parent projection $P_M(s_I+s_J)$ is independent of the representatives since $K_I,K_J\subseteq K_M$.

If both tests pass, evaluate the parent inside residual $C_{u_M}(s_I+s_J)$. This also is independent of the representatives. Indeed replacing the first child holds $R(s_I+s_J+t_0)$ fixed by the last observation of Section 2. Replacing the second does the same since its outside projection is still correct. The outside term of the parent is unchanged. Keep the transition into the computed parent state if the inside residual belongs to the required intersection.

At the root the outside space is zero. Check the two child projections with $t_0=0$, and require $R(s_I+s_J)=0$ directly. The same argument proves independence from the representatives. A tree with just one leaf can be handled by direct evaluation.

Each accepted transition therefore allows the entire Cartesian product of the child lists. By induction every assignment represented at the root is a solution. Conversely for any full solution its actual projections and residuals pass every test, so its leaf choices are represented. This proof permits the intermediate lists to contain assignments without a global extension.

Write the affine output tuple as a constant plus a sum of one contribution from each scalar parameter. Use these contributions as the leaf values, represent each transition by an independent sum and each state by the union of its transitions. Add the constant once. Store each state once, sharing its circuit as needed. There are at most $q^{2w}$ child pairs and $q^w$ parent outside values per node. Constructing the circuit thus costs $\operatorname{poly}(N)2^{O_q(w)}$. The independent choices correspond to disjoint sets of leaves. Empty sets can be discarded throughout.

## 4. From the circuit to actual comparisons

Apply [Theorem 1 on sums](Sums.md) to this circuit. For unrestricted comparisons every pair of solutions differs by composition with a source automorphism. Thus a nonempty joint determinant image is already a coset of a subgroup of $(k^\times)^3$. With a base representative $g_0$ and further actual representatives $g_i$ whose determinants generate the coset affinely, the self maps $g_0^{-1}g_i$ generate its difference group on determinants. A search in the group of at most $(q-1)^3$ triples gives words in these self maps. Composing with $g_0$ supplies witnesses. The same argument works for isomorphisms of prescribed additional tensor data. For arbitrary extra equations lacking the coset property this corollary returns only the hull.

## 5. Why the matrix intersections can disappear

For example consider matrices and their inverses of the form

$$
 X=\begin{pmatrix}D&A\\0&I\end{pmatrix},\qquad
 Y=\begin{pmatrix}E&B\\0&I\end{pmatrix},
$$

with diagonal $D,E$ of order $n$ and arbitrary $n$ by $n$ matrices $A,B$. The equations $d_i e_i=1$ and $b_{ij}+e_i a_{ij}=0$ give exactly $Y=X^{-1}$. Use a tree of rows, each row consisting of the sibling pairs $(d_i,e_i)$ and $(a_{ij},b_{ij})$ combined by a binary tree. A whole-row cut has no mixed terms. A partial-row cut has a vanishing pair of total codimension at most two, by fixing $e_i$ on its side and if needed the member of a split pair on that side.

For the prescribed optimal projections the equation width is also bounded. To check this directly, a cut splitting a single leaf has a projection on the inside of dimension at most one, and for fixed projections the inside coefficient span has dimension at most three from the constant, linear and quadratic terms in that scalar. At any other partial-row cut the crossing terms are $e_i$ times the variables $a_{ij}$ on the opposite side. Their joint vanishing on a product of kernels requires either killing $e_i$ or killing all those opposite variables. When several cross, only the first option minimizes codimension. When exactly one crosses either option is possible. Killing $e_i$ makes all equations local to one side after fixing the projected value, up to the constant vector. Killing the sole crossing $a_{ij}$ leaves just one equation involving both sides after fixing its value. Hence the intersection dimension is at most two. At a whole-row cut at most the constant contributes to the intersection. These estimates allow the constant to be assigned entirely to the inside as in Section 2.

In contrast, across a cut separating two nonempty sets of whole rows the row spans of the coefficient matrices of $X$ on each side both contain the entire last $n$-dimensional coordinate space, by the free entries of $A$. This example illustrates the distinction between the two width tests on a system of matrix equations. It is not a lower bound on any other determinant algorithm.

The equation width also tolerates dense changes of equation coordinates. For an invertible linear transformation $S$ of the residual vector, the polar form changes to $ST$. The minimizing kernels are identical. With the same lifts, both coefficient spans are carried by $S$, so every intersection dimension is unchanged. For instance, replacing the first scalar equation of the example by the sum of all equations is invertible. The resulting single constraint involves all variables, so directly putting scopes into a graph makes every pair of variables adjacent. The width calculation above is unaffected. One could also undo the transformation if it were known.

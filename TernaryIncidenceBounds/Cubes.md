# Eight overlapping cubes and an exact binary reduction of ternary visibility

The physical optimization over finite dimensions for $k$ ternary measurements equals a problem with positive two-by-two block matrices on the edges of $\{+,-,*\}^k$. Only the $2^k$ ordinary cubes obtained by fixing signs are tested for an upper matrix bound. For $k=3$ this gives 27 vertices, 54 edges, and eight tests on eight vertices each. The measurement optimization in the objective separates into independent binary effects. No projectivity or rank equations remain in this formula. A second symmetry reduction gives a single cube on eight vertices with twelve edges, at the price of local reflection symmetries.

The [incidence formulation](../TernaryPhaseOptimum/Incidence.md) uses cyclic outcome symmetry. Here we use all outcome permutations. The extra reflections are important because they turn each local three-outcome choice into a binary split. All matrices are complex. The visibility is generalized, so parent marginals must dominate the prescribed multiple of the inputs.

## 1. The optimization

Write $\chi_k$ for the infimum of visibility over all finite-dimensional families of $k$ ternary POVMs. At each vertex $v$ of $\{+,-,*\}^k$ take a finite-dimensional space $K_v$ of arbitrary size, a positive matrix $Z_v$ on it, and set $d_v=2^{\#\{j:v_j=*\}}$. Require
$$
 \sum_v d_v\operatorname{Tr}Z_v=1.
$$
An edge joins a vertex $v$ having a sign $s$ in coordinate $i$ to the vertex $w$ obtained by replacing it by a star. Put one positive block matrix on each such edge,
$$
 Y_{wi,s}=
 \begin{pmatrix}
 A_s&D_s\\
 D_s^*&B_s
 \end{pmatrix}\ \ge0
 \qquad\text{on }K_v\oplus K_w.
$$
Here the blocks in formulas for a given $w,i$ suppress those two subscripts. For $\epsilon\in\{+,-\}^k$ let $C_\epsilon$ consist of vertices with entries in $\{\epsilon_i,*\}$ at each $i$. Require
$$
 \sum_{e\subset C_\epsilon}Y_e\ \le\ \bigoplus_{v\in C_\epsilon} Z_v . \tag{1}
$$
Each edge is extended by zero to the cube. The same matrix is used in all cubes containing it.

For each $w,i$ with $w_i=*$ choose an arbitrary effect $0\le E\le I$ on $K_w$, independently for every such pair, and put $E_+=E$, $E_-=I-E$. Define
$$
 \begin{aligned}
 \Phi_{wi}
 =\sum_{s=+,-}\left[
 \operatorname{Tr} A_s+2\operatorname{Tr}(E_s B_s)
 +2\sqrt2\operatorname{Tr}\sqrt{D_s E_s D_s^*}
 \right].
 \end{aligned}
$$

**Theorem.** One has
$$
 \boxed{\displaystyle
 \chi_k^{-1}=\sup \sum_{w,i: \,w_i=*}\frac{d_w}{2}\Phi_{wi}.} \tag{2}
$$
The supremum is over the data above. For fixed $Y$ the maximization at each $w,i$ is a concave maximization over one positive contraction. Equivalently replace the last trace by $\operatorname{Re}\operatorname{Tr}F_s$ with
$$
 \begin{pmatrix} D_s E_s D_s^* & F_s\\ F_s^*& I\end{pmatrix}\ge0 .
$$
Indeed $F_s F_s^*\le D_s E_s D_s^*$ bounds its trace by the trace of the positive square root, with equality attainable. This description also proves the claimed concavity by taking convex combinations of feasible lifts for fixed $Y$. It does not assert joint concavity in $Y,E$.

Every feasible value in (2) with maximum vertex dimension $m$ is witnessed as a dual score for actual ternary projective measurements in dimension at most $6^k m$. Conversely every projective family on dimension $m$ admits data of maximum vertex dimension at most $2^k m$ giving at least its reciprocal visibility. Thus in each direction bounds at fixed matrix size have a direct finite-dimensional meaning.


## 2. Proof of the binary reduction

An input POVM family $P$ admits simultaneous projective dilation. For each setting extend the isometry with components $\sqrt{P_{ia}}$ to a unitary from a common enlarged space with the same initial copy. Compressing a parent shows that this dilation can only decrease visibility. Hence it suffices to consider projective inputs.

For a fixed family the reciprocal visibility is the maximum of
$$
 \sum_{i,a}\operatorname{Tr}(P_{ia}Y_{ia}),\qquad
 Y_{ia}\ge0,\quad \operatorname{Tr}Z=1,\quad
 Z\ge\sum_i Y_{i,a_i}\quad\text{for every tuple }(a_i).
$$
Indeed minimize $t$ for positive joint effects summing to $tI$ with marginals dominating $P_{ia}$. Division by $t$ gives the visibility interpretation. The equality multiplier $Z$ and marginal multipliers $Y_{ia}$ give exactly the displayed dual upon minimizing over $t$ and the positive effects. Large common positive scalar effects are strictly feasible, so finite-dimensional semidefinite duality applies.

Put $G=S_3^k$, acting separately on the labels of the settings. Take the direct sum of all relabelings of a projective family on dimension $m$, with block $g$ at label $a$ of setting $i$ given by $P_{i,g_i^{-1}(a)}$. The visibility is unchanged by direct sums of relabeled parents and compression to the identity summand. The left regular action permutes the labels covariantly. Averaging optimal duals over the same action including the relabeling gives invariant $Z$ and covariant $Y$. Thus the sole tuple inequality required is the one for all zero outcomes.

Use the three irreducibles of $S_3$, namely trivial $+$, sign $-$, and standard $*$ of dimension two. The subgroup fixing outcome zero is generated by the transposition of the other two outcomes. Its two eigenlines on the standard representation are spanned by $(2,-1,-1)$ and $(0,1,-1)$, respectively of signs $+$ and $-$. Use unit vectors along them. In the isotypic decomposition
$$
 \bigoplus_v H_v\otimes K_v,
$$
$H_v$ is the tensor product of the indicated irreducibles, of dimension $d_v$, and $\dim K_v=d_v m$ by regular multiplicity. Schur's lemma gives $Z=\bigoplus_v I_{H_v}\otimes Z_v$. The joint eigenspace of the $k$ transpositions for signs $\epsilon$ identifies with $\bigoplus_{v\in C_\epsilon}K_v$.

For setting $i$, both $Y_{i0}$ and $P_{i0}$ commute with all other permutation factors and with the transposition at $i$. Fixing all other irreducibles and a transposition sign $s$ at $i$, each operator is therefore identity on the other representation factors times one block on $K_v\oplus K_w$, for the edge indexed by $w,i,s$. For $Y_{i0}$ this is exactly $Y_{wi,s}$. In particular the blocks are identical in all the cubes in which they occur. On the joint eigenspaces the all-zero tuple inequality is precisely (1).

Write the corresponding block for $P_{i0}$ as
$$
 \begin{pmatrix} L_s & T_s^*\\ T_s & C_s\end{pmatrix}.
$$
Averaging over the $i$-th permutation group gives $I/3$ by completeness. The two one-dimensional representations therefore have $L_s=I/3$, and taking the partial trace on the standard representation gives $C_++C_-=2I/3$. Idempotence now implies
$$
 T_s=\frac{\sqrt2}{3}U_s,\quad U_s^*U_s=I,\qquad
 C_s U_s=\frac23 U_s,\qquad
 C_s-C_s^2=\frac29 U_sU_s^* .
$$
On the orthogonal complement of the range of $U_s$, the self-adjoint $C_s$ is a projection bounded by $2I/3$, hence zero. Thus $C_s=2U_sU_s^*/3$, and the two isometries have complementary ranges. Conversely any such pair yields a projection with the specified group average. Its three translates are well defined by transposition invariance, and sum to the identity, hence are orthogonal. Different $w,i$ allow independent choices since the relevant blocks either belong to different settings or are on distinct summands of that setting.

In the dual objective each block occurs with multiplicity $d_w/2$, and summing over the three labels cancels the factor $1/3$. Its contribution before multiplicity is
$$
 \operatorname{Tr} A_s+2\operatorname{Tr}(U_sU_s^* B_s)
 +2\sqrt2\operatorname{Re}\operatorname{Tr}(D_s U_s).
$$
For a fixed range projection $\Pi_s=U_s U_s^*$, varying the isometry by right unitary rotations attains the maximum $\operatorname{Tr}\sqrt{D_s\Pi_sD_s^*}$ for the real trace, by polar decomposition. The rotations are independent. This proves one direction of (2) and the stated forward size estimate for projective inputs.

Conversely take arbitrary feasible data with $\dim K_v\le m$. Enlarge to $K'_v$ of dimension $d_v m$ and extend $Z_v,Y_{wi,s}$ by zero. For each $w,i$, the two effects dilate to complementary projections $\Pi_s$ on $K'_w$ of ranks $d_w m/2$. Indeed map $\xi\in K_w$ to $(\sqrt E\xi,\sqrt{I-E}\xi)$ in a sum of two spaces each of size $d_w m/2\ge m$, then extend to a unitary from $K'_w$ and pull back the coordinate projections. Such dilations can be chosen independently even on the same space. Choose isometries from the enlarged sign spaces onto the two ranges with the maximizing rotations. Zero extension ensures that the traces involving $\Pi_s$ give exactly the traces involving $E_s$ on the original spaces. Building the projective inputs as above and translating the dual blocks gives the claimed value in dimension $\sum_v d_v^2m=6^k m$. This proves (2).

## 3. A single cube

The following version uses a single positive matrix inequality coupling the edges. At each subset $S\subseteq\{1,\ldots,k\}$ take a space $K_S$, commuting self-adjoint unitaries $J_{S,j}$ for $j\in S$, and $Z_S\ge0$ commuting with them. Normalize $\sum_S\operatorname{Tr}Z_S=1$.

For $i\in S$ put $R=S\setminus\{i\}$ and take
$$
 Y_{S,i}=\begin{pmatrix} A&D\\D^*&B\end{pmatrix}\ge0
 \quad\text{on } K_R\oplus K_S,
 \qquad 0\le E_{S,i}\le I\quad\text{on }K_S .
$$
Require that $Y_{S,i}$ commute with $J_{R,j}\oplus J_{S,j}$ for all $j\in R$. Require $E=E_{S,i}$ to commute with $J_{S,j}$ for $j\in R$ and satisfy $J_{S,i}E J_{S,i}=I-E$. In particular, $2E-I$ changes sign under the $i$-th reflection. Different effects at the same vertex need not commute. With zero extensions impose
$$
 \sum_{S,i\in S}Y_{S,i}\le\bigoplus_S Z_S. \tag{3}
$$

**Theorem.** The reciprocal $\chi_k^{-1}$ is exactly the supremum of
$$
 \sum_{S,i\in S}
 \left[\operatorname{Tr} A+2\operatorname{Tr}(EB)
 +2\sqrt2\operatorname{Tr}\sqrt{D E D^*}\right] \tag{4}
$$
over these data, using the blocks and effect of each edge in its summand.

**Proof.** The group of independent changes of the $k$ signs acts on (2), preserving stars and transporting vertex spaces, edge matrices and effects. A flip of coordinate $i$ exchanges the two effects indexed by $s$ at $w,i$. Form the direct sum of all translates, scaling all $Y,Z$ by $2^{-k}$ and leaving effects unscaled. The objective is preserved by additivity on direct sums and positive homogeneity in $Y$. The group now acts unitarily on the data by permutation of summands.

Choose representatives having only plus signs off the set $S$ of stars. The stabilizer is generated by the flips at $j\in S$, acting on the representative space by commuting reflections $J_{S,j}$. A representative edge has stabilizer generated by flips at $j\in R$, giving the commutation relations stated above. The flip at $i$ carries the plus effect at the starred endpoint to its complement. The representative cube obeys (3). Its vertex $S$ has $2^{k-|S|}$ copies in the full system, each weighted by $2^{|S|}$ in normalization. The edge $S,i$ has $2^{k-|S|+1}$ copies, each weighted by $2^{|S|-1}$ in the objective. Both multiplicities after weighting are $2^k$. Thus multiplying the representative $Y,Z$ by $2^k$ gives the stated normalization and preserves the score.

Conversely, use $K_S$ for every vertex with stars $S$. A flip in a set $T$ of coordinates transports that vertex space to its image by $\prod_{j\in T\cap S}J_{S,j}$. This defines an action since the reflections commute and the star sets are unchanged. Transport the representative $Z,Y$ to all vertices and edges, and the plus effects to both signed effects. These assignments are independent of the transporting flip by the stabilizer conditions. The two effects at each pair sum to the identity by the complement relation. Every cube inequality follows by transport of (3). Divide $Y,Z$ throughout by $2^k$, using the same counts, to obtain feasible data in (2) at the same value. This proves the theorem.

## 4. Sharp target

For three settings the [phase family](../TernaryPhaseOptimum/Root.md) supplies a projective example in dimension six at visibility $1/(1+s_*)$. Consequently (4) can reach at least $1+s_*$ with maximum vertex dimension at most $2^3\cdot 2^3\cdot 6=384$, by the regular enlargement and sign symmetrization. A score exceeding $1+s_*$ in (4) at any finite size $m$ gives an actual counterexample to phase optimality in dimension at most $216m$. The sharp [81-edge inequality](../TernaryPhaseOptimum/Incidence.md) is equivalent to bounding (4) by $1+s_*$ for arbitrary sizes on the twelve edges of the three-dimensional cube. The reductions do not prove this last bound or any uniform cutoff in $m$.

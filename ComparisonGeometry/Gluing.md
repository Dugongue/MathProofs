# Gaps, common cores and mixed comparisons

We use the [drawing model](README.md). A dimension spectrum lists the affine dimensions of all drawings realizing the specified answers. The first theorem uses finite records. The others glue complete systems, with no choices left inside each individual piece.

## Theorem 1. Gaps invisible to every individual distance ranking

For positive integers $b_1,\ldots,b_s$ with sum $m-1$, a tie record on $m+1$ labels has spectrum

$$
 \left\{1+\sum_{j\in J}b_j \ \middle|\ J\subseteq\{1,\ldots,s\}\right\}.
$$

One strict total ordering of **all** individual pair distances is compatible with every dimension in the spectrum. The label count is minimal, and the number of ties below is minimal for forcing the specified Gram family.

### Proof

Take $O=0$, a unit $u$ after normalization, and labels $P_i$ with $v_i=P_i-3^iu$ for $1\le i<m$. Force $u,v_1,\ldots,v_{m-1}$ mutually orthogonal, and force equal squared norms within each consecutive block of size $b_j$ by testing sums against differences. The Gram parameters are exactly the nonnegative block values $t_j$. All assignments are possible by perpendicular placement, since projections distinguish labels. Dimension counts the unit and every vector in a positive block.

At the origin of parameter space the projected positions are $0,1,3,\ldots,3^{m-1}$. Differences of two powers $3^a-3^b$ with $a>b$ have valuation $b$ at three and remaining factor $3^{a-b}-1>1$, so each difference identifies its endpoints and none is a pure power. Thus all distances are distinct. Continuity preserves their order for every sufficiently small choice of parameters. Each desired support occurs there. If desired, append the strict ordering using comparisons of changes, as in T3.

Maximum dimension $m$ needs $m+1$ labels. The tie count is $\binom m2+m-1-s$. The normalized symmetric Gram space has dimension $m(m+1)/2-1$, and the family has dimension $s$ through a positive definite member. Strict conditions are open there, so each unit of codimension needs at least one linear equality. This proves the tie claim for that family.

In particular a single block leaves just dimensions one and $m$, even with the distance ranking fixed.

## Theorem 2. All dimensions of a common-core amalgam

Take finitely many complete systems whose label sets intersect pairwise in exactly the same core $C$, with at least two core labels. Suppose their restrictions to $C$ coincide. Normalize on a core pair and align the common drawing by full-answer rigidity. Put a core label at zero. Write $A$ for the span of the core, $c=\dim A$, and in each piece write a noncore position as

$$
 p_x=a_x+z_x,\qquad a_x\in A,\quad z_x\in E_i,
$$

where $E_i$ is the span of the residuals in piece $i$, perpendicular to $A$, of dimension $d_i$.

If two labels from different pieces outside the core have equal projections and both residuals zero, no amalgam exists. Otherwise all and only dimensions $c+k$ with

$$
 \max_i d_i\le k\le\sum_i d_i
$$

occur, subject to the following single exception at $k=1$.

Choose arbitrary oriented unit coordinates on the nonzero residual lines, writing $r_x$ for the signed residuals. For every cross pair with $a_x=a_y$ and $|r_x|=|r_y|>0$, draw an edge between its pieces with sign $-\operatorname{sgn}(r_xr_y)$. Dimension $c+1$ occurs in the indicated range exactly when the sign product on every cycle is positive, including cycles of two parallel edges.

### Proof

All choices are isometric embeddings $E_i\to\mathbb R^k$ whose images span and which avoid coincidences. This follows by fixing the core in the isometries of the complete pieces. Conversely any such placements give a drawing and hence all joint answers. The bounds and the zero-dimensional case follow immediately.

For $k=1$, the orientation choices $\epsilon_i$ must satisfy $\epsilon_i\epsilon_j$ equal to each edge sign to avoid collision. Multiply round a cycle for necessity. For sufficiency propagate signs on a spanning forest, using the cycle tests for the other edges.

For $k\ge2$, assign the successive orthonormal bases cyclically to coordinate axes, without restarting the cycle at piece boundaries. The bounds ensure no repetition within a basis and coverage of all axes. Spanning survives small independent rotations. Each possible cross collision is closed with empty interior among these rotations, since one nonzero residual can be moved while holding the other piece fixed. A finite union of such closed sets cannot cover the open spanning neighborhood.

For instance three identical triangles on one common base, each with a separate third label at the same projection and altitude, have a negative triangle of signs. They require at least two residual dimensions.

## Theorem 3. Exact range, including endpoint ties

For two pieces as above, exclude the permanent collision obstruction. Write $E,F$ for their residual spaces. A displacement in the combined drawing has components $(a,e,f)$ obtained by summing its formal contributions in $A,E,F$ separately. For the two alternative displacements from a subject write $(a_i,e_i,f_i)$, $i=1,2$. Put

$$
 C_0=\sum_{i=1}^2(-1)^{i+1}(\|a_i\|^2+\|e_i\|^2+\|f_i\|^2),
 \qquad M=e_1f_1^T-e_2f_2^T.
$$

Let $M=U|M|$ be its polar decomposition with $U$ zero on the kernel. Set $S=(\ker M)^\perp$ and $w=2\operatorname{tr}|M|$. The range of the first squared distance minus the second is $\{C_0\}$ when $M=0$. Otherwise it contains the whole open interval $(C_0-w,C_0+w)$ and no points beyond the closed interval. For $\delta=\pm1$ the endpoint $C_0+\delta w$ is included exactly when **no** cross pair $x,y$ from the first and second pieces satisfies

$$
 a_x=a_y,\qquad 0\ne z_y\in S,\qquad z_x=\delta U z_y.
$$

Here $a_x,a_y$ denote label projections as in Theorem 2. Thus even when zero is an endpoint one can decide whether a tie is possible.

### Proof

After choosing orthonormal bases in the residual spaces, joint residual Grams are exactly

$$
 \begin{pmatrix}I&T\\T^T&I\end{pmatrix},
 \qquad T:F\longrightarrow E,\quad \|T\|_{\rm op}\le1.
$$

Indeed the quadratic form is $\|e+Tf\|^2+\langle f,(I-T^TT)f\rangle$. This also gives total dimension $c+\dim E+\operatorname{rank}(I-T^TT)$. A cross collision requires equal projections, equal residual norms and $Tz_y=z_x$, and those conditions suffice by the same formula. In particular strict contractions are safe.

The distance difference is $C_0+2\operatorname{tr}(M^TT)$. Summing over singular vector pairs bounds the absolute trace by $\operatorname{tr}|M|$. Taking $T=tU$ for $-1<t<1$ proves the interior assertion. Equality with sign $\delta$ requires equality for every positive singular value, hence $T=\delta U$ on $S$ by equality in Cauchy–Schwarz. This forces precisely the stated obstruction on $S$. Conversely $\delta U$ strictly shortens every vector outside $S$, so cannot introduce another collision. For $M=0$ take $T=0$.

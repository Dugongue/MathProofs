# Rigidity of shortest binary cube decompositions with finitely many slice planes

Let $S$ be a binary signature tensor with $d>0$ marker coordinates and data space $D=\mathbb F_2^n$. Entries with at least two marker positions vanish. Suppose the one-marker data slices $Q_1,\ldots,Q_d$ are linearly independent alternating matrices. Write $U$ for their span and $Q(v)=\sum_i v_iQ_i$. A plane of a rank-two alternating matrix is its column space. All finiteness hypotheses below concern geometric points over the algebraic closure of the binary field.

**Rigidity theorem.** Suppose the projective rank-two locus of $U$ is finite. Every expression for $S$ as a sum of $4d$ binary cubes consists of $d$ blocks. In each block the marker vector is constant and the data vectors run through the four points of an affine plane. The marker vectors of the blocks form a basis. The wedges of the direction planes form the dual basis under $Q$ in the sense described below. This partition is unique. In particular, equality forces a basis of rank-two matrices over the binary field itself.

No reducedness of the finite locus is required. The lower bound of $4d$ and the generic-vector argument used below are from [Obozov et al., Theorem 6.1 and §§6–8](https://hexagonmath.org/2612.02107v1). An invertible binary marker change puts an identity minor in the slice list by row reduction and so supplies the private entries used there. Such changes preserve the asserted block structure.

## From the generic eigenvectors to fixed planes

Stack the $4d$ cube vectors as columns. Write $Wv$ for the marker row combination with coefficients $v$, $Xx$ for the data row combination with coefficients $x\in D^*$ and $A_xv=(Xx)\circ(Wv)$ for coordinatewise product. Write $W_0=\operatorname{im}W$. Extend scalars to the algebraic closure $K$ of a rational function field on three independent generic data covectors $a,b,c$ over $\mathbb F_2$. Denote by $k$ the algebraic closure of $\mathbb F_2$ in $K$. The marker map is injective by independence of the slices. Direct contraction gives

$$
\langle A_xv,A_yv\rangle=Q(v^{[2]})(x,y),
\qquad A_yv\perp W_0,
$$

where $[2]$ squares the coefficients. The first identity uses ordinary bilinear dot product, and the second uses the vanishing two-marker entries.

We use two conclusions from the proof in §§8.2–8.3 of the cited paper. First, the maps $A_a,A_b$ modulo $W_0$ give a direct sum of two copies of $K^d$. Second, there is a basis $v_1,\ldots,v_d$ such that $F_i=Q(v_i^{[2]})$ has rank two, $F_i(a,b)\ne0$ and

$$
A_cv_i\equiv \lambda_i A_av_i+\mu_i A_bv_i\pmod{W_0}.
$$

Indeed these are the common eigenvectors in equation (8.2) and the conclusions of (8.3). The $F_i$ are independent since the determinant of the squared basis matrix is the square of its determinant.

Each projective $F_i$ belongs to the finite locus, so is defined over $k$. To see this, in any normalized affine chart of a finite algebraic set each coordinate satisfies a nonzero univariate polynomial over $k$ by the Nullstellensatz, and the same equations hold at $K$-points. Independence of the slices and unique square roots now let us rescale each $v_i$ to have entries in $k$. For this fixed vector the linear map

$$
B_i:x\longmapsto A_xv_i\bmod W_0
$$

is defined over $k$. It has rank at most two since the images of three independent generic covectors are dependent. Indeed all three-column minors vanish identically as polynomials in their coordinates. Its kernel lies in the radical of $F_i$ by the displayed contraction identity. Thus the rank is two and the kernel is exactly the annihilator $H_i$ of the plane $P_i=\operatorname{im}F_i$. Moreover the images of all the $B_i$ form a direct sum since their bases $B_i(a),B_i(b)$ together are independent.

Two distinct $P_i,P_j$ have zero intersection. If they shared a line, the corresponding wedges would share a factor and every nonzero linear combination would have rank two. This gives a projective line in the finite locus.

## Forcing affine support and descent

Write $w_i=Wv_i$. For $x\in H_i$ there are unique linear coefficients with

$$
(Xx)\circ w_i=\sum_j c_j(x)w_j .
$$

Multiply by $Xy$ for $y\in H_i$ and interchange $x,y$. Reducing modulo $W_0$ and using the direct sum gives

$$
c_j(x)B_j(y)=c_j(y)B_j(x)
$$

for every $j$. If $j\ne i$, the restriction of $B_j$ to $H_i$ has rank two, since any functional on $P_j$ extends to one vanishing on $P_i$. Therefore $c_j=0$. It follows that every data vector in the support of $w_i$ evaluates to the same value $c_i(x)$ at each $x\in H_i$. Choosing any such data vector $t_i$, the support lies over $t_i+P_i$.

The data differences from $t_i$ on that support span $P_i$. In fact any covector vanishing on those differences gives a scalar multiple of $w_i$ upon multiplication and so belongs to $\ker B_i=H_i$. These differences are binary. Hence $P_i$ has a binary basis $r_i,s_i$, and $F_i$ is a scalar multiple of the binary wedge $L_i=r_i s_i^t+s_i r_i^t$. Rescale $v_i$ once more so $Q(v_i^{[2]})=L_i$. Solving the independent binary system gives binary $v_i^{[2]}$ and therefore binary $v_i$. Thus $w_i$ is binary and the data in its support lie in the four-point binary plane $T_i=t_i+\langle r_i,s_i\rangle_{\mathbb F_2}$.

## Excluding mixed marker columns

For each $i$, the number of columns selected by $w_i$ is even and their data sum is zero by the vanishing repeated-marker entries. The parities of their multiplicities at the four points of $T_i$ must therefore all coincide, by reading the two direction coefficients and the total parity. They cannot all be zero since the sum of their data outer products is $L_i\ne0$. Each multiplicity is odd.

Group the columns by data value $z$. In this group the active rows are precisely those $w_i$ with $z\in T_i$. Each has self-pairing one. Distinct active rows pair to zero in this group because their global pairing vanishes and $T_i,T_j$ intersect in at most one point. Thus the active rows are orthonormal and the group has at least as many columns as active rows. Summing the latter counts gives $4d$, forcing equality in every group, even those with no active rows.

Within a group the coordinatewise product of any two distinct active rows is orthogonal to every active row. Indeed the corresponding three-marker contraction vanishes globally, and again only this data value can contribute. The rows form a basis of the group space, so the product is zero. Consequently their supports are disjoint and nonempty in a square array, giving a permutation matrix. Each column is selected by exactly one $w_i$, with each row selecting its four data points once. In the original marker coordinates this means that block $i$ has constant marker vector $\eta_i$ determined by $v_j^t\eta_i=\delta_{ij}$. The independent marker vectors recover the blocks by grouping equal marker values, proving uniqueness.

## Counting consequence

Write $C(t;r,s)$ for the sum of the four cubes at $t+\alpha r+\beta s$ over binary $\alpha,\beta$. To count unordered decompositions of length $4d$, enumerate unordered bases of $U$ consisting of binary rank-two wedges $L_i$. For each choose any binary direction basis $r_i,s_i$ and solve for translations $t_i$ modulo their planes. The condition on the data-only tensor $S_D$ is

$$
\sum_i \Delta(L_i,t_i)= S_D+\sum_i C(0;r_i,s_i),\qquad
\Delta(L,t)_{abc}=L_{ab}t_c+L_{bc}t_a+L_{ca}t_b .
$$

Indeed expansion of the four cubes gives this translation identity. It also gives zero for entries with two or more markers and the wedge times the marker vector for mixed entries. The marker vectors are uniquely determined as the duals above with $v_i=Q^{-1}(L_i)$. Thus every solution gives one decomposition and rigidity gives the inverse. A consistent basis contributes exactly $2^{d(n-2)-\rho}$ decompositions where $\rho$ is the rank of the linear map $U\otimes D\to\bigwedge^3D$ sending $L\otimes t$ to $L\wedge t$. The image is independent of the basis, and translation by a direction vector changes no plane. An inconsistent basis contributes zero. All cubes in a shortest decomposition are distinct, so ordered counts multiply by $(4d)!$.

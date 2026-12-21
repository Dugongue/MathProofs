# Sharp quadratic exponent for the degrees of equations of three-factor Segre secants

Work over $\mathbb C$. Let $V_r$ denote the affine cone of tensors of border rank at most $r$.

**Theorem.** There is an absolute constant $m$ such that for every sufficiently large $r$, some affine line of tensors of format $m\times r\times r$ meets $V_r$ in a finite set of $\exp(\Omega(r^2))$ distinct points. Thus at **every** other point of the line every separating equation has degree at least $\exp(\Omega(r^2))$. This holds also for format $r\times r\times r$.

The quadratic exponent is best possible up to constants. Indeed $V_r$ in cubic format is the closure of the image of a polynomial map of degree three from an affine space of dimension $3r^2$, by the definition of border rank. Its degree is at most $3^{3r^2}$. To see this, pull back a general complementary linear section, which meets the dense open part of the image in $\deg V_r$ distinct points with fibers of the generic dimension. Cut these fibers by as many general affine hyperplanes in the source as their common dimension to get a nonempty finite intersection for every fiber. Bézout gives the bound. A line not contained in the variety has at most this many points of intersection, even if special. Indeed successive hyperplanes through the line can be chosen to cut every positive-dimensional component properly, since none is contained in the line. There are also separating equations of degree at most $\deg V_r$ at any point outside $V_r$, by general linear projection to a hypersurface. Explicitly, if the projectivized variety has dimension $b$, a general codimension-$(b+1)$ subspace through the point misses it. Project from a hyperplane of that subspace avoiding the point. The projection on the variety is finite because its center is disjoint, its image misses the projected point, and the image hypersurface has degree at most the original degree. Pull back its equation.

We use the [compression and graph construction](../OrbitAndSecantEquations/SecLinear.md) and the [Schubert count with 64 flags](../OrbitAndSecantEquations/SchubertLines.md). The extra ingredient is a way to recover **each prescribed dimension in a limit**. Preserving only the total dimension of an invariant subspace would allow spurious solutions to the Schubert conditions.

## 1. A characteristic polynomial identity for limits

Recall the notation of the graph criterion in [Section 2](../OrbitAndSecantEquations/SecLinear.md). We have two copies $X,Y$ of $K$, a main space $H=X\oplus Y$, matrices
$$
 D=\begin{pmatrix}d_0&0\\0&a\end{pmatrix},
 \qquad T_0=\begin{pmatrix}0&I\\0&0\end{pmatrix},
$$
and a distinguished operator $N_J$ with lower left block $a-d_0$. Write $M_j=C_{j1}$ and $N_j=C_{j2}$ on $H$. Double all the spaces and data by tensoring with the identity on $\mathbb C^2$, doubling the realization dimension as well. Add two auxiliary operators with $e_i=h_i=I_K\otimes B_i$, $f_i=0$ where $B_i$ are the two off-diagonal matrix units of size two. These commute with the label operator $a$ in the sense required there. In formulas below the doubled symbols denote the enlarged spaces and maps until we explicitly remove the doubling.

**Claim.** If the constructed array is in the closure of realizations, the plane $W$ in the graph criterion may be chosen $D$-invariant, with
$$
                  \chi_{D|W}=\chi_a .
$$
Here $\chi$ denotes a characteristic polynomial. Moreover $W$ is a doubled plane. After removing the doubling the same equality holds for the original data.

**Proof.** As in the graph criterion, work on the open chart normalized by $C_{21}$. First consider exact realizations. Restrict the maps $Q_i$ to $H$ and project the $P_i$ to $H$, so all formulas refer to the main blocks. Now $W=\operatorname{im}P_2$, $Q_2P_2=0$, $Q_1P_2=I$ and
$$
                P_2Q_1-P_1Q_2=I_H.
$$
We do not initially assume any special block forms for $M_i,N_i$ in the approximating arrays.

Define $T=P_1 P_2^{-1}$ on $W$, where $P_2$ is viewed as an isomorphism onto $W$. For $w\in W$,
$$
          P_jP_2^{-1}w=M_j w-TN_j w .
$$
Indeed $N_j w=-P_2Q_j w$. Substituting into $C_{il}w$ gives
$$
       (C_{il}+M_i N_l-M_l N_i)w=T[N_i,N_l]w.
$$
Take $i,l$ to be the two added indices. Their commutator is invertible at the target array, so work on the open set where it stays invertible. It preserves $W$ bijectively there. Thus $T$ extends regularly to all of $H$ by
$$
       T=(C_{il}+M_i N_l-M_l N_i)[N_i,N_l]^{-1}.
$$
At the target this extension is $T_0$, since $M_i=M_l=0$ and $C_{il}=T_0[N_i,N_l]$.

Apply the same construction to the transposed array, realized by $Q_i^{\mathsf T},-P_i^{\mathsf T}$. Denote its extension by $\widehat T$. At the target $\widehat T=-T_0^{\mathsf T}$ because transposition reverses the commutator. Put
$$
       S=M_J-TN_J,\qquad R'=M_J-N_J\widehat T^{\mathsf T}.
$$
For the approximating realizations $S P_2=P_J$ and $Q_2R'=Q_J$. In particular, with $B=P_2Q_2$,
$$
                        B R'=S B-N_J .
$$

Although $B$ need not stay bounded, use the isomorphism
$$
   F:W\oplus W\longrightarrow H,\quad (w,v)\longmapsto w-Tv,\qquad
   F^{-1}x=((I+TB)x,Bx).
$$
The inverse follows from $I+TB=P_2Q_1$ and $Q_2P_1=-I$. Write $F^{-1}R'F(w,v)=(w',v')$. The preceding identities give
$$
        v'=Sv-N_J(w-Tv),\qquad
        w'=R'(w-Tv)+Tv'.
$$
These expressions are regular in the normalized array, independent of the choice of a realization. Consequently the displayed operator preserves $W\oplus W$ and has characteristic polynomial $\chi_{R'}$ there, by closed conditions that persist at a limiting plane. Formally take the closure of the pairs of arrays and planes on this open chart and use properness of the Grassmannian. Preservation is a bundle map vanishing condition and the characteristic polynomial coefficients are regular on the preservation locus.

At the target,
$$
  S=\begin{pmatrix}d_0&-e_J\\0&d_0\end{pmatrix},\qquad
  R'=\begin{pmatrix}a&h_J\\0&a\end{pmatrix}.
$$
Thus $S+N_J T_0=R'-T_0N_J=D$ and $T_0D=R'T_0$. The regular operator becomes
$$
                     (w',v')=(Dw,Dv-N_Jw).
$$
This proves $D W\subseteq W$ and $\chi_{D|W}^2=\chi_a^2$. Monicity gives the claim. The two added matrix units generate the full two by two matrix algebra, so any common invariant plane is of the form $W_{\rm old}\otimes\mathbb C^2$ by applying the units to its vectors. Removing the doubling takes another monic square root. All incidences of the graph criterion descend. Conversely, any admissible graph before doubling gives one after doubling, including invariance under the two extra operators. $\square$

## 2. Subspace incidence with prescribed dimensions

Here is a general consequence useful beyond the Schubert example. Fix a finite directed graph and vector spaces $H_s=X_s\oplus Y_s$ at its vertices. For each arrow $s\to t$ fix a linear map $H_s\to H_t$. Seek subspaces $Z_s\subseteq H_s$ of dimensions $\dim Y_s$ carried into one another along every arrow. Optionally prescribe linear equations $L_s(\theta)Z_s=0$ with coefficients affine in a parameter $\theta$ and fixed target spaces. Put $n$ equal to the sum of the dimensions of the vertex spaces and equation target spaces.

There is an affine pencil of tensors with a constant number of slices and both matrix sizes and rank threshold $O(n)$ having the following properties. Constants depend only on the directed graph.

1. If one solution has every $Z_s$ a graph over $Y_s$, the tensor has border rank at most the threshold.
2. If the tensor has border rank at most the threshold, a solution exists without the graph proviso.

Thus whenever the graphs cover at least one solution at every feasible parameter, the construction is exact.

**Proof.** Replace a loop by two arrows using a fresh copy of its vertex, with the identity for the first arrow. Matching dimensions force the copies to coincide. It suffices to treat arrows between different vertices.

For each vertex take one base copy and a separate copy for each incident arrow. Also take a space $X_0$ with no $Y$ part and a space $Y_\infty$ with no $X$ part, sized below. Denote the sum of all $X$ parts by $X$ and similarly for $Y$. Assign distinct scalar labels to the vertices and to $0,\infty$, giving all copies of a vertex the same label. The operators $d_0,a$ act by these labels on the respective $X,Y$ parts.

Make $N_J$ implement each arrow from its own source copy to its own target copy. We detail why its prescribed lower left blocks are compatible with $a-d_0$. On the source $X$ part split off a complement to the kernel of the arrow's lower left block. This complement maps isomorphically to the image, for which choose a complement in the target $Y$ part. These matched pieces all have different labels at their two ends. Pair all unused $X$ pieces, including the kernels, with fresh coordinates in $Y_\infty$. Pair all unused $Y$ pieces with fresh coordinates in $X_0$. Include in $X_0$ a separate copy of the equation target spaces and pair these coordinates with further coordinates in $Y_\infty$. Use any isomorphisms on the added pairs in $N_J$. All blocks beyond the stated arrows and added isomorphisms are zero.

Now $\dim X=\dim Y$. Identify both with a single $K$ so that $a-d_0$ gives exactly these lower left blocks. Indeed, for each matched pair with map $G$ and labels $\lambda,\mu$, use the identification from the first piece to the second given by $G/(\mu-\lambda)$. In these coordinates $a$ and $d_0$ are scalar on each piece. This completes the construction of $N_J$.

Use auxiliary operators for the projectors onto individual copies, and for the identity from the base to each copy and back, extended by zero. Their lower right blocks commute with $a$. Use one more auxiliary operator taking the base copies by $L_s(\theta)$ to their equation targets in $X_0$. Its lower right block is zero. Its varying upper blocks enter the alternating array affinely, as is seen directly in the formulas of the graph criterion. Take the maps called $L,R$ in that criterion to be the projection to $X_0$ and the inclusion of $Y_\infty$.

Apply the doubling of Section 1. At a point of the realization closure the resulting plane, after removing the doubling, splits by the projections and has zero part at $0$ and full part at $\infty$. The identity arrows make all copies of one vertex identical. The multiplicity of its label in $\chi_a$ is the number of copies times $\dim Y_s$. By Section 1 the corresponding subspaces therefore have dimension $\dim Y_s$ individually. Invariance under $N_J$ gives exactly the designated arrow conditions, since any extra images in $Y_\infty$ are unrestricted. Invariance under the last operator gives the equations.

Conversely a solution by graphs gives a graph on the sum, with equal copies, zero at $0$ and the whole of $Y_\infty$ at $\infty$. Its map respects the labels and all constraints of the graph criterion. The alternating array is therefore realizable after doubling. Apply [the transfer](../OrbitAndSecantEquations/SecLinear.md) to obtain the tensor assertions. All the numbers of indices and copies are bounded in terms of the graph, and the total dimensions after enlargement are $O(n)$. $\square$

## 3. The pencil

In the [64-flag Schubert lemma](../OrbitAndSecantEquations/SchubertLines.md) take $k$ a multiple of 32, $h=k/2$ and $w=k/32$. Use a central vertex $\mathbb C[z]_{<2k}$ with desired subspace dimension $k$. For $i=1,\ldots,64$ take a vertex
$$
                          E_{k-h+w}(i)
$$
with desired dimension $h$ and an inclusion arrow to the center. Here $E_b(u)$ means the polynomials in the central space vanishing to order at least $b$ at $u$. Add a last vertex $E_{k-1}(s)$ with desired dimension one, an inclusion arrow to the center and a single linear equation
$$
                      p^{(k-1)}(s)-\theta H(p)=0
$$
on its line. Choose $s,H$ general as in that lemma.

There are precisely $N\ge\exp(\Omega(k^2))$ parameters with a solution. Indeed the central planes are the counted Schubert solutions, the intersections with the source spaces have exactly the prescribed dimensions and the additional equation separates them. Since there are finitely many solutions, one can choose a decomposition at each vertex with $\dim Y_s$ the prescribed dimension and every solution a graph. It suffices to choose $X_s$ transverse to finitely many subspaces and take any complement. Section 2 gives a pencil meeting the desired secant at exactly these $N$ parameters.

The graph is fixed and $n=O(k)$. Choose the largest multiple of 32 below $c r$ with $c>0$ sufficiently small. The matrix size in the transfer can be increased until the threshold equals $r$, by the arbitrary padding in that transfer, since the threshold is the matrix size plus the realization dimension. Zero-pad the remaining matrix coordinates to $r$ and, for cubic format, the slice coordinates to $r$. Inclusions and projections preserve the claimed equivalence. The line is nonconstant since the intersection is finite and nonempty. Restricting a separating polynomial to it gives at least $N$ distinct roots and a nonzero polynomial. This proves the theorem. $\square$

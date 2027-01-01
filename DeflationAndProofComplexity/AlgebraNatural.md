# The local equations and deflation of the natural matrix multiplication algorithm

The natural decomposition of the matrix multiplication tensor in format $(m,n,p)$ uses $r=mnp$ terms. We work over $\mathbb C$ in the **ordered factor coordinates** of the Brent equations, including all rescalings. We determine the full sequence for all $m,n,p\ge3$ and for $(2,2,2)$, and prove singularity for all $m,n,p\ge2$. This addresses the phenomena in [Li, Zhang and Ke, Table 2 and Question 6.1](https://arxiv.org/pdf/2310.11686#page=15). Their table reports experimental values in several small formats. We use the full Jacobian of [their recursive system (3.15)](https://arxiv.org/pdf/2310.11686#page=6), with generic normalization data.

Set

$$
e=r(m+n+p-1),\qquad
g=2r+m(m-1)+n(n-1)+p(p-1).
$$

**Theorem.**

* For $m,n,p\ge3$ the exact nullity sequence through stabilization is $(e,e,g)$.
* For $(2,2,2)$ it is $(40,40,32,22)$.
* For every $m,n,p\ge2$ the initial two nullities are $e,e$, and the third is strictly smaller. The natural point is singular even on the reduced variety. After eliminating equations with independent linear parts, the remaining local analytic ideal has order three and needs exactly $r(m-1)(n-1)(p-1)$ generators.
* For all $m,n,p\ge2$, near the natural point the locus where the first two generic nullities both equal $e$ is precisely the orbit of changes of bases and term rescalings, of dimension $g$.

The terminal nullity in the first two assertions is strictly smaller than the original local dimension. We do not determine the entire sequence for the remaining formats with minimum dimension two.

## 1. Matches and tangent vectors

The equations are the entries of the difference between the two sides of

$$
\sum_{i,j,k} A_{ijk}\otimes B_{ijk}\otimes C_{ijk}
=
\sum_{i,j,k} E_{ij}\otimes E_{jk}\otimes E_{ki}.
\tag{1}
$$

At the natural point the two sides agree term by term. The indices range in sets $I,J,K$ of sizes $m,n,p$. Write an output coordinate as

$$
(x_I,y_J),\quad (x_J,y_K),\quad (x_K,y_I)
$$

for the entries in the three slots. Call $I$ matched if $x_I=y_I$, and likewise for $J,K$. We use cyclic order $I,J,K$ throughout.

The image of the differential is the coordinate span of the words with at least one match. Indeed varying $A$ alone spans exactly the coordinates with $K$ matched, since two fixed consecutive matrix units determine the original triple. The other slots work cyclically. In particular if a dimension is one, the full differential is surjective. The implicit function theorem gives a smooth germ and a constant nullity sequence in that case. Assume henceforth $m,n,p\ge2$. For a coordinate with $h$ matches the linear equation is a sum of $h$ distinct variables, and every variable occurs in precisely one such sum. For three matches the kernel supplies two rescalings per term. For two matches there is a variable for every ordered mismatch, depending also on the two matched labels. For one match the variation is zero.

For example for $x_I\ne y_I$ the two entries

$$
 A_{y_I,j,k}(x_I,j),\qquad C_{x_I,j,k}(k,y_I)
$$

have opposite first variations, written $a_{x_I y_I}(j,k)$ and $-a_{x_I y_I}(j,k)$. Use $b_{x_J y_J}(k,i)$ and $c_{x_K y_K}(i,j)$ cyclically, always with the plus sign on the slot starting at the mismatched index. These variables and the $2r$ scalings give the dimension $e$ above.

The subspace consisting of the scalings and all functions $a,b,c$ constant in their two arguments is exactly the tangent to the orbit under independent term rescalings of product one and the changes

$$
(A,B,C)\longmapsto (G_I A G_J^{-1},\ G_J B G_K^{-1},\ G_K C G_I^{-1}).
\tag{2}
$$

Indeed the off-diagonal entries of the three infinitesimal matrices give just those constant functions, independently, and their diagonals contribute rescalings. We denote this subspace by $T_{\rm orb}$. Its dimension is $g$. The orbit is smooth, as is also seen directly by the constant rank theorem applied to the group action. For the stabilizer of the natural algorithm see [Li, Bao and Zhang](https://arxiv.org/abs/2303.09754).

Every member of the kernel basis just described is tangent to an actual curve of solutions. For an $a$ direction, change the indicated two entries by $t,-t$. In those two distinct summands the contributions cancel exactly, and no summand has two changes. The other letters work the same way and rescalings integrate directly. Thus the tangent to the reduced variety already has dimension $e$.

## 2. The residual cubics

Use all equations with at least one match as independent equations, solving them locally by the implicit function theorem. This gives a smooth ambient germ in $e$ coordinates with tangent coordinates as above. Consider a remaining equation, so all three indices mismatch. Suppress the ordered mismatches on $a,b,c$ and abbreviate the first and second arguments by bits $0,1$ for their respective $x,y$ labels. Thus

$$
a_{10}=a_{x_I y_I}(y_J,x_K),\quad
b_{10}=b_{x_J y_J}(y_K,x_I),\quad
c_{10}=c_{x_K y_K}(y_I,x_J).
$$

With left side minus right side in (1), the residual equation has no terms below degree three and its cubic is

$$
\begin{aligned}
F={}&(a_{11}-a_{10})(b_{11}-b_{10})(c_{11}-c_{10})\\
 &+(a_{10}-a_{00})(b_{10}-b_{00})(c_{10}-c_{00}).
\end{aligned}
\tag{3}
$$

We give the elimination details. A first variation changes at most one endpoint of a matrix unit. It therefore takes at least three ordinary first variations to create three mismatches. A single higher variation changes at most two endpoints. This proves the absence of terms of degrees one and two. In degree three the possibilities are three first variations, or one second-order correction changing two endpoints and one first variation changing the remaining endpoint.

The first possibility contributes $a_{11}b_{11}c_{11}-a_{00}b_{00}c_{00}$. Indeed all three starting endpoints must change or all three ending endpoints must change. For a second-order correction in slot $A$, consider first the output with just $I,J$ mismatched and $K$ matched at $z$ (bit $0$ or $1$). The unique single-entry change giving this word is at $A_{y_I,x_J,z}(x_I,y_J)$, where $z$ in the index denotes the label encoded by that bit. Its degree-two correction must be

$$
-D(z),\qquad
D(z)=a_{1z} b_{z1}+a_{0z} b_{z0}-a_{1z} b_{z0}.
$$

In fact the two first variations supplying $I,J$ can change both starting endpoints, both ending endpoints, or the ending endpoint for $I$ and the starting endpoint for $J$. The fourth choice would require two changes within slot $A$. To produce the additional mismatch at $K$, multiply the correction by the first variation at $K$, giving $-c_{10}(D(1)-D(0))$. Add the cyclic versions from slots $B,C$. In this sum the terms involving an entry with index $01$ cancel in opposite pairs, leaving (3) on expanding. Rescalings cannot supply any of the required mismatches.

For every ordered triple of mismatches, (3) is nonzero, since the two differences of each letter are independent. Distinct triples have disjoint monomial supports in the tangent variables indexed by ordered mismatches. Thus these cubics are linearly independent. The residual generators are independent modulo the maximal ideal times their ideal, proving the minimum generator count. A nonzero residual equation cuts the local dimension below $e$, which proves singularity of the reduced variety by §1.

## 3. What the generic lifts detect

At each step on a current system $H(x)$ with Jacobian nullity $h$ adjoin

$$
DH(x)v=0,\qquad Rv=d,
$$

where the $h$-row matrix $R$ is invertible on the Jacobian kernel and $d$ is generic. Here $v$ has as many coordinates as the current system has variables. For a local system in which independent equations have been solved, write $f(t)$ for the residual equations in free coordinates. Solving the differentiated independent equations forces $v$ tangent to the smooth ambient parametrization. The normalization then specifies its free tangent vector as an analytic field $V(t)$ with generic value at the base point. Thus the lifted germ in the same coordinates has equations $f,Df\,V$. This argument preserves the full local ideal. Replacing generators by any generators of the same ideal yields the same lifted ideal by the product rule in both directions.

Here $f$ starts in degree three, so the first lift still has nullity $e$. In the second lift the new free direction $w$ is again generic in the entire tangent space. Put $v=V(0)$ in free coordinates and let $\mathcal T$ denote the collection of symmetric third differentials of (3). The second lifted tangent space in the original coordinates is

$$
K(v,w)=\{z\mid \mathcal T(v,w,z)=0\}.
\tag{4}
$$

Indeed among the equations $f,Df\,V,Df\,W,D(Df\,V)W$ only the last can have linear parts, and those come from the cubics alone. This proves the strict drop at step two for all formats under consideration.

For a third lift take its direction $t$ generic in $K(v,w)$. Every surviving tangent vector $z$ must also satisfy

$$
\mathcal T(v,t,z)=\mathcal T(w,t,z)=0.
\tag{5}
$$

These are the differentiated constraints from $Df\,V$ and $Df\,W$, both of which have zero linear part. Their Hessians depend only on the cubics and $v,w$. Solving any new independent equations before making this lift simply restricts those Hessians to $K(v,w)$.

At each of the finitely many steps used below, generic nullity is a rank condition in rationally chosen lifts. In detail, when the preceding ranks are fixed by nonzero pivot minors the normalized vectors are rational by linear elimination. The tangent kernels on a fixed maximal-rank open admit bases by the same elimination. Generic rank is maximal on that open. In particular one specialization proving a desired rank lower bound suffices, provided earlier ranks are already generic.

We also use a lower bound on surviving dimensions. Near the base point, the orbit (2) with term scalings has constant initial rank by linear equivariance. Consequently it lifts as a smooth graph to the first system, since the normalization has a unique solution obtained by a nonvanishing minor, and the same holds for the second lift by constancy of the first nullity. If the second nullity at the base equals the generic minimum over normalizations there, that minimum is the same at every orbit point. Indeed an invertible linear variable change $L$ and an invertible equation change $Q$ transport a lift by $v\mapsto Lv$, $R\mapsto RL^{-1}$, and the new equations change by $\operatorname{diag}(Q,Q,I_h)$. This iterates. A nonzero minor at the base retains its rank lower bound nearby for the chosen parameters, so the second nullity is constant on the lifted orbit after shrinking. Thus this orbit also lifts to step three when needed.

Once the tangent dimension is $g$ and there is such a smooth graph of dimension $g$ through the point, the lifted germ is smooth. Solving independent equations leaves a smooth ambient germ of that dimension, and the graph fills it locally. All remaining equations vanish identically. Subsequent admissible lifts preserve the dimension.

## 4. Three labels in each set

We show that for $m=n=p=3$ there exist $v,w$ with $K(v,w)=T_{\rm orb}$. In each label set split the six ordered mismatches $(x,y)$ into the three directed edges of a cycle and the three reverse edges, calling them types one and two, respectively. Within each type separately, label its three edges by the three cube roots of unity in any order. Denote the labels of the mismatches in $I,J,K$ by $\alpha,\beta,\gamma$.

Call $a_{11}-a_{10}$ the first difference of $a$, and $a_{10}-a_{00}$ its second, with the same convention for $b,c$. The first is an increment in the second argument at first argument $y_J$ and the second is an increment in the first argument at second argument $x_K$.

Choose $v$ as follows.

* For an $I$-mismatch of type one let $a(j,k)$ depend only on $k$, with increments along the type-one $K$-cycle equal to the corresponding $\gamma$. This is possible because the roots sum to zero.
* For an $I$-mismatch of type two let $a(j,k)$ depend only on $j$, with increments along the type-two $J$-cycle equal to the corresponding $\beta$.
* Make the cyclic choices for $b,c$.

Choose $w$ by multiplying each function of $v$ by the label of its **own** mismatch, for instance $a$ by $\alpha$. In particular each selected difference in $v$ is nonzero even when taken along a reversed edge.

Suppose $z\in K(v,w)$. In a triple with $I$ of type two and $J,K$ of type one, the only contribution to $\mathcal T(v,w,z)$ is the first difference of $a$ in $z$, multiplied by the two nonzero first differences of $b,c$ in $v$ and by $\beta+\gamma$. The latter is nonzero since no two cube roots of unity are opposite. Thus that first difference of $a$ vanishes. Varying the directed edges in $J,K$ covers every first argument and a connected cycle on the second. Consequently every type-two function $a$ in $z$ depends only on $j$. Reversing the roles of the two types and using cyclic symmetry proves that every function in $z$ has the same dependence on just one argument as its counterpart in $v$.

For triples of type one throughout, divide the differences of $z$ by their counterparts in $v$, writing the resulting arrays as $X_{\alpha\gamma},Y_{\beta\alpha},Z_{\gamma\beta}$. Summing the original differences around the appropriate cycles gives

$$
\sum_\gamma \gamma X_{\alpha\gamma}=0,\qquad
\sum_\alpha \alpha Y_{\beta\alpha}=0,\qquad
\sum_\beta \beta Z_{\gamma\beta}=0.
$$

After division by the product of the three differences of $v$, equation (4) becomes

$$
(\beta+\gamma)X_{\alpha\gamma}
+(\gamma+\alpha)Y_{\beta\alpha}
+(\alpha+\beta)Z_{\gamma\beta}=0.
\tag{6}
$$

Every row of $X$ is affine in $\gamma$ on the three roots. Indeed $1,\gamma$ are independent and satisfy the displayed weighted sum condition. Likewise for $Y,Z$. Write

$$
X_{\alpha\gamma}=x(\alpha)+s(\alpha)\gamma,\quad
Y_{\beta\alpha}=y(\beta)+t(\beta)\alpha,\quad
Z_{\gamma\beta}=z_0(\gamma)+u(\gamma)\beta,
$$

where each univariate polynomial has degree at most two by interpolation. The left side of (6) has degree at most two separately in each variable. Its vanishing on the grid is therefore a polynomial identity.

For clarity, the coefficient of $\alpha^2$ in that identity is

$$
(\beta+\gamma)(x_2+s_2\gamma)+t(\beta),
$$

where subscripts on polynomials denote coefficients. Comparing $\gamma^2$ and then $\gamma$ gives $s_2=x_2=0$, so $t=0$. The cyclic versions give $s=u=0$ and show $x,y,z_0$ are affine. The linear monomials in (6) say that all three pairwise sums of the constant coefficients vanish. The three mixed quadratic monomials give the corresponding pairwise sums for the slopes. Thus all coefficients vanish.

For triples entirely of type two, the normalized arrays instead have indices $(\alpha,\beta),(\beta,\gamma),(\gamma,\alpha)$. Reversing cyclic order gives exactly the preceding argument. Hence all surviving functions are constant. This proves (4) has kernel $T_{\rm orb}$ for the specialization, and therefore for generic $v,w$, since the orbit directions always lie in the kernel.

For larger sets restrict to every choice of three labels in each of $I,J,K$. Formula (3) on such a choice involves only the restricted functions. The map from the full tangent parameters onto those restricted parameters is surjective, so generic directions restrict to generic directions simultaneously for all finitely many choices. Every function $a$ is constant on each of the resulting rectangles for its ordered mismatch. Any two arguments can occur in such a rectangle, proving global constancy, and similarly for $b,c$. The smooth graph argument in §3 now proves the asserted stabilization at step two.

## 5. Two labels in each set

For the binary case identify each label set with $\{1,-1\}$, and identify an ordered mismatch by its $y$ label $\sigma$, so $x=-\sigma$. Index the three cyclic slots by $i$ modulo three. Up to the constant functions, the two functions in slot $i$ are uniquely of the form

$$
a^{(i)}_\sigma(j,k)=J_{i,\sigma}j+K_{i,\sigma}k+D_{i,\sigma}jk.
$$

Here $j,k$ denote the labels of the next and previous slots, respectively. Divide (3) for signs $\sigma_1,\sigma_2,\sigma_3$ by $8\sigma_1\sigma_2\sigma_3$. It becomes

$$
\prod_i(K_{i,\sigma_i}+\sigma_{i+1}D_{i,\sigma_i})
+
\prod_i(J_{i,\sigma_i}-\sigma_{i-1}D_{i,\sigma_i}).
\tag{7}
$$

For readability use the six independent coordinates per slot below, suppressing $i$ in their definition. Bars are coordinate labels throughout this section.

$$
\begin{array}{lll}
 A=K_++D_+, & \bar A=K_+-D_+, & Q=J_++D_+,\\
 B=J_-+D_-, & \bar B=J_--D_-, & P=K_-+D_- .
\end{array}
$$

Put $\bar Q=Q-A+\bar A$ and $\bar P=P-B+\bar B$. Then the eight cubics are

$$
\begin{array}{ll}
 +++:\ \prod_i A_i+\prod_i\bar Q_i,
 & ---:\ \prod_i B_i+\prod_i\bar P_i,\\
 \text{only }i\text{ negative}:\ 
 P_i A_{i+1}\bar A_{i-1}+\bar B_i Q_{i+1}\bar Q_{i-1},
 & \text{only }i\text{ positive}:\ 
 Q_i \bar B_{i+1} B_{i-1}+\bar A_i\bar P_{i+1} P_{i-1}.
\end{array}
\tag{8}
$$

The involution exchanging $A,B$ and $P,Q$ with their barred versions carried along, and reversing slot order, exchanges the two columns.

Choose three vectors by specifying identical coordinates at all three slots.

$$
\begin{array}{c|rrrrrr}
 & A&\bar A&B&\bar B&P&Q\\ \hline
 v&1&1&1&1&0&0\\
 w&1&1&1&1&1&1\\
 t&0&-2&0&-2&1&1
\end{array}
$$

Below the letters without an indicated vector denote the coordinates of the unknown $z$. Polarizing the first column of (8) against $v,w$ gives the conditions

$$
\sum_i A_i=0,\qquad
2P_i+A_{i+1}+\bar A_{i-1}+Q_{i+1}+\bar Q_{i-1}=0,
\tag{9}
$$

with the exchanged conditions from the second column. For example in $P_i A_{i+1}\bar A_{i-1}$ the $P$ coordinate of $v$ vanishes, leaving the three coefficients $2,1,1$ in (9). The six mixed equations solve separately for the three $\bar A$ and three $\bar B$, with coefficient two. The two sum constraints are independent. Thus the eight rows have full rank, the second nullity is $40-8=32$ generically, and the displayed $t$ satisfies (9) and its exchanged version.

Impose the additional equations (5). In the mixed rows subtracting $\mathcal T(v,w,z)$ from $\mathcal T(v,t,z)$ gives

$$
-4P_i-2Q_{i+1}=0,\qquad -4Q_i-2P_{i-1}=0.
$$

Thus $P_i=Q_i=0$ for all $i$. In the row with only $i$ negative, $\mathcal T(w,t,z)=0$ now gives

$$
-A_{i+1}+\bar A_{i-1}-\bar Q_{i-1}=0 .
$$

Indeed in the first product the two remaining coefficients are $-2+1$ and $1+0$. In the second product $\bar Q$ takes values $1,-1$ on $w,t$, canceling the coefficient of $\bar B_i$, and the coefficient of $\bar Q_{i-1}$ is $1-2$. Since $\bar Q=\bar A-A$, we get $A_{i-1}=A_{i+1}$. These coordinates are constant and sum to zero. The exchanged rows kill the $B_i$ as well. Equations (9) and their exchanged versions now force the barred coordinates zero.

Thus only the $g=22$ orbit directions can survive. The rank conclusion is generic because the full-rank locus of the eight rows is open and the spaces of admissible $t$ form a vector bundle there, with irreducible total space. Full rank transverse to the orbit for the combined tests is open and holds at the displayed triple. The orbit lifts as in §3, giving the matching lower bound and smoothness at step three.

## 6. The orbit and the original local dimension

On the smooth ambient germ from §2 write the residual equations as $f=0$. At a solution near the natural point, the first nullity is $e$ exactly when $Df=0$. At such a point the next generic nullity is also $e$ exactly when all Hessians vanish. In fact the added linear equations after the first lift are obtained by contracting those Hessians with one generic vector. A nonzero Hessian gives a nonzero contraction generically.

At the natural point the differentials of the Hessian entries cut out precisely $T_{\rm orb}$. Equivalently, if $\mathcal T(v,w,z)=0$ for **every** pair $v,w$, then $z\in T_{\rm orb}$. To see this for all formats, restrict to any two labels per set. Any pair of tangent directions on that restriction extends to the full sets. Section 5 shows that already three pairs on each binary restriction force constant functions there. Every two-by-two rectangle in the arguments of a given function occurs this way. The converse follows directly from (3).

Thus one can select $e-g$ Hessian entries with independent differentials. Their common zero set is a smooth germ of dimension $g$. The orbit is contained there by equivariance, has that dimension, and hence fills the germ. This proves the stated local characterization. The same reasoning gives a finite first-order test on the cubic terms even in formats where we have not determined all the deflation steps.

Finally, the dimension of the original solution set at the natural point is at least

$$
r(m+n)+p(p-1),
\tag{10}
$$

and likewise with cyclic permutations. Choose an ordered decomposition of the third space into $p$ lines near the coordinate lines, of dimension $p(p-1)$. Use column generators $u_k$ with $k$th coordinate one, and dual covectors $u_k^*$ for the resulting basis. In the summands labeled by $k$ use

$$
B_{ijk}=b_{ij}^{(k)}u_k^*,\qquad
C_{ijk}=u_k c_{ij}^{(k)}
$$

with $b_{ij}^{(k)}$ arbitrary columns of length $n$ and $c_{ij}^{(k)}$ arbitrary rows of length $m$ near the coordinate choices $e_j,e_i^*$. For each $k$ the products $b_{ij}^{(k)}\otimes c_{ij}^{(k)}$ form a basis on an open neighborhood. There are unique first factors $A_{ijk}$ such that

$$
\sum_{i,j} A_{ijk}\otimes b_{ij}^{(k)}\otimes c_{ij}^{(k)}
=\sum_{i,j} E_{ij}\otimes e_j\otimes e_i^* .
$$

This gives (1) because $\sum_k u_k u_k^*=I$. The chosen lines are recovered from the images of the third factors, and the chosen columns and rows follow by contraction with the normalized basis and its dual. This proves the dimension count. The difference between (10) and $g$ is

$$
(r-m)(m-1)+(r-n)(n-1)>0.
$$

In the formats with exact sequences above, this separates the terminal nullity from the local dimension without requiring an upper bound on that dimension.

# A polynomial construction with an intrinsic plane

The whole-scheme construction has a label cost. For the incidence problem below one can avoid both the labels and the generic choices.

**Theorem.** Fix a prime $p$. Given a projective scheme $Z$ over $\mathbb F_p$ by a list of homogeneous quadrics, and an ordered tensor $T$ over an explicitly presented finite extension, one can construct in deterministic polynomial time a smooth degree-$p+1$ Fano hypersurface $X_T$ and a plane $\mathbb P(L)$ on it with the following properties.

* $L$ is recovered from the unmarked hypersurface by an invariant prescription within the format, over every field extension. The **entire scheme** of planes containing this plane with vector rank one higher is $Z$.
* For a fixed scheme presentation and tensor format, abstract isomorphisms over any extension decode the finite-field comparisons, which lift with a composition-compatible section. No mark is supplied to the isomorphism problem.
* At fixed scheme presentation and format all tensors give identical affine value distributions over every finite extension, hence identical zeta functions and noncanonically isomorphic finite-algebra point functors.
* In characteristic two the hypersurfaces are rational cubics.

The geometric construction also allows scheme coefficients over an arbitrary field of characteristic $p$. The complexity statement refers to dense inputs and the given quadratic presentation. Conversion of an arbitrary presentation to that format is separate.

## 1. Coordinates

Use $[a,b]=a^{[p]t} b-b^{[p]t}a$ for equal-length columns. Write $P_T$ for the degree-$p+1$ [comparison polynomial](comparison.md) with the symmetric power marking. Let $x,u,y,v$ be columns of its dimension. Use a further pair $w,z$ with $Z=V(q_1,\ldots,q_m)\subset\mathbb P(w)$. Put $s=(w,z,x,u)$. Use a large pair $A,B$ and two scalar pairs $d_j,g_j$, $j=1,2$.

Inside $A$ take distinct coordinates $a_i$ for the equations and two fresh coordinates per $z_l$ for mixed degree-$p$ monomials $M_l(A)=A_{h_l}^{p-1}A_{j_l}$ with disjoint supports. All other $A$ coordinates are unused except in the pairing. Set
$$
                 G=\sum_l M_l(A)z_l+\sum_i a_i^{p-1}q_i(w).
$$
Enlarge the encoding by harmless padding so that $\dim x$ exceeds the total number of variables occurring in $G$ and the ambient dimension will be at least four. Padding here means increasing the common separation parameter of the encoder, which retains the zero radical and scalar centroid.

Take the dimension of $A$ even by using spare coordinates. Inside $B$ take two private triples $k_0^i,k_1^i,k_2^i$ for $i=1,2$. Their paired coordinates of $A$ are unused by $G$. Use the remaining $B$ coordinates in split pairs. Include amongst them a block $B_s$ of the size of $s$ and a matching block, paired together. Also include two very large disjoint even blocks $B',B''$ paired internally. Use extra pairs if needed, allocating the coordinates of $A$ used in $G$ opposite a separate set of such pairs. Define two quadrics
$$
 \begin{split}
 Q_1 &=\text{sum of all split pairs of }B+\sum_i k_0^i k_1^i,\\
 Q_2 &= B_s\cdot s+\text{sum of the same split pairs on }B''
                                     +\sum_i k_0^i k_2^i.
 \end{split}
$$
The equation is
$$
\begin{split}
 F={}& P_T(x)+x^{[p]t}u+[x,y]+[u,v]\\
     &+[A,B]+[w,z]+[d,g]+G\\
     &+g_1^{p-1}Q_1+g_2^{p-1}Q_2
                   +g_1^p k_2^1+g_2^p k_1^2 .
\end{split}                                                       \tag{1}
$$
Take $L$ to be the full coordinate space $A,d,y,v$.

## 2. Geometry

At a geometric common zero of the partials, the $d$ derivatives force $g=0$, then the $B$ derivatives force $A=0$. The $y,v$ derivatives force $x=u=0$. The $w,z$ derivatives give $z=w=0$. The $x,u$ derivatives give $y=v=0$, the remaining $A$ derivatives kill $B$, and the $g$ derivatives kill $d$. Thus the projective hypersurface is smooth, geometrically integral and Fano by its size.

On $L$ the equation vanishes. Work locally over any base with a single generator $r$ of a line subbundle modulo $L$. In the restriction to $L+t r$, the linear coefficient in $t$ reads off the $B,g,x,u$ entries of $r$ against distinct pure powers of the $L$ coordinates, and $z_l(r)$ against $M_l(A)$. Terms involving $Q_j$ make no linear contribution, since $B=s=0$ on $L$. Thus the generator, modulo $L$, has only its $w$ coordinate. The restriction is now precisely
$$
                     t^2\sum_i a_i^{p-1}q_i(w(r)).
$$
This is the required system and conversely any such line works. Projection and inclusion of the $w$ coordinates are inverse on the functors, so this is an equality of incidence schemes even in the presence of nilpotents.

## 3. Recognizing the plane and the comparison

Let $S=\mathcal P_{p+1} F$. For a vector $r$ form the bilinear contraction $S(r,\ldots,r,-,-)$ using $p-1$ copies. The subspace $W=\{g_1=g_2=0\}$ is exactly its low-rank locus. Indeed on $W$ the contribution from the two tagged quadrics is zero on pairs from $W$, so adds at most four to the rank. The rest uses at most $\dim x$ plus the number of coordinates of $G$, since Frobenius terms polarize to zero. Call this upper bound including four $R_*$. Choose $B',B''$ of even dimensions strictly above $R_*$. If $g_1(r)\ne0$, restriction to $B'$ has full rank there by the split pairing and the factor $(p-1)!g_1(r)^{p-1}$. If $g_1(r)=0$ but $g_2(r)\ne0$, use $B''$. Thus $W$ is intrinsic with a threshold independent of the tensor.

Inside $W$ put $R=\operatorname{rad}(S|_{W^{p+1}})$. It contains all $B$ directions. The following formula recovers $L$:
$$
       \{ w'\in W:S(t,\ldots,t,r,w')=0
                           \text{ for all ambient }t,\ r\in R\}.
$$
Indeed the part coming from $P_T+G$ vanishes on these tests, since projecting $t$ to $W$ does not change that part and $r$ is in the radical. The remainder reads $(p-1)!\sum g_j(t)^{p-1}\mathcal P_2 Q_j(r,w')$. Taking pure $B$ rows with $Q_1$ kills all split $B$ coordinates and coordinates 0 and 1 in the triples. The other quadratic kills the remaining triple coordinates and detects all $s$ via $B_s$. Conversely every vector in $L$ passes all tests. Taking the two separate unit directions suffices to distinguish the quadrics, including over the binary field.

On $W/R$ the tensor is the orthogonal sum of $S_T$ and the radical-free quotient from $G$. The former is indecomposable by [the centroid proof](comparison.md), and has dimension strictly larger than the entire latter space. Hence every ambient comparison induces a similarity on $x$ and decodes the tensor comparison. Conversely let $h$ be a preferred lift on $x$ over $\mathbb F_p$. Use $(h,h^{-t},h^{-t},h)$ on $(x,u,y,v)$. If this induces $D$ on $s$, act by $D^{-t}$ on $B_s$ and $D$ on its split partner, using inverse duals on their $A$ partners. Allocate the partners in $A$ outside the coordinates appearing in $G$. All other coordinates are fixed. This preserves every polynomial term with the required change of $T$. These choices respect composition and have total determinant one. The decoder, identity section and [comparison difference formula](comparison.md) also show the kernel is independent of $T$, since only $P_T(x)$ changes. Abstract geometry is covered by the Picard argument there.

## 4. Common point counts, including the exceptional trace case

Over $K=\mathbb F_{p^j}$ take the additive character of the absolute trace of $a F$ with $a\ne0$. Summing over $y,v,d$ and the six $A$ coordinates paired to the triples enforces, on every coordinate of $x,u,g,k^1,k^2$, the condition
$$
                         (a b^p)^p=a b .
$$
If zero is the only solution, the tensor term is zero. Otherwise the solutions are $\rho E$ with $E=\mathbb F_{p^{\gcd(j,2)}}$, for any fixed nonzero solution $\rho$, by taking ratios. Moreover $\gamma=a\rho^{p+1}\in\mathbb F_p^\times$. When $p\mid [K:E]$, the trace of $aP_T(x)$ is zero since $x\in\rho E^{\dim x}$ and the coefficients are in the prime field. This handles the case where the trace pairing on the small solution set would degenerate.

Assume now $p\nmid[K:E]$. If $g_1\ne0$, translate $(k_1^1,k_2^1)$ by $((g_2/g_1)^{p-1}r,-r)$ for $r\in\rho E$. This preserves the allowed set and both triple contributions taken together in $g_1^{p-1}Q_1+g_2^{p-1}Q_2$. The remaining change is $-g_1^p r$. As a phase under $a$ this is a nontrivial character in $r$ by $\gamma\ne0$ and the nondegenerate trace pairing of $E$ over the prime field. Thus the sum vanishes. When $g_2\ne0$ the second triple works by interchanging indices 1 and 2. Only $g=0$ contributes. Now $u$ occurs in the remaining sum only through $x^{[p]t}u$, and summing over $\rho E$ kills all $x\ne0$ by the same pairing. Therefore all character sums are independent of $T$. The argument of [the full-scheme construction](transport.md) gives every affine value distribution and the restricted point functors.

## 5. Rationality and size

For $p=2$ color the variables of $P_T$ as in the comparison proof. Use opposite colors on skew partners, with $u$ opposite $x$. Take $w$ blue, $z$ red, both variables of each $M_l$ blue, $a_i$ red. Take $g_1,g_2$ red, triple coordinates 0 red and 1,2 blue. Pair opposite colors on all split pairs and take $B_s$ opposite $s$ componentwise. All conditions are compatible because the $A$ partners of these last coordinates are unused. Every monomial uses both colors and both bidegrees occur. The two complementary coordinate planes lie on the cubic. A general secant between them meets the cubic in one residual point, given for directions $a,b$ by the nonzero root of $\lambda F_{21}(a,b)+\lambda^2 F_{12}(a,b)=0$. Projection back to both directions is inverse on dense opens. This proves rationality over the base.

All coordinate lists, rank thresholds and the dense equation have polynomial size for fixed $p$. This is an explicit deterministic construction. The earlier [reverse comparison](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) to TI applies to smooth degree-$p+1$ hypersurfaces of dimension at least four, hence also to this promised family.

## 6. Moving planes on a fixed member

Here is a relative variant. Let $W_0\to B_0$ be projective over a projective base in characteristic $p$. In suitable Veronese coordinates $b$ on the base and $w$ on a projective factor the equations become $\sum_j b_j q_{ij}(w)=0$ for $1\le i\le l$, with $l\ge2$ by zero padding. Indeed raise each bidegree by all multipliers to $(d_1,2d_2)$ with large enough $d_i$, split monomials into blocks and include the relative Veronese quadrics multiplied by the new base coordinates.

In (1) replace $w$ by the column $(D,w)$ with $D$ a matrix of $l$ columns and as many rows as $b$ has entries. Enlarge $z,s$ and the paired blocks accordingly, taking the same mixed terms $M_j(A)z_j$ for every enlarged coordinate. Replace the quadratic list part in $G$ by
$$
            \sum_\nu a_\nu^{p-1} \operatorname{minor}_\nu(D)
              +a_*^{p-2}\sum_{ij}D_{ji}q_{ij}(w),
$$
where all two-by-two minors occur, the controls are fresh and the last factor $a_*^{0}$ is one for the cubic. Smoothness still follows: after $A=0$, the $z$ derivatives force $(D,w)=0$, then the opposite derivatives give $z=0$. The rank and counting proofs go through with the new size bounds. For binary rationality take $D$ red, $w$ blue, minor controls blue, and both factors of each $M_j$ opposite the corresponding $z_j$.

Enlarge the intrinsic $L$ first by the subspace $D=b\otimes k^l$ at the base point. This gives a family of planes, with Plücker coordinates containing every degree-$l$ monomial in $b$ up to sign, hence a closed immersion. The entire scheme of further one-step enlargements is $W_0$ over $B_0$. Indeed the first coefficient of the restriction against a new direction, taking terms independent of the $l$ column parameters, kills the same normal variables as before. The coefficients linear in the column parameters force the differential of every minor to vanish along the rank-one ruling. On a chart with one $b_j=1$, using any other column than the tested column forces each new column into the span of $b$. Subtract these existing directions. The remaining restriction is $t^2 a_*^{p-2}\sum_i c_i\sum_j b_j q_{ij}(w)$ with independent column parameters $c_i$. It gives precisely the desired equations over arbitrary test rings. The common anchor $L$ is intrinsic. The family over $B_0$ is specified as part of the incidence construction, without a claim that all automorphisms fix each member. Using a universal coefficient list permits one fixed equation for a fixed tensor and quadratic format, with coefficients varied by moving the plane.

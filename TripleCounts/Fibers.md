# Counting projectivities of all-one triple completions

**Theorem.** Over a prime field, counting ordinary trilinear tensor isomorphisms and counting ambient projectivities carrying one quadratic completion onto another are equivalent by polynomial-time metric reductions. In each direction a single count is divided by a known positive integer. The projective inputs may be restricted to the coordinate basis and unit-entry triples, with independent ordered squares, where all pairs of multiplicity at least four lie on disjoint paths. The result holds for fixed primes and uniformly for primes in binary.

The witness projections admit sections preserving identities and composition, with fixed auxiliary spaces and common padding. In the geometric interpretation the second count is exactly the number of homeomorphisms modulo isotopy of the associated four-density loci in McCormick's setting, by [Completion, §1](../CurvatureComplexity/Completion.md). It counts different ambient projectivities separately even if they induce the same permutation of the marked subset.

## 1. The forward factors

Write $k=\mathbb F_p$. Use [Cycle](../SupportThree/Cycle.md) or its modification [Paths](../SupportThree/Paths.md). A tensor witness is a triple of invertible maps satisfying $T'(Ax,By)=DT(x,y)$ for the two bilinear maps from $X\times Y$ to $Z$. We work in the same positive format and pad the two constructions to equal sizes. For composition over a whole format one can use the same polynomial upper bounds on list lengths and path lengths throughout.

Recall the quadratic map on $V$ of [Forms, §1](../SupportThree/Forms.md),

$$
q_T=\left(T(x,y)+\sum_{i=1}^3u_i z_i,\ (e_j\otimes r_j)_{j=1}^5\right).
$$

Here $(e_1,\ldots,e_5)=(x,y,u_1,u_2,u_3)$ lie in the spaces $(E_j)=(X,Y,k,k,k)$, the $z_i$ lie in three copies of $Z$, and the $r_j$ lie in tag spaces $R_j$ of distinct dimensions $d_j>\max_\ell\dim E_\ell$. Let $d=\dim V$, $c=\dim Z$, and $\mathcal Q_T$ be the space of scalar components. Its dimension is

$$
r=c+\sum_j d_j\dim E_j
$$

by the separate tag monomials and the coefficients of $u_1z_1$. Put $G_s=|\mathrm{GL}_s(k)|=\prod_{i=0}^{s-1}(p^s-p^i)$ and

$$
C_p=(p-1)^2\left(\prod_{j=1}^5 G_{d_j}\right)
p^{c(d_3+d_4+d_5+3)}.
$$

Let $m$ be the final ambient dimension of the list, including the extra coordinate in the binary chart. All maps onto $V$ below include the copying and padding steps. For each tensor witness the number of projective lifts is as follows.

* If $p>3$, put $h=m-d$. The number is $C_p G_h p^{hd}$.
* If $p=2$, put $h=m-1-d$. The number is
$$
C_2 G_h\,2^{hd+h+3c+\sum_{j\,\mid\,\dim E_j=1} d_j}.
$$
* If $p=3$, put $w=m-2d$. The number is
$$
C_3\,3^{dw+\binom d2+r}\,|\mathrm{GO}(W)|,
$$
where $W$ is the nonsingular space of dimension $w$ in §3 and $\mathrm{GO}$ includes every similitude.

The counts are unchanged by thinning to independent squares. Indeed the completed points span exactly the same square space as the seeds, so equivalence is precisely transport of the full space of vanishing quadrics. The two constructions identify this space before and after the modifications used below.

For the unmodified system on $V$, [Forms, §§1–4](../SupportThree/Forms.md) gives $C_p$ projectivities over each tensor witness. More precisely, for a linear comparison $P$ on $V$ write the input maps as $A_0,B_0$, the scalar maps as $u_i'=a_i u_i$ and the quotient output map as $D_0$. The projection is
$$
(A_0/a_1,B_0/a_1,D_0/a_1^2).
$$
It respects composition. Choose the unique scalar representative with $a_1=1$. A section takes all $a_i=1$, uses $A,B$ on inputs and $D$ on each output copy, and fixes the tags.

For $p>3$ the final system is precisely the pullback along a surjection onto $V$. Its common polar radical is the kernel of dimension $h$. With fixed splittings each lift in the normalized representative has the form $(v,n)\mapsto(Pv,Mv+Ln)$, with $M$ arbitrary and $L$ invertible on the kernel coordinates. This proves the first formula and gives a section by $M=0,L=I$.

## 2. The binary affine chart

Before the last coordinate is added, split the ambient space as $V\oplus N$ with $\dim N=h$. The old cone is $\{q_T=0\}\times N$. By [Cycle, §4](../SupportThree/Cycle.md) and [Paths, §2](../SupportThree/Paths.md), the final nonzero cone consists of this old cone at chart coordinate one. The chart functional is intrinsic since the points span. Each comparison is uniquely the homogenization of an affine equivalence of the old cones. Its linear part carries the polar spaces onto one another by the square correction in Cycle, so carries the common radicals $N$ onto each other. The kernel coordinate has the independent choices
$$
n'=Mv+Ln+b_N
$$
giving $2^{hd+h}G_h$. It remains to classify affine comparisons downstairs.

The polar recovery in [Cycle, §2](../SupportThree/Cycle.md) identifies the five tagged blocks modulo $Z^3$ and their first projections. Write $e_j'=A_j e_j+b_j$ with invertible $A_j$, and
$$
r'_j=L_jr_j+C_je_j+t_j
$$
with invertible $L_j$. Here $A_1=A$, $A_2=B$ and the three scalar maps have linear part one. The same polar argument gives the invertible output map $D$ and the tensor identity. In the source cone we may vary $r_j$ alone. The target tag then gives $b_j=0$. Varying $e_j$ alone now gives $C_je=t_j$ for every nonzero $e\in E_j$. In dimension at least two apply this to two independent vectors and their sum to get $t_j=0$ and $C_j=0$. In dimension one $t_j$ is arbitrary and $C_je=e t_j$.

For the remaining coordinates the full possibilities are
$$
z'_i=D z_i+H_i r_{2+i}+\sum_{\ell=1}^3 K_{i\ell}u_\ell + K_{ii},
\qquad K_{i\ell}=K_{\ell i}\in Z ,
$$
with arbitrary $H_i:R_{2+i}\to Z$. Indeed the output polar is carried to the output polar with coefficient $D$ plus tag polars. Pair each $u_i$ axis with each other coordinate in turn. The $z_\ell$ pairings give the diagonal $D$ blocks, the $x,y$ pairings give zero, and the $r_j$ pairings allow exactly $H_i$. Pairing distinct scalar axes gives symmetry of $K$, leaving the diagonal free. Finally the image of the $u_i$ axis vector must lie in the target cone, giving precisely the displayed constant.

Conversely each tag equation is preserved in both directions, since the scalar translation in $r'_j$ disappears when $e_j=1$ for a one-dimensional slot. On their common zeros the extra output terms vanish by $u_i r_{2+i}=0$, symmetry, and $u_i^2=u_i$. Thus the displayed choices give exactly all comparisons. Relative to Forms the new downstairs choices are the three diagonal vectors and the $t_j$ for one-dimensional slots. This proves the binary factor. Projection uses the linear input and quotient output maps, so respects composition. Setting the extra parameters to zero extends the section of §1 through the chart.

## 3. The extra equation in characteristic three

Write $\rho:k^m\to V$ for the full surjection. By [Cycle, §5](../SupportThree/Cycle.md) and [Paths, §§3–4](../SupportThree/Paths.md) the space is
$$
\rho^*\mathcal Q_T\oplus kF,\qquad F=\sum_{i<j}x_i x_j.
$$
The first summand is intrinsic by polar rank at most $d$, since $m>2d$ and the polar matrix $B=J-I$ of $F$ is nonsingular, with $J$ the all-ones matrix. Here $m$ is congruent to zero or two modulo three. The row space of $\rho$ is totally isotropic for $B^{-1}$, being contained in the signed summation row space.

Thus $U=(\ker\rho)^\perp$ is totally isotropic and identifies with $V^*$ via $B^{-1}\rho^*$. Lift a basis of $V$ and subtract half its Gram matrix times the dual basis of $U$ to make its lifts mutually orthogonal and isotropic. Taking the orthogonal complement $W$ of these hyperbolic pairs gives coordinates
$$
(v,y,\xi)\in V\oplus W\oplus V^*,\qquad
\rho(v,y,\xi)=v,\qquad F=\xi(v)+Q_W(y).
$$
Use the same model for $W$ on both sides, possible by the dimension and determinant calculation below. Write $b_W$ for the polar of $Q_W$.

Every comparison descends to a normalized $P$ as in §1 after fixing its scalar representative. It preserves $\ker\rho$ by the first summand. Its pullback of the target $F$ has the form $\lambda F+f(v)$ for $\lambda\ne0$ and $f\in\mathcal Q_T$. Thus on the kernel it respects the radical $U$ of the restricted polar. The full map must have the form
$$
(v,y,\xi)\longmapsto
(Pv,\ Mv+Gy,\ Hv+Ly+\lambda P^{-t}\xi).
$$
Indeed the last diagonal block follows by pairing $v$ with $\xi$. The remaining equations are
$$
\begin{aligned}
Q_W(Gy)&=\lambda Q_W(y),\\
(Ly)(Pv)&=-b_W(Mv,Gy),\\
(Hv)(Pv)&=f(v)-Q_W(Mv).
\end{aligned}
$$
Every similitude $G$ determines its multiplier since $w>0$. Choose $M$ and $f$ freely. The second equation determines $L$, and the last determines the symmetric part of the bilinear form $(v_1,v_2)\mapsto(Hv_1)(Pv_2)$, leaving the alternating part free. The equations suffice by substitution. This proves the claimed factor, with a multiplicative section $P\mapsto\operatorname{diag}(P,I,P^{-t})$.

For clarity, the group order in this factor is explicit. Put $q=3$. If $w=2s+1$ it is
$$
2q^{s^2}\prod_{i=1}^s(q^{2i}-1).
$$
If $w=2s$ it is
$$
4q^{s(s-1)}(q^s-\epsilon)\prod_{i=1}^{s-1}(q^{2i}-1),
\qquad
\epsilon=\chi\big((-1)^{s+d+m}(1-m)\big),
$$
where $\chi$ is the quadratic character of $k^\times$.

Here are elementary details. Over $\mathbb F_3$ diagonalization gives entries $\pm1$, and a pair of equal signs can be reversed by taking the sum and difference of its basis vectors. Dimension and determinant square class therefore suffice. Removing $d$ hyperbolic planes from $B$ leaves determinant class $(-1)^d\det B=(-1)^{d+m}(1-m)$. In even dimension $\epsilon=1$ means a sum of hyperbolic planes, and $\epsilon=-1$ leaves one anisotropic plane. In odd dimension one line remains. Both multipliers occur in even dimension by classification, while determinants force multiplier one in odd dimension.

To count isometries let $N_j$ count zeros including zero in dimension $j$ along this decomposition. Adjoining a hyperbolic plane gives $N_{j+2}=qN_j+(q-1)q^j$ by counting solutions of $ab=t$. Starting with one zero in the residual anisotropic space or the zero space gives $N_{2s+1}=q^{2s}$ and $N_{2s}=q^{2s-1}+\epsilon(q-1)q^{s-1}$ for $s\ge1$. Whenever a hyperbolic plane occurs there are $(N_j-1)q^{j-2}$ ordered hyperbolic pairs. After the first nonzero isotropic vector, the partner pairing to one is unique modulo the choice of its complementary component, since adding the first vector adjusts the norm linearly. Complements are isometric by classification. Multiply recursively by these pair counts, starting with orders $1,2,8$ in dimension zero, on a line and on the anisotropic plane respectively. The last has four unit vectors for the diagonal form with entries one and two choices for the orthogonal unit partner. This yields the formulas after including the multipliers.

## 4. Reverse counts and a split reverse projection

Let $U=k^m$, $m\ge4$, and $B_2\subset U^{\otimes2}$ be the ordered square span of the list. Put $s=m^2-\dim B_2$. Compare equal dimensions and equal $s$, since mismatches give zero. For any unital finite-dimensional algebra the multiplication tensor has witnesses exactly
$$
(x,y,z)\longmapsto(u\alpha(x),\alpha(y)v,u\alpha(z)v)
$$
where $\alpha$ is an algebra isomorphism and $u,v$ are target units, by [Completion, §2](../CurvatureComplexity/Completion.md). Projection to $\alpha$ respects composition and splits by $u=v=1$.

For the short construction there, the algebra is $k\oplus U\oplus(U^{\otimes2}/B_2)$. An algebra isomorphism acts on the two positive graded pieces by a linear comparison on $U$ and its induced square, with an arbitrary additional map from $U$ to the last piece. Indeed the radical and its square give this filtration and products determine the last piece. Conversely every such map works since the last piece annihilates the radical. There are $(p-1)p^{m+s}$ units. Including the $p-1$ scalar representatives of each projectivity, the tensor count is the projective count times
$$
(p-1)^3p^{2(m+s)+ms}.
$$

Here is a second reverse construction that also splits the passage to projectivities under composition. Set $A=\operatorname{End}(U)$. Take nine vertices with eight directed arrows
$$
s_i\longrightarrow l_i\longrightarrow o\longrightarrow r_j\longrightarrow t_j
\quad (i,j=1,2).
$$
Use vertex algebra $k^9$, arrow spaces $k,A,A,k$ in the indicated order, and one product space for every path of length two. Vertex idempotents act by the initial and final vertices. Multiply composable arrows in path order as follows.

* A scalar and a matrix, in either order, give their product modulo $kI$.
* For the two matrices on $l_i\to o\to r_j$ take ordinary matrix multiplication except for $(i,j)=(1,1)$. There take their tensor product modulo
$$
\operatorname{Hom}(U^{\otimes2},B_2)\subseteq A\otimes A=\operatorname{End}(U^{\otimes2}).
$$

Use each indicated codomain as the product space. Kill all other products between positive degrees. This is associative by the vertex actions and truncation. The radical $J$ is the positive part since it is nilpotent with quotient $k^9$. Its square is exactly the sum of product spaces. Thus
$$
D=\dim J=4+4m^2+4(m^2-1)+3m^2+m^2s=m^2(11+s).
$$

An isomorphism preserves the directed diagram on $J/J^2$ and the product dimensions in $J^2$. The central vertex is unique, and the exceptional path is distinguished since $s\ge m(m-1)/2>1$ by symmetry of squares. This fixes both arms on each side, hence every vertex. Any lift $f_a$ of the complete vertex idempotent frame $e_a$ is conjugate to it by the unique element of $1+J$ doing so. Indeed $\sum_a f_a e_a$ intertwines the frames and belongs to $1+J$, and $e_a J e_a=0$ gives uniqueness. This contributes $p^D$ choices.

With idempotents fixed there is no mixing of arrows and products since their endpoint pairs differ. The outer scalar arrows force the four matrix arrow maps to preserve the line $kI$ by the kernels of the scalar products. Divide each matrix map by its multiplier on $I$. Each ordinary matrix product then forces its two normalized maps to agree and be multiplicative, by setting each argument in turn to $I$. The three ordinary paths connect all four matrix arrows. The common automorphism is conjugation by a unique projectivity $[g]$. Indeed for the images $F_{ij}$ of the matrix units choose nonzero $v$ in the image of $F_{11}$. The vectors $F_{i1}v$ form a basis exhibiting the conjugation, and the commutant consists of scalars.

The exceptional kernel is transported exactly when $g^{\otimes2}$ carries $B_2$ onto the target span, since the images of maps in the kernel span $B_2$. Conversely any such projectivity works, independently of eight nonzero arrow multipliers. All product maps are then forced. The normalized action on $J/J^2$ is independent of frame conjugation, so projection respects composition. Acting by conjugation on matrix arrows with all multipliers one and the frame fixed gives a section.

Finally the algebra has $(p-1)^9p^D$ units by reduction modulo $J$. Thus for this split reverse construction the tensor count is the projective count times
$$
(p-1)^{26}p^{3D}.
$$

## 5. Scope of the reductions

All displayed factors have polynomial bit length and can be obtained by integer arithmetic in polynomial time. The constructions have polynomial dimension and use linear algebra on explicit spaces, including the quotient product tables. The forward constructions retain their size and multiplicity bounds from Cycle and Paths. Directly decidable degenerate formats cause no difficulty for metric reductions. In particular if a mode has dimension zero the tensor is zero and equal formats give the product of the three general linear orders. Mismatched formats give zero.

Both counts admit direct polynomial verifiers with one word per witness, using a first nonzero entry normalized to one for a projectivity and testing square-span transport. These are counts of actual maps. The prescribed accepting counts in [Targets](../IsomorphismAndRestrictedCounts/Targets.md) concern auxiliary verifiers for existence. The divisions here are deterministic postprocessing of an integer answer and impose no prescribed shape on the number of actual witnesses.

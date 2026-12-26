# Secant dimensions and all decompositions of a general sum of products

Let $S=k[x_1,\ldots,x_n]$ over an algebraically closed field of characteristic zero, with $\mathfrak m=(x_1,\ldots,x_n)$. Write $N_j=\dim S_j$. Fix $d\ge2$, $D\ge 2d$, $n\ge4$ and $r\ge1$. Let $c_d$ be the constant of [the order-sharp Koszul interval theorem](TensorInterval.md). Assume
$$
 D\le c_d\left(\frac{(n-3)^d}{\max(n-3,2r)}\right)^{1/(d-1)}. \tag{1}
$$
In particular for any fixed $d,D$ this permits $r$ up to a positive constant times $n^d$ for all sufficiently large $n$.

For a list $\mathbf a=(a_1,\ldots,a_s)$ with $1\le s\le r$ and $d\le a_i\le D/2$, let $X_{\mathbf a}\subseteq S_D$ be the closure of the image of
$$
 ((f_i,g_i))_{i=1}^s\longmapsto\sum_{i=1}^s f_i g_i,
 \qquad \deg f_i=a_i,\quad\deg g_i=D-a_i.
$$
This is an affine cone over a join, and over a secant variety when all types coincide. Dimensions below are affine.

**Theorem.** Under (1) we have
$$
 \dim X_{\mathbf a}
 =N_D-[z^D]\frac{\prod_{i=1}^s(1-z^{a_i})(1-z^{D-a_i})}{(1-z)^n}. \tag{2}
$$
For a general $F\in X_{\mathbf a}$ define
$$
 I_j(F)=\{h\in S_j:hS_{D-j}\subseteq T_F X_{\mathbf a}\}
 \quad(0\le j\le D)
$$
using the affine tangent space. Every expression for $F$ of the indicated type generates the same ideal of factors $I$, and $I_j=I_j(F)$ throughout this range. Section 3 gives explicit changes of factors taking any such expression to any other. These conclusions include expressions whose factors were not chosen generally.

Among the closures for all sums of at most $r$ products with both factor degrees at least $d$, the unique one of largest dimension is $X_{(d,\ldots,d)}$ with $r$ entries. It is proper in $S_D$. A general member of this component admits no shorter expression and no expression of length $r$ of a different type, allowing reordering of terms and the two factors. If $2d<D$, the span of its small factors is uniquely recovered as $I_d(F)$. All its ordered expressions with smaller factors first are related by an invertible constant change of those factors with the contragredient change of the others, and by adding skew-symmetric polynomial combinations of the small factors to the large ones. At $2d=D$, the corresponding freedom is the orthogonal group of the split quadratic form $\sum_{i=1}^r y_i z_i$ on $2r$ coordinates.

## 1. Tangent space and dimensions

Choose a general tuple of factors and let $I$ be their ideal. The differential of the sum map has image $I_D$. The source is irreducible and smooth. At a general source point its differential has rank equal to the image dimension, by separability in characteristic zero, and the image point is smooth in the closure. Thus $T_F X_{\mathbf a}=I_D$. We may impose all the open conditions below on the original tuple, since the image of a dense open contains a dense open in the image closure.

For each sublist of factors, let $Q$ be the quotient by that sublist. Its Hilbert function through $D$ is given by the product formula of the linked theorem. This holds simultaneously after setting the last $b$ variables to zero for $b=0,1,2,3$. Indeed condition (1) suffices in each dimension by monotonicity, restriction of coefficient spaces is surjective, and there are finitely many open conditions. This proves (2). It also shows by the Hilbert series exact sequence that each successive variable is injective on the preceding quotient in target degrees through $D$. The reason is that each restriction multiplies the predicted series by $1-z$.

Write $H_Q(j)=\dim Q_j$, set to zero for $j<0$. We obtain
$$
 \Delta^2 H_Q(j)=H_Q(j)-2H_Q(j-1)+H_Q(j-2)>0
 \qquad(0\le j\le D).
$$
Indeed this is the Hilbert function after two restrictions, and powers of the third variable survive through degree $D$ by injectivity starting in degree zero. In particular $H_Q$ is positive and strictly increasing through $D$, and $I_D$ is proper.

By (2), adjoining a pair of type $(a,D-a)$ to a list with quotient $Q$ increases the affine dimension by
$$
 H_Q(a)+H_Q(D-a)-1.
$$
This is positive and strictly decreasing as $a$ ranges from $d$ to $\lfloor D/2\rfloor$. Indeed, moving from $a$ to $a+1$ changes the sum by $\Delta H_Q(a+1)-\Delta H_Q(D-a)<0$ whenever both choices are in range. This proves the assertions on the largest component and absence of other types there, since the union involves finitely many closed sets.

## 2. Recovery for every expression of the specified type

The inclusion $I_j\subseteq I_j(F)$ is immediate. For the reverse one, use $x_n^{D-j}\in S_{D-j}$ and injectivity of multiplication by $x_n$ on $S/I$ through $D$. This recovers $I$ as it is generated in degrees at most $D$. At any other preimage of $F$ of the specified type, the differential still takes values in $T_F X_{\mathbf a}$. Varying the partner of each factor shows that every alternate factor belongs to $I$.

We show that these factors generate $I$. List the original factors as $h_1,\ldots,h_{2s}$ and write $V=I/\mathfrak m I$. Their classes form a homogeneous basis of $V$. In fact a dependence would give a homogeneous relation of degree at most $D$ with a nonzero constant coefficient, while every such relation is Koszul by the linked theorem, hence has all coefficients in $I$. We also have an isomorphism in internal degree $D$,
$$
 (\operatorname{Sym}^2_k V)_D \longrightarrow (I^2/\mathfrak m I^2)_D. \tag{3}
$$
Surjectivity follows from generation. For injectivity, write a kernel element as a symmetric scalar matrix $C$ supported on entries with $\deg h_i+\deg h_j=D$. By its vanishing there exists a symmetric matrix $B$ with entries in $\mathfrak m$ of degrees $D-\deg h_i-\deg h_j$ such that $h^{\mathsf T}(C-B)h=0$. Use zero for negative degrees. The symmetry can be imposed by averaging with the transpose. The column $(C-B)h$ is a syzygy in total degree $D$, hence equals $Kh$ for a skew-symmetric homogeneous matrix $K$ by Koszul exactness. Reducing each entry modulo $\mathfrak m I$ shows $C=K(0)$ by the basis property. A symmetric skew-symmetric matrix is zero, proving (3).

Under (3) the class of $F$ is the sum of the paired basis products. As a symmetric tensor it has rank $2s$, since its matrix consists of invertible two-by-two off-diagonal blocks. Any other expression gives this same tensor from its $2s$ factor classes, because those factors belong to $I$. The classes must span $V$, or the rank would be smaller. Therefore the alternate factors generate $I$ by graded Nakayama, proving the assertion.

## 3. Changes of factors

Write the expression as
$$
 F=f^{\mathsf T}g+h^{\mathsf T}J h,
$$
where $f$ consists of the factors of degrees $a_i<D/2$, $g$ of their partners, and $h$ of all balanced factors of degree $D/2$. The constant symmetric matrix $J$ has entries $1/2$ between balanced partners and zero elsewhere. Empty blocks are omitted. Use the same ordering of degrees in both expressions being compared.

The following operations preserve $F$ and the degrees.

* Replace $f$ by $Af$ and $g$ by $A^{-\mathsf T}g$, with $A$ invertible and entries of degrees $a_i-a_j$ in position $(i,j)$. Ordered by increasing degree this is block lower triangular with invertible constant diagonal blocks, and its inverse has the same degree pattern.
* Replace $h$ by $Oh$ for a constant $O$ with $O^{\mathsf T}JO=J$.
* For a matrix $B$ whose column $i$ has entries of degree $D/2-a_i$, replace
$$
 h\longmapsto h+Bf,\qquad
 g\longmapsto g-2B^{\mathsf T}Jh-B^{\mathsf T}JBf.
$$
Here both assignments use the old variables.
* Replace $g$ by $g+Kf$ with $K$ skew-symmetric and entries of degrees $D-a_i-a_j$.

To reach a target expression, first match its small factors. By ideal membership and degrees they have the form $Af$, and the diagonal blocks are invertible by the basis property in Section 2. Its balanced factors are then of the form $Oh+Bf$ using the matched small factors. Passing in (3) to the symmetric square of the degree-$D/2$ part of $V$ by projection shows $O^{\mathsf T}JO=J$. Thus the next two operations match those factors. The remaining difference in the large factors is a syzygy of the matched small factors in degree $D$. Their Koszul complex is isomorphic by the first change of generators to that of the original small sublist, so this difference is exactly of the last indicated form. This proves transitivity.

## Context

The dimension problem for secants of reducible hypersurfaces and its relation to Fröberg's conjecture for two factors are studied by [Catalisano, Geramita, Gimigliano, Harbourne, Migliore, Nagel and Shin](https://doi.org/10.1016/j.jalgebra.2019.03.014). For the unrestricted strength problem, where a factor of degree one is allowed, see [Ballico, Bik, Oneto and Ventura](https://arxiv.org/abs/2102.11549). Orthogonal identifiability of sums of squares is studied by [Ottaviani and Turatti](https://doi.org/10.1016/j.jalgebra.2024.07.052). Here the degree floor $d$ is at least two. Formula (2) and the classification concern the range (1) and do not assert the secant dimension conjecture in general.

# A determinant character in a cubic and in a balanced three-tensor

Fix a field $K$. We use named based spaces $V_j$ of positive dimension and an explicit list of bounded-order tensors in them and their duals. A comparison uses one map $g_j:V_j\to V'_j$ per name and the inverse transpose on its dual, carrying every member of the source list to its target. Let
$$
 \chi(g)=\prod_j(\det g_j)^{w_j},\qquad
 D=\{\chi(g):g\text{ is a comparison}\}
$$
for any integers $w_j$. The set $D$ may be empty.

**Theorem 1.** There are deterministic constructions using polynomially many field operations in the explicit input length and $\sum_j |w_j|$.

1. They give two homogeneous formal cubics $F,F'$ in the same number $n$ of variables, with $3\mid n$. The determinants of substitutions satisfying $F'(Gx)=F(x)$ are exactly $D$. More generally, the pairs $(c,\det G)$ with $F'(Gx)=cF(x)$ and $G$ invertible are exactly
$$
 \{(t^3,t^n z): t\in K^\times,\ z\in D\}.
 \tag{1}
$$
2. They give two concise covariant three-tensors of the same cubic format, with determinant triples of all ordinary transporters exactly
$$
 \{(a,b,c)\in(K^\times)^3:abc\in D\}.
 \tag{2}
$$

Every input comparison lifts. Every output witness yields a single input comparison accounting for the asserted value. This includes characteristic two and characteristic three. The constructions only copy entries and use zero and one. Over finite fields one can first reduce weights modulo $|K|-1$. The bounds are polynomial in the field size in this application.

The two encodings are direct. In particular the second uses three independent linear maps, without imposing a diagonal action on three copies of the cubic. Section 5 applies (1) to the converse question for [three alternating corners](Wedge-v2.md). Section 6 explains the scope of (2) for special-linear comparison over algebraically closed fields. The unrestricted reduction to ordinary tensor isomorphism in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) remains open.

## 1. Coordinates for the input

Use a trilinear expression $T$ in three disjoint lists of vector variables, called centers. Each center has an assigned name $j$ and a sign. On a positive center the intended change is $g_j$, on a negative center $g_j^{-t}$. We use substitutions on arguments, so an input tensor in $V_j$ is evaluated on a negative center. A tensor in $V_j^*$ is evaluated on a positive one. We use the same conventions on products.

It suffices to express all constraints by trilinear terms with distinct centers for each occurrence. Add one scalar name and force its action to be one by the multiplication tensor on that line. A comparison on the line satisfies $u^2=u$, hence $u=1$. Tensors of order below three are brought to order three using scalar factors. For larger orders, use dual evaluation maps and named intermediate tensor products with their canonical bilinear maps. These maps force the product actions since products span. The original tensor becomes a vector in the last product space. Give the new names weight zero. These steps cost polynomial size at bounded order. The single expression $T$ is the sum of the resulting trilinear terms, each in its own fresh triple of centers. The summands are separately recovered by setting all other centers to zero.

For every name ensure both signs occur in each of the three lists, adding unused centers. Put an evaluation pairing between every positive and negative center of the same name in different lists. These pairings have distinct labels. Their graph for each name is connected. For one center of each kind the graph is a six-cycle and every additional center has a neighbor on that cycle. Once every center is preserved individually, preservation of these pairings forces exactly the named changes.

Attach $r_p\ge2$ additional variables to each center $X_p$, each dual to it, each in a different list from $X_p$ (they may all use the same other list). Call these variables leaves. For every leaf include a separately labeled evaluation pairing with its center. The leaves therefore transform by inverse transpose of their center map. Choose the $r_p$ to ensure, for every name,
$$
 \sum_{p\text{ of that name}}\sigma_p(1-r_p)=w_j ,
 \tag{3}
$$
where $\sigma_p$ is the sign of its center interpreted as $1$ or $-1$. Start with two leaves on every center, then increase the number on one sign or the other as needed. This uses linear cost in the number of centers and the absolute weights.

Each pairing has two distinct argument lists. Its label belongs to the third list. Write $B_e$ for the pairing with label $e$. Further labels with $B_e=0$ may be freely added. All centers and leaves together have dimension $d$.

## 2. Two choices of additional variables

In both constructions each label gets a scalar variable $z_e$, called a marker. Let $z$ denote the entire list. Besides the centers $x$, leaves $y$ and markers we use auxiliary variables $v$. The expression is
$$
 T(x)+\sum_e z_e\big(B_e(x,y)+P_e(v)\big)+R(z).
 \tag{4}
$$
We consider two versions.

**Cubic.** Forget the separation of the three lists, and put all labels in one cyclic order $1,\ldots,k$, with $k\ge3$. For each $i$ use a private space $V(i)$ of four vectors $a_i,b_i,c_i,d_i$, each of length $h_i$. Here the pairing dot denotes the coordinate dot product. Use
$$
 \sum_e z_e P_e(v)=
 \sum_i \left[z_i(a_i\cdot b_i+c_i\cdot d_i)
                    +z_{i+1} b_i\cdot c_i\right],
 \qquad R(z)=z_1^2\sum_i z_i .
 \tag{5}
$$
For a specified odd positive integer $M$ we may arrange $n$ odd and divisible by $M$, in size polynomial also in $M$. First make $d+k$ odd by adding a label if needed. Put
$$
 h_i=H+(2k+i)L\quad (2\le i\le k),
 \qquad h_1=H+\eta,\qquad 0\le\eta<M,
$$
where $L=10(d+k+M)$ and $H=100kL$. Choose $\eta$ so $n=d+k+4\sum h_i$ is divisible by $M$, possible since $4$ is a unit modulo $M$. Take $M=3$ for Theorem 1.

**Trilinear.** Keep the three lists. Give each the same number $k\ge2$ of labels, padding as needed. For label $e$ in list $i$ at position $j$, take two private vectors of length $h_{ij}$, one in each other list. Use their dot product as $P_e$. Take
$$
 R(z)=\prod_{i=1}^3\left(\sum_{e\text{ in list }i}z_e\right).
 \tag{6}
$$
Write $d_i$ here for the dimension of list $i$ before adding the private vectors, including its markers. Use
$$
 h_{ij}=H+jL+d_i\,{\bf1}_{j=k},\qquad
 L=10(d+3k+1),\quad H=100kL .
$$
The private lengths for labels in list $i$ sum to $C+d_i$ with $C$ independent of $i$. Thus the three final list dimensions all equal $2C+\sum_i d_i$.

## 3. What any comparison preserves

For the trilinear version consider independent changes on the three argument lists. For the cubic allow all invertible changes. Suppose substitution in the target of (4) gives the source multiplied by $c\ne0$. In the trilinear case we only need $c=1$.

### Recovering markers

Let $E$ denote the subspace of all arguments with markers zero. In the trilinear case it has one summand in each list. Use the full polarization of (4), meaning the coefficient of $uvw$ on substituting $u\xi+v\xi'+w\xi''$ for its argument. In the trilinear case simply use the trilinear form, contracting in a given list against the two other lists.

Contracting with any direction in $E$ has rank at most $d+2k$ in either version. Indeed the center terms contribute rank at most $d$, and every remaining entry touches a marker row or column. A direction with a nonzero marker gives rank at least $H$ already on the private variables. In the cubic an active $z_i$ gives full rank $4h_i$ on $V(i)$ because the first and fourth variables pair perfectly with the second and third. In the trilinear case the corresponding private block alone gives $h_{ij}$. Thus $E$ is intrinsic.

Contract again with the other two arguments restricted to $E$. For fixed marker values consider the **minimum** rank over all lifts of those values to the full argument space. This is a comparison invariant on the marker quotient. It lies between the rank on the private variables and that rank plus $d$, because there are no cross terms from private variables to centers or leaves in this restriction. We use the minimum only for the proof.

In the trilinear version the private rank of a singleton support at position $j$ in list $i$ is $h_{ij}$. The intervals of length $d$ starting at these numbers are disjoint within the list, and every support of size at least two has private rank at least $2H$. In the cubic the corresponding singleton ranks are
$$
 4h_i+2h_{i-1}.
$$
They also give disjoint intervals. From the first rank to the second the increase is $(2k+8)L-2\eta$, and subsequent increases are at least $4L$. A support of size at least two gives private rank at least $8H$, above all these intervals. Thus every marker line on the quotient is individually preserved in the respective construction. Write $D_z$ for its diagonal comparison matrix with entries $\delta_e$.

### Recovering centers and leaves

In either version a substitution now has the form
$$
 (z,u)\longmapsto(D_z z, Au+Jz),\qquad u\in E .
 \tag{7}
$$
In the trilinear case take direct sums of the three linear maps. Setting $z=0$ gives $T'(Au)=cT(u)$, interpreting $T$ as zero on noncenter directions of each list. Let $E_0$ be the radical of the polarization of $T$ on $E$, namely the directions killing the polarized form with arbitrary two other arguments. This includes all leaves and private vectors, and may contain some centers. It is preserved. The use of polarization here in the trilinear case is equivalent to taking the direct sum of the three individual radicals.

Let $Q_e$ denote the bilinear polarization of $B_e+P_e$ on $E$. Comparing one marker and two $E$ arguments in the polarized identity yields
$$
 \delta_e Q'_e(Au,Av)=c Q_e(u,v)\qquad (u\in E_0,\ v\in E).
 \tag{8}
$$
The possible extra term from $T'$ is zero by the first argument condition. For a label $e$ belonging to a leaf of center $p$, form
$$
 L_e=E_0\cap\bigcap_{f\ne e}\operatorname{rad} Q_f,\qquad
 I_e=Q_e(L_e,-)\subset E^* .
$$
These spaces are intrinsic by (8). Every center component of $L_e$ vanishes, since each center still has at least one remaining leaf pairing. Every other leaf component also vanishes. The remaining private part in the trilinear case is exactly the private pair for $e$. In the cubic it is the $a_e,d_e$ subspace in $V(e)$, since all the other full pairings are present and $b_e,c_e$ are paired in the next label. In particular
$$
 I_e=X_p^*\oplus \text{a subspace of the dual of the private variables for }e .
$$
For two distinct leaf labels of $p$ their intersection is exactly $X_p^*$. Thus each center projection is preserved, with invertible center map $G_p$. This used no conciseness of the input.

Let $E_*$ be the common kernel of these center projections. It consists of the leaves and private variables. The common radical of the $Q_e$ restricted to $E_*\times E_*$ is exactly the leaf space $Y$. Thus $Y$ is intrinsic. Equation (8) on $Y\times E$ then recovers each leaf individually, by taking all kernels except the associated label.

### Removing shifts in the markers

It is important that the last term in (4) gives exact marker equations. Compare the terms quadratic in $z$ and linear in $u$, using arbitrary target directions $Au$ in $Y$. The only contribution for a leaf of center $p$ with label $e$ is its evaluation on the center component $(Jz)_p$ multiplied by $\delta_e z_e$. This polynomial must vanish. Therefore every center component of $Jz$ is zero.

Now take $Au$ in the private variables. The same coefficient comparison gives that the private component of $Jz$ lies in the radical of the polarization of $\sum_e\delta_e z_e P'_e$ over the rational function field $K(z)$. This form is nondegenerate. In the trilinear case every private pair has a nonzero multiplier and in the cubic each four-vector block has its two perfect end pairings. The private component therefore vanishes as well. These arguments compare formal coefficients and use no division by two.

Consequently $Jz$ has only leaf coordinates. Evaluating (7) with $u=0$ gives the exact identity $R(D_z z)=cR(z)$. In the cubic (5) this forces
$$
 \delta_e=t\quad\text{for all }e,\qquad t^3=c .
$$
In the trilinear version (6) forces $\delta_e=t_i$ on every list $i$, with $t_1t_2t_3=1$. Dividing the substitutions by the indicated scalar on the full space or on the respective lists gives a normalized comparison, with all marker multipliers one and $c=1$.

## 4. Exact determinant calculation

For a normalized comparison equation (8) holds on all of $E\times E$ since $Jz$ has no center component. On leaves it forces exactly the inverse transpose of the associated center map. Consider a label $e$ for a pairing between two centers. For this label the leaves pair with nothing. Pairing any center with an arbitrary private vector shows that the private component of its image lies in the radical of the polarization of $P'_e$, since $A$ induces an isomorphism on $E_*/Y$. Thus the private components make no contribution when testing this label on two centers. Each center pairing is preserved, so Section 1 yields an original comparison $g$ by using the identity for $T$. By (3) the product of all center and leaf determinants is exactly $\chi(g)$.

It remains to compute the product on the private quotient $E_*/Y$, where each polarized private form is preserved separately.

* In the trilinear construction the private pairs are individually preserved by the intersections of all other radicals. The maps on their two sides are inverse transposes, with product of determinants one. Moreover for any two lists we can choose a private pair on those lists and assign arbitrary reciprocal determinants there.
* In the cubic, on the private quotient the intersection of all radicals except the $i$th is precisely the $a_i,d_i$ subspace. Their sum over $i$ is preserved. It is totally isotropic of half dimension for the nondegenerate sum of the polarized forms. This sum identifies the quotient by the isotropic subspace with the dual of that subspace. The total determinant on the private quotient is therefore one.

The normalized substitutions thus give determinant $\chi(g)$ in the cubic and product $\chi(g)$ in the trilinear case. Conversely use the specified maps on centers and leaves, identity on markers and private spaces and no shifts. This lifts every original comparison. Restoring the scalar in the cubic gives (1). Since $3\mid n$, setting $c=1$ leaves precisely $D$.

In the trilinear case restoring the scalars does not change the product because the three list dimensions are equal. The private pairs realize all triples of the given product, by adjusting two independent ratios against the third list. Our calculation used substitutions on the arguments. For a covariant tensor, the maps from source to target are their inverse transposes, inverting the product. To obtain (2) with the displayed convention, perform the construction with weights $-w_j$ in (3).

Finally no direction in any list annihilates the constructed tensor. A nonzero marker component gives a nonzero private block. A direction with zero markers killing the tensor must annihilate every polarized form $Q_e$ on $E$, which forces all centers and leaves to vanish by the leaf pairings and then all private components by their own pairings. This proves conciseness and Theorem 1.

## 5. An equivalence for a single alternating-corner block

Let $K=\mathbf F_q$ be fixed and $m=q-1$. Consider the following two statements.

* Special-linear comparison of arbitrary covariant three-tensors reduces by a deterministic polynomial-time many-one reduction to ordinary three-tensor comparison over $K$.
* The same holds on the single blocks from [Section 2 of the alternating-corner construction](Wedge-v2.md), with **arbitrary** $L$, even if we only request it for odd $n$ divisible by $3$ and by the odd part of $m$.

**Theorem 2.** The two statements are equivalent. In fact, in the second statement it suffices to consider the blocks built from (4)–(5) in the displayed frames.

Only sufficiency of the restricted statement needs proof. Apply Theorem 1 to an input pair and a chosen character $\chi$ of its determinant triple. Choose $M$ to be the least common multiple of $3$ and the odd part of $m$. Use the resulting cubics in reverse order, so the source block has cubic $F'$ and the target block has cubic $F$. A lift $L$ is obtained by writing every monomial in one chosen order. Put $b=\binom n2$ and $N=n+b$. The alternating-corner calculation gives exactly the following conditions for determinant one in all three positions:
$$
 pF'(A^t x)=F(x),\qquad
 \lambda_i^N p^{-b}(\det A)^{2-n}=1,\qquad
 p=\prod_i\lambda_i .
$$
By (1) there is $t\in K^\times$ with $p=t^{-3}$ and $\det A=t^n z$ for one $z\in D$. Put $\mu_i=t\lambda_i$. Since $3b+n(2-n)=N$, the scalar equations become
$$
 \prod_i\mu_i=1,\qquad \mu_i^N=z^{n-2}\quad(i=1,2,3).
$$
Their common right hand side has cube one. It also has order a power of two, because $N=n(n+1)/2$ is divisible by the odd part of $m$. Hence it is one. Since $n$ is odd and every odd prime divisor of $m$ divides $n$, we have $\gcd(n-2,m)=1$. This forces $z=1$. Conversely $1\in D$ suffices by taking a normalized cubic comparison and all three multipliers one.

For completeness, the determinant triples of transporters of the original pair are empty or a coset of a subgroup of $(K^\times)^3$, by composition. The identity belongs to this set exactly when every character takes value one somewhere on the set. Indeed for a nonidentity coset a cyclic factor of the quotient detects it, and that factor embeds in $K^\times$ because its exponent divides $m$. Include the trivial character, so emptiness is detected as well. Each character is a product of coordinate powers by cyclicity. Thus we have a conjunction of at most $m^3$ restricted comparisons, a constant for fixed $K$. Apply the hypothesized reductions. A fixed number of ordinary comparisons with disjoint names combine into one ordinary comparison by [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). This proves the theorem.

In particular these are concise locally indecomposable blocks with a fixed description of their centroid as a field extended by a square-zero ideal. The intrinsic recovery of the cubic in the alternating-corner construction still leaves a determinant test on the recovered space. Theorem 2 locates the entire reduction question there, in the sense of the two equivalent statements. It does not assume that transporters lifting different character tests must agree.

## 6. Algebraically closed fields

Over an algebraically closed field, the following each give an equivalent version of the same many-one reduction question.

* Arbitrary special-linear three-tensor comparison.
* Special-linear comparison in cubic format with the reciprocal determinant freedom in (2).
* On bounded-order systems, comparison with one determinant character of signed unary weights required to equal one.
* Comparison of two formal cubic forms by substitution of determinant one.

Here the task in each case is to reduce the indicated problem to ordinary three-tensor comparison. The reductions use polynomial size and field operations.

Indeed, on a positive format $(n_1,n_2,n_3)$ put $l=\operatorname{lcm}(n_1,n_2,n_3)$. A transporter with determinants $(a_1,a_2,a_3)$ can be corrected by scalars of product one if and only if
$$
 \prod_i a_i^{l/n_i}=1 .
$$
Necessity follows by taking powers. For sufficiency take $s_i^{n_i}=a_i^{-1}$. Their product is an $l$th root of unity. The subgroups of $n_i$th roots generate the group of $l$th roots, since their orders are the parts prime to the characteristic and their least common multiple is the corresponding part of $l$. Adjust the $s_i$ by these roots to achieve product one. This uses existence only. The exponents are polynomially bounded with three input modes. Thus one character suffices, and Theorem 1 gives both the balanced three-tensor and cubic versions.

Conversely the balanced tensor case is a restriction of arbitrary special-linear comparison. Cubic comparison is a one-character system comparison by using the second and third symmetric powers, with their multiplication maps and a marked cubic. These maps force the actions on both powers because products span. Use homogeneous polynomial coefficients, so the construction works also when the characteristic divides six. This closes the implications.

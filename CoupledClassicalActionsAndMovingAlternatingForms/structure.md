# Orthogonal comparison with unrestricted motion of a family of forms

Work over $k=\mathbb F_3$. All spaces are based. A diagram has named linear and bilinear maps and pins. Comparison means invertible linear maps respecting these data. Measure the determinant on one designated space $X$. Direct sums with named inclusions allow a product of signs on several spaces. Write $O_r$ for the corresponding sign problem on a space carrying a named symmetric form of radical dimension at most $r$, with all other diagram constraints allowed. In particular $O_0$ is special orthogonal comparison.

Suppose $\mathcal B$ is a space of bilinear forms on $X$ carried to its target counterpart by comparisons. Its labels can move arbitrarily. For example take the span of the scalar components of any arrow $X\times X\to Z$. Equivalently mark the space of forms by its inclusion, using a dual and a tensor product, without prescribing any basis images in it. Allow arbitrary additional constraints. We describe a reduction to $O_r$ with an explicit residual dimension. The construction uses one comparison instance. It needs neither an action on the labels computed in advance nor a list of possible permutations or field identifications.

This extends the [moving alternating pencil criterion](../IntermediateProblemsInTensorOrientation/fourteen-algebra.md) by retaining an orthogonal sign when that criterion cannot discard it. The [dual-closed algebra transfer](../SpecialOrthogonalComparisonAndAlternatingForms/structure.md) treats ordinary matched modules. Here the comparison may act on the algebra itself by nontrivial isomorphisms, including permutations of arbitrarily many simple factors.

## 1. The bounds

Include the transposes in the span of the forms. Put
$$
          R_0=\bigcap_{B\in\mathcal B}\ker B,\qquad Y=X/R_0.
$$
The enlarged family descends to $Y$ and has zero common radical there. On $Y$ construct the algebra of simultaneous adjoints
$$
 R=\{a\in\operatorname{End}_k(Y):
       \exists a^*,\ B(ax,y)=B(x,a^*y)\text{ for all } B\in\mathcal B\}.
$$
The adjoint is unique, and closure of the list under transpose gives an involution. If $Y=0$ omit this algebra and use just $R_0$.

Write $J$ for the radical of $R$. Use the decomposition and layer multiplicities
$$
 R/J=\prod_i M_{d_i}(E_i),\quad |E_i|=3^{e_i},\qquad
 J^tY/J^{t+1}Y\simeq\bigoplus_i E_i^{d_i}\otimes_{E_i} E_i^{m_{ti}}.
$$
Denote the involution partner by $i^*$ and put $M_i=\sum_t m_{ti}$. For $w\ge0$ define
$$
\begin{aligned}
 r_w={}&[\dim R_0>w]\dim R_0\\
       &+\sum_{\substack{i\ne i^*,\ M_i\ {\rm odd},\ M_{i^*}\ {\rm even}\\ d_i>w}}
           e_i d_i\\
       &+\sum_{i\colon d_i\ {\rm odd}}\ \sum_{t\colon m_{ti}>w}e_i m_{ti}.
\end{aligned}
$$
The first sum uses the odd side of each contributing pair once. The third term distinguishes layers, even if two multiplicities happen to agree. In particular there is no term charging a self-dual natural degree, or the multiplicities of an even natural degree.

**Theorem 1.** There is a deterministic transformation of cost $2^{O(w)}\operatorname{poly}(N)$ to a single $O_{r_w}$ instance. Every comparison lifts, every lift projects to a comparison, and the measured sign is preserved up to a computable frame factor. One can correct this factor in the target frame. On source automorphisms no correction is necessary. The reversal and fixed-sign versions are therefore preserved. Section 5 gives the exact number of lifts of each comparison.

For example, every sign problem with $r_w=0$ for logarithmic $w$ reduces to special orthogonal comparison in polynomial time, even when the family of forms, the ranks of the individual forms and their multiplicities are all unbounded. Conversely $O_r$ is represented already by one named symmetric form, whose nonsingular quotient has adjoint algebra the full matrix algebra with orthogonal involution and multiplicity one. For $w\ge1$ this gives $r_w\le r$. Section 6 gives a converse with freely moving alternating labels.

## 2. Intrinsic algebra data

A comparison $h:Y\to Y'$ takes $R$ onto $R'$ by conjugation, preserving adjoint since the defining equalities are required for **all** the forms in their span. Compute $R$ by linear equations. The radical and explicit matrix quotient are obtained by [Rónyai's algorithm as stated by Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic in fixed characteristic. Include $R$ as a vertex with its action on $Y$, its algebra multiplication and its involution, and force the quotient map to $R/J$. Faithfulness forces the conjugation action. The center in the quotient and the radical layers have forced maps as well, by inclusions and quotient projections. To obtain the coordinates of one layer split it by the central idempotents and apply the matrix units in the first column to an $E_i$-basis of the image of the first diagonal matrix unit.

Here are the algebra models used below. The involution permutes the simple factors. For an exchanged pair, choose dual natural modules $U_i=E_i^{d_i}$ and $U_{i^*}=E_{i^*}^{d_i}$. Identify the fields along the involution and use the perfect pairing between the two modules realizing the adjoint. Its trace down to $k$ is perfect by trace duality. For a fixed factor the involution is adjoint for a nonsingular form $H_i$ on $U_i$. Its type is symmetric or alternating if the center is fixed pointwise, and Hermitian for a nonidentity involution of the center.

For completeness, an algebra isomorphism of matrix factors acts on the center by a field isomorphism $\phi$. After this scalar change it is conjugation by a matrix. Indeed the images of the matrix units yield a basis by applying the first column to a nonzero vector of the first diagonal image. Any two implementing maps differ by a scalar, by the commutant of the matrix units. Applying this to the involution composed with transpose and the indicated field map gives the pairing models, also for an exchanged pair. In the fixed case let $\sigma$ be the involution on the center, possibly identity. Applying adjoint twice gives $H_i^{\sigma t}=cH_i$ with $c^\sigma c=1$. For trivial $\sigma$ this gives the two claimed types. Otherwise rescale to a Hermitian matrix. A nonzero $a$ solving $a^\sigma c=a$ exists, since $b\mapsto b+c b^\sigma$ is nonzero and its image consists of solutions. The equation is linear over $k$. For odd-degree symmetric matrices here and below, meaning $d_i$ odd, replace $H_i$ by $(\det H_i)^{-1}H_i$. Its determinant is then a square. All these choices are made independently on each side.

Group factor indices into lists with the same data $e_i,d_i,(m_{ti})_t$, the same involution type and, for exchanged factors, the same partner data. These lists are invariant under all genuine comparisons. On a list use
$$
        D=\prod_i E_i,\qquad U=\bigoplus_i U_i,\qquad
        Q_t=\bigoplus_i E_i^{m_t},
$$
writing $d,m_t$ for common degrees. Mark only the corresponding **sum** of central idempotents or the subspace it selects. The $D$-space on the target will be denoted $D'$, and the forced algebra map by $\Phi:D\to D'$. No primitive idempotent is individually matched. The slots on a list can thus be permuted and their field maps need not be given. The numeric list data must agree, and any failed necessary check gives an empty comparison.

## 3. Implementing the motion of the algebra

Introduce the natural module $U$ with the action of its matrix factors, and each $Q_t$ with its $D$-action. Mark the bilinear maps to the corresponding layer components
$$
               U\times Q_t\longrightarrow U\otimes_D Q_t,
$$
taking the output in the actual coordinates of those components. Consequently a lift of an old comparison gives $\Phi$-semilinear maps $P:U\to U'$ and $C_t:Q_t\to Q'_t$ whose tensor product over $D$ is the induced layer map. Conversely an implementing $P$ always exists on each factor by the matrix-unit argument. Once $P$ is chosen, the layer action has a unique such expression, since after removing $P$ the action commutes with every matrix unit and is therefore a map on the multiplicity coordinates. This proves existence and uniqueness of the $C_t$ for that choice, even in a nonsplit extension of the layers as modules.

We impose the following additional equations on the $P$ maps. To describe their validity use an individual factor $i$ sent to $j$, with induced field isomorphism $\phi_i:E_i\to E'_j$. On a fixed involution type, preservation of adjoint implies
$$
            H'_j(P_i x,P_i y)=\lambda_j\,\phi_i(H_i(x,y)).
$$
This follows from uniqueness up to a nonzero scalar of a matrix giving the adjoint. The scalar is in the involution-fixed subfield for Hermitian forms. On an exchanged pair the corresponding assertion holds for its cross-pairing, with two implementing maps instead of one.

* On exchanged pairs require the two maps to carry the cross-pairing exactly. One can choose the map on one member arbitrarily, then take its inverse dual in the pairing on the other. Implement this by the nonsingular symmetric $k$-form on the sum of all exchanged natural spaces, using the trace pairing between partners and its transpose. This is preserved even by permutation of partners. Conversely preservation forces the second map uniquely once the first is known, by trace nondegeneracy.
* On Hermitian factors require exact isometry. Scaling $P_i$ changes $\lambda_j$ by a field norm onto the fixed subfield, which is surjective. This requirement can use the Hermitian pairing with values in $D$, written as a $k$-bilinear map. On symmetric factors of odd $d$ also require exact isometry. Indeed taking determinants and using square determinants in the two frames shows that $\lambda_j^d$ is square, so $\lambda_j$ is square. Scaling $P_i$ can remove it.
* On the remaining fixed factors, symmetric or alternating of even $d$, retain the multiplier. Use a copy $L$ of the rank-one $D$-module, with its $D$-action, and mark $H:U\times U\to L$ componentwise. The forced map on $L$ is $z\mapsto\lambda\Phi(z)$ with components as above. No square class test is needed.

All choices concern auxiliary modules. Scaling $P_i$ simply changes the required multiplicity maps by the reciprocal scale. The original comparisons are unrestricted by these equations. All the displayed module and pairing operations are $k$-linear or $k$-bilinear after expanding the fields in bases.

## 4. One measured symmetric form

For a list let $\delta=\det_k\Phi$. This is already the sign of an isometry on a nonsingular symmetric space, namely $D$ with the trace of multiplication pairing
$$
                (x,y)\longmapsto\sum_i \operatorname{Tr}_{E_i/k}(x_i y_i).
$$
Trace is preserved by each field isomorphism. Perfection holds also when the extension degree is divisible by three.

Use coordinates on each free $D$-module of rank $a$ as $a$ copies of the based space $D$. In these coordinates a $\Phi$-semilinear map with target linear parts $F_j$ has sign
$$
                 \delta^a\prod_j\operatorname{Nm}_{E'_j/k}(\det F_j).
$$
It first applies $\Phi$ in each coordinate, then the linear matrices. This formula includes all block permutation and field effects. In particular for the layer of multiplicity $m=m_t$ the sign is
$$
           (\det_k P)^m(\det_k C_t)^d\delta^{dm}.
$$
Indeed the first two determinants raised to the indicated powers include the field action twice, while the layer has it once. Adapted bases of $X$ starting with the radical and including the successive layer coordinates contribute their known target-to-source determinant ratio. We now realize the remaining factors by symmetric forms and a residual zero form.

### Line multipliers and small degrees

Suppose the map on a rank-one $D$-module is $z\mapsto\lambda\Phi(z)$. The product of the norms of the components of $\lambda$ is realizable on a nonsingular symmetric space. Use componentwise multiplication of lines in an addition chain for $(3^e-1)/2$, where $e$ is the common field degree. Each multiplication is a spanning bilinear map and forces the next multiplier. On the final line the component multipliers are the individual norms, hence signs. Mark the $k$-subspace spanned by the individual coordinate units without marking them separately. It is acted on by a permutation with these signs. Give it the dot product. On the same subspace in $D$ the action is just that permutation and also preserves the dot product. Thus the determinant on the sum of these two metric spaces is the desired product of norms. All new maps are forced.

For a $\Phi$-semilinear action of rank $a\le w$ use the successive exterior powers over $D$, with the spanning wedge multiplications and the $D$-actions. These are simply the componentwise constructions over the fields. On the top line the multipliers are $\det F_j$. Use the preceding operation and $\delta^a$ to realize the full sign by isometries. Total dimensions and work are $2^{O(w)}\operatorname{poly}(N)$. The same procedure works on a small radical $R_0$ with $D=k$.

### The multiplicities and exchanged pairs

Include the sign of every $C_t$ for which $d$ is odd. Use the small-degree construction if $m_t\le w$. Otherwise retain $Q_t$ itself with the zero form. Zero multiplicity contributes one. Include the copies of the trace space of $D$ indicated by the $\delta$ factors in the layer formula.

The natural sign $\det_k P$ is needed once on each list of odd total multiplicity $M=\sum_t m_t$. For exchanged pairs with both totals odd, keep their sum with the trace cross-pairing of Section 3. If both totals are even omit both. When only one side has odd total, its natural map is needed. Use the small-degree construction if $d\le w$, and otherwise keep the odd side itself with zero form. Grouping into lists with partner data ensures that a comparison cannot exchange sides of different parities.

### Large self-dual natural factors

On odd-dimensional symmetric lists and on all Hermitian lists the maps $P$ already preserve the trace of the given form, a nonsingular symmetric $k$-form. For a Hermitian pairing this uses invariance of trace under the field involution and perfection follows by varying a scalar in one argument.

For the remaining case $d$ is even and the bilinear $D$-form $H$ is symmetric or alternating with multiplier line $L$. Use
$$
          Z=(\textstyle\bigwedge_D^2 U)\otimes_D L^\vee,
                  \qquad a=\binom d2 ,
$$
where $L^\vee$ is the $D$-dual with evaluation in $D$. The line and its dual have reciprocal multipliers. In the chosen unit frames for the lines use on $\bigwedge_D^2 U$ the pairing
$$
 K(x\wedge y,u\wedge v)=H(x,u)H(y,v)-H(x,v)H(y,u).
$$
It is symmetric for either symmetry of $H$ and perfect because the exterior square of a bijection is bijective. Multiply it by the two dual line coefficients on $Z$ and take trace down to $k$. This gives a nonsingular symmetric form. The induced map on $Z$ preserves it since the two inverse multipliers cancel the two occurrences of $H$.

Write $\Lambda=\prod_j\operatorname{Nm}_{E'_j/k}(\lambda_j)$. If $P_j^{\rm lin}$ is the target field-linear part of $P$, then
$$
 \det_k Z(P)
 =\delta^a\Lambda^{-a}
        \prod_j \operatorname{Nm}_{E'_j/k}(\det P_j^{\rm lin})^{d-1}.
$$
As $d$ is even, $d-1$ is odd and $\delta^d=1$. Hence
$$
                   \det_k P=\det_k Z(P)\ \delta^a\Lambda^a .
$$
Both correcting factors use only the trace and line constructions. This is the step allowing an arbitrary orthogonal natural degree with an odd multiplicity and a moving multiplier, including a nonsquare multiplier. It uses only second exterior powers at that degree.

Finally take the direct sum of all the indicated spaces with their indicated forms, also retaining $R_0$ with zero form when $\dim R_0>w$. Use fresh copies tied by identity maps when a space occurs repeatedly. Mark the summand inclusions. The radical of the sum has dimension exactly $r_w$. Every lift has the same measured sign for a given original comparison by the layer identity. A fixed symmetric line can be included to implement a frame correction even when the other summands are zero. The marks preserve all the constructed comparisons. This proves the sign and cost assertions. $\square$

## 5. Exact costs in witnesses

The transformation in Theorem 1 has a constant fiber size for a given pair. For each actual comparison, multiply the following integers over the **source** involution orbits.

| Orbit | Number of choices |
|---|---:|
| Exchanged pair | $3^{e_i}-1$ |
| Symmetric of odd natural degree | $2$ |
| Fixed with nontrivial center involution | $3^{e_i/2}+1$ |
| Symmetric of even natural degree, or alternating | $3^{e_i}-1$ |

Indeed the original comparison determines its action on the algebra and all its labels, including each field map and each permutation. Implementers on one factor are a torsor for the nonzero field scalars. In the exchanged case the partner is forced. In the two normalized cases the residual scalars have square one or relative norm one, respectively. Without normalization there are no further restrictions. The $C_t$, multiplier lines and all remaining maps are forced. This proves the table. Given an original comparison one can find a lift by the matrix-unit construction and the scalar normalizations. For an explicit elementary way to perform the latter, a square root is obtained by splitting $z^2-a$ for a known nonzero square over the finite field. In its quotient algebra the ternary Frobenius-fixed subspace is $k\times k$. An element outside the scalar copy of $k$, found by linear algebra, separates the two roots using greatest common divisors with its three scalar translates.

For the quadratic field norm step write $F$ for the fixed field and $E/F$ for the quadratic extension. If the desired norm is square in $F$, take its square root there. Otherwise obtain a nonsquare $v\in E$ by starting at $-1$ and taking square roots as long as possible. This takes at most $\log_2|E|$ steps since the two-power order doubles each time. Then $\operatorname{Nm}_{E/F}(v)$ is nonsquare in $F$ by the quadratic character formula. Divide the desired value by this norm and take a square root in $F$, then multiply by $v$.

In the sense of [witness transfers](../UniversalEngineReductions/README.md), exact sign counts on the output transfer back by dividing by the stated product. A witness projects back just by forgetting extra maps. The multiplier can be even, so parity of output counts alone is insufficient. All counts refer to the diagram transformation before any further decision reductions.

## 6. Full noncommutative rank and a converse with moving labels

For the induced family on $Y$ put
$$
       c=\inf_{s\ge1,\ T_j\in M_s(k)}
       \frac{s\dim Y-\operatorname{rank}(\sum_j T_j\otimes B_j)}s
$$
for a basis $B_j$ of forms. This is the noncommutative corank in the matrix amplification formulation of [Ivanyos, Qiao and Subrahmanyam](https://arxiv.org/abs/1512.03531). The inequality
$$
       \sum_{\{i,i^*\},\,i\ne i^*}
                |M_i-M_{i^*}|\,e_i d_i \ \le\ c
$$
holds without fixing a single label. Indeed the amplified matrix is a homomorphism of $R$-modules from $Y^s$ to $(Y^*)^s$, with duality defined by adjoint. Type $i$ occurs with multiplicities $sM_i$ and $sM_{i^*}$ on the two sides. The image uses at most the smaller number. Sum the resulting dimension deficits and take the infimum. This is the [composition multiplicity argument](../SpecialOrthogonalComparisonAndAlternatingForms/circuits.md) applied to the pointwise adjoint algebra. In particular the second term in $r_w$ is at most $c$ even though the label action on the input comparison may be unrestricted.

**Theorem 2.** The following restricted sign problem is polynomial-time equivalent to $O_r$. The designated space has a moving alternating family with common radical of dimension at most $r$, full noncommutative rank on the quotient, and every natural degree $d_i$ on the quotient even. This equivalence holds even if all scalar combinations are singular over every extension and the comparison can freely induce the exterior-square label action of a general linear group of unbounded rank. Arbitrary additional diagram data are allowed subject to these conditions.

The upper bound follows at $w=0$ from Theorem 1 and the inequality, since the two multiplicities on every exchanged pair agree. We give the converse with genuine motion of the labels.

Begin with a symmetric form $S$ on $X$ of radical $R_0$ and write $Q=X/R_0$. Pad $Q$ with enough pointwise fixed nonsingular lines to have positive even dimension $d$, obtaining a space $P$ with nonsingular symmetric form $H$. Let $L=k^m$ for any odd $m\ge3$ within the size budget. Give $L$ no constraints except those used to induce the natural actions below. Introduce
$$
                      Y_{\rm new}=R_0\oplus(P\otimes L)
$$
and measure the determinant there. On $P\otimes L$ take the entire alternating family
$$
                         H\otimes \bigwedge^2 L^*
$$
and extend it by zero on $R_0$. One can realize its labels by the spanning bilinear map sending $(p\otimes u,p'\otimes v)$ to $H(p,p')u\wedge v$ in $\bigwedge^2 L$. Keep the original data and force the indicated direct sums, products, inclusions and quotients. The free map $a$ on $L$ induces $\bigwedge^2 a$ on the output. Every original comparison lifts for every $a\in\mathrm{GL}(L)$ with no further choices. With $h_0$ the radical action and $h_P$ the padded quotient action the sign is
$$
           \det h_0\,(\det h_P)^m(\det a)^d
                   =\det h_0\,\det h_P ,
$$
the original sign in adapted frames. Apply the known frame correction as before. This construction has exactly $|\mathrm{GL}_m(3)|$ lifts per comparison.

Every scalar combination is singular since an alternating form on $L$ of odd dimension is singular. The family has zero common radical on $P\otimes L$. It has full noncommutative rank there. Split $L$ into one three-space and a sum of two-spaces. On each two-space use the standard nonsingular alternating form with coefficient $I_2$. On the three-space use the elementary alternating matrices $A_{12},A_{13},A_{23}$, where $A_{ij}=e_{ij}-e_{ji}$. Their respective size-two coefficient matrices are $I_2,U=e_{12},V=e_{21}$. A kernel vector satisfies $y=-Uz$, $x=Vz$ and $(VU-UV)z=0$. The commutator is invertible, so the amplification is nonsingular. Tensor with $H$.

Finally the pointwise adjoint algebra is $M_d(k)$ on $P$. Any adjointable endomorphism preserves the radical of every elementary component $H\otimes A_{ij}$. Intersections of these radicals isolate the individual $P$ copies since $m\ge3$. The endomorphism and its adjoint are therefore block diagonal. For each pair of distinct positions the adjoint block on one is the $H$-adjoint of the block on the other. A third position shows all the blocks agree. Conversely every common block acts this way. Its natural degree is $d$, even as required. This proves Theorem 2. $\square$

In particular for $r=0$ this is an exact special orthogonal formulation with arbitrarily many moving alternating labels. The converse realizes an orthogonal natural factor of unbounded even degree with arbitrarily large odd multiplicity. On the other hand a scalar pointwise adjoint algebra acting on a single large layer has $d_1=1$ and $m_{01}=\dim Y$. In that case the third term in $r_w$ can retain the whole space even at full noncommutative rank. These theorems do not give an unrestricted reduction of special-linear to special orthogonal comparison.

## 7. Moving families that reach the special-linear endpoint

The distinction between prescribed and variable label maps has consequences even for families whose scalar combinations are all singular. We keep the diagram convention throughout. The measured space carries an alternating map onto the label space in the sense that its values span that space. The comparison is allowed to change labels by an invertible map, possibly constrained by the diagram. The determinant tested is on the measured space. All the reductions below keep the old diagram, so no hardness assertion for an isolated space of forms is intended.

**Theorem 3.** Let $m\ge 2$ and $r\ge 1$ be integers and put $n=mr$. A determinant test on an arbitrary $n$-space reduces, bijectively on ordinary comparisons and preserving the tested sign, to a moving alternating family on a space of dimension $2mn$, with $nr+2$ independent forms. For every $a\ge 1$ the minimum corank of a substitution of $a$-by-$a$ matrices for the labels, divided by $a$, is exactly
$$
                              2\max(0,n-ra).
$$
The formula holds over the ground field and every extension, even if all substituted matrices must be symmetric. In particular the first nonsingular size is exactly $m$. There is also a version with one more form whose simultaneous adjoint algebra is absolutely scalar, still with first nonsingular size $m$.

Consequently the moving-label problem with all scalar combinations singular and full noncommutative rank is equivalent to special-linear TI, even with absolutely scalar simultaneous adjoint algebra. We may require either first nonsingular size two and a measured space linear in the original dimension, or just $n+3$ forms and first nonsingular size $n$. These are two different specializations. Already $m=2$ gives the special-linear endpoint for scalar-singular families having both a regular size-two and a regular size-three symmetric substitution, even if these substitutions are supplied as certificates that need not match. The reverse reduction uses the [one determinant test](../IntermediateProblemsInTensorOrientation/fourteen-middle.md). To encode multiple required signs in this equivalence use the reduction convention of that result. An individual product sign can always be carried by a direct sum. Padding by pinned lines adjusts divisibility without changing any sign.

**Proof.** Let $V$ be the vertex bearing the test, and set
$$
 X=V^m,\qquad Z=(V^*)^{m-1},\qquad T=k^{mr},\qquad Y=X\oplus Z\oplus T .
$$
Write $x_i,z_i$ for the entries, starting at zero, and $t_{i\ell}$ for the entries of $T$, with $0\le i<m$ and $1\le\ell\le r$. For two arguments $y,y'$ use the following expressions minus their reversals as alternating forms
$$
 \sum_{i<m-1} z_i(x'_i),\qquad
 \sum_{i<m-1} z_i(x'_{i+1}),\qquad
 \sum_{i<m}t_{i\ell}\alpha(x'_i)
       \quad(1\le\ell\le r,\ \alpha\in V^*).
$$
Here and below take a basis for each linear family. The supports show independence. Equivalently use a single arrow with values in $k^2\oplus V^r$. Inclusions of copies and evaluation against the original $V$, together with a pinned basis of $T$, force any comparison $g$ on $V$ to act on $Y$ by
$$
                 g^{\oplus m}\oplus (g^{-t})^{\oplus(m-1)}\oplus I_T.
$$
The alternating arrow forces the unique label map $I_2\oplus g^{\oplus r}$, which always works. This proves the lift assertion, including the exponent $m-(m-1)=1$ on the determinant.

The forms pair $X$ with $Z\oplus T$, two halves of dimension $mn$. Consider the block from $X$ to the dual of the second half after substitution. Write $M_0,M_1$ for the first two coefficient matrices and $C_{\ell j}$ for those corresponding to a dual basis indexed by $1\le j\le n$. Up to overall signs its kernel satisfies
$$
 M_0 x_{ij}+M_1 x_{i+1,j}=0,\qquad
 \sum_j C_{\ell j}x_{ij}=0,\qquad x_{ij}\in k^a .
$$
The first equations run over consecutive pairs, the second over all positions. Over an algebraic closure a dense open set has $M_1$ invertible and $A=-M_1^{-1}M_0$ with distinct eigenvalues. The first equations give $x_{ij}=A^i x_{0j}$. For a fixed eigenvector $v$ set $x_{0j}=s_jv$. All positions in the second equations are then scalar multiples of the equations at position zero. These impose at most $ra$ scalar conditions on $n$ unknowns. The $a$ eigendirections give a direct sum, so the nullity is at least $a(n-ra)$. Vanishing of minors extends this bound to every substitution, including those over finite extensions. The opposite block is, up to sign, the transpose for transposed coefficient matrices and has the same lower bound on nullity.

For equality at $a\le m$ set $M_1=I$, $M_0=-P$ where $P$ cyclically permutes the $a$ coordinates. Choose $r$ disjoint groups of $a$ basis indices in $V$. For index $j$ at place $h$ of group $\ell$ use $C_{\ell j}=E_{hh}$, all other coefficients zero. For each selected $j$ the equations force coordinate $h$ of $P^i x_{0j}$ to vanish for every $i$. Since $m\ge a$, they kill that entire vector. Each unselected $j$ leaves $a$ free coordinates. The identical argument works for $P^t$ and transposed projections, giving equality on both blocks simultaneously. This construction needs no condition on the characteristic relative to $a$. We can require symmetric coefficients. Multiply $M_0$ and $M_1$ on the left by the same reversal matrix $J$ with $JP=P^{-1}J$. The two resulting matrices are symmetric, the consecutive equations are unchanged up to invertible row operations, and the other block is now the negative transpose.

For $a\ge m$ choose an $a$-term cyclic list of rows in $k^m$ in which every $m$ consecutive rows form a basis. Such lists exist over every field. Induct on the ordered pair $(a,m)$ lexicographically. For $a=m$ use a basis. For $a\ge 2m$ take a list of length $a-m$ and append its first $m$ rows. Windows across the original end agree with cyclic windows of the shorter list, and across the appended end they read a cyclic shift of its first basis. For $m<a<2m$ take the $a$-by-$(a-m)$ matrix for the smaller second parameter and take as new columns a basis of its transpose kernel. Restriction of that kernel to any $m$ cyclic positions is injective, since the complementary consecutive $a-m$ rows of the old matrix are independent. It is therefore an isomorphism.

Partition the $n$ basis indices into $r$ groups of $m$. For group $\ell$ and place $b$ use the diagonal matrix $C_{\ell j}$ whose entries are the $b$-th column of the cyclic list. Use zero outside the group. Keep the same symmetric consecutive equations. For each fixed coordinate $h$ of the initial vectors $x_{0j}$, the equations at successive positions $i$ in coordinate $h+i$ modulo $a$ test the $m$ entries from one group against $m$ consecutive rows. They force all of them to vanish. This proves the formula at every size. $\square$

## 8. Removing even the splitting of the adjoint algebra

Here the pointwise adjoint algebra consists of endomorphisms $R$ admitting a common adjoint $S$ for every individual form $B$, so $B(Ru,v)=B(u,Sv)$. This concerns the forms alone, regardless of the auxiliary arrows used to force the comparison maps. The common radical is zero, and alternating symmetry interchanges the two endomorphisms in the adjoint relation.

For the family of Section 7 this algebra is exactly $k\oplus k$ acting by separate scalars on $X$ and $Z\oplus T$, with adjoint interchanging them. We prove this over the algebraic closure, which suffices since the equations in $R,S$ are linear. Both maps preserve $T$, the common radical of the first two forms, and $Z$, the common radical of the last $r$ families. Modulo $T$ the radical of the pencil member with coefficients $(-\lambda,1)$ is
$$
             (v,\lambda v,\ldots,\lambda^{m-1}v)\quad(v\in V)
$$
in $X$, with zero $Z$ component. Indeed the consecutive-difference map is onto. These subspaces span $X$ by Vandermonde interpolation. Consequently the $Z$ component of $R|_X$ vanishes. The first $X$ component on the displayed vector is $A(\lambda)v$ for a matrix polynomial of degree at most $m-1$. Its last component must be $\lambda^{m-1}A(\lambda)v$, also of degree at most $m-1$. Hence $A$ is constant and the $X$ block is $I_m\otimes A$. The same holds for $S$ with a matrix $A'$.

Pair an $X$ input supported at a single position with an arbitrary $T$ input in each last family. Varying $\alpha$ gives
$$
                       t_{i\ell} A v=(S|_T t)_{i\ell}v .
$$
Thus $A=cI$ and $S|_T=cI$. Interchanging the two maps gives $A'=dI$ and $R|_T=dI$. The first form now forces $S|_Z=cI$ and $R|_Z=dI$. Finally let $C,D$ be the remaining components from $X$ to $T$ of $R,S$. For inputs $v,w$ supported at positions $i,j$ respectively, the last families give
$$
                  (C e_i v)_{j\ell}\,w=-(D e_j w)_{i\ell}\,v
$$
where $e_i$ denotes the inclusion at position $i$. Taking independent $v,w$ kills both components since $n\ge2$. Conversely these block scalars always work.

Add the single fixed alternating form $t_{0,1}t'_{1,1}-t_{1,1}t'_{0,1}$. It is independent and forces $c=d$, so the new adjoint algebra is scalar after any field extension. Every comparison still has exactly the same lift, since $T$ is pinned. At sizes $a<m$ the kernel inside $X\otimes k^a$ survives the new form and has dimension at least $a(n-ra)>0$. At size $m$ use zero for the extra coefficient. This proves the additional assertion of Theorem 3. The exact corank formula in Section 7 is asserted only before the extra form is added.

For a simpler special case without control of the label count, take all alternating forms on an odd-dimensional space of dimension at least three, with labels given by its exterior square. Every comparison has a unique induced label map. Every scalar combination is singular, and the maximum scalar rank is one less than the dimension by the alternating normal form. A three-dimensional summand admits an invertible size-two substitution. Indeed for the block matrix with upper blocks $I,E_{12},E_{21}$ in positions $12,13,23$, elimination leaves the invertible commutator of $E_{12},E_{21}$. Use ordinary symplectic blocks tensored with $I_2$ on the even complement. The consecutive-pair construction gives control of the first nonsingular size even when it grows.

These observations explain why simply preserving noncommutative rank while freeing all labels in the three-form encoding does not yield a reduction of special-linear TI to special orthogonal TI. For a bounded number of labels one can enumerate their maps over the fixed field and pin each choice. The upper-endpoint constructions instead allow a growing label action that already carries the original comparison.

## 9. The upper endpoint with a full inverse algebra

We can identify exactly which parameter from [the odd symmetric substitution test](circuits.md) grows in this construction. In fact the special-linear endpoint persists with inverse algebra the entire matrix algebra, absolute scalar pointwise adjoints, all scalar combinations singular, and regular symmetric substitutions of sizes two and three.

First use the version without either extra form and write $Q=Z\oplus T$. Work over the algebraic closure. Let $\mathcal D$ denote the rectangular blocks from $X$ to $Q^*$. We claim
$$
              \dim\langle\mathcal D U\rangle>\dim U
                    \qquad (0<U<X).
$$
For $U\subset k^m\otimes V$ let $H\subset k^m$ be its position support, the span of all contractions by covectors of $V$. The last families give exactly $r$ copies of $H$ in $T^*$. If $H$ is proper, choose $\lambda$ such that $(1,\lambda,\ldots,\lambda^{m-1})$ is outside $H$. The corresponding consecutive-difference pencil is injective on $U$ into $Z^*$, and the $T^*$ contribution is nonzero. If $H$ is full, the contribution in $T^*$ has dimension $n$. Each consecutive-difference pencil has kernel of dimension $n$. Equality or worse in the claim would require $U$ to contain the entire kernel for every $\lambda$, forcing $U=X$. This proves the claim. The transpose family also expands every proper nonzero subspace strictly, by taking annihilators. Indeed if a space $L\subset Q$ fails expansion, the annihilator in $X$ of its collective image has dimension at least $\dim Q-\dim L$ and is mapped into the annihilator of $L$. It cannot be all of $X$ since the family spans $Q^*$ on $X$.

Choose the invertible symmetric substitution of size $m$. On $W=Y\oplus Y^*$ the inverse algebra of [Section 1](circuits.md) preserves
$$
                         W_1=X\oplus Q^*,\qquad W_2=Q\oplus X^* .
$$
Indeed the original arrows are off-diagonal in the two halves of $Y$ and their amplified inverse has the reverse blocks. Each module is simple. In any submodule the two parts cut out by the projections to $Y,Y^*$ must have equal dimension, since the amplification and its inverse identify $m$ copies of them. The strict expansion just proved excludes a proper nonzero submodule. The two simples are inequivalent, since the first two arrows have common kernel zero on $X$ and common kernel $T$ on $Q$. Thus the algebra over the algebraic closure is the product of the two full endomorphism algebras by the semisimple matrix description and faithfulness. Equality descends by dimension. In the notation there, both types have $d_i=mn$ and $m_i=1$, giving $u=mn$. Adding the single form on $T$ from Section 8 leaves $W_1$ invariant and preserves these two composition factors, since that form acts from $W_2$ into $W_1$ and we can keep the same inverse.

For the full algebra take $r\ge3$ and pad the original vertex by fixed lines before choosing $n=mr$. Use at least one new line, with both the original summand and the new lines marked and with fixed bases on the latter. Let $\epsilon$ be the projection to one such line. In addition to the form on $T$ add the single alternating form
$$
       \epsilon(x_0)\epsilon(x'_1)-\epsilon(x_1)\epsilon(x'_0).
$$
This is independent of the previous forms and is automatically preserved. It acts from $W_1$ into $W_2$. The two new arrows are nonzero in opposite directions. Multiplication on the left and right by the two full endomorphism algebras now generates both full off-diagonal blocks, proving that the inverse algebra is $\operatorname{End}(W)$. The pointwise adjoints remain scalar. There is just one orthogonal type for the inverse algebra with $d=\dim Y=2mn$ and multiplicity one.

Each new form increases amplified rank by at most $2a$. At size $a<m$ the original corank is at least $2a(n-ra)\ge 2ar>4a$. Thus neither extra form nor their combination can give a regular matrix below size $m$. At every size at least $m$, keeping both coefficients zero works with the symmetric substitutions of Section 7. Set $m=2$ to get the claimed endpoint with just one simple type. Alternatively keep $r=3$ and let $m$ grow to obtain only $3n+4$ labels with first nonsingular size $n/3$. Both are polynomial constructions. This argument identifies the surviving determinant on a large natural half even when there is no other factor or multiplicity to analyze.

## 10. A single special orthogonal mode suffices

The distinction between one physical tensor and a diagram can be removed for the special orthogonal problem. Merely packing tensors for ordinary comparison need not preserve the determinant.

**Theorem 4.** Over $\mathbb F_3$ the following problems are polynomial-time equivalent by many-one reductions.

1. A positive determinant on a vertex $X$ with a named nonsingular symmetric form in an arbitrary diagram of linear and bilinear arrows and pins.
2. Isomorphism of one three-tensor under $\mathrm{SO}\times\mathrm{GL}\times\mathrm{GL}$, the first metric being the identity in positive even dimension.
3. The same single-tensor problem for multiplication tensors of split basic associative unital algebras with radical cube zero. We give the tensor as a bilinear map with the first input measured. The three vector spaces can use separate bases.

The reduction to multiplication tensors preserves the tested determinant on every comparison and has an explicit common number of lifts. No search oracle is used.

### Building the algebra

Use a common scalar variable $k$ with the equation $k\times k\to k$ given by ordinary multiplication. Its comparison is forced to be one. A linear arrow $f$ is $(v,t)\mapsto t f(v)$ and a vector pin is $(s,t)\mapsto stv$. Covectors and forms use scalar output. Include the ordinary scalar actions $V\times k\to V$ so every space occurs, including the designated space. Tensors with dual legs can first be written using dual spaces and evaluation. A zero space has its unique map. We may take the two metrics on $X$ to be equal. Over the ternary field unequal determinant classes preclude any isometry, and equal classes permit changes to common coordinates with determinant one, using a reflection to correct the determinant in positive dimension.

For each bilinear equation $V\times U\to W$ create three fresh vertices $a,b,c$. Give the ordered pairs $(a,b),(b,c),(a,c)$ separate arrow spaces $V,U,W$ respectively, with separate occurrences even when variables coincide. Their only potentially nonzero product of two arrows is the given map from the first two spaces into the third. All products involving an auxiliary arrow and another arrow are zero.

For a variable $V$ with $t$ occurrences $V_1,\ldots,V_t$ add $t$ separate copies $D_j$ of $V^*$ as auxiliary arrows, except that for $X$ add only $t-1$. Use fresh disjoint pairs of vertices for these auxiliary arrows with one exception specified below. Pair $D_j$ perfectly with $V_j$ and, when present, with $V_{j+1}$ by evaluation in the given frames. Use symmetric cross terms, zero elsewhere, and in addition put the given metric on $X_1$.

For a variable different from $X$ the pairing matrix between occurrences and partners is triangular with identity diagonal. For $X$ the map from the primal copies to the dual of the auxiliary copies sends $(x_i)$ to $(x_j+x_{j+1})_{j<t}$. It is onto. Its kernel consists of the lists $(x,-x,x,\ldots)$, on which the additional metric is nonsingular. Indeed a radical vector first has its primal part in that kernel, then testing on the kernel kills the primal part and surjectivity kills the auxiliary part. For maps preserving each arrow separately, evaluation forces all occurrences of a variable to have the same map and forces the inverse transpose on each auxiliary copy. This holds also for $t=1$. The remaining metric condition is exactly isometry on $X$. The determinant from all these blocks is the determinant on $X$, since every other occurrence cancels with a dual.

To distinguish vertices add two sinks $s_1,s_2$ and a vertex $h$. Place one of the auxiliary scalar arrows, which exists since the scalar multiplication equation was included, on $h\to s_1$ instead of giving it a fresh pair of vertices. Its dimension is one. Call all vertices except $h,s_1,s_2$ ordinary. Include one extra ordinary vertex without initial arrows if needed to make the sum of the number of vertices and the total arrow dimension even. The following padding adds even dimension.

For each ordinary vertex $i$ add two auxiliary arrow spaces of equal dimension $P_i$ on $i\to s_1$ and $i\to s_2$. Pair them perfectly with one another and use zero on each separately. Choose $P_i$ so that total outgoing dimensions at ordinary vertices are distinct and greater than one. For example, number them starting at one and use $P_i=i(1+L)$ for $L$ the total initial arrow dimension. Incoming dimensions at the two sinks differ by one, while $h$ alone has outgoing dimension one. Every ordered pair carries at most one arrow space. All sizes are polynomial.

Let $J$ be the direct sum of the arrow spaces. Take
$$
                        A=E\oplus J,\qquad E=\bigoplus_i k e_i
$$
with pairwise orthogonal idempotents $e_i$, unit $\sum_i e_i$, and $e_iJe_j$ the indicated arrow space from $i$ to $j$. Use the products specified above. Matching endpoints give associativity with the idempotents. All triple products in $J$ vanish since outputs annihilate $J$ on both sides. Thus $A$ is associative and $J$ is its radical by nilpotence and the split semisimple quotient.

Make $E$ perpendicular to $J$. On the primitive coordinates choose a star with leaf diagonal entries one, leaf-to-leaf off-diagonal entries zero, and every center-to-leaf entry one. The central diagonal is the number of leaves plus a nonzero scalar $\xi$. The Schur complement at the center is $\xi$. Choose $\xi$ so the entire first metric has square determinant. The same choice works on both sides. By [orthogonal classification](counting.md) and a reflection as necessary, change to identity coordinates on the first mode by determinant-one basis changes. The even dimension was arranged above. Output the single multiplication arrow $A\times A\to A$. One can use the same new basis on all three spaces. When passing to an ordinary tensor, inverse transpose on the first mode equals the original orthogonal map in these coordinates.

### All isotopies and their signs

Use unprimed and primed algebras for the two inputs, and write the comparison in the original coordinates as
$$
                            T(xy)=R(x)S(y).
$$
Setting $a=R(1)$ and $b=S(1)$ gives $T(x)=R(x)b=aS(x)$. Since the maps are invertible, left and right multiplication by $a$ and $b$ respectively are bijective, so both elements are units. Then
$$
            R(x)=a\phi(x),\qquad S(x)=\phi(x)b,\qquad
            T(x)=a\phi(x)b
$$
where $\phi(x)=a^{-1}T(x)b^{-1}$ is a unital algebra isomorphism by the comparison equation. Conversely all such choices are isotopies.

Both $\phi$ and $R$ send the radical to the radical. On the quotient $\phi$ permutes the primitive idempotents. The outgoing and incoming dimensions used to distinguish them are intrinsic. An idempotent lift of a quotient idempotent acts by left multiplication on $J/J^2$ and $J^2$. The two ranks sum to its rank on $J$ by the splitting into image and kernel, and depend only on the quotient class since $J^3=0$. Their sum is the outgoing dimension. Right multiplication gives the incoming dimension. Thus the permutation is the prescribed identity.

Now $R$ is an isometry on the first mode. It preserves the perpendicular complement $E$ of the radical, so its diagonal quotient action is already its actual action on $E$. Write $R(e_i)=\alpha_i e_i'$. The star metric forces $\alpha_i\alpha_j=1$ on every edge. Over $k$ all these scalars are one common $\alpha=\pm1$. Consequently $a=\alpha 1$ and $\phi$ fixes the matched idempotents exactly. Thus $\phi$ preserves each individual arrow space and is itself an isometry.

The metric equations and triangle products give precisely a comparison of the input diagram. On the final padding they give one free general linear map per pair and its forced inverse transpose. On $E$ the map $\phi$ contributes determinant one. Since the total dimension is even,
$$
                          \det R=\det\phi=\det g_X .
$$
Conversely every input comparison extends by the indicated dual maps and any permitted padding maps. The triangle products make it an algebra isomorphism and the metric is preserved. Then $\alpha=\pm1$ and $b$ an arbitrary target unit give all lifts. For each input comparison the exact number is
$$
             2\, |(A_{\rm target})^\times|
                    \prod_i |\mathrm{GL}_{P_i}(3)|,\qquad
             |(A_{\rm target})^\times|=2^{\dim E}3^{\dim J}.
$$
The last equality follows by lifting units modulo the nilpotent radical. This factor counts all three maps of the actual tensor. If the initial metric classes disagree one can instead return a fixed rejection using the split two-dimensional product and the dual numbers. Both have split semisimple quotient and radical cube zero, and an isotopy would give an impossible algebra isomorphism.

For the other direction simply name the tensor and its first metric in the diagram. If an initial identity metric or even dimension was not assumed, the same construction supplies both. This proves Theorem 4. $\square$

In particular the three named alternating forms of full noncommutative rank and the restricted single multiplication tensor have the same decision power under polynomial-time Turing reductions. The single tensor still has a special orthogonal constraint. Removing that constraint or encoding an arbitrary special-linear test in it would require a further argument.

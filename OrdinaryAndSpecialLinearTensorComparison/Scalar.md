# Encoding two comparisons in one alternating form pair

Write $G$ for ordinary equivalence of three-tensors under three independent invertible changes of basis, and $S$ for the version with determinant one in each slot. We work with trilinear forms by substitution and positive dimensions. All equivalences below hold simultaneously over every extension of the ground field.

**Theorem 1.** For two arbitrary ordinary comparison instances with bits $x,y$, there is a pair of concise alternating trilinear forms whose comparison bits are

$$
(G,S)=(x,x\wedge y).
$$

The same second bit is obtained by requiring a single determinant-one substitution in all three slots. The centroid and all pair adjoint spaces are scalar, even geometrically. If the first comparison is an identity, the output pair is simply **one form and a scalar multiple of itself**, with an explicit ordinary equivalence for either answer to the second comparison.

In characteristic different from two the scalar is $-1$. In characteristic two use a supplied element $\zeta$ of any finite odd order $r>1$, with that order supplied. In particular this applies to every fixed finite field other than $\mathbb F_2$, where $G=S$ identically. The construction has linear side growth at fixed $r$, uses just entries and constants, and has polynomial size in the original size and $r$. It is uniform in odd characteristic. For varying even fields the latter bound need not be polynomial in the bit length of the field description.

**Theorem 2.** For each bounded $r$, the reverse reduction $S\le_m^p G$ holds on the resulting family even after arbitrary **independent** changes of basis in the six input slots, with no labels, decompositions, or input comparisons supplied. The question concerns determinant one in the bases actually presented. On alternating inputs the same reduction method works for single-map determinant-one comparison. Each reduction gives one ordinary TI decision over the same field. In fact the method works on a broader domain identified below by linear algebra and a Pfaffian polynomial.

Together these give an ordinary-TI-complete restriction of special-linear comparison inside supplied ordinary equivalences. They do not prove the unrestricted reverse reduction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). Compare the earlier [alternating construction over the ternary field](../AlternatingTensorOrientation/Proof.md), [symbolic Pfaffian test](../OneSignTensorComparison/SymbolicPencils.md) and [symmetric linear-size reduction](../TensorIsomorphismAndFieldSpectra/Symmetric.md).

## The construction

Use $\zeta=-1$ and $r=2$ in odd or zero characteristic. For the two input comparisons use the symmetric linear-size reduction just cited to obtain $X_0,X_1$ and $Y_0,Y_1$, all nonzero concise tensors on three ordered spaces of the same dimension $n$. Before applying that reduction, zero-pad to a common side. This preserves and reflects ordinary equivalence within a matching format by taking the quotients by the three kernels. A format mismatch can be replaced by zero versus a nonzero tensor. This preprocessing only needs the ordinary equivalence assertion of that reduction.

We give a construction $F_b$ for $b=0,1$. The output comparison asks whether $F_1$ can be pulled back to $\zeta F_0$. Its label set has the following members.

* Three individual labels for the three spaces of $X_b$.
* Three lists $A_i,B_i,C_i$ indexed by $i\in\mathbb Z/r$. Put $Y_0$ at index zero and $Y_1$ at every other index on **both** sides.
* Individual labels $f_1,\ldots,f_g,d$, where $g=3$ for $r=2$ and $g=4$ for odd $r$.

Each of the first two kinds of labels $j$ carries its own space $U_j$ of dimension $n$. On the last kind take $U_j=0$. Write $L$ for the number of labels. Let

$$
V=\langle a_j:j\text{ a label}\rangle\oplus W,\quad
W=\bigoplus_j W_j,\quad W_j=U_j\oplus U_j^*\oplus D_j,
\qquad \dim W_j=2h_j .
$$

Use a symplectic form $\omega_j$ on $W_j$ given by the alternating evaluation pairing and a standard symplectic summand on $D_j$. Extend it by zero on the other blocks. An alternating trilinear form is specified by the following rules and alternation, with no division by factorials.

1. On $W$, place the indicated input tensors on their ordered triples of $U$ spaces. Put zero on every other pattern, apart from permutations of those triples.
2. Put $F_b(a_j,v,w)=\omega_j(v,w)$ for $v,w\in W$. Put zero on two labels and one vector of $W$.
3. On the labels use the following ordered triples with value one, except for the indicated weights. All unlisted triples vanish up to alternation.

Partition the labels into types $t$ and $u$. Only $d$ and the $C_i$ have type $u$. The triples are

$$
\begin{array}{ll}
(f_i,f_j,d)&1\le i<j\le g,\\
(v,f_1,d)&v\text{ a space label of type }t,\\
(C_i,f_1,f_2)& i\in\mathbb Z/r,\\
(A_i,f_2,f_3)& i\in\mathbb Z/r,\quad\text{value }\zeta^i .
\end{array}
$$

Here a space label has $U_j\ne0$. In particular the nonzero triples on the labels connect the whole label set.

Choose equal $h_j$ within each of the three cyclic lists, with distinct values for different lists and all individual labels. Take them close enough to one another and large enough that

$$
2h_{\min}>\sum_j\dim U_j+2L,\qquad
4h_{\min}-2n>2h_{\max}.
$$

Write $N=\dim V$ and set

$$
E=\sum_{j\text{ of type }t}h_j+\#\{j\text{ of type }u\},
\qquad
\alpha=\begin{cases}1&r=2,\\0&r\text{ odd}.\end{cases}
$$

Require $E+\alpha\equiv0\pmod r$, $\gcd(N,r)=1$ and $N$ nonzero in the field. To see feasibility, give the distinct sizes disjoint intervals for $h_j$ of length $2r+2$ above one common large offset. Use $h_{f_1}$ for the first congruence. For odd $r$ use $h_d$ to make $N=L+2\sum h_j$ congruent to one modulo $r$. Here $N$ is odd by the choice of $g$ and the characteristic is two. For $r=2$ the number $N$ is also odd, and two consecutive choices for $h_d$ suffice to avoid divisibility by the odd characteristic. An offset ten times the sum of the total interval lengths, $\sum\dim U_j$, and $L$ suffices for the rank bounds.

## Intrinsic spaces and the scalar condition

Each $F=F_b$ is concise. In a zero contraction the restriction to $W_j^2$ kills the coefficient of $a_j$, and then testing against $a_j,W_j$ kills the component in $W_j$.

Suppose $F(Px,y,z)=F(x,Py,z)$. By alternation $P$ can be moved to any slot. For $x\in W_i$ and $j\ne i$, the identity $F(Px,a_j,W_j)=F(x,a_j,PW_j)=0$ puts $Px$ in $W_i$ plus the label span. Testing against two elements of $W_j$ and moving $P$ to one of them then kills the $a_j$ coordinate of $Px$. On $W_i^3$ the remaining possible $a_i$ coordinate is a functional $\ell$ with $\ell(x)\omega_i(y,z)=\ell(y)\omega_i(x,z)$. A nonzero $\ell$ would give a nonzero vector of its kernel in the radical of $\omega_i$. Hence $P$ preserves $W_i$.

Testing $F(Pa_i,a_j,W_j)$ now kills the $W_j$ part of $Pa_i$ for every $j$. Testing $F(Pa_i,W_j,W_j)$ shows that $Pa_i$ is a multiple of $a_i$ and $P$ acts by that same scalar on $W_i$. The connected triples force a common scalar. A pair adjoint satisfying $F(Px,y,z)=F(x,Qy,z)$ has $P=Q$ by moving the two operators in turn to the third slot using alternation and applying conciseness. Thus the pair adjoints and the centroid are scalar. In particular direct-sum projections are trivial.

If an independent substitution $(B,C,D)$ gives another alternating form, swapping two of its arguments shows that $BC^{-1}$ satisfies the movable-operator identity, and likewise for the other pairs. The three maps are therefore proportional. We may analyze a single $h$ with

$$
F_1(hx,hy,hz)=\lambda F_0(x,y,z),\qquad \lambda\ne0 .
$$

## Recovering the permutation and the multiplier

The vectors of contraction rank at most $\sum_j \dim U_j+2L$ are exactly $W$. Indeed on $W$ the restriction of such a contraction by a vector of $W$ factors through the $U$ spaces, whereas a nonzero label coefficient gives full rank on its own block. For a class in $V/W$ take the least rank on $W\times W$ among contractions by its representatives. On a single axis this is $2h_j$. With at least two nonzero coordinates, restrict to the corresponding two blocks. The diagonal blocks have full rank and each off-diagonal block has rank at most $n$. The result exceeds $2h_{\max}$. Thus $h$ permutes the label lines modulo $W$ by a permutation $\pi$ preserving sizes. Write

$$
ha_j=c_j a_{\pi j}+w_j,\qquad w_j\in W,\qquad h|_W=Q.
$$

The radical of $F|_{W^3}$ is $R=\bigoplus_j(U_j^*\oplus D_j)$ by conciseness of the input tensors. The subspace $J=\{w\in R:F(w,R,V)=0\}$ is $\bigoplus_j U_j^*$. Pairing $J$ with $W/R$ by the $j$-th label gives precisely evaluation of the $j$-th dual space against $U_j$. Intersecting left or right kernels of the other labels shows that $Q$ permutes the individual duals and the individual quotient spaces according to $\pi$. The nonzero triples in the quotient force a common permutation of the indices in the three cyclic lists. The three individual spaces of $X_b$ are fixed by type. We get an ordinary equivalence of the $X$ pair, as well as ordinary matches for all the corresponding $Y$ blocks, since any scalar multiplier can be absorbed in one slot of each triple.

We check the possible off-diagonal terms explicitly.

* For $i\ne j$, test $F_1(ha_i,ha_j,Qx)=0$ on $x\in U_i^*$. This kills the $U_{\pi i}$ component of $w_j$. Thus modulo $R$ each $w_j$ is supported only in its own image block.
* For $x,y\in W$,
  $c_j\omega_{\pi j}(Qx,Qy)+F_1(w_j,Qx,Qy)=\lambda\omega_j(x,y)$.
  If $x\in W_j$, the second term vanishes by the quotient supports. Consequently the projection of $QW_j$ to $W_{\pi j}$ is bijective, and every other block projects to zero there by nonsingularity. Thus $Q$ permutes whole blocks. Testing on the other two spaces of the input triple now gives $w_j\in R$ by conciseness. For labels with no input space this already holds.
* Returning to the two-label test with $x\in W_i$ gives $w_j\in W_{\pi j}$. Thus on three distinct labels no shift contributes. Also $Q$ has symplectic multiplier $\lambda/c_j$ from block $j$ to block $\pi j$.

The first family of label triples forces all $c_{f_i}$ to have one value $t$. Put $u=c_d$. Then $\lambda=t^2u$. The second and third families make every coefficient equal to its type value $t$ or $u$. From the final weighted triples,

$$
\zeta^{\pi(i)}t^3=\lambda\zeta^i .
$$

Thus the common index permutation is translation by some $k$ modulo $r$, with $u=t\zeta^k$ and $\lambda=t^3\zeta^k$. A nonzero translation requires $y=1$ since it moves the block at zero to a different type of input.

Conversely when $x=1$ and either $k=0$ or $y=1$, take the prescribed label maps and choose ordinary input matches with common multiplier $\lambda$, scaling one map per triple. On each dual use the inverse transpose times $\lambda/c_j$, and on each $D_j$ scale one side of every hyperbolic pair by $\lambda/c_j$. The resulting block map with no shifts has exactly the desired multiplier.

## Reading the two answers

A symplectic similitude of multiplier $\mu$ on dimension $2h$ has determinant $\mu^h$ by Pfaffian congruence. Permuting even-dimensional blocks contributes no sign. On labels the translation sign is $\zeta^{\alpha k}$ since three cyclic lists move. Thus

$$
\det h
=\zeta^{\alpha k}\prod_j c_j(\lambda/c_j)^{h_j}
=t^N\zeta^{k(E+\alpha)}=t^N .
$$

For any triple proportional to $h$ pulling $F_1$ back to $\zeta F_0$, the product of its three determinants is

$$
(\det h)^3(\zeta/\lambda)^N=\zeta^{(1-k)N}.
$$

Hence independent determinant-one equivalence forces $k=1$ modulo $r$. Conversely $k=1,t=1$ supplies a single determinant-one substitution if $x=y=1$. For ordinary equivalence take $k=0,t=1$ when $x=1$ and scale just one slot by $\zeta$. This proves Theorem 1. For an identity first comparison the construction has $F_1=F_0$. In odd characteristic even a simultaneous ordinary substitution is supplied in this case, namely $-I$.

## Recovering a large subspace without labels

For any alternating trilinear form $F$ of dimension $N$ invertible in the field, solve the linear equations

$$
F(Px,y,z)+F(x,Py,z)+F(x,y,Pz)=\beta F(x,y,z)
$$

for all pairs $(P,\beta)$. Define

$$
W(F)=\sum_{(P,\beta)}\operatorname{im}
  \left(P-\frac{\operatorname{tr}P}{N}I\right).
$$

This is intrinsic under isometries and similitudes. We show that for the constructed family it is exactly $W$.

First $P$ preserves $W$. For each $z\in W$ and label $j$, take $x,y\in D_j$ with $\omega_j(x,y)=1$ and both perpendicular to $z$. Such a pair exists by the large dimension of $D_j$. The equation with these arguments kills the $a_j$ coefficient of $Pz$. Testing on $a_i,D_j,D_j$ with $i\ne j$ likewise shows that $P$ induces a diagonal map on $V/W$.

Write $b_j$ for the induced diagonal entries. On any nonzero label triple their sum is $\beta$. As before, all $f_i$ share a value $b$, with $2b+b_d=\beta$. The triples of weight $\zeta^i$ now give $3b=\beta$ since the $A_i$ have value $b$. Thus all entries equal $b$, also in characteristic three. On $W_j$ the diagonal block $P_{jj}$ satisfies

$$
\omega_j(P_{jj}x,y)+\omega_j(x,P_{jj}y)=2b\,\omega_j(x,y)
$$

by inserting $a_j,x,y$. The contribution from the $W$ part of $Pa_j$ is zero on two copies of $W_j$. Summing over a symplectic basis of pairs gives trace $2h_j b$ without division by two. Therefore $\operatorname{tr}P=Nb$ and $W(F)\subseteq W$.

Conversely on any input triple assign scalars $1,-1,0$ to its three spaces in any order, opposite scalars on their duals and zero elsewhere. This solves the equations with trace and $\beta$ zero. On each hyperbolic pair of $D_j$ one may likewise assign $1,-1$ and zero elsewhere. Their images span $W$, proving equality.

## A Pfaffian test for the reverse direction

Here is a sufficient domain for Theorem 2. Assume equal dimensions with $N$ nonzero in the field. Assume that the movable operators of each alternating form are scalar, that the computed spaces $W(F)$ have common even dimension $2s$ and bounded codimension $l$, and that

$$
v\longmapsto \operatorname{Pf}\big(F(v,-,-)|_{W(F)\times W(F)}\big)
$$

is a nonzero **formal** polynomial factoring through $E_F=V/W(F)$. This last property is a promise. It holds for the construction. Indeed in the displayed bases the Pfaffian is a nonzero constant times $\prod_j z_j^{h_j}$ for label coordinates $z_j$. Terms from the original tensors only pair two primal coordinates. None can contribute to a Pfaffian matching since every dual coordinate needs a primal partner in its own block. This proof also works in characteristic two.

Choose a basis of $W(F)$ followed by lifts of a basis of $E_F$ with combined determinant one relative to the input basis. Denote the resulting degree-$s$ polynomial on $E_F$ by $P_F$. For $F_1(hx,hy,hz)=\lambda F_0(x,y,z)$ and induced quotient map $B$, Pfaffian congruence gives

$$
\det(h|_{W(F_0)})\,P_{F_1}(Bv)=\lambda^s P_{F_0}(v).
$$

The restricted determinant is between the chosen bases. Hence $\det h=1$ is equivalent to

$$
P_{F_1}(Bv)=\lambda^s(\det B)\,P_{F_0}(v). \tag{1}
$$

For simultaneous determinant-one comparison require $\lambda=1$. For independent special-linear comparison require $\lambda^N=1$ and $\det h=1$. To justify this second rule, write the maps as $h,ah,bh$ using proportionality, so $a^N=b^N=1$ and $ab\lambda=1$. Hence $\lambda^N=1$. Conversely use $h,h,\lambda^{-1}h$.

All these constraints have a polynomial-size encoding by named spaces and multilinear maps. Use $V,W(F),E_F$ with the inclusion and quotient, and let the form take values in a line with map $\lambda$. Fix the line or fix its $N$-th tensor power by a nonzero vector as required. In (1) regard $P_F$ as a tensor in the symmetric power of $E_F^*$ with values in the $s$-th power of that line tensored with $\bigwedge^l E_F$. Mark the successive multiplication maps on the symmetric powers and exterior powers. Products span, so the induced actions are forced, in every characteristic. Dual actions are imposed by evaluation. This uses the symmetric algebra of the dual, with no need to divide by factorials. The number of monomials up to degree $s$ in boundedly many variables is polynomial. Tensor products and lines can be built by successive bilinear arrows. A single ordinary TI comparison now follows from [the named-system construction, Theorem 1(2) with zero weights](../DeterminantCharacterReductions/Markers-v2.md).

For clarity, the Pfaffian coefficients can be found without assumptions on field size. Use the chosen linear section and alternating elimination over the rational function field in $l$ variables. Pivot on a nonzero off-diagonal entry, reorder that pair first with its sign, multiply the running Pfaffian by the pivot and pass to the alternating Schur complement. A remaining entry after eliminating an even set is, up to ordering, the Pfaffian on that set plus the two remaining indices divided by the Pfaffian on the eliminated set. This follows by the same block elimination applied just to this minor. Thus reduced numerator and denominator degrees stay at most $s$, and the running product is a principal Pfaffian up to sign. Alternatively keep its polynomial value $D$ and store $D$ times each remaining entry. The next scaled entries are the usual two-by-two pivot numerators in the scaled entries divided exactly by $D$, by the minor identity. All arithmetic then has polynomial cost at bounded $l$ using ordinary polynomial division. This proves Theorem 2 in field operations and in the ordinary bit model over explicitly presented finite fields.

## Independent changes of basis

Here is the additional step needed if even the alternating presentation is lost. On either side write the tensor as $T(x,y,z)=F(Ax,Dy,Ez)$ for unknown invertible maps and a form as in the Pfaffian test. Solve the two separate linear systems in $B,C$

$$
T(x,Bx,z)=0,\qquad T(x,y,Cx)=0.
$$

Equate formal coefficients, including squares. The first solution space is the line through $D^{-1}A$. Indeed, putting $M=DBA^{-1}$, polarization gives $F(u,Mv,w)=F(Mu,v,w)$. Hence $M$ is scalar, and all scalars work. The other solution space is the line through $E^{-1}A$ for the same reason. Choose any nonzero solution on each line. Then

$$
\widetilde F(x,y,z)=T(x,By,Cz)
$$

is alternating. It differs from the hidden form by simultaneous substitution and a nonzero multiplier. The hypotheses on the intrinsic subspace and Pfaffian persist.

Suppose the desired comparison is $T_1(gx,hy,jz)=T_0(x,y,z)$. On the two recovered forms the three maps become $g,B_1^{-1}h B_0,C_1^{-1}j C_0$. Requiring that the original three determinants be one therefore prescribes determinants $1,d_2,d_3$ with

$$
d_2=\det B_0/\det B_1,\qquad d_3=\det C_0/\det C_1.
$$

Use (1) to impose $\det g=1$ on a similitude of multiplier $\lambda$ for the recovered forms. By proportionality the remaining constraints are precisely

$$
a^N=d_2,\qquad b^N=d_3,\qquad ab\lambda=1,
$$

where the recovered maps are $g,ag,bg$. Conversely these maps translate back to a solution by the displayed changes of coordinates. Use two extra lines with actions $a,b$, pin vectors with coordinates $1$ on the source and $d_2,d_3$ respectively on the target of their $N$-th powers, and pin the product of the two lines with the multiplier line. Thus no root extraction is required. Throughout, a zeroth tensor power is the fixed unit line and any zero spaces and vacuous arrows may be omitted.

## Relative field spectra

Over any finite base field of odd characteristic, fix two finite unions of sets of multiples $B\subseteq A$. By [the extension-degree construction](../TensorIsomorphismAndFieldSpectra/Spectra.md), choose ordinary comparison instances with these respective success sets, using $A$ for the first and $B$ for the second. Theorem 1 gives a **single pair** of alternating forms with ordinary success set $A$ and special-linear success set $B$. Conversely these are all possibilities by the extension-degree theorem and subgroup inclusion. The same holds over finite bases of characteristic two with more than two elements, taking a nonidentity scalar and its order. In particular every such special-linear spectrum is possible inside an ordinary comparison that is positive over the base field itself, using just a scalar multiple. The characterization extends from finite extensions to arbitrary extensions by testing their finite subfields.

The remaining base $\mathbb F_2$ has an exact answer too. Only **equal** success sets occur, and every such equal pair occurs. In fact, for any tensors over $\mathbb F_q$ and any extension, take an ordinary transporter $g$ and raise its entries to the $q$-th power to obtain another transporter $g^{[q]}$. Then $a=g^{-1}g^{[q]}$ stabilizes the source and has determinant tuple $(\det g)^{q-1}$, with powers taken coordinatewise. Thus the obstruction in the determinant quotient has order dividing $q-1$. At $q=2$ the transporter $ga^{-1}$ has every determinant one. This uses no surjectivity of extension-field Frobenius. The same proof works for simultaneous maps. Realizability of the equal pairs follows again from the extension-degree construction.

Over the [ordered field with undecidable ordinary three-cubes](../TensorIsomorphismAndFieldSpectra/Zero.md), applying Theorem 1 to that fixed-format family with identity first comparison gives computably enumerable completeness even for deciding whether a single alternating form is special-linearly equivalent to its negative, at a fixed larger dimension. An ordinary map is known in advance. Theorem 2 explains why this striking difference on the very same pairs does not imply a separation under reductions allowed to change the pair.

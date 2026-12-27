# Permutation parity on centrally indecomposable groups of exponent three

Over $k=\mathbb F_3$ write a three-tensor as a bilinear map $T:U\times V\to W$ by dualizing two modes. A transporter satisfies $T'(fu,gv)=hT(u,v)$. Dualizing does not change determinant signs.

**Theorem.** For every nonzero linear character of the three determinant bits there is a compact special group of class two and exponent three attached to each concise tensor, of log-order linear in the sum of the input dimensions. Its commutator has only scalar self-adjoint endomorphisms, so the group is centrally indecomposable. Every group isomorphism induces a tensor transporter and every transporter lifts, with an explicit common multiplicity. The parity of each lift as a permutation of the entire element set is exactly the prescribed character.

Consequently unrestricted ternary special-linear tensor isomorphism reduces to at most seven nonadaptive even-isomorphism tests on these groups. This leaves the reduction from even to ordinary isomorphism open. Compact means a bilinear commutator table with elements ordered by coordinates, not a Cayley table. No marked subgroups are supplied.

## Construction

Permute modes so the character is $(\det f)^a(\det g)^b\det h$ for bits $a,b$. Suppose $T$ is nonzero and concise, meaning zero left and right radicals and output spanned by products. Give side $U$ exactly $1+a$ arms and side $V$ exactly $1+b$ arms. Write $D_i$ for the side of arm $i$, and $d_i=\dim D_i$. Each arm has a space $X_i$ of dimension $s_i$, using successively $3,5,9,19$ in fixed order. These have distinct subset sums. Choose $Y_i$ of the least dimension $y_i>36+\dim W$ satisfying $y_i\equiv1+d_i\pmod2$. Put
$$
S=U\oplus V\oplus\bigoplus_i Y_i,\qquad
E=S\oplus\bigoplus_i X_i,\qquad
Z=W\oplus\bigoplus_i ((D_i\oplus Y_i)\otimes X_i).
$$
Each arm uses the original copy of its side. Set $A_i=D_i\oplus Y_i$ and denote the coordinate projection from $S$ by $p_i$. Define an alternating map $\beta:E\times E\to Z$ on $U\times V$ by $T$, on $S\times X_i$ by $(s,x)\mapsto p_i(s)\otimes x$, and elsewhere by zero and skew symmetry. Its values span $Z$ and the arm projections jointly see every coordinate, so its radical is zero. Use the group law
$$
(e,z)(e',z')=(e+e',z+z'+\tfrac12\beta(e,e')).
$$
Bilinearity gives associativity, the commutator is $\beta$, and cubing gives the identity. Thus center and derived group coincide with $Z$, also the Frattini subgroup by the Frattini formula. The dimension bound follows from the bounded sum of the $s_i$.

## Recovering every isomorphism

An isomorphism induces invertible maps $F,H$ on $E,Z$ preserving the commutator. Each such pair lifts by the coordinate maps with any additional linear term $E\to Z$ in the central coordinate. The group law shows that these are all lifts.

The rank of $\beta(e,-)$ for $e\in S$ is at most $\dim W+36$. A nonzero $X_i$ component gives rank at least $y_i$ by restriction to $Y_i$. This recovers $S$ intrinsically. Its restricted radical is $R=\bigoplus_i Y_i$ by conciseness. For $r\in R$ the full rank is the sum of $s_i$ over its nonzero coordinates. Thus each $Y_i$ is intrinsic. In $E/S$ the annihilator of $Y_i$ omits precisely the $i$th space $X_i$. Intersecting these annihilators for all other arms recovers $X_i$ modulo $S$.

The span of $\beta(S,S)$ is $W$. Modulo $W$, pairing $S$ with the recovered $X_i$ has kernel $\ker p_i$ on $S$, independently of lifts. In $S/R$ the image of this kernel is exactly the opposite side. Hence $F$ induces maps $f,g$ on the ordered sides and $H$ restricts to $h$ on $W$, giving a tensor transporter. On $S$, the only remaining freedom is invertible maps $B_i$ on $Y_i$ and shifts $D_i\to Y_i$, since preservation of $\ker p_i$ excludes shifts from the opposite side.

Write $F(x)=C_ix+L_ix$ on $X_i$, with $C_i$ invertible on $X_i$ and $L_i:X_i\to S$. Pairing two elements of the same $X_i$ gives
$$
p_i L_i x\otimes C_i x'=p_i L_i x'\otimes C_i x .
$$
Independent $x,x'$ force $p_iL_i=0$. Pairing distinct $X_i,X_j$ and projecting on arm $j$ gives $p_jL_i=0$. The projections have zero common kernel, so all $L_i$ vanish. Conversely all listed choices extend. On the output of arm $i$ take the induced map on $S/\ker p_i$ tensored with $C_i$. Together with $h$ these uniquely determine $H$ by surjectivity. The exact number of lifts of each transporter is
$$
3^{(\dim E)(\dim Z)+\sum_i d_i y_i}
\prod_i \bigl(|\mathrm{GL}_{y_i}(3)|\,|\mathrm{GL}_{s_i}(3)|\bigr).
$$

## Permutation parity and central indecomposability

On the coordinate set the permutation sign is $\det F\det H$. Indeed these lifts are block triangular linear maps. Elementary additions permute points by cycles of length one or three, and negating one coordinate transposes an odd number of pairs. These operations generate the general linear group.

The exponent of $\det B_i$ in the total determinant is $1+s_i$ and that of $\det C_i$ is $1+d_i+y_i$, both even. Each side map occurs once on the input and with exponent $s_i$ on each incident output. Thus the sign is exactly $(\det f)^a(\det g)^b\det h$.

Every endomorphism $P$ of $E$ satisfying $\beta(Px,y)=\beta(x,Py)$ is scalar. Project to one arm output. The radical of this projected form is invariant under $P$, so $P$ descends to $A_i\oplus X_i$ with bracket $a\otimes x'-a'\otimes x$. Pairing two independent elements of $A_i$ forces the off-diagonal map $A_i\to X_i$ to vanish by independence of the first tensor factors. Pairing two elements of $X_i$ similarly kills the other off-diagonal map. On mixed pairs the equation becomes $La\otimes x=a\otimes Mx$, forcing the same scalar on both blocks. Projections onto arms of the same side share that side, so their scalars agree. The nonzero product $T$ equates the two side scalars. As these projections jointly separate vectors, $P$ is scalar. In a central product decomposition the commuting factors give orthogonal summands modulo the center, since their intersection there lies in the radical. A projection onto a proper nonzero summand contradicts scalarity. A purely central factor cannot be needed because the derived group is the entire center.

## Unrestricted inputs

Minimal supporting subspaces in each covariant mode are intrinsic by flattening. If dimensions differ, no transporter exists. Otherwise restrict to these spaces. A mode with a nonzero complement admits a free determinant correction on that complement. In full modes retain the original ordered bases. For a nonzero tensor it suffices to test that every nonzero character supported on full modes can attain sign $+1$. Indeed the determinant bits form an affine subspace if nonempty, and any affine subspace missing zero is separated from zero by a linear functional. If no full mode exists, use both signs of any single character to test ordinary equivalence of the concise restrictions. To request the opposite sign transport the target group law along negation of one coordinate, an odd linear relabeling. Zero tensors are immediate.

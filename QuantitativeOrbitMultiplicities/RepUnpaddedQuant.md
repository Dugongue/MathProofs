# An explicit tenth-power bound for the unpadded comparison

Adopt the notation of [the unpadded multiplicity proof](../PoweringAndDeterminantMultiplicities/RepUnpadded.md). In its theorem one may take a Waring secant of order
$$
                            s=\lceil C m^{10}\rceil
$$
for an absolute $C$, uniformly in the ambient dimension, coefficient degree and partition. In particular the same order works for homogeneous matrix powering by diagonal substitution.

The proof amortizes the construction of matrix units over many specified tensor entries. All assertions below are for sufficiently large $m$. Increasing $C$ covers the remaining finite range by spanning in $r=m^2$ variables. As in the linked proof we reduce to these $r$ variables and set $S=\sum_{i\ge6}\lambda_i$.

## 1. Bookkeeping

When $S\le C_0m^{10}$, the derivative argument of Section 1 of the linked proof gives the full ambient multiplicity at order $S+\binom{m+4}{4}$. The constant $C_0$ will be fixed sufficiently large. Otherwise assume $M_{Z_p}(\lambda)>0$ and use Section 2 there. The bound $B$ on generator degrees can be taken at most $m^{60}$ for large $m$. Indeed after compressing the multiplicity spaces the dimension is $O(m^9)$, by summing $\binom{j+4}{4}^2$ up to $m$ and adding the auxiliary exterior powers. The action entries on $\mathrm{SL}_5$ have degree at most $4m$, using cofactors for the inverse. The representation is faithful because the standard module was adjoined. By [Derksen, Theorem 1.1 and Proposition 1.2](https://sites.lsa.umich.edu/hderksen/wp-content/uploads/sites/614/2018/05/A.I.a.7.pdf) the null-cone degree is at most $5(4m)^{24}$ and the generator bound is $O(m^{57})$.

Thus we have partitions $\lambda=\beta+\eta$ as there, $\beta$ of height at most five, with
$$
 M_{Z_p}(\lambda)\le D_\beta (2mBS+1)^{r^2+5}
                 \le D_\beta S^{10r^2}.
$$
Here $D_\beta$ is the full multiplicity on the first five variables. Some height $6\le h\le r$ occurs in $\eta$ at least $S/r^2$ times. Use the test space $\mathcal L$ and $U$ of Section 3 there for this $h$. This test space lies on a secant of order $O(m^7)$. Indeed the six-variable part uses $O(m^5)$ powers by spanning, the $O(r^2)$ binary monomials each use $O(m)$, and each $x_j M_j$ with $j>h$ uses at most $O(m^5)$ powers by expressing $M_j$ as a sum of $O(m^5)$ powers and taking a first derivative for each (border rank at most two per summand). Even counting the last $r$ terms separately suffices.

Use the invariant $I$ and upper tensor $P=dI/(2I)$ there, with $I$ of determinant character $2m$ and $I(a)=1$ at the Fermat form $a$. Each occurrence of $P$ costs at most one power of $I$ in clearing denominators. A scalar contraction invariant under $\mathrm{GL}(U)$ with no external slots therefore becomes a rectangular highest-weight polynomial of width $2m b$ after multiplication by $I^b$ clearing all such denominators.

## 2. Cheap projectors at a test point

Use the rational tensors $f_0,D,E$ of Section 4 of the linked proof, where $f=F|_U$. For
$$
                           f=a+\tau H
$$
take $H$ supported on the mixed binary monomials of that section and also on monomials using **all six** first variables. Then
$$
 f-f_0=\tau H+O(\tau^2),\qquad
 (D',E')=\tau^{-m}(D,E)
$$
has a finite leading pair $(D_*,E_*)$ at $\tau=0$, exactly the matrices computed in that section. The first-order argument there applies because the extra monomials also have neither trivial diagonal root character nor any term with $m-1$ equal indices. They do not affect the pair of leading matrices, which reads only binary components.

For fixed nonzero $\tau$ the normalization here is just scalar multiplication of covariants. We shall specialize at a common nonzero $\tau$ after taking leading terms. Each of $D',E'$ costs $O(m^2)$ occurrences of $P$. The leading pair ranges densely over pairs consisting of a diagonal matrix and a matrix with zero diagonal. Indeed the independent entries $H_{i^2 j^{m-2}}$ give arbitrary general row sums of $m$th powers on the diagonal, with all these entries nonzero, and $H_{i^3 j^{m-3}}$ then give arbitrary off-diagonal entries.

Words of length $O(\log(2h))$ span the full matrix algebra for a general such leading pair. To prove this open condition, use a breadth-first binary tree on $h$ vertices. Let the diagonal distinguish root, left children and right children by three scalar values, and let the second matrix be the symmetric adjacency matrix. The three coordinate projectors are quadratic polynomials in the diagonal. Starting at the root, successive applications of adjacency followed by the prescribed child projector give a vector reaching the prescribed endpoint with coefficient one and no other vertex of that depth. A walk attaining this depth has to descend at every step. The resulting vectors, including the root, are a triangular basis. Outer products of them are words or linear combinations of words of the stated length, by inserting the root projector and reversing the words on the other side.

Fix the binary components generally so that this spanning property holds and $I_h+E_*$ has every entry nonzero, writing $I_h$ for the identity matrix. For each $i$ choose a linear combination $J_i$ of short words in $D',E'$ with leading value the projector to $e_i$. Its cost in powers of $I$ is $O(m^2\log(2h))$. Write $B'=I_h+E'$ for a matrix of cost $O(m^2)$ whose leading entries are all nonzero. These leading values are constant as the six-variable mixed components vary.

## 3. Prescribing many upper indices at once

A connected network of copies of $P$ and $f$ with $A$ free upper and $b$ free lower indices has leading value
$$
                   \sum_{i=1}^h e_i^{\otimes A}\otimes(e_i^*)^{\otimes b}
$$
when it has free ports, by equality of all indices at the Fermat form. For $0\le b<m$ and $A=b+mk$, $k\ge0$, it needs only $O(1+k)$ vertices. Indeed take $k+3$ lower and $2k+3$ upper vertices of valence $m$. Use an alternating path with equal numbers of both sides, attaching the extra $k$ upper vertices as individual leaves on distinct lower vertices. There are at least $m$ free lower indices left for large $m$. Pair further opposite free indices arbitrarily until $b$ lower indices remain. Multiple edges are permitted.

For any specified list of $A_{\rm tot}$ upper indices with $m\mid A_{\rm tot}$ we may consequently produce a rational upper tensor whose leading value is a nonzero multiple of the requested elementary tensor. When $A_{\rm tot}=0$ take the constant one. Otherwise let $A_i$ count the times $i$ is requested and let $b_i$ be its remainder modulo $m$. For every $A_i>0$ use the above connected tensor with counts $(A_i,b_i)$, applying $J_i$ to one free upper port. At leading order all its indices now have value $i$.

If $b'=\sum b_i>0$, use a further connected tensor with counts $(b',0)$, selecting index one by $J_1$ on one port. Pass each of these $b'$ upper outputs through $B'$ and pair with the free lower ports of the other tensors. This gives a nonzero leading coefficient by the nonzero first column of $I_h+E_*$. The remaining upper ports are ordered as requested. The total cost in powers of $I$ is
$$
 O\!\left(1+A_{\rm tot}/m+h\,m^2\log(2h)+hm^3\right)
                         =O(1+A_{\rm tot}/m+m^5).
$$
Indeed the last term pays for $b'<hm$ bridges. Each network uses tensorial operations and thus transforms covariantly. Internal indices will cancel in all applications.

### Small residues

Reduce the column counts of $\eta$ modulo $2m$, giving $\gamma$ of size at most $2mr^2=2m^5$, divisible by $m$. As in Section 6 of the linked proof alternate its columns and apply the map
$$
              v\mapsto F(v,-,\ldots,-)|_U
$$
on all slots. The resulting lower tensor is nonzero already at $f=a$ if the remaining terms of $F$ include the $x_j M_j$ with nonzero coefficients for $j>h$ and otherwise just the extra pure powers. Indeed these choices give an injective map. Select a nonzero entry, and pair with the upper tensor just constructed for that list of $(m-1)|\gamma|$ indices. This is nonzero for general nonzero $\tau$ along the chosen perturbation. Under upper triangular substitution the external alternating slots give the weight $\gamma$ exactly as in the linked proof. Clearing denominators gives weight $\gamma+(L^h)$ with $L=O(m^6)$ a nonnegative multiple of $2m$. Only the existence of this nonzero common multiplier on $\mathcal L$ is needed.

## 4. Many independent functions for one common width

Take $K=10000m^4$ and $R=\lfloor\sqrt m\rfloor$. Prepare $K$ disjoint menus each containing $R$ complementary pairs of degree-$m$ monomials in the first six directions. More explicitly fix $\delta$ with six nearly equal entries totaling $2m$, and each pair is $(\alpha,\delta-\alpha)$ in exponent notation, both with all entries positive. There are $\Omega(m^5)$ such disjoint pairs by varying each of the first five entries near $m/6$ within $m/100$, taking the last to make the sum $m$, deleting a possible fixed point and identifying complementary pairs. Since $KR=o(m^5)$ there are enough. Write $z_\alpha$ for the corresponding mixed component of the polarization of $H$.

Pick one pair per menu. Use $2K$ copies of $f-f_0$, prescribing to each copy the list of indices for its chosen monomial. Pair all these lower slots at once with the upper tensor from Section 3. The counts are $K\delta_i$ for $i\le6$ and zero otherwise. Its leading term, including all lower factors, is
$$
                 c\,\tau^{2K}\prod_{\text{menus}}
                           z_\alpha z_{\delta-\alpha},
                 \qquad c\ne0.
$$
Here $c$ is independent of the varying six-variable mixed components. The $2K$ lower copies cost $O(Km)$ powers of $I$, and the upper tensor costs $O(K+m^5)$. Hence all selections can be multiplied by the **same** power of $I$, producing polynomials of one rectangular weight $(J^h)$ with $J=O(m^6)$ divisible by $2m$. The leading terms are unchanged as $I(a)=1$.

Fix any positive integer $l$. Products of $l$ such functions give at least
$$
                       \binom{l+R-1}{l}^K
$$
independent functions **over the field of the low coefficients** on $\mathcal L$. Indeed the multiset of $l$ choices can be prescribed independently per menu. Select one product per list. Their leading monomials in the $z_\alpha$ differ because the menus are disjoint. These $z_\alpha$ each involve the sixth variable. With the other entries fixed as above, the matrix of coefficients in the $z_\alpha$ has a maximal square minor with nonzero leading term in $\tau$, by taking precisely those distinct monomials as columns. Specialize $\tau$ to a nonzero value at which this minor is nonzero. All low coefficients are fixed on this slice. Full row rank at this specialization implies full row rank over the generic low coefficient field by expanding the functions in the remaining independent coordinates on $\mathcal L$. The linear substitutions of the varying components by $\tau z_\alpha$ on this slice do not affect this implication. Scalars in the covariants may depend on the chosen specialization. We require only existence for each weight.

## 5. Width and counting

Choose the constant $C_0$ sufficiently large and set $l=\lfloor S/(C_0m^{10})\rfloor\ge1$. Then
$$
                      2m+L+lJ\le S/r^2 .
$$
As in Section 7 of the linked proof remove $\gamma$ and all the $L+lJ$ columns of height $h$ from $\eta$. Fill the remaining multiples of $2m$ at each height with powers of its Fermat-nonvanishing invariant. These common factors and the common residue multiplier preserve independence on $\mathcal L$. Multiply also by a basis of the $D_\beta$ low functions, independent since all five-variable coefficients are free. The resulting functions have the requested weight $\lambda$.

The binomial coefficient is at least both $R$ and $l+1$. Its logarithm is therefore at least $(0.49\log m+\log(l+1))/2$ for large $m$, whereas $\log S\le11\log m+\log(l+1)$. Thus the constructed multiplicity is strictly greater than $D_\beta S^{10r^2}$. The test family is contained in the claimed secant, proving the bound.

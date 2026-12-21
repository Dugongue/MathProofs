# Polynomially many powers suffice for all representation multiplicities of one orbit

Work over $\mathbb C$. Let $W=\mathbb C^N$, $p\in\operatorname{Sym}^m W^*$ a form using at most $m^2$ linear coordinates, and let $Z_p$ be its affine orbit closure under $\mathrm{GL}(W)$. Write $\Sigma_s$ for the closure of sums of $s$ powers $L^m$ of linear forms. For any of these varieties let $M_Y(\lambda)$ denote the multiplicity of the irreducible module of polynomial weight $\lambda\vdash md$ in the degree-$d$ coordinate ring.

**Theorem.** There is an absolute integer $C$ such that for every $m\ge2$, $N\ge m^2$, every individual $p$ as above, every coefficient degree $d$ and every $\lambda\vdash md$,
$$
                       M_{Z_p}(\lambda)\le M_{\Sigma_{m^C}}(\lambda).
$$

In particular, take $s=m^C$ and $N=s^2$. The orbit closure of $\operatorname{tr}(X^m)$, for a matrix of variables of size $s$, contains $\Sigma_s$ by diagonal substitutions. Thus the full orbit-closure multiplicity test cannot prove a superpolynomial lower bound against **unpadded matrix powering** for the permanent, or even against sums of powers for any single such form. For example, the squarefree monomial in $m$ variables has border Waring rank at least $\binom m{\lfloor m/2\rfloor}$ by the dimension of its derivatives of order $\lfloor m/2\rfloor$. The multiplicity comparison remains true despite that exponential lower bound.

[Gesmundo, Ikenmeyer and Panova](https://arxiv.org/abs/1611.00827) introduced this homogeneous matrix powering comparison and obtained an impossibility result for orbit occurrence obstructions. Our statement is about all multiplicities on the closures. The use of a single orbit is essential for our upper bound. In particular the proof does not compare against the union of all orbits on $m^2$ variables. The conclusion does not compare copies inside a fixed isotypic space.

## 1. Strategy and reduction to bounded height

Use $r=m^2$. The coordinate ring of $Z_p$ has only highest weights with at most $r$ rows. Indeed a highest-weight function is a linear combination of column alternations on polarized slots in the basis directions, and a column longer than $r$ vanishes under every substitution into $p$. Also any highest-weight function of length at most $r$ uses only coefficients in the first $r$ variables by its diagonal weight. Thus we may work throughout with $r$ variables and evaluations on $p$ under arbitrary substitutions in those variables. A highest-weight polynomial in the first $r$ variables is also highest weight in every larger ambient space. Here we use the upper unitriangular group on the basis directions, so $e_j$ may change by earlier $e_i$. Complete reducibility identifies multiplicity on a closed invariant variety with the dimension obtained by evaluating ambient highest-weight polynomials there.

It suffices to treat all sufficiently large $m$. For any finite remaining range take $C$ large enough that every form in $m^2$ variables is a sum of at most $m^C$ powers, possible by spanning. In the proof, a polynomial bound means bounded by a fixed polynomial in $m$, uniform in every auxiliary height, partition, form and degree in question.

Put
$$
              S=\sum_{i=6}^r\lambda_i.
$$
We call the first five variables low. The argument uses the following two observations.

* If $S$ is at most a sufficiently large fixed power of $m$, the entire ambient highest-weight space survives on a suitable secant. In fact each coefficient monomial uses at most $S$ coefficients involving any later variable. Fix a low form $f_0$ and evaluate at $f_0+\sum_{i=1}^S a_i L_i^m$. If a highest-weight function vanishes in all these tests, take mixed derivatives in any $j\le S$ distinct $a_i$ at zero. As powers span, its derivatives through order $S$ at $f_0$ vanish in all directions. This includes order zero. Taylor expansion in the non-low coefficients for arbitrary $f_0$ proves the function is zero. Every low form itself uses at most $\binom{m+4}4$ powers.
* For larger $S$, some height $6\le h\le r$ occurs in at least $S/r^2$ columns. We will show that one can use this height for many independent highest-weight functions and absorb all remaining columns except a low factor at polynomial cost. The fact that the first five row lengths need not be bounded in terms of $S$ requires a separate upper bound.

## 2. Removing low factors in the upper bound

We use the following standard consequence of invariant theory. Under the upper unitriangular subgroup of $\mathrm{GL}_5$ acting on the first five directions, the invariant ring of coefficient polynomials in the $r$-variable forms is generated in degrees at most $B$, polynomially bounded in $m$.

Here are details. As a module for $\mathrm{SL}_5$ the space of forms is a direct sum of copies of $\operatorname{Sym}^j(\mathbb C^5)^*$ for $0\le j\le m$. Adjoin one copy of each $\bigwedge^i\mathbb C^5$ for $1\le i\le4$. Invariants under $\mathrm{SL}_5$ on this enlarged space surject onto the required unitriangular invariants by specializing the extra vectors to $e_1\wedge\cdots\wedge e_i$. Indeed the latter are fixed by the upper unitriangular group. Conversely, for each highest-weight vector in a coefficient space, the irreducible module it generates occurs as the Cartan component of the tensor product of the corresponding fundamental exterior powers, with the tensor of the standard wedges as highest-weight vector. Equivariantly projecting this product onto the module and evaluating in the coefficient space gives the lifting. Repeated identical factors can be assigned the same extra variable. The fifth wedge is trivial for $\mathrm{SL}_5$.

For each repeated module it suffices to retain as many copies as its dimension. Indeed polarize by the general linear group on its multiplicity space. The highest-weight vectors of that group use only this many copies, by the Cauchy decomposition of polynomials on matrices, and their translates span. These changes of copies commute with $\mathrm{SL}_5$ and the argument applies simultaneously to all repeated modules. Thus generators for this smaller space and their translates suffice on the larger one. The smaller representation has polynomial dimension and weights of norm $O(m)$. Apply Derksen's degree bounds for invariant rings of a fixed reductive group, see [Derksen, *An Introduction to Invariant Theory*, slides on polynomial degree bounds](https://www.ias.edu/sites/default/files/video/Derksen.pdf). This proves the claim. Take generators homogeneous and of diagonal weight by decomposing into such components.

Lift a highest-weight vector of weight $\lambda$ to ambient polynomials. Express it as a sum of products of these generators with total weight $\lambda$ and degree $d$. Every individual generator has weakly decreasing nonnegative weights in the first five coordinates, by unitriangular invariance there. There are at most $S$ factors involving variables outside the first five, counting occurrences. Set those aside. The remaining factors are low highest-weight polynomials. Set aside also enough of these to ensure that the fifth component of the total weight set aside is at least $\lambda_6$. This needs at most $\lambda_6\le S$ additional factors, since $\lambda_5\ge\lambda_6$, and whenever the component is too small some remaining low factor has positive fifth component.

The weight of the low factors retained is a partition $\beta$ of at most five rows, with $|\beta|$ divisible by $m$. The residual weight $\eta=\lambda-\beta$ is a partition by the choice of fifth component and satisfies $|\eta|\le 2mBS$. Its columns of heights greater than five have exactly their original counts. Put $D_\beta$ equal to the ambient dimension of the low highest-weight space of weight $\beta$.

There are at most $(2mBS+1)^5$ possible $\beta$, by counting the first five residual entries. For each, the residual products on the orbit of $p$ are polynomials in at most $r^2$ substitution parameters, of degree at most $2mBS$. Thus when the multiplicity is positive, for some one of these $\beta$ we have
$$
               M_{Z_p}(\lambda)\le D_\beta(2mBS+1)^{r^2+5}.       \tag{1}
$$
This upper bound counts products by spanning. We never require the individual residual products to be highest weight for the full group.

## 3. A family of polynomials of polynomial Waring rank

Fix $6\le h\le r$. Let $U$ be the first $h$ basis directions and put $a=\sum_{i=1}^h x_i^m\in\operatorname{Sym}^m U^*$. We recall that there is an $\mathrm{SL}(U)$-invariant polynomial $I$ of degree $2h$ with $I(a)=1$. In odd degree use [Bürgisser and Ikenmeyer, Proposition 3.24](https://arxiv.org/abs/1511.02927), since $2h\le2m^2\le\binom{2m}{m}$ for large $m$. In even degree alternate the $h$ positions of $h$ forms in each of the $m$ slots and take the square. At the Fermat form the terms have equal positive sign. In both cases
$$
                I(f\circ g)=\det(g)^{2m} I(f),\qquad g\in\mathrm{GL}(U).
$$

Work with a linear space $\mathcal L$ of $r$-variable forms $F$ spanned by the following monomials.

1. All degree-$m$ monomials in the first six variables.
2. $x_i^m$ for all $i$ and $x_i^u x_j^{m-u}$ for distinct $1\le i,j\le h$, $u=2,3$.
3. $x_j M_j$ for $h<j\le r$, where $M_j$ are distinct non-pure degree-$(m-1)$ monomials in the first six variables. There are enough for large $m$.

This uses polynomially many monomials, each supported on at most seven variables, hence every member has polynomially bounded Waring rank by spanning in at most seven variables. We identify a form with its symmetric multilinear polarization, and write $f=F|_U$. For general $F$ in this space,
$$
              \mathbb C^r\longrightarrow\operatorname{Sym}^{m-1}U^*,
               \qquad v\longmapsto F(v,-,\ldots,-)|_U
                                                                    \tag{2}
$$
is injective. At the sum of the pure powers and the terms of item 3 this follows from monomial independence. We shall use only $F$ in nonempty open sets of this irreducible family.

## 4. Endomorphisms from the first $h$ directions

We exhibit a list of rational endomorphisms of $U$ depending on $f$, transforming by conjugation under $\mathrm{GL}(U)$, spanning all endomorphisms for general $F\in\mathcal L$. They are scale invariant, with denominators powers of $I$ of polynomially bounded exponent and polynomially bounded numerator degrees. Contractions pair upper (vector) indices with lower (covector) indices. Under $f\mapsto f\circ g$ lower slots transform by precomposition with $g$ and upper slots by $g^{-1}$.

Start with the upper tensor
$$
                P(f)=\frac{dI_f}{2I(f)}\in\operatorname{Sym}^m U .
$$
It has the indicated transformation property by invariance up to character. At $a$ it equals $\sum e_i^{\otimes m}$ by the diagonal $m$th roots of unity, permutation symmetry and Euler's identity. Construct a lower tensor $f_0$ by taking $m$ copies of $f$ with one free slot each, and $m-1$ copies of $P$, contracting one pair for each edge of the complete bipartite graph between the two sets of copies. It scales as $f$ does and $f_0(a)=a$ by connectedness.

For a perturbation $f=a+\epsilon H$ with $H$ supported on the mixed monomials of item 2,
$$
                           f-f_0=\epsilon H+O(\epsilon^2).
$$
Indeed after removing one vertex from the contraction graph the rest is still connected, so at first order all the indices outside the differentiated vertex are equal in a nonzero summand. For a differentiated lower vertex $H$ has no component with $m-1$ equal indices. For an upper vertex the derivative of $P$ has no component with $m$ equal indices, since each such component is invariant under the diagonal $m$th roots of unity and none of the perturbations has trivial character.

Here are details of a wiring fact used to compute leading terms. At $a$, connected contractions of copies of $P$ and $f$ equate all their free indices and sum over their common value. Given $A$ upper and $B'$ lower free ports with $A-B'$ a nonnegative multiple of $m$, $A\le m^2+1$ and $B'\le1$, we can arrange such a connected contraction. Take $m+2$ lower vertices and $(m+2)+(A-B')/m$ upper vertices, each of valence $m$. Use an alternating path through all lower vertices and as many upper vertices, attaching the remaining upper vertices as leaves to lower ones, distributed to respect the valence bound.

There are still at least $B'$ lower ports unused, hence at least $A$ upper ones by subtraction. Reserve the designated free ports and pair the remaining ones arbitrarily across the two sides, allowing parallel edges. This constructs a rational tensor with the required leading term.

Take $m$ copies of $f-f_0$ and define two endomorphisms $D,E$ as follows. To give an index a common value, use the connected construction just described with one upper port per lower index to be tied together, also including the indicated external ports. In each endomorphism the two common values $i,j$ use separate constructions.

* For $D$, give the first two indices of each copy value $i$, and the other indices value $j$. Include an external upper and lower port at $i$. The leading term at order $\epsilon^m$ is diagonal with entries $\sum_j H_{i^2 j^{m-2}}^m$, using repeated indices as subscripts.
* For $E$, do the same except that in one copy the first three indices have value $i$. Include an external **lower** port at $i$ and an external **upper** port at $j$. For $i$ the port counts are $(2m+1,1)$ and for $j$ they are $(m(m-2),0)$. The leading entry in row $j$ and column $i$ is
$$
                  H_{i^2 j^{m-2}}^{m-1} H_{i^3 j^{m-3}} .
$$

These formulas concern the leading terms only. The full endomorphisms use the indicated contractions with $P(f)$ and $f$, so they transform by conjugation and are scale invariant. The mixed components used for distinct ordered pairs and exponents are independent coordinates when $m>6$. For a general $H$ the first leading matrix has distinct diagonal entries and the second has every off-diagonal entry nonzero. They generate the full matrix algebra by diagonal interpolation and multiplication with diagonal matrix units on either side.

Thus words of length at most $2h$ in $D,E$, including the identity, span all endomorphisms generically. Indeed for the leading pair this follows from products of diagonal projectors of degree at most $h-1$ on either side of the second matrix, and for the full pair by taking a nonzero minor after scaling both matrices by $\epsilon^{-m}$. Fix $h^2$ such words $B_1,\ldots,B_{h^2}$ giving a generic basis. Each word has polynomially many occurrences of $f,P$ on expanding a contraction term. More explicitly $f_0$ uses fewer than $2m$ vertices, each of $D,E$ at most $2m^2+10m+10$, and the words multiply this by at most $2h$. Hence after inserting $P$ their denominator exponents and numerator degrees have the asserted polynomial bounds.

## 5. Independent rectangular functions over the low coefficients

Take the rational invariants
$$
     \operatorname{tr}(B_i B_j),\qquad
     \operatorname{tr}(B_i B_j B_k),\qquad
     f\big((B_{i_1}\otimes\cdots\otimes B_{i_m})P\big)
$$
for every choice of indices. The last pairing uses the multilinear tensor of $f$. These are homogeneous of degree zero in $f$. The list may be large, but the degree bounds for each entry are polynomial.

They determine the restriction $f$ of a general member of $\mathcal L$ up to $\mathrm{GL}(U)$ and a scalar. Indeed the first two lists reconstruct the multiplication table in the basis $B_i$ by nondegeneracy of the trace pairing. Two such bases with the same data are conjugate by the inner automorphism theorem for matrix algebras. After alignment the last list determines $f\otimes P$ by nondegeneracy of the pairing with $\operatorname{End}(U)^{\otimes m}$. Both factors are nonzero. This proves the assertion.

On the linear space of possible restrictions $f$, general fibers on this open set have dimension at most $h^2+1$. Hence the transcendence degree of these invariants there is at least
$$
                       \binom{m+5}{5}-h^2-1,
$$
by the dimension of all forms in the first six variables. Adjoin $I$ to the list and multiply each rational invariant by a positive power of $I$ sufficient to clear denominators. This preserves the generated field when $I$ is included. The resulting polynomials in $F$ are highest-weight functions of rectangular shape of height $h$ and width a positive multiple of $2m$, since they depend only on the restriction and transform by the corresponding determinant character. Their widths are polynomially bounded. Even over the field generated by the coefficients in the first five variables the transcendence degree is at least
$$
                   \binom{m+5}{5}-h^2-1-\binom{m+4}{4}>16r^2
$$
for all sufficiently large $m$. Select $K=16r^2$ of the polynomials algebraically independent over that field on $\mathcal L$. Denote them by $Q_1,\ldots,Q_K$.

## 6. All small residues can be absorbed in one height

Let $\gamma$ be any partition with at most $r$ rows, size divisible by $m$, and fewer than $2m$ columns at each height. We show that for some nonnegative multiple $L$ of $2m$, polynomially bounded in $m$, there is a highest-weight polynomial of weight
$$
                           \gamma+(L^h)
$$
nonzero on $\mathcal L$. Empty $\gamma$ is allowed.

Form the tensor of the columns of $\gamma$ by taking for each height $j$ the alternating tensor on $e_1,\ldots,e_j$. Apply the linear map (2) to each slot, retaining the resulting $m-1$ lower indices in $U$ per slot. By injectivity this tensor is nonzero generically. Pair it with $P^{\otimes (m-1)|\gamma|/m}$, allowing an independent basis endomorphism $B_i$ on each upper slot before pairing. Some choice gives a nonzero rational function. Indeed at a point where the bases span and (2) is injective, tensor products of all endomorphisms span all endomorphisms of the tensor power, so their images of a nonzero tensor span the tensor power.

Under an upper triangular substitution on all $r$ directions, $U$ is stable. The action on the internal indices cancels by covariance of the rational tensors, and the external alternating tensors contribute exactly the weight $\gamma$. Thus multiplying the rational function by a power of $I$ to clear denominators gives the requested polynomial. Its added width is $2m$ times the exponent used. This exponent is polynomially bounded by the bounds of Section 4 and $|\gamma|\le 2m r^2$. This step uses the many columns at height $h$ to handle columns of **every** other height, including those taller than $h$.

## 7. Comparing in one weight

Choose a constant $A$ sufficiently large that all the following hold for $S>m^A$ and $m$ sufficiently large.

* $2mBS+1\le S^2$.
* With $J$ bounding the widths from Section 5 and $L_0$ bounding $L$ in Section 6, we have
$$
                    2m+L_0+KJ S^{1/4}\le S/r^2.
$$

This is possible by the polynomial bounds independent of $S,d,\lambda$. Take $\beta,\eta$ from (1). Choose $h\ge6$ with at least $S/r^2$ columns in $\eta$, as in Section 1. Reduce all column counts of $\eta$ modulo $2m$ to obtain $\gamma$. Its size remains divisible by $m$. Use Section 6 to obtain one nonzero polynomial for $\gamma+(L^h)$.

Consider all monomials in $Q_1,\ldots,Q_K$ with individual exponents between zero and $\lfloor S^{1/4}\rfloor$. Their widths are multiples of $2m$ at most $KJ S^{1/4}$. More than $S^{4r^2}$ monomials are available, so some common width $b$ has more than $S^{4r^2}/(S+1)$ monomials.

Subtract from $\eta$ the columns of $\gamma$ and $L+b$ further columns of height $h$. The remaining counts are nonnegative multiples of $2m$. At each height $i$ use a suitable power of the determinant-character invariant of width $2m$ on the first $i$ directions, as in Section 3. This applies also to $i=1$ by using the square of the leading coefficient. They are all nonzero on $\mathcal L$ since it includes the Fermat form. Multiplying those common factors and the common Section 6 factor by each selected monomial gives functions of weight $\eta$. Multiply further by a basis of the $D_\beta$ low functions. All resulting functions have weight $\lambda$, hence degree $d$. They remain linearly independent on $\mathcal L$ because the common factors are nonzero there, the selected monomials are independent over the low coefficient field, and the low forms are arbitrary on the family.

For polynomially large $s$ the family is contained in $\Sigma_s$. We have proved
$$
          M_{\Sigma_s}(\lambda)
            > D_\beta\,\frac{S^{4r^2}}{S+1}
            > D_\beta\, S^{2r^2+10}
            \ge M_{Z_p}(\lambda)
$$
whenever $S>m^A$ and $M_{Z_p}(\lambda)>0$. For $S\le m^A$ use Section 1 with $s\ge m^A+\binom{m+4}{4}$. A single absolute exponent in the theorem suffices. The argument uses neither a degree cap on $\lambda$ nor any multiplicity formula for the dense orbit in place of the closure.

# Recovering the three determinants one quotient at a time

Let $k$ be any explicitly presented finite field. Work with $A:V\to\operatorname{Hom}(X,Y)$, using $hA(v)=B(fv)g$. Suppose first that $A$ is injective. Take increasing flags from zero to the whole spaces on $X$ and $Y$, with nonzero successive quotients $X_i,Y_j$. Each flag and each subspace mentioned as matched below must be carried to its target counterpart. They may be marked as extra data or intrinsically recovered in polynomial time.

**Theorem.** Fix constants $w,b$. For each $X_i$ and each $Y_j$ choose a matched subspace $W\subset V$ of dimension at most $w$. The choice may differ for every quotient. Form the algebra
$$
 R(W)=\{(u,v):u\in\operatorname{End}(X),\ v\in\operatorname{End}(Y),\
 v A(s)=A(s)u\ (s\in W),\ u,v\text{ preserve the respective flags}\}.
$$
For the given quotient require that **the image** of its chosen $R(W)$ on just that quotient have dimension at most $b$. Then simultaneous prescriptions on all three determinants reduce deterministically in bit-polynomial time to one ordinary three-tensor comparison over $k$. More generally any list of monomial equations in the determinants with binary exponents can be imposed.

There is no bound on the dimensions of the quotients, the length of the flags, the dimensions of the algebras $R(W)$, or even the dimension of their joint diagonal images across all layers. In particular these hypotheses suffice to remove the determinant-product equation on a prime-sided cube. The proof extends the [bounded algebra theorem](Flags.md) in two ways. Only small images of spaces of linear solutions are required. Different layers can use independent, potentially incompatible linear solutions in the auxiliary calculation.

## 1. Polynomial functions on larger families

Use the construction of [Flags, Sections 1–2](Flags.md). We spell out a useful freedom in its input. For a mode or subquotient $D$ with actual movement $a$, take auxiliary families of matrices from the fixed source $D_0$ to $D_C$, for $C$ equal to the source or the target. They are defined on all commutative $k$-algebras. It suffices that the source family contain the identity, and that **each actual comparison over $k$** give bijections of these families by $x\mapsto ax$ over every such algebra. Members of the families need not come from comparisons.

Indeed use the spaces of homogeneous polynomials of degrees $1,\ldots,\dim D$ in the entries of $x$, modulo vanishing on the respective families over all algebras. For any actual comparison substitution $P(x)\mapsto P(a^{-1}x)$ respects the relations in both directions. Include the degree-one quotient arrow with the source coordinate index held fixed, and successive multiplication maps. These arrows force precisely that action because products span. The identity ensures nonvanishing of the determinant class on the source. The determinant class goes to $(\det a)^{-1}$ times its counterpart. Mark its line and invert the multiplier by duality. A dimension mismatch or a zero target determinant class rules out comparison. These operations only constrain actual comparisons through their forced multipliers.

For computation it suffices to have polynomially many presentations in boundedly many variables, each with polynomially many equations of polynomial degree, and with polynomial matrix entries of polynomial degree. Each must give only family members. Every member must occur locally after a possible finite coefficient extension, as in [Flags, Section 2](Flags.md). The universal quotient rings and the fixed-variable ideal membership bound there compute exactly the required spaces, without deciding rational solubility.

## 2. Bounded image in a large kernel

For one layer $D$ and its $W$ let $U$ vary among invertible matrices between the two copies of $W$. In chosen bases write $L(U)z=0$ for the equations on two **linear** maps $G,H$ respecting the flags in the forward direction, namely
$$
 H A(s)=C(Us)G\qquad(s\in W),
$$
where $C=A$ or $B$, and $z$ lists the entries of $G,H$. Write $\pi z$ for the induced matrix on the selected quotient, using linear coordinate extraction in adapted bases. Use flag-compatible variables or impose the flag zeros explicitly.

Let $r$ be the rank of $L(I)$ in the self problem and $d$ the dimension of $\pi\ker L(I)$ there. Thus $d\le b$. In either problem take as family all invertible matrices $x=\pi z$ arising from these equations for some $U$, subject to two more conditions.

* $L(U)$ has split rank $r$ locally, meaning that over each local ring it is equivalent to a matrix with $r$ diagonal ones and all other entries zero.
* The map $\pi$ on its kernel has split rank $d$ locally.

These are conditions on the auxiliary family, never tests of the unknown comparison. The self identity belongs. For an actual comparison $(f,g,h)$ from source to target, the substitutions
$$
 U\longmapsto f|_W U,\qquad (G,H)\longmapsto (gG,hH)
$$
are invertible on the variable spaces and carry the equations to each other by invertible changes of coordinates on the equations. They carry the projected matrix to $a x$ where $a$ is the actual induced layer map. Both split ranks are preserved, also after any base change. This proves the required bijection. The other diagonal blocks of $G,H$ are allowed to be singular.

Here is how to obtain the short presentations, even with an unbounded kernel. Use the two indeterminates and polynomial matrices from [Flags, Section 3](Flags.md), writing $L=L(U)$,
$$
 \Delta=\det(P L Q),\qquad D_*=\Delta I-Q\operatorname{adj}(P L Q)P L .
$$
Use $\Delta=1,D_*=I$ at rank zero. Impose invertibility of $\Delta$ and the equations $L D_*=0$. Then $L=LQ(PLQ)^{-1}PL$ has split rank $r$ since $PLQ$ is invertible. Moreover $D_*/\Delta$ projects onto the kernel. Consequently the projected columns $C_*=\pi D_*$ span exactly the desired image.

Impose vanishing of all $(d+1)$-minors of $C_*$ and invert one $d$-minor, using all choices in separate presentations. Since $d$ is bounded there are polynomially many equations and choices. The minor conditions give exactly split rank $d$ on this chart by ordinary pivoting. They apply to the restriction to the kernel because the projection splits off its complement. Take $x$ to be an arbitrary combination of the $d$ selected columns, using $d$ new coefficients, and impose invertibility of $U,x$. All unit tests together require only one inverse variable. Thus every presentation yields a member.

Conversely, locally at any member the two polynomial compression matrices can be chosen after a sufficiently large coefficient extension so that $\Delta$ is a unit. This is the echelon leading-term argument of [Flags, Section 3](Flags.md) applied over the residue field. Split rank then gives $LD_*=0$. Some projected $d$-minor is a unit and its columns give all possible $x$ locally. This proves coverage. The number of variables stays bounded even if most of the kernel was discarded. Section 1 now forces the determinant of each $g_i$ and $h_j$ on the corresponding layer.

## 3. Recovering the remaining determinant

Order the blocks $\operatorname{Hom}(X_i,Y_j)$ by increasing $j$, breaking ties by decreasing $i$. In adapted coordinates their partial sums form a flag on $\operatorname{Hom}(X,Y)$ for the action $M\mapsto h M g^{-1}$. Indeed upper block triangular matrices on the left decrease the row index and those on the right increase the column index. On the indicated quotient the map is $M\mapsto h_j M g_i^{-1}$.

Intersect the flag with $A(V)$. The resulting quotient for block $(i,j)$ identifies with a computable subspace $D_{ij}\subseteq\operatorname{Hom}(X_i,Y_j)$ by projection. A comparison carries it to its counterpart by precisely the displayed map. Discard zero layers and reject unequal dimensions.

For this quotient take the product of the **two** short presentation lists for the layers $X_i,Y_j$. Call their invertible matrices $x,y$. Require
$$
 M\longmapsto y M x^{-1}
$$
to carry the source $D_{ij}$ onto its counterpart. This uses linear containment equations in the transformed entries and a unit determinant on the restricted map, using any fixed left inverse to the target basis inclusion to read the matrix. Inversion uses an adjugate and an inverse variable. Retain the matrix of this restriction as the family output. The product list still has polynomial length and a bounded number of variables per presentation. Coverage holds by making both local choices after one sufficiently large field extension. Restriction and all its equations commute with that base change.

The self family contains the identity. Under an actual comparison replace $x,y$ by $g_i x,h_j y$. This multiplies the output on the left by the actual map on the quotient, and the inverse substitution works as well. Section 1 therefore forces this determinant too. We did not need a common auxiliary solution across different blocks. The original comparison remains a single triple throughout.

Pull the intersected flag back to $V$ via $A$. For each of the three spaces multiply its quotient determinants and the target-to-source ratio of determinants of adapted frames lifting the chosen quotient bases. This gives $\det f,\det g,\det h$ in the original coordinates. There are at most $\dim X\dim Y$ block calculations. Monomial equations use multiplication, inversion and repeated squaring on based lines. The [named-system theorem with zero weights](../DeterminantCharacterReductions/Markers-v2.md) finishes the reduction. In trilinear convention the product is $\det f\det g/\det h$.

## 4. Consequence for an algebra with a large radical

For one matched $W$ of bounded dimension let $R$ be the algebra of ordered endomorphisms before imposing flags and let $J$ be its Jacobson radical. **It suffices that $\dim(R/J)$ be bounded.** Take the flags of powers $J^aX,J^aY$ in increasing order, removing repetitions. Conjugation by any comparison carries $R$ and its radical onto their counterparts, even though the basis of $W$ may move. All members of $R$ preserve these flags and their actions on each layer factor through $R/J$. Thus the theorem applies. Radical computation is deterministic in bit-polynomial time here by [the characteristic-coefficient procedure in Optimal factor images, Section 1](../OptimalFactorImages/README.md). Specifically, that proof uses only a faithful matrix algebra and a basis for the radical step. Its inverse Frobenius operations, matrix spans and characteristic coefficients cost polynomial time in the field description even for large characteristic.

For this consequence injectivity of $A$ can be omitted. Quotient the label space by its kernel, use the image of $W$, and first match kernel dimensions and dimensions of intersections with $W$. The ordered algebra is unchanged. Choose sections adapted to $W$ on each side. All quotient comparisons lift, and for a nonzero kernel the kernel determinant can be any unit by a diagonal map in adapted bases. Thus one additional free line and the known frame ratio account for the missing determinant.

### Example with large layers and large radical

For integers $a,m\ge2$ put $n=am+1$. On $X=Y=(k^a\otimes k^m)\oplus k$ take a five-dimensional marked slice span consisting of the identity and the following four maps, extended by zero on the last line.
$$
 I_a\otimes I_m,\quad J_a\otimes I_m,\quad J_a^t\otimes I_m,\quad I_a\otimes J_m ,
$$
where $J_s$ is the nilpotent Jordan block. Complete to any $n$-dimensional slice space. The identity equates the two endomorphisms of an ordered pair and the projection separates the last line. The two shifts on $k^a$ generate every matrix unit, by first making an endpoint projection from their product and then shifting it on either side. The commutant of $J_m$ consists of its polynomials since a cyclic vector determines a commuting operator. Hence
$$
 R\simeq k[t]/(t^m)\times k .
$$
Its dimension is $m+1$ and the radical filtration has layers of dimension at least $a$ on the main summand. The semisimple quotient has dimension two. Both parameters can tend to infinity even at prime sides, by choosing for each $m$ a prime $n>m^2$ congruent to one modulo $m$ by Dirichlet's theorem. For any fixed finite field the primes can also be taken larger than its cardinality.

The example uses a marked subspace. The general unmarked conclusion requires an intrinsic way to obtain the flags and subspaces. Neither scalar pair adjoints for the full tensor nor primality of its side supplies that step by this proof.

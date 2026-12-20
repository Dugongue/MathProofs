# Hypersurfaces preserving stable maps of all genera and Hilbert schemes in every positive dimension

Let $k$ be any field, including a finite field. Fix a projective subscheme $S\subset\mathbb P^M_k$, a positive integer $D$ and a finite list $\mathcal P$ of Hilbert polynomials. Make a linear inclusion into $\mathbb P^N$ with $N>M+\dim S$ and $N>M$.

**Theorem 1.** For every sufficiently large $d$ there exists a smooth degree $d$ hypersurface $X\subset\mathbb P^N$ containing $S$ with both of the following properties.

1. For every $1\le e\le D$ and every genus $g$ and number of marks $n$, the inclusion induces an isomorphism of stable-map stacks
$$
\overline{\mathcal M}_{g,n}(S,e)\ \simeq\ \overline{\mathcal M}_{g,n}(X,e).
$$
The same $X$ works simultaneously for unbounded $g,n$. Degrees use the given projective embedding.
2. For $P\in\mathcal P$, the inclusion of Hilbert schemes is an isomorphism on the open loci where the structure sheaf has no nonzero subsheaf of finite support. More strongly, for **every** geometric subscheme $Z\subset X$ with polynomial $P$, the image of $\mathcal I_S$ in $\mathcal O_Z$ has finite support.

Over an infinite field these conclusions hold for a general equation through $S$. Over a finite field the proportion of equations through $S$ giving the conclusions and smoothness has positive lower limit.

**Theorem 2.** Fix a positive dimension $b$ and an integer $D\ge1$. Let $W_1,\ldots,W_D$ be arbitrary projective $k$-schemes, possibly empty or nonreduced. Put
$$
P_j(t)=\binom{t+b}{b}+(j-1)\binom{t+b-1}{b}.
$$
There is a fixed $\mathbb P^N$ and, for every sufficiently large $d$, a smooth hypersurface $X$ of degree $d$ in it with
$$
\operatorname{Hilb}^{P_j}(X)\ \simeq\ W_j \qquad (1\le j\le D).
$$
These are the **full** Hilbert schemes. Their universal families are $W_j\times C_j$, where $C_j$ is the cone over the rational normal curve of degree $j$ with $b-1$ extra homogeneous variables. For $b=1$ these are the curves themselves. In particular the scheme of $b$-planes can be arbitrary.

Separately, if $C$ is any geometrically integral projective variety of positive dimension with its chosen embedding, and $W$ is any projective scheme, the same conclusion holds for the single polynomial $P_C$, with universal family $W\times C$.

The starting point is David Ganz's [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), especially the product construction and the genus-zero preservation problem. Ganz subsequently treated all degrees up to fixed genus in characteristic zero and bounded image degree with arbitrary covers over every field in [Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/2612.01836v1), especially Section 8. The stable-map assertion here gives an alternative proof for bounded total degree, via multiplication on a truncated sum of line bundles. The main application here is simultaneous prescription of the full Hilbert schemes in arbitrary positive dimension. We give the arguments in full. Two issues are to control relations over geometric points even over a small finite field, and to do so for pullbacks to curves with no bound on the genus.

## 1. Avoidance over the algebraic closure

We use the following elementary estimate. Suppose that for each $d$ a matrix $M_d(z)$ has entries polynomial in at most $B$ parameters $z$ over $k$, with $B$ fixed. Suppose the entry degrees and the numbers of rows and columns are bounded by polynomials in $d$. We consider all parameter values over $\bar k$ at which the rank is at least $L=L(d)$, with $L$ growing at least linearly in $d$.

A general column vector $v$ of the required length avoids $M_d(z)v=0$ at **all** those parameters for large $d$. For fixed $k=\mathbb F_q$ the probability of failure for a uniform $k$-vector is at most $\operatorname{poly}(d)q^{-L}$.

Indeed choose a basis from the $L$-rowed square minors for their linear span as polynomials in the parameters. There are only polynomially many basis elements since $B$ is fixed and the degrees are polynomially bounded. At least one selected minor is nonzero whenever the rank is at least $L$. For each such minor, after fixing the entries of $v$ outside its columns, the remaining $L$ entries are determined by Cramer's rule as rational functions of $z$ with a common denominator and polynomially bounded degrees. Over an infinite field the incidence image has codimension at least $L-B$ by this parametrization.

For the finite field estimate keep the outside entries fixed. If the rational functions are $f_i/h$, each point $a\in\mathbb F_q^L$ attained on $h\ne0$ over the algebraic closure gives a polynomial
$$
\prod_{i=1}^L\left(h^{q-1}-(f_i-a_i h)^{q-1}\right).
$$
These polynomials are linearly independent by evaluation at one preimage of each attained point. Their degrees are polynomially bounded in $d$ for fixed $q$, so there are only polynomially many of them. This proves the estimate by a union bound.

We will also use this estimate for the condition $M_d(z)v\in\operatorname{im} B_d(z)$, where $B_d$ is another matrix with the same bounds, and the rank of $M_d$ modulo this image is at least $L$. For each possible rank $u$ of $B_d$ choose a polynomial basis from its $u$-rowed minors as above, including the empty minor for $u=0$. On a chart where a selected minor is nonzero and the rank is $u$, eliminate its pivot rows by the selected columns of $B_d$ and clear the determinant. This leaves an ordinary matrix of the required rank and polynomial bounds. There are only polynomially many charts.

## 2. One equation and all its relations

Write $R=k[X_0,\ldots,X_N]$. Choose $a$ large enough that the degree $a$ equations $Q_1,\ldots,Q_h$ forming a basis of $I_S(a)$ generate the ideal sheaf, and generate the saturated ideal in all degrees at least $a$ by multiplication. Use $a$ also large enough that for every geometric $Z\subset\mathbb P^N$ with polynomial in $\mathcal P$ the saturated ideal has the same generation property, and $R_a\to H^0(Z,\mathcal O_Z(a))$ is surjective after base change. This is uniform by bounded regularity on each projective Hilbert scheme, or Gotzmann's regularity theorem.

Take $l=d-a$ and
$$
F=\sum_{i=1}^h Q_i R_i,\qquad R_i\in R_l.
$$
The coefficients of the $R_i$ make up the vector $v$ in the estimate above. We impose two properties on this tuple.

**Subscheme relations.** For every $Z$ as above and every tuple $s_i\in H^0(Z,\mathcal O_Z(a))$,
$$
\sum_i s_i R_i|_Z=0 \quad\Longrightarrow\quad
\text{each }s_i\text{ has finite support}.
$$

To see this, use as parameters homogeneous representatives of the $s_i$ of degree $a$ and a spanning list of degree $a$ generators of $I_Z$ in that degree, padded with zeros to length $\dim R_a$. These are boundedly many parameters. In degree $d$, use the generic linear combination $\sum s_i R_i$ for $M_d v$, and the monomial multiples of the generators for the columns of $B_d$. This computes exactly the relation modulo $I_Z(d)$.

If $s_i$ has positive-dimensional support, the degree $l$ multiples of this section span a space of dimension at least $l+1$. Indeed its annihilator defines a projective subscheme with a positive-dimensional integral subvariety in its support. Choose two linear forms whose ratio is nonconstant on that subvariety. Their degree $l$ monomials are independent there, and therefore independent modulo the annihilator. This gives the rank assertion even for nilpotent sections. Section 1 applies with $L=l+1$.

**Curve relations.** For any nonconstant morphism $f:C\to\mathbb P^N$ of degree $m\le D$ from a smooth connected projective geometric curve, with $L_C=f^*\mathcal O(1)$, require
$$
s_i\in H^0(C,L_C^a),\qquad
\sum_i s_i f^*R_i=0 \quad\Longrightarrow\quad s_i=0\ \text{for all }i.
$$

Choose two linear forms defining a base point free pencil on the image and hence a finite flat map $\pi:C\to\mathbb P^1$ of degree $m$, with $L_C=\pi^*\mathcal O(1)$. Such forms exist over the algebraic closure by choosing a general codimension two center disjoint from the curve. By the splitting theorem for vector bundles on $\mathbb P^1$,
$$
E=\pi_*\mathcal O_C=\bigoplus_{j=1}^m\mathcal O(-b_j)
$$
with $b_j\ge0$ since the only global functions on $C$ are constants. Multiplication by each pulled-back ambient coordinate is a map $E\to E(1)$, with entries from column $j$ to row $u$ binary forms of degree $1+b_j-b_u$ and zero for negative degree. A section in $H^0(E(a))$ starts in the summands with $b_j\le a$. At each multiplication the value of $b$ can increase by at most one. Any reachable value is at most $a+m-1$, since a path to a larger value would visit more than $m$ distinct values. Thus discarding the summands with $b_j>a+D$ does not change any of the products starting at these sections.

There are now only finitely many possible lists of retained degrees. For each list take as parameters the coefficients of the retained multiplication matrices and of the sections $s_i$ as binary forms. This uses boundedly many parameters independent of genus and $d$. Compute each monomial of degree $l$ by multiplying in a fixed order, twisting the maps at each step. The coefficient matrix for the displayed relation in $H^0(E(d))$ has entries polynomial of degree at most $l+1$ in the parameters and dimensions polynomially bounded in $d$. Genuine data with some $s_i\ne0$ give rank at least $l+1$, since the degree $l$ monomials of the pencil remain independent after pullback and multiplication by that section on the integral curve. This proves the second avoidance property by Section 1, without a separability assumption.

Both properties hold simultaneously for general tuples, or with probability tending to one over finite fields. The map $(R_i)\mapsto F$ is a surjective linear map to $I_S(d)$, hence uniform sampling gives uniform equations there. Over infinite fields the image of a nonempty open under this linear projection contains a nonempty open (indeed the projection is open). One may choose a tuple over the base field above each rational point in that image by density in the affine fiber.

## 3. Smoothness and passage to families

For infinite $k$, at any geometric point outside $S$ the system separates first jets for $d\ge a+1$, using one nonvanishing $Q_i$ times arbitrary forms. Singularity at that point imposes $N+1$ conditions. On $S$, forms vanishing on $\mathbb P^M$ supply at least $N-M$ independent normal derivatives at every point. As $N-M>\dim S$, both incidence images have closure of dimension smaller than the parameter space. This proves smoothness for general equations in every characteristic.

For finite $k$, use [Wutz, Theorem 1.2](https://arxiv.org/abs/1611.09092) for the smooth ambient $\mathbb P^N$ and prescribed subscheme $S$. Every stratum of embedding dimension $u$ in $S$ satisfies $u+\dim S_u\le M+\dim S<N$. Thus the density of smooth hypersurface sections among these equations is positive. Together with Section 2 this gives simultaneous existence as claimed.

Let $X=V(F)$ for one of these choices. For $Z\subset X$ as in Theorem 1 apply the first property to $s_i=Q_i|_Z$. This gives the finite-support assertion, and implies $Z\subset S$ whenever $\mathcal O_Z$ has no nonzero subsheaf of finite support. The latter condition is open in flat projective families in $\mathbb P^N$. Indeed it is equivalent to vanishing on the fiber of the sheaf $\mathcal E xt^N(\mathcal O_Z,\mathcal O_{\mathbb P^N})$, by the depth criterion over regular local rings at closed points. Locally take a resolution of the structure sheaf of the family by finite free sheaves through the $N$th syzygy. The syzygies are flat over the base by induction, and the $N$th syzygy is locally free by the fiberwise criterion since the fibers have projective dimension at most $N$. The last cokernel in the dual complex commutes with base change, so properness makes the locus of nonvanishing closed.

On any stable map to $X$ of positive degree at most $D$, apply the curve property on the normalizations of all nonconstant components to the pullbacks of $Q_i$. On contracted components these sections are constant in a trivialization from the image point, hence vanish by connectedness and agreement at the nodes. This proves factorization through $S$.

The same arguments work to every infinitesimal order. Consider a family over a local Artin ring $(B,\mathfrak m)$ with geometric residue field, either a subscheme on the indicated open locus or a stable map. Suppose the sections from $Q_i$ vanish modulo $\mathfrak m^u$, $u\ge1$. Modulo $\mathfrak m^{u+1}$ they are sections on the special fiber with coefficients in $\mathfrak m^u/\mathfrak m^{u+1}$ by flatness of the family. Their relation with the $R_i$ holds coefficient by coefficient on that fiber. The same two vanishing arguments force every coefficient to be zero. Induction proves factorization over $B$.

For precision, one can test the universal families on locally Noetherian atlases of the Hilbert loci and of the algebraic stacks of stable maps of each fixed genus, degree and marking number, after base change to $\bar k$. We use the usual algebraicity of stable maps to projective targets, allowing Artin stacks in positive characteristic as in Abramovich and Oort, [Stable maps and Hurwitz schemes in mixed characteristic](https://arxiv.org/abs/math/9808074). At every closed point of a finite type atlas, all Artin reductions of the universal family factor through $S$. Krull intersection in the local rings of the family gives vanishing of the sections above those points. This suffices since every closed point of the family maps to a closed point of the atlas. Factorization through a closed subscheme is unique and descends. This gives the isomorphisms, with no change to automorphisms or stability, and proves Theorem 1.

## 4. Product models and full Hilbert schemes

The homogeneous coordinate ring of the rational normal curve of degree $j$ has Hilbert series $(1+(j-1)z)/(1-z)^2$. Adjoining $b-1$ variables gives a geometrically integral projective $b$-fold $C_j$ of degree $j$ with polynomial $P_j$. Choose a very ample line bundle $L_j$ on each nonempty $W_j$. Embed the disjoint union
$$
S=\coprod_{j=1}^D W_j\times C_j
$$
in disjoint linear subspaces via $L_j^{\otimes A}\boxtimes\mathcal O_{C_j}(1)$ with $A>D$. Apply Theorem 1 with all $P_j$. If all blocks are empty one uses the empty prescribed scheme.

Work first over $\bar k$. Suppose $Z\subset X$ has polynomial $P_e$, $1\le e\le D$. Quotient $\mathcal O_Z$ by the largest subsheaf supported in dimension less than $b$, an ideal by construction, to obtain the structure sheaf of its pure top-dimensional part $Y$. Such a largest subsheaf exists by Noetherianity. The finite-support assertion puts $Y$ scheme-theoretically in $S$. It has degree $e$.

Every irreducible component of $Y$ projects to a point in the corresponding $W_j$. Indeed if the projection has positive-dimensional image, the intersection number of one pullback of $L_j$ with $b-1$ copies of the embedding polarization on the component is positive, by cutting the image with a general hyperplane and using ampleness on the component. The pullback of $\mathcal O_{C_j}(1)$ is nef. Expanding just one factor of the degree therefore gives degree at least $A$, a contradiction. Each component must consequently be a full fiber over a geometric point, by dimension and integrality.

Decompose $Y$ according to its finitely many distinct support fibers. Each piece is contained in the product of $C_j$ with a finite local thickening of a point in $W_j$, since a power of the ideal of that point vanishes on the piece. Its projection to $C_j$ is finite, and the pushforward $E$ of its structure sheaf is a quotient of a finite free sheaf on $C_j$. The polarization on the piece is pulled back from $C_j$ because a line bundle on a local Artin scheme is trivial. If the generic rank of $E$ is $u$, select $u$ generating sections independent at the generic point. They give an injection $\mathcal O_{C_j}^u\hookrightarrow E$ by integrality. Hence the polynomial of the piece is $uP_j$ plus the Hilbert polynomial of a sheaf of smaller dimension, which is eventually nonnegative and is eventually positive if the sheaf is nonzero.

Summing over pieces, with ranks $u_\alpha$ in blocks $j_\alpha$, gives $\sum_\alpha u_\alpha j_\alpha=e$ by degree. But
$$
\sum_\alpha u_\alpha P_{j_\alpha}(t)-P_e(t)
=\left(\sum_\alpha u_\alpha-1\right)\binom{t+b-1}{b-1}.
$$
The original $Z$ also has the polynomial contribution of the discarded subsheaf. Hence there is just one piece of rank one, in block $e$, and no discarded subsheaf or nonzero cokernel. In particular $Z$ contains its reduced support fiber and has the same polynomial as that fiber. It equals that fiber.

For the single arbitrary geometrically integral $C$, take the single block $W\times C$ with $A>\deg C$. The same argument applies with total degree $\deg C$, which already forces one piece of rank one. The reduced fiber has polynomial $P_C$, proving equality again.

Finally these geometric classifications give the claimed schemes. All the points in question have no finite-support subsheaf, so Theorem 1 identifies the entire Hilbert scheme with the corresponding one in $S$. For a flat family in $S$ of such fibers, decompose the base into open and closed parts according to the block (the complementary images are closed by properness). Write $\pi$ for the family projection. We have $\pi_*\mathcal O=\mathcal O_{\rm base}$ universally by cohomology and base change, since the unit generates the global functions on every geometrically integral projective fiber. Locally on the base the projection to $W_j$ lands in an affine open, by properness and constancy on each geometric fiber. It thus factors through the base by the identity for global functions. This gives a unique map to $W_j$. The family is a closed subscheme of the corresponding pulled-back product and equals it by flatness and Nakayama applied to the ideal, since all fibers agree. Conversely every map to $W_j$ gives this family. This proves Theorem 2. $\square$

For $b=1$, the same construction also gives all the stable-map stacks explicitly. In degree $1\le e\le D$ they are
$$
\coprod_{j\mid e} W_j\times\overline{\mathcal M}_{g,n}(\mathbb P^1,e/j).
$$
Indeed Theorem 1 places each map in $S$, and the large polarization on $W_j$ forces every component to project constantly there. Connectedness gives a single value. The same factorization over families follows from the unit and cohomology and base change for connected reduced nodal curves, and stability is unchanged by the constant factor.

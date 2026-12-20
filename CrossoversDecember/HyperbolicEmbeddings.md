# A fixed hyperbolic source with an undecidable embedding problem

**Theorem.** There are a smooth geometrically integral projective variety $X'/\mathbb Q$ with ample canonical bundle and **no nonconstant entire curve** over $\mathbb C$, and a computable sequence of smooth hypersurfaces $H_j\subset\mathbb P^N_{\mathbb Q}$ of one degree $d>N+1$, such that the following are equivalent for each $j$.

1. There exists a nonconstant complex morphism $X'\to H_j$.
2. There exists a complex closed immersion $X'\hookrightarrow H_j$.
3. There exists a closed immersion over $\mathbb Q$.

The set of affirmative indices is computably enumerable complete. This equivalence persists over every characteristic-zero field. **Every nonconstant map is finite onto its image** and its geometric generic degree belongs to $\{1,p\}$ for one fixed prime $p$. Both degrees occur on every affirmative input. The prime can be taken arbitrarily large in the construction.

One can have $H_j$ converge in coefficients over $\mathbb R$ and over every $\mathbb Q_v$ for finite primes $v$ to a single smooth hypersurface $H_*$ admitting no nonconstant morphism from $X'$. In particular restricting the input equations to a neighborhood of $H_*$ at finitely many places still leaves an undecidable problem. By projectivity this includes holomorphic maps and embeddings over $\mathbb C$.

The construction needs two different ways of controlling maps. A hyperbolic cyclic cover descends all maps of smaller image dimension. A projective line bundle over the arithmetic target then retains enough information to embed this cover itself. The proof includes the arithmetic and covering arguments, and uses the low-genus hypersurface method of [David Ganz](https://hexagonmath.org/2612.01836v1).

## 1. Arithmetic and the fixed source

Choose a computably enumerable complete set $K\subseteq\mathbb N$ and put
$$
I=\{n>0:v_2(v_2(n)+1)\in K\}.
$$
By the Davis–Putnam–Robinson–Matiyasevich theorem, there are homogeneous integral quadratics $Q_1,\ldots,Q_q$ on $m$ coordinates and a distinguished index $u\ne0$ such that
$$
I=\{x_u:x\in\mathbb Z^m,\ x_0=1,\ Q_i(x)=0\text{ for all }i\}.
$$
Indeed use four squares for nonnegative variables, including the input, introduce variables for elementary sums and products and homogenize each gate with $x_0$. In particular $0\notin I$.

Set $b=q+3$, $a=b+5$, $r=4(a+b+4)$, $\ell=r+1$, $g=\ell+1$. We require an abelian variety $A/\mathbb Q$ of dimension $g$ with geometric endomorphism ring $\mathbb Z$ and a point $P$ of infinite order on its dual $T$ over $\mathbb Q$. Start with the Jacobian of $y^2=f(x)=x^{2g+1}-x-1$, using [Zarhin's theorem](https://arxiv.org/abs/math/9909052) and the [symmetric Galois group of this polynomial](https://kconrad.math.uconn.edu/blurbs/gradnumthy/galoisselmerpoly.pdf). Integral abscissae give infinitely many distinct point classes relative to infinity defined over extensions of degree at most two. Only finitely many are torsion. At a prime of good reduction the prime-to-residue-characteristic part injects into the group over the field with $p^2$ elements, since residue degrees are one or two. Two distinct good primes thus bound torsion orders. For a nontorsion choice with abscissa $c$, twist to $f(c)y^2=f(x)$ to make the point rational. Its Jacobian and the principal polarization give the desired data. They are fixed once for the entire construction.

The variety $A$ is simple by complete reducibility, and its rational Néron–Severi space has rank one via a polarization and the endomorphism algebra. Fix a symmetric ample rigidified line bundle $L$ over $\mathbb Q$. Write $\xi_t$ for the rigidified line bundle of degree zero corresponding to $t\in T$. We use the standard formulas $[k]^*L\simeq L^{k^2}$ and $[k]^*\xi_t\simeq\xi_{kt}$, with translations preserving the latter class and changing $L$ only in $\operatorname{Pic}^0$. See [Milne, Abelian Varieties](https://www.jmilne.org/math/CourseNotes/AV.pdf).

Let $H=A_5$, $G=H\times C_2$ and let $U$ be the four-dimensional sum-zero permutation representation of $H$ on five letters. There is no one-dimensional quotient even of a direct sum of copies of $U$ over $\mathbb C$, since $H$ is perfect and the only invariant linear forms on the permutation representation are multiples of the coordinate sum. Also $H=[G,G]$ is characteristic.

Choose a smooth projective $\ell$-fold $Z/\mathbb Q$ with free $G$-action, simply connected over $\mathbb C$, with Picard number one and ample $K_Z$. For this Godeaux–Serre construction take sufficiently many copies of the regular representation so every nonidentity projective fixed locus has codimension greater than $\ell$. Cut down to dimension $\ell$ by general invariant forms of high degree divisible by $|G|$. Products of translates of linear forms and their powers give base point freeness. Bertini and dimension counting give smoothness and avoidance of the fixed loci, with rational choices by density. Lefschetz gives connectedness, simple connectivity and $H^2(Z,\mathbb Z)=\mathbb Z$, and adjunction gives ampleness. Put $S=Z/G$.

## 2. Projective bundle targets

On $B=A^m$ let $p_i$ be the projections and $D=p_0^*L$. Associate a line bundle $J(Q)$ to each quadratic by sending sums to tensor products and using
$$
x_i^2\mapsto(p_i^*L)^2,\qquad
x_i x_j\mapsto(p_i+p_j)^*L\otimes(p_i^*L)^{-1}\otimes(p_j^*L)^{-1}\quad(i\ne j).
$$
Negative multiples use duals. Under $f:A\to B$ given by $z\mapsto(c_i+[x_i]z)_i$, the numerical class of $f^*J(Q)$ is $2Q(x)$ times that of $L$. If all translations vanish we have the actual class $L^{2Q(x)}$.

Use the following bundles, writing paired signs for the two corresponding summands.
$$
\begin{aligned}
V&=\left(\mathcal O^{\oplus a}\oplus L^{\oplus b}
\oplus\bigoplus_{\pm}(L\otimes\xi_{\pm P})
\oplus (L^2)^{\oplus2}\right)\otimes U,\\
W_t&=\left(\mathcal O^{\oplus a}\oplus D^{\oplus3}
\oplus\bigoplus_{i=1}^{q}(D\otimes J(Q_i))
\oplus\bigoplus_{\pm}(D\otimes p_0^*\xi_{\pm P})
\oplus\bigoplus_{\pm}(D^2\otimes p_u^*\xi_{\pm P}\otimes p_0^*\xi_{\mp t})\right)\otimes U .
\end{aligned}
$$
Both have rank $r$. The group $H$ acts on $U$ alone. The involution inverts the base coordinates, fixes $t$ and exchanges paired line bundles, including the two copies of $L^2$ in $V$. On the other summands use the symmetric structures. Rigidifications at the origins make these identifications involutive by uniqueness. These are algebraic data in $t$ by the normalized Poincaré bundle.

Use projective bundles of one-dimensional quotients and put
$$
M=\mathbb P_A(V),\qquad N_t=\mathbb P_B(W_t),\qquad
X=(Z\times M)/G,\qquad Y_t=(Z\times N_t)/G.
$$
The actions are free on the products. These give the fixed smooth projective source and a smooth projective family of geometrically integral targets. Each maps to $S$ and becomes a product upon pullback to $Z$. No point of $N_t$ is fixed by $H$.

### Maps of positive fiber degree

Every morphism $F:M\to N_t$ over $\mathbb C$ lies over a map $f:A\to B$ because projective spaces have only constant maps to abelian varieties and the source bundle has a section. By rigidity and the endomorphism ring, $f$ has the form above. The common fiber degree $k$ is nonnegative and is zero exactly when the map factors through $A$.

Suppose $k>0$. The pulled-back hyperplane bundle is $\mathcal O_M(k)\otimes\pi^*R$ for a line bundle $R$ on $A$, where $\pi:M\to A$. If $F_j$ are the line summands of $V$ and $J_i$ those of $f^*W_t$ after forgetting the action, then as multisets
$$
\{J_i\}=\{R\otimes F_j^k\}.
$$

To prove this compare degrees against $c_1(L)^{g-1}$. A nonzero coefficient of the output for $J_i$ is a section of $R\otimes\prod F_j^{\nu_j}\otimes J_i^{-1}$ for a monomial of total degree $k$. Its degree must be nonnegative and equality forces triviality of that coefficient line bundle. Sort both lists by degree. Restriction to the first $h$ input variables must leave at least $h$ nonzero output forms, since fewer positive-degree homogeneous forms in $h$ variables have a projective common zero. Therefore each sorted left degree is at most its counterpart on the right.

The degree sums agree. Restrict to a general smooth complete intersection curve of large multiples of $L$. The target hyperplane class $\eta$ satisfies $\eta^r=\eta^{r-1}c_1(f^*W_t)$ there on the pulled-back projective bundle. Substitute $k\zeta+c_1(R)$ for $\eta$ using the source hyperplane class $\zeta$ and apply the same projective bundle formula. After cancelling the curve multiplier and $k^{r-1}$ one gets $\deg f^*W_t=k\deg V+r\deg R$. Thus the sorted degrees agree termwise.

For a fixed line class $F_*$ of multiplicity $h$, restrict to its $h$ coordinates and the $j$ coordinates of strictly smaller degree. At least $j+h$ outputs survive, of which at most $j$ have smaller corresponding degree. The remaining outputs must use only the $h$ chosen coordinates in any surviving monomial, by the degree inequality. Equality forces their line class to be $R\otimes F_*^k$. Distinct input classes have distinct $k$th powers by the infinite order of $P$, so the multiplicities prove the multiset identity.

Now $4a>r/2$, and both lists have the block from $4a$ trivial summands before the twist. Thus $R$ is trivial. All degree-zero slots are occupied. The twelve copies of $f^*D$ must have class $L^k$, since the only other positive-degree classes on the right have multiplicities four, four and eight. Hence $x_0^2=k$. The two twists from $p_0^*\xi_{\pm P}$ are nontrivial and distinct, and their classes after removing $L^k$ must be $\xi_{\pm kP}$. Thus $|x_0|=k$, giving $k=1$ and $x_0=\pm1$.

The final paired summands have degree twice that of $L$ and so must both pull back to $L^2$. Cancelling the known square gives $x_u P=x_0 t$. The remaining slots force $Q_i(x)=0$ for every $i$. If $t=[n]P$ we obtain $x_u/x_0=n\in I$ by dividing all coordinates by $x_0$. Moreover $p_0 f$ is an automorphism, and the fiberwise degree-one maps are projective isomorphisms, so $F$ is a closed immersion.

Conversely if $n\in I$, choose a solution with $x_0=1$, $x_u=n$ and use zero translations. Then the pullback of $W_{[n]P}$ agrees with $V$ by the displayed formulas, matching the paired slots and the $U$ factors. Rigidified isomorphisms commute with inversion by uniqueness. This gives a $G$-equivariant closed immersion over $\mathbb Q$ and hence one from $X$ to $Y_{[n]P}$ by descent.

## 3. Arbitrary morphisms of the quotients

We show that every nonconstant $\Psi:X\to Y_t$ gives a map of positive fiber degree as above.

First every morphism from $M$ to a projective variety of dimension below $g$ is constant. The pullback of an ample line bundle has class $k\zeta+\pi^*J$ with $k\ge0$ and $J$ nef by a section coming from a trivial quotient. The class $\zeta$ is nef since all summands of $V$ are nef. Its top self-intersection is positive by the projective bundle formula, which integrates it as the complete homogeneous symmetric polynomial of degree $g$ in the Chern roots of $V$. Those roots are nonnegative multiples of $c_1(L)$ numerically and some are positive. Thus $k>0$ is impossible by dimension. For $k=0$ the map factors through $A$, where every nonconstant morphism to a projective variety has image dimension $g$ since a nonzero nef numerical class is ample.

Next every map $Z\to N_t$ is constant. It projects constantly to $B$ by simple connectivity, lifting to the covering vector space. Its image then lies in $\mathbb P^{r-1}$, and a nonconstant map there would pull back the hyperplane class to an ample class on $Z$ of zero top self-intersection.

Finally every nonconstant self-map of $S$ lifts after composition with $Z\to S$ to an automorphism of $Z$ normalizing $G$. Indeed the lift exists by simple connectivity. A nonconstant self-map of $Z$ is finite surjective by Picard number one. The ramification formula and ampleness of $K_Z$ show that the positive numerical scaling of this class is at most one. Its $\ell$th power is the integral degree, so the lift is an automorphism. It conjugates deck transformations into the deck group, hence onto it.

The projection of $\Psi$ to $S$ is constant on the $M$ fibers since $\ell<g$, hence induces a self-map $\alpha$ of $S$ (pull back to $Z$ and evaluate at a fixed point of $M$). If constant, $\Psi$ maps into one $N_t$. The projection to $B$ is constant since $X$ has no holomorphic one-forms. Indeed on $Z\times M$ all such forms come from $A$ and inversion negates them. The residual map to $\mathbb P^{r-1}$ is constant on each factor by the first two observations. Thus $\Psi$ is constant.

Otherwise pull back using the lift $\widetilde\alpha$ to $Z$. The map has the form $(z,m')\mapsto(\widetilde\alpha(z),F(m'))$ by constancy on the $Z$ factor. It satisfies $F(\gamma m')=\varphi(\gamma)F(m')$ for the induced automorphism of $G$. If $F$ factored through $A$, its image would be fixed by $\varphi(H)=H$, which is impossible. The positive-degree result applies, and closed immersion descends by the étale cover. We have thus proved
$$
X\to Y_{[n]P}\text{ nonconstantly}\quad\Longleftrightarrow\quad n\in I
$$
and all the asserted embedding properties for these intermediate targets.

## 4. A cyclic cover with no extra maps of smaller image dimension

We record the covering argument separately. Let $V_0$ be any smooth geometrically integral projective variety over $\mathbb Q$ of dimension $n\ge3$ with a very ample line bundle $\mathcal A$. For any sufficiently large prime $p$ there is a smooth geometrically integral cyclic $p$-cover
$$
\rho:V'\to V_0,\qquad w^p=s,\qquad s\in H^0(V_0,\mathcal A^p),
$$
with ample canonical bundle and no nonconstant entire curve over $\mathbb C$. Furthermore, for **any** smooth cyclic cover of this form with smooth nonempty branch divisor, every morphism from $V'_{\mathbb C}$ to a projective space having image dimension below $n$ descends to $V_{0,\mathbb C}$.

For existence, embed by $\mathcal A$ into $\mathbb P^a$ and use $h=6a+4$ rational linear forms $L_i$ in general position such that ratios on the edges of any forest with more than $2a$ edges separate points where all participating forms are nonzero. Indeed for two distinct points, with representatives chosen on affine charts, equality of the ratios requires one proportionality scalar per tree relating evaluations at the two points. For fixed points and scalars these are independent linear conditions on the forms, one per vertex. Since vertices minus trees exceed $2a$, the bad incidence has image of smaller dimension. There are finitely many forests.

Take $s=\sum_i c_i L_i^p$ for nonzero rational constants. Bertini gives smooth branch for general constants by base point freeness. The branch is nonempty by ampleness, and Eisenstein at a geometric component gives geometric integrality. Smoothness follows from the branch condition and $K_{V'}=\rho^*(K_{V_0}+(p-1)\mathcal A)$ in additive notation.

For $p>(h+1)^2$, an entire curve in $V'$ projects constantly. To see this pull back the equation to $\mathbb C$ in a holomorphic trivialization. In any linear dependence with all coefficients nonzero among at most $h+1$ nonzero entire functions raised to the $p$th power, each term has a proportional partner. Indeed each belongs to a minimal dependence. A minimal dependence with $r+1\ge3$ terms would give a nondegenerate curve in the relation hyperplane $\mathbb P^{r-1}$ meeting the $r+1$ coordinate hyperplanes in general position with multiplicities divisible by $p$, since common zero orders removed are also divisible by $p$. For a transcendental curve [Cartan's second main theorem with truncation at $r-1$](https://www.degruyterbrill.com/document/doi/10.1515/dema-2023-0136/html) and the first main theorem give $T(R)\le (r+1)(r-1)T(R)/p+o(T(R))$ outside the exceptional set, impossible. In the rational case multiplicities at infinity are also divisible by $p$ by taking divisors of coordinate ratios and using that one coordinate has order zero there. For degree $e>0$, the Wronskian of any $r$ of these sections on $\mathbb P^1$ has degree $re-r(r-1)$ and is independent up to scalar of the chosen basis. At any point omit a nonvanishing coordinate. Each positive order $u$ contributes at least $u-(r-1)$, so $re-r(r-1)\ge (r+1)e(1-(r-1)/p)$, again impossible. Constant projective tuples cannot be minimally dependent in this size.

At least $h-a$ of the forms are not identically zero on the projected curve. Group those by constant ratios. At most one singleton can occur, as its partner must be $w$. Spanning trees within the groups now give more than $2a$ edges of constant ratios. Separation proves constancy of the projection and finiteness proves constancy upstairs. For other constructions of hyperbolic cyclic covers see [Liu](https://arxiv.org/abs/1601.07514).

For descent, write $j:U\hookrightarrow V_0$ for the complement of the branch divisor. In the classical topology
$$
0\longrightarrow\mathbb Z_{V_0}\longrightarrow\rho_*\mathbb Z_{V'}
\longrightarrow j_!\mathscr L\longrightarrow0
$$
is exact with $\mathscr L$ the local system given by the quotient off the branch. This follows on stalks, and higher direct images vanish by proper base change. Since $U$ is smooth affine it has the homotopy type of a CW complex of real dimension at most $n$ by Andreotti–Frankel. Thus $H^i_c(U,\mathscr L)=0$ for $i<n$ by Poincaré duality. Integral cohomology pulls back isomorphically below degree $n$, as does coherent cohomology of the structure sheaf by Hodge decomposition. The exponential sequence gives an isomorphism on Picard groups.

The pullback of the hyperplane bundle for a map of smaller image dimension is therefore $\rho^*B_0$ with $B_0$ nef and $B_0^n=0$. Then $H^0(V_0,B_0\otimes\mathcal A^{-j})=0$ for $j>0$, since otherwise $B_0$ would be big. The decomposition $\rho_*\mathcal O_{V'}=\bigoplus_{j=0}^{p-1}\mathcal A^{-j}$ shows that the defining sections all descend. Generation descends by faithful flatness. The descended map lands in every closed target through which the original map factors.

## 5. Embedding the cover and excluding unwanted maps

On $Z\times M$ take the external product of $K_Z$ with the tensor product of $\mathcal O_M(1)$ and the pullback of $L$. It is ample. Indeed the latter tensor product is the tautological bundle of the projectivization of a direct sum of ample lines. These bundles have the indicated $G$-linearizations, so they descend through the free action. Choose a power giving a very ample line $\mathcal A$ on $X$.

On $Z\times N_t$ take the same power of the external product of $K_Z$ with $\mathcal O_{N_t}(1)$ tensored by the pullback of $D$. Denote its descent to $Y_t$ by $\mathcal B_t$. We do not require ampleness on this side. For each affirmative arithmetic witness the explicit embedding $i:X\hookrightarrow Y_{[n]P}$ in Section 2 satisfies
$$
i^*\mathcal B_{[n]P}\simeq\mathcal A
$$
over $\mathbb Q$, since $p_0 f$ is the identity there and the projective bundle map comes from the equivariant vector bundle isomorphism.

Apply Section 4 to $X$ with $\mathcal A$ and write $\rho:X'\to X$ for the resulting hyperbolic cover. Use the new targets
$$
Y'_t=\mathbb P_{Y_t}(\mathcal O\oplus\mathcal B_t^{-1})
$$
in the quotient convention. Each affirmative embedding of $X$ just constructed gives a closed immersion of $X'$ into $Y'_t$. Indeed the affine chart over $X$ where the first summand maps nontrivially is the total space of $\mathcal A$. The cover is cut out there by $w^p=s$, and the immersion into the projective bundle is closed by properness. There is also a map of generic degree $p$ by composing $\rho$, the original embedding and the zero section.

We verify the converse and finiteness. Any map from $X'$ to $\mathbb P^1$ descends to $X$ and is constant by testing on the two factors $Z,M$. Thus a nonconstant map $X'\to Y'_t$ projects nonconstantly to $Y_t$. We claim that this projection descends to $X$, although $Y_t$ itself has large dimension.

First its map to $S$ has smaller image dimension, so descends and is induced by a self-map of $S$ as in Section 3. If constant, the image lies in $N_t$. The projection to $B$ is constant by $H^1(X',\mathcal O)=H^1(X,\mathcal O)=0$. The remaining map to $\mathbb P^{r-1}$ descends and is constant, a contradiction.

Otherwise pull back along $Z\to S$ using the lift of the base automorphism. The new source is the cyclic cover of $Z\times M$ pulled back from $X'$ along the étale quotient. It has smooth ample branch divisor and is connected by Eisenstein as before. The cohomology argument of Section 4 applies verbatim. Its space of holomorphic one-forms has dimension $g$ since those on $Z\times M$ all come from $A$. The map to $B$ obtained by projecting the lifted map to $N_t$ therefore has image dimension at most $g$. Indeed invariant one-forms span the cotangent space of $B$ at every point, so the differential has rank at most $g$. The map to $N_t$ **alone** has image dimension at most $g+r-1<\dim X'$. It descends to $Z\times M$ by Section 4. Its companion component to $Z$ is already the lifted base automorphism. The descended map is equivariant with the induced automorphism of $G$, by uniqueness of descent. It gives the required factorization over $X$.

Hence the projection to $Y_t$ is $\rho$ followed by a closed immersion and forces $n\in I$ at $t=[n]P$. Every map in question to $Y'_t$ is finite onto its image by properness and the finiteness of the projected map. Degrees multiply through the projection onto the original image, so the only possible generic degrees are $1,p$. These assertions are geometric and can be tested over $\mathbb C$.

## 6. A hypersurface family near the zero parameter

We explain the curve confinement argument used here so the required uniformity in $t$ is explicit. Embed the projective family $Y'_t$ over an affine neighborhood of $0\in T$ into a fixed $\mathbb P^{q'}$ over that neighborhood. Enlarge linearly to $\mathbb P^N$ with $N-q'>\dim Y'_t$ and $N\ge5$. Take degree $a'$ forms $G_1(t),\ldots,G_h(t)$ generating the ideal sheaf of the embedded family, using relative Serre generation and the affine base. Their restrictions cut out each fiber. Fix a very ample polarization on $X'$ and let $g_0\ge1$ bound the genus of a general smooth complete intersection curve obtained by cutting $X'$ with $\dim X'-1$ members of that system.

Put $m'=h+6N+2$. Choose $m'$ rational linear combinations $B_i(t)$ of the generators so every $h$ rows of the coefficient matrix are independent, for example by Vandermonde rows. Choose rational linear forms $L_i$ on $\mathbb P^N$ in linear general position with the following additional property. For every forest on a subset of the indices with more than $2N$ edges, the ratios $L_i/L_j$ along its edges separate points where all the forest forms are nonzero.

To verify this property, use two distinct projective points with chosen local representatives, and a nonzero proportionality constant for each tree. Equality of edge ratios requires, at each vertex, that evaluation at the second point equal the tree constant times evaluation at the first. These are independent linear conditions on the forms for fixed points and constants. The difference between the number of vertices and the number of trees exceeds $2N$, the dimension of the pair of points. Thus the bad incidence image has proper closure. There are finitely many forests, giving a rational choice.

Use the equation
$$
\Phi_t=\sum_{i=1}^{m'} c_i B_i(t) L_i^D,\qquad d=D+a',
$$
where $D$ will be large and the $c_i$ nonzero rationals. At $t=0$ the linear system in $c_i$ has no base points off $Y'_0$, since at most $N$ forms $L_i$ vanish at a point and any $h$ combinations span. Bertini gives smoothness off $Y'_0$. At points of $Y'_0$ the derivatives of surviving terms span at least the $N-q'$ normal directions supplied by the ideal of $\mathbb P^{q'}$. Thus singularity at a fixed point imposes more than $\dim Y'_0$ independent conditions. Choose rational coefficients giving smoothness everywhere at $t=0$. Shrink the parameter neighborhood to a Zariski open $T^\circ$ containing zero where all these hypersurfaces are smooth and a fixed coefficient of $\Phi_t$ is nonzero. Divide by that coefficient to normalize.

### The curve estimate

For every parameter in this open we prove that a nonconstant map from a smooth connected projective complex curve of genus at most $g_0$ into $V(\Phi_t)$ lands in $Y'_t$, for a single sufficiently large $D$. Suppose otherwise and let $\mathcal L$ be the pulled-back hyperplane bundle, of degree $e>0$. At least $m'-h+1-N$ summands give nonzero sections of $\mathcal L^{D+a'}$ on the curve, since at its generic point fewer than $h$ of the $B_i$ vanish and at most $N$ of the $L_i$ vanish. Write these sections as $s_i$. They sum to zero.

Join two surviving indices if they occur in a common minimally linearly dependent subset of the $s_i$ over $\mathbb C$. Each index belongs to such a subset, since its section is a linear combination of the others. There are no isolated vertices. A spanning forest thus has at least half as many edges as surviving indices, which is greater than $2N$.

Consider a minimally dependent subset of size $r'+1$. Omitting any one section gives a basis of its span and the Wronskians of these bases agree up to nonzero scalars. In characteristic zero the Wronskian is nonzero and is a section of
$$
(\mathcal L^{D+a'})^{r'}\otimes K_C^{r'(r'-1)/2}.
$$
Indeed ordinary derivatives of orders $0,\ldots,r'-1$ in local coordinates transform triangularly under changes of coordinate and frame. Choosing a basis with distinct increasing vanishing orders gives a nonzero leading determinant by Vandermonde.

At each point omit a section of smallest vanishing order. Each other vanishing order contributes at least that order minus $r'-1$ to the order of the determinant, with contribution at least zero when the section does not vanish. Each $s_i$ has at most $(a'+1)e$ distinct zeros because it is a product of a degree $a'$ form and a power of a linear form. Summing over the curve, the degree of the common zero divisor of these $r'+1$ sections is at least
$$
(D+a')e-r'(r'-1)\max(g_0-1,0)-(r'+1)(r'-1)(a'+1)e.
$$
For two of the indices let $\delta$ be the degree of the common zero divisor of the corresponding $L_i,L_j$ on the curve. The common divisor just bounded has degree at most $D\delta+2a'e$, by taking orders of those two summands. Hence every edge ratio has degree
$$
e-\delta\ \le\ C_0 e/D,\qquad
C_0=a'+(m')^2(g_0+a'+1).
$$

At a general point of the curve the linear equations expressing the forest ratios in the ambient homogeneous coordinates have rank $N$. A larger projective kernel would supply a second point avoiding all forest hyperplanes, contradicting separation. Choose $N$ generically independent rows. Their signed maximal minors recover the original map. Writing each ratio by two base point free sections of its associated line bundle, the minors are sections of the product of these $N$ line bundles. Removing a common divisor can only lower the degree. Thus $e\le N C_0 e/D$. Choose $D>N C_0$ also giving $d>N+1$. This contradiction proves confinement.

A nonconstant morphism from $X'$ has positive degree on a general complete intersection curve used to define $g_0$. Indeed a general hyperplane on the positive-dimensional image pulls back to a nonzero effective divisor, with positive intersection against the appropriate power of the polarization. The test curves sweep a dense subset by Bertini. Thus every nonconstant map from $X'$ to $V(\Phi_t)$ factors through $Y'_t$, using reducedness of $X'$.

For any other characteristic-zero field a map on a rational input descends to a finitely generated field over $\mathbb Q$, which embeds in $\mathbb C$. Positive image dimension and closed immersion can be tested after field extension. Conversely the affirmative maps constructed in Section 2 already exist over $\mathbb Q$.

## 7. A single sequence converging at every completion

Take $H_*=V(\Phi_0)$. There is no nonconstant map into it since $0\notin I$. For $j\ge0$ we will select a positive integer $n_j$ with
$$
v_2(v_2(n_j)+1)=j,
$$
with $[n_j]P\in T^\circ$, and with the normalized coefficients of $\Phi_{[n_j]P}$ within $2^{-j}$ of those of $\Phi_0$ at the real place and at the first $j$ primes. These conditions are decidable on each proposed integer by rational arithmetic. All the geometric data and formulas over $\mathbb Q$ are fixed finite data, independent of $j$.

To prove the search terminates, pull the finitely many proximity conditions back to neighborhoods of zero in $T(\mathbb R)$ and $T(\mathbb Q_p)$ by continuity. Each nonarchimedean neighborhood contains an open subgroup of the compact group of local points, for instance a sufficiently deep congruence subgroup. Hence there is an integer $L>0$ whose multiples of $P$ meet all the nonarchimedean requirements. Enlarge $L$ so that the closure of the cyclic subgroup generated by $[L]P$ in $T(\mathbb R)$ is connected. Indeed the original closure is a compact abelian Lie group, and multiplication by its finite component group order maps it onto its identity torus.

Choose $k\ge v_2(L)$ with $v_2(k+1)=j$, possible by taking $k+1$ to be an arbitrarily large odd multiple of $2^j$. Put $m=2^k L/2^{v_2(L)}$. The positive odd multiples of $[m]P$ are dense in the same real torus, since multiplication by each positive integer on a connected torus is surjective and positive multiples have the same closure as all multiples by compactness. Thus $n_j$ can be chosen as an odd multiple of $m$ meeting the real requirement too. All multiples of $m$ already meet the indicated nonarchimedean conditions.

Exhaustive search therefore computes $H_j=V(\Phi_{[n_j]P})$. The coefficient convergence follows for every fixed place, and
$$
X'\to H_j\text{ nonconstantly}\quad\Longleftrightarrow\quad n_j\in I
\quad\Longleftrightarrow\quad j\in K .
$$
This proves the theorem. $\square$

# Integer multiplication from copies of one variety inside a smooth hypersurface

For projective varieties $X,H$ and a field $k$, let $U(k)$ be the set of points of $H(k)$ lying on the image of a closed immersion $X_k\hookrightarrow H_k$ defined over $k$.

**Theorem.** There exist a smooth geometrically integral projective $X/\mathbb Q$, a smooth hypersurface $H/\mathbb Q$ of dimension at least four with ample canonical bundle, an abelian variety $T/\mathbb Q$ with a point $P$ of infinite order, and a closed immersion $\sigma:T^3\hookrightarrow H$ over $\mathbb Q$ such that for **every** field $k$ of characteristic zero,
$$
\sigma^{-1}U(k)=
\{([a]P,[b]P,[ab]P):a,b\in\mathbb Z\}.
$$
Through each of these marked points there is **exactly one image subvariety** isomorphic to $X$ even over an algebraic closure. That image is defined over $\mathbb Q$. Also every nonconstant morphism $X_k\to H_k$ is a closed immersion. The same predicate therefore results if one allows arbitrary nonconstant morphisms and asks that the point be on the image.

The field expanded by this one predicate on projective coordinates interprets the integer ring by positive existential formulas, uniformly in characteristic zero. Over $\mathbb C$ its positive existential theory is computably enumerable complete and its full first-order theory is computably many-one equivalent to true arithmetic.

This uses the theme of arithmetic from curves in David Ganz's [Undecidable connectivity by rational curves on a fixed smooth projective variety](https://hexagonmath.org/2612.00539v1). Here the test concerns a **single copy** of a fixed smooth variety. We give the projective bundle construction and its rigidity proof, and use Ganz's [low-genus confinement theorem](https://hexagonmath.org/2612.01836v1) to pass to one hypersurface.

## 1. A source with controlled maps

Use the constants
$$
r=4(13+4+2+6)=100,\qquad \ell=r+1,\qquad g=\ell+1.
$$
Choose an abelian variety $A/\mathbb Q$ of dimension $g$ with geometric endomorphism ring $\mathbb Z$ and with $P\in T(\mathbb Q)$ of infinite order for $T=\widehat A$. For existence, the Jacobian of $y^2=x^{2g+1}-x-1$ has this endomorphism ring by [Zarhin's theorem](https://arxiv.org/abs/math/9909052) and the [symmetric Galois group of the polynomial](https://kconrad.math.uconn.edu/blurbs/gradnumthy/galoisselmerpoly.pdf). Integer abscissae give infinitely many distinct point classes relative to infinity defined over extensions of degree at most two. Only finitely many are torsion since two distinct good primes bound their orders by reducing the prime-to-residue-characteristic parts into the groups over the respective quadratic residue field extensions. Twist the equation to make a chosen nontorsion point rational by multiplying $y^2$ by the value of the polynomial at its abscissa. Use the twisted Jacobian with its principal polarization.

Fix a symmetric ample line bundle $L$ over $\mathbb Q$ and use rigidifications at zero. Write $\xi_t$ for the bundle of class $t$ in $\operatorname{Pic}^0(A)$. We use the standard formulas $[a]^*L=L^{a^2}$ and $[a]^*\xi_t=\xi_{at}$ in line classes. Translations preserve each $\xi_t$ and change $L$ only by a degree-zero twist. Also $A$ is simple and has Picard number one by complete reducibility and the embedding of the rational Néron–Severi space into the rational endomorphism algebra via a polarization. See [Milne, Abelian Varieties](https://www.jmilne.org/math/CourseNotes/AV.pdf).

Let $G=A_5\times C_2$, with characteristic subgroup $J=[G,G]=A_5$. Its four-dimensional sum-zero permutation representation $U_0$ on five letters has no one-dimensional quotient even after taking direct sums over $\mathbb C$, since $A_5$ is perfect and the only invariant linear functions on the permutation representation are multiples of the coordinate sum.

Choose a smooth projective $\ell$-fold $Z/\mathbb Q$ with a free $G$-action, a rational point $z_0$, ample $K_Z$, Picard number one and simply connected complex manifold. Here are details of a Godeaux–Serre construction with the point. Use many copies of the regular representation so every projective fixed locus of a nonidentity element has codimension exceeding $\ell$. Pick a rational point $z_0$ with free orbit. Cut by general invariant hypersurfaces through that orbit of sufficiently high degree divisible by $|G|$. The invariant system is base point free off the orbit, since one can take products of translates of forms vanishing on the orbit and avoiding any other given orbit. At $z_0$ arbitrary first derivatives are possible by prescribing first jets there, zero first jets at the other orbit points, and summing translates. High-degree interpolation on this finite scheme permits these prescriptions. Thus Bertini, independence of the prescribed derivatives and dimension counting give a smooth complete intersection avoiding every nontrivial fixed locus. The open choices contain rational points. Lefschetz gives connectedness, simple connectivity and $H^2(Z,\mathbb Z)=\mathbb Z$, and adjunction gives ampleness. Write $S=Z/G$.

## 2. Encoding the equation $x_1x_2=x_0x_3$

On $B=A^4$ with projections $p_0,\ldots,p_3$ write $D=p_0^*L$ and
$$
J_{ij}=(p_i+p_j)^*L\otimes(p_i^*L)^{-1}\otimes(p_j^*L)^{-1},
\qquad R=J_{12}\otimes J_{03}^{-1}.
$$
On a map $f:A\to B$ of the form $f(z)=(c_i+[x_i]z)_i$ the numerical class of $f^*R$ is $2(x_1x_2-x_0x_3)c_1(L)$. With zero translations this equality holds for the corresponding powers of $L$ as actual line classes.

For $t=(t_1,t_2,t_3)\in T^3$ take rank $r$ bundles
$$
\begin{aligned}
V={}&\left(\mathcal O^{\oplus13}\oplus L^{\oplus4}
\oplus\bigoplus_{\pm}(L\otimes\xi_{\pm P})
\oplus\bigoplus_{i=1}^3(L^{i+1})^{\oplus2}\right)\otimes U_0,\\
W_t={}&\left(\mathcal O^{\oplus13}\oplus D^{\oplus3}
\oplus(D\otimes R)
\oplus\bigoplus_{\pm}(D\otimes p_0^*\xi_{\pm P})\right.\\
&\hspace{12mm}\left.\oplus\bigoplus_{i=1}^3\bigoplus_{\pm}
(D^{i+1}\otimes p_i^*\xi_{\pm P}\otimes p_0^*\xi_{\mp t_i})\right)\otimes U_0.
\end{aligned}
$$
The subgroup $J$ acts on $U_0$ alone. The involution inverts the base abelian coordinates, leaves $t$ unchanged and exchanges the indicated pairs, including each pair of identical higher powers in $V$. On unpaired terms use symmetric structures. Rigidification ensures that the exchanges square to the identity. The Poincaré bundle supplies this construction algebraically over $T^3$.

Use projective bundles of one-dimensional quotients. Put
$$
M=\mathbb P_A(V),\quad N_t=\mathbb P_B(W_t),\quad
X=(Z\times M)/G,\quad Y_t=(Z\times N_t)/G .
$$
The actions on the products are free. The family of the $Y_t$ has smooth projective total space $Y$, with map to $T^3$. The quotients $X,Y_t$ map to $S$ and become products over $Z$. There are no $J$-fixed points on $N_t$. The section $\sigma:T^3\to Y$ uses $z_0$, zero in $B$ and a fixed rational line quotient from the first trivial block. It is a closed immersion by separatedness.

## 3. Why all nonconstant maps see the arithmetic

Work over $\mathbb C$. All holomorphic one-forms on $Z\times M$ come from $A$ and inversion negates them. Hence $X$ has no nonzero holomorphic one-form and maps constantly to abelian varieties. A morphism $X\to Y$ lands in some $Y_t$.

Every map from $M$ to a projective variety of dimension below $g$ is constant. Indeed the pullback of an ample class is $k\zeta+\pi^*D'$ where $\zeta$ is the relative hyperplane class, $\pi:M\to A$, $k\ge0$ and $D'$ is nef by restricting to a trivial quotient section. The class $\zeta$ is nef since all summands are nef. Its top self-intersection is positive by the projective bundle formula, which integrates the complete homogeneous symmetric polynomial of degree $g$ in the Chern roots of $V$. Numerically these are nonnegative multiples of $c_1(L)$ with some positive. Thus $k>0$ is impossible by dimension. For $k=0$ the map factors through $A$, where every nonzero nef numerical class is ample. Similarly every map $Z\to N_t$ projects constantly to $B$ by simple connectivity, then constantly into the fiber $\mathbb P^{r-1}$ by Picard number one and $\ell>r-1$.

Consequently the projection of $X\to Y_t$ to $S$ induces a self-map of $S$ by constancy on the $M$ fibers. If this self-map is constant, the original map lands in $N_t$ and projects constantly to $B$, then constantly into $\mathbb P^{r-1}$ by testing separately on $Z$ and $M$. Otherwise the self-map lifts after pullback to $Z$ to a nonconstant endomorphism of $Z$ by simple connectivity. This is finite by Picard number one. The ramification formula and ampleness of $K_Z$ make its numerical scaling at most one, so the integral degree is one. It is an automorphism normalizing $G$.

The lifted map on products is therefore $(z,m')\mapsto(\alpha(z),F(m'))$ for a normalizing automorphism $\alpha$ and a morphism $F:M\to N_t$, since each map $Z\to N_t$ is constant. The map $F$ intertwines the actions up to the induced automorphism of $G$. There is an induced $f:A\to B$ since maps from projective space to $B$ are constant and $M$ has a section. By rigidity and the endomorphism ring, $f$ has the form in Section 2. The fiber degree $k$ of $F$ must be positive. Otherwise $F$ factors through $A$, where $J$ acts trivially. Its image would be fixed by the characteristic subgroup $J$, impossible.

## 4. Comparing the line summands

Let $V_j$ be the line summands of $V$ and $W'_i$ the summands of $f^*W_t$. Write the pulled-back hyperplane bundle of the target as $\mathcal O_M(k)\otimes\pi^*C$. We claim equality of multisets
$$
\{W'_i\}=\{C\otimes V_j^k\}.
$$

Use degree against $c_1(L)^{g-1}$ and sort each list by increasing degree. A surviving coefficient of the output for $W'_i$ is a nonzero section of $C\otimes\prod_j V_j^{\nu_j}\otimes(W'_i)^{-1}$ with $\sum\nu_j=k$. It has nonnegative degree, with equality forcing triviality of its line class. Restrict to the first $h$ input coordinates. At least $h$ outputs survive, since fewer positive-degree forms have a projective common zero in those variables. Thus the sorted left degrees are bounded termwise by the right degrees. The sums agree by cutting the base with a smooth complete intersection curve of ample multiples of $L$ and pulling back the projective bundle relation $\eta^r=\eta^{r-1}c_1(f^*W_t)$ on that curve. Substitution of $k\zeta+c_1(C)$ for the hyperplane class $\eta$ and integration give $\deg f^*W_t=k\deg V+r\deg C$. Hence the degrees agree termwise.

For a line class of multiplicity $h$ in $V$, restrict to its $h$ coordinates and the $j$ coordinates of strictly lower degree. At least $h+j$ outputs survive, at most $j$ of lower corresponding degree. The others must use only the $h$ chosen variables by the degree inequality, and their coefficient line classes are trivial. So the predicted class occurs at least $h$ times. Distinct classes in $V$ have distinct $k$th powers since $P$ has infinite order. This proves the multiset identity.

The $52$ trivial slots on both sides before twisting force $C$ trivial since $52>r/2$. All degree-zero positions are filled. The twelve copies of $f^*D$ must match $L^k$, since every other positive-degree class on the right has multiplicity at most eight. Thus $x_0^2=k$. The two classes differing from this by $\xi_{\pm x_0 P}$ must match the twists by $\xi_{\pm kP}$, giving $|x_0|=k$. Hence $k=1$, $x_0=\pm1$. Matching the degree $i+1$ blocks, in units of $\deg L$, now gives
$$
x_i P=x_0 t_i \qquad(i=1,2,3).
$$
The remaining $D\otimes R$ slot forces $x_1 x_2=x_0 x_3$. Thus $t$ has exactly the asserted integer multiplication form.

The map $p_0 f$ is an automorphism, and fiber degree one gives an isomorphism to the pulled-back projective bundle. Hence $F$ is a closed immersion, as is the original map by étale descent. Its image upstairs is the product of $Z$ with the full projective bundle over $f(A)$. If the image contains $\sigma(t)$, then $f(A)$ contains zero, because every lift of that point has zero base coordinate. The translated graph $f(A)$ is therefore the subgroup graph with slopes $x_i/x_0$. These integers are determined by $t$ since $P$ has infinite order. This proves uniqueness of the image through the marked point.

Conversely for $t=([a]P,[b]P,[ab]P)$ take slopes $(1,a,b,ab)$ and zero translations. The pullback $f^*W_t$ agrees with $V$ by the displayed formulas, matching paired summands and the representation factors. Rigidified line isomorphisms respect inversion by uniqueness. This gives an equivariant closed immersion over $\mathbb Q$, which descends after taking its product with the identity on $Z$. Its image contains $\sigma(t)$.

## 5. A fixed hypersurface and the interpretation

Embed $Y$ in projective space over $\mathbb Q$. Fix a very ample bundle on $X$ and bound the genus of general smooth complete intersection curves cut out by its hyperplanes by $g_0\ge1$. By [Ganz, Theorem 1.1(i)](https://hexagonmath.org/2612.01836v1), after linear enlargement there is a smooth hypersurface $H$ over $\mathbb Q$ containing $Y$, of dimension at least four and degree larger than the ambient dimension plus one, with every geometric integral curve outside $Y$ of geometric genus greater than $g_0$. This uses only the unconditional curve assertion of that preprint. As in its Proposition 6.6, every nonconstant map $X\to H$ factors through $Y$. Indeed a hyperplane pulled back from the positive-dimensional image gives a nonzero effective divisor, of positive degree on general test curves. Their images have geometric genus at most $g_0$ by Riemann–Hurwitz. The test curves sweep a dense subset and $X$ is reduced. Adjunction gives ampleness of $K_H$.

A morphism and a marked point over any characteristic-zero field descend to a finitely generated field over $\mathbb Q$, embeddable in $\mathbb C$. Closed immersion, positive image dimension and equality of closed images can be checked after field extension. The converse witnesses already exist over $\mathbb Q$. This proves the geometric assertions, writing $\sigma$ also for the composite into $H$.

In the language of fields with the predicate for $U$ on homogeneous coordinates, the graph of integer multiplication on the codes $[a]P$ is given by $U(\sigma(t_1,t_2,t_3))$. Projection to a coordinate gives the domain, addition is the group law, and the constants are zero and $P$. These fixed algebraic data are defined over $\mathbb Q$, so their graphs and charts have positive existential descriptions using inverses for nonvanishing. This proves the uniform interpretation. The Davis–Putnam–Robinson–Matiyasevich theorem gives hardness of the positive existential theory.

For completeness, $U$ over $\mathbb C$ is an effective countable union of constructible sets over $\mathbb Q$. Enumerate the graph Hilbert polynomials for morphisms $X\to H$, using the usual computable Hilbert scheme construction by Gotzmann regularity, the open where the first projection is an isomorphism, and positive degree against the fixed test polarization. Evaluate on the source and take constructible images by elimination. Equivalently one can enumerate finite lists of rational formulas on principal affine opens of $X$, checking by field quantifier elimination that the opens cover, the formulas land in $H$, agree on overlaps and take at least two distinct values. The unknown coefficients may be quantified. Every morphism has such a description by quasi-compactness. Over an algebraically closed field closed points suffice for these checks because $X$ is reduced. Nonconstant maps are exactly the relevant embeddings. Thus positive existential sentences are semidecided by enumerating witnesses for each positive occurrence and using field quantifier elimination.

Finally take a computable algebraically closed field of characteristic zero and countably infinite transcendence degree, for example an effective algebraic closure of a rational function field on countably many independent generators. Embed it in $\mathbb C$. Membership in the union above is absolute on its tuples by field quantifier elimination. The expanded fields are elementarily equivalent by finite back and forth on field-generated tuples. Isomorphisms between finitely generated subfields preserve every constructible test over $\mathbb Q$, hence also their union. They extend by one element in either direction by algebraic closedness and infinite transcendence degree. In the computable copy the predicate is computably enumerable, so replacing it by its arithmetic enumeration formula and quantifying over codes of elements translates each sentence effectively into arithmetic truth. Together with the interpretation this proves the asserted equivalences. $\square$

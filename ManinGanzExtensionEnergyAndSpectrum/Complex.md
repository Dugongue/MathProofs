# Undecidable extension of embeddings in a complete family of rational curves

## 1. The projective theorem

Let $E/\mathbb Q$ be the elliptic curve $y^2=x^3-x+1$, with origin $O$ and point $P=(1,1)$. Write $L=\mathcal O_E(O)$ and use the convention that $\mathbb P(V)$ parametrizes one-dimensional quotients. Fix the smooth projective surface
$$
S=\mathbb P_E(\mathcal O\oplus L),\qquad \pi:S\longrightarrow E,\qquad C=\pi^{-1}(O)\simeq\mathbb P^1 .
$$

**Theorem.** For any computably enumerable subset $A$ of the nonnegative integers there are a smooth geometrically integral projective variety $Y$ over $\mathbb Q$ and a closed immersion
$$
\iota:C\times E\hookrightarrow Y
$$
such that the following statements hold.

1. Over **every** characteristic-zero field $k$, the curve embedding $\iota_t=\iota(-,t)$ at $t\in E(k)$ extends to a morphism $S_k\to Y_k$ exactly for
$$
t\in\{[n]P:n\in A\}.
$$
Every extending morphism is a closed immersion. Over $\mathbb C$ the same conclusions hold for holomorphic maps.
2. Each $\iota_t$ extends to a locally closed algebraic embedding on a Zariski open neighborhood of $C$ in $S_k$. In particular every order of infinitesimal thickening in the source admits compatible extensions. Over $\mathbb C$ every $\iota_t$ extends to a smooth embedding of the entire surface. Smooth extensions can be chosen in a smooth family along any smooth parameter path.
3. The scheme of pairs $(t,F)$ with $F:S\to Y$ and $F|_C=\iota_t$ is a disjoint union of copies of a fixed affine space over $\mathbb Q$. Its projection to $E$ is constant on each such copy, even scheme-theoretically. The indexing set is given explicitly in §5.

The only varying datum in the decision problem is a point in one complete algebraic family. The curves are disjoint, algebraically equivalent, and have a common Hilbert polynomial under any fixed polarization. Taking $A$ computably enumerable complete gives a complete decision problem already on the effectively specified rational points $t=[n]P$. No hardness assumption about rational points is needed. The witnesses for a positive answer exist over $\mathbb Q$ even when extensions are sought over $\mathbb C$.

**Relation to earlier work.** [*The decidability frontier of Diophantine problems*, §7.2, in particular Lemma 7.7 and Theorem 7.12](https://hexagonmath.org/pdf/2612.00860v1#page=85) uses elliptic line bundles to encode integral quadratics, with a variable smooth affine surface, a quasi-affine target, and agreement between continuous and regular existence. Here the quadratic constraints arise from comparing two projective rulings. The decisive parameter lies in $\operatorname{Pic}^0$, invisible to topological degree. This gives fixed projective source and target, a complete parameter curve and separation from smooth extension. For context on self-maps of ruled surfaces see [Nakayama](https://www.jstage.jst.go.jp/article/kyushujm/56/2/56_2_433/_article). This is a problem of extending a prescribed morphism. It gives no conclusion about isomorphism of projective varieties.

## 2. How to force equality of line bundles

Fix a basis of $L|_O$ to identify $C$ with $\mathbb P^1$. A line bundle $D$ on $E$ with a chosen basis at $O$ defines another ruled surface with the same marked fibre coordinates. The following observation controls every extension.

**Ruling lemma.** A morphism
$$
S\longrightarrow \mathbb P_E(\mathcal O\oplus D)
$$
over $E$ restricting to the identity in the marked coordinates exists exactly when $D\simeq L$. All such morphisms are isomorphisms. With the unique isomorphism $D\simeq L$ respecting the chosen bases, they are parametrized by the affine line $H^0(E,L(-O))$.

**Proof.** The degree on each projective line fibre is one by constancy of degree. The target tautological quotient therefore pulls back to $\mathcal O_S(1)\otimes\pi^*M$ for some line bundle $M$ on $E$, by the projective bundle formula. Adjunction gives a map
$$
\mathcal O\oplus D\longrightarrow(\mathcal O\oplus L)\otimes M.
$$
It is an isomorphism, since on every fibre the two linear forms have no common zero. The diagonal entries are sections of $M$ and $LM D^{-1}$, both nonzero at $O$. Taking determinants shows that their line bundles have opposite degrees. As both sections are nonzero, both degrees vanish and both sections are nowhere vanishing. Thus $M$ is trivial and $D\simeq L$. Normalize the first entry to one and use the basis-preserving identification for the second one. The upper right entry vanishes since $H^0(E,L^{-1})=0$. The lower left entry can be any section of $L$ vanishing at $O$. Conversely every such triangular matrix works. $\square$

The same argument works over $E\times B$ for a test scheme $B$, with $L$ pulled back and with $D$ rigidified along $O\times B$. For the projective bundle formula, after untwisting fibre degree one the evaluation from the pullback of the direct image is an isomorphism by cohomology and base change on projective lines. The matrix is invertible on every geometric fibre, hence invertible. Both diagonal entries are nowhere vanishing by the argument on geometric fibres of $E\times B\to B$. Thus $D\simeq L$ as rigidified bundles on $E\times B$, and the lower left sections are represented by the same affine line after base change. This includes nonreduced $B$.

## 3. The arithmetic rows

We recall the elliptic facts to specify exactly the integral lattice being used. The $j$-invariant is $-6912/23$, which is not an algebraic integer, so $E$ has no complex multiplication. Hence its geometric endomorphisms are the integer multiplications. The duplication law gives $[2]P=(-1,1)$ and $[4]P=(3,-5)$. The latter point violates the divisibility condition of Nagell–Lutz since $25$ does not divide $4(-1)^3+27$. Thus $P$ has infinite order. The same curve appears in [the elliptic construction in §7.2](https://hexagonmath.org/pdf/2612.00860v1#page=85). These facts over $\mathbb C$ apply to arbitrary characteristic-zero fields by descent of each individual morphism to a finitely generated subfield and embedding it in $\mathbb C$.

Use a product $E^N$ with coordinate projections $p_i$. On it put
$$
D_i=p_i^*L,\qquad
B_{ij}=(p_i+p_j)^*L\otimes D_i^{-1}\otimes D_j^{-1}\quad (i\ne j).
$$
Write line bundle products multiplicatively. For the map $z\mapsto ([x_i]z)_i$ with integer slopes, the pullbacks of $D_i,B_{ij}$ are respectively $L^{x_i^2},L^{2x_i x_j}$. Indeed $[m]^*L\simeq L^{m^2}$ by the divisor description of the group law, since the $m$-torsion points sum to $O$ for $m\ne0$, and the constant case is immediate. These isomorphisms hold over $\mathbb Q$ since a geometrically trivial line bundle here has a nowhere vanishing section by base change for global sections.

For any integral homogeneous quadratic $Q(x)$ there is consequently a specified line bundle $B(Q)$ pulling back to $L^{2Q(x)}$. Use $D_i^2$ for $x_i^2$ and $B_{ij}$ for $x_ix_j$, taking products with the indicated integer exponents. There is also an exact translation formula. Write $\xi_a=\mathcal O_E([a]-[O])$ in $\operatorname{Pic}^0(E)$. If the two coordinates are the constant $a$ and the variable $[m]z$, then
$$
B_{ij}\big|_{(a,[m]z)}\simeq \xi_{-[m]a}.
\tag{1}
$$
Indeed translation by $a$ pulls $L$ back to $L\otimes\xi_{-a}$, and $[m]^*$ on the dual elliptic curve is $[m]$. The factor from the constant coordinate has trivial class. Formula (1) holds for varying $a$ in the relative Picard functor by the identification $E\simeq\operatorname{Pic}^0_{E/\mathbb Q}$. In particular the formula respects infinitesimal parameters. See also [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf) for duality and the theorem of the square.

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), with four squares for nonnegativity, take a polynomial $R(u,w)$ with integer coefficients such that
$$
\{u\in\mathbb Z\mid\exists w\in\mathbb Z^s,\ R(u,w)=0\}=A.
$$
Require nonnegativity also of $u$ in this representation. Replace the calculation of $R$ by addition and multiplication gates, with a new variable for each intermediate result. Use two extra coordinates $x_0,x_a$ and homogenize the equations to quadratics $Q_j(x)=0$. For example multiplication becomes $x_i x_l-x_k x_0=0$, and a constant gate with value $h$ becomes $x_kx_0-hx_ax_0=0$. No gate takes $x_0$ as an input. The final output variable times $x_0$ is required to vanish. With $x_a=x_0=\pm1$, division of all coordinates by $x_0$ recovers exactly the original calculation, with uniquely determined intermediate gates. Denote the input coordinate by $x_u$. The reason for using $x_a$ is that all $Q_j$ now vanish when only $x_0$ is nonzero. The condition $x_a=x_0$ will be imposed solely in degree zero of the Picard group.

## 4. The projective construction

Take one elliptic factor per gate or variable, including $0$, and two further factors $c,d$. Thus $N$ is fixed. The rows are the following list of line bundles $D$ on $E^N$.
$$
\begin{array}{c|l}
\text{row}&D\\ \hline
\text{unit}&D_0\\
\text{gates}&D_0 B(Q_j)\quad\text{for each }j\\
\text{constant coordinate}&D_0 D_c^2\\
\text{copy of the unit}&D_0 B_{ca} B_{c0}^{-1}\\
\text{input}&D_0 B_{cu}B_{d0}^{-1}.
\end{array}
\tag{2}
$$
Let $r$ be the number of rows. Take $Y$ to be the fibre product over $E^N$ of all $\mathbb P_{E^N}(\mathcal O\oplus D)$ from (2), with projection $p$. This is smooth projective and geometrically integral.

Define a closed immersion $\beta:E\to E^N$ by putting $P,t$ in coordinates $c,d$ and $O$ in all other coordinates. Every row pulls back trivially along $\beta$. For the last row this follows because the bundle $B_{d0}$ restricts trivially along the axis with coordinate $0$ fixed at $O$. Choose trivializations over $\mathbb Q$. They identify $\beta^*Y$ with $E\times(\mathbb P^1)^r$. The immersion $\iota$ is given there by the diagonal in the projective lines. This construction works over the entire elliptic curve, with no exceptional parameter values.

Suppose $F$ extends $\iota_t$. Then $pF$ is constant on every ruling since abelian varieties contain no rational curves. Composing with a section of $\pi$ gives its factorization through $E$. A map between elliptic curves preserving the origin is a homomorphism. Thus the base map is
$$
b_{x,t}(z)=\beta(t)+([x_i]z)_i\qquad(x\in\mathbb Z^N).
\tag{3}
$$
Each row now imposes $b_{x,t}^*D\simeq L$ by the ruling lemma, with the markings giving the required bases.

The unit row gives $x_0^2=1$. The gate rows give $Q_j(x)=0$. The constant-coordinate row has degree $1+2x_c^2$, forcing $x_c=0$. Its line bundle condition is then automatic. The copy row now imposes $[x_a-x_0]P=O$ by (1), hence $x_a=x_0$ by infinite order. The input row has degree $1-2x_dx_0$, forcing $x_d=0$. Here translations preserve the degree of a pulled-back line bundle along an elliptic homomorphism, also clear directly from the expression for $B_{ij}$. Both special coordinates are now constant in $z$. The remaining obstruction from the input row is exactly
$$
\xi_{-[x_u]P+[x_0]t}=1
\quad\Longleftrightarrow\quad
t=[x_u/x_0]P .
\tag{4}
$$
This uses (1), including its sign. Since $x_u/x_0\in A$, necessity follows. Conversely, a witness for $n\in A$ gives all the slopes with $x_a=x_0=1$, $x_c=x_d=0$ and $x_u=n$. At $t=[n]P$ every required line bundle is isomorphic to $L$. Using the marked bases, the ruling lemma constructs a morphism in each factor, hence an extension over the ground field.

The base map (3) is a closed immersion since projection onto coordinate $0$ is an isomorphism. The unit-row map is an isomorphism onto the corresponding ruling over this embedded base. The remaining maps form a graph over it. Thus every extension is a closed immersion. Over $\mathbb C$ algebraicity of holomorphic maps between these projective varieties follows from Chow's theorem on their graphs, or GAGA.

## 5. The full scheme of extensions

Let $\mathcal H$ represent pairs $(t,F)$ as in the theorem, using the fibre product of $E\to\operatorname{Hom}(C,Y)$ with restriction from $\operatorname{Hom}(S,Y)$. These Hom schemes are locally of finite type by the graph construction, see [Brion, *On automorphisms and endomorphisms of projective varieties*, §2](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/autend_final.pdf). We claim an isomorphism over $E$
$$
\mathcal H\simeq
\coprod_{\substack{n\in\mathbb Z,\ w\in\mathbb Z^s\\R(n,w)=0}}
\ \coprod_{\epsilon\in\{1,-1\}}\mathbb A_{\mathbb Q}^r,
\qquad \mathbb A^r\longmapsto [n]P.
\tag{5}
$$

To see that the slopes are locally constant in arbitrary families, choose a rational point of $C$ and subtract $\beta(t)$ from the base map. The pointed Hom scheme from $S$ to $E^N$ has the points (3) with translation removed. Its tangent space at each geometric point vanishes. Indeed a tangent vector is a section of the pullback of the target tangent bundle vanishing at the marked point. The bundle is trivial and global functions on the projective geometrically integral surface are constant. Thus the pointed scheme is a disjoint union of reduced rational points by local finite type and Nakayama's lemma, since all the indicated maps are defined over $\mathbb Q$.

On a piece with fixed slopes the degree tests in §4 hold fibrewise, and the only remaining base equation in the relative Picard scheme is $[x_0]t=[x_u]P$. The rigidification at $O$ removes all tensor factors coming from the test scheme. As $x_0=\pm1$, the equation cuts out a reduced rational point even on nonreduced test schemes. The relative ruling lemma supplies one free affine coordinate per row, independently. This proves (5). The sign records the common sign of the homogenized coordinates. In particular a first-order motion of $t$ with nonzero tangent admits no extension of the global map in that family.

For an infinite $A$ the image in $E$ is Zariski dense and countable over $\mathbb C$. It is not constructible. The infinitely many possible graph Hilbert polynomials are essential here. Each individual finite-type part of the Hom scheme has constructible image.

## 6. Local and smooth extensions

For arbitrary $t$ take the base embedding (3) with slope one in coordinate $0$ and zero elsewhere. All $Q_j$ vanish there by the separate constant coordinate $x_a$, and the copy and input rows have only degree-zero discrepancies from $L$. Thus each of the pulled-back rows has degree one regardless of whether $A$ is empty. On some common Zariski open neighborhood of $O$ in $E_k$ they are all isomorphic to $L$ with the given identifications at $O$, simply by local triviality. The graph construction gives the desired local embedding, and restriction gives compatible maps on every finite thickening.

Over the real surface $E(\mathbb C)$, smooth complex line bundles are classified by their first Chern classes. Thus the degree-one identifications exist globally in the smooth category, and can be adjusted at $O$ by constant scalars. For a smooth path of parameters the same reasoning works over $E(\mathbb C)\times[0,1]$, which retracts to one slice. The correction scalars depend smoothly on the path parameter. This yields a smooth isotopy of embeddings extending the prescribed one on $C$. This completes the theorem.

## 7. No computable bound on graph degree

Take $A$ computably enumerable complete. There is no computable upper bound in $n$ for the smallest graph degree of an extension of $\iota_{[n]P}$ on the yes instances. This holds with fixed polarizations.

Indeed let $H$ on $Y$ be the tensor product of a very ample bundle with $p^*$ of the exterior product of $L^3$ on the elliptic factors. For the section $\sigma$ of $S$ determined by the quotient onto $\mathcal O$, every extension satisfies
$$
\deg(\sigma^*F^*H)\ \ge\ 3\sum_i x_i^2.
$$
Choose a very ample divisor $J$ on $S$ with $J-\sigma(E)$ ample. The graph degree in the product polarization is
$$
(J+F^*H)^2\ \ge\ 2J\cdot F^*H\ \ge\ 2\deg(\sigma^*F^*H).
$$
Thus a bound would give a finite box of integer slopes to test by the explicit equations in §4. This would decide $A$. Any other fixed very ample polarization on the product gives the same conclusion by domination up to a fixed positive tensor power and positivity on the graph.

By contrast, the marked curves lie in one flat projective family of fixed degree. All arithmetic variation enters through degree-zero line bundles, even though the cost of a global extension is visible in ordinary projective degree.

## 8. Images of curves under idempotent endomorphisms

There is also a question internal to a single endomorphism monoid. Choose $A$ computably enumerable complete with $0\in A$. In the fixed smooth projective variety $Z=S\times Y$ take the disjoint curves
$$
\Gamma_t=\{(c,\iota_t(c)):c\in C\},\qquad \Gamma_*=\Gamma_O .
$$
They again form a complete algebraic family, embedded as $C\times E$ in $Z$. For each $t$, the following are equivalent over any characteristic-zero field of definition.

* Some idempotent endomorphism of $Z$ carries $\Gamma_*$ onto $\Gamma_t$ setwise.
* Some endomorphism of $Z$ restricts to an isomorphism of $\Gamma_*$ onto $\Gamma_t$, with no parametrization prescribed.
* $t=[n]P$ for some $n\in A$.

Here an endomorphism is any morphism from the variety to itself. In the first condition the image is the entire curve, and no initial restriction on the degree of the map of curves is imposed.

**Proof.** An idempotent $U$ fixes every point of its image and hence restricts to the identity on the reduced curve $\Gamma_t$. For any ample bundle $H$ on $Z$, the degrees of $U^*H$ on $\Gamma_t$ and on $\Gamma_*$ agree by the family. If the map from $\Gamma_*$ has degree $d$, these degrees equal $\deg(H|_{\Gamma_t})$ and $d\deg(H|_{\Gamma_t})$. Thus $d=1$, proving the second condition.

For that condition fix an extension $G:S\to Y$ of $\iota_O$, available over $\mathbb Q$ by $0\in A$. Compose its graph with the given endomorphism and project to $Y$. We get a morphism $S\to Y$ restricting to $\iota_t\circ\alpha$ on $C$ for a single $\alpha\in\operatorname{PGL}_2$. Thus all rows have the same projective change of coordinates on the marked fibre.

In the unit row the line bundle $D$ on the base of $S$ has degree $q=x_0^2\ge0$. The isomorphism of §2 now gives $2\deg M=q-1$. Its column from $D$ is nonzero, so $q\le 1+\deg M$, forcing $q\le1$. Parity gives $q=1$. The matrix entry from $D$ to $M$ must vanish by degree, so both diagonal entries are nonzero on the marked fibre. Since every row uses the same projective coordinate change there, both diagonal entries are nonzero on that fibre for every row. The degree and trivialization argument in §2 therefore still forces $D\simeq L$ for each pulled-back row. Section 4 gives the third condition.

Finally if $F$ extends $\iota_t$, the map $(s,y)\mapsto(s,F(s))$ is idempotent and has the required image on $\Gamma_*$. $\square$

Consequently even deciding this setwise image question for retractions of one smooth projective variety is computably enumerable complete on $t=[n]P$. Every parameter admits a smooth idempotent with the required image by §6.

## 9. One equation in a fixed projective endomorphism monoid

The variable input can even be a word in three fixed endomorphisms. Continue with $0\in A$. Set $V=S\times Y\times E$, and choose a nonconstant morphism $h:E\to C\simeq\mathbb P^1$ over $\mathbb Q$, for instance the elliptic $x$-coordinate. Write $a(s)=h(\pi(s))\in C\subset S$. Define the following elements of the monoid of regular self-maps, with multiplication given by composition.
$$
\begin{aligned}
T(s,y,t)&=(s,y,t+P),\\
R(s,y,t)&=(s,y,O),\\
H(s,y,t)&=(a(s),\iota_t(a(s)),O).
\end{aligned}
$$
Here $T$ is an automorphism, and $R$ is idempotent. For $n\ge0$ the single equation in one unknown
$$
UHR=HT^nR
\tag{6}
$$
has a solution in $\operatorname{End}(V)$ exactly when $n\in A$. We may also require $U^2=U$.

Indeed $a$ is surjective, so (6) prescribes $U$ on the entire graph $\Gamma_*\times\{O\}$, with image $\Gamma_{[n]P}\times\{O\}$ in the prescribed parametrization. Composing $s\mapsto(s,G(s),O)$ from §8 with $U$ and projecting to $Y$ gives an extension of $\iota_{[n]P}$. Conversely such an extension $F$ gives the idempotent $U(s,y,t)=(s,F(s),O)$.

Thus membership in the principal left ideal generated by $HR$ is computably enumerable complete already on the words $HT^nR$. In fact the entire existential theory of the monoid with these three constants is computably enumerable complete over $\overline{\mathbb Q}$ or $\mathbb C$. For the upper bound enumerate finite descriptions of candidate morphisms over $\overline{\mathbb Q}$ in fixed projective embeddings. One may use finite affine principal-open covers of the source charts with lists of fractions defining the map to target charts. Coverage, nonvanishing of denominators, target equations, agreement, and equalities or disequalities between finite compositions are first-order tests over an algebraically closed field, so decidable by quantifier elimination. Any complex tuple of witnesses uses some finite chart data of this form. Leaving their finitely many coefficients as variables gives a first-order assertion with rational data true over $\mathbb C$, hence true over $\overline{\mathbb Q}$. Thus enumeration suffices for both fields. For (6) alone the equivalence with $n\in A$ works over every characteristic-zero field.

The multiplier $U$ ranges over the full monoid. No conclusion about membership with the multiplier restricted to the submonoid generated by the three constants is needed.

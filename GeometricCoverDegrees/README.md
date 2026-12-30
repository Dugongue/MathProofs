# An exact first degree for geometric covers of smooth extension schemes

Fix any prime $\ell\ge5$. One can impose arbitrary nested rational point tests on the successive linear extensions of a marked plane on one smooth rational cubic, while the least degree greater than one of a connected finite étale cover of **each geometric extension scheme** is exactly $\ell$. The schemes have trivial Albanese variety and index one. Their adelic points surviving full étale Brauer–Manin descent can be arranged regardless of the rational answers.

## 1. The precise field range

Let $F$ be a fixed finitely generated field of characteristic zero. Take a projective scheme $B$ over $\mathbb Q$ and arbitrary projective morphisms $Y_1,\ldots,Y_n\to B$. There are a smooth rational Fano cubic $C/\mathbb Q$ and a closed immersion of $B$ into a scheme of linear spaces $t\mapsto L_t$ on $C$. Write $I_k$ for the scheme of linear spaces in $C$ containing $L_t$ and having dimension $\dim L_t+k$. For $1\le k\le n$ the following conclusions hold.

* For **every** intermediate field $\mathbb Q\subseteq E\subseteq F$ and $t\in B(E)$,
$$
 I_k(t)(E)\ne\varnothing\quad\Longleftrightarrow\quad
 Y_j(t)(E)\ne\varnothing\ \text{for some }j\ge k.
$$
* On one open $U$ containing all real and all $F$-valued parameters, each $I_k$ is smooth projective, with geometrically integral fibres of arbitrarily large dimension and ample canonical bundle. There are no larger linear extensions.
* On each geometric fibre over $U$, the fundamental group is infinite, has a cyclic quotient of order $\ell$, and has no nontrivial finite quotient of order prime to $\ell$. Its least nontrivial connected finite étale cover degree is $\ell$. The Albanese variety is zero.
* For any number field $K$ and any $t\in U(K)$, the fibre has index one and a nonempty étale Brauer–Manin set.

One may include any finite list of finitely generated fields by taking a common finitely generated overfield. The field is fixed before choosing the cubic. We do not assert the rational point test over all number fields of a bounded degree with this cover constraint. The construction requires no height conjecture.

## 2. An auxiliary surface

We recall the abelian Beauville surface construction, as in González-Diez, Jones and Torres-Teigell, [*Beauville surfaces with abelian Beauville group*](https://arxiv.org/abs/1102.4552). Take a power $a=\ell^u$ with $u\ge1$, chosen large enough in §3, and the smooth Fermat curve
$$
 D: \quad X^a+Y^a=Z^a
$$
and the group scheme $G=\mu_a^2$ scaling the first two coordinates independently. Over the complex numbers identify its points with the free rank-two module over $\mathbb Z/a$. The quotient map $D\to\mathbb P^1$ is given by $(X^a:Z^a)$. There are three branch values with stabilizers the two coordinate lines and the diagonal, as one sees by setting a coordinate equal to zero.

Precompose the action on a second copy of $D$ by a matrix over $\mathbb Z/a$ whose reduction modulo $\ell$ separates the two triples of stabilizer lines. Modulo $\ell$ there are at least six lines available and the projective linear group acts transitively on ordered triples of distinct lines. Lift the matrix arbitrarily. Every pair of stabilizer generators from opposite triples has determinant a unit, so the cyclic subgroups have trivial intersection. The matrix acts on $G$ by monomials over $\mathbb Q$. Thus the diagonal action on $D\times D$ is free and the quotient
$$
 S=(D\times D)/G
$$
is smooth projective and geometrically integral over $\mathbb Q$, with the product mapping to it by a finite étale torsor. It has a rational point from $(1:0:1)$ on each copy. Its canonical bundle is ample by finite pullback, since $D$ has genus $(a-1)(a-2)/2>1$. It has no geometric rational curves since a map from a projective line lifts through the étale cover and then has constant projections by Riemann–Hurwitz.

## 3. Finiteness over the fixed field

For every number field $K$, the set $S(K)$ is finite. By [Chevalley–Weil](https://arxiv.org/abs/2104.05664), all the points lift to $D\times D$ over one finite extension of $K$. Indeed the covering spreads to a finite étale cover of proper models away from finitely many primes, so the residue fields upstairs have bounded degree and ramification confined to that finite set. Hermite–Minkowski gives the assertion. Now use [Faltings' finiteness theorem for curves](https://math.uchicago.edu/~drinfeld/Deligne%27s_conjecture_Manin_conf/Faltings_argument/Faltings.pdf).

Here are details extending this conclusion to $F$. Take a smooth projective geometrically integral model $V$ over the number field of constants of $F$. Write $K$ for that constant field. Every rational map $V\dashrightarrow S$ extends to a morphism. Indeed resolve the indeterminacy by successive blowups in smooth centres. The map at each step descends through the last blowup since its projective-space fibres map constantly. For descent, shrink about a fibre so its image lies in one affine open of the target, using properness, and use that the direct image of the structure sheaf under the blowup is the structure sheaf. Apply this successively.

If $V$ has positive dimension, take a smooth geometrically integral complete intersection curve $T$ over the algebraic closure cut by general very ample divisors, or $V$ itself in dimension one. Choose $a>2g(T)+1$ as well as $a\ge5$. For $\dim V=0$ the number field argument already suffices.

The two maps $S\to\mathbb P^1$ from the curve factors are jointly finite, since their composite with the finite surjection from $D\times D$ is finite and $S$ is proper. In either map, the pullback of each of $0,1,\infty$ is divisible as a divisor by $a$. Indeed this holds on $D\times D$ by the Fermat equation and descends by étaleness. The divided divisors are Cartier since $S$ is smooth.

A nonconstant morphism $V\to S$ would give a nonconstant map to $\mathbb P^1$ via one of the projections. It remains nonconstant on $T$, since a nonzero effective divisor pulled back from a general point has positive intersection with this curve class. Its degree $d$ is at least $a$, and the fibres over $0,1,\infty$ have at most $d/a$ distinct points each. Riemann–Hurwitz gives
$$
 2g(T)-2\ \ge\ -2d+3d(1-1/a)
             =d(1-3/a)\ \ge\ a-3 ,
$$
contradicting our choice of $a$. Consequently $S(F)=S(K)$, a finite set of algebraic points. This step is needed because finiteness alone would not rule out isolated nonconstant points over a function field.

## 4. The smallest geometric cover

Use complex topology. Write $G_0=G(\mathbb C)$. For the two factors put
$$
 \Delta_i=\langle x,y,z\mid x^a=y^a=z^a=xyz=1\rangle ,
 \qquad K_i=\ker(\Delta_i\to G_0),
$$
where the maps are the respective monodromies of the covers of the three-pointed projective line, after the chosen change of action. Here $K_i$ is the surface group of the Fermat curve. The fundamental group of the quotient is
$$
 \Gamma=\Delta_1\times_{G_0}\Delta_2 .
$$
For completeness, start with the punctured projective line. Its three peripheral loops have product one and each has monodromy of order $a$. Passing from the unramified cover to the compact curve kills exactly the conjugates of their $a$-th powers by van Kampen. The resulting group $\Delta_i$ can be viewed as homotopy classes of paths on $D$ from a base point to its translates, with concatenation using translation of the second path. Indeed this description holds before filling the punctures by path lifting, and filling kills exactly the stated loops. For the product quotient, lifting a loop gives a pair of these paths with the same translating element, since the action on the product is free. Conversely each such pair descends to a loop. This proves the formula.

Let $\phi: \Gamma\to H$ be a homomorphism to a finite group of order prime to $\ell$. Regard $K_i$ as the subgroup supported on one coordinate. Its intersection $N_i$ with $\ker\phi$ is normal in $\Delta_i$ by surjectivity of the projection of the fibre product. The group $\Delta_i/N_i$ is an extension of $G_0$ by $H_i=K_i/N_i$, a subgroup of $H$. A Sylow $\ell$-subgroup maps isomorphically to $G_0$ by the orders. Its action by conjugation on $H_i$ is trivial. Indeed the whole conjugation action of $\Delta_i/N_i$ on $H_i$ has image of order prime to $\ell$, because every element lifts to $\Gamma$ and acts on $\phi(K_i)$ by conjugation in $\phi(\Gamma)$. Thus the extension is a direct product $H_i\times G_0$. But $\Delta_i$ is generated by elements of $\ell$-power order. Projection to $H_i$ must be trivial. This holds for both $i$, so $\phi$ factors through $G_0$ and is trivial.

The same conclusion holds for every positive finite power of $\Gamma$. A connected finite cover of degree $1<d<\ell$ would yield a nontrivial transitive action into the symmetric group of order $d!$, impossible by the conclusion just proved. The surjection onto $G_0$ gives a cyclic quotient of order $\ell$. Moreover the profinite completion is infinite since the finite-index subgroup $K_1\times K_2$ has arbitrarily large finite quotients, whose kernels have finite-index cores in $\Gamma$. Comparison of topological and étale covers gives the claimed exact degree for powers of $S$ geometrically. The Albanese is trivial since a positive first Betti number would imply a cyclic quotient of prime order different from $\ell$.

## 5. Transferring the arithmetic tests and the degree bound

Apply [Smooth extensions, §§3–6](../SmoothExtensions/README.md) with the following changes. Take $b$ to be the degree of $F$ over a purely transcendental subfield generated by a transcendence basis over $\mathbb Q$. In place of a product of curves take
$$
 A=S^r,\qquad R=\dim A=2r
$$
with $R$ arbitrarily large. Let $T$ be the finite reduced subscheme over $\mathbb Q$ formed by the Galois orbits of $A(K)$ for the constant field $K$ of §3. Mark the rational point $a_0$ supplied by §2 in each factor. Every $F$-point belongs to $T$. This remains true over every subfield $E$ in the theorem by faithful flatness.

For clarity, the construction places the disjoint unions of the $Y_j$ for $j\ge k$ into a common projective space and adds a finite locally soluble scheme of coprime point degrees exceeding $b$ to the last block. The finite scheme has no $F$-point by the degree bound on constants. An $m$ by $n$ matrix on $A\times\mathbb P^N$, depending on the base, encodes the successive equations in disjoint row blocks at $a_0$ and has full column rank at the remaining points of $T$. At $a_0$ its kernel is spanned by an initial segment of the coordinate vectors. The incidence where a $k$-space lies in this kernel is precisely the $k$-th linear extension scheme in the cited construction. The stated point test follows since only the slice at $a_0$ can contribute over $E$. The open of smoothness contains all $F$-points by the perturbation argument for $b$ there and so also contains all $E$-points. This use of $b$ does not require that each intermediate field have such a presentation of degree at most $b$.

The geometric argument needs first-jet interpolation on the finite set in the smooth $R$-fold $A$ and the inequality $R-mn>N+n^2+5$. Both are available by taking enough factors and high powers of a very ample bundle. The canonical bundle of $A$ is ample. The Morse and Lefschetz comparison of [§5 there](../SmoothExtensions/README.md) uses only smooth projectivity of $A$ and positivity of the chosen bundle on it, also after finite étale pullback. It identifies the geometric fundamental group of every incidence fibre with that of $A$ and gives the Brauer comparison after all those pullbacks. Thus §4 applies to each geometric fibre, including after passage to arbitrary algebraically closed extensions of characteristic zero. The Albanese conclusion follows as for $A$.

The finite scheme in the last block gives local points and index one at every level after any number field extension at good parameters. Its adelic points project to $a_0$. For each finite étale torsor, the fundamental group comparison makes it a pullback from $A$. Twist by the fibre at $a_0$ and lift the adele over a fixed rational lift of $a_0$. The Brauer comparison on that component gives orthogonality by reciprocity. This proves the asserted survival under full étale Brauer–Manin descent, even for torsors of orders divisible by $\ell$.

## 6. A simply connected first level

The decision consequences of [Smooth extensions, §§7–8](../SmoothExtensions/README.md) apply over the rationals with the same external arithmetic inputs. In particular one may give the first extension test by simultaneous rational solubility of a fixed number of variable smooth cubic hypersurfaces and the second by a computably enumerable complete membership test on a soluble slice. The exact first cover degree $\ell$ then holds at **both** levels, and at all additional prescribed levels.

There is also a choice with **no** nontrivial connected geometric étale cover at the first level and first cover degree $\ell$ at every higher level. For this choice take the first rational test always positive, for example by fixing soluble cubic inputs. Adjoin an isolated rational section to the first incidence scheme in its quadratic embedding and apply the quadratic confinement construction as in §8 there, followed by the simultaneous cubic construction. The resulting first extension scheme is a smooth complete intersection of quadrics of dimension at least four with a rational point, so is geometrically simply connected by Lefschetz. Confinement in the given embedding preserves the schemes of all positive-dimensional linear spaces, so every $I_k$ for $k\ge2$ is unchanged on the common good open. This variant retains all rational parameters. In particular the undecidable second test can be realized on schemes with arbitrarily large least geometric cover degree even when the first scheme is simply connected.

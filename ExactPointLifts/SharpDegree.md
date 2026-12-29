# The sharp universal degree for étale lifting of bounded-degree points

Let $k$ be a number field and $d,N\ge1$. Let $X\subsetneq\mathbb P^N_k$ be any proper closed subscheme. A test field is an extension $E/k$ such that every finitely generated $k$-subalgebra of $E$ admits a $k$-homomorphism to an extension of $k$ of degree at most $d$. This includes extensions of degree at most $d$ over any purely transcendental extension, as explained in [Labelled points](LabelledPoints.md).

**Theorem.** There is a smooth projective geometrically integral $k$-variety $Y$ of general type and a dominant generically finite morphism
$$
 \pi:Y\longrightarrow\mathbb P^N_k,\qquad \deg\pi=d+2,
$$
inducing bijections $Y(E)\to X(E)$ and étale at all these points, simultaneously for all test fields. Its canonical volume can be arbitrarily large.

If $X(k)\ne\varnothing$, the degree is **minimal**, even just for the number field tests. For the empty set the minimal degree is $d+1$. In particular $d+2$ is the sharp universal bound, independent of the ambient dimension, equations and number field. We do not classify the minimum for every intermediate case.

The method refines [bounded-degree lifting](BoundedDegreeLift.md). A low-degree pencil on a curve replaces interpolation of high degree. To control pluricanonical sections we resolve the base ideal of a linear system before applying adjunction. This uses classical characteristic-zero principalization and resolution, in the setting of the anonymous project *gln*, [resolution statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean). The optimal-degree argument is not effective.

## 1. Lower bounds

Write $D$ for the generic degree. Over a rational point outside $X$ in the finite étale locus, a fibre of degree $D$ would supply a forbidden point if $D\le d$.

Suppose now $x\in X(k)$ and $y$ is its unique rational lift. Take a line through $x$ whose generic point lies in the finite étale locus, and complete the local ring of the line at $x$ to $k[[t]]$. In the generic finite étale fibre over $k((t))$ one degree-one factor is supplied by the étale lift through $y$. If $D=d+1$ there is a remaining factor of degree at most $d$. By properness its point extends over the valuation ring of that finite extension of $k((t))$. Its residue field has degree at most $d$ over $k$, so its special point must again be $y$ by the assumed bijection over that residue field. But the lift of this same base arc through $y$ over the extension ring is unique by étaleness and separatedness. Two distinct generic factors cannot supply it. This contradiction avoids a finiteness assumption over $x$.

For the empty set, take $n=d+1$ and a smooth cyclic cover
$$
 z^n=\varpi Q
$$
in the total space of $\mathcal O(m/n)$, where $m$ is a sufficiently large multiple of $n$ and $\varpi$ is a uniformizer at a finite place of $k$. We can arrange that the degree-$m$ branch form $Q$ has smooth geometric zero locus and reduction without projective zeros in any residue extension of degree at most $d$. Indeed choose $m$ also divisible by a prime $l>\max(d,N+1)$. Use over the residue field the norm of a linear form with independent coefficients in the degree-$l$ extension, raised to the power $m/l$. Independence persists after all the indicated residue extensions. Lifts with that reduction are Zariski dense, so we may impose smoothness. The cover is smooth and projective, and geometrically integral by Eisenstein at a reduced branch component. After any number field extension of degree at most $d$ normalize the projective coordinates at a place over the chosen place. Then $Q$ is a unit there, and the valuation of the right side lies between $1$ and $d$, impossible for an $n$-th power. The same exclusion holds for all test fields by specialization on affine charts. By the ramification formula the canonical divisor is the pullback of $\mathcal O((n-1)m/n-N-1)$, giving unbounded volume.


## 2. A primitive pencil with finitely many small points

Set $n=d+2$. We first construct a smooth projective geometrically integral curve $B$ with a degree-$n$ morphism $f:B\to\mathbb P^1$ that is geometrically primitive, meaning it has no nontrivial intermediate cover after extending constants to $\bar k$. Require also
$$
 g(B)>(n-1)(2d-1).
$$
Above $0$ prescribe a rational point $P_0$ and a single point of degree $n-1$, and above $\infty$ a single point of degree $n$, all unramified.

Take a general divisor of bidegree $(b,n)$ on the product of two projective lines, projecting to the first, with $b\ge 5$ sufficiently large and with these two prescribed binary forms as fibres. Such separable forms exist by Eisenstein. There is no identically zero fibre, and the divisor is smooth by Bertini and separability at the prescribed fibres. It is geometrically connected by ampleness and has genus $(b-1)(n-1)$. The cover is simply branched with distinct branch values for distinct ramification points. Indeed at any other given geometric base point the binary form is unrestricted, and forms with a triple root or two distinct double roots have codimension at least two, while the base point moves in dimension one. These open conditions can be met over the infinite field $k$. The geometric monodromy is transitive and generated by transpositions, since inertia generates over the projective line in characteristic zero. Hence it is the symmetric group and the pencil is primitive.

Every geometric map $B\to\mathbb P^1$ of positive degree $a\le2d$ factors through $f$. Otherwise by primitivity the pair of maps is birational onto its image, giving genus at most $(n-1)(a-1)$ by adjunction on the product of lines. In particular the gonality is $n$.

We claim there are only finitely many closed points of degree at most $d$. Suppose otherwise. The Abel map is injective on geometric effective divisors of degree $e\le d$ by gonality. Thus for some such $e$ the image $W_e$ in the Picard variety has infinitely many rational points. By Faltings's theorem on subvarieties of abelian varieties it contains a positive-dimensional translate $T$ of an abelian subvariety, working geometrically and identifying the Picard torsor by $P_0$. Choose $e$ minimal for the existence of such a translate. The unique divisors $D_x$ for $x\in T$ have no common point, since subtracting that point would give a translate in $W_{e-1}$.

For **every** $z\in T+T$ the divisors
$$
 D_x+D_{z-x}\qquad(x\in T)
$$
vary in $|z|$, since a fixed effective divisor has only finitely many subdivisors. They have no common point. Indeed, for any geometric point of $B$, the locus of $x$ for which $D_x$ contains it is closed by properness and is proper by minimality. Its union with the reflected locus cannot cover $T$. Thus $|z|$ contains a base-point-free pencil, by taking a second member avoiding the support of a first. This gives a map of degree $2e$ factoring through $f$. Since $2e<2n$, it is $f$ followed by an automorphism, so $z$ must be the class of $f^*\mathcal O(1)$. This is impossible as $z$ varies on a positive-dimensional translate. The finiteness conclusion for this bidegree also follows from [Smith and Vogt, *Low degree points on curves*, Theorem 2](https://arxiv.org/abs/1906.02328), since the self-intersection is $2bn$. Their argument likewise uses moving pencils from translates. We included the argument using primitivity to make clear why degree $d+2$ suffices here.


## 3. Keeping the pencil degree and removing unwanted small points

Choose a prime $r>n$. At a finite place of $k$ unramified in the fields of the finitely many small points of $B$, arrange that all their nonzero $f$-values are units at every place above it. This excludes only finitely many places, since there are no small points over infinity. With $\varpi\in k$ of valuation one there, use the map of projective lines
$$
 u(t)=t+t^r/\varpi .
$$
We may choose $\varpi$ so that $u$ and $f$ have disjoint branch loci. Infinity is unramified for $f$, and the finite critical values of $u$ are $(1-1/r)t$ with $t^{r-1}=-\varpi/r$, excluding only finitely many choices.

The fibre product $C=B\times_{f,\mathbb P^1,u}\mathbb P^1$ is smooth and geometrically integral by disjoint branching and coprime degrees, with no vertical components by finite flatness. The projection $g:C\to\mathbb P^1_t$ still has degree $n$ and is unramified over zero. Its genus is at least two by the other projection and Riemann–Hurwitz.

Any closed point of degree at most $d$ must map to a small point $b$ of $B$. If $a=f(b)\ne0$, then
$$
 t^r+\varpi t-\varpi a
$$
is Eisenstein over the residue field $k(b)$ at a place above the chosen place. Thus no such point exists. Over $P_0$ there is a single rational lift $P$ at $t=0$ and all the others have degree $r-1$, again by Eisenstein. Therefore $C(E)=\{P\}$ for every test field. Indeed any other point specializes on an affine open of $C\setminus\{P\}$ to a forbidden small point.


## 4. A degree-$n$ model

Write $L=g^*\mathcal O(1)$ and $t=s_1/s_0$ for the defining pencil. Choose a nonzero form $F$ of degree $m>N+1$ whose zeros on test fields are exactly $X(E)$. Use the norm of a combination of homogeneous generators as in [Section 2 of the bounded-degree proof](BoundedDegreeLift.md). Equality over number fields of relative degree at most $d$ suffices since failures specialize, including nonvanishing conditions. By raising the result to powers take $m$ arbitrarily large and divisible by a prime $l>\max(d,N+1)$.

On $A=\mathbb P^N\times C$ use
$$
 W : \qquad F s_0+Q s_1=0
$$
with $Q$ a general degree-$m$ form over $k$ having no projective zeros over any test field. Such forms are Zariski dense by the residue-field construction of Section 1, followed by specialization. More precisely all lifts of the indicated reduction are allowed, giving a Zariski dense set meeting any nonempty Zariski open.

Consider the linear system spanned by $Fs_0$ and all $Q s_1$. It has no fixed component and its rational map has image dimension $N+1$. Indeed off $Fs_1=0$ the monomial coordinates recover the projective point by Veronese, then the remaining coordinate recovers $g$. Thus by Bertini irreducibility in characteristic zero a general $W$ is geometrically integral, after normalizing the coefficient of $F s_0$ to one. Projection to projective space has generic degree exactly $\deg g=n$, by taking the divisor of a member of the pencil on the generic copy of $C$.

Resolve $W$ projectively to $Y$, preserving the smooth locus. Any $Y(E)$ point lies over $P$. In that fibre we have $F=0$ and the derivative in the curve direction is nonzero since $g$ is unramified at $P$ and $Q$ does not vanish there on test points. Consequently each such point of $W$ lifts uniquely to $Y$, with étale projection to projective space. This proves the point assertion.

## 5. Paying for singularities using a single fibre

For the volume estimate only, use another smooth projective model. Principalize the base ideal of the indicated linear system on $A$ by a smooth projective modification $\mu:\widetilde A\to A$, writing the pulled-back ideal as $\mathcal O(-G)$. The ideal contains the ideal of the divisor $H=(s_1=0)$ since the degree-$m$ forms generate at every projective point. Thus
$$
 0\le G\le\mu^*H .
$$
The transformed linear system is base-point-free, so its general member $\widetilde W$ is smooth by Bertini and is the strict transform of $W$. Indeed the general member contains no exceptional component since there are only finitely many exceptional divisors. These conditions are imposed when choosing $Q$ above.

The relative canonical divisor of $\mu$ is effective by the determinant of its differential. Adjunction on $\widetilde W$ therefore gives a divisor linearly equivalent to
$$
 K_{\widetilde W}-
 \left.\mu^*\big(K_A+[W]-H\big)\right|_{\widetilde W}
$$
which is effective, by restricting the sum of the relative canonical divisor and $\mu^*H-G$. The general member is not contained in its support. But the bundle inside the pullback is precisely
$$
 \mathcal O_{\mathbb P^N}(m-N-1)\boxtimes K_C ,
$$
since $H$ accounts for the whole pencil factor $L$. In particular, using even just a nonzero canonical section on $C$ and the generic degree of projection gives
$$
 \operatorname{vol}(K_Y)
 =\operatorname{vol}(K_{\widetilde W})
 \ \ge\ n(m-N-1)^N.
$$
Here we used birational invariance on smooth projective varieties and the volume formula for the nef pullback of an ample divisor under a generically finite map. This proves general type and unbounded volume. The auxiliary principalization need not preserve the smooth locus of $W$, which is why only its volume is used.


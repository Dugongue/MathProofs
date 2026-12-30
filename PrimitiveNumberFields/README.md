# Independent images over primitive number fields on a fixed smooth projective variety

We give a number-field counterpart to [Primitive multisections](../PrimitiveSections/README.md). The variable is a value of a morphism on a **fixed** smooth projective variety over $\mathbb Q$. A single such morphism can realize independently chosen computably enumerable images over specified primitive fields in every degree from two through a given bound. The prescribed images may include nonrational parameters. We also give a version for all subfields of a fixed number field.

## 1. Arithmetic input and statement

For each number field $E$ explicitly used to construct witnesses assume that $\mathbb Z$ is Diophantine in $E$. This is [Jaswal and Ryan, *Hilbert's tenth problem over every number field*, Theorem A and the paragraph following it](https://hexagonmath.org/pdf/2612.01489v1#page=2). Their general argument uses the number-field $abc$ inequality cited there. Their Theorem C treats totally real fields without that inequality. We use the stated integer definition as an external input, separately in finitely many fixed fields. We require no uniform formula over varying extensions and no bounded-degree height conjecture.

Fix integers $B\ge2$ and $m,n\ge1$. Let $\mathcal E$ be a finite list of pairwise nonisomorphic primitive number fields of degrees between two and $B$. Here primitive means that the only intermediate fields are $\mathbb Q$ and the field itself. Use the arithmetic input just for $E\in\mathcal E$. For every label $a=1,\ldots,m$ and field $E\in\mathcal E$ prescribe any nested lists
$$
 S_{a,1,E}\supseteq\cdots\supseteq S_{a,n,E}
 \quad\text{in }\mathbb P^1(E)
$$
of computably enumerable subsets invariant under $\operatorname{Aut}(E/\mathbb Q)$. We use rational coordinates in a fixed basis to encode elements of a number field. Automorphism invariance is necessary for a morphism defined over $\mathbb Q$.

There exist one smooth rational cubic over $\mathbb Q$, fixed rational marks $L_a$ on it, and morphisms
$$
 f_{a,j}: X_{a,j}\longrightarrow\mathbb P^1,\qquad
 X_{a,j}=\{\Lambda\supset L_a\mid
 \Lambda\text{ linear on the cubic},\ 
 \dim\Lambda=\dim L_a+j\}
$$
on the full extension schemes, agreeing on flags, with these properties.

1. Each $X_{a,j}$ is smooth projective geometrically integral of arbitrarily large dimension with ample canonical bundle. The morphisms are flat and surjective with geometrically connected fibres, smooth with geometrically integral fibres of ample canonical bundle over an open containing all real parameters and all closed parameters of degree at most $B$.
2. For every primitive number field $L$ of degree at most $B$ and greater than one,
$$
 f_{a,j}\big(X_{a,j}(L)\big)
 =\bigcup_{E\in\mathcal E}\ \bigcup_{\sigma: E\hookrightarrow L}
           \sigma(S_{a,j,E}) .
$$
   There are no rational points on $X_{a,j}$. In the formula every embedding is an isomorphism. Above each permitted value there are infinitely many closed points on $X_{a,j}$ of residue field isomorphic to $L$, with the indicated value under a choice of identification.
3. Every fibre over a number-field parameter has index one and points over all completions of its field of definition. The same holds for the total spaces after every number-field extension.
4. The diagrams for different $a$ are isomorphic over every completion of $\mathbb Q$, over the unchanged line. Corresponding total spaces have isomorphic integral Chow motives. So do corresponding smooth fibres over any common number-field parameter in the indicated open.

For $m=n=1$ these are simultaneous statements about one variety and one morphism. For example, the question whether an input rational parameter lifts over each chosen $E$ can have a separately specified computably enumerable degree of unsolvability. The input is the parameter, with the field and morphism fixed. This makes no assertion of undecidability for a single fixed yes-or-no instance.

## 2. Projective witnesses over one field

For a fixed $E$ and a chosen set $S\subset\mathbb P^1(E)$ the arithmetic input and the Davis–Putnam–Robinson–Matiyasevich theorem give affine polynomial witnesses over $E$ for its two affine charts. One can encode each rational basis coordinate by integer numerators and nonzero denominators, impose the integer definition and recover the field element by the basis expansion. Compactify the reduced graphs of the affine witnesses in a projective product over the parameter line, keeping the original graphs as opens. By [Poonen, *Existence of rational points on smooth projective varieties*, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) each such projective variety with its specified open admits a regular projective replacement whose **$E$-point image** in that variety is exactly the $E$-points of the open. Composing with the parameter projection and taking the disjoint union gives a projective morphism
$$
 V_S\longrightarrow\mathbb P^1_E,\qquad
 \operatorname{im}(V_S(E))=S .
$$
An empty witness can be represented by the empty scheme. We have made no assertion that the same image description holds after extending $E$.

View $V_S$ as a scheme over $\mathbb Q$ by composition with $\operatorname{Spec}E\to\operatorname{Spec}\mathbb Q$, retaining the map to $\mathbb P^1_{\mathbb Q}$. This is projective and keeps the $\operatorname{Spec}E$ coordinate. For any number field $L$ a lift chooses an embedding $E\hookrightarrow L$. If $L$ is primitive and $E\ne\mathbb Q$, the embedding is onto, so the $E$-point calculation is exactly what is needed.

## 3. Simultaneous geometry and smoothness at bounded-degree parameters

Use the groups, cosets $T_a$ and twisting homomorphisms of [Exact companions, §§2–3](../ExactCompanions/README.md) for degree bound $B$. After twisting by label $a$, among all coset schemes the only point accessible over a number field of degree at most $B$ is the unique rational coset in the matching $T_a$.

At level $i$ take the disjoint union over $a,E$ of
$$
 T_a\times V_{S_{a,i,E}}\times\mathbb P^1,
$$
with the action on the coset factor only. The final projective line is free. Add at the last level the common block $\mathbb P^1_t\times Z\times\mathbb P^1$ with trivial action, using [Towers, §2](../LinesAndFieldsOnCubics/Towers.md) with two distinct odd primes greater than $B$. The finite scheme $Z$ has points at every completion of $\mathbb Q$, has closed points of those two coprime degrees and has none of degree at most $B$.

Apply the matrix construction of [Fixed plane images, §§1–2](../FixedPlaneImages/README.md) with the bounded-degree auxiliary curve product and invariant forms of [Exact companions, §4](../ExactCompanions/README.md). We explain the extra control of nonrational parameter values. Write $A$ for the product of $R$ auxiliary curves, $T\subset A$ for its finite accessible subscheme and $o$ for the rational distinguished point. Every point of $A$ over a number field of degree at most $B$ belongs to $T$. Embed the blocks in disjoint projective coordinates $x\in\mathbb P^N$ over the line. At $o$ prescribe separate rows of the $j$-th column to cut out the union of all blocks of indices at least $j$. Take invariant equations by spanning orbit products of equations of a common degree as in the cited construction. This cuts out the indicated sets, which suffices for the point calculation. Pad degrees by complementary monomials. Invariant forms of a sufficiently divisible $x$ degree generate everywhere by orbit products of linear forms.

Choose a prime $p$. As in [Picard rank one confinement, §6](../PicardOneConfinement/README.md), choose a homogeneous form $P(t)$ of high even degree $e$ positive on real projective representatives and a unit on normalized integral representatives over all extensions of $\mathbb Q_p$ of degree at most $B$. Explicitly take a prime $\ell>B$, restrict the norm from $\mathbb F_{p^\ell}$ to the span of two independent basis vectors, and lift the polynomial to an integral $P_0$. Take
$$
 P(t)=\left(P_0(t)^2+p(t_0^{2\ell}+t_1^{2\ell})\right)^v
$$
with $v$ large. The residue field degree is at most $B$, so linear disjointness with the degree-$\ell$ extension proves the unit assertion. Pad the prescribed base degrees to $e$.

Use $r>\max(n,N+1)$ rows, enough for all prescriptions and full-rank auxiliary rows. Take the common $x$ degree greater than $N+1$, and then $R-rn>N+n^2+8$. First choose a matrix $G$ independent of $t$ with entries in a sufficiently positive bundle on $A$ times the indicated $x$ degree. Prescribe zero at $o$ and invariant full-rank columns in disjoint rows at all other points of $T$, with extra rows zero. General invariant choices make the incidences annihilating a $j$-plane of columns smooth of expected codimension $rj$ for all $j$. Indeed off $T$ the variations generate the equation bundle, since invariant forms have no common zero. At $o$ the derivatives in the $A$ directions vary freely at each $x$ and plane by interpolation. Their rank-loss cost $R-rj+1$ exceeds $N+j(n-j)$.

Begin with $P(t)G+\epsilon H$. At $o$ the matrix $H$ has the prescribed column equations. At the other slices it uses separate extra rows containing the invariant generators times both $t_0^e$ and $t_1^e$ for each column. Thus for nonzero $\epsilon$ those slices have full rank even at complex zeros of $P$. Take $\epsilon$ rational, nonzero and sufficiently small at both the real and the chosen finite place. After division by $P$, the coefficients of $H/P$ are bounded on real parameters by compactness and uniformly bounded on all the indicated local extensions by the unit assertion. Choose a principal open around $G$ in matrix coefficient space on which all fibre incidences have full derivative rank at their zeros. This exists by properness of the Jacobian failure incidence. The defining polynomial stays nonzero under the normalized perturbation at all indicated parameters, by continuity and the ultrametric inequality respectively. These conditions persist in a real and a $p$-adic neighbourhood in the affine space of matrices with fixed slice values, using the same bounds.

Finally vary the matrix with those values fixed to give smooth total spaces over $\mathbb Q$. The universal incidence off $T$ is generated as before. At $o$ the rank-loss cost in the $A$ derivatives still exceeds $1+N+j(n-j)$, counting the parameter too. Thus smooth total spaces of expected codimension hold on a dense Zariski open. Weak approximation in the affine coefficient space gives rational choices in this open and both neighbourhoods. Every number-field parameter of degree at most $B$ embeds at some place over $p$ into a local field of degree at most $B$. This proves the required fibre assertion before twisting, hence also after twisting by geometric invariance.

The remaining geometry follows from [Fixed plane images, §§3–4](../FixedPlaneImages/README.md). The connectedness estimate applies to the total spaces and smooth fibres with the stated bound on $R$, and the canonical bundle of the auxiliary curve product is nef. The positive twists in adjunction on the projective coordinates, parameter and Grassmannian give ampleness. Surjectivity follows from the common block, flatness from integrality over the smooth curve, and geometric connectedness of all fibres from Stein factorization and the geometrically integral generic fibre. After twisting, retain the parameter line in the high Veronese factor and degree one on the column factor. The [simultaneous realization](../LinesAndFieldsOnCubics/Simultaneous.md) over the disjoint union of the $m$ marks identifies the full extension schemes on one cubic by the projective bundle descent argument of the fixed plane construction.

## 4. Reading the fields

Every point over $L$ of degree at most $B$ must project to $o$ since the other accessible slices have full rank. The common block cannot contribute. The coset condition chooses the matching label and the disjoint columns require a block of index $i\ge j$. In a primitive field the embedding calculation of §2 applies. Nesting gives exactly the union in §1. Conversely every witness gives the coordinate flag through level $j$. Taking a primitive generator of $L/\mathbb Q$ and its rational translates in the free coordinate gives infinitely many closed points of exact residue field $L$ since the coordinate is retained and there are finitely many conjugate presentations per point. This argument applies also when the target parameter is rational.

The common block gives local points over every number-field completion by extension of scalars. Its two coprime point degrees give zero-cycles of the same degrees after base change, proving index one. The local isomorphisms and integral graph correspondences of [Exact companions, §4](../ExactCompanions/README.md) commute with the parameter maps, giving the stated comparisons for total spaces and smooth fibres. For smooth fibres over an extension field, restrict the same descent data to its absolute Galois group. The intertwining units still apply.

## 5. All primitive degrees with totally real witnesses

One may choose a totally real field of degree $d$ with normal closure of group $S_d$ for each $2\le d\le B$. We recall a construction to ensure that no special field existence hypothesis is needed. For $d\ge3$ prescribe at three distinct sufficiently large primes squarefree monic reductions with factorization types
$$
 (d),\qquad (d-1,1),\qquad (2,1,\ldots,1).
$$
For $d=2$ use just an irreducible reduction. Finite fields supply the required factors. Starting with $\prod_{\nu=1}^d(x-\nu N)$, correct the coefficients below the leading one by bounded integers using the Chinese remainder theorem, with a bound independent of $N$. Substituting $x=Ny$ and dividing by $N^d$ gives polynomials converging coefficientwise to $\prod_{\nu=1}^d(y-\nu)$. Sign changes on disjoint small intervals around its roots give $d$ distinct real roots for large $N$.

Irreducibility follows by reduction. Frobenius at the squarefree reductions gives a $(d-1)$-cycle fixing one letter and a transposition. Transitivity and that cycle give double transitivity, so conjugating the transposition gives all transpositions. The case $d=2$ is immediate. The field generated by one root is primitive by maximality of a point stabilizer. Its normal closure is totally real since the polynomial splits in $\mathbb R$ with all roots real.

Take the sets in §1 supported on rational parameters if desired. Then for each rational $t$ and each $2\le d\le B$ the existence of a degree-$d$ closed point in the fibre with primitive residue field is exactly the corresponding test, independently in all these degrees. Equivalently one can ask for a reduced rational cycle of degree $d$ with Galois action $S_d$ on its geometric points. The action forces a single primitive closed point, and every selected field has that action. This condition is stronger than merely having a rational point on the symmetric power, since a general effective cycle can have multiple constituents.

## 6. Every embedding-compatible image on a finite field lattice

There is another version allowing nonprimitive fields, rational parameters and nonrational parameters simultaneously. Fix a finite Galois number field $K/\mathbb Q$ and assume the integer definition only in $K$. For each intermediate $E$ prescribe computably enumerable subsets $S_{a,j,E}\subseteq\mathbb P^1(E)$, nested in $j$, with
$$
 \sigma(S_{a,j,E})\subseteq S_{a,j,L}
 \quad\text{for every }\mathbb Q\text{-embedding }\sigma: E\hookrightarrow L
 \quad (E,L\subseteq K).
$$
These conditions are necessary by extension of points, and they suffice. The geometric and comparison conclusions of §1 hold with $B\ge\max(2,[K: \mathbb Q])$, and for every intermediate $L$ we have exactly
$$
 f_{a,j}(X_{a,j}(L))=S_{a,j,L}.
$$
Each permitted value admits infinitely many closed points of exact residue type $L$ with the chosen identification. Rational points are now governed by the prescribed rational set. No image assertion outside this lattice is needed.

Here is the witness modification, extending [Profiles, §2](../LinesAndFieldsOnCubics/Profiles.md) to labels that need not be rational. At a given label and level write $S_E$ for the desired set, viewed as a subset of $\mathbb P^1(K)$ via the chosen inclusion. Use §2 over $K$ to obtain $W_E\to\mathbb P^1_K$ with $K$-point image exactly $S_E$. Form the projective scheme over $E$
$$
 V_E=
 \operatorname{Res}_{K/E} W_E
 \times_{\operatorname{Res}_{K/E}\mathbb P^1_K}
 \mathbb P^1_E
$$
using the diagonal map. These restrictions of scalars are projective, for after passage to a splitting field they are products of conjugates with the exterior product of the conjugate ample line bundles descending. Retain the $\operatorname{Spec}E$ coordinate on regarding $V_E$ as a scheme over $\mathbb Q$.

For a fixed $\sigma: E\hookrightarrow L$ and $t\in\mathbb P^1(L)$, the $K$-algebra $K\otimes_{E,\sigma}L$ is a product of copies of $K$, indexed by embeddings $\tau: L\hookrightarrow K$ with $\tau\sigma$ the chosen inclusion of $E$. Indeed the extension is separable, and normality of $K/\mathbb Q$ puts every such conjugate in $K$. Consequently $t$ lifts along this block precisely when $\tau(t)\in S_E$ for all these embeddings. There is at least one such $\tau$. If one of them sends $t$ into $S_E$, then injectivity and $\tau\sigma=\mathrm{id}$ on the embedded copy show $t\in\sigma(S_E)$. Conversely such a $t$ works for every $\tau$.

Use these blocks for all intermediate fields, with the same cosets and free coordinates as in §3. The union of $\sigma(S_E)$ over the embeddings into $L$ is contained in $S_L$ by hypothesis and contains $S_L$ by the identity embedding. Applying this at each level and using nesting proves the assertion. For a finite collection of totally real fields their compositum of normal closures is totally real, so this version too can use the totally real integer-definition input.

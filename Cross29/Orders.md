# Arbitrary quartic traces in completely split towers of full rings of integers

Write $\mathcal O_K$ for the full ring of integers of an algebraic extension of $\mathbb Q$. A finite set of allowed denominators in a number field $E$ permits poles at the places above that set in larger fields. All rings contain 1.

**Theorem 1.** There are fixed computable totally real multiquadratic fields $B\subset L$ of infinite degree with effective Northcott, and intermediate fields $K_A$ indexed by **all** subsets $A\subseteq\mathbb N$, with the following properties.

1. Every place of $B$ splits completely in $L$. In particular every completion upstairs is the same as the corresponding completion downstairs, via the inclusion. At every rational prime $\ell$ the triples of rings
$$
 (\mathcal O_B,\mathcal O_{K_A},\mathcal O_L)\otimes_{\mathbb Z}\mathbb Z_\ell
$$
are isomorphic as $A$ varies, fixing the first ring pointwise. The corresponding assertion holds at infinity with $\mathbb R$. The finite-place isomorphisms give compatible isomorphisms modulo every positive integer.
2. The map $A\mapsto K_A$ realizes the entire inclusion order of subsets, taking nonempty unions to composita and nonempty intersections to intersections. The fields are pairwise nonisomorphic. They agree on solubility of every homogeneous quadratic form over $B$ of rank at least three (nontrivial zeros). Scalar extension from $B$ to $L$ preserves the index and period of every central simple algebra.
3. One fixed smooth family of **affine plane quartics** with integer coefficients polynomial in $n$ has an $\mathcal O_{K_A}$-point exactly for $n\in A$. Every fiber at $n\in\mathbb N$ has only finitely many such points. Every fiber has infinitely many points over $\mathcal O_L$, hence integral points at every finite place downstairs.
4. The same trace and finiteness hold **simultaneously** for every number field $E$ and every finite set $S$ of its finite places, over every ring
$$
 \mathcal O_{K_A}\ \subseteq R\subseteq\ \mathcal O_{E K_A,S}.
$$
Only the polynomial assigning the parameter to the plane quartic changes, effectively in $E,S$ and independently of $A,R$. This covers all finite extensions of $K_A$ and any finite set of inverted places there, by enlarging the allowed set. There is no assertion with a single unchanged input polynomial across all extensions.
5. For arbitrary $A$ membership in $K_A$ has Turing degree exactly that of $A$. In a second version, for every computably enumerable $A$ one can instead take **computable** fields, uniformly from enumeration indices, while keeping all the local assertions and (3)–(4). This second choice does not claim lattice preservation. More generally a single field can realize every set enumerable in a prescribed oracle, with finite fibers, and have membership degree exactly the degree of that oracle.

Over the full rings $\mathcal O_{K_A}$ in (3), one can also require a polynomial of total degree four **including the parameter**, allowing extra variables, with smooth surjective projection, geometrically integral factorial fibers and sections over $\mathbb Q$ and every $\mathbb Z_\ell$.

The base and top fields do not depend on the trace. The construction varies integrally closed domains. Its local assertions do not concern restrictions at a conductor. The mechanism is a choice of infinitely many dependent sign changes that hides **every** omitted radical from local tests while retaining its action on a prescribed global point.

## 1. Arithmetic input

We use [Taoyu Zhu, *Adding variables to smooth quartics*, Theorem 4.1 and the field construction on pp. 10–13](https://hexagonmath.org/pdf/2612.09373v1#page=10) as a preprint input, including the construction, not just the partition conclusion. Here are the precise features needed.

There is an effectively generated totally real field $L=\mathbb Q(r_s:s\in\mathbb N)$, with independent radicals $r_s=\sqrt{a_s}$ for positive rational integers $a_s$, one at each extension step. Write $L_{<s}$ for the preceding layer. For each number field $E$ and finite $S$ there is an entry of the construction with a polynomial label $m=m(j,e)$ for program $j$ and input $e$. At the initial entry over $\mathbb Q$ without denominators this is $3001+147((j+e)^2+j)^2$. Put
$$
 C=3\prod_{i=1}^8(m^2+i^2),\qquad f_m(X)=X^3-mX^2-(m+3)X-1.
$$
The quartic is the expansion of
$$
 z^2=C f_m(CT^2),\qquad z=Y+C^2T^3
$$
in $T,Y$. The sixth powers cancel. It is smooth and geometrically integral. The following details refer to this entry.

* Each distinct output $h$ of program $j$ on $e$ is served at one extension step $s$. The finite group of new $\mathcal O_{EL,S}$-points appearing at that step contains the point $T=t_s\in\mathbb Z$, $z=r_s$. Every point occurs in the group of some output step for that label.
* At every such new point $T\in E L_{<s}$ and $z\in E L_{<s}(r_s)\setminus E L_{<s}$. Indeed rejection test (i) in the cited proof excludes a new $T$, and an old $z$ would also give an old $Y$, with integrality away from $S$ descending. The other labels gain no points by the separate obstruction primes of the construction.
* The step $s$ and **all later** radicals give successive quadratic extensions after adjoining $E$ to the preceding field. This is the ramification condition at the fresh prime for each active entry. In particular arbitrary changes of signs at steps $\ge s$ define automorphisms fixing $E L_{<s}$. Changing the sign at $s$ negates $z$ on the new group, since $z^2$ is old and $z$ is not.
* The entry, program, input and output served at a given step can be recovered by simulating the construction. Every request is eventually served. The construction gives decidable membership and effective listing of elements of bounded absolute height in each $EL$.

These facts use the simultaneous version of the cited construction. Merely having one field for each $E,S$ would be insufficient.

## 2. The common completely split extension

Fix a program $j$ printing $0,1,2,\ldots$ on every input. At every entry designate all its steps at inputs $3n$ as **test steps**. Designate the steps of this program at the initial entry at inputs $3n+1$ and $3n+2$ as two infinite reserve sets $P_+,P_-$. Write $D$ for the union of test and reserve steps. Call all other steps spare. There are infinitely many spare steps, for example those of another program with the same outputs.

For each $s\in D$ and each rational prime $\ell$, assign two previously unused spare steps $t,u>s$ with
$$
 a_t/a_u\in\mathbb Q_\ell^{\times 2}.
$$
This is possible because the local square-class group is finite. To make the bookkeeping decidable, process pairs $(s,\ell)$ in a computable order and choose both steps above all previously chosen steps, searching until two classes agree. Local square classes of rationals are decidable by the valuation and unit tests, including the odd-unit test modulo eight at two. Thus one can decide if a given spare step was used by running until the chosen indices exceed it, taking account also of any skipped indices.

For each assigned pair give step $t$ the color $s$ and leave $u$ uncolored. Give each $s\in D$ its own color $s$. All other steps are uncolored. Define
$$
 B=\mathbb Q\big(r_v\ (v\text{ uncolored}),\ r_s r_t\ (t\text{ spare of color }s)\big).
$$
In the rational square-class space of the construction the displayed generators for $B$, together with $r_s$ for $s\in D$, are a basis in radical notation. Indeed this is just the invertible replacement of each colored spare generator by its product with the generator of its color. Consequently
$$
 L=B(r_s:s\in D),\qquad
 \operatorname{Gal}(L/B)=\prod_{s\in D}\{\pm1\}.
$$
The sign at $s$ changes exactly the radicals of color $s$, so fixes the entire layer $L_{<s}$. It also fixes the corresponding $E$ when extended as in Section 1 for a test step.

For each $s,\ell$, the field $B$ contains $r_s r_t r_u$. Its square differs from $a_s$ by the local square $a_t a_u$. Thus $a_s$ is a square in **every** completion of $B$ above $\ell$. It is positive at every real place. Every finite subextension of $L/B$ therefore splits completely at every place. In particular for each $s$ the extension $B(r_s)/B$ is nontrivial and everywhere split.

## 3. Global selection and marked local equivalence

For $I\subseteq D$ containing $P_+$ and disjoint from $P_-$ put $K(I)=B(r_s:s\in I)$. At a test step $s$ inclusion of $s$ gives the displayed point already in $\mathcal O_{K(I)}$. If $s$ is omitted, the color sign at $s$ fixes $E K(I)$ but negates the nonzero $z$ of **every** new point of that step. Hence not one of those points belongs even to $E K(I)$.

For the first version supplement $P_+$ by precisely the test steps with $e=3n$, $n\in A$ and output $h=0$. Set $K_A=K(I)$. A single finite group can contribute for each $n$ in each entry. This proves (3)–(4) by substitution $e=3n$. Every finite extension of $K_A$ inside an algebraic closure has the form $E K_A$ by taking the number field generated over $\mathbb Q$ by finitely many generators. To cover finitely many denominator places take the primes of $E$ below them. The asserted total-degree-four alternative follows by [the exact quartic lift, Theorem 1](Smooth.md) after substitution, keeping $n$ as base, since $\mathcal O_{K_A}$ consists of totally real algebraic integers.

The independent signs give the inclusion, intersection and compositum assertions, using finite support of each individual element for arbitrary intersections. A field embedding fixes $\mathbb Q$ and can only change the signs of each radical, so is possible from $K_A$ to $K_{A'}$ precisely when $A\subseteq A'$. An isomorphism of their integer rings would induce a field isomorphism.

For a rational prime $\ell$ put $C_\ell=\mathcal O_B\otimes\mathbb Z_\ell$. For odd $\ell$ we have
$$
 \mathcal O_L\otimes\mathbb Z_\ell
 \simeq C_\ell[X_s:s\in D]/(X_s^2-1:s\in D)
$$
with the subring for $K(I)$ given by the variables in $I$. To check this, for each $s$ use the element
$r_s/(r_s r_t r_u)$ with the pair for $(s,\ell)$, and divide by an $\ell$-adic square root of $1/(a_t a_u)$ to obtain $X_s$. These expressions are understood first over $\mathbb Q_\ell$. For any finite set of indices, take a finite subfield $F\subseteq B$ containing the finitely many denominators $r_s r_t r_u$. The corresponding radicals are independent over $F$ and their square roots split locally, so the resulting field extension after tensoring with $\mathbb Q_\ell$ is the full product of $2^{\#\text{indices}}$ copies of $F\otimes\mathbb Q_\ell$. The signs $X_s$ take all sign patterns on the factors. For odd $\ell$ the sign algebra displayed above follows by the idempotents $(1\pm X_s)/2$ and the product description of the maximal integral order.

At $\ell=2$ replace the displayed presentation by
$$
 C_2[U_s:s\in D]/(U_s^2-U_s:s\in D),\qquad U_s=(1+X_s)/2.
$$
Indeed the coordinate idempotents in the product over $\mathbb Q_2$ are integral in its maximal order. This idempotent presentation in fact works at every prime. Taking directed unions over finite sets and finite base layers proves the assertion with that convention. The real case follows by the same split product proof. Since $I$ and $D\setminus I$ are both countably infinite, permutations of the idempotents identify all the triples over the base. Reducing at each prime and applying the Chinese remainder theorem gives compatible identifications modulo every positive integer.

## 4. Arithmetic preserved by inclusion

Suppose $B\subseteq F\subseteq M\subseteq L$. Every embedding of a finite subfield $F_0$ of $F$ into a local algebraic closure extends to $F$ and then to $M$. At any compatible places the completed fields of $F$ and $M$ coincide, by Section 2. The local degrees over rational completions are finite by finiteness of local square classes.

If a quadratic form of rank at least three over $F$ has a nontrivial zero over $M$, it has one over $F$. Ignore the immediate case of a radical and descend the coefficients to a finite $F_0$. Away from finitely many rational primes, the form is already isotropic locally by good reduction over odd finite fields and Hensel lifting. At every exceptional prime the places of $F$ form a compact inverse limit of finite sets. At each such place the local zero over the completion of $M$ is already available in the completion of some finite subfield of $F$ containing $F_0$, since the local degrees are bounded. This property then holds on the entire cylinder of places with that restriction. Compactness and taking composita give one finite level working at all places, including infinity. Hasse–Minkowski gives a zero there.

Likewise a central simple algebra over $F$ split by $M$ is already split by $F$. Descend structure constants and the central simplicity condition to a number field, using the isomorphism from the algebra tensored with its opposite to its endomorphism algebra. Only finitely many rational places need to be treated, by the Brauer theorem for number fields. The same argument using local splitting and the Brauer–Hasse–Noether theorem yields splitting at a finite level. Hence restriction on Brauer groups is injective and preserves period. Over any algebraic extension of $\mathbb Q$ period equals index: descend to a number field, enlarge the finite level until the power corresponding to the limiting period is split, and apply period-index equality there. Index can only decrease under extension and is divisible by period. This proves (2). In particular for every finite cyclic $M/F$ in this interval every nonzero element of $F$ is a norm, by the cyclic algebra criterion.

## 5. Effectivity and simultaneous jumps

Membership in $K(I)$ is decidable relative to $I$. First test membership in $L$ and find a finite layer containing the element. Test the finitely many omitted color signs meeting this layer, using the assignment algorithm of Section 2. These tests suffice by Galois theory. In the first version $I$ is computable in $A$ and $A$ is recovered by asking membership of $r_s$ at the designated output-zero step. This gives exact degree and proves computability of the common base by the same reasoning with no selected colors.

For an enumeration of $A$, select instead the test step with $e=3n$ and output $h$ exactly when $n$ first appears at stage $h$. This is decidable by finite simulation. Again at most one group per input contributes. This proves the computable version. Both arguments relativize. Effective Northcott for computable fields here follows by filtering the lists for the ambient field.

In detail, for an oracle $Z$ use the second version relative to $Z$ with $A$ the universal halting set relative to $Z$. The field has membership computable in $Z$. To make its degree exactly that of $Z$, divide the test inputs into two columns $e=6n$ and $e=6n+3$. Use the first for this halting test, and the second with output zero selected precisely for $n\in Z$. Radical membership recovers $Z$. Every set enumerable relative to $Z$ now reduces to the first column, by a computable change of input via a program index. With the usual enumeration by machine-input pairs one can use a polynomial pairing, and hence a polynomial change of input.

For every fixed $E,S$, the existential theory of the full ring $\mathcal O_{E K(I),S}$ in this last version has Turing degree **exactly** the jump of $Z$. The quartic tests give hardness. For the upper bound one can enumerate the field from $Z$ by adjoining the known generators to $E$ and taking field operations. Integrality outside the specified places is decidable on each resulting algebraic element in a finite subfield containing $E$, since the sign of every valuation persists under extension. Thus one may search for witnesses to any existential sentence, using exact arithmetic on algebraic numbers. This proves the upper bound with no oracle for the extension's theory.

None of the split-place conclusions identifies the global points of the varieties. The agreement for quadratic forms uses the absence of local obstructions outside finitely many rational places, a feature absent already for square-root tests in these extensions.


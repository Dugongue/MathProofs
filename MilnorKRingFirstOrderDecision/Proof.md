# First-order theories of Milnor K-rings modulo an integer

**Research note.** Written proof pending independent review. No claim of priority is made.

## 1. Statement and strategy

Let $k$ be a number field and $n\ge2$ with $\mu_n\subset k$ of order $n$. Write
$$
 A(k,n)=\bigoplus_{j\ge0} K_j^M(k)/n
$$
with its ordinary addition and multiplication. The language below is the unital ring language, with no grading predicates. Noncommutativity is allowed.

**Theorem.** The first-order theory of $A(k,n)$ is decidable if and only if $k$ is totally imaginary. In the decidable case the procedure is uniform and also permits constants specified by finite sums of symbols. In particular this answers the mod-two question for every number field. The hypothesis on roots of unity is retained throughout.

The positive argument uses the local Hilbert pairing. The key point for composite $n$ is to keep a free direct summand containing the parameters, and count local types that cannot be modeled by units. Merely recording where some pairing is nonzero would lose information. For example, over $\mathbb Z/p^2$ the multiples by $p$ of two independent local basis vectors pair trivially but need not fit in a cyclic summand.

## 2. Quantifiers on power classes

Set $R=\mathbb Z/n$ and $V=k^\times/k^{\times n}$, written additively. This is free of countably infinite rank over $R$. Indeed the principal fractional ideals are a free abelian subgroup of the fractional ideals, the map onto them splits, and the unit group is a finite cyclic group times a free abelian group. The finite cyclic factor contributes one free $R$-coordinate by the roots of unity hypothesis. Include a generator of this coordinate in every working basis, so the class $e$ of $-1$ is always recorded.

For given constants a finite free direct summand containing them and this coordinate can be computed. Restrict the principal ideals to support on the union of their prime supports. The resulting lattice is the kernel of the map from the free group on these primes to the class group. It is a direct summand in the group of principal ideals because the quotient embeds into the free group on the other primes. Use ideal class and unit algorithms to lift a basis and express the constants there.

Maintain an ordered basis $a_1,\ldots,a_m$ of a finite free direct summand and the expressions of all variables in it. One additional quantified element can be written
$$
 y=\sum_i c_i a_i+c z,\qquad c_i,c\in R ,
$$
where adjoining $z$ still gives a basis of a free direct summand. To see this, take a free complement and use finitely many of its coordinates. Over each prime-power factor of $R$ extract the largest common prime power from these coordinates, leaving a primitive vector. For zero coordinates throughout a factor take scalar zero and any primitive vector. Combine by the Chinese remainder theorem. Each primitive vector extends to a basis by an invertible coordinate operation locally, hence also over $R$. A free complement exists since a finite direct summand lies in a finite free coordinate block and the complementary projective module has the same rank on every prime-power factor. Conversely every such choice gives an element. Thus existential quantification uses only finite coefficient choices and extension by one free generator.

## 3. Local data

Choose a primitive $n$th root of unity to identify the local norm residue symbol with an additive pairing $[x,y]_v$ valued in $R$. Use the convention that a uniformizer in the first slot acts by arithmetic Frobenius on unramified extensions. The pairing is skew-symmetric and $[x,x]_v=[x,e]_v$. Store the full local tuple at archimedean places and primes over $n$. These are effective finite data by Hensel lifting and ordinary real signs. Symbols at a prime over $n$ can be computed by approximating both arguments globally, making the first argument a local power at the other primes over $n$, then using reciprocity and the tame formula.

At any other place the local module is $R^2$ in the basis of a unit generator and a uniformizer. Normalize the unit generator by its pairing with the uniformizer in the first slot being one. Units pair trivially with units. Thus the matrix and distinguished element are
$$
 \begin{pmatrix}0&-1\\1&\eta\end{pmatrix},
 \qquad e=(\eta,0),\qquad 2\eta=0.
$$
Record types up to $R$-linear isometry of this marked space carrying the ordered tuple to the ordered tuple. There are finitely many types, effectively enumerable by finite tables.

Call a type ordinary if isometric to a model with all entries $(\chi(a_i),0)$ and $\eta=\chi(e)$ for some $R$-linear $\chi:R^m\to R$. Use the matrix just displayed. All other types are exceptional. Store **only the counts of exceptional types**. These counts are finite since away from the prime divisors of representatives all entries are units. They are computable on explicit parameters.

Every ordinary type occurs infinitely often for every actual basis. Indeed the Kummer extension $L=k(\sqrt[n]{a_1},\ldots,\sqrt[n]{a_m})$ has group $\operatorname{Hom}(R^m,\mu_n)$ by freeness and Kummer theory. At each good unramified place where these entries are units their normalized unit coordinates are exactly the values of the Frobenius character. Chebotarev supplies every such character infinitely often. The marked value on $e$ is then the required $\eta$. In particular the definition does not invoke a test for a specially chosen unit line in a local presentation.

## 4. Extending a basis

**Lemma.** Over an actual basis the possible data after adjoining one free generator are given by an effective Presburger relation on the counts together with finite choices.

Distribute the count of each exceptional type among its possible one-entry extensions in its own marked local space. Such an extension stays exceptional because ordinary types restrict to ordinary types. From each ordinary type allow any finite number of each possible exceptional extension. Add these contributions to obtain the new exceptional counts. Make all choices at the individually stored places. Impose
$$
 \sum_v [a_i,z]_v=0\quad (1\le i\le m).
$$
All sums are finite because ordinary types contribute zero. Since $e$ is included in the span, the self-pairing equation follows as well. These are linear congruences on counts and finite data. Necessity follows from reciprocity.

For sufficiency realize the distributions at the actual exceptional primes, transporting the last entry through a local isometry. Choose distinct additional primes for the prescribed exceptional extensions from the infinite supplies of ordinary types. Include all assigned places, archimedean places, primes over $n$ and all places where an old representative is not a unit in a finite set $S$. At unassigned added primes take the zero local class. This makes the indicated sums vanish over $S$.

Let $J_k$ be the idèle group. In the finite quotient
$$
 C=J_k/(k^\times J_k^n\prod_{v\notin S}\mathcal O_v^\times)
$$
take the class of the idèle with the prescribed entries at $S$ and one elsewhere. By class field theory the field of this quotient contains $L$, since $L$ is abelian of exponent dividing $n$ and unramified off $S$. The class restricts trivially to $L$ by the symbol sums. By Chebotarev choose an outside prime $w$ whose uniformizer class is the **inverse** of that idèle class. In particular $w$ splits completely in $L$.

The definition of the quotient supplies $z\in k^\times$ with the prescribed classes at $S$, valuation one modulo $n$ at $w$, and valuations zero modulo $n$ elsewhere outside $S$. The valuation at $w$ gives a retraction onto its new coordinate that kills the old span. Together with the old retraction, adjusted by subtracting its value on $z$ times that valuation, this proves the direct summand assertion. At $w$ every old entry is a local power, including $-1$. Thus the marked pairing is alternating there. The class of $z$ is primitive in $R^2$ by its valuation, and a determinant-one change of basis takes it to the unit generator. The type is therefore ordinary. At every remaining prime outside $S$ all entries are units modulo powers. This proves exact realizability and the lemma.

Consequently every formula built from finite data tests and Presburger conditions on exceptional counts, using Boolean operations and arbitrary quantification over $V$, is decidable on given constants. At an existential quantifier use Section 2 and quantify the new counts and distribution variables using the lemma. Negation needs no change of data because the description is exact on every actual basis. Presburger decidability completes this procedure.

## 5. Passing to the ring when there are no real places

We use the standard norm-residue theorem for global fields and cohomological dimension two for totally imaginary number fields. For background see [Positselski, §0](https://arxiv.org/abs/1008.0095) and [the survey on central simple algebras](https://arxiv.org/abs/1006.3304). In detail, for each prime $\ell$ dividing $n$ the mod-$\ell$ groups vanish above degree two, hence so do the mod-$n$ groups by iterated divisibility. In degree two the Merkurjev–Suslin theorem identifies $K_2^M(k)/n$ with $\operatorname{Br}(k)[n]$ after choosing the root of unity. Brauer–Hasse–Noether tests equality by the local invariants, equivalently the Hilbert symbols with compatible convention.

Every element of degree two can be represented by one symbol. Indeed given its finite list of nonzero local invariants, choose $x\in k^\times$ by weak approximation with valuation one at those places. By local nondegeneracy one can choose local $y_v$ realizing all of the required pairings against $x$. Include primes over $n$ and the support of $x$ in $S$, using trivial $y_v$ where no value is required. The sum of pairings is zero. The idèle argument of Section 4, now just with the extension $k(\sqrt[n]{x})$, gives a global $y$ with those pairings and no others. At its auxiliary prime $x$ is a local power. The zero element also has a single-symbol representation.

Thus quantification over the ring can be replaced by quantification over a scalar in $R$, one element of $V$ and a pair of elements of $V$ for degree two. No uniqueness of representatives is required. Ring terms expand using bilinearity and the vanishing of higher products. Equality in degree zero is finite, in degree one it is coefficient equality in the free basis, and in degree two it says a sum of pairings vanishes at every place. The latter is a finite table test at the individually recorded places and requires zero count for each failing exceptional type. Ordinary types always pass. This completes the positive direction.

## 6. A real place interprets arithmetic without named parameters

The hypothesis on roots of unity now forces $n=2$. The ring is commutative of characteristic two. For each real embedding send a degree-one symbol $\{x\}$ to $t$ if $x$ is negative and to zero otherwise, in $\mathbb F_2[t]$. These are ring maps by the Steinberg relation, since $x$ and $1-x$ cannot both be negative. The joint image in the product over the real embeddings consists of all polynomial tuples with the same constant term. Indeed weak approximation supplies degree-one generators supported on individual coordinates.

The kernel is the ideal generated by symbols of totally positive elements. To see this, modulo that ideal the degree-one space is precisely the space of sign vectors. Distinct coordinate generators have product zero, since weak approximation gives an $x$ negative at the first embedding, greater than one at the second, and strictly between zero and one at the others. Apply the Steinberg relation to $x,1-x$. The remaining pure powers and the unit are independent in the displayed image.

Every element of that kernel has fourth power zero. For a totally positive $x$, Hasse–Minkowski applied to the sum of four squares representing $x$ gives $x=A+B$ with $A,B$ sums of two squares. Indeed the augmented five-dimensional form is locally isotropic everywhere, and a real place precludes a nonzero rational isotropic vector with last coordinate zero. For a nonzero sum $A$ of two squares, $\{-1,A\}=0$ by the Steinberg relation after division by a nonzero square. If neither summand vanishes, multiply $\{A/x,B/x\}=0$ by $\{-1\}$ to obtain $\{-1,x,x\}=0$. If a summand vanishes the same conclusion is immediate. Since $\{x,x\}=\{-1,x\}$, the cube of $\{x\}$ vanishes. Frobenius additivity now gives the fourth-power assertion on the ideal. Conversely the product of polynomial rings is reduced. Hence the joint kernel is definable by $z^4=0$.

In the definable quotient choose any nonzero element with annihilator maximal among annihilators of nonzero elements. This is a first-order condition by inclusion. Such elements are exactly those supported on a single coordinate, since a coordinate multiple of $t$ exists on each axis. The quotient by its annihilator is $\mathbb F_2[t]$. All these choices give the same theory.

For completeness, this polynomial ring interprets arithmetic. Choose any irreducible $p$. The nonzero elements all of whose irreducible divisors equal $p$ are precisely $p^a$ for $a\ge0$, because the only unit is one. Multiplication represents addition. The test $p^a-1\mid p^b-1$ represents divisibility of exponents by Euclidean division, including $a=0$ with the convention $0\mid b$ only for $b=0$. Least common multiples are definable from divisibility. Since $\operatorname{lcm}(a,a+1)=a^2+a$, squares are definable, and the identity $(a+b)^2=a^2+b^2+2ab$ defines multiplication. Both choices of parameters can be quantified since every allowed choice works. Undecidability of true arithmetic proves the negative direction.

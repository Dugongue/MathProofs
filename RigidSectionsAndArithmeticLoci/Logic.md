# Quantifying over algebraic roots along semiabelian orbits

## 1. Results

Fix a number field $K$ and an algebraic closure $\overline K$. The integer sort is Presburger arithmetic $(\mathbb Z,+,<,0,1)$. For a semiabelian variety $A/K$ and specified points of $A(K)$ put
$$
                    a(n)=P_0+\sum_{i=1}^r n_iP_i .
$$
Use any finite list of additional sorts of the form
$$
             \{(n,x): n\in\mathbb Z^r,\ x\in X(\overline K),\ f(x)=a(n)\},
             \qquad f:X\longrightarrow A\ \text{quasi-finite}.
$$
All varieties here are quasi-projective over $K$. The points $x$ are actual choices in **one** algebraic closure. Copies with different indices are different objects, and equality of their geometric coordinates may be tested separately.

The language includes projection to the indices, constructible relations over $K$ on the geometric coordinates and any additional evaluations $a(n)$, and tests of the simultaneous Galois action. More precisely, on the finite geometric fibres in a tuple one may specify the isomorphism type of the image of absolute Galois as a permutation subgroup on these sets with their selected elements marked. Extra finite fibres over integer indices may be included without selected elements. Equivalently one can ask for a given group on labelled sets up to relabellings respecting the marks. This includes testing rationality and simultaneous conjugacy. Algebraic parameters are allowed as additional marked variables, with a constant finite fibre containing their conjugates.

For a relation $R(z;y_1,\ldots,y_h)$, $h\ge1$, allow the quantifier asserting that there is an infinite sequence of distinct objects satisfying $R$ on all increasing $h$-tuples of indices. Here each object may be a tuple of the specified sorts. Testing all permutations gives the unordered version. Call this the Ramsey quantifier.

**Arithmetic hypothesis V.** On a positive-dimensional smooth projective geometrically integral variety over a number field with a reduced simple normal crossings divisor $D$ and $K_X+D$ big, one can compute a proper closed subset containing the points integral off a prescribed finite set of places with respect to $D$ in a given model. This is the rational-point consequence of the proposed effective Vojta theorem of OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, 11 December 2026 edition, [family 383](https://math.mit.edu/~drew/vojta/). Use degree one, identical heights for the log canonical and big bundles, tolerance one and a prescribed constant below minus the normalized log discriminant of the ground field. The truncated count is zero and cancellation gives a contradiction outside the computed exceptional set. We use V conditionally throughout. There is no hypothesis on Tate–Shafarevich groups.

**Theorem 1.** Under V the theory is uniformly decidable, with arbitrary nesting of first-order and Ramsey quantifiers. Every formula with only integer free variables and fixed algebraic parameters effectively defines a Presburger set. An infinite witness can be produced whenever the Ramsey test succeeds. Its vector of integer indices, including the integer entries of an object, can be taken in the form
$$
                       u+M^j v,\qquad j\ge1,\quad M\ge2,\quad v\ne0.
$$
The actual algebraic choices on this sequence are computable.

**Theorem 2.** If order is omitted on the integer sort, all integer outputs are effective Boolean combinations of lattice cosets. Each Ramsey test has a computable finite threshold, uniform in **all** its free parameters. Having a sequence of that length satisfying the test is equivalent to having an infinite sequence. In this language one can compute the exact maximum when finite. With order the threshold assertion fails already for an interval of variable length.

For example one may quantify over choices of roots of
$$
                     X^5+(2^n+3^m)X+5^{n-m}=0,
$$
including relations involving products or sums of roots at different indices and simultaneous Galois tests. The exponent sort has no map sending $n$ to the field element $n$. Section 7 gives a dichotomy for adding linear recurrence values.

For background on multiplicative predicates in fields see [van den Dries and Günaydın](https://doi.org/10.1017/S0024611506015747). For Ramsey quantifiers in linear arithmetic see [Bergsträßer, Ganardi, Lin and Zetzsche](https://arxiv.org/abs/2311.04031). Our argument needs a way to pass from compatible finite sets of algebraic choices to an actual sequence. The issue is that separate orbit choices for overlapping tuples need not agree on a common representative.

## 2. Rational points in finite fibres

We first give the arithmetic argument with its effectivity details. Call an integer set linear here if it is a Boolean combination of subgroups of integer lattices and their translates. Such sets are effectively closed under projection. Indeed Smith form gives equations and constant-modulus congruences. Use disjunctive normal form and expand negated congruences into alternatives. The positive system has a coset as projection unless empty, with each nonempty fibre a coset of one fixed lattice. A forbidden equation constant on such a fibre removes the projection of the augmented system. The other forbidden equations remove proper affine hyperplanes, which cannot cover a lattice coset in its rational affine span. This proves closure.

**Lemma 3.** Under V the pairs $(n,x)$ with $x\in X(K)$ have finitely many effective charts. Each chart has integer coordinates $t$ in a linear set, $n$ integral affine in $t$, and $x$ given by an algebraic morphism evaluated on an affine group expression in $t$ on a prescribed locally closed domain. Charts may be chosen injective and disjoint. Every constructible test between chart values pulls back to a linear set.

By Zariski's main theorem one can first treat a finite map and then impose open conditions. A finite completion can be found by enumeration with verification of the open embedding and finite algebra presentations. In finite problems use reduced structures. A rational point lying on a geometric component not individually defined over $K$ belongs to its intersections with its distinct conjugates. Treat these lower-dimensional unions over $K$ by induction. For a geometrically integral component pass to its normalization, handling the complement of the isomorphism open downstairs separately. This reduces the main step to a normal geometrically integral $X$ finite over $A$.

By the logarithmic structure theorem of Kawamata as proved in [Fujino, Theorems 4.4, 9.3 and Lemma 10.3](https://www.math.kyoto-u.ac.jp/~fujino/quasi-albanese.pdf), there are two possibilities.

1. The image is a translate of a semiabelian subvariety and $X$ is finite étale over it.
2. Over a finite extension there is a finite étale surjection $X'\to X$ with $X'$ geometrically integral, and a dominant morphism $X'\to Y$ with $Y$ positive-dimensional of log general type.

Indeed the logarithmic Kodaira dimension is nonnegative. When the logarithmic Kodaira dimension is zero, pullback of log pluriforms on resolutions gives the same vanishing of logarithmic Kodaira dimension on the image. Theorems 4.4 and 9.3 then give case 1. In positive logarithmic Kodaira dimension the base in Lemma 10.3 has that dimension. The projection used there is algebraic by the construction in Step 3 of its proof. One can take a connected component of the covering dominating that base.

Test case 1 by translating a geometric image point to zero, checking the subgroup laws and testing étaleness. In case 2 search over finite extensions for the maps and a smooth projective resolution $W$ of a compactification of $Y$, with the reduced inverse image $D$ of infinity a simple normal crossings divisor. Exceptional divisors over the interior are not added to $D$. Require a certificate of bigness such as an effective divisor linearly equivalent to $m(K_W+D)-H$ with $m>0$ and $H$ very ample. The complex existence theorem suffices for termination. All the data, including a nonzero section, spread out over a finitely generated algebra over the algebraic numbers, with the asserted properties after shrinking. Specialize at a closed point. The listed conditions can be checked by algebraic elimination, chart identities and smoothness tests.

In case 2 spread the maps and the group with its generators outside finitely many places of the witness field. All $a(n)$ are integral there, and the same holds for rational lifts by finiteness. Points above these lifts on $X'$ have fields of bounded degree unramified outside the chosen places by finite étaleness. Effective Hermite–Minkowski supplies one finite extension containing all those fields. Indeed the local different exponent is at most $e-1+e\,\mathrm{ord}_p(e)$ for absolute ramification index $e$, by differentiating the Eisenstein polynomial over the maximal unramified subfield. This bounds discriminants after including primes ramified in the witness field.

The resulting images on $Y$ are integral outside the enlarged places. Those in the isomorphism open lift to $W$ avoiding $D$ in every good reduction by properness and the containment of the image of $D$ in infinity. Apply V over the common extension, push the returned subset down to $Y$, and include the complement of that open. Pull the proper closed set back to $X'$ and take its finite image on $X$. The union of conjugates remains proper and contains all relevant rational lifts. Recurse in smaller dimension.

In case 1 write the translate as $T$ with associated subgroup $B$. Membership $a(n)\in T$ is a system of integer relations in $A/B$ after choosing an algebraic point of $T$. The quotient can be found by enumerating semiabelian presentations with a surjection of kernel $B$. Nonempty solutions form an effective coset $n=n_0+Lu$, with basis matrix $L$.

Here are details on relations for specified points. Project first to the abelian quotient and compute a basis of its relations. The remaining combinations are points of the torus, where valuations and the effective unit theorem after splitting give multiplicative relations. For the abelian step enumerate integer relations while certifying lower bounds on rank from positive principal minors of the Néron–Tate Gram matrix. The two ranks eventually add to the list length by finite generation and positive definiteness modulo torsion. Saturate the relation lattice found and take the kernel of its finite torsion image by the exact group law, finding orders by enumeration. Canonical heights are computable by doubling in a symmetric very ample embedding. For an effective error bound compare the generating lists for $[2]^*L_0\simeq L_0^4$ where $L_0$ is the embedding bundle. Sufficiently high powers of the doubling sections are restrictions of homogeneous polynomials by eventual surjectivity of restriction. Search for these identities. The resulting polynomials have no common zero on the variety, so homogeneous Nullstellensatz identities express powers of each coordinate in their ideal modulo the variety ideal. Evaluating on locally normalized coordinates bounds $|h(2P)-4h(P)|$ effectively in both directions. The doubling limit has a geometric error bound.

Let $e$ be the degree over $T$. Split $u$ by residues modulo $e$. On a residue class the base is $b+[e]w(t)$ for $b\in T(K)$ and $w(t)$ an integral group expression in $B(K)$. Pull back along $w\mapsto b+[e]w$. This cover splits geometrically into copies of $B$ because the geometric fundamental group is abelian and its transitive permutation image on $e$ letters has order $e$. Multiplication by $e$ kills that action. Exactly the individually Galois-stable copies give rational points, each by a computable algebraic section. These are the required charts for this step.

For precision, first perform this induction allowing overlapping charts for finite maps onto their images, keeping normalization outputs even above the exceptional locus as well as the lower-dimensional outputs. Every output is valid. Projecting their affine integer domains proves linearity of membership in any closed subset of a semiabelian variety by the closed immersion case. Boolean operations now give all constructible tests on products of chart expressions, including equality of values. Remove repetitions between charts in order by projection. Each chart is already injective since its original index map uses a lattice basis and a fixed residue class. This proves the lemma.

## 3. Remembering simultaneous orbits

For every fixed tuple of variables take the product of its finite geometric fibres. Its size has a computable bound by finite stratification. Stratify the bases so the reduced families become finite étale, by taking the reduced source anew on each stratum, using the generic assertion in characteristic zero and recursing on the complement. Include the indices as integer variables throughout. Independent occurrences of a repeated index can initially use separate variables with equality constraints.

A nonempty subset of the product is coded by an unordered tuple without repetitions, in a quasi-finite scheme over the base. For instance on each stratum use the finite étale scheme of subsets of each cardinality. The rational points code Galois-stable subsets. The minimal nonempty ones are exactly the single simultaneous orbits. By Lemma 3 we have integer charts for the stable subsets. Containment is constructible, so excluding proper nonempty stable subsets by integer projection gives effective charts for the single orbits. Call their entries orbit codes. These charts have at most a bounded finite number of entries over fixed indices.

All the following operations are effective on these charts.

* Projection of an orbit to a subtuple gives one orbit. Equality of the projected set with a proposed code is constructible on the coding schemes.
* Constructible tests over $K$ can be made on any representative of an orbit. For a Galois test enlarge the tuple by full orderings of the indicated finite sets. An orbit of these orderings gives precisely the simultaneous permutation image by comparing each ordering in the orbit with one fixed ordering in it. To impose marks, compare the selected entries with the corresponding labelled positions. All these comparisons, including enumeration of a finite subset of known bounded size, are constructible. Use projection to forget the auxiliary choices.
* Existential quantification projects the **whole** orbit code to the remaining variables. Every representative of the projected orbit has a lift because a simultaneous Galois automorphism carries one representative to any other. Negation complements within the valid codes.

This proves first-order elimination to integer charts, by Presburger elimination or the order-free projection argument. A fixed tuple of algebraic parameters gives one computable orbit code by finite algebra and chart enumeration. For only integer free variables one can keep that fixed parameter code and the integer variables separately since the latter carry trivial action. In particular the resulting integer descriptions are in the languages stated in the theorems.

## 4. An elementary Ramsey calculation on the charts

Consider a Presburger predicate on parameters and $h$ integer vectors from a finite disjoint union of Presburger domains. Include domain restrictions in the test. Pass to one chart and one residue class modulo the common congruence modulus $m$ by infinite pigeonholing. After elimination the atoms apart from congruences are comparisons of sums
$$
                 \sum_{i=1}^h a_i x_i-c(z)
$$
with zero. Rows $a_i$ and coefficients are integral. Along an infinite sequence one may pass to a subsequence on which each of the finitely many row functions $a_i x$ is constant, tends to positive infinity or tends to negative infinity. For each atom its sign on a suitably spaced increasing tuple is that of the **last** unbounded row in it, if any. Indeed each successive member can dominate all the earlier terms and the fixed parameter contributions in every such comparison. Otherwise evaluate at a common member $u$.

Conversely choose a chart, a residue and a pattern of these three possibilities for each row. Ask for $u$ in that residue and a nonzero $v\in m\mathbb Z^k$ in the chart lattice satisfying zero on constant rows and the specified strict signs on the others. Check the predicate with the signs described above, evaluating bounded sums at $u$ and congruences on the residue. This is Presburger. It is necessary by taking $u$ in the subsequence and subtracting it from a sufficiently late member to get $v$. It suffices since $u+M^jv$ realizes the predicate for all increasing tuples for every sufficiently large integer $M$. In each comparison with a moving row the last nonzero coefficient of $M^{j_i}$ dominates all the earlier ones and the constant, uniformly over distinct increasing positive indices. One can take $M$ larger than two plus twice the sum of the absolute coefficients including the constant in each comparison. This gives effective witnesses.

Without order one has the stronger finite assertion. Pass to a single chart and residue. Color increasing $h$-tuples by the truth vector of the equations in the predicate. By finite Ramsey a computable length suffices for a monochromatic subsequence of length $3h+2$. A bound is obtained by searching finite colorings, and is independent of the parameters. On the middle interval obtained by deleting $h$ members at each end, the values of each slot row of every true equation are constant. Indeed one may vary just that slot while using fixed fillers before and after the interval. Let $V$ be the intersection of the kernels of these rows over $\mathbb Q$. It contains nonzero differences of middle members. Choose $u$ in the middle and $v\in V\cap m\mathbb Z^k$ nonzero, avoiding the kernel of every row nonzero on $V$. Finitely many proper hyperplanes cannot cover $V$. False equations with all rows zero on $V$ remain false at the constant tuple $u$ because there are at least $h$ middle members. All others stay false on the geometric sequence for large $M$ by the same domination argument. This proves the uniform bound. The finite test itself uses only order-free projection, with a fixed listing of all increasing choices of slots.

## 5. Passing from orbit codes to actual sequences

A local orbit choice for each test tuple does not by itself choose roots consistently. We give the passage that makes the Ramsey calculation applicable.

Let $z$ include all fixed parameters. For any proposed object $y$ let $T_y$ be the common splitting field of the geometric fibres of $z$ and $y$ over $K$, including whole fibres even when only one entry was chosen. These are Galois extensions of degree at most a known $b$ depending only on the sorts. When there are no fibres take $K$. Extra evaluations in the **predicate** need not be included. Their truth has already been evaluated on the simultaneous orbit of its free variables.

**Selection lemma.** From any infinite sequence one can take one object $w$ and an infinite subsequence of the others such that for $E=T_w$ the extensions $ET_y/E$ in the subsequence are jointly linearly disjoint. For any desired finite output length there is also a computable sufficient input length depending only on $b$ and that length.

For each field take the set of all its intermediate fields over $K$, of cardinality at most $2^b$. Thin to sets with the same pairwise intersection. For completeness, for a family of indexed sets of size at most $k$, either one can greedily choose the required number of disjoint sets or a union of fewer than that number of sets meets all remaining ones. In the latter case some element occurs in many sets. Keep these and remove that element, then use induction on $k$ and restore the element. This gives a recursive bound by pigeonholing, also for repeated sets. In the infinite version either the greedy construction continues indefinitely or some element occurs infinitely often. The common pairwise intersection of the fields is therefore a field $F$ since the set of common subfields has a largest member.

Choose one retained object for $w$. Starting with $E$, let $L$ be the compositum after adjoining the fields of the first $j$ further choices. For a remaining $T_y$, failure of $T_y\cap L=F$ uses up an intermediate field of $L/K$ strictly containing $F$. Each such field occurs in at most one remaining $T_y$. There are at most $2^{b^{j+1}}$ intermediate fields since $L/K$ is Galois. This gives an explicit reserve for any fixed number of steps. For a successful choice,
$$
              [LT_y:L]=[T_y:F]=[ET_y:E],
$$
by Galois theory, as required.

**Reduction to integer sequences.** Choose as extra parameters one object $w$ and full orderings of all fibres defining $E=T_w$. Denote the tuple of these data and $z$ by $p$. Its pointwise stabilizer is exactly absolute Galois over $E$. The global orbit code of $(p,y)$ projecting to the specified orbit of $p$ therefore codes one $E$-orbit of $y$ once a representative of $p$ is fixed. Every such orbit has a unique code. These are the integer-coded objects used below.

On increasing $h$-tuples of these codes require the following.

1. The objects have distinct index vectors, including any integer coordinates. This restriction can always be imposed on an infinite solution by thinning since the number of choices per vector is uniformly bounded. For $h=1$ use the same restriction as a separate pair test, or simply thin an infinite sequence of distinct codes after applying the unary test.
2. The extensions $ET_y/E$ for these slots are jointly linearly disjoint. This is the equality of the joint order over $E$ with the product of the individual orders over $E$. The orders are computed from full ordering orbits including $p$ by taking the ratio of the augmented ordering orbit size to the size of the orbit of $p$.
3. There is an orbit of $(p,y_1,\ldots,y_h)$ projecting to each specified code for $(p,y_i)$ and satisfying the given predicate on projection to $(z,y_1,\ldots,y_h)$.

These are chart tests by Section 3 applied to the already translated predicate. A separate pair test, when used, can be included by increasing arity and testing all smaller subtuples. Infinite input solutions yield such chart sequences by the selection lemma. Conversely fix the actual parameter tuple $z$ and choose any representative of $p$ over it. For each code choose **any** representative $y$ over this $p$. For each tested tuple the disjointness gives a surjection
$$
 \operatorname{Gal}(\overline K/E)\ \longrightarrow
                    \prod_i\operatorname{Gal}(ET_{y_i}/E).
$$
Thus every choice of the representatives belongs to the simultaneous orbit required in the third test. This proves consistency on the entire sequence. All choices are effective by finite algebra once the charts are specified. The object indices are affine functions of a chart coordinate by Lemma 3. On the witness of Section 4 their direction cannot be zero, since each index vector admits only boundedly many codes over $p$.

Apply Section 4 and project out the code of $p$ over the given code of $z$. This is one Ramsey elimination and works again under nesting. In the order-free case take the finite threshold from Section 4 for the chart tests, then the corresponding input bound of the selection lemma, allowing first for the bounded multiplicity of equal index vectors. A sequence of this finite length yields the chart test of sufficient length, hence an infinite actual solution. The bounds are uniform since there are only finitely many charts and all fibre sizes are uniformly bounded. Smaller lengths are ordinary finite tests. This proves both theorems.

## 6. Strengthening the witness

The sequence may additionally be required to have **all** its $ET_y/E$ jointly linearly disjoint for the chosen $p$ if one allows a computable subsequence of the geometric indices. In the chart test impose disjointness also for pairs if $h=1$. Necessity follows by the same selection lemma. Pairwise disjointness over $E$ then permits the greedy compositum argument with common intersection $E$, and each new choice is an effective finite field test. Thus one obtains a single infinite sequence realizing all the required root conditions with independence in every arity over a field of degree at most $b$.

## 7. Recurrence dichotomy

As coefficients in geometric tests or equations defining finite fibres allow arbitrary simple algebraic linear recurrences on the integers, evaluated on integral affine arguments. They are sums of terms $c\lambda^n$ for algebraic $c$ and nonzero algebraic $\lambda$, so they are covered by the theorem. One may take a number field containing the coefficients and bases. For tests retaining the original Galois action, values in an auxiliary field can instead be read in a fixed basis over $K$ by using the restriction of scalars of the multiplicative group and marking the chosen embedding. Equations in such values can be handled by attaching all finitely many embeddings and keeping the required component by the mark.

The contrasting assertion is unconditional. Adding field-valued evaluations of **one** genuine nonsimple algebraic linear recurrence on $\mathbb Z$ makes even existential decision undecidable. Here simple refers to the minimal characteristic polynomial. Indeed in the expansion
$$
                      s(n)=\sum_\lambda P_\lambda(n)\lambda^n
$$
some $P_\beta$ has degree $t\ge1$. Write $S$ for the forward shift. Apply
$$
        (S-\beta)^{t-1}\prod_{\lambda\ne\beta}
                       (S-\lambda)^{1+\deg P_\lambda}.
$$
This kills the other terms and gives $(an+c)\beta^n$ with $a\ne0$, because a shift difference at the same base lowers degree by one and at a distinct base preserves it. Call the resulting evaluation $R(n)$. Then $R(n+1)-\beta R(n)=a\beta^{n+1}$, recovering the nonzero factor $\beta^n$ from the same sequence. Thus field tests recover the integer $n$ as a field value using only finitely many shifts and clearing denominators. Arbitrary polynomial equations over the integers are now expressible, giving undecidability by the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/slides/h10.pdf#page=2). This concerns the algebraic values used in the tests. The positive result still allows unrestricted addition and order on the integer indices themselves.

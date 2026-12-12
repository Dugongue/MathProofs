# Effective Mordell–Lang for rational lifts through finite maps

**Status.** Conditional written proof assuming [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). We use its bounded-degree and prescribed-constant clauses together. The geometric inputs are [Kawamata's structure theorems](https://www.numdam.org/article/CM_1981__43_2_253_0.pdf) in the detailed form of [Fujino, Theorems 4.4 and 9.3 and Lemma 10.3](https://www.math.kyoto-u.ac.jp/~fujino/quasi-albanese.pdf).

## 1. The theorem

Let A be a semiabelian variety over a number field k, given with its group operations. Fix k-points P₀,…,P_r and put

    a(n) = P₀ + n₁P₁ + ··· + n_r P_r,     n ∈ ℤ^r.

Let f:X→A be **any finite morphism** over k, with no dominance or smoothness assumption. Then

    {n ∈ ℤ^r | some x ∈ X(k) satisfies f(x)=a(n)}

is a computable finite union of cosets of subgroups of ℤ^r. If the lift x is also required to belong to a specified constructible subset over k, the answer is a computable Boolean combination of such cosets.

For closed immersions this is effective Mordell–Lang on a given finitely generated subgroup. A finite map adds, for example, the requirement that the specialization of a monic polynomial admit a rational root. On tori this removes the need for a separate power-factor argument at any fixed degree. The input uses specified points, so a Mordell–Weil generating algorithm is unnecessary.

## 2. The geometric dichotomy

For a geometrically integral normal X finite over A there are two cases.

* Its image is a translate of a connected semiabelian subgroup and X is finite étale over this translate.
* After a finite extension of the ground field there are a geometrically integral finite étale cover g:X′→X and a dominant morphism h:X′→Y, with Y positive-dimensional and of log general type.

Indeed the logarithmic Kodaira dimension of X is nonnegative. When the logarithmic Kodaira dimension is zero, the image also has logarithmic Kodaira dimension zero by pullback of log pluriforms under a generically finite dominant map to the image, using resolutions. Hence the image is a translate by Fujino's Theorem 4.4. Theorem 9.3 gives étaleness. In the positive case Lemma 10.3 gives the two maps and a base of dimension equal to the logarithmic Kodaira dimension of X. In that construction the projection to the base is algebraic, as in Step 3 of Fujino's proof using the semiabelian quotient after base change. Only the dominant morphism is needed here.

The dichotomy is effective in the following limited sense. The first case is decidable by computing the closed image, translating an algebraic point to the origin and testing the subgroup laws, then testing étaleness. In the other case search over algebraic coefficients for the two morphisms and a smooth projective resolution W of a compactification of Y with normal-crossing boundary D the reduced inverse image of infinity. Include a certificate of bigness of L=K_W+D, for instance a nonzero section of mL−H with m>0 and H very ample. Do not include exceptional divisors over the interior in D.

The search terminates even though the geometric theorem is stated over ℂ. The needed data involve finitely many equations for varieties, maps, chart descriptions and sections. Spread a complex witness and the chosen resolution over a finitely generated algebra over the algebraic numbers. After shrinking, geometric integrality, finite étale surjectivity, dominance, smoothness, the birational open charts, normal crossings and nonvanishing of the section persist. Specialize to a closed point there. All these properties can be checked on proposed algebraic data by standard algebraic elimination, normalization and Jacobian tests, with explicit inverses on birational opens. One may require a projective morphism from W to a projective closure of Y. The base in the structure theorem is quasi-projective since it is finite over a semiabelian variety.

## 3. Removing the positive case effectively

Use a fixed number field K containing the witness. Enlarge finitely many excluded places S so the group law, generators and their inverses extend over the ring of S-integers, the map f is finite, g finite étale and all morphisms and boundary containments above spread out. These exclusions can be found by clearing denominators of charts and certificates. Thus a(n) is integral outside S. Every k-rational lift x extends there by finiteness and properness.

Choose any geometric point x′ over x. Its field F=K(x′) has degree over K at most b=deg g. It is unramified over K away from S, by pulling the finite étale model back along x. In particular there is a computable uniform upper bound B for the normalized log discriminants of F and of every intermediate field. For example take N=b[K:ℚ] and sum

    (1+log_p N) log p

over rational primes below S or ramified in K. For a local field of absolute ramification index e the different exponent is at most e−1+e ord_p(e). Indeed after the maximal unramified part, differentiate the Eisenstein polynomial of a uniformizer. The nonzero derivative terms have distinct valuations modulo e and the leading term has the indicated order. Summing with residue degrees gives the bound.

Write y=h(x′). If y belongs to the isomorphism open of W over Y, it lifts there to a point w with field between K and F. The truncated count of D vanishes. In fact y is integral in Y outside S, and the proper map from W to the projective closure sends the boundary into infinity, also in the good reductions. Apply Theorem A over K with degree bound b, A in that theorem equal to L, identical height presentations, ε=1 and prescribed integer C<−B. The heights cancel. Outside the returned proper closed subset we would have

    0 ≤ d(K(w)) + C < 0.

Consequently y lies in a computable proper closed subset of Y, after adding the complement of the isomorphism open and taking the image of the exceptional set. Pull this subset back along h and map down by g. Dominance and finiteness give a proper closed subset of X. Take the union of its conjugates over k to descend it. Every desired k-rational x lies in this smaller-dimensional subset.

## 4. Solving the étale case

First compute the parameters with a(n) in the image translate T of a connected subgroup H. Over a finite extension choose t₀ in T and pass to A/H. Membership says the image of a(n)−t₀ is zero. The quotient can also be found by search for a surjective semiabelian group morphism with kernel H. Such presentations exist and the group laws, exact sequences and kernel equality are algebraically checkable.

Integer relations on any finite list of algebraic points of a semiabelian variety are effective. Project to its abelian quotient and compute the relations there. For a basis of that kernel, the remaining point combinations lie in the torus, so after splitting use algebraic multiplicative relations. For completeness, on the abelian quotient approximate the Néron–Tate pairing matrix for a symmetric ample bundle while enumerating exact integer relations. The dimension of the real kernel equals the rank of the relation lattice by Mordell–Weil and positivity modulo torsion. Positive principal minors certify rank lower bounds until the ranks add to the number of points. Saturate the relations found in their rational span. Their saturated generators map to torsion, whose orders and exact finite relations are obtained by finite search. Canonical heights are computable by doubling. An effective bound on |h(2P)−4h(P)| follows from a symmetric projective embedding and the bundle isomorphism [2]*L ≅ L^4, comparing two generating lists by regular chart bounds or homogeneous Nullstellensatz identities. Iterating gives a geometric error bound. These operations concern only the specified points.

The translate condition is therefore empty or a computable coset n=n₀+Bu. There is a k-point t=a(n₀) on T. Identify T with H using t. Let m be the degree of X over T. Pull back the cover under the map v↦t+[m]v from H. Over ℂ the pullback is trivial, since the fundamental group of H is abelian, its transitive monodromy on m sheets is an abelian transitive permutation group of order m, and multiplication by m kills its action. Equivalently the geometric pullback is a disjoint union of degree-one covers. The Galois action on these sheets is constant over H since each is a connected component mapping isomorphically to H. Hence the fiber has a k-point over t+[m]v for v in H(k) exactly when it does over t.

Use this argument at each of the finitely many representatives u modulo m, translating the base point accordingly. Differences along each residue class lie in [m]H(k). Test each representative fiber directly by zero-dimensional algebra over k. Retain entire successful cosets. The use of geometric fields for finding the translate has not enlarged the requested field of the lifts.

## 5. Descent and constructible conditions

Reduce X and split geometrically. A k-point lying on a component not defined over k also lies on its distinct conjugates. Treat their intersections by lower-dimensional recursion on the union of conjugates. On each geometrically integral component defined over k pass to its normalization. Over the isomorphism open a k-point lifts uniquely. Any k-point of the normalization maps to a valid k-point downstairs. Thus for the closed problem simply take the union of the normalization answer and the answer on the lower-dimensional complement of the isomorphism open. Apply §§2–4 to each normal component, decreasing dimension in the positive case. Zero-dimensional fibers and components are direct.

For the constructible version the same recursion works with the condition pulled back to normalizations and restricted to closed subsets. In the étale case restrict to one successful parameter coset as above. The pullback by v↦t+[m]v has finitely many k-defined sheets, and only these can supply k-points. Each is a section, computable as a degree-one component of the finite pullback. On a sheet the given condition pulls back to a constructible subset of H, evaluated at an affine group expression in the parameter variables. Use the already proved closed result for its closed pieces by the corresponding closed immersions, then Boolean operations. This proves the constructible assertion without interchanging an existential quantifier with set difference.

The theorem addresses arithmetic lifts through finite maps. Allowing arbitrary positive-dimensional fibers would also ask unrelated rational-point questions even for a constant parameter.

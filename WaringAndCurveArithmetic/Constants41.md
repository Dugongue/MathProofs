# Existential arithmetic over curve fields with only constant coefficients

Let $k$ be a number field, $C/k$ a fixed smooth projective geometrically integral curve and $K=k(C)$. The input in this note consists of polynomial equations over **$k$**. No nonconstant function on $C$ may occur among their coefficients.

**Theorem.** Solubility over $K$ is computably enumerable complete in either of the following cases.

1. $C$ has genus at least two.
2. $C$ has genus one, has a point at some real place of $k$, and its Jacobian has Mordell–Weil rank zero over $k$.

In particular when $k$ has a real place, among positive-genus curves **with a $k$-point**, there is the following dichotomy. If $C(k)$ is finite we obtain completeness. If $C(k)$ is infinite the existential answers are precisely those over $k$ itself. This is a distinction between reductions and does not presume decidability over $k$.

The hardness in the two numbered cases persists for systems soluble over every completion at a nontrivial absolute value. In case 2 one can use a single finite system with just **one rational integer parameter** varying. In that case, in every fixed degree at least three, ordinary and weighted Waring rank on absolutely irreducible concise forms over $k$ tested over $K$ can have a complete computably enumerable lower-cost problem in a fixed format, with only one varying coefficient and two consecutive costs. All local tests can give the lower answer.

The genus-one argument generalizes [the relative-unit method](Fields41.md) to arbitrary rank-zero Jacobians in this real setting. It does not use any assertion of undecidability over the number field. The higher-genus step uses [Moret-Bailly, Theorem 12.1](https://arxiv.org/pdf/math/0409103#page=68) with a separate elimination of nonconstant parameters. All constructions here are for a fixed curve. We do not require an algorithm finding all rational points on varying curves.

## 1. Testing real boundedness

Assume case 2. Put $E=\operatorname{Jac} C$ and $B:y^2=x^3-2$. The point $(3,5)$ has infinite order since its double has nonintegral first coordinate, by Nagell–Lutz. Thus $B(K)=B(k)$. Indeed a nonconstant map $C\to B$ would induce a $k$-isogeny $E\to B$, impossible by ranks. The rational affine first coordinates on $B$ are unbounded above, by taking multiples approaching the identity in the compact real group.

Use the following existential predicate on $R\in K$:
$$
     \exists a,b,w_1,\ldots,w_6\quad
           b^2=a^3-2,\qquad a-R=\sum w_i^2.
$$
It holds exactly when $R$ is bounded above on the domain of definition on every real locus of $C$. Necessity follows since $a\in k$ and points avoiding poles of all witnesses are dense on each nonempty real locus. Conversely take a rational $a$ as above strictly larger than all bounds. Then $a-R$ is positive in every ordering of $K$. Otherwise the generic point in a real closure gives a counterexample to the same strict inequality in the reals by the transfer principle for real closed fields, using the induced ordering of $k$. Apply Artin–Schreier and [Pop's six-square bound](https://www2.math.upenn.edu/~pop/Research/files-Res/2023-06_Moshe-Vol.pdf#page=1). Write $\mathcal B(R)$ for the predicate.

## 2. Integer arithmetic relative to a freely chosen map

Give $E$ a short Weierstrass equation $y^2=x^3+Ax+B_0$ over $k$. The quotient $E(K)/E(k)$ is infinite cyclic. It injects by the induced map on Jacobians into $\operatorname{End}_k E=\mathbb Z$, since an endomorphism at a real embedding acts by a real scalar preserving the period lattice, necessarily an integer.
 A closed point gives a rational divisor $D$ of positive degree $d$, and $P\mapsto[dP-D]$ gives a nonconstant map to $E$, proving nontriviality.

Take an even positive multiple $b_0$ of the exponent of the finite group $E(k)$. Then $b_0 E(K)$ is infinite cyclic with some generator $\gamma$ which is itself a $b_0$-multiple. At every real place where $C$ has points its real image is the entire identity component of $E$. Indeed doubling lands there, and a nonconstant genus-one map is étale, with nonempty open and closed image on that component by compactness. This component is a circle.

Choose an integer $c$ so large that $q=c+x$ is strictly positive away from the origin $O$ on all real loci of $E$ (the real cubics have lower bounds on the allowed $x$ coordinates). Put $r=y/(1+x^2)$, extended by zero at $O$. It is regular on the real loci and a local parameter at $O$ with $q r^2$ taking value one there.

Choose existentially any $N\ne O$ in $b_0 E(K)$. Write $N=[n]\gamma$ only for the proof. Use as integer domain $O$ together with those $M\ne O$ in this subgroup satisfying
$$
                            \mathcal B(q(N)/q(M)).
$$
For $M=[m]\gamma$ the test succeeds exactly when $n\mid m$. At a real point with $N=O$ the ratio has a positive blowup unless $M=O$ there too, in which case the orders cancel. The circle's $n$-torsion lies in its $m$-torsion exactly for the stated divisibility. This proves both directions since there is at least one nonempty real locus. Hence the domain is precisely $\mathbb Z N$.

With group addition and unit $N$, multiplication of the integers represented by $M,U$ giving $V$ is tested by
$$
                  \mathcal B\!\left(q(N)^3
                (r(M)r(U)-r(V)r(N))^2\right).
$$

Indeed at each real preimage of $O$ under $N$, $z=r(N)$ is a parameter and $r([j]N)=jz+O(z^2)$. For integer labels $j,h,l$ the difference in parentheses has leading quadratic coefficient $jh-l$. The displayed argument is bounded exactly if this vanishes. No other real poles are possible. To pin the label of $M$ to a scalar integer input $e$, test
$$
              \mathcal B\!\left(q(N)
                 (q(N)r(M)r(N)-e)^2\right)
$$
by the same expansion. These assertions include the zero label. The indicated rational functions are defined at the generic points used here, using the extended values at $O$.

All group operations and charts give finite existential systems over $k$. The integer Diophantine representation theorem now encodes any fixed computably enumerable set with scalar input $e$. For every allowed choice of the existentially quantified $N$ the interpretation gives precisely the intended answers.

## 3. Higher genus

By Moret-Bailly, Theorem 12.1, there is a Diophantine copy of the integers using coefficients in $K$, since $k$ embeds in a finite extension of an odd $p$-adic field. Thus there is a reduction of a complete computably enumerable set to systems with finitely many fixed nonconstant coefficients and an integer input encoded in the model.

A Diophantine model with an abstract unit need not identify labels with scalar integers. To avoid this issue in higher genus, use the interpretation with numerals written by repeated addition for the decision reduction. This gives a computable family of systems, without a fixed-format claim in this case.

Remove $C(k)$, finite by Faltings, and poles of the required coefficients from a nonempty affine chart. Existentially choose a point of this open and evaluate the coefficients there. Any such $K$-point gives a rational self-map of $C$ over $k$ which must be nonconstant since a constant map would give a $k$-point. It extends and is an automorphism by Riemann–Hurwitz. Thus all the coefficients have simply undergone the same automorphism of $K$ fixing $k$, preserving solubility in both directions. The generic point supplies a permissible choice. This gives the reduction using only coefficients in $k$.

Conversely in both cases witnesses can be enumerated by field arithmetic. For any curve with infinitely many $k$-points, specialize a putative solution away from its finitely many poles to get the stated comparison with $k$.

## 4. Local witnesses without changing the global predicate

Choose a biquadratic extension of $k$ with cyclic decomposition groups everywhere. For clarity, choose the first quadratic extension arbitrarily. Choose a principal prime of $k$ split in that extension with generator $\pi$ totally positive and congruent to one to sufficiently high order at the dyadic and ramified primes, by Chebotarev applied also to the narrow ray class field. The second extension by $\sqrt\pi$ splits at all these primes by Hensel and at every real place. At the new prime the first splits, and elsewhere both are unramified at finite places. Thus at each place at least one of the three quadratic subfields embeds in the completion.

Add the disjunction that one of these three quadratic fields embeds in the testing field. It fails in $K$ by regularity but succeeds at completions nontrivial on $k$.

Also choose a smooth projective curve $H/k$ of strictly larger genus than $C$ with a $k$-point, for example a high-degree Fermat curve. Add the alternative that $H\setminus H(k)$ have a point. This is an open of finite type by Faltings. It gives no $K$-point by Riemann–Hurwitz. At any completion trivial on the constants the absolute value corresponds to a closed point of $C$. Around a fixed rational point of $H$, an étale local coordinate and Hensel lifting give infinitely many distinct points over that completion by varying the coordinate in its residue disk. This suffices after removal of the finite set.

Finally combine charts by selectors and replace inequations by inverse variables. In case 2 pin the scalar input by one equation outside the selectors. Apply [the local rank transfer](../CurveTestsAndOptimalLists/Transfer40.md) over $k$, whose constructions use only linear algebra and rational constants in addition to input coefficients. This proves the form assertion. The same argument gives a single varying product for commutative local multiplication cost.

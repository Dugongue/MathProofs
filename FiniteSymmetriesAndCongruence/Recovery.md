# Sharp prime-density thresholds for distinguishing products of elliptic curves

## 1. The distance theorem

Let $K$ be a number field. For a product $A$ of elliptic curves over $K$ write
$$
 t_v(A)=\sum_{E\text{ in }A}(1+Nv-\#E(\mathbf F_v))
$$
at a finite place of good reduction, counting multiplicity. Define $d(A,B)$ to be the natural density, by norm among prime ideals of $K$, of the places where $t_v(A)\ne t_v(B)$. The density always exists.

For $k\ge1$ let
$$
 v(k)=\max\{2^a\le k\},\qquad
 u(k)=\max\{2^a3^b\le k\},
$$
with nonnegative integer exponents.

**Theorem 1.** Among nonisogenous products over $\mathbb Q$ of at most $k$ elliptic curves each, the smallest trace disagreement density is exactly
$$
 \boxed{\frac1{4u(k)}}.
$$
If all constituents are required to be non-CM the exact answer is $1/(2v(k))$. Both minima can be attained with exactly $k$ factors on each side.

For example the first four unrestricted distances are $1/4,1/8,1/12,1/16$. At $k=5$ the distance remains $1/16$. Cubic twisting is already visible at $k=3$.

Here is the general form. A geometric class consists of all elliptic curves over $K$ mutually isogenous over $\overline K$. For a class $\mathcal D$ put $M=\operatorname{End}_{\overline K}(E)\otimes\mathbb Q$ for a member $E$. Identify $M$ inside $\overline K$ by its action on the tangent line. Thus $M=\mathbb Q$ or an imaginary quadratic field. Set
$$
 e_{\mathcal D}=[KM:K],\qquad
 w_{\mathcal D}(k)=
 \begin{cases}
 u(k)& M=\mathbb Q(\sqrt{-3}),\\
 v(k)&\text{otherwise}.
 \end{cases}
$$

**Theorem 2.** Cancel common $K$-isogeny classes with multiplicity between $A$ and $B$. For each remaining geometric class $\mathcal D$ let $k_{\mathcal D}$ be the larger of the two remaining counts in that class. Then
$$
 d(A,B)\ \ge\ \max_{\mathcal D}\frac1{2e_{\mathcal D}w_{\mathcal D}(k_{\mathcal D})}.
 \tag{1}
$$
An empty maximum is zero. Within **each** fixed geometric class the bound for products with at most $k$ factors is attained, using exactly $k$ on each side before cancellation. Thus for a prescribed collection of allowed geometric classes the minimum for nonisogenous products is the least of the individual thresholds at $k$.

If some surviving non-CM class has just one distinct $K$-isogeny type after cancellation, then $d(A,B)=1$. In particular for any collection of pairwise geometrically nonisogenous non-CM curves, distinct finite multisets from it have distance one. For a finite catalogue of such multisets a single density-one set of places distinguishes every pair.

These are unconditional statements. They use classical Galois representation theory and finite character sums, with no assumption about zeros of $L$-functions. Compare [Rajan's recovery results](https://arxiv.org/abs/math/0207308) and [the symmetric-power setting](https://arxiv.org/abs/math/0410387). The support argument below refines the usual product uncertainty bound in the specific small exponents needed here. For the general finite abelian uncertainty principle see [Meshulam](https://arxiv.org/abs/math/0312407).

## 2. Which components give disagreement?

We detail the density argument to address possible cancellation between different geometric classes. Fix a prime $\ell$ and write $V_E$ for the covariant rational Tate module with scalars extended to $\overline{\mathbb Q}_\ell$. At good primes away from $\ell$ its arithmetic Frobenius trace is $t_v(E)$. We use [Faltings's semisimplicity and homomorphism theorems](https://doi.org/10.1007/BF01388432), also over finite extensions. In particular cancellation of $K$-isogeny classes preserves the difference of the traces, and if all classes cancel the products are isogenous. Conversely an isogeny forces equality of the multiplicities by applying $\operatorname{Hom}_K(E,-)\otimes\mathbb Q$.

In a fixed geometric class take a reference curve $E_0$. Put $K'=KM$ and $G_{K'}=\operatorname{Gal}(\overline K/K')$. For any member $E$, the space of geometric homomorphisms from $E_0$ to $E$ tensored with $\mathbb Q$ is a line over $M$ by composition on the right. The action on the endomorphism field is the ordinary Galois action on $M$, by the tangent description. Thus $G_{K'}$ acts on the line via a finite character $\xi_E$ with values in the roots of unity of $M$. Finiteness follows since a nonzero homomorphism is defined over a finite extension. Two such characters agree exactly when their curves are $K$-isogenous. Indeed their quotient is the character on the line of homomorphisms between the curves. Triviality gives a line fixed over $K'$. When $[K':K]=2$ the remaining involution is semilinear and has a nonzero fixed vector. For a nonzero vector $z$ add its transform, or if that sum vanishes multiply $z$ by an element of $M$ negated by the involution. Clear denominators to get an isogeny.

Let $c_E$ be the signed nonzero multiplicities within this class, one per $K$-isogeny type, and set
$$
 f_{\mathcal D}(g)=\sum_E c_E\xi_E(g)\quad(g\in G_{K'}).
$$
We claim that the disagreement density is exactly the probability, under normalized Haar measure on $G_K$, of the union of the events
$$
 g\in G_{K'},\qquad f_{\mathcal D}(g)\ne0
 \tag{2}
$$
over all surviving classes. They factor through a common finite Galois quotient and are conjugation invariant, since conjugation acts on the character values through $M$.

Choose an open normal subgroup $U$ of $G_K$ fixing all the geometric homomorphisms among the curves and lying in all $G_{K'}$. On $U$ the reference representations are semisimple, and distinct geometric classes have no common simple summand by Faltings. In the non-CM case each reference is absolutely irreducible by its scalar endomorphism algebra. In the CM case it splits into the two different one-dimensional eigenspaces of $M$. Indeed the commuting endomorphism algebra after extending scalars is a product of two fields isomorphic to $\overline{\mathbb Q}_\ell$. These assertions remain true on **every** open subgroup of $U$.

Fix a coset $gU$. Using a nonzero geometric homomorphism to identify the Tate modules with the reference, the action of $gu$ becomes the reference action multiplied on the right by the action of $\xi_E(g)$ when $g\in G_{K'}$. Thus in the non-CM case the signed trace on that coset is the trace of the reference action times $f_{\mathcal D}(g)$. In the CM case outside $G_{K'}$ the two eigenlines are exchanged and the trace is zero. Inside $G_{K'}$ the two reference eigencharacters are multiplied by the two embeddings of $f_{\mathcal D}(g)$.

If no event (2) holds, the trace difference vanishes identically on this coset. If any holds, it cannot vanish identically on **any open subcoset**. Indeed, on such a subcoset the trace difference is a sum of matrix coefficient functions $u\mapsto\operatorname{tr}(C_\lambda\rho_\lambda(u))$ for pairwise inequivalent absolutely irreducible representations of the smaller subgroup. At least one $C_\lambda$ is nonzero since each reference action at the coset representative is invertible. The span of the simultaneous representation matrices is the full product of matrix algebras. This follows by taking the image of the group algebra, which acts faithfully on the direct sum of these simple modules, so its radical is zero and its simple factors are the indicated endomorphism algebras. The trace pairing then proves the assertion.

For clarity, a nonidentically vanishing trace as just described has a zero set of Haar measure zero. Work in the compact image of $U$ on the sum of the Tate modules, with its Zariski closure over $\overline{\mathbb Q}_\ell$. If the algebraic zero set on a translated copy of this image has positive measure, translate back and take an irreducible closed subset of least dimension in that zero set with positive measure. Distinct translates of this subset by the compact group have pairwise intersections of measure zero, since translating an intersection back puts it in a proper closed subset of the chosen variety. Hence there are only finitely many translates. Its stabilizer has finite index and is closed by continuity on the algebraic variety, hence open. The zero set therefore contains a full open coset through any image point of the chosen subset, a contradiction.

Finally (2) is a finite union of congruence conditions in a finite Galois quotient. Within that union the exceptional trace-zero set is approximated from above by imposing trace zero modulo increasing powers of $\ell$ in integral Tate bases. These are conjugation-stable conditions in finite quotients, with Haar probabilities tending to zero. Ordinary Chebotarev applied at each finite level gives upper natural density zero for the exceptional set. This proves the claim, including existence of the density. If a non-CM class has only one surviving type, its event always holds.

## 3. The finite character estimate

Let $f$ be a nonzero sum of $s$ distinct complex characters of a finite abelian group with nonzero coefficients. Write $\delta(f)$ for the fraction of arguments where $f\ne0$. Divide by one character and quotient by the common kernel of the remaining characters, leaving the fraction unchanged. If the resulting group is a 2-group then
$$
 1/\delta(f)\le v(s).
$$
If its order has only prime factors two and three then
$$
 1/\delta(f)\le u(s).
$$
Moreover in the latter case if the group has even order the right side can be replaced by $2u(\lfloor s/2\rfloor)$.

To prove this, use induction on group order, the trivial case having $s=1$. Restrict the characters to a subgroup of order $p=2$ or $3$, taking $p=2$ whenever possible. Since the normalized characters separate the group and include the trivial one, there are $a$ distinct restrictions with $2\le a\le p$. In each restriction class remove a common character, leaving a character sum on the quotient. Choose the smallest class, of size at most $\lfloor s/a\rfloor$. On every coset where its sum is nonzero the original function is nonzero on at least $p-a+1$ points. For $a=p$ this is invertibility of the character table. For $a=2<p=3$ a two-term sum has at most one zero unless identically zero. Thus the reciprocal fraction is at most $p/(p-a+1)$ times the inductive bound for that class. This factor is at most $a$, and multiplying a permitted integer by $a$ keeps it of the permitted form. Taking $p=2$ first gives the final refinement.

In (2) the coefficients are signed integers. Write $k=k_{\mathcal D}$, so $s\le2k$ and both the positive and negative masses are at most $k$. If $M\ne\mathbb Q(\sqrt{-3})$ the roots of unity have order dividing four. The 2-group bound gives $1/\delta\le2v(k)$. For $M=\mathbb Q(\sqrt{-3})$ the order divides six. The even-order refinement gives $1/\delta\le2u(k)$ unless the normalized quotient has odd order.

In that last case all character values after removing the common character are cube roots of unity. Let $A,B$ be the positive and absolute negative masses. Orthogonality gives $\mathbb E|f|^2=\sum c_E^2\ge A+B$, and pointwise
$$
 |f|^2\le A^2+AB+B^2.
$$
Indeed the two sums lie in scaled equilateral triangles and the largest distance is attained at vertices. Hence
$$
 1/\delta\le\frac{A^2+AB+B^2}{A+B}\le\frac32 k\le 2u(k).
$$
The middle expression is increasing in each mass. For the last inequality $u(k)\ge3k/4$ follows directly up to $k=7$. In each interval $[2^a,2^{a+1}]$, $a\ge3$, use the permitted integers $2^a$ times $1,9/8,3/2,2$, whose consecutive ratios are at most $4/3$. This finishes the finite estimate. Since the event in (2) is tested on a subgroup of index $e_{\mathcal D}$, (1) follows.

## 4. Attaining all the bounds

Fix a geometric class and an elliptic curve in it. Put $K'=KM$ as above. Except in the case $M=\mathbb Q(\sqrt{-3})$, take $a$ with $2^a=2v(k)$ and choose $a$ independent quadratic twists remaining independent over $K'$. For example choose distinct rational primes unramified in $K'$ and take their square roots. The valuations at primes above them certify independence.

For $M=\mathbb Q(\sqrt{-3})$ use the model $E_0:y^2=x^3+1$, which belongs to that geometric class since complex elliptic curves with the same CM field are isogenous by commensurability of their period lattices up to scaling. Write $u(k)=2^{a-1}3^b$ with $a\ge1$. Take $a$ independent quadratic characters and $b$ independent cubic characters over $K'$, from square and cube roots of distinct unramified rational primes. The field $K'$ contains the sixth roots of unity, so Kummer theory and valuations give a character subgroup of order $2^a3^b=2u(k)$. Every product of these characters occurs on the homomorphism line of a twist defined over $K$. In fact for a product $z$ of the indicated radicals with arbitrary exponents, $z^6\in K$, and
$$
 (x,y)\longmapsto (z^2x,z^3y)
$$
identifies $E_0$ with $y^2=x^3+z^6$. On the homomorphism line the character is the radical character or its inverse according to the identification of the sixth roots with automorphisms. Either way all the characters occur.

In both cases let $H$ be the resulting character subgroup of order $2w_{\mathcal D}(k)$. Choose a surjection $\epsilon:H\to\{1,-1\}$, possible since $a\ge1$. Form one product from the positive characters and another from the negative characters, with one elliptic curve per character. Their signed sum
$$
 \sum_{\xi\in H}\epsilon(\xi)\xi(g)
$$
is $|H|$ when evaluation at $g$ agrees with $\epsilon$, and zero otherwise. The evaluation homomorphism from $G_{K'}$ onto the dual of $H$ is surjective by finite abelian duality, so the nonzero fraction is $1/|H|$. Formula (2) gives density exactly $1/(2e_{\mathcal D}w_{\mathcal D}(k))$. Padding both sides with identical additional factors brings the counts up to $k$. Over $\mathbb Q$ the class with $M=\mathbb Q(\sqrt{-3})$ has $e_{\mathcal D}=2$ and gives the unrestricted minimum. Non-CM classes have $e_{\mathcal D}=1$ and give the other assertion of Theorem 1.

## 5. A recovery consequence

Let $D$ denote one of the optimal minimum distances above. At an arbitrary set of places of upper natural density strictly below $D$, one may erase the traces without losing uniqueness of the product up to $K$-isogeny. One may instead allow arbitrary incorrect traces on a set of upper natural density strictly below $D/2$. Indeed the union of two possible corruption sets would otherwise have to contain the disagreement set. Both strict thresholds are sharp. Erase precisely the disagreement set of a minimizing pair, or split that set alternately in norm order and report one product's values on one half and the other's on the other half.

These statements concern uniqueness from infinite data. For a fixed finite catalogue with all isogeny duplicates removed, the corresponding pairwise proportions up to a norm bound converge simultaneously. Thus any fixed strict margin below the thresholds suffices for uniqueness from every sufficiently long initial segment with that margin. No effective uniform rate of convergence is claimed.

## 6. Uniformity and finite observations on high-rank orbits

**Theorem 3.** Fix finitely many elliptic curves over $K$. On products from that list, the disagreement proportions at common good places of norm at most $X$ converge to the densities of §2 **uniformly in all multiplicities**, without bounding the number of factors. If the list consists of $n$ pairwise geometrically nonisogenous non-CM curves, then the fraction of trace vectors lying in a proper real linear subspace tends to zero uniformly in that subspace.

**Proof.** Work at common good places away from $\ell$. On each of the finitely many cosets $\sigma U$ of §2, consider the space of coefficient vectors $c\in\mathbb Q_\ell^n$ and the subspace $Z_\sigma$ on which the trace combination
$$
 F_c(g)=\sum_i c_i\operatorname{tr}V_{E_i}(g)
$$
is identically zero on that coset. For $c\notin Z_\sigma$, the zero set there has Haar measure zero. Indeed after collecting terms by common reference representations as in §2, a nonzero matrix coefficient remains nonzero as a function on every open subcoset. The argument uses only inequivalence on open subgroups and works over $\overline{\mathbb Q}_\ell$.

The corresponding exceptional proportions tend to zero uniformly for $c\notin Z_\sigma$. Otherwise choose a sequence $X_j\to\infty$ and vectors with positive proportions bounded away from zero on the conjugacy saturation of this coset. Subtract the component in $Z_\sigma$ using a fixed complementary space. This does not affect the trace combination there, including on conjugates. Rescale to integral $\ell$-adic coefficients of maximum absolute value one, preserving the zero set. By compactness pass to a limit vector $c_*$ in the complement, still of norm one. For each fixed $r$ and all sufficiently large $j$, any counted equality implies $F_{c_*}=0\bmod\ell^r$. This last test within the conjugacy saturation factors through a finite Galois quotient, so by Chebotarev its limiting proportion equals its Haar probability. Letting $r$ grow gives zero, a contradiction. The finite quotient counting the cosets themselves is independent of the coefficients. This proves uniform convergence.

In the pairwise geometrically nonisogenous non-CM case each $Z_\sigma$ is zero. For any real hyperplane, the rational vectors in it span a proper rational subspace, and hence are contained in a rational hyperplane. The uniform assertion therefore covers real subspaces too. $\square$

Apply this to any $n$ distinct points of the nonthin union of translation orbits in [the elliptic K3 construction](Orbits.md). Their fibres have rational rank at least 18, and the required non-CM and geometric nonisogeny properties hold without analytic hypotheses. Fix $s\ge n$ and draw $s$ primes independently and uniformly among common good primes up to $X$. With probability tending to one, **every** $n$ rows of the $s$ by $n$ matrix of fibre traces are linearly independent. Indeed for a given selection expose its rows successively. At each stage the previous span is proper, so the conditional chance of landing in it tends uniformly to zero. Take a finite union over selections.

On this event the $s$ corresponding weighted trace sums determine arbitrary real weights, even with $a$ erased and $b$ arbitrarily corrupted observations whenever $a+2b\le s-n$. Two different weight vectors agree on at most $n-1$ rows. The minimum number of differing rows is exactly $s-n+1$, since a nonzero vector can annihilate any $n-1$ rows. The probability statement concerns fixed $n,s$ and fixed curves. It gives no rate uniform in the heights of the chosen points.

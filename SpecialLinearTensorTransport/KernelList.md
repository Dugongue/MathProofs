# Almost perfect product pairings from a short list of kernels

Fix a finite field $k=\mathbb F_q$ of **characteristic two**. Use the bilinear convention $hT(x,y)=T'(fx,gy)$ and let $N$ be the side length of a concise cube. Define
$$
       r_k=N-\max_{\lambda\in Z^*}\operatorname{rank}\lambda T,\qquad
       r_{\rm geom}=N-\max_{\lambda\in (Z_{\bar k})^*}
                                      \operatorname{rank}\lambda T_{\bar k}.
$$
The two numbers need not be supplied or equal.

**Theorem.** Suppose the source has geometric border rank $N$ and has invertible contractions in the first two modes over the algebraic closure. The complete set of attainable joint determinant triples to any target can be computed deterministically using ordinary TI decision over $k$ in either of the following bounds including construction and query sizes.
$$
              q^{O(r_k)}\operatorname{poly}(N),\qquad
              N^{O(1+r_{\rm geom})}.
$$
In particular a logarithmic **rational** deficit or a bounded **geometric** deficit suffices for a polynomial-time reduction. No contractions, border decompositions or certificates are needed. The same result holds without a border rank assumption whenever the centroid has dimension at least $N$ and the first two geometric invertibility conditions hold.

This extends the three-mode positive case of [TwoSocle, Section 5](TwoSocle.md). By Sections 1–4 there, even the bound $r_k\le N^\epsilon$ for any fixed $\epsilon>0$ retains the unrestricted problem over fixed fields of size greater than two. The question is [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 1. Passing to local factors

By [TwoSocle, Section 5](TwoSocle.md), stopping before use of the third contraction, we can recognize and put such a cube in multiplication coordinates of a commutative unital associative algebra over $k$.
Use [Frobenius, Sections 1 and 4](Frobenius.md) for the actual coordinate changes, local decomposition and final determinant bookkeeping. Omit the socle dimension test in that algorithm. The remaining problem is to find all $k$-determinants of unital algebra isomorphisms of local factors. There are polynomially many pairs. Local deficits add for direct products because the product pairings are block diagonal and the functionals can be chosen independently. The same is true after extending scalars.

The local isomorphism tests below use the structure constants and the canonical actions on subspaces and quotients. They do not require an ordinary TI witness. To group factors by isomorphism type one can also use ordinary TI with the algebra multiplication and identity marked. Thus only comparisons from a source factor to potential targets require the deficit-dependent work. For the final determinant set a single matching by isomorphism type and the swaps of equal factors suffice.

## 2. Representatives for near-perfect pairings

Let $R$ be any finite commutative local algebra over a finite extension $E/k$, with residue field containing $k$. For $\lambda\in R^*=\operatorname{Hom}_E(R,E)$ set
$$
           I_\lambda=\{x: \lambda(xR)=0\}=\operatorname{Ann}_R(\lambda)
$$
where $(x\lambda)(y)=\lambda(xy)$. This is a proper ideal when $\lambda\ne0$. If $\dim_E I_\lambda=t$, the cyclic submodule $R\lambda$ has $E$-codimension $t$. The **unit orbit** of $\lambda$ consists of the elements of $R\lambda$ outside $(\operatorname{rad}R)\lambda$. Indeed every element has the form $a\lambda$, and an equality of such elements determines $a$ modulo the proper ideal $I_\lambda$. In particular this orbit contains an affine $k$-subspace of codimension at most
$$
                           [E:k]t+1
$$
in the whole dual, by choosing one nonzero $k$-linear functional on the top quotient and setting its value to one. All its points have the same annihilator.

A deterministic set meeting every affine subspace of codimension at most $c$ in $k^b$ has construction cost $q^{O(c)}\operatorname{poly}(b)$. Take the trace multiset of [Heavy](Heavy.md) at bias $q^{-c}/2$. Explicitly, for an extension $K/k$ of smallest positive degree with $|K|\ge2bq^c$ take
$$
             (\operatorname{Tr}_{K/k}(a u^i))_{0\le i<b}
                   \qquad(a,u\in K).
$$
For any nontrivial additive character, averaging over $a$ leaves only the roots of a nonzero polynomial in $u$ of degree below $b$. Fourier averaging on a quotient thus estimates a coset frequency within $q^{-c}/2$, less than its uniform mass. Exhaustive irreducibility testing in these sizes suffices to construct $K$. Consequently one can list **all** ideals $I_\lambda$ with $\lambda\ne0$ and $\dim_E I_\lambda\le t$ in time
$$
               q^{O([E:k]t)}\operatorname{poly}(\dim_k R).
                     \tag{1}
$$
Compute the kernels at the sampled functionals by linear algebra, discarding zero functionals and excessive dimensions. This is an exact list even if the set of defining functionals is much larger.

For each listed ideal $I$, the quotient $R/I$ is Frobenius over $E$ since the defining functional descends and has perfect product pairing. This is the property used below. The functional itself need not be preserved.

## 3. The rational bound

Take $R=A$ a source local factor and $E=k$. Increase $t$ from zero until a nonzero functional of deficit at most $t$ is found by Section 2. The stopping value is exactly the local rational deficit. Fix one resulting ideal $I$. For a target local factor of matching dimension construct the entire list with this threshold. Every isomorphism carries $I$ to a listed ideal $I'$ by transport of functionals. It suffices to compute determinants with $I\mapsto I'$ for each candidate separately.

Use the ordinary system for a unital isomorphism $\phi:A\to A'$ together with inclusion arrows for $I,I'$ and quotient projections. In chosen bases the induced map on $I$ contributes one determinant and that on the quotient another. Multiply them with the fixed basis-change correction, using bases of the ideals followed by lifts of quotient bases. Enforce the first determinant by the top exterior power of $I$, built by successive multiplication by vectors over $k$. For dimension zero the determinant is one. For the second apply [Frobenius, Sections 2–3](Frobenius.md) to the local Frobenius quotient in characteristic two. Specifically, try every residue isomorphism and every value of the norm of the socle multiplier. These data determine the quotient determinant by squaring and the bijectivity of squaring on $k^\times$.

Impose all tests **jointly** with the original algebra isomorphism. As in [Operators, Section 3](Operators.md) and [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4), the named spaces, arrows and bilinear operations compile to ordinary TI decisions with polynomial overhead. The extra exterior construction uses total dimension at most $2^t$ and the quotient tests have polynomial size. Thus (1) and the bound on the number of threshold attempts give the stated rational running time.

## 4. The geometric bound

It is important here to keep the **original comparison over $k$** when using larger fields for the test. We detail how this works and how to bound the cost when a residue field itself is large.

Let $F$ be the residue field of $A$ of degree $d$ over $k$ and put $u=\dim_k A/d$. Regard $A$ as an algebra over the canonical coefficient field $F$ in $A$. Indeed the fixed elements of $x\mapsto x^{q^d}$ give a subfield mapping bijectively to the residue field. Injectivity follows from nilpotence. To lift a residue, iterate this map on any representative until successive iterates agree, which holds after the initial nilpotent difference has been raised to a power at least $\dim_k A$. This is canonical and computable by linear algebra.

Over the algebraic closure of $k$ the algebra splits into $d$ conjugate local algebras, one for each embedding of $F$. Indeed $F$ is separable, and extending an algebra with nilpotent radical and residue equal to its ground field leaves it local. Thus if $\rho$ is the minimum deficit of the $F$-algebra over the closure, the geometric deficit of the $k$-factor is $d\rho$. The $d$ minima agree by conjugation.

Take $E/F$ of least positive degree $s$ with $|E|>u$ and form $R=A\otimes_F E$. This is still local with residue $E$. A product pairing of deficit exactly $\rho$ exists over $E$. Some minor of size $u-\rho$ in the generic product pairing is a nonzero polynomial of degree at most $u$. Since the field is larger than the degree it cannot vanish on the whole grid. There is no need to find or test this polynomial.

If $s=1$ then the rational local deficit is exactly $d\rho$. To see the upper bound, compose the $F$-functional with a nonzero $k$-functional $F\to k$. A nonzero value on the ideal $xA$ gives all $F$ values there by scaling, so the annihilator is unchanged and its $k$-dimension is $d\rho$. The lower bound follows by extension to the closure. Thus in this case use Section 3 directly. In particular we never enumerate a large residue field.

If $s>1$ then $|F|\le u$ and $|E|\le u^2$. Both fields can be handled explicitly, including constructing the extension by trial of monic polynomials and all possible factors. For each of the $d$ possible residue isomorphisms $\sigma:F\to F'$ identify $F'$ with $F$ via $\sigma$ and extend the target algebra in the same way. After this identification an original $k$-algebra comparison inducing $\sigma$ is $F$-linear and has a unique induced $E$-linear comparison on $R$. Construct one source ideal at the first successful threshold $\rho$ and the complete target list by Section 2 over $E$.

Require the original algebra comparison, the chosen $\sigma$, and the induced map between scalar extensions together. Use inclusion of the original algebras into the extended ones and the $E$ action with a pinned copy of $E$ as a $k$-space. The original vectors span over $E$, so the extended map is forced. Conversely every original comparison with the chosen residue action extends. Impose the candidate ideal match on that map. To compute its $E$-determinant, use the top exterior power over $E$ on the ideal and the characteristic-two Frobenius calculation over $E$ on the quotient. The latter has residue just $E$, with identity comparison, so one may try all nonzero socle multipliers directly. The ideal determinant test can likewise try all of $E^\times$. All $E$-bilinear constructions, including the exterior multiplication arrows, are $k$-bilinear operations on the underlying $k$-spaces. Thus they use the same ordinary TI oracle over $k$. From each affirmative joint answer obtain the full $E$-determinant in fixed bases including the adaptation factors for the ideal.

Take these fixed bases of $R,R'$ to be extensions of $F$-bases of $A,A'$ after the residue identification. The computed determinant belongs to $F^\times$ and equals the determinant of the corresponding $F$-linear map before extension. Its norm to $k$, corrected for the known basis identifications including $\sigma$, gives exactly the original determinant. This follows by expanding the $F$-bases in a common $k$-basis of $F$, just as in [Frobenius, equation (3)](Frobenius.md). Taking a norm all the way from $E$ instead could lose information.

Since $[E:k]=ds$ and $s=O(1+\log_q N)$, (1) costs at most $N^{O(1+d\rho)}$. Explicit enumeration of elements in the $s>1$ case adds only polynomial cost. The ideal exterior power has total $E$-dimension $2^\rho$. This proves the second bound by summing the costs over the local comparisons.

## 5. Why the two deficits differ

For a concrete algebra example let $W=k^2$ and take $A=k\oplus V\oplus W$ with its usual scalar unit. Decompose $V$ into one space of dimension $l$ for each line in $W$. On each such space use the ordinary dot product times a chosen generator of its line as multiplication into $W$. All other products inside $V\oplus W$ vanish. This defines an associative algebra since all triple products in the maximal ideal vanish.

For a functional nonzero on $W$, the pairing has rank two plus the rank of the induced form on $V$. Indeed the unit pairs with one direction of $W$, and this pair can eliminate all unit cross terms with $V$ without changing that form. Functionals zero on $W$ give rank at most two. Every rational nonzero functional on $W$ kills exactly one listed line, but over the algebraic closure some kill none. The rational and geometric deficits are thus $1+l$ and $1$, respectively. The example concerns the centroid version of the theorem and requires no claim about smoothability.

For context on comparisons after changes of the ground field see the introduction of [OpenAI, *Adelic comparison for tensors and Hodge filtrations*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). Here all changes are finite extensions and all determinant constraints must hold on the same original comparison. The argument relies on the large size of the cyclic module of a near-perfect functional. It gives no polynomial guarantee when both deficits grow faster than logarithmically.


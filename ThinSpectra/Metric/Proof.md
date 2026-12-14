# A pure Banach theory with a prescribed countable-model spectrum

## 1. Transfer theorem

Let $T$ be a complete first-order theory in a countable language with infinite models. By a definitional expansion write it in positive finite arity relations $R_1,R_2,\ldots$. Use graphs for functions, singleton predicates for constants, discard decided nullary relations and pad a finite list with dummy unary predicates. Write $M_{\le j}$ for the reduct to the first $j$ relations.

**Theorem.** For every sufficiently small $\epsilon>0$ there is a complete continuous theory in the pure language of real Banach spaces with the following properties.

1. Its separable models up to linear isometry are exactly
   $$
   X(M,h),\qquad M\models T\text{ countable up to isomorphism},\qquad
   h\in\{0,1,2,\ldots,\aleph_0\}.
   $$
   Two entries are isometric exactly when both indices agree. Coding and decoding on presentations are Borel.
2. All these spaces are renormings of the same separable Hilbert space. The norms lie between the Hilbert norm and $(1+\epsilon)^{1/8}$ times it. Their eighth powers are continuous polynomials. The norms are real analytic off zero, uniformly convex and uniformly smooth with quadratic bounds independent of $T$.
3. Set $d(M,N)=2^{-j}$ if $j$ is the first index with $M_{\le j}\not\cong N_{\le j}$, and zero if there is no such index. With absolute constants $c,C>0$,
   $$
   c\epsilon d(M,N)\le
   \log d_{\rm BM}(X(M,h),X(N,k))
   \le C\epsilon d(M,N).
   $$
   Here $d_{\rm BM}$ is the infimum of $\|U\|\|U^{-1}\|$ over bounded linear isomorphisms. Thus almost isometry sees precisely the finite reducts, with possibly different bijections at different levels. Isometry sees the full structure and $h$.

We use real Banach spaces as metric structures with a sort for each integral-radius closed ball, rational linear operations, inclusions, zero and norm, as in [Ben Yaacov, Berenstein, Henson and Usvyatsov](https://math.univ-lyon1.fr/~begnac/articles/mtfms.pdf). A complete theory specifies the value of every continuous first-order sentence. There is no named Hilbert norm, basis, graph or additional predicate.

For context compare [Melleray on isometry complexity](https://doi.org/10.1002/malq.200610032), [Cúth, Doucha and Kurka on reductions of distances](https://arxiv.org/abs/2004.11752), and [Ferenczi and Rosendal on displaying groups](https://homepages.math.uic.edu/~rosendal/PapersWebsite/Representations_of_Polish_groups20.pdf). Here it matters that **all** separable models of a single theory admit the description. A coding into a Borel subclass alone would leave that issue open.

## 2. The norm

Make a weighted graph $I=I(M)$ with edge digits $b_{ij}\in\{0,1,2\}$ on unordered pairs, default zero.

* Use one root of weight 1 and a vertex of weight $1/2$ for each element of $M$.
* For **every** ordered tuple of the arity $r$ of $R_j$, create a path of $r+1$ fresh vertices $v_0,\ldots,v_r$, each of weight $2^{-j-1}$. Use digit 1 on path edges and from $v_i$ to the $i$th entry for $1\le i\le r$. Join $v_0$ to the root by digit 1 or 2 according as the relation is false or true.

Weights and digits recover the structure. Within a level the paths are disjoint and the root marks their starting ends. The same assertion up to any fixed level recovers the corresponding reduct. Every structure isomorphism extends uniquely to a weighted graph isomorphism.

On $\ell_2(I)\oplus_2 H_h$, where $H_h$ is real Hilbert of dimension $h$, denote the Hilbert norm by $q$, and write $a_i$ for the vertex weights. Set

$$
 R(x)=\sum_i a_i x_i^8+
 \sum_{i<j} b_{ij}\min(a_i,a_j)x_i^4x_j^4,\qquad
 P(x)=q(x)^8+\epsilon R(x),\qquad \|x\|=P(x)^{1/8}.
$$

There are no coordinates from $H_h$ in $R$. The arbitrary order on vertices merely counts edges once. We have $0\le R\le(\sum_i x_i^4)^2\le q^8$. The polynomials on finite supports extend continuously, by the polarization bound for symmetric multilinear forms, with absolute derivative bounds through order two on the Hilbert unit sphere. In particular the Hessian of $P^{1/4}$ there is $2I+O(\epsilon)$ in operator norm by the chain rule. By homogeneity for a universal sufficiently small $\epsilon$ it lies between $I$ and $3I$ everywhere off zero. Along lines through zero the squared norm is a quadratic, so integration along lines works there as well. The sublevel body is convex and symmetric, hence its gauge is a norm. Second differences of the squared norm give for unit vectors $x,y$
$$
 \|(x+y)/2\|^2\le 1-q(x-y)^2/8,\qquad
 (\|x+ty\|+\|x-ty\|)/2\le (1+3t^2/2)^{1/2}.
$$
These imply the asserted uniform estimates. Analyticity follows from the polynomial formula.

## 3. Ultraproducts and the hidden Hilbert norm

Allow arbitrary infinite $M$ and arbitrary $h$ temporarily. In a metric ultraproduct of these spaces the Hilbert norm $q$ gives the same underlying ultraproduct vector space, by uniform equivalence. At each fixed level the unit coordinate vectors indexed by ultraproduct vertices give an orthonormal set for $q$. Together these are exactly the displayed vertices of the graph of the ordinary ultraproduct of the structures, since every individual relation has finite arity. Call the orthogonal complement $H'$.

**Ultraproduct formula.** The norm is exactly the formula of §2 on this graph with extra space $H'$. Indeed on a bounded ball terms involving weights $\le a$ contribute at most $a q^8$. Terms involving any coordinate of absolute value at most $\delta$ contribute at most $2\delta^2 q^6$, by summing fourth powers on such coordinates. In finitely many levels only boundedly many coordinates per vector survive the cutoff. On an ultrafilter-large set their number and levels are fixed, and one can list them as sequences of vertices. Their limiting entries and digits give the formula. One may take cutoffs avoiding the absolute values of the countably many nonzero limiting coordinates of the given vector, then let the cutoffs tend to zero.

For any Hilbert-weakly null bounded sequence $y_n$ with $q(y_n)^2\to b$, for fixed $x$ we have
$$
 [t^2]P(x+t y_n)\to4q(x)^6 b,\qquad
 [t^6]P(x+t y_n)\to4q(x)^2 b^3. \tag{1}
$$
For $R$ both limits vanish. Approximate $x$ by finite vertex support plus its Hilbert part. On that support the entries of $y_n$ tend to zero, so one may replace them by zero at vanishing cost. For disjoint supports the only mixed power in $R$ is four. The Hilbert part of (1) follows by expansion.

In particular any infinite-dimensional subspace isometric to a Hilbert space for the displayed norm lies in $H_h$. For a unit vector $x$ in it take an orthonormal sequence perpendicular to $x$ in that subspace and pass to a subsequence as above. It is weakly null by boundedness of the inclusion. The two left sides are both 4, forcing $q(x)^2=b=1$ and $R(x)=0$.

Here are details giving uniform definability of $q$ in the pure Banach language. On each fixed ball one can extract any coefficient of $P(x+t y)$ by interpolation at nine fixed rational values of $t$. For each $n>1$ choose a finite rational $1/n$-net approximating the Euclidean unit sphere of $\mathbf R^n$, with approximants within $1/n$ of the sphere. For a tuple $y_1,\ldots,y_n$ in the native radius-two ball let $E_n$ be the largest absolute difference on this net between the Euclidean norm of the coefficient vector and the native norm of the linear combination. If $E_n=O(1/n)$ the resulting linear map has norm at most $(1+1/n+E_n)/(1-1/n)$ by the net estimate. The triangle inequality then shows every fixed initial tuple becomes Euclidean in the ultralimit.

Take the infimum over these tuples of
$$
 \frac14[t^6]P(x+t y_1)+n E_n .
$$
Each expression is a bounded continuous-logic formula after rescaling its range. For fixed $n$ the infimum is at most $q(x)^2$. Indeed use disjoint normalized sums of arbitrarily many element coordinates. On their span $R$ tends uniformly to zero on bounded balls, and the first vector is weakly null, so (1) applies. Conversely a fixed shortfall along any sequence $n\to\infty$ would have witnesses with $E_n=O(1/n)$ by boundedness of the extracted coefficient. In their ultraproduct the entire sequence of tuple positions spans an isometric Hilbert space. Thus $y_1$ lies in $H'$ and has $q=1$. In that case the coefficient divided by four is $q(x)^2+6\langle x,y_1\rangle^2$, a contradiction. This proves uniform convergence to $q^2$. The inner product and $R$ follow by polarization and subtraction.

## 4. Exhausting the separable models

All countable $M\models T$ and separable $H_h$ give the same continuous theory. Indeed by the classical [Keisler–Shelah theorem](https://shelah.logic.at/papers/13/) take isomorphic ultrapowers of two such $M$ by a common ultrafilter. Make the ultrafilter countably incomplete if necessary by iterating with a free ultrafilter on the natural numbers. Write $\kappa$ for the cardinal of the ultraproduct of the natural numbers by this ultrafilter. The metric ultrapowers have density at most $\kappa$ by taking sequences of elements from countable dense sets. The complementary spaces $H'$ have Hilbert dimension precisely $\kappa$. To see the lower bound use a sequence of levels $j_s$ tending to infinity along the ultrafilter. At each index $s$ choose countably many different unit coordinate vectors at level $j_s$. Sequences selecting among them according to the elements of the ultraproduct of the natural numbers give $\kappa$ orthogonal unit vectors perpendicular to every fixed level. The ultraproduct formula gives isometric ultrapowers, proving elementary equivalence.

Let $Y$ be any separable model of this theory. Embed it elementarily in an ultrapower of a displayed model by the elementary diagram and the ultraproduct theorem (index by finite approximate requirements). Thus $Y$ is a closed subspace of a possibly larger displayed space. We detail why it must itself have the prescribed form.

For every weight $a$ the pairs of signed unit vectors of that level form a uniformly definable discrete set $A_a$ in the radius-two ball. Induct from larger weights using the zero predicate
$$
 |q(x)-1|+|R(x)-a|+
 \max_{b>a}\sup_{e\in A_b}|\langle x,e\rangle|,
$$
with an empty maximum zero. Near-zero values force distance tending to zero from $A_a$, uniformly at each fixed level. Indeed the higher coordinates have supremum tending to zero and contribute vanishing fourth powers. The remainder satisfies $R\le a(\sum x_i^4)^2$. Thus on the remaining coordinates the sum of fourth powers tends to one while the sum of squares is at most $1+o(1)$. One squared coordinate must tend to one. Its weight must be $a$ because lower weights are at most half as large.

For precision, a nonnegative predicate $Z$ with this stability property defines distance to its zero set by uniform approximation with
$\inf_y(\|x-y\|+n Z(y))$
as $n\to\infty$. Quantification over a zero set is similarly obtained by penalties and uniform continuity. These conclusions pass to $Y$. Indeed from an approximate zero in $Y$ close to an ambient exact zero, elementarity gives a better approximate zero in $Y$ arbitrarily close to the first within that distance plus any tolerance. Repeat with summable distance bounds to get an exact zero in $Y$. Starting instead with approximate minimizers near any given $x\in Y$ proves equality of internal and ambient distances. This justifies the induction, including the first level.

Quotient each signed pair by sign. The digits are read on different vertices from
$$
 R(e+f)-R(e)-R(f)=b_{ef}\min(a_e,a_f).
$$
Each fixed pair of levels has positive separation between possible values, and equality up to sign is discrete. Hence ordinary first-order formulas of the many-sorted weighted graph translate to continuous formulas on signed vectors, using continuous cutoffs on the finite value sets and quantification just proved. The graph read in $Y$ is elementary in the ambient graph. For every level the exact path description is first-order, including uniqueness of the path over each ordered tuple, coverage of all vertices and the digit recording truth. Thus it is precisely $I(M)$ for a countable $M\models T$.

If $x\in Y$ has a nonzero coordinate at some level, maximize its absolute inner product with the signed vectors there. The positive maximum is attained by finitely many vectors and is separated from all smaller values by square summability. Elementarity provides a maximizing vector in $Y$. Subtract that component and repeat. Every nonzero entry is reached since only finitely many are at least as large as it. Taking limits shows $Y$ is the orthogonal sum of its displayed vertex span and a closed subspace of the ambient complement. This proves exhaustion. The definable recovery also shows every onto linear isometry acts by a graph isomorphism, independent signs on the vertices and an orthogonal isometry on the complement. Conversely all such maps work by §2. For unpointed surjective metric isometries one first subtracts the image of zero by Mazur–Ulam.

### Elementary embeddings

**Corollary.** The elementary embeddings $X(M,h)\to X(N,k)$ of separable models correspond bijectively to triples consisting of

* an elementary embedding $f:M\to N$,
* an independent sign $s_i\in\{1,-1\}$ for every vertex $i\in I(M)$,
* a real linear Hilbert isometric embedding $V:H_h\to H_k$.

The map sends $e_i$ to $s_i e_{I(f)(i)}$ and restricts to $V$ on $H_h$, where $I(f)$ is the map of paths and vertices induced by $f$. Composition composes the elementary and Hilbert embeddings and multiplies signs along the vertex maps. Thus after forgetting the signs and Hilbert factors one recovers exactly the elementary maps of the original structures that admit such a Hilbert embedding. In particular choosing $h=0$ and positive signs gives a functor faithful on elementary embeddings.

**Proof.** An elementary embedding preserves $q,R$, the atom predicates and all the graph formulas above. It carries each vertex axis to one of the same weight. The interpreted element map is elementary and determines the paths uniquely. The vectors with $R=0$ are precisely those in the Hilbert complement, so the remaining action has the required form.

Conversely name every element of $M$ by a constant and interpret the corresponding constants in $N$ by $f$. These countable expansions are elementarily equivalent. As at the start of §4 take isomorphic ultrapowers of the expansions by a common countably incomplete ultrafilter. The induced graph isomorphism agrees on diagonal source vertices with $I(f)$, since each path is determined by its tuple and level. Assign the prescribed signs there and arbitrary signs elsewhere. The Hilbert complements of the displayed ultrapower graphs have the same uncountable dimension $\kappa$. Indeed even the initial segments of all infinite binary sequences, encoded by natural numbers at lengths tending to infinity along the ultrafilter, give continuum many distinct indices. The diagonal copies of $H_h$ and $V(H_h)$ lie in these complements. Extend their prescribed isometry to an onto Hilbert isometry of the complements by completing orthonormal bases, possible since the two prescribed subspaces are separable. By §3 these choices give an onto linear isometry of the Banach ultrapowers agreeing on the entire diagonal source space with the specified map, first on finite sums and then by continuity. The diagonal maps are elementary, so the specified map is elementary. This argument uses no assumption about Vaught's conjecture.

## 5. The scale of almost isometry

If the first $j-1$ relations match, identify the corresponding vertices by the induced bijection, including the element and root vertices. Identify the remaining Hilbert coordinates by an arbitrary orthogonal map. Both remaining parts are infinite-dimensional by the infinite list of relations. On $q$-unit vectors the discarded terms on each side are at most $2^{-j-1}$. This proves the upper estimate by comparing eighth powers and also gives distance zero in the logarithmic convention when every finite reduct matches.

For the reverse bound let $U$ be a linear isomorphism between two displayed spaces of log distortion $\eta\le1$. Scale it so that $\|x\|\le\|Ux\|\le e^\eta\|x\|$. Use primes for target quantities. For $U$ and its inverse the eighth powers change by $O(\eta)$ on the respective Hilbert unit balls. In fact
$$
 |q'(Ux)^2-q(x)^2|=O(\eta)\quad(q(x)\le1).
$$
Choose Hilbert unit vectors $x,y_n$ with $y_n$ weakly null and pass to a subsequence with $q'(Uy_n)^2\to b$. On a fixed bounded $t$-interval the two eighth powers at $x+t y_n$ differ by $O(\eta)$, so every coefficient differs by $O(\eta)$ by interpolation. With $A=q'(Ux)^2$, (1) gives $A^3b=1+O(\eta)$ and $Ab^3=1+O(\eta)$. Both variables are bounded above and below by absolute positive constants. This proves the claim for small $\eta$, and boundedness takes care of the rest.

We may therefore fix an absolute $C_0$ so that with $\Delta=C_0\eta/\epsilon$, both $U$ and its inverse have squared Hilbert norm error, inner product error and absolute $R$ error at most $\Delta$ on the respective unit balls. For the inner product use polarization. For $R$ subtract the Hilbert eighth powers before dividing by $\epsilon$.

**Matching the vertices.** We prove inductively, from high weights to low, that at every weight $a$ with $\Delta/a\le10^{-6}$ the map gives a bijection of vertices of that weight. For a source unit coordinate $e$ of weight $a$, the matched target coordinate of $x=Ue$ has square at least $1-10\Delta/a$, and the same holds in reverse.

Assume this proved at larger weights. For any target coordinate $i$ of weight $b>a$, its inverse vector is concentrated on a different source axis by induction, with remaining squared mass at most $11\Delta/b$. Comparing inner products via the inverse, allowing a factor two since $q'(x)\le\sqrt{1+\Delta}$, gives
$$
 |x_i|\le\sqrt{11\Delta/b}+2\Delta,\qquad |x_i|^2\le25\Delta/b.
$$
Here and below take $\Delta>0$, since one may always use any slightly larger error bound. The contribution to $R'(x)$ involving such higher coordinates is at most
$$
 2\sum_{a_i>a}a_i x_i^4\sum_j x_j^4
 \le 50\Delta(1+\Delta)^3.
$$
To obtain the sharper estimate needed in the induction, write $s=\sum_{a_i>a} x_i^2$, and retain that factor. The last bound improves to $50\Delta s(1+\Delta)^2$. Thus
$$
 a-\Delta\le R'(x)\le
 a(1+\Delta-s)^4+50\Delta s(1+\Delta)^2 .
$$
Since $0\le s\le1+\Delta$, the decrease of the fourth power is at least $s$ from $(1+\Delta)^4$. Hence $s\le 7\Delta/a$, and the entire higher contribution is at most $400\Delta^2/a\le\Delta$. The same reasoning covers the first step with $s=0$.

If $z$ is the largest squared coordinate among the remaining vertices, then $a-2\Delta\le a z^2(1+\Delta)^2$, giving $z\ge1-10\Delta/a$. Its weight must be $a$, since a smaller weight would subtract at least $az^4/2$ from the upper bound $a(1+\Delta)^4$ for the remaining terms. The reverse argument applies simultaneously. The two assignments are inverses since the image is within $O(\sqrt{\Delta/a})$ of the matched signed unit vector, and the inverse has Hilbert operator norm at most $\sqrt{1+\Delta}$. Explicitly the squared distance to that signed vector is at most $21\Delta/a$, so two distinct orthogonal axes cannot occur in a round trip. This completes the induction.

**Reading the digits.** For distinct matched source axes $e,f$ of weights $a,b$ let $x=Ue$, $y=Uf$ with matching coordinates $i,j$. The preceding estimates imply
$$
 \sum_{k\ne i}a_k x_k^4=O(\Delta),\qquad
 \sum_{k\ne i} x_k^2\ \text{including any complementary mass}\ \le11\Delta/a .
$$
For the first estimate use the higher coordinate bound and on the lower levels use $a(11\Delta/a)^2$. Use the corresponding bounds for $y,j,b$.

The coefficient $[t^4]R'(x+t y)$ differs from the target digit times $\min(a,b)$ by $O(\Delta)$. Here are the error details. The diagonal terms are bounded by $70\sum_k a_k x_k^4 y_k^4=O(\Delta)$, splitting off $i$ and using the estimate for $y$ there. For each pair $k,l$, the absolute mixed monomials before multiplication by its weight are geometric interpolants of $x_k^4 y_l^4$ and $x_l^4 y_k^4$, with fixed binomial coefficients. Outside the pair $i,j$, their weighted sum is $O(\Delta)$ by the two leakage estimates, bounding each interpolant by the sum of its endpoints and using $\min(a_k,a_l)\le a_k,a_l$. On the matched pair the principal factor $x_i^4y_j^4$ differs from one by $O(\Delta/a+\Delta/b)$. Every other term contains $x_j y_i$, of absolute value $O(\Delta/\sqrt{ab})$. Multiplication by $\min(a,b)$ gives the claim.

By interpolation the same coefficient is within $O(\Delta)$ of $[t^4]R(e+t f)$, equal to the source digit times $\min(a,b)$. Hence digits coincide whenever both weights exceed a sufficiently large absolute multiple of $\Delta$. All constants are independent of the path lengths and the number of levels. Thus an isomorphism with log distortion less than $c\epsilon 2^{-j}$ forces the first $j$ relations to match. Taking infima proves the lower estimate.

## 6. Borel presentations and the Vaught application

Use standard codes by norms on a countable rational vector space with dense image, allowing seminorms before completion. Forward coding is Borel by the finite-support formula. The set of codes of models of the complete continuous theory is Borel since the language has a countable dense collection of formulas and each quantifier can be evaluated on dense sequences in the relevant balls. All uniformly definable predicates above likewise give Borel values.

For the inverse coding, enumerate each $A_a$ using its distance predicate. Take dense-sequence points within native distance $1/8$ of the set. Each has a unique nearby atom, since different signed unit coordinates have distance at least $\sqrt2$. Approximate that atom by successively choosing the first dense point within $1/4$ of the starting point and within $2^{-n-5}$ of the set. This converges to the desired atom and gives a Borel sequence code. Drop repeats and opposite signs by equality tests. Reading the relations from the paths is now Borel by countable search. For the complementary dimension subtract the orthogonal projections on all enumerated axes from a dense sequence. The suprema of the finite Gram ranks of the resulting vectors give $h$ by Borel tests. This decodes **every** separable model, allowing arbitrary presentations, with no choice of a distinguished basis invariant under isometries.

Apply the theorem conditionally to [*Vaught's conjecture is false*, §§1 and 7](https://hexagonmath.org/pdf/2612.01919v1#page=16). We use two claims of that preprint.

* Its one-sorted complete theory has $\aleph_1$ countable models up to isomorphism with no perfect antichain.
* The proof of completeness matches the reducts through every fixed finite level with a finite initial list of constants. In the one-sorted coding include the sorts used by any specified finite vocabulary and extend the matching by a bijection on the unused infinite remainder. Thus all countable models are isomorphic in each finite reduct.

The first claim gives exactly $\aleph_1$ separable isometry types in our theory. If there were a perfect antichain, restrict to a Cantor subset on which the decoded $h$ is constant and the decoded countable structure varies continuously. This follows by the uncountable Borel perfect-set theorem and continuity of a Borel map on a comeager subspace, or by Lusin's theorem with a nonatomic measure on a Cantor set. The image is then a Cantor antichain of countable structures, a contradiction.

The second claim gives the stronger metric conclusion
$$
 d_{\rm BM}(X,Y)=1
 \quad\text{for every two separable models of the Banach theory}.
$$
Even the choice of $h$ is invisible to this pseudometric. For nonisometric pairs the infimum is not attained. This is a single almost-isometry class with uncountably many exact isometry classes and no perfect set of inequivalent presentations.

In particular no Borel complete invariant with values in a standard Borel space exists, hence no Borel assignment of canonical representatives. Indeed, equip the domain of presentations with a compatible standard Borel Polish realization and refine the Polish topology to make both the putative invariant and the identity into the original code space continuous, preserving the Borel sets. A continuous map with uncountable range on a Polish domain is injective on a Cantor subset. To see this, split open sets of uncountable image into two smaller open sets of uncountable image with disjoint image neighborhoods, using two condensation points and a countable basis, and iterate with nested closures of decreasing diameter in a complete metric. This gives a Cantor antichain also in the original coding. The standard refinement and perfect-set facts can be found in [Kechris, Classical Descriptive Set Theory](https://doi.org/10.1007/978-1-4612-4190-4).

This distinction concerns Borel information and the loss incurred by taking an infimum over changes of coordinates. It does not give a complexity-theoretic separation for algorithms on finite inputs.

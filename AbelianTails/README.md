# Free symmetric powers of nilpotent classes

Let $d\ge3$ and let
$$
 a=\sum_i c_i[A_i]
$$
be a nonempty integral combination of pairwise nonisomorphic complex abelian varieties of dimension $d$, with all $c_i\ne0$. Use the symmetric operations on the Grothendieck ring of varieties $K$, its quotient modulo the affine line and the [monoid ring of maximal rationally connected bases](../MRCOperations/README.md). The assertions apply in all three rings.

**Theorem.**

1. The infinite list $\sigma^m(a)$ for $m\ge2$ freely generates a normalized pre-lambda subring on that list. In particular the positive-order tail starting at the second coefficient is algebraically independent.
2. The entire series $\sigma_t(a)$ is differentially transcendental over $\mathbb Q(t)$ and irrational over the ambient ring.
3. The input $a$ itself freely generates if and only if it is not nilpotent. This is also equivalent to algebraic independence of **all** the positive coefficients.

Consequently there exist distinct complex abelian fourfolds $A,B$ for which $a=[A]-[B]$ is nonzero with $a^2=0$, yet every coefficient starting at order two is a separate free generator, jointly with all the others. This differs from the behaviour of signed inputs supported on surfaces.

The first two conclusions still hold if the image of the input in the base ring has the indicated top part and arbitrary lower-dimensional terms. In this setting nonnilpotence of the top part suffices for the third conclusion in the direction of freeness. We make no converse claim about lower-dimensional perturbations.

## 1. Recovering all transposition labels

In the base ring the product monoid of abelian varieties embeds by isomorphism class. Indeed a birational map of abelian varieties induces an isomorphism on Albanese varieties and these are the original varieties as groups. The composite from the integral monoid ring through $K$ to the base ring is therefore injective. In particular nilpotence of $a$ is the same in all three rings and in that monoid ring.

Let $Y=\prod_{i=1}^N B_i$ be an ordered product of abelian $d$-folds, and take a faithful permutation action of a group $G$ preserving the labels. The birational class of a smooth model of $Y/G$ recovers the ordered product birationally with the deck action. Here are details specific to this case. The quotient has terminal singularities by the age bound $d/2>1$ and torsion canonical class by descent, since the finite quotient is étale in codimension one. A birational comparison of two such quotient models identifies their normal terminal quotients in codimension one. Indeed on a common resolution a sufficiently divisible common pluricanonical section has positive divisor precisely along the exceptional primes of either morphism by terminality. To compare the sections use the birational invariance of plurigenera and the extension of pluricanonical sections to resolutions of canonical varieties. The quotients have non-uniruled smooth models.

On the common open where both ordered covers are finite étale take the compositum of their Galois fields, with group $J$. The omitted sets upstairs have codimension at least two by finiteness. By purity the compositum extends to a finite étale cover of each ordered abelian variety. These two covers are abelian varieties after choices of origins and birationally identified, so their global one-forms are identified equivariantly. Pullback from either ordered product is an isomorphism on one-forms by the isogeny description of finite étale covers of abelian varieties. The action of $J$ on this space thus factors through $G$ as $d$ copies of its permutation representation. Since that representation is faithful, its kernel cuts out precisely the ordered field in the compositum. This identifies the ordered fields and their deck actions.

The intrinsic action on the ordered Albanese is the permutation action on the abelian variety $Y$ itself, using induced group maps to remove translations. In particular the action identifies

* the group order and the cycle index on the $N$ letters, by dividing the one-form character by $d$ and counting fixed points of all powers,
* the connected fixed abelian subvariety $Y^{G,0}$, a product of the diagonal copies of the labels once per orbit, and
* the set of transpositions with each transposition labelled by the isomorphism class of its two exchanged factors.

For the last assertion, a transposition is exactly an element whose difference from identity has rank $d$ on one-forms, since the rank is $d$ times the sum over cycles of the length minus one. On the ordered Albanese the image of $g-1$ for this element is the antidiagonal copy of the exchanged abelian variety. Thus the label is recovered integrally, even if the ordered product by itself admits different decompositions.

## 2. The full tail

Use the [forest description](../FreeSymmetricOperations/README.md) of the free normalized pre-lambda ring. Label formal input leaves by integers $m\ge2$ with intended values $\sigma^m(a)$. Replace each such leaf by a node of order $m$ directly over one occurrence of $a$. Call these the bottom nodes. Give the expanded forest weight $N$ by counting occurrences of $a$ after all repetitions.

In a proposed nonzero relation take greatest weight and then dimension $dN$. By the [dimension filtration](../MRCSums/README.md) any lower-dimensional terms in the base image of the input disappear. The remaining terms are presentations of the form $Y/G$ from §1. To see this, at a symmetric node and an entry $c e_B$ in the child expansion take the integer power $c$ of its symmetric series. One part of size $j$ repeats the same child presentation in $j$ independent blocks with the added action of the full symmetric group on these blocks. Separate parts give independent products. The order-$m$ contribution from one part $m$ takes coefficient $c$ once. All other terms use several positive parts totalling $m$. This expansion remains valid on an uncollected list because addition gives multiplication of total series.

Within an expanded forest maximize the order of $G$. This forces the one-part choice everywhere. In fact for a node of order $m$ with maximum child group order $M$ the bound for a split into $j_1,\ldots,j_h$ is
$$
 M^m\prod_{\nu=1}^{h}j_\nu!<M^m m!
 \qquad(h\ge2),
$$
and the right side is attained with one part and a maximizing child. All group actions are faithful because a child contains at least one expanded leaf. The maximal order is independent of the choices of abelian labels.

In a maximizing presentation every letter belongs to a bottom node. Every transposition in the group is inside a copy of one of these nodes. Indeed exchanging higher blocks moves at least four letters and a permutation trivial on those blocks belongs to the independent internal groups. Induction gives the claim. The conjugacy classes of transpositions are exactly one per bottom node **before** repetitions. Within a bottom symmetric group they are conjugate. At a product they remain separate in different factors, while at a higher repetition the copies of a class are permuted transitively without mixing different internal classes. This proves the assertion by induction, including repeated identical product factors.

Now record one recovered label per transposition conjugacy class as a commuting indeterminate $x_B$. Apply this rule additively to the maximal-order basis elements for the forest. If the original forest has $k$ input occurrences before repetitions, its total contribution becomes
$$
 \left(\sum_i c_i x_{A_i}\right)^k .
$$
Each bottom node chooses its label independently with that coefficient once. All product multiplicities are included by ordering the factors during expansion. This polynomial is nonzero because the variables distinguish isomorphism classes individually. Thus even in the presence of nilpotents the maximal-order contribution cannot vanish.

The intrinsic cycle index recovers the expanded forest by [the forest cycle-index theorem](../CycleIndexForests/README.md). Replacing the bottom nodes by their integer labels recovers the original forest, since its higher nodes could never be directly over a bare occurrence of $a$. Taking globally greatest group order among the greatest-weight forests in a relation, each contribution at that bound is maximizing for its own forest. Different forests have disjoint support there and at least one basis coefficient survives. The empty forest alone gives the unit. This proves joint freeness in the base ring and hence in both rings mapping to it.

## 3. The first coefficient and the differential assertion

For freeness on $a$ itself we may allow bare leaves anywhere. At maximal order the cycle index still recovers the forest, but some letters may see no transposition. Instead use $Y^{G,0}$ from §1 and record its class in the abelian variety monoid ring. The orbits correspond to occurrences of the input before repetitions, by the same product and repetition induction. Consequently the entire maximal-order contribution records $a^k$ in that monoid ring for $k$ such occurrences. If $a$ is not nilpotent this is nonzero for every $k$, which proves freeness by the comparison of §2. This also proves independence of all positive coefficients. Conversely a nilpotent first coefficient violates independence and freeness already by a polynomial in that input alone.

We explain separately why independence of the tail suffices for differential transcendence of the whole series, even in the nilpotent case. Let $S(t)=\sum_{m\ge0}A_m t^m$ be a series over a commutative ring whose coefficients for $m\ge2$ are algebraically independent over $\mathbb Z$. After rationalization choose a prime ideal disjoint from the nonzero elements of the polynomial subring $\mathbb Q[A_m:m\ge2]$. This is possible by localizing at that multiplicative set, which does not contain zero. Pass to the fraction field of the prime quotient. Tail independence persists there.

The series $S''$ now has all its coefficients algebraically independent over $\mathbb Q$, hence is differentially transcendental over $\mathbb Q(t)$. Indeed a relation of least total degree among its jets could be differentiated coefficientwise with respect to any sufficiently late independent coefficient, working inside the fraction field generated by those coefficients. The new relation after division by the corresponding power of $t$ has the evaluated partial derivatives multiplied by the distinct falling factorial polynomials in the index and by powers of $t^{-1}$. Varying the index forces each evaluated partial derivative to vanish, contradicting minimality in characteristic zero.

If $S$ were differentially algebraic, so would be $S''$. For example take the first jet order giving algebraic dependence over $\mathbb Q(t)$. The last jet is separably algebraic over the field of earlier jets. Implicit differentiation of its minimal polynomial places the next jet in the field of this finite list, and the same holds thereafter. This would bound the transcendence degree of all jets of $S''$. Thus even after the specialization $S$ is differentially transcendental. The same holds before specialization. A rational presentation over the original ring with denominator of invertible constant coefficient would specialize to a rational function over a field, where it and its derivatives lie in a field generated over $\mathbb Q(t)$ by finitely many constants. This proves irrationality as well.

## 4. The square-zero example

Use [The Grothendieck ring of varieties is not reduced in characteristic zero, Theorems 4.5 and 6.1 and Corollary 6.11](https://hexagonmath.org/pdf/2612.01162v1). There are distinct complex abelian fourfolds in one nontrivial separative congruence class. For such $A,B$ we have
$$
 A\times A\simeq A\times B\simeq B\times B .
$$
Thus $([A]-[B])^2=0$ already in $K$, while the base measure distinguishes the two summands. Sections 2 and 3 give the asserted free tail and differential transcendence. In particular a polynomial relation among the positive coefficients, such as the vanishing square of the first one, need not prevent the remaining infinitely many coefficients from freely generating under all symmetric operations.

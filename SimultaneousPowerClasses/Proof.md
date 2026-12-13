# A bounded-prime test for simultaneous power classes and projective matrices

**Research note.** Written proof pending review. Composite exponents are allowed. We contract repeated prime labels directly, without linear algebra over a field of exponents.

## 1. Statement

Let $n\ge2$ and let $k$ be a number field containing a primitive $n$th root of unity $\zeta$. Put $R=\mathbb Z/n\mathbb Z$. At each place $v$ give a set
$$
 B_v\subset (k_v^\times/k_v^{\times n})^m.
$$
At finite places outside a given finite set the inverse images are specified by one first-order valued-field formula with constants from $k$ and no distinguished uniformizer. At the exceptions give the subsets of the finite groups explicitly or by decidable local formulas. Assume that almost everywhere all tuples represented by units are allowed.

**Theorem.** Existence of a tuple in $(k^\times)^m$ meeting these conditions everywhere is decidable. There is a computable finite set $S$ and a computable finite list of labels such that, if there is a solution, there is one using at most $n$ primes of each label outside $S$ where some valuation is nonzero modulo $n$.

Treating valuations independently misses mutual residue conditions. We reduce the unrestricted number of simultaneous congruences by identifying rows and columns of the interaction matrix. Neither a nonzero valuation vector nor any one of its coordinates has to be invertible modulo $n$.

## 2. Local labels

Identify $\mu_n$ with $R$ by $\zeta$. Write $[x,y]_v$ for the additive Hilbert pairing, using the convention in which a uniformizer in the first argument acts by arithmetic Frobenius on unramified extensions. We use bilinearity, skew symmetry and the sum formula of global reciprocity. At $v\nmid n$ finite the pairing vanishes on units against units, and
$$
 \chi_v(u)=[\pi,u]_v
$$
identifies the unit quotient by $n$th powers with $R$, independently of the uniformizer $\pi$. Indeed the corresponding root of unity reduces to $\bar u^{(|\kappa_v|-1)/n}$. These are standard facts of [Kummer theory and power reciprocity](https://websites.math.leidenuniv.nl/algebra/Stevenhagen-Kummer.pdf). Symbols are computable even at the exceptional finite places. Use weak approximation on both arguments to realize the desired local classes globally while making the first argument an $n$th power at all other places over $n$. The remaining tame and infinite symbols determine the missing one by reciprocity.

Use $p\in R^m$ for the valuation vector and $s\in R^m$ for the unit characters after removing the powers of a common uniformizer. At all but finitely many places, for fixed $p$ the allowed $s$ form a union of cosets of $Rp$. In the Laurent series field over the residue field the substitutions $t\mapsto at$ with $a$ a nonzero residue constant preserve the formula and change $s$ by $\chi_v(a)p$. This transfers by Ax–Kochen–Ershov. The statement transferred need not name $\chi_v$. It says that multiplying entries with valuations $p_i$ modulo $n$ by $a^{p_i}$ for any common unit $a$ preserves membership. This is one first-order sentence for each of the finitely many $p$. Constants from $k$ reduce to the coefficient fields of the Laurent series factors, as detailed in the appendix.

### Detecting an oriented residue character

We need to recognize, by a computable Frobenius condition outside effectively finitely many places, whether a given pair $(p,s)$ is allowed. The unit corresponding to character $1$ is not supplied in the language. Merely quantifying over all generators of the cyclic unit quotient could lose the orientation.

Consider the predicate on residue units $x$ that for some lift $u$ and uniformizer $\pi$ the tuple $(\pi^{p_i}u^{s_i})_i$ is allowed, using integer representatives. Changing the lift does nothing by Hensel's lemma. For all good places this predicate is constant on the units with $\chi_v(u)=1$ and gives the required answer there by the preceding symmetry.

Denef–Pas elimination with $x$ a free residue variable followed by Kiefe elimination gives a Boolean combination of univariate polynomial root tests with coefficients polynomial in $x$ over $k$, valid at almost all places. One can find it by enumerating candidates and testing almost-everywhere equivalence universally in $x$, as in the logical preliminaries of the appendix. The transfer here is uniform in $x$ since equivalence is universally quantified.

Take the splitting field over $k(X)$ of the nonconstant tests in their root variable, together with $Y^n-X$, and call its constant field $k'$. Remove finitely many points on the base line so the squarefree polynomials give finite étale covers, root tests are decided by fixed points on the sheets, and the joint Galois cover is étale. Identically zero or constant tests are handled directly, removing exceptional zeros if necessary.

For each possible arithmetic Frobenius $\sigma$ on $k'$ choose a lift $g$ to the joint Galois group acting by $\zeta$ on $X^{1/n}$, meaning $g(X^{1/n})=\zeta X^{1/n}$. This is possible since the latter cyclic extension is geometric and linearly disjoint from the constants. For all sufficiently large good residue fields of that Frobenius type there is a rational base point of the open line whose fibre has Frobenius $g$ up to conjugacy. At that point $x^{(|\kappa_v|-1)/n}=\bar\zeta$, so evaluation of the Boolean combination on $g$ gives exactly the desired test.

Here are details of this last existence and its effectivity. Use one geometrically connected component over the constants of the smooth completed covering curve. Reduce at a prime over $v$ corresponding to $\sigma$. On geometric points the arithmetic Frobenius followed by the inverse deck action of $g$ preserves the component, using the convention that a fibre point acts on regular functions by evaluation and the deck action is by precomposition. This defines a twist over the residue field by finite Galois descent, since the deck action is defined over the ground field and has finite order. A rational point of the twist off the excluded fibres gives the stated Frobenius. For genus $g_0$ and at most $b$ omitted geometric points, the Hasse–Weil bound gives one as soon as
$$
 |\kappa_v|+1-2g_0\sqrt{|\kappa_v|}>b .
$$
Only fixed number-field curves occur. The exclusions can be computed by spreading out the finite cover, the smooth projective components and their finitely many maps. More explicitly, compute a normal projective curve model by normalization in the splitting field, separating the geometric components over the constants. Smoothness in characteristic zero, geometric integrality of each component, the covering identities, the permutation of sheets and the finite étale torsor condition on the open hold after removing effectively many primes. One can test the defining polynomial identities, the Jacobian charts and the torsor isomorphism with its inverse after clearing denominators. For geometric integrality use a dense absolutely irreducible plane model, excluding primes of factorization by elimination on its homogenization and spreading out the birational open isomorphism with finite complement. Genus is preserved on the smooth projective flat model and omitted fibres are bounded by the degree times the number of excluded base points. These data can also be found by enumerating equations and certificates in characteristic zero. This proves the required computable Frobenius description. Conjugate choices give the same answer by the fixed-point tests and centrality of the action on $X^{1/n}$ in its cyclic quotient.

## 3. Global conditions on a list of primes

Take $S$ to include the archimedean places, those over $n$, the exceptions above, all failures of unit acceptance and all ramification in the finitely many constant fields just used. Enlarge it to kill the $S$-ideal class group by inverting primes generating the ordinary class group. Write
$$
 T=\prod_{v\in S}k_v^\times/k_v^{\times n},\quad
 H(a,b)=\sum_{v\in S}[a_v,b_v]_v,\quad
 E=\mathcal O_{k,S}^\times/\mathcal O_{k,S}^{\times n}.
$$
These are effective finite data. Write $[x]_S$ for the tuple of local classes.

For $v\notin S$ choose a generator $a_v$ of its prime ideal over the $S$-integers. Its valuations off $S$ are zero except for $1$ at $v$. The possible $\alpha=[a_v]_S$ are computable from Frobenius in $k(\sqrt[n]{E})$. Indeed in
$$
 J_k/(k^\times J_k^n\prod_{w\notin S}\mathcal O_w^\times)
$$
the idèle with component $\pi_v$ at $v$ must have class inverse to the idèle supported at $S$ with components $\alpha$. Conversely this condition realizes the valuations modulo $n$, and an $n$th power corrects them exactly since the $S$-class group is trivial. By class field theory the characters of this finite quotient are precisely those of exponent dividing $n$ unramified off $S$. By Kummer theory they come from $E$, since tame unramifiedness means valuation divisible by $n$, and the same class group argument applies. Testing the inverse condition against these characters proves the assertion.

Let $F$ be the compositum of this Kummer field and the preceding constant fields. It is Galois and unramified outside $S$. Compute all possible labels $(p,s,\alpha)$ with $p\ne0$, $s$ taken modulo $Rp$, and $\alpha$ attainable at a prime admitting the local type. This is a finite enumeration of Frobenius classes of $F$. Each admissible label occurs infinitely often by Chebotarev.

Up to powers, every candidate global tuple has the form
$$
 d_i=b_i\prod_j a_{v_j}^{p_{ji}},\qquad b_i\in E ,
$$
using representatives and a finite list of distinct primes outside $S$. The test at $S$ uses $[b_i]_S\prod_j\alpha_j^{p_{ji}}$. For $j\ne l$ let $L_{jl}$ be the character of $a_{v_l}$ at $v_j$. With $a_{v_j}$ as local uniformizer, reciprocity gives precisely
$$
 L_{jl}-L_{lj}=-H(\alpha_j,\alpha_l),\qquad
 \sum_{l\ne j}L_{jl}p_l\equiv s_j+
 \big(H(\alpha_j,[b_i]_S)\big)_{i=1}^m\pmod {Rp_j}.
$$
Indeed the unit character of $b_i$ there is $-H(\alpha_j,[b_i]_S)$. No diagonal alternation assumption is made, even when $n$ is even.

Every array satisfying the first equations can be realized. Choose successive primes by Chebotarev, prescribing the indicated Frobenius on $F$ and the values on the $n$th roots of all earlier prime generators. Their Kummer classes over $F$ generate a free $R$-module on these generators by taking valuations over their distinct unramified primes. Thus all the new characters can be chosen independently. More explicitly, adjoining the roots over $k$ already gives an abelian extension with group $R^{j-1}$, and the same degree after base change to $F$ proves disjointness. Having selected the new prime, choose its generator with the required $\alpha$. The reverse entries are then forced by reciprocity.

## 4. Contracting repeated labels

Suppose a solution uses $n+1$ occurrences of one label. Replace that block $J$ by one occurrence $*$ and set
$$
 L_{*l}=\sum_{j\in J}L_{jl},\qquad
 L_{l*}=\sum_{j\in J}L_{lj}\qquad(l\notin J).
$$
Keep the other entries. The first equations hold since $n+1=1$ in $R$. Outside the block each second equation has exactly the old contribution. For the new row sum the old congruences in the block. All internal terms lie in $Rp_*$, while the identical right sides sum to one copy. The test at $S$ is unchanged as well. The new array need not use the old primes, but the realization just proved supplies fresh ones.

Iteration gives at most $n$ occurrences per label. Now enumerate these bounded lists, the $b_i$ and the finite arrays, including the empty list of primes. At unused good places the classes are units and hence allowed. This proves the theorem.

## 5. Projective matrices

Let $W=(\operatorname{PGL}_n)^m$, viewed as tuples of projective invertible matrices, and choose any place $v_0$. Prescribe open local conditions on $W$ by uniform formulas as above, with first-order formulas at exceptional finite places and semialgebraic conditions at infinity. Take no condition at $v_0$. Suppose that at almost all finite places the conditions allow every integral tuple reducing outside a fixed codimension-at-least-two closed subset $Z\subset W$. Integral here means that every projective matrix has a representative in $\operatorname{GL}_n(\mathcal O_v)$.

**Corollary.** Existence of a rational tuple satisfying all the conditions is decidable, and a nonempty solution set is Zariski dense.

Take $B_v$ to be the determinant classes of the allowed tuples. They are definable by existential quantification. Every tuple of unit classes occurs almost everywhere. Indeed, for any choice of unit determinants the product of the determinant levels over the residue field is a translate of a product of special linear groups. The map to $W$ is finite étale in good characteristic, so the inverse image of $Z$ has codimension at least two. The elementary count of invertible matrices with fixed determinant has leading term $|\kappa_v|^{n^2-1}$ per factor, whereas the removed locus costs two powers of $|\kappa_v|$ by the bounded degrees of its equations. Smooth lifting gives the claim, and exceptional places can be detected by the first-order procedure.

Apply the theorem and choose global determinants $d_i$. The product of the affine levels $\det M_i=d_i$ is isomorphic over $k$ to a product of $\operatorname{SL}_n$ by left translation. Local projective witnesses lift by scalar multiplication. At the finitely many special places perturb the lifts off the preimage of $Z$, and at the others require integral avoidance of that preimage. This is an adelic open off $v_0$ because the $d_i$ are units almost everywhere. Arithmetic purity of strong approximation for each split group follows from [Cao and Huang, Theorem 1.4](https://arxiv.org/abs/1906.06967), and passes to their product by [Cao, Liang and Xu, Proposition 4.7](https://arxiv.org/abs/1701.07259). Thus these local lifts can be approximated by a rational tuple. One may shrink a single local open off any further proper closed subset, proving density.

For example this decides simultaneous divisibility conditions on primitive matrix representatives over a principal ring of integers when each divisor is a product of determinant powers and the dividends are multihomogeneous integral forms. Require invertible matrices over the field, omit an archimedean place and use the valuation comparisons on primitive representatives at finite places. Unit rescaling changes none of the tests. The theorem requires the indicated roots of unity in the number field.


# Appendix on effective logic

## 1. Effective local logic over the input field

Use an integral basis of $k$ to express the algebra $k\otimes_{\mathbb Q}\mathbb Q_p$ as $\mathbb Q_p^{\dim_{\mathbb Q}k}$ with known structure constants. Its integral subring $\mathcal O_k\otimes\mathbb Z_p$ is given by the corresponding coordinatewise integrality test. The primitive nonzero idempotents are first-order definable. For such an idempotent $e$ the factor with identity $e$ is a completion $k_v$ above $p$, with valuation ring obtained by projecting the integral subring. Constants from $k$ are represented by their coordinate tuples projected by $e$.

Thus a single first-order sentence over $\mathbb Q_p$ can count, up to any fixed threshold, the places over $p$ meeting a local condition. Finitely many named places can be handled separately, grouping all places above their rational primes. For example, a place over a given prime ideal is selected by requiring the generators of that ideal to belong to the maximal ideal of its factor.

For a uniform condition one can therefore distinguish zero, one, and at least two finite places satisfying it, and list the places when finite. Use the threshold-one test on rational primes, and also threshold two in case there is just one rational prime. This follows from effective Ax–Kochen–Ershov reduction and Ax's decision theorem for finite fields as explained in [Derakhshan, Theorems 3.3, 6.1 and §6.2](https://arxiv.org/pdf/2007.09237). For each fixed rational prime use decidability of $\mathbb Q_p$.

The same interpretation permits equal-characteristic transfer. Outside the discriminant and denominators, the algebra interpreted over $\mathbb F_p((t))$ is the product of $\kappa_v((t))$ for $v\mid p$, with the prescribed constants lying in the finite coefficient fields. Indeed the integral structure constants reduce to those of $\mathcal O_k/p\mathcal O_k$. In particular $t\mapsto at$ for $a\in\kappa_v^\times$ preserves every constant of the interpreted local formula.

**Local prime sets.** For each of finitely many fixed first-order valued-field sentences with constants in $k$, the set of finite places satisfying it is given, outside effectively finitely many places, by a computable union of Frobenius classes in a finite Galois extension of $k$.

Here are details of the effectivity. Treat the constants as variables. Denef–Pas elimination of valued-field quantifiers applies in equicharacteristic zero and hence by compactness in sufficiently large residue characteristic. Every nonzero value of a fixed polynomial on the chosen constants is a unit almost everywhere, so its angular component is its reduction. Zero terms are known separately. The value group is the ordinary integer group at all these places. Thus we are left with a residue-field formula in reductions of the constants. Kiefe's elimination for pseudofinite fields in the language with polynomial solvability predicates makes this a Boolean combination of single-variable root tests. Compactness gives the same equivalence in sufficiently large finite fields. See [Derakhshan, §§3.2.3–3.2.4](https://arxiv.org/pdf/2007.09237). Each root test reduces to a Frobenius fixed-point condition outside finitely many primes by taking the splitting field of the squarefree part.

No effective compactness bound is required. Enumerate candidate Boolean combinations of root tests over $k$ and use the integral-basis interpretation and Ax procedure above to test equivalence outside a finite set and list the exceptions. The preceding argument guarantees termination.


# Polynomial canonical bounds for subvarieties of symmetric powers

Let $S/\mathbb Q$ be smooth projective geometrically integral of dimension $n\ge1$, and let $P$ be a very ample divisor with $K_S\sim tP$. We improve the sufficient inequality in [Picard-one confinement, §2](../PicardOneConfinement/README.md) to
$$
 t>(n+b)(b-1).
$$
Under weak Bombieri–Lang over the rationals this suffices for all closed points of degree at most $b$ on $S$ to lie in a proper closed subset defined over $\mathbb Q$. No uniformity assertion about exceptional sets is needed.

The geometric estimates are independent of the arithmetic hypothesis. They use the cycles of an inertia generator on the ordered points and the cost of completing a wedge of differentials. There is a second bound sensitive to the dimension of the family of zero-cycles. In the smallest possible dimension, the sufficient inequality becomes $t>2(d-1)$ for degree $d$.

## 1. The ordering field

Let $W\subset\operatorname{Sym}^d S$ be a geometrically integral subvariety, generically parametrizing $d$ distinct points. Suppose the finite étale scheme marking one of the points over a smooth dense open of $W$ is integral and its evaluation dominates $S$. Put
$$
 w=\dim W,\qquad c=w-n,\qquad 0\le c\le n(d-1).
$$
Take a smooth projective model $W'$ of the closure with a morphism to the symmetric power, unchanged over a smaller dense open. Let $\pi: V\to W'$ be the normalization in the function field of one integral component of the ordering cover.

This is a Galois extension of function fields. Indeed, at the generic point the marked algebra is a separable field of degree $d$, and a full ordering of its embeddings is defined over its normal closure. The stabilizer of an ordering in the absolute Galois group fixes all embeddings individually. Its fixed field is exactly that normal closure. Thus each component gives this Galois field, and its Galois group $G$ acts faithfully and transitively on the indices. We use arithmetic transitivity, without assuming the marked or ordering covers remain connected over the algebraic closure.

The $d$ coordinate maps $f_i: V\to S$ extend everywhere by normalizing the closure of the chosen component in the finite base change from $S^d$. Each dominates $S$ since its generic projection to the integral marked cover is dominant. Write
$$
 P_i=f_i^*P,\qquad P_*=\sum_{i=1}^d P_i .
$$
The joint map to $S^d$ is generically finite onto its image, so $P_*$ is big and nef. We compare Weil divisors on the normal variety $V$, working at codimension-one points on its regular locus. Write $A\ge_{\rm lin}B$ when $A-B$ is linearly equivalent to an effective divisor, allowing a common positive multiple for rational coefficients. In characteristic zero the ramification formula is
$$
 K_V\sim\pi^*K_{W'}+\mathcal R,\qquad
 \mathcal R=\sum_v(e_v-1)[v],
$$
where $v$ ranges over prime divisors of $V$ with ramification indices $e_v$.

## 2. Counting collisions with multiplicity

For each $i<j$ choose a projective minor of the two coordinate vectors in the embedding by $P$, nonzero at the generic point. This is possible since the ordered points are generically distinct. Let $\mathcal D$ be the sum of the zero divisors of these sections of $\mathcal O(P_i+P_j)$. Thus $\mathcal D\sim(d-1)P_*$.

Fix a prime divisor $v$. Inertia is cyclic of order $e=e_v$ since the residue characteristic is zero. Let $\tau$ be a generator, and let $l_i$ be the length of the cycle containing index $i$ in its action on the ordered points. Every pair in one cycle has equal reduction at $v$, since inertia acts trivially on the residue field. More precisely, if the cycle has length $l$, the minor for **each** pair in it vanishes to order at least $e/l$.

Indeed take an affine projective chart containing the common reduction. The coordinate ratios of either point are regular at $v$ and are fixed as rational functions by $\langle\tau^l\rangle$. This subgroup lies in inertia and has order $e/l$. The value group at $v$ of its nonzero fixed functions is $(e/l)\mathbb Z$ for the normalized valuation on $V$, by the ramification index in the corresponding intermediate extension. The minor divided by the product of the two nonvanishing chart coordinates is fixed too, with positive valuation. This proves the multiplicity assertion.

Summing within cycles gives
$$
 \operatorname{ord}_v(\mathcal D)
 \ \ge\ \sum_{\text{cycles}}\binom l2\frac e l
 \ =\ \frac e2\sum_{\text{cycles}}(l-1)
 \ =\ \frac12\sum_{i=1}^d(e-e/l_i).
$$
This is at least $e-1$. Indeed a sum of cycle defects at least two gives at least $e$, a sum of one means a single transposition and $e=2$ by faithfulness, and a sum of zero means $e=1$. In particular
$$
 \mathcal R\le\mathcal D,\qquad
 \sum_i(e-e/l_i)\le2\operatorname{ord}_v(\mathcal D).
$$
The degree of the normal closure does not occur in either estimate.

## 3. Completing a differential wedge

At the generic point of $V$, take the $n$ independent differentials from the first projection. Complete them to a basis of the cotangent space by taking $m_j$ differentials from each of the other coordinate projections, where
$$
 0\le m_j\le n,\qquad \sum_{j=2}^d m_j=c .
$$
This is possible by separability and generic finiteness of the joint map. Put $m_1=n$, and define
$$
 k=\#\{j:m_j=n\},\qquad z=\#\{j:m_j>0\},\qquad
 C=\sum_{0<m_j<n}(m_j+1).
$$

If $0<m<n$, the bundle $\Omega_S^m((m+1)P)$ is globally generated. Indeed on the ambient projective space the contractions of constant $(m+1)$-forms with the radial vector give generators, as is seen on any coordinate chart. Restrict and use the exterior power of the cotangent quotient onto $S$. Thus for $0<m_j<n$ one may use one section of this bundle from factor $j$ at cost $m_j+1$. By multilinearity the sections can be chosen so the completed wedge is generically nonzero, since their values span the required exterior powers over the function field. For $m_j=n$ use the full canonical bundle from that factor.

Wedge multiplication on the regular locus consequently gives
$$
 K_V\ \ge_{\rm lin}\
 t\sum_{m_j=n}P_j-\sum_{0<m_j<n}(m_j+1)P_j .
$$
Take the translates by $G$, sum and multiply by $d/|G|$. Transitivity yields
$$
 dK_V\ \ge_{\rm lin}\ (kt-C)P_* .
$$
Subtracting $d\mathcal R$ and applying §2 gives
$$
 d\pi^*K_{W'}\ \ge_{\rm lin}\ (kt-C-d(d-1))P_* .
$$
Here $k\ge1$ and $C\le n(d-1)$, so $t>(n+d)(d-1)$ suffices for $W'$ to be of general type. Indeed a positive coefficient makes the Cartier divisor on the left big, and bigness descends under finite surjective pullback.

## 4. Savings for sparse choices of projections

The preceding comparison can be sharpened when few projections enter the wedge. We describe the local differential argument explicitly. If all the maps supplying the factors of a top differential wedge factor through the quotient of $V$ by a subgroup of inertia of order $h$, then the wedge vanishes to order at least $h-1$ at $v$, with the twists trivialized by local generators pulled back from the targets of the maps. To see this, the intermediate quotient is normal and at the image of $v$ it is regular of codimension one. The maps descend since they are invariant under the subgroup, and their differential wedge is regular there. The pullback on top differentials contributes the different exponent $h-1$ by tame ramification. Equivalently a uniformizer downstairs pulls back to a unit times the $h$-th power of one upstairs, and the remaining residue differentials can be chosen separably.

Write $J=\{j:m_j>0\}$. The subgroup of inertia fixing every active index has order
$$
 h_J=e/\operatorname{lcm}_{j\in J}l_j .
$$
The effective divisor in the wedge comparison of §3 therefore contains $v$ to order at least $h_J-1$. The same holds for every translated choice with $J$ replaced by $gJ$. After ramification is subtracted the possible loss in one comparison is at most $e-h_J$. We have
$$
 e-h_J\le\sum_{j\in J}(e-e/l_j),
$$
by counting the elements outside the intersection of the individual stabilizers. Summing translates with the same normalization as in §3 gives
$$
 \frac d{|G|}\sum_g(e-h_{gJ})
 \le z\sum_i(e-e/l_i)
 \le 2z\operatorname{ord}_v(\mathcal D).
$$
The loss is also bounded by $d(e-1)$ and hence by $d\operatorname{ord}_v(\mathcal D)$. Consequently the sufficient condition from this particular choice of basis is
$$
 kt>C+\min(d,2z)(d-1).
$$
For example $k\ge\max(1,c-(n-1)(d-1)+1)$ since $c\le n(k-1)+(n-1)(d-k)$. Also $C\le\min(2c,c+d-1,n(d-k))$ and $z\le\min(d,c+1)$. If $w=nd$ one has $k=d$ and $C=0$, giving the sufficient inequality $t>d-1$.

## 5. A second bound using the dimension of the family

One can complete the first projection with forms from the symmetric target, which do not require any more indices to be fixed by inertia. The projective map sending an unordered tuple to the product of its linear forms on the dual coordinate space pulls the hyperplane bundle back to $\mathcal O(P_*)$ on $V$. It is generically finite on the image in question, since factorization recovers the unordered tuple. Denote the composite on $V$ by $\psi$. Its differential has generic rank $w$ and $\psi$ factors through $W'$.

For each $i$ use the top differentials of $f_i$ and, if $c>0$, one section of $\Omega^c(c+1)$ on the projective target of $\psi$. As in §3 we can make the wedge generically nonzero. Put $a(0)=0$ and $a(c)=c+1$ for $c>0$. This gives
$$
 K_V\ \ge_{\rm lin}\ tP_i-a(c)P_* .
$$
At $v$ the subgroup fixing $i$ has order $e/l_i$ and fixes $\psi$ as well. By §4 the effective divisor in this estimate has multiplicity at least $e/l_i-1$. Summing over $i$ and subtracting $d\mathcal R$ therefore costs at most $\sum_i(e-e/l_i)$ at $v$. By §2 this is at most twice the multiplicity of $\mathcal D$. It follows that
$$
 d\pi^*K_{W'}\ \ge_{\rm lin}\
 \big(t-d\,a(c)-2(d-1)\big)P_* .
$$
In particular $t>d\,a(w-n)+2(d-1)$ suffices. For $w=n$ this is $t>2(d-1)$.

## 6. Arithmetic consequence

Assume weak Bombieri–Lang over $\mathbb Q$ as stated in [Picard-one confinement](../PicardOneConfinement/README.md). If the closed points of degree at most $b$ are dense on $S$, those of some exact degree $d\le b$ are dense. Their cycles give rational points of the distinct-point locus of $\operatorname{Sym}^d S$. Among the components of the closure of these rational configurations choose one whose marked incidence dominates $S$. This is possible since the union of the original orbits is dense and there are finitely many components. Shrink to a smooth open avoiding the other components. The chosen rational configurations are dense there, so this component is geometrically integral. Its marked cover is integral since each such rational fibre is one closed point, incompatible with a decomposition into two nonempty finite étale covers.

Thus §3 gives a smooth projective model $W'$ of general type if $t>(n+b)(b-1)$. It has positive dimension and a dense set of rational points, contradicting the hypothesis. More generally, any component as above carrying a dense set of such rational configurations must simultaneously violate every sufficient strict inequality of §§4–5. In particular, if $t>2(d-1)$ its dimension must exceed $n$.

For a smooth complete intersection of $s$ quadrics of dimension $n$, the canonical exponent is $s-n-1$. In [the construction with shared coordinates, §3](../PicardOneConfinement/README.md) it therefore suffices to take
$$
 s-n-1>(n+b)(b-1).
$$
The linear section there has smaller dimension and larger canonical exponent, so the same choice works for both varieties. This replaces the factorial degree dependence in that construction while leaving the arithmetic and curve comparisons unchanged.

# Tensor isomorphism over the tower of characteristic-power extensions

For $q$ a power of the prime $p$, set

$$
 K_q=\bigcup_{j\ge0}\mathbb F_{q^{p^j}}.
$$

Inputs are dense tensors with entries in a common explicitly presented finite layer, and transformations are sought over $K_q$. One can take $q$ to be the order of that input layer since this discards only an initial segment of the union. The field is given by the binary prime and a dense monic irreducible polynomial. Dimensions and slot lists are charged explicitly. Discard arrays with a zero-dimensional slot and interpret empty determinants as one before removing zero-dimensional spaces. Check scalars and cases with no remaining spaces directly.

**Theorem.** There is a uniform deterministic polynomial-time many-one reduction to a single finite-field tensor comparison of the same type. It applies to ordinary and special-linear comparison and to simultaneous systems with repeated or dual slots and prescribed products of determinant powers. The prime can vary in binary. Neither a generating set nor an order for the geometric stabilizer is required.

For each fixed $q$ this places comparison over an infinite locally finite field in NP, SPP, EP, MNP and the [restricted counting classes proved here](Targets.md), using the finite-field results there. The NP upper bound follows directly from the extension degree. The same reduction works for a uniform family with $q$ variable. The result complements [the extension-degree description](../TensorIsomorphismAndFieldSpectra/Spectra.md), which allows general extensions. A polynomial bound on the degree in an algebraic closure with no restriction to this tower is not asserted.

## 1. From rational points to a finite permutation

Work over the algebraic closure and take reduced algebraic groups and varieties. Let $S$ be the source stabilizer with homogeneous determinant constraints. The transporter, if nonempty, is a right torsor under $S$. Thus its connected components form a torsor under the finite group $H=S/S^\circ$ of geometric components. The $q$-power Frobenius $F$ permutes this torsor affinely, meaning that $F(xh)=F(x)\alpha(h)$ for an automorphism $\alpha$ of $H$.

A component fixed by $F^d$ contains a rational point over $\mathbb F_{q^d}$. Indeed for a point $x$ there write $F^d(x)=xs$ with $s\in S^\circ$. Choose $u$ with $u^{-1}F^d(u)=s$ by [Lang's theorem](https://assets.cambridge.org/97805212/79031/excerpt/9780521279031_excerpt.pdf), Theorem 1.8. Then $xu^{-1}$ is fixed. The converse is immediate. So a tower point exists exactly when the finite permutation has an orbit of $p$-power length, including one.

Obtain a polynomial upper bound $m\ge1$ for $\log_2 |H|$ as follows. Write stabilizer equations using separate matrices for inverses, with the inverse identities imposed. Tensor transport entries have degree at most the slot count. For determinant equations use auxiliary coordinates for determinants and repeated squares and products for binary powers, using the inverse matrices for negative powers. These auxiliary coordinates are uniquely determined regular functions. With $R$ equations of degrees at most $B\ge2$ the number of irreducible components is at most $B^R$ by affine Bézout, intersecting successively and retaining components already contained in a hypersurface. Thus $1+R\lceil\log_2 B\rceil$ suffices. These bounds require only the input format and bit lengths.

Write $n\ge1$ for the largest dimension, ignoring zero dimensions. Every $p$-element of $H$ lifts to a $p$-element of $S$. Any representative has finite order since its entries lie in a finite field. Taking its primary part in the cyclic subgroup keeps the prescribed image. The lift is unipotent in each factor, so its order divides

$$
 e=p^{\lceil\log_p n\rceil}.
$$

Indeed $(I+N)^{p^a}=I+N^{p^a}$. This bounds the exponent even if the component group is extremely large.

## 2. A small invariant coset in the sense of orbit length

Suppose a $p$-power orbit exists. Write the finite permutation $F$ as the product of its commuting primary and prime-to-$p$ parts, both powers of $F$. The prime-to-$p$ part fixes a point of the given orbit. Its full fixed set is a torsor for a subgroup $L$ of $H$, the points fixed by the corresponding automorphism on $H$. Choose a fixed point as origin. The restriction of $F$ is an affine permutation of $L$ of $p$-power order.

It permutes the collection of all left cosets of all Sylow $p$-subgroups of $L$. The cardinality is the number of Sylow subgroups times their common index, prime to $p$. Hence a coset is invariant. In the coordinates of that coset the restriction has form $\beta(x)=g\alpha'(x)$ on a $p$-group $P$ of order at most $2^m$ and exponent dividing $e$. Indeed an affine transformation sends $aP$ to a coset of the image of $P$ under its linear part, so an invariant coset forces that image to be $P$.

We need a bound on the order of $\beta$ polynomial in $p,m,e$, rather than in $|P|$. We include the argument.

## 3. The augmentation filtration

In the group algebra $\mathbb F_p[P]$ let $J$ be the augmentation ideal. Then

$$
 J^L=0,\qquad L=1+(e-1)m^2 .
$$

First $J$ is nilpotent by induction on $|P|$. In a nontrivial group choose a central element $z$ of order $p$. Passing to the quotient group divides the algebra by the ideal generated by $z-1$. Some power of $J$ lies in that ideal by induction, and $(z-1)^p=0$.

For an explicit estimate take lifts of generators of each lower central factor $\gamma_i(P)/\gamma_{i+1}(P)$, with $\gamma_1=P$. At most $m$ lifts in total suffice by the product of the factor orders. The nilpotency class is at most $m$. Order the lifts, writing $X_g=g-1$ with weight $i$ on layer $i$. Any element in $\gamma_i$ is a product of lifts from layers at least $i$, using positive powers since the group is finite. Subtracting one gives a sum of nonempty words in the corresponding variables.

To sort adjacent out-of-order factors of weights $i,j$, use

$$
 X_gX_h=X_hX_g+hg(u-1),\qquad gh=hgu,\quad u\in\gamma_{i+j},
$$

by the lower central commutator inclusion. Expand $hg=(1+X_h)(1+X_g)$ and expand $u-1$ as above. Each correction either raises weight or has equal weight with fewer factors. The swapped term has one fewer inversion. Descending induction on weight and then increasing length and inversion count expresses every word by sorted words of at least its weight. The descending induction starts since a word of sufficiently high weight has sufficiently many factors to vanish by nilpotence. Each $X_g^e=0$, so any nonzero sorted word has weight at most $(e-1)m^2$. Since $J$ is spanned by nonempty words this proves the estimate, also immediate for the trivial group.

Extend $\beta$ linearly to the group algebra. It is an algebra automorphism followed by left multiplication by $g$. Left multiplication by a group element acts identically on every graded piece, including degree zero. Thus the induced action on $J/J^2$ is unipotent, because $\beta$ has $p$-power order. This space has dimension at most $m$ by the chosen generators. Put

$$
 a=p^{\lceil\log_p m\rceil},\qquad b=p^{\lceil\log_p L\rceil}.
$$

The action of $\beta^a$ is trivial on $J/J^2$ and hence on every graded piece. For the latter inference the graded action is that of the automorphism part, and degree one generates the graded algebra over the scalars. Thus $\beta^a-I$ raises the filtration, so $(\beta^a-I)^b=0$ and $\beta^{ab}=I$.

An invariant coset therefore supplies a component fixed by $F^{ab}$. Conversely $ab$ is a power of $p$. We have proved equivalence with comparison over $\mathbb F_{q^{ab}}$.

## 4. Large characteristic and explicit field presentations

If
$$
 p>\max\left(n,\ \max_{\text{arrays}}\sum_{\text{slots }i}(d_i-1)\right),
$$
take extension degree one. Here each slot occurrence contributes its dimension and the empty maximum is taken as zero. For a unipotent lift $g_i=I+N_i$ in each named space use the path

$$
 g_i(t)=\sum_{j<d_i}\binom tj N_i^j.
$$

The denominators are invertible and the inverse is $g_i(-t)$ by the truncated binomial convolution. The determinants stay one. On each array the transport identity has degree below $p$ in $t$, also for dual slots. It holds at the $p$ prime-field values by ordinary powers of the lift, so holds identically. This connects the lift to the identity in $S$. Consequently $p$ does not divide $|H|$ by Cauchy's theorem. The invariant Sylow coset in Section 2 is a singleton.

Otherwise $p$ itself is polynomially bounded, and so are $e,a,b$ by their definitions. Adjoin degree-$p$ extensions successively until the required degree $ab$ is reached. In a current finite field take a basis element $c$ of nonzero absolute trace, which exists by separability. For a root of $z^p-z=c$ the current field Frobenius translates it by this trace. Its orbit has size $p$, proving irreducibility. All arithmetic and trace calculations have polynomial bit cost in these explicit polynomial degrees.

For a single dense defining polynomial let $d$ be the final degree over $\mathbb F_p$. Factor the polynomially bounded integer $d$ by trial division. For every $\ell^u\parallel d$ choose $\theta_\ell$ in the subfield of degree $\ell^u$ outside the one of degree $\ell^{u-1}$ by linear algebra on fixed spaces of Frobenius powers. The sum of the $\theta_\ell$ has degree $d$, since the $d/\ell$ iterate of the absolute Frobenius moves exactly the $\ell$ term. This rules out every maximal proper subfield. Use its powers for a basis, minimal polynomial and coordinate conversion. Degree one is direct.

The bounds construct the finite comparison from the format without computing a component group, enumerating an algebraic closure or guessing a field extension. The output preserves existence of a comparison, not the number of transformations in the infinite field.

## 5. Constants and a lower bound

For the same finite-layer inputs the conclusion holds over **any** extension $E$ of $K_q$ having no further algebraic constants over $\mathbb F_q$. This includes arbitrary purely transcendental extensions. Indeed a transporter point over $E$ belongs over an algebraic closure to a single geometric component. That component is fixed by the absolute Galois group of $E$. The components are defined over finite fields and remain connected over the larger algebraically closed field. The restriction of the Galois group to the algebraic constants has image exactly $\operatorname{Gal}(\overline{\mathbb F}_q/K_q)$. Its image is compact and the fixed constants are exactly those in $E$, since every finite-field element is separable over $E$. A component in a cycle of length $d$ has stabilizer fixing $\mathbb F_{q^d}$ in the absolute Galois group of the base. Thus $\mathbb F_{q^d}\subseteq K_q$ and $d$ is a power of $p$. Apply Section 1. This argument imposes no effectivity assumption on the larger field, because the inputs use only the finite constants.

No fixed number of layers works even for ordinary trilinear comparison. As in the [earlier cycle construction](../TensorIsomorphismAndFieldSpectra/Spectra.md), take $r=p^j$, $j\ge1$, and use the multiplication tensors of $\mathbb F_{q^r}$ and $(\mathbb F_{q^{r/p}})^p$ over $\mathbb F_q$. An isotopy $f(x)g(y)=h(xy)$ of commutative unital algebras implies an algebra isomorphism. Setting either argument to one makes multiplication by $f(1)$ and $g(1)$ bijective. Hence both are units and $h(x)/h(1)$ is a unital multiplicative bijection. After base change of degree $d$ the first algebra has $\gcd(r,d)$ equal field factors and the second has $p\gcd(r/p,d)$, by the cycle decomposition of the $d$-th Frobenius power on embeddings. Unless $r\mid d$ the factor counts differ. If $r\mid d$ both are split. Thus the least successful degree can be the full side dimension.

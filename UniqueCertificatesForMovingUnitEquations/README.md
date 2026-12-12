# A unique certificate for the entire list of solutions of moving unit equations

Fix bounds on the degree of a number field $K$, the number of rational primes in a set $S$, and the number of terms of a unit equation. Both $K$ and $S$ are part of the input. Present $K$ by a monic irreducible integral polynomial, elements in the power basis, and primes in binary. Take all places above the listed primes. Consider

$$
c_1u_1+\cdots+c_nu_n=0,\qquad u_n=1,\qquad
u_i\in\mathcal O_{K,S}^{\times},\qquad c_i\in K^\times,
$$

with no nonempty proper vanishing subsum.

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). A polynomial-time verifier has exactly one accepting certificate per valid input and on it returns the **entire** sorted solution list. Consequently existence is in $\mathrm{UP}\cap\mathrm{coUP}$. With an integral basis and the complete prime ideal decompositions of $S$ supplied as correct data, the list is computable in deterministic polynomial time.

The same conclusions hold for projective Thue–Mahler problems of bounded degree with moving squarefree binary form $F\in K[X,Y]$ of degree at least three. Here admissible points $[x:y]\in\mathbb P^1(K)$ have $F(x,y)\ne0$ and satisfy

$$
v(F(x,y))=\min_{a\text{ coefficient of }F}v(a)+(\deg F)\min(v(x),v(y))
\quad(v\nmid S,\ v\text{ finite}). \tag{1}
$$

For deterministic listing, the supplied arithmetic data in this case are for the deterministically constructed splitting field used below. Over $\mathbb Q$ with primitive integral $F$, (1) is precisely the condition that a primitive evaluation has all prime factors in $S$. The proof also uses [OpenAI, *The abc conjecture*, Theorem B](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf) for the moving form.

These are written implications with the bounds on the parameters fixed. We use neither an extended Riemann hypothesis nor a computation of fundamental units, regulators or class groups. No practical value of the hardwired height constants is claimed.

## Uniform bit bounds

Let $B\ge1$ be the input length. We need logarithmic height $O(B)$ even as the field varies. Here is the needed consequence of truncated Vojta. On the zero-sum hyperplane with all proper subsum hyperplanes removed, for algebraic points $z$ over any number field of degree at most $d$,

$$
h(z)\ll_{n,d}1+\frac{\log|\operatorname{Disc}K|}{[K : \mathbb Q]}
+\frac1{[K : \mathbb Q]}\sum_{\mathfrak p}\log N\mathfrak p, \tag{2}
$$

where the sum counts unequal coordinate valuations.

For clarity, descend on the dimension of projective strata over $\mathbb Q$. On a geometrically integral stratum meeting the open set take a projective smooth resolution $X$ with reduced inverse image $D$ of the coordinate boundary having simple normal crossings. Let $A$ be the pulled-back hyperplane bundle and $L=K_X+D$. On every positive-dimensional stratum $qL-A$ has a section other than zero for $q=\binom{n-1}{2}$.

Indeed let $f_i=X_i/X_n$, take a basis of rational differentials among $d\log f_i$, write $W$ for its wedge and use the dual derivations. Form the function-field row spaces spanned by $(a_i\partial_{j_1}\cdots\partial_{j_k}f_i)_i$ for all constant relations $a$ and orders $k\le t$. The rank rises strictly until $n-1$. Otherwise the space at a plateau is derivation-stable, hence has constant reduced echelon basis since derivatives have zero pivot entries. An annihilating constant vector with at least two distinct entries then preserves the relation space under coordinatewise multiplication. Polynomial interpolation on its entries, applied to the all-ones relation, gives a forbidden subsum.

Choose $n-1$ independent rows in increasing order, divide columns by $f_i$ and take signed maximal minors. These represent $[f_i]$ by the kernel identity. The sum of orders is at most $q$. Locally writing $W=w\omega$ in a logarithmic frame, replace each derivative by $w\partial_j$, regular logarithmic by the adjugate formula. The order-$k$ row scales by $w^k$ modulo previous rows, and normalized entries become regular by logarithmic differentiation. The original minors multiplied by $W^q$ therefore give sections of $qL$. Dividing by a nonzero coordinate on each chart proves the assertion.

Off a proper closed set $h_A\le q h_L+O(1)$. Theorem A over $\mathbb Q$ with degree bound $d$ and tolerance $1/(2q)$ bounds $h_L$ by the last two terms of (2) plus $h_A/(2q)+O(1)$ on a birational open away from a further proper closed set. Indeed contact with $D$ implies unequal coordinate valuations outside finitely many model primes. If the point field is a subfield of $K$, passing to $K$ can only increase the sum of normalized discriminant and truncated count, by the relative different bound $d_{w/v}\ge e_{w/v}-1$. Recurse on the exceptions and chart complements. On components irreducible over $\mathbb Q$ but geometrically reducible one can instead work on each geometric component over a fixed splitting field $K_0$, replacing $K$ by $KK_0$. The degree stays bounded, the normalized radical does not increase and the logarithmic root discriminant increases by at most a constant depending on $K_0$ by the compositum discriminant inequality. The same descent over fixed coefficient fields applies at all later steps. Zero-dimensional strata contribute bounded height. This proves (2).

Apply (2) to $z=[c_i u_i]$. The prime sum costs $O(B)$ from $S$ and the coefficients, since the positive and negative valuation sums of each coefficient are bounded by its height after normalization. The polynomial discriminant bounds the field discriminant, and coefficient heights are $O(B)$ by the root bound in the fixed degree power basis. Thus each $u_i$ has logarithmic height $O(B)$ by taking ratios with $c_n$.

For (1) the moving binary form theorem gives $h([x:y])=O(B)$ directly, since the count is supported above $S$ and $h(F)=O(B)$. Factor $F$ in a splitting field $L$ over $K$ as a scalar times pairwise nonproportional linear forms $\ell_j$. Degrees stay bounded. The ratios

$$
z=\ell_1(x,y)/\ell_2(x,y)
$$

have height $O(B)$ by choosing factors normalized to have one coefficient one, using the usual root height bound. Crucially the fractional ideal of $z$ agrees outside $S$ with

$$
I=\operatorname{cont}(\ell_1)\operatorname{cont}(\ell_2)^{-1}, \tag{3}
$$

where content is the ideal generated by the coefficients. Indeed local content valuations add under multiplication by Gauss's lemma. Each linear evaluation has valuation at least its content valuation plus $\min(v(x),v(y))$, and (1) forces equality in every factor. This handles the possibly numerous bad primes of the moving form without adjoining them to $S$.

## Listing generators in small boxes

Work in a number field $L$ of bounded degree $D$ given with integral basis and decompositions of the listed primes. Suppose a fractional ideal $I$ is specified by a basis of polynomial bit size. The two applications above use $I=\mathcal O_L$ and (3). We can enumerate a polynomial-size superset of all $z\in L^\times$ of height at most $H=O(B)$ with $(z)=I$ off $S$, in deterministic polynomial time.

At places over $S$ the valuations of $z$ are bounded in absolute value by $DH/\log 2$. Enumerate these exponents, of which there are polynomially many tuples. This specifies a target fractional ideal $J$ by modifying $I$ at the listed places. The original valuations of $I$ there are obtained by repeated ideal divisibility after clearing a denominator. Ordinary fixed-dimensional lattice arithmetic computes bases for the resulting ideals in polynomial time. Their bit lengths stay polynomial by the norm bounds and Hermite normal form.

For every archimedean place choose an integer $k_v$ with

$$
2^{k_v-1}<|z|_v\le 2^{k_v}.
$$

Use ordinary complex modulus and weight $d_v=2$ at complex places, $d_v=1$ at real places. These indices are $O_D(H+1)$ in absolute value by the height bounds on $z$ and $1/z$, so enumerate the boxes. For $R=\prod_v 2^{d_v k_v}$ retain only boxes with

$$
NJ\le R\le 2^D NJ.
$$

Every required generator passes this test by the norm identity. Scale the Minkowski embedding of $J$ by $2^{-k_v}$ in each real or complex block. Any nonzero $w\in J$ has $|N_{L/\mathbb Q}w|\ge NJ$. Consequently at least one scaled modulus is at least $1/2$. The lattice has shortest Euclidean length at least $1/2$, while every candidate has scaled length at most $\sqrt D$.

One can implement this search with rational arithmetic. Approximate the scaled embedding matrix $A$ on the ideal basis by a rational matrix $A'$ with $\|(A'-A)A^{-1}\|\le1/4$. The entries are bounded by $2^{\mathrm{poly}(B)}$ and the absolute determinant is $2^{-r_2}\sqrt{|\operatorname{Disc}L|}\,NJ/R$, bounded below by $2^{-2D}$, where $r_2$ counts complex places. The adjugate bound thus gives sufficient polynomial precision, achievable by algebraic root isolation. In the rational lattice the minimum is at least $3/8$ and all candidates lie within radius $2\sqrt D$. Apply LLL and enumerate integer combinations in this ball by back substitution in the Gram–Schmidt basis. Every Gram–Schmidt length is bounded below by a positive constant depending only on $D$, since the first is at least $3/8$ and successive lengths drop by at most a factor $\sqrt2$ under standard LLL reduction. Each recursion level therefore has constantly many choices. The computation is polynomial in the input length in fixed dimension.

Recover actual field elements, retain generators of $J$ by ideal equality and deduplicate. Extra elements introduced by rounding or by loose height bounds cause no problem. For the unit equation test all combinations, polynomially many because $n$ is fixed. For the moving form invert the projective linear change $[\ell_1:\ell_2]$, test descent to $K$ and check (1) by ideal equality away from $S$. For instance divide the evaluation ideal by the coefficient content times the coordinate ideal to the form degree and strip the listed prime ideals. Sort in a canonical power-basis representation.

## Why there is exactly one certificate

The splitting field in the second application can be constructed deterministically in polynomial time, with an integral primitive element and its defining polynomial, in bounded degree. For example form the finite étale algebra over $K$ parametrizing ordered distinct roots of the dehomogenized polynomial, omitting a possible root at infinity. Adjoin roots successively by the monic polynomial and its successive quotients. As a rational algebra this has bounded dimension. A separating element can be found by trying bounded integer linear combinations of a basis and testing the characteristic polynomial for squarefreeness. The product of the pairwise differences of its embedding values is a nonzero polynomial of bounded degree, so a bounded grid suffices. Factor the characteristic polynomial deterministically over $\mathbb Q$, select the first irreducible factor in a fixed order, project to the corresponding field and scale the primitive element by a common denominator to make it integral. All matrices have bounded dimension and polynomial bit length. Use $L=K$ in the unit case.

The certificate consists of the sorted prime factorization of the absolute discriminant of the chosen defining polynomial and the sorted prime ideal decompositions over $S$ in canonical Hermite normal form, with multiplicities. Verify the integer factorization by deterministic primality testing and multiplication. Given this factorization a maximal order is computable deterministically in polynomial time, by [Lenstra, *Algorithms in algebraic number theory*, Theorem 4.4](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1992a/art.pdf#page=16) and the accompanying reduction. Use a canonical basis by Hermite reduction in the power basis.

For each proposed prime ideal above $p$ verify ideal closure, containment of $p$, and that the nonzero quotient is a field. For the last test on a finite commutative $\mathbb F_p$-algebra, Frobenius must be injective and its fixed space one-dimensional. These conditions suffice since a finite reduced algebra is a product of finite fields. Both are polynomial-time linear algebra tests using repeated squaring. Verify that the distinct ideals with the proposed multiplicities multiply to $p\mathcal O_L$. Unique factorization of ideals proves completeness and uniqueness. The bases have polynomial size since the ideals contain $p\mathcal O_L$.

Require canonical binary encodings throughout. Exactly one certificate passes, independent of whether the eventual list is empty. Running the deterministic enumeration on that certificate and accepting according to emptiness or nonemptiness proves both unambiguous complexity bounds.

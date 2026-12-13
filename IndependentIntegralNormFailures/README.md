# Independent failures of the integral norm principle in a single progression

**Theorem.** There exists an infinite sequence of real quadratic fields $K_i=\mathbb Q(\sqrt{d_i})$ with squarefree $d_i\equiv2\pmod4$, and associated norm forms $Q_i=x^2-d_i y^2$, having the following properties. Fix any finite nonempty set $I$ of indices and any positive integer $m$. Put

$$
M=\operatorname{lcm}\big(m,8,\{d_i:i\in I\}\big).
$$

On primes $q\equiv1\bmod M$, both $q$ and $2q$ are represented by each $Q_i$ over the rationals and over every $\mathbb Z_\ell$. For each $i$ the two values cannot both be represented integrally.

Let $s_i$ denote the order of the subgroup of squares in the narrow class group of $K_i$. Then $s_i\ge2$. In the relative natural density on those primes, the following three-way choices are independent between fields.

| Values represented over $\mathbb Z$ by $Q_i$ | Probability |
|---|---|
| $q$ alone | $1/s_i$ |
| $2q$ alone | $1/s_i$ |
| Neither | $1-2/s_i$ |

In particular, conditional on one value being represented in every field, all $2^{|I|}$ binary patterns occur with equal positive relative density $2^{-|I|}$. The prime can be required to be one modulo an arbitrarily large prescribed modulus throughout.

## Proof

Use the sequence constructed in Section 2 of *No finite Helly number for integral binary forms*. Namely, choose $t$ odd and divisible by three and all earlier odd ramified primes, and use $t^4+1=d_i b_i^2$ with squarefree $d_i$. The odd ramification sets are nonempty and disjoint. Every field has a negative norm unit, and its ramified prime ideal over two has narrow class $c_i$ satisfying $c_i^2=1$ and $c_i\in C_i^2$, where $C_i$ is the narrow class group. The latter inclusion follows from the totally positive rational field element

$$
(t^2+1+b_i\sqrt{d_i})/t
$$

of norm two.

The class $c_i$ is nontrivial. Otherwise there is an integral element of norm two. Together with the negative norm unit this forces $d_i=2$ by the unit-square argument in *Three diagonal entries determine a lattice, and a fourth defeats local tests*. This contradicts the odd ramified prime in the construction.

The displayed rational element of norm two also proves local integral representation of two at every ramified prime, since $t$ is coprime to $2d_i$. At unramified odd primes the local norm form represents all units, either by the split model or by the finite-field norm followed by lifting. For $q\equiv1\bmod M$, at every prime dividing $2d_i$ the number $q$ is a local square, including at two. At the prime $q$ the field splits by quadratic reciprocity, as $q$ is one modulo eight and every odd prime dividing $d_i$. The form there factors into two linear factors in invertible coordinates over $\mathbb Z_q$. Thus it represents $q$ integrally locally everywhere. Multiplication handles $2q$. Rational representations follow from Hasse–Minkowski since the forms are indefinite.

Let $H_i$ be the narrow Hilbert class field, with group $C_i$ over $K_i$. Let $E$ be the compositum of these fields for $i\in I$ and $\mathbb Q(\zeta_M)$. We claim restriction identifies

$$
\operatorname{Gal}(E/\mathbb Q(\zeta_M))\ \simeq\ \prod_{i\in I} C_i^2 .
\tag{1}
$$

For the inclusion, $\operatorname{Gal}(H_i/\mathbb Q)$ acts on $C_i$ by inversion outside $C_i$, by the conjugate-ideal formula. An inertia element over an odd ramified prime has order two and lies outside $C_i$, since $H_i/K_i$ is unramified at finite primes. Thus the quotient by $C_i^2$ is elementary abelian of exponent two. The fixed field $H_i^{C_i^2}$ is a compositum of quadratic fields unramified at every odd prime outside $d_i$. Their fundamental discriminants divide $M$ in absolute value, so the quadratic Gauss sum formula puts this compositum in $\mathbb Q(\zeta_M)$. Hence the restriction map lands in the indicated product and it is injective.

For surjectivity use the commutator argument in Section 3 of *No finite Helly number for integral binary forms*. At an odd ramified prime of $K_i$ take inertia $\rho$ in $E$ acting by inversion on $C_i$, trivially on all other $H_j$. If $\beta$ lifts $b\in C_i$, then $\beta\rho\beta^{-1}\rho^{-1}$ acts by $b^2$ on $H_i$ and trivially on every other $H_j$. It fixes the cyclotomic field as a commutator in an abelian quotient, even when that field ramifies at the chosen prime. This proves (1).

For a split prime $q$, a prime ideal over $q$ has narrow class $u_i$, defined up to inversion. An element of norm $q$ exists exactly when $u_i=1$. An element of norm $2q$ exists exactly when $u_i=c_i$, since the prime above two is unique. These conditions are invariant under inversion and are mutually exclusive.

By the [Chebotarev density theorem and Artin reciprocity](https://math.mit.edu/classes/18.785/2021fa/lectures.html), relative densities on primes splitting completely in the cyclotomic field are computed by uniform proportions in the group (1) for conjugation-invariant conditions. The three alternatives above are such conditions. The product group gives exactly the probabilities and independence claimed. $\square$

## Consequence for finite patterns

For any finite zero-one matrix, take one field per row and a distinct prime from the progression per column. The theorem realizes every one by integral representation of the column prime, and every zero by failure of that representation together with integral representation of twice the prime. All entries pass the rational and all integral local tests. In particular the family of prime representation sets of these forms and its dual both have infinite VC dimension.

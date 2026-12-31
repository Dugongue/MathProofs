# Recovering connected point counts from finite group orders

Let $H$ be the GL or SL stabilizer of a dense three-tensor over $k=\mathbb F_q$ in the product of its three general linear groups. Allow arbitrary formats and characteristic. Use $n,a$ from [exact descent](Base.md). Write
$$
 G=(H_{\rm red})^\circ,\qquad d=\dim G,\qquad
 \Gamma=\pi_0(H_{\bar k}),\qquad
 c_j=|\Gamma^{F^j}|,\qquad h_j=|H(\mathbb F_{q^j})|.
$$
Here $\Gamma$ denotes the group of geometric components and $F$ is $q$-Frobenius. None of these quantities are supplied.

**Theorem 2.** One exact order $h_\ell$ at a suitably chosen polynomially bounded prime degree determines $h_1,d,c_1,c_\ell$ and a monic integer polynomial $P_1$ with
$$
               |G(k)|=P_1(q),\qquad |G(\mathbb F_{q^\ell})|=P_1(q^\ell).
$$
All decoding is deterministic polynomial time. With at most $n$ such orders over extensions of polynomial degrees specified in advance, one recovers a polynomial-size description of **all** the connected counts $|G(\mathbb F_{q^b})|$. In particular one can evaluate them modulo any positive integer in polynomial time with $b$ in binary. This last assertion concerns the connected sequence alone.

## 1. The connected count

Point counts are unchanged by reduction. Since the field is perfect, the reduced subgroup and the geometric identity component descend. [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) gives
$$
                    h_j=c_j |G(\mathbb F_{q^j})|.
$$
Every fixed component is a torsor for the connected group and has a rational point. The connected unipotent radical is split over this perfect field, contributes the field size raised to its dimension, and the map to the reductive quotient is onto on rational points by Lang. We use standard structure theory as in [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2017.pdf).

We use Steinberg's order formula. See R. Steinberg, *Endomorphisms of Linear Algebraic Groups*, Memoirs AMS 80 (1968), and [J. Michel, Finite groups of Lie type, order formula](https://www.math.uni-bielefeld.de/~baumeist/sommerschule/michel2.pdf#page=4). Choose a rational Borel and a rational maximal torus therein for the connected reductive quotient. Write $r$ for the torus rank and $\sigma$ for the finite-order part of the Frobenius action on its rational character space. The Weyl group invariants in the symmetric algebra are polynomial. Modulo products of positive-degree invariants, let $V_i$ be the degree $i$ part of the positive-degree generators, with the induced finite order operator $\sigma_i$. With $r_i=\dim V_i$ one has $\sum r_i=r\le n$, since a maximal torus lifts and acts faithfully on the sum of the three original spaces. The order formula including the unipotent radical reads
$$
 P_j(X)=X^d\prod_{i\ge1}\det(1-X^{-i}\sigma_i^j\mid V_i),
 \qquad |G(\mathbb F_{q^j})|=P_j(q^j).
 \tag{1}
$$
Inverting all operators yields the same expression by rationality. The degree sum $\sum i r_i$ is the rank plus the number of positive roots, hence at most $d\le a$. Thus (1) is a monic polynomial. Its coefficients are rational algebraic integers, hence integers, with sum of absolute values at most $2^n$ by expansion in eigenvalues. These facts include the purely unipotent case with empty product.

## 2. One large prime degree

The absolute number of components is bounded by $B=3^a n^3$. Indeed, intersect the matrix affine space with the cubic stabilizer equations, then in the SL case the three determinant equations. Affine Bézout bounds the sum of degrees of the components by $3^a$ before the determinants and increases the bound by at most the product of the three dimensions afterwards. For the first bound, a cut of degree three preserves components already contained and replaces others by pieces of dimension one less with at most three times their total degree. Track degree weighted by $3^{\dim}$ through these cuts. Intersecting with the invertible open set cannot split an irreducible component.

Choose $\ell$ as in Theorem 1 with $Q=q^\ell>2^{n+1}B$. This additional lower bound on $\ell$ is polynomial. Every prime divisor $s$ of the order of $\sigma$ is at most $r+1$. A power of $\sigma$ of order $s$ has a primitive $s$-th root eigenvalue, requiring at least $s-1$ dimensions over the rationals. Hence $\ell$ is prime to the order of each $\sigma_i$. The multisets of eigenvalues are invariant under prime-to-order powering by rationality, so $P_\ell=P_1$.

Now $h_\ell=c_\ell P_1(Q)$. All signed coefficients of this polynomial with multiplier have absolute value strictly less than $Q/2$. Successively take the centered residue, subtract and divide by $Q$, through exponent $a$. This gives the degree $d$ and leading coefficient $c_\ell$, and division yields $P_1$. Apply Theorem 1 to get $h_1$ and take $c_1=h_1/P_1(q)$. There is no assumption that $c_\ell=c_1$.

## 3. All connected counts from a short initial list

Repeat Section 2 with base $\mathbb F_{q^j}$ for $1\le j\le n$. This uses the orders $h_{j\ell_j}$ and gives $P_j$ and $c_j$. One can choose a common prime $\ell_j$ by applying the order bound of Theorem 1 with $en$ replacing $e$. To realize each field, the prime-degree construction there suffices along a tower with prime factors of $j$ as well, with the following convention. For a factor equal to $p$, adjoin a root of $x^p-x-u$ for the first basis element $u$ with nonzero absolute trace. The trace is nonzero as a linear functional by separability. The polynomial has no root in the current field, and adjoining one root again gives a splitting field with group a nontrivial subgroup of the additive group of the prime field. These small degree constructions do not need the Sylow bounds on degrees.

Put $A_j(t)=t^d P_j(1/t)$. Recover the characteristic polynomials of $\sigma_i$ by increasing $i$ through $a$. Remove from $A_j$ the known factors with index below $i$. The coefficient of $t^i$ in the quotient is
$$
                        -\operatorname{tr}(\sigma_i^j).
$$
The first $n$ traces determine $\det(1-z\sigma_i)$ by Newton's identities, padding with zero eigenvalues to dimension $n$. Its degree is $r_i$ because $\sigma_i$ is invertible. Thus no rank data were needed. The determinants for later powers use only the recovered characteristic polynomial, for instance via its companion matrix. The matrices need only have the correct eigenvalues with multiplicities.

Every integer in the inversion has polynomial bit length by the bounds on coefficients, the dimensions and the number of factors. One may use exact polynomial division by the already known product. Finally writing $C_i$ for the companion matrices of positive sizes, the desired count is
$$
       (q^b)^{d-\sum i r_i}\prod_i\det\big((q^b)^i I-C_i^b\big).
$$
Binary powering and determinants modulo the specified modulus suffice. Determinants can also be taken over the integers on reduced entries and then reduced, so composite moduli cause no division issue. This proves Theorem 2. $\square$

**Consequence.** For any fixed polynomial range of lengths, repeating Section 2 throughout that range recovers the number of Frobenius cycles on $\Gamma$ of each such length $m$, by the formula
$$
                 \frac{1}{m}\sum_{j\mid m}\mu(m/j)c_j.
$$
All requests are nonadaptive. The geometric extraction and the resulting reductions are independent of any structural certificate theorem for finite matrix groups. The order inputs remain essential to this proof.

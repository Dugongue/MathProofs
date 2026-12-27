# Exact gaps from Sylow indices and an integer correction

Let $X$ be empty or a matrix coset $gH$ in a finite ambient group $G$. Write $h=|H|$ on positive inputs. The ambient order has polynomial bit length. We use signed sums over polynomial-length binary witnesses, so each summand is $0,1$ or $-1$. Products of polynomially many sums use independent witnesses. Multiplication by any integer of polynomial bit length uses a guess of a nonnegative integer strictly below its absolute value and the indicated sign. All fields of a witness have canonical lengths and padding.

**Arithmetic theorem.** Suppose the exact signed predicates below are available for all primes in a polynomial-size list $T$ covering the prime divisors of $h$. For $\ell\in T$, write $r_\ell=v_\ell(h)$. Assume
$$
D_{\ell,j}=
\begin{cases}
(h/\ell^j)^2 & X\ne\varnothing,\ j=r_\ell,\\
0 & \text{otherwise}.
\end{cases}                                                   \tag{1}
$$
The index range is $0\le j\le L$, where $L\ge1$ bounds $\log_2 |G|$. On negative inputs all predicates must sum to zero. For every $\ell\in T$ assume a polynomial-size list of nonzero residues covers the possible values of $(h/\ell^{r_\ell})^2$ modulo $\ell$ on positive inputs. Then there is one exact signed sum with integer value $[X\ne\varnothing]$. In particular the decision has a promise SPP predicate if every prime divisor of $h$ is polynomially bounded. The bound need not apply to the ambient group, the number of prime factors with multiplicity, or the orders of simple factors.

The inputs to this theorem are accessible lists and predicates. One can use a polynomial-time construction or a uniquely verified preliminary transcript, for example the complete sorted prime factorization of a known positive integer of polynomial bit length. On the smooth-order promise take all primes through the polynomial bound and all nonzero residues. Include at least one prime, adding two if necessary. No prior knowledge of the support or valuations of $h$ is needed.

## Where the exact strata enter

Here is the required group-theoretic interface. It separates the arithmetic from the problem of constructing the codes. For each $\ell$ and $j$, sum over chains
$$
K_0<K_1<\cdots<K_a\le H,\qquad |K_0|=\ell^j
$$
of $\ell$-subgroups. Each term has sign $(-1)^a$. Write $N$ for the common normalizer in $H$ of the chain. Use independent representatives for right multiplication by $K_0$ on $X$ and on $N$. In particular $K_0\le N$ since all members of the chain contain it. One chain contributes the signed magnitude $|X||N|/|K_0|^2$. Each conjugacy class of chains therefore contributes signed magnitude $h^2/\ell^{2j}$ on positive inputs.

For a fixed initial subgroup $K$, the remaining orbit count with signs is one minus the Euler characteristic of the quotient of the strict overgroup complex by $N_H(K)$. The order-preserving map $U\mapsto N_U(K)$ is equivariant, takes values above $K$ strictly by the normalizer property in a finite $\ell$-group, and retracts onto the overgroups in $N_H(K)$. It lies pointwise below the identity, so gives a homotopy equivalence also after taking the quotient. The latter overgroups correspond to nontrivial $\ell$-subgroups of $N_H(K)/K$. Using the Euler characteristic form of the theorem on the orbit space of the subgroup complex, the signed count is zero if this quotient has order divisible by $\ell$. This occurs precisely for nonsylow $K$. For a Sylow subgroup the overgroup complex is empty, and all Sylow subgroups are conjugate. This yields (1).

See [the main proof and the application of the theorem of Symonds](twentyfour-review.md) for the orbit argument. The arithmetic below only assumes (1). To apply the construction literally one needs canonical subgroup and coset codes and the **joint** normalizer condition on each chain. A construction counting only Sylow subgroups and a selection of smaller subgroups does not by itself justify the alternating chain identity. The [subgroup coding argument](twentyfour-geometry.md) addresses the matrix-group representation. For a coset given only by an element test, once a representative $x\in X$ is guessed one can test $a\in H$ by $xa\in X$. Every such guess gives the same group on a positive instance.

## Correcting a smooth congruence to an exact integer

Write $t=|T|$, $c=2tL$, and $M=\prod_{\ell\in T}\ell^c$. All have polynomial bit lengths. For each $\ell$ let $R_\ell$ be the supplied list of unit residues. For $a\in R_\ell$ choose an integer $b_a$ inverse to $a$ modulo $\ell$. Put
$$
F_\ell(z)=1-\prod_{a\in R_\ell}(1-b_a z)^c.
$$
This polynomial vanishes at zero, and equals one modulo $\ell^c$ whenever $z$ reduces to a listed residue. For the full nonzero residue list one may instead take $1-(1-z^{\ell-1})^c$. Let $e_\ell$ be the least nonnegative Chinese remainder idempotent for the $\ell^c$ component of $M$. Form the signed sum
$$
B=\sum_{\ell\in T} e_\ell F_\ell\left(\sum_{j=0}^L D_{\ell,j}\right).
$$
This is zero on negative inputs. On positive inputs it equals the following **specific integer** evaluated at $d=h$,
$$
B(d)=\sum_{\ell\in T} e_\ell F_\ell\left((d/\ell^{v_\ell(d)})^2\right).
$$
In particular $B(h)\equiv1\pmod M$. The dependence of the entire integer on $h$ alone, including its high digits, is essential. Merely knowing a unit residue of an unrelated witness count would not suffice.

Guess an exponent vector $\mathbf j\in\{0,\ldots,L\}^T$, writing
$$
d=\prod_{\ell\in T}\ell^{j_\ell},
\qquad
A_{\mathbf j}=\prod_{\ell\in T}\ell^{2j_\ell} D_{\ell,j_\ell}.
$$
On a positive input only the true vector survives and there $A_{\mathbf j}=h^{2t}$. Every candidate satisfies $d^{2t}\mid M$. For each guess compute the explicit integer $B(d)$ from its factors. Set
$$
a(d)=\begin{cases}
(1-B(d))/d^{2t} & d^{2t}\mid 1-B(d),\\
0 & \text{otherwise}.
\end{cases}
$$
This divides two explicit integers, never a witness sum. The final answer is the signed count
$$
\boxed{\displaystyle B+\sum_{\mathbf j} a(d) A_{\mathbf j}.}
$$
On the true vector the correction contributes exactly $1-B(h)$. All other vectors give zero by (1), whether or not the division test succeeds. On a negative input both parts vanish.

The number of candidates may be exponential. One witness guesses just one vector, then uses independent signed witnesses for the displayed factors. The bit length of $d$ is at most $1+L\sum_{\ell\in T}\log_2\ell$. For the explicit formula $B(d)$ the exponents, number of factors, and bit lengths of all factors before exponentiation are polynomial. The same products as signed witnesses use polynomially many independent copies. Thus the correction is an exact GapP construction. Replacing each factor in (1) by the corresponding **first power** works with the same argument, with $c=tL$ and $d^t$ in the correction.

The prime bound is used only for constructing the residue lists. Large primes are also permitted when sufficiently short lists of the complementary units are available. It suffices for instance that for each large $\ell$ the other allowed prime powers generate a subgroup of polynomial size in $\mathbb F_\ell^\times$. Closure from the identity by those multipliers constructs a list, stopping if the promised size is exceeded. The full set of orders may be much larger than the individual residue lists.

## A separate short-list theorem without the subgroup-complex step

There is a useful alternative even when the lower strata are not understood. For each $\ell$ suppose signed counts $W_{\ell,j}$ vanish on negative inputs and for $j>r_\ell$, and on positive inputs give a unit at $j=r_\ell$ belonging as an **integer** to an available polynomial-size list $U_\ell$. All entries are positive, with prime divisors among $T$ other than $\ell$. There is no condition whatsoever on smaller strata.

Put
$$
P_\ell(z)=\prod_{a\in U_\ell}(a-z),\quad
C_\ell=P_\ell(0)^{L+1},\quad
Y_\ell=C_\ell-\prod_{j=0}^L P_\ell(W_{\ell,j}).
$$
The product vanishes on positive inputs because of the top factor. Thus $Y_\ell$ is $C_\ell$ times the nonemptiness bit. The constants have greatest common divisor one. Indeed any common prime divisor would belong to $T$, but $C_\ell$ omits $\ell$. An iterated extended Euclidean calculation supplies polynomial-bit coefficients giving one. Taking the same combination of the signed counts proves the exact gap claim. The lists and their integer entries must have polynomial total bit length. For the coefficient bound, each new two-integer Bézout step multiplies the old coefficients by an integer of bit length at most a constant plus the largest input bit length. There are only polynomially many steps.

With canonical subgroup codes it suffices here to count just a subgroup $K$ of order $\ell^j$ and the two decorations $X/K$ and $N_H(K)/K$ discussed above. At the top, if $s$ is the number of Sylow $\ell$-subgroups, the count is
$$
s\,(h/\ell^{r_\ell})\,(h/(s\ell^{r_\ell}))=(h/\ell^{r_\ell})^2 .
$$
Thus **any polynomial-size covering list of possible positive stabilizer orders suffices**, irrespective of the number of divisors of an individual order. Take the union of the prime divisors of that list for $T$ and use the squares of its prime-stripped entries. The preliminary factorizations are checked by sorted distinct primes, positive exponents, product and primality. This use of top strata needs no lower-stratum cancellation.

If normalizer decoration is unavailable, the single decoration $X/K$ instead gives $s h/\ell^{r_\ell}$ at the top. Since $s$ divides $h/\ell^{r_\ell}$ the same result follows with covering lists for these products, for example if the order list together with all its divisors has polynomial length. A fixed number of possible prime divisors and polynomial-bit orders with known upper exponent bounds is one such case.

All statements apply equally to a relative index when the comparison problem has been projected to a group with the required predicates, and the order being covered is the order of the projected stabilizer. For a homomorphism $\pi$ this order is $[H:H\cap\ker\pi]$. Nonemptiness is unchanged on passing to $\pi(X)$. The hypotheses on testing the projected coset cannot be dropped merely because the index is small. Exact signed zero-one predicates for the projected membership tests suffice. Guess their answer transcripts, using the given gap for a yes answer and one minus that gap for a no answer. Multiplying and summing keeps exactly the correct transcript. This argument requires valid promised subcalls along the genuine computation, and bounded running time on all transcripts.

## Limits of the arithmetic step

For the residue-list method a missing large-prime list is a real limitation of the univariate normalization. If an integer polynomial $F$ vanishes at zero and equals one modulo $\ell$ on $s$ distinct nonzero residues, the polynomial $F-1$ over $\mathbb F_\ell$ is nonzero and has degree at least $s$. Thus a uniform low-degree polynomial of this particular form cannot handle a superpolynomial set of residues. This does not rule out multivariate constructions, additional group witnesses, or other exact-count arguments. Neither result turns the signed count into a deterministic ordinary tensor decision procedure.

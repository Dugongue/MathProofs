# Exact quantum queries at different radices

What changes if one postselected quantum procedure may use two Fourier transforms, instead of requiring a separate procedure for each? For radices 2 and 3 the separate requirement gives exactly $\mathsf{SPP}$. Joint use gives the class with scale a power of 6. We give one recursive oracle separating this last class from the union of the two individual classes. We also show that coherent queries to graph and finite-field tensor isomorphism, even with their factored counts, preserve every class in this comparison.

## 1. The model and the scale

Fix an integer $r\ge 2$. Write $Q_r$ for the following class of languages, with the same notation for computing a total binary string function $h$ of polynomial output length. Use a fixed length for each input length, with canonical padding if necessary. Use polynomial-time uniform, polynomial-size circuits with classical reversible gates and the Fourier transform

$$
 F_r|j\rangle = r^{-1/2}\sum_{k=0}^{r-1}\zeta_r^{jk}|k\rangle,
 \qquad \zeta_r=\exp(2\pi i/r).
$$

Allow the inverse transform. Registers start in basis states. Reversible gates include the usual bounded-arity basis permutations on bits and radix digits. In particular they implement Boolean circuits with clean work space by copying the answer and reversing the computation. A final basis measurement reports success or failure and a string. Require perfect correctness conditional on success, with success probability $r^{-k(x)}$ for some nonnegative integer $k(x)$. The exponent need not be given. A language asks for its decision bit. Oracles, when present, are total, act by reversible exclusive-or with the answer and may receive superpositions. Uniform circuit descriptions are generated from the length alone.

For related exact models see [de Beaudrap](https://arxiv.org/abs/1509.07789). For restrictions on the postselection probability in bounded-error models see [Morimae and Nishimura](https://arxiv.org/abs/1502.00067). We specify the gate set because the denominator matters here.

**Theorem 1.** The following are equivalent for $h$.

1. $h$ is computable in $Q_r$.
2. For some polynomially bounded nonnegative integer $p(n)$ computable in polynomial time from $1^n$, the function
   $r^{p(|x|)}[y=h(x)]$ belongs to $\mathsf{GapP}$.
3. A circuit as above can implement the exclusive-or query for $h$ with a success branch equal to a length-dependent scalar $r^{-d(n)}$ times the query operator, with clean work registers and polynomially bounded nonnegative integer $d(n)$ computable from $1^n$ in polynomial time.

Here a gap is a sum over polynomial-length binary words of polynomial-time weights in $\{-1,0,1\}$. Polynomial-bit integer weights use extra tags below their absolute value. Sums over polynomial-length strings and products of polynomially many uniform gaps are gaps by guessing the indices and multiplying signs. Define $Q_1$ by condition 2 alone. On languages this is $\mathsf{SPP}$.

**From probabilities to gaps.** Let $H$ be the number of Fourier gates, including inverses. Multiply the probability of success with output $y$ by $r^H$. This gives a sum over pairs of paths ending at the same measured basis state, including agreement on any unobserved work registers when summing squared amplitudes. Each term is a power of $\zeta_r$, with the exponent on the second path subtracted. All paths use canonical encodings.

Reduce each power modulo the cyclotomic polynomial $\Phi_r$, using the remainder of degree below $\deg\Phi_r$. Each coefficient of the sum is a gap. The required probability is rational by exactness and the success convention. Since the first $\deg\Phi_r$ powers form a rational basis, the scaled probability equals the integer constant coefficient. Consequently the gap $g(x,y)$ so obtained vanishes for a wrong answer and otherwise is one of $1,r,\ldots,r^H$.

Put $W=\{1,r,\ldots,r^H\}$ and use the polynomial

$$
 P_W(X)=\prod_{w\in W} w-\prod_{w\in W}(w-X).
$$

It vanishes at zero and equals $r^{H(H+1)/2}$ throughout $W$. Its coefficients have polynomial bit length by the bound $\prod_{w\in W}(1+w)$ and can be formed by polynomial multiplication. Thus $P_W(g)$ proves condition 2. This normalization also occurs in [the two classical tests](../IsomorphismAndExactPostselection/Classes.md).

**From gaps to coherent queries.** Represent the gap in condition 2 by signed words. Encode $y$ and the word in radix digits, discarding invalid encodings. Adjoin a digit for phase choices. For a positive word allow only choice zero, and for a negative word allow choices $1,\ldots,r-1$. Give choice $j$ phase $\zeta_r^j$. The latter phases sum to $-1$. These phases are exact, for example by controlled translation by $-j$ on $F_r|1\rangle$ followed by undoing the Fourier preparation.

Prepare the uniform superposition over all $L$ guessing digits including the phase choice, padding so $L\ge p(n)$ and requiring each added digit to be zero on valid paths. Compute a validity flag, apply the phases, exclusive-or the trial answer into the target and uncompute temporary work, retaining the flag. For invalid answer encodings use any fixed reversible convention. Project onto validity and onto the uniform state of the guessing digits by inverse Fourier gates and the zero outcome. On this branch each valid term has the common factor $r^{-L}$. Summing first at each trial answer gives precisely

$$
 |x,z\rangle\longmapsto r^{p(n)-L}|x,z\oplus h(x)\rangle.
$$

This identity holds on entangled inputs by linearity. A clean query on target zero proves condition 1, completing the equivalence.

## 2. Separate and joint use

**Theorem 2.** For fixed $a,b\ge2$,

$$
 Q_a\cap Q_b=Q_{\gcd(a,b)}.
$$

Allowing both transforms in a single circuit, with success probability $a^{-j(x)}b^{-k(x)}$, gives $Q_{ab}$. Each $Q_r$ depends only on the set of primes dividing $r$.

Indeed increase the two exponents in condition 2 to a common polynomial bound $m$ by integer multiplication. Bézout coefficients of $a^m,b^m$ give scale $\gcd(a,b)^m$ and have polynomial bit length. The reverse inclusion follows by multiplication. More generally, if every prime dividing $a$ divides $b$, then $a^m$ divides $b^{cm}$ for some fixed $c$, so $Q_a\subseteq Q_b$.

For a joint circuit the scaled probability uses $M=a^{H_a}b^{H_b}$ and roots of unity of order dividing $\operatorname{lcm}(a,b)$. The constant coefficient argument again gives an integer, equal on the true answer to a positive divisor of $M$. The list of all divisors has polynomial size because its primes come from a fixed finite set and their exponents are polynomially bounded. Apply $P_W$ with this list and multiply up to a power of $ab$. Conversely, in the gap construction at scale $(ab)^p$, one digit of uniform guessing can use an $a$-digit and a $b$-digit together. For the sign use the phase choices at radix $a$ with the other digit fixed at zero on valid words. This gives a joint circuit with the required success probability.

The arguments above relativize. In particular a language is low for $Q_r$ precisely when it belongs to $Q_r$. For $r\ge2$, replace each oracle call by the clean construction of Theorem 1. Keep the projection registers separate for each call and require all successes at the end. The accumulated scalar is independent of the branches and the success probability retains its prescribed form. Conversely one query suffices to read an oracle. For $r=1$ the gap proof guesses a consistent oracle transcript and multiplies by the gap selectors for all replies, leaving only the true transcript. Thus simultaneous lowness for the two coprime radices is equivalent to membership in $\mathsf{SPP}$.

## 3. Sharpness relative to one oracle

There is a recursive oracle $O$ for which

$$
 Q_a^O\subseteq Q_b^O
 \quad\Longleftrightarrow\quad
 \text{every prime dividing }a\text{ divides }b
 \qquad(a,b\ge1).
$$

Give each prime $p$ disjoint tagged tables of $2^n$ bits for unary inputs $1^n$, $n\ge1$, with binary addresses of $n$ bits after a self-delimiting tag. Put $c_p=2\lceil\log_2 p\rceil$ and $t=p^{\lfloor n/c_p\rfloor}$. Allow weight zero or $t$. The language $L_p$ accepts the latter case and rejects nonunary strings and the empty string. The weight is a count, so if $p\mid a$ multiplication by $a^n/t$ gives the required gap at scale $a^n$.

For $p\nmid b$, enumerate candidates for a gap $b^{m(n)}[x\in L_p]$ with polynomial clocks and length exponents. By increasing the exponent and multiplying the gap one can restrict to explicit polynomial upper bounds for $m$. Fix a fresh sufficiently large $n$ with candidate path time $d<t$ and $2t-1\le 2^n$. Holding all other answers fixed, the gap modulo $p$ is a multilinear polynomial of degree at most $d$ in the current table. Expand each word's query tree in products of literals and reduce repeated variables. A candidate correct on the empty table has zero constant term.

Restrict to $2t-1$ positions, setting other bits to zero. Sum the polynomial over all choices of $t$ marked positions. Every monomial of degree $1\le j<t$ occurs

$$
 \binom{2t-1-j}{t-j}
$$

times, divisible by $p$, whereas $\binom{2t-1}{t}$ is prime to $p$. Indeed adding $t-j$ to $t-1$ entails a base-$p$ carry, and adding $t$ to $t-1$ entails none. The carry criterion follows by counting multiples of $p^i$ in factorials. Thus the sum is zero, inconsistent with a constant value $b^{m(n)}$ on the slice. This extends the [two-prime slice argument](../IsomorphismAndExactPostselection/Classes.md).

Interleave all requirements on $p,b$ and the clocked candidates. Choose each new table beyond all previously frozen lengths, answer other unsettled queries by zero, and freeze through at least the current clock and all current table addresses. A defeating choice is found by finite enumeration. Increasing the frozen length strictly gives a recursive oracle. When the two prime sets are incomparable, the tagged union of the two languages for primes in opposite differences belongs to $Q_{ab}^O$ and to neither individual class, by restricting the tag. This separates joint use from even the union in that world.

## 4. Isomorphism queries and hardness

Write $G$ for graph isomorphism and $T,S$ for ordinary and special-linear isomorphism of dense three-tensors over varying explicitly given finite fields. Use a binary prime and dense irreducible polynomial, charging dimensions and array entries explicitly. Use canonical total answers on malformed inputs. Let $A$ be any one of these or their tagged combination, optionally returning the actual number of isomorphisms and its sorted prime factorization, with a distinguished zero report. Self-comparisons give the factored orders of the corresponding stabilizers.

The [signed report theorem, Section 2](../TripleCounts/Orders.md) gives the unit gap for each true count and zero for every other report. Sorted factorizations use a unique checked encoding, and summing over the relevant reports gives the decision selectors. For tensors this invokes the earlier signed source and positive prime-record arguments specified there. The graph case uses permutation subgroups. Thus these fixed functions have clean implementations for every radix and can be erased from all the classes of Sections 1 and 2, even in the presence of an additional common oracle. The isomorphism functions themselves are unchanged in that relativization. In particular the separation in Section 3 survives these queries.

Here are two different hardness consequences for total languages. Write $\mathsf{CH}$ for the counting hierarchy generated from $\mathsf P$ by iterating $\mathsf{PP}$ with oracle access.

* For coprime $a,b\ge2$, every $\mathsf{PP}$ language admits separate exact tests in $Q_a^A$ and $Q_b^A$ if and only if $\mathsf{CH}=\mathsf{SPP}$. Indeed the two-test class is $\mathsf{SPP}$. If it contains $\mathsf{PP}$ then equality follows by testing the sign of a unit gap. Since gap computations with an $\mathsf{SPP}$ oracle can eliminate the queries by transcript products, $\mathsf{PP}^{\mathsf{SPP}}=\mathsf{PP}$, collapsing all further levels. With $\mathsf{NP}$ in place of $\mathsf{PP}$ the exact condition is $\mathsf{SpanP}\subseteq\mathsf{GapP}$ by [Ivanashev](https://arxiv.org/abs/2507.04110). In fact distinct outputs can be counted by summing the $\mathsf{NP}$ predicate of output occurrence, and conversely every $\mathsf{NP}$ bit counts distinct outputs by printing one fixed string on all accepting paths.
* For ordinary bounded-error quantum access, $\mathsf{PP}\subseteq\mathsf{BQP}^A$ if and only if $\mathsf{CH}=\mathsf{BQP}^A$. To see the upper bound, the [Fortnow–Rogers gap simulation](https://arxiv.org/abs/cs/9811023) works with a reversible classical oracle, and its oracle gaps are ordinary gaps here by the same transcript products. Thus $\mathsf{BQP}^A\subseteq\mathsf{AWPP}$, which is low for $\mathsf{PP}$ by the same reference. Under the inclusion in question we obtain $\mathsf{PP}=\mathsf{BQP}^A$ and again all further levels collapse. Equivalently every ordinary postselected bounded-error quantum language could then be decided with bounded error and $A$ alone, by [Aaronson's theorem](https://arxiv.org/abs/quant-ph/0412187).

Neither implication asserts that any of these hardness hypotheses holds. The clean exact constructions may have exponentially small success probability.

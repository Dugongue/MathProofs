# Local prime tests and a quotient of the signed flag count

## 1. The result

Use [the dense finite-field tensor model](https://hexagonmath.org/pdf/2612.09926v1), with arbitrary explicit fields, duals, repeated spaces and simultaneous equations on products of determinants. Let $k$ have characteristic $p$, let $n$ be total dimension, $N$ the ambient order, $H$ the homogeneous stabilizer of the source, $h=|H|$ and $X$ the comparison set. Put $L=\operatorname{bitlength}(N)$, and take $B$ any fixed polynomial in the input size, enlarged to be at least $n+2$. For a prime $q$ write $a_q=\nu_q(h)$, $u_q=h/q^{a_q}$.

**Theorem 1.** Ordinary and special-linear tensor isomorphism have $\mathsf{EP}$ acceptance if, on positive inputs,
$$
                 q^{a_q}\le B\qquad(q\text{ odd},\ q\ne p).
$$
The Sylow subgroups at **two and the field characteristic** may both be arbitrarily large. There is no bound on the number of other primes, on the numbers of Sylow subgroups or on the number of possible orders. Neither the order nor generators are supplied.

**Extension.** At any odd $q\ne p$ with $q^{a_q}>B$, it suffices instead that the Sylow $q$-subgroups are abelian and their **number** is recoverable from the input, $q,a_q$ and $v_q=[N_H(P):P]$ for a Sylow $P$. The same polynomial-time rule must work at all such primes, with unique auxiliary transcripts allowed as below. In particular the large subgroups can all be normal abelian. The rule may give arbitrary bounded answers outside the promise.

These are uniform family results when the hypotheses are assured by the family, and otherwise promise bounds. The extension includes simultaneous spinor equations in odd characteristic by [the spinor section calculation](../SelfInjectiveAlgebrasAndSpinorComparison/circuits.md). Exact witness counts use fixed clocks, unique padding and the [verified field and integer arithmetic](../TensorIsomorphismSPPAudit/fields.md). An auxiliary transcript is a polynomial-length uniquely verifiable encoding of all required choices, including negative outcomes. For instance a complete sorted integer factorization can be checked by multiplication and primality.

We first leave the entire two-part in an unsigned count. Next we reconstruct the resulting exponent locally at each odd prime. At a small prime power a binomial count suffices, with no list of possible orders. Section 4 removes the defining prime power from the signed counts at other primes by taking orbits of flags and then orbits of their decorations. Finally we give an exact integer correction. Residue information alone would not establish EP.

## 2. Leaving the two-part in the unsigned count

We use the [scaled count and scale-removal lemma](../PowerCountsAndWitnessSeparation/structure.md) and [highest occupied row formula (4)](../PowerCountsAndWitnessSeparation/counting.md). Write $\Pi$ for the primes of $N$ together with two, $t=|\Pi|$, and $s=L+1\ge t$. A trivial ambient group is direct. For each odd prime of $\Pi$ use a coded subgroup of order $q^{j_q}$ and the two independent decorations of the scaled count. They count $|X|/q^{j_q}$ and $|N_H(P)|/q^{j_q}$ respectively for a coded $P$. Every Sylow subgroup occurs once. Pad the list to $s$ factors with trivial subgroups having one element of $X$ and one element of $H$ as decorations. Use score
$$
                 i=1+\sum_{q\ {\rm odd}} j_q.
$$
On positives the highest score is $1+\sum_{q\ {\rm odd}} a_q$. At the top, summing both decorations over the conjugate subgroups contributes $u_q^2$ per odd prime. Write $d=\prod_{q\ {\rm odd}} q^{j_q}$. The total at the top before a final tag is $h^{2s}/d^2$. At every row add a tag of range $D/d^{2(s-1)}$ for $D=N^{2s}$. This is integral since $d\mid N$. At the top the result is $D\,2^{2s a_2}$. On a negative instance no row can pass. There is always a trivial factor.

Use the same list $D\,2^{2s j}$, $0\le j\le L$, at each of the $s$ rows. The cited highest-row formula, with common denominator $D_0$ the product of this list and growth factor $2^z$ for a sufficiently large known polynomial $z$, gives a genuine unsigned count
$$
             f=Q\,2^{e(h)},\qquad
 Q=D_0^sD,\qquad e(h)=z\left(1+\sum_{q\ {\rm odd}}a_q\right)+2s a_2.                 \tag{1}
$$
This holds on positives and the count is zero otherwise. No evaluation of $a_2$ has taken place.

A supported signed count of $2^{e(h)+c}$ for any known nonnegative polynomial $c$ will suffice. Scale $f$ by $2^c$, writing the result as $f_0$. Let $a-b$ be that gap with both counts absent on negatives. Take $K$ the product of all possible listed positive values $Q2^{j+c}$ in a polynomial range containing the exponent in (1). An integral polynomial $R$ with $f_0R(f_0)=K$ on positives is obtained by subtracting $\prod_j(Q2^{j+c}-Y)$ from $K$ and shifting down one degree in $Y$. Choose $2^T=CQ+r$ with $0\le r<Q$, and $C$ larger than the entire positive witness domain of $R(f_0)b$. Such a polynomial $T$ exists independently of the remainder. Then
$$
             r a+(K-r)b+ f_0\big(C-R(f_0)b\big)
$$
is unsigned, by complementing the positive witnesses inside the interval of length $C$ and adding the negative ones. It is zero on negatives and $2^{T+c+e(h)}$ on positives.

## 3. Signed inputs and local objectives

We use the [signed flag identity and normalizer labels](../TensorIsomorphismSPPAudit/proof.md). The following are uniform gaps, meaning differences of two polynomially verified witness counts.
$$
            A_{q,j}=[j=a_q]u_q.                                    \tag{2}
$$
For every $q=p$ or $q>n$, there are also signed summands for each coded $q$-subgroup $P$ and each label $v$ prime to $q$ with value
$$
              [P\text{ Sylow}]\,[v=v_q]\,v^t.                     \tag{3}
$$
The defining-prime construction uses the graded quotient and applies also for small $p$. Use $v\mid N$. We can restrict to the labels in (3) without deciding if an individual subgroup is Sylow. In particular the signed sum of (3) over $P$ of order $q^j$ is
$$
       R_q(j,v)=[j=a_q][v=v_q]\,s_q v^t,\qquad
       s_q=[H:N_H(P_{\rm Syl})]\equiv1\pmod q .                   \tag{4}
$$
Thus $s_q v_q=u_q$.

For the extension we also use (3) at an odd nondefining $q\le n$ when $q^j>B$. Here is the justification. Use the commutative reduced codes for $P$ closed under intersecting its span algebra $A$ with $H$ and taking the $q$-part. They contain every abelian Sylow subgroup. Put $D=H\cap A^\times$ and $J=N_H(P)$. Then $D$ is abelian normal in $J$, with $D_q=P$. For each inner prime $r\le n$ or $r=p$ use the conjugation representation of $J/D$ on $\operatorname{End}_A(V)$ and the translate membership test of [the normalizer calculation](../TensorIsomorphismSPPAudit/subgroups.md). Formula (2) in that group gives the $r$-free part on its correct valuation row. Shift the valuation up by $\nu_r(|D|/|P|)$ and multiply by the $r$-free part of $|D|/|P|$. This includes $r=q$. For an inner $r>n$, $r\ne p$, necessarily $r\ne q$. The inner subgroups centralize $A$ by the action on at most $n$ geometric idempotents. The joint algebras $A[U]$ of the same calculation permit division of the explicit orbit multiplicity by $|P|$, since the intersection contains both $U$ and $P$ of coprime orders. These are exactly the valuation counts for $J/P$. Multiply across primes as in the signed order selector, retaining only $q\nmid v$. The normalizer property gives (3). If $q^{a_q}\le B$ there are no subgroups in the indicated range, and otherwise the abelian promise ensures (4).

For each odd $q\in\Pi$ we will obtain gaps giving **all odd valuation bits** $[a_r=j]\pmod q$ for each odd $r\in\Pi$ and each candidate exponent. We require a little more than this congruence. Their actual integer values must be evaluable in polynomial time from the true order and the normalizer labels used. This allows the exact correction in Section 6.

## 4. Dividing out a defining-characteristic subgroup

**Lemma 2.** Suppose $r\ne p$ and either $r^{a_r}\le B$ or the Sylow $r$-subgroups are abelian. Given any coded $p$-subgroup $P\le H$, one can realize by a signed count
$$
                       [j=a_r]\,\frac{h}{|P|\,r^j}.               \tag{5}
$$
The result is zero on the wrong rows. The verifier performs no division of an unknown count.

We give details on canonicalization. Use the intrinsic flags of $P$ on the named spaces and fixed echelon splittings. Every element of $P$ acts unitriangularly, also on linear maps under conjugation or left multiplication, using the induced filtration with reversed dual levels. Refine to one-dimensional prime-field levels. A prefix of coordinates transforms independently of the later coordinates. Once a given prefix is fixed, its next digit transforms by translations. A nontrivial translation action is transitive on the $p$ digits. Its kernel and a lift of every translation are available by the digit calculation of [the unitriangular lemma](../TensorIsomorphismSPPAudit/defining.md), using generator images, elementary clearing and binary powers. All residual subgroups can be kept in the same unitriangular coordinates by sifting. In particular each generator list can be compressed to polynomial length after a subgroup or stabilizer operation.

### Two orbit calculations

For a **subspace**, represent it by the reduced basis at its successive pivot positions in these triangular coordinates. One can equivalently expand its wedge line, but the following argument requires only the polynomial-size matrix. Order the coordinates by increasing triangular level, with later coordinates depending on earlier ones. Process the subspace projected to each successive prefix. Its pivot pattern is invariant. If the new coordinate is a pivot there is just one extension of that projected subspace, the product with the full new coordinate. Otherwise the extension is a linear functional on the preceding projected subspace. The group preserving that preceding subspace acts on the functional by the dual of its triangular restriction plus a translation. The restriction is triangular in the basis adapted to the pivot filtration. On dual coordinates use the reverse order. Fix one digit at a time by translating to zero if possible, taking the kernel and updating the subspace by the chosen lift. This obtains a canonical subspace and the entire residual stabilizer, since each step retains precisely the elements realizing the chosen prefix. For a $k$-subspace one can work with its underlying prime-field subspace.

For a **set of at most $B$ vectors**, we need the analogous result even if the residual group permutes them. Use the same prefix order. At a node all vectors in the current set share the preceding prefix, and the acting group fixes that prefix. If no digit translation is available, process the nonempty digit classes in order, each time using the group left after canonicalizing earlier classes. Apply each chosen transporter also to the later classes. If translations are available, first minimize lexicographically the cyclically shifted tuple of class sizes. If $p>B$, compare only shifts bringing a nonempty class to the last position, together with the convention of minimizing the full tuple of sizes. More precisely, a minimum starts with as many zeros as possible and therefore its last position is nonempty. The sparse tuple comparisons cost polynomial time. A nonconstant tuple has just one minimizing shift because $p$ is prime. Use any lift and continue with the translation kernel as above.

For a constant nonzero tuple all $p$ shifts tie, and necessarily $p\le B$. Try one lift per shift, recursively canonicalizing the $p$ equal-size classes in order under the kernel and its successive stabilizers. Take the least resulting ordered list of classes. Keep the stabilizer from one winning branch together with the quotients of its transporter and the other winning transporters, acting at the resulting set. This generates the full stabilizer since the shifts partition the group into cosets of the kernel. Induction proves that the chosen result depends only on the orbit and that the stabilizer and one transporter are returned. At a tied node of size $m$ there are $p^2$ calls of size $m/p$. At an untied node the child sizes sum to $m$. Thus the sum of squared sizes at each depth is bounded by the initial squared size. There are polynomially many levels and the per-node costs are polynomial. The empty set is immediate.

An ordered list of such objects can now be processed consecutively, retaining the stabilizer of all previously fixed objects. We will use both the representative and its stabilizer. Only the canonical object, with deterministic or uniquely checked auxiliary data, is counted.

### First the flag, then the coset

For the signed normal-chain identity use the following conjugation-invariant family of $r$-subgroups of $H$.

* Include all groups of order at most $B$, each given by its sorted list of elements. Check closure, inverses, order and membership directly.
* Above this size include the closed abelian groups represented by $A=k[K]$ with $K=(H\cap A^\times)_r$, using the subscript for the primary subgroup. Use the commutative reduced section tests, which work at every nondefining prime.

If the full Sylow order is at most $B$, this is the entire poset. Otherwise the abelian promise applies, all Sylow subgroups are included, and the restricted version of [the normal-chain identity](../TensorIsomorphismSPPAudit/proof.md) applies. In the latter case every flag is abelian inside its largest member. Inclusions between closed codes are algebra inclusions, and containment of a small group in a large code is tested on its elements in the algebra since they already lie in $H$ and have $r$-power order. Normality in the last member is automatic for an abelian last member. Otherwise all groups are small and the test is direct.

Take flags $\mathcal F=(K=K_0<\cdots<K_b)$ with $|K|=r^j$ and every term normal in the largest. Put $J=\bigcap_i N_H(K_i)$. The signed flag sum uses weight $(-1)^b[J:K]$. Use the two orbit calculations to retain exactly one flag per $P$-conjugacy orbit and obtain its stabilizer $P_0=P\cap J$. Normalizing a closed subgroup is equivalent within $H$ to normalizing its span. Thus these operations on lists and algebra subspaces give the true action. We need weight
$$
                          (-1)^b\,\frac{|J|}{|K|\,|P_0|}.         \tag{6}
$$
Indeed the orbit size is $|P|/|P_0|$. Summing (6) over representatives gives precisely the old signed sum divided by $|P|$.

For small $K$ represent a coset by the sorted set $gK$ with $g\in J$. Check this using the first element and the flags. Keep the canonical sets under left multiplication by $P_0$. This action is free, because a stabilizing element is conjugate into the $r$-group $K$. This gives the required magnitude in (6).

For large $K$ put $A=k[K]$, $D=H\cap A^\times$. All flag algebras lie in the commutative final algebra, so $D\le J$. Moreover $D$ has order prime to $p$. As in [the algebra coset test](../TensorIsomorphismSPPAudit/subgroups.md), use the subspace $gA$ meeting $H$ in invertible elements and require its invertible reference to normalize the flag algebras. In detail choose the first basis vector nonzero on each primitive field component and sum these vectors after multiplying each on the right by its component idempotent. For an actual translate the result is invertible. Verify the translate equality and use the section test for feasibility. The normalizer conditions are constant over invertible representatives. This represents precisely the cosets $gD$ in $J$. Canonicalize the subspaces under left multiplication by $P_0$. Again the action is free, now because $D$ has order prime to $p$. Multiply by the explicit tag $|D|/|K|$. This proves (6) in both cases and completes Lemma 2.

## 5. Constructing the odd valuation tests

Work at an odd prime $q\in\Pi$. All local constructions are uniform given the verified prime list. A test with values zero and one modulo $q$ can be made correct modulo $q^c$ for any polynomial $c$ by iterating $x\mapsto 3x^2-2x^3$ for $\lceil\log_2 c\rceil$ rounds. The errors at both endpoints square in divisibility at every round. Even with separate copies of every factor, $3^{\lceil\log_2 c\rceil}$ is polynomial. Use this amplification **after** the following tests.

### The defining prime, with no size restriction

Suppose $q=p$ is odd. Sum $R_p(i,v)$ times the least nonnegative inverse of $v^t$ modulo $p$ over $v$. This is $[i=a_p]$ modulo $p$. For each odd $r\ne p$ multiply the summand (3) at $P,v$ by the signed expression (5) at that very $P$, and by the least nonnegative residue of
$$
                              r^j v^{-(t+1)}\pmod p .
$$
Sum over $P,v$. The surviving integer before the residue multiplier is
$$
        [j=a_r]\,s_p v_p^t\,\frac{h}{p^{a_p}r^j}
                    =[j=a_r]\,s_p^2 v_p^{t+1}/r^j .
$$
The equality on a wrong row means zero. This gives the required bit modulo $p$, since $s_p\equiv1$. The full integer is known from $h,v_p$, including the chosen residue multiplier. Crucially the two signs of the normalizer test may both occur on a wrong subgroup. We multiply independent sums at that subgroup, so its entire contribution cancels exactly.

### Other primes at most $B$

Suppose $q\ne p$ and $q\le B$. For every candidate $i$ the gap $A_{q,i}^{q-1}$ equals the bit $[i=a_q]$ modulo $q$ and is exactly zero at a wrong index. Where $q^i\le B$ use this gate times
$$
                          \binom{A_{r,j}}{q^i}^{q-1}              \tag{7}
$$
for $r\ne q$. On the correct row $i=a_q$, the upper argument is either zero or has valuation exactly $i$. The coefficient of $T^{q^i}$ in $(1+T)^{q^i w}$ modulo $q$ is $w\bmod q$. This proves the bit claim. For a gap $a-b$, realize the binomial by taking increasing tuples of accepted $a$ words and weakly increasing tuples of accepted $b$ words with combined length $q^i$, using the sign of the negative-binomial expansion of $(1+T)^{-b}$. This is polynomial cost and uses only (2). It is the single-digit operation of [the interpolation lemma](../StabilizerOrdersSparseTensorsAndForms/counting.md), applied without a global order list.

For $q^i>B$ use (4), which is available at those rows under the extension. For the original theorem these rows simply give zero. For each $(i,v)$ the proposed order is $q^i v$ times the prescribed number of Sylow subgroups. Multiply (4) by the inverse of $v^t$ modulo $q$ in its standard range and by the requested valuation bit of the proposed order. Sum over these labels and add the small-power terms. This handles every case for $r\ne q$. Use the original gate for $r=q$.

### Other primes above $B$

Use exactly the last label procedure for all $i$, including for $r=q$. At $i=0$ the prescribed number is always one and the order is just $v$. This case is needed even under Theorem 1 since a large ambient prime may not divide the stabilizer order. At no stage is a signed sum raised to an exponentially large exponent.

## 6. Returning to the integers

To fix the exact multiplicity used in this step, guess $d\mid N$ by its prime exponents. Multiply $q^{\nu_q(d)}A_{q,\nu_q(d)}$ over all $q\in\Pi$. This gives $[d=h]h^t$. In this product the bit at two uses the ordinary signed flag identity (2), with no size restriction. For each odd prime for which Section 5 uses a normalizer label at this guessed exponent, include the label $v_q$ and the additional factor $R_q(\nu_q(d),v_q)$. This includes the defining prime when odd. Require each proposed $v_q$ to divide $d/q^{\nu_q(d)}$ and be prime to $q$.

The product $S(\lambda)$ has exactly one nonzero label $\lambda_*$ on promised positive inputs. Its value there is the explicitly evaluable integer
$$
                  m(\lambda_*)=h^t\prod_{q\ {\rm labelled}} s_q v_q^t,
         \qquad s_q=u_q/v_q .
$$
Take $c=1+L(s+s^2)$ and $M=\prod_{q\in\Pi}q^c$. Thus $m(\lambda_*)\mid h^{t+t^2}\mid M$, since each $s_q v_q^t$ divides $h^t$ and the prime valuations of $h$ are at most $L$.

At each odd $q$, write $I_{r,j}$ for the tests of Section 5 amplified modulo $q^c$. We need the two-part of the order without reading its exponent locally. Form the gap
$$
       W_q=\left(\sum_i A_{q,i}\right)
          \prod_{\substack{r\in\Pi,\ r\ {\rm odd}\\r\ne q}}
             \left(\sum_j I_{r,j}\,[r^{-j}]_{q^c}\right).
$$
Brackets denote the standard residue. This is $2^{a_2}\pmod{q^c}$ by (2). Hence
$$
      B_q=2^{c+z} W_q^{2s}
          \prod_{r\in\Pi,\ r\ {\rm odd}}
                \left(\sum_j I_{r,j}2^{zj}\right)
                  \equiv 2^{c+e(h)}\pmod{q^c}.
$$
At two use $B_2=0$. Combine by standard Chinese remainder idempotents for $M$ to get one gap $B_*$, retaining its integer value without reduction. All powers on gaps have polynomial size and all arithmetic constants have polynomial bit length.

On any guessed label $\lambda$ we can evaluate a hypothetical integer $B_*(\lambda)$ by the displayed formulas. In particular (7) uses a binomial of polynomial lower index, and for the defining prime we use the surviving expression in Section 5. The normalizer sums at a label there have at most one surviving pair $(i,v)$. On the true label the integer evaluation is exact, including all residue representatives, not just a congruence. The same formulas with $d$ replacing $h$ give $m(\lambda)$. Set
$$
         C(\lambda)=\frac{2^{c+e(d)}-B_*(\lambda)}{m(\lambda)}
$$
when the hypothetical data are well formed and the ratio integral, and zero otherwise. At the true label the ratio is integral. The gap
$$
                    B_*+\sum_\lambda C(\lambda)S(\lambda)
$$
is therefore exactly $2^{c+e(h)}$ on positives. Only one guessed label is needed per summation branch. Multiplying by the [supported signed comparison test](../UniqueScoresAndIsomorphism/structure.md) leaves this value unchanged and removes paths of both signs on negatives regardless of their stabilizer. Section 2 proves the theorem. $\square$

## 7. Scope

The argument isolates a local sufficient condition. It suffices to give valuation tests modulo each odd prime with integer evaluations recoverable on a single signed label of controlled multiplicity as in Section 6. A test modulo two is unnecessary. One can also recover a missing valuation by a separate signed zero-one formula if its value at the true label is known. No information about the other primes is inferred simply from the existence of the signed decision bit.

For example in characteristic three the theorem allows the full three-part and two-part simultaneously. Even if every other Sylow subgroup is small, its number of conjugates can be enormous. The prime-by-prime calculation does not list those conjugates. Conversely a large nondefining odd Sylow subgroup with unknown normalizer index or nonabelian structure need not meet these hypotheses. The quotient in Section 4 uses the unitriangular action of the subgroup being divided out. Replacing it by an arbitrary cross-characteristic action is an additional problem. The proof gives no unrestricted EP assertion.

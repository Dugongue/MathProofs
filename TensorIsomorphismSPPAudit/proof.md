# Exact signed counting for tensor isomorphism

## Model and claim

An instance consists of a binary prime $p$, a dense monic irreducible polynomial over $\mathbb F_p$ of positive degree defining $k=\mathbb F_q$, named based $k$-spaces, and two systems of corresponding tensors. Every slot is a specified space or its dual. Store full arrays, list the slots and charge every named dimension in the input size. One may also impose equations
$$
 \theta(g)=\prod_i\det(g_i)^{e_i}=\delta,
$$
with binary integer exponents and $\delta\in k^\times$. Reject malformed input and any zero determinant target. For ordinary tensor comparison take no equations. For special-linear comparison prescribe each determinant to be one.

**Theorem.** There is one deterministic polynomial-time function $w(I,y)$ with values $-1,0,1$ and a polynomial witness length such that
$$
 \sum_y w(I,y)=[I\text{ admits a comparison}].
$$
In particular both decision problems are in $\mathrm{SPP}$ uniformly in the field, with no promise on the stabilizer. The equality is over the integers. This covers fixed-order comparison and, by the size analysis below, variable order in the stated dense encoding.

Let $V$ be the direct sum of the named spaces, $n=\dim_k V$ and $G$ the product of their general linear groups. Discard empty arrays and zero-dimensional spaces after interpreting determinants of empty matrices as one. Order-zero tensors are fixed scalars. The case $n=0$ is direct. Write $H\le G$ for the automorphisms of the source with all determinant targets replaced by one and $X$ for the comparisons. If $g\in X$, translation gives $X=gH$. Put $h=|H|$, whether or not $X$ is empty.

Take $L$ to be the bit length of $|G|$, obtained from
$$
 |\mathrm{GL}_m(q)|=q^{m(m-1)/2}\prod_{j=1}^m(q^j-1).
$$
Let $\Pi$ consist of the distinct prime divisors of $|G|$ together with 2, and $t=|\Pi|$. Obtain this list once by the uniquely verified factorization rule in the [field proof](fields.md). Thus $1\le t\le L+1$. All guessed numbers and lists use canonical lengths and zero padding. Allow signs to multiply on independent witnesses, sum over labels by guessing a label, and implement a known integer multiplier by its sign and a binary tag smaller than its absolute value. Every zero-valued branch can be discarded. These are the ordinary GapP sum and product constructions. A deterministic calculation using auxiliary data with exactly one verified transcript per call retains its original multiplicity.

The argument first constructs a count concentrated at a single valuation for each prime. For large primes we refine that count by one additional integer. The refinement gives a way to predict the residue of the count, even for an exponentially large prime. A final correction removes all multiplicities.

## 1. Cancellation using only normal chains

Fix a prime $a$ and a finite group $D$. Consider strict flags of $a$-subgroups
$$
 \mathcal F=(K=K_0<K_1<\cdots<K_b)
$$
in which every term is normal in the largest term, including the singleton flag. Allow $K=1$. Write $J_{\mathcal F}=\bigcap_i N_D(K_i)$. In particular $K_b\le J_{\mathcal F}$. For each fixed $K$ we have
$$
 \sum_{\mathcal F\text{ starting at }K}(-1)^b[J_{\mathcal F}:K]
 =
 [K\text{ Sylow in }D]\,[N_D(K):K].                         \tag{1}
$$

**Proof.** Under conjugation by $N_D(K)$ each orbit of flags has total unsigned weight $[N_D(K):K]$ by orbit-stabilizer. The following is the matching of [Steinberg, Proposition 3.1](https://arxiv.org/pdf/2303.07882#page=4) with the initial term held fixed. If $K_b$ is not Sylow in $J_{\mathcal F}$, append a Sylow subgroup of $J_{\mathcal F}$ containing $K_b$. It normalizes every earlier term. Its choice is unique up to conjugation in $J_{\mathcal F}$. In the new flag it is Sylow in the new joint normalizer.

Conversely, if $b>0$ and $K_b$ is Sylow in $J_{\mathcal F}$, delete it. In the joint normalizer of the prefix, $K_b$ is still Sylow. Otherwise a larger $a$-group there containing $K_b$ has a normalizer of $K_b$ strictly larger than $K_b$, contradicting the hypothesis. Here we used the normalizer property of a finite $a$-group, which follows by induction on passing to its center quotient when the center is contained in the proper subgroup, and by adjoining the center otherwise. Thus deletion inverts the append operation on orbits. The only unpaired possibility is $b=0$ with $K$ Sylow in its own normalizer. By the same normalizer property this is equivalent to $K$ Sylow in $D$. This proves (1).

We also need (1) when all Sylow $a$-subgroups are abelian and we retain a conjugation-invariant family containing **all Sylow subgroups** but possibly omitting other terms. Use only flags in the family. A Sylow subgroup of $D$ containing $K_b$ then centralizes all terms. Consequently the Sylow subgroups of $J_{\mathcal F}$ are Sylow in $D$, and the matching never needs to append an omitted term. This proves the restricted form as well. No matching has to be found by the verifier.

The earlier proof using unrestricted flags is justified by [Symonds' orbit-space theorem](https://ems.press/content/serial-article-files/42802). This version needs only the matching. The [referee notes](audit-algebra.md) discuss the relation between the two versions.

## 2. The quantities that can be counted

Sum (1) over initial subgroups of order $a^j$. For $d=|D|$ all Sylow subgroups are conjugate, so the total is
$$
 A_{a,j}(D)=
 \begin{cases}
 d/a^j & j=\nu_a(d),\\
 0 & \text{otherwise}.
 \end{cases}                                                   \tag{2}
$$
Here $\nu_a$ denotes prime valuation. Include an independent right $K$-orbit in $X$ when $D=H$. On a positive instance we obtain
$$
 B_{a,j}(X)=[j=\nu_a(h)]\,(h/a^j)^2 .                           \tag{3}
$$
Every term vanishes on a negative instance. Indeed the extra factor is $|X|/|K|$ independently of every continuation in (1).

We list the operations behind these formulas. The [subgroup proof](subgroups.md) supplies their constructions. None uses division on a signed count.

* For the defining prime or a prime of polynomial size the witness gives the unique code of each subgroup using a unitriangular or monomial overgroup with cyclic digits. Sifting checks order, containment and normalization. Require the largest term to normalize all terms. Count one canonical representative in each right $K$-orbit on $J_{\mathcal F}$ and, for (3), independently on $X$. This uses only element tests for $D$ and the comparison set.
* For $a>n$ away from the defining prime, every $a$-subgroup is abelian. Use only subgroups $K$ given by an algebra $C=k[K]$ with $K$ the $a$-part of $D\cap C^\times$. All Sylow subgroups occur. Nested algebras give nested subgroups and conversely. A subspace $gC$ records a full orbit under $D\cap C^\times$. This group centralizes all the flag algebras since they lie in a common commutative algebra. The change from its orbit count to the desired $K$-orbit count therefore costs the explicit multiplier $|D\cap C^\times|/|K|$ per decoration. This uses the [field proof](fields.md) to test translates, compute the intersection order and check character equality in the span condition.
* The same construction applies to the graded image in the [defining-characteristic proof](defining.md) because that proof supplies those same section tests. For the other normalizer quotient needed below, (2) is implemented by two different representations depending on the inner prime, as specified in Section 3.

Given (2) for every $a\in\Pi$ and $d\mid|G|$, a guessed divisor $v$ has a signed selector
$$
 \prod_{a\in\Pi} a^{\nu_a(v)} A_{a,\nu_a(v)}(D)=[v=d]\,v^t.     \tag{4}
$$
Every valuation must match. On a match every factor equals $d$. Only the one-decoration count (2) is needed in (4).

## 3. A large-prime label that predicts its own unit residue

Put $b_0=\max(n,2)$ and $\Lambda=\{\ell\in\Pi : \ell>b_0\}$. For $a\in\Pi$ let $r_a=\nu_a(h)$ and $u_a=h/a^{r_a}$. For $\ell\in\Lambda$ and any Sylow $\ell$-subgroup $P$ of $H$ set
$$
 v_\ell^*=[N_H(P):P],\qquad s_\ell=[H:N_H(P)].
$$
These numbers are independent of the choice of $P$. Sylow's congruence gives
$$
 u_\ell=s_\ell v_\ell^*,\qquad s_\ell\equiv1\pmod\ell,\qquad
 \ell\nmid v_\ell^*.                                         \tag{5}
$$

For a coded $\ell$-subgroup $P$ and a guessed divisor $v$ of $|G|$ prime to $\ell$, we require
$$
 [P\text{ Sylow in }H]\,[v=v_\ell^*]\,v^t .                    \tag{6}
$$

**Cross characteristic.** Use the [normalizer construction](subgroups.md) with a single outer term $P$. Put $N=N_H(P)$, $A=k[P]$, $D=H\cap A^\times$. The order of $D$ is known from the field section, and $P\le D\trianglelefteq N$. For each inner prime $a$ the construction realizes (2) for the integer $|N/P|$.

* For $a=p$ or $a\le n$, conjugation on $\operatorname{End}_A(V)$ realizes $N/D$. An intertwiner calculation followed by a test on a translate of $A^\times$ verifies membership. This is sufficient for small or defining primes. Shift the requested valuation down by $\nu_a(|D|)$ and multiply by $|D|_{a'}/|P|$, where the subscript denotes the prime-free part. Here $a\ne\ell$. Return zero at a negative shifted valuation.
* For $a>n$ and $a\ne p$, every $a$-subgroup $U$ of $N$ centralizes $A$ because it acts on at most $n$ geometric primitive idempotents. Run (2) in $N$ using joint algebras $A[U]$. In one term with initial group $U$, the known intersection with $A[U]^\times$ contains both $U$ and $P$. If $a\ne\ell$, these commute and have coprime orders. Divide the **explicit orbit multiplicity** for $U$ by the additional factor $|P|$. This is integral and gives exactly the prime-free part for $N/P$. For $a=\ell$, increase the requested valuation by $\nu_\ell(|P|)$ and use the ordinary orbit multiplicity. The $\ell$-free parts of $|N|$ and $|N/P|$ coincide.

Apply (4) for $|N/P|$. The normalizer property makes $\ell\nmid|N/P|$ equivalent to $P$ being Sylow. This gives (6). Use the ordinary closed codes only. In particular $P=1$ already occurs if it is Sylow.

**Defining characteristic.** For $\ell=p$ use the filtration of $P$ by successive fixed spaces, with flag stabilizer $F$ and kernel $U$ of its action on graded pieces. Require $H\cap U=P$. A Sylow candidate necessarily passes. After this test $N_H(P)=H\cap F$, since the kernel is normal in $H\cap F$ and normalizing $P$ preserves its intrinsic flag. The image $Q$ on graded pieces is therefore $N_H(P)/P$. The [lifting proof](defining.md) supplies both the membership and the commutative algebra section tests for $Q$. Apply (4) to $Q$, again requiring $p\nmid v$. This proves (6) in all cases. The construction never invokes the main tensor theorem as a subroutine.

## 4. One count per prime

For $a\in\Pi$ use local labels and signed counts as follows.

* If $a\le b_0$ take label $j$ and count $F_a(j)=B_{a,j}(X)$.
* If $\ell\in\Lambda$ take label $(j,v)$. Sum (6) over coded $P$ of order $\ell^j$, including one independent $X/P$ decoration per candidate. Call the result $F_\ell(j,v)$.

Allow $0\le j\le\nu_a(|G|)$ and, for the large primes, positive $v\mid |G|$ prime to the relevant prime. On negative instances every count is zero. On positive instances each prime has exactly one label with nonzero signed sum. For small primes the label and value are $r_a$ and $u_a^2$. For a large prime they are $(r_\ell,v_\ell^*)$ and
$$
 s_\ell u_\ell (v_\ell^*)^t
 =u_\ell^2(v_\ell^*)^{t-1}
 \equiv(v_\ell^*)^{t+1}\pmod\ell .                            \tag{7}
$$
The first factor $s_\ell$ counts Sylow subgroups, the second counts right orbits in $X$, and the last comes from (4). The residue is a unit identifiable from $v$ alone. This avoids taking $\ell-1$ independent witnesses at a large prime.

A global label $\lambda$ gives one local label for every prime. Put $d=\prod_a a^{j_a}$ and $z_a=d/a^{j_a}$. Retain only labels with $v_\ell\mid z_\ell$ for every large prime. The true label $\lambda_*$ satisfies these conditions by (5). Define
$$
 S(\lambda)=\prod_a F_a(\lambda_a),\qquad
 m(\lambda)=\prod_a z_a^2 \prod_{\ell\in\Lambda} v_\ell^{t-1}
 =\left(d^2\prod_{\ell\in\Lambda}v_\ell\right)^{t-1}.
$$
This last equality uses $\prod_a z_a=d^{t-1}$. On positive inputs $S(\lambda)$ vanishes away from $\lambda_*$ and $S(\lambda_*)=m(\lambda_*)$. Its surviving value is known from the label. On negative inputs all sums vanish.

## 5. Correcting the exact integer

Set $E=1+(2+|\Lambda|)(t-1)$, $c=EL$ and $M=\prod_{a\in\Pi}a^c$. For every retained label,
$$
 m(\lambda)\mid d^E\mid M .
$$
Let $e_a$ be the least nonnegative Chinese remainder idempotent of the component $a^c$ in $M$. Form the gaps
$$
 Z_a=\left(\sum_j F_a(j)\right)^{a-1}\quad(a\le b_0),
 \qquad
 Z_\ell=\sum_{j,v}\beta_\ell(v) F_\ell(j,v)\quad(\ell\in\Lambda),
$$
where $\beta_\ell(v)$ is the least positive inverse of $v^{t+1}$ modulo $\ell$. All $Z_a$ vanish on negative instances. On positive instances each is one modulo its own prime by Fermat's theorem or (7). There is just one surviving local label per prime, regardless of how many witnesses realize it.

Use the signed sum
$$
 B=\sum_a e_a\left(1-(1-Z_a)^c\right).
$$
It vanishes on negative inputs and is congruent to one modulo $M$ on positive inputs. To evaluate the corresponding **explicit integer** $B(\lambda)$ on a hypothetical label, replace each $Z_a$ in the formula by
$$
 z_a^{2(a-1)}\quad(a\le b_0),\qquad
 \beta_\ell(v_\ell) z_\ell^2 v_\ell^{t-1}\quad(\ell\in\Lambda).
$$
At the true positive label these are the exact integer values of the gaps, so $B(\lambda_*)=B$ as integers.

On a guessed label compute $C(\lambda)=(1-B(\lambda))/m(\lambda)$ if this is an integer and zero otherwise. The quotient involves only two explicitly calculated integers. At the true label divisibility holds. The final signed sum is
$$
 \boxed{\displaystyle B+\sum_{\lambda} C(\lambda)S(\lambda)}.       \tag{8}
$$
This is zero on negative instances. On positive instances it equals $B+1-B=1$. Nothing in this argument divides an unknown gap or obtains an oracle answer from a residue.

## 6. Uniform size and witness accounting

There are at most $L+1$ primes. Every nested flag has length at most $L$ in the actual group, since a strict inclusion at least doubles order. The level of normalizer orders uses (2) on the specified sections. It never constructs further normalizer-order queries. Each $F$ therefore costs at most a polynomial number of local certificates. The arithmetic above uses one chosen label per summation branch and at most polynomially many independent copies in products. The exponent $a-1$ on a signed count occurs only at $a\le b_0$. Powers of large primes or field elements used *as integers or field operations* use binary powering. The exponents $c$ and $t$ are polynomially bounded and the intermediate integers in $B(\lambda)$ have polynomial bit length. There is no enumeration of a divisor lattice.

Give every subroutine fixed polynomial bounds on matrix sizes, arrays, transcripts and loops. Check dimensions before expanding coordinates. Reject extraneous padding and malformed guesses. In particular the orbit of a purported tree node is capped at the asserted level size, with checking by the independently verified ambient digit group. Certificates of factorization are checked also on a negative local result when a caller uses that answer. No branch is supplied with independently chosen conjugating maps, roots or generators beyond the specified codes.

For variable tensor order, discard zero-dimensional words first. For remaining slot dimensions $n_1,\ldots,n_f$ a full array has $D=\prod_i n_i$ entries. Each local tensor product of module fields over $k$ has dimension at most $D$, because the degree for each field copy is bounded by the corresponding slot dimension. Split these products over $k$ before restricting to the prime field. The additional prime-field linear maps in graded lifting use just two components and have dimension at most $[k : \mathbb F_p]^2 DD'$ for table lengths $D,D'$. The sum of the local field dimensions within a table is its full dimension. The sum of slot dimensions bounds the level spread. The slot list pays for repeated slots of dimension one. Thus the polynomial exponent need not depend on arity. This argument does not cover succinctly encoded arrays.

## 7. Consequences

A single signed predicate now works for all moduli. For any supplied binary $m\ge2$, each negative witness can be replaced by $m-1$ positively counted copies to give the decision bit modulo $m$. To ensure that there are literally no unsigned witnesses on negative inputs, use the expansion of $1-(1-Z)^c$ with zero constant term, so every term of (8) requires an $X$-orbit. A full comparison or the verified existence of one in a given translate is part of each such witness.

The signed gap also simulates oracle answers in a GapP computation. Guess a uniquely padded transcript and multiply by the gap for every yes answer and by one minus the gap for every no answer. All wrong transcripts have weight zero. Consequently these languages are low for GapP and PP. Adaptive polynomial-time Turing reductions preserve this SPP upper bound. None of this computes the gap in deterministic polynomial time or implements the special-linear decision with an ordinary TI decision oracle.

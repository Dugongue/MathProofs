# Tensor isomorphism over finite fields has an exact signed count

## Statement

Let the finite field $k=\mathbb F_q$ be part of the input, specified by a binary prime $p$ and a dense monic irreducible polynomial of positive degree. Charge the dimensions of all named spaces and give the full coefficient tables of a system of tensors of any fixed bounded order. Primal and dual occurrences, repeated spaces and polynomially many equations prescribing products of binary integer powers of determinants are allowed. Invalid inputs are negative. For the ordinary action use no determinant equations. For the special-linear action require determinant one at every vertex.

**Theorem.** Under these conventions,
$$
 \mathrm{TI}_{\rm fin},\quad \mathrm{TI}_{\rm SL,fin}\ \in\ \mathrm{SPP}.
$$
In fact there is a polynomial-time predicate on polynomial-length witnesses, with outputs in $\{-1,0,1\}$, whose **integer sum** is one on positive instances and zero on negative instances. No generating set, order bound on the stabilizer beyond the ambient bound, or information about its composition factors is part of the input.

This is a proposed proof for review. The key points are that flags can select the Sylow order with an exact weight, and that a second application to a normalizer supplies the data needed to correct this weight. Only this second application is needed, regardless of the number of prime divisors. See the [unrestricted prime codes](twentyfour-geometry.md), [uniform field operations](twentyfour-fields.md) and [defining characteristic argument](twentyfour-defining.md) for the local constructions. The proof below specifies every weight used from them.

Let $V$ be the sum of the named spaces, $n=\dim_k V$ and $G$ the product of their general linear groups. Write $X$ for the comparisons and $H$ for the homogeneous source automorphisms. Then $X$ is empty or $gH$. A zero prescribed determinant product is rejected. If all dimensions vanish, direct comparison suffices. We may assume $n>0$. Write $h=|H|$ even when $X$ is empty. Let $L$ be at least one and at least the bit length of $|G|$. Take $\Pi$ to contain exactly the prime divisors of $|G|$ together with two, and put $t=|\Pi|$. Guess the sorted complete prime factorization once and check by product, strict order, positive exponents bounded by $L$ and [primality](https://annals.math.princeton.edu/2004/160-2/p12). The general linear order formula has polynomial bit length. The preliminary transcript is unique.

Signed sums are GapP functions. Sums over polynomially many bits are implemented by guessing those bits. Products of polynomially many signed sums use independent witnesses. A known integer coefficient uses its sign and a binary tag strictly below its absolute value. A uniquely checked auxiliary transcript contributes no multiplicity. All encodings have fixed polynomial bounds with canonical padding. A zero-one signed predicate can substitute for a decision in a polynomial computation by guessing the answer and multiplying by its gap for yes or by one minus that gap for no. The first incorrect answer kills the whole transcript. These rules are used only with a polynomial bound on the total expanded witness length.

## 1. An exact Sylow selector

Let $D$ be a finite group. For a prime $a$ and an $a$-subgroup $K\le D$ use the flags
$$
 \mathcal F=(K=K_0<K_1<\cdots<K_b\le D)
$$
of $a$-subgroups, including length zero. Put $J_{\mathcal F}=\bigcap_i N_D(K_i)$. Every element of $K$ normalizes every term. Then
$$
 \sum_{\mathcal F\text{ starting at }K}(-1)^b
 \frac{|J_{\mathcal F}|}{|K|}
 =
 [K\text{ Sylow in }D]\frac{|N_D(K)|}{|K|}.                 \tag{1}
$$

Indeed the action of $N_D(K)$ on these flags has stabilizer $J_{\mathcal F}$. Each orbit of flags has total unsigned weight $|N_D(K)|/|K|$. The alternating number of orbits is one minus the Euler characteristic of the quotient of the order complex of strict overgroups by $N_D(K)$. A chain stabilizer fixes every vertex since the orders strictly increase, so open simplices of the quotient are counted once per orbit. The equivariant map $U\mapsto N_U(K)$ takes strict overgroups to strict overgroups by the normalizer property in a finite $a$-group. It is order preserving, lies below the identity and retracts onto overgroups inside $N_D(K)$. The two comparable order maps give an equivariant homotopy by the ordinary prism subdivision of each chain times an interval. Hence this retraction also preserves the quotient homotopy type.

The latter poset identifies with the nontrivial $a$-subgroups of $N_D(K)/K$. If $K$ is not Sylow, an overgroup in a Sylow subgroup shows that $a$ divides this quotient order. Its orbit complex is contractible by [Symonds, The orbit space of the p-subgroup complex is contractible](https://ems.press/content/serial-article-files/42802). If $K$ is Sylow there is just the empty continuation. This proves (1). Equivalently one can restrict the continuation to overgroups in $N_D(K)$ from the outset.

For the large cross-characteristic case we use only subgroups fixed by the closure in the [coding proof](twentyfour-geometry.md). It is extensive, equivariant, monotone and idempotent, and fixes every Sylow subgroup. Above a closed $K$ it gives the same quotient homotopy type by the comparable-map argument. The coding proof also gives an elementary argument using abelian Sylow subgroups for this case.

Sum (1) over the coded initial groups of order $a^j$. Write $d=|D|$. Since all Sylow subgroups are conjugate, the result is
$$
 A_{a,j}(D)=[j=v_a(d)]\,d/a^j.                                \tag{2}
$$
This uses only the **single** normalizer decoration, with no transporter. For the source $H$ we may independently include the decoration $X/K$, counting one orbit under right multiplication, to get
$$
 D_{a,j}(X)=[j=v_a(h)]\,h|X|/a^{2j}.                         \tag{3}
$$
All divisions in (1)–(3) are realized by actual orbit representatives or the prescribed subspace codes. None is a division applied to an unknown signed sum.

The subgroup codes and decorations require three kinds of operations. For $a=p$ one uses the intrinsic fixed-space filtration, upper unitriangular digits and pivot clearing. For $a\le n$ away from $p$ one uses an intrinsic monomial overgroup with rotation and scalar digits. These cases need just an element test. For $a>n$ away from $p$, the groups are abelian and the closure uses the span algebra of the subgroup. One needs the field operations for intersections with units of a commutative reduced algebra, including count, constant-character tests and feasibility on a translate. The [uniform field note](twentyfour-fields.md) explains how to supply them in binary characteristic. These same three constructions apply to a subgroup in a product of general linear groups whenever those tests are supplied.

## 2. Selecting an order with a known multiplicity

If $D$ has order dividing $|G|$ and (2) is available at all primes in $\Pi$, then for $d_0=\prod_{a\in\Pi} a^{i_a}$ use
$$
 \prod_{a\in\Pi}a^{i_a}A_{a,i_a}(D)=[d_0=|D|]\,d_0^t.          \tag{4}
$$
Guess only exponents giving a divisor of $|G|$. For the true order every factor is $|D|$. An analogous predicate built from (3) by using $a^{2i_a}D_{a,i_a}(X)$ has weight $h^{2t}$ on the correct order and a positive instance, and zero otherwise. Denote this last predicate by $R(d_0)$. It handles negative instances even when $H$ is trivial.

The arithmetic problem with (4) is that the multiplicity is generally far from one. We will obtain one additional family of such predicates. These will make the large-prime residues predictable, without exponentiating by a large prime.

## 3. The second selection takes place inside a normalizer

Set $b=\max(2,n)$. Fix $\ell\in\Pi$ with $\ell>b$. Call its Sylow order $\ell^{r_\ell}$, put $u_\ell=h/\ell^{r_\ell}$, and write
$$
 v_\ell^*=[N_H(P):P],\qquad s_\ell=[H:N_H(P)]
$$
for any Sylow $\ell$-subgroup $P$ of $H$. These integers are independent of the choice of $P$. In particular
$$
 u_\ell=s_\ell v_\ell^*,\qquad s_\ell\equiv1\pmod\ell,\qquad
 \ell\nmid v_\ell^*.                                           \tag{5}
$$

For each coded candidate $P$ and each guessed $v\mid |G|$ prime to $\ell$, we obtain the signed selector
$$
 [P\in\operatorname{Syl}_\ell(H)]\,[v=v_\ell^*]\,v^{2t}.       \tag{6}
$$
Here $v$ denotes a positive integer order. The two constructions establishing (6) are as follows.

**Cross characteristic.** Use the [normalizer quotient construction](twentyfour-geometry.md) with the single outer term $P$ and $A=k[P]$. For $N=N_H(P)$ it implements (2) for the order of $N/P$ at every inner prime $a$. The following details explain why no general theorem about quotients given by oracles is needed.

* The subgroup $D=H\cap A^\times$ is normal in $N$, with known order and containing $P$. For the defining prime and small inner primes, conjugation on $\operatorname{End}_A(V)$ realizes $N/D$ faithfully. Its membership test solves a linear intertwining system and checks a translate of $A^\times$. Adjust the stratum by $v_a(|D|)$ and multiply by $|D|_{a'}/|P|$ to get (2) for $N/P$. These inner primes are distinct from $\ell$.
* For $a>n$ away from the characteristic, every $a$-subgroup $U$ of $N$ centralizes $A$ because $a$ exceeds the number of geometric idempotents. Its joint algebra $A[U]$ is commutative reduced. The flag decoration passes through this algebra's units. If $a\ne\ell$ the initial intersection with the units contains the commuting subgroups $P,U$ of coprime orders. It permits the additional division by $|P|$ **within the known integer multiplicity**. If $a=\ell$ the ordinary prime-free part already removes $|P|$, and one shifts the stratum by $v_\ell(|P|)$.

Apply (4) to $N/P$ and multiply by $v^t$. The normalizer property in a finite $\ell$-group makes $\ell\nmid |N/P|$ equivalent to Sylow maximality. This proves (6) even for $P=1$ when it is Sylow. One uses the closed codes only, so there is no repeated trivial attempt.

**Defining characteristic.** In the [graded construction](twentyfour-defining.md) take the canonical fixed-space filtration of $P$, with flag stabilizer $B$ and its block unitriangular kernel $U$. Necessarily $P\le H\cap U$. Reject unless equality holds, which is necessary for a Sylow candidate. Now $H\cap B=N_H(P)$ since the kernel is normal in the flag stabilizer and normalizing $P$ preserves its canonical flag. The graded image $Q$ is $N_H(P)/P$. Membership and all required commutative-algebra intersections for $Q$ are given by lifting through $U$. Hence the same order selection works, restricted to $p\nmid v$. Use $\Pi$ throughout, or raise the exponent in the defining-characteristic note by the required known power of $v$. This gives (6).

Now let $W_\ell(v)$ sum (6) over $P$, with two independent additional factors, one $X/P$ decoration and the integer $v$. On negative inputs it vanishes. On positive inputs it is exactly
$$
 W_\ell(v)=[v=v_\ell^*]\,s_\ell u_\ell v^{2t+1}
           =[v=v_\ell^*]\,u_\ell^2 v^{2t}.                   \tag{7}
$$
In particular the only surviving label has weight a divisor of $h^{2t+2}$. Its residue modulo $\ell$ is $v^{2t+2}$ by (5). The label itself therefore tells us which unit to invert. This is the reason for computing the normalizer quotient order even though it was unnecessary in the first selection.

## 4. One integer correction

Let $\Lambda=\{\ell\in\Pi : \ell>b\}$. A label $\lambda$ consists of $d\mid |G|$ and $v_\ell\mid |G|$ prime to $\ell$ for each $\ell\in\Lambda$. Write $z_a(d)=d/a^{v_a(d)}$ for the prime-free part, using $v_a(d)$ for the valuation and an argument-free label entry $v_\ell$ for an order. Require $v_\ell\mid z_\ell(d)$. All integers are positive, with one canonical encoding. Define
$$
 S(\lambda)=R(d)\prod_{\ell\in\Lambda}W_\ell(v_\ell),\qquad
 m(\lambda)=d^{2t}\prod_{\ell\in\Lambda} z_\ell(d)^2 v_\ell^{2t}.
$$
Equations (3) and (7) imply that on a positive instance just the true label $\lambda_*=(h,(v_\ell^*)_\ell)$ has nonzero **signed sum**, and that sum is $m(\lambda_*)$. On a negative instance every sum vanishes. With
$$
 E=2t+(2t+2)|\Lambda|,\qquad c=EL,\qquad M=\prod_{a\in\Pi}a^c
$$
we have $m(\lambda)\mid d^E\mid M$ for every allowed label.

Construct the following GapP functions $Z_a$.
* For $a\le b$ put $Z_a=(\sum_j D_{a,j}(X))^{a-1}$, summing through $L$.
* For $\ell\in\Lambda$ put $Z_\ell=\sum_v \beta_\ell(v)W_\ell(v)$ over the allowed individual labels $v\mid |G|$ prime to $\ell$. Here $\beta_\ell(v)$ is the least positive inverse of $v^{2t+2}$ modulo $\ell$.

On a negative input all $Z_a$ vanish. On a positive input all satisfy $Z_a\equiv1\pmod a$, the first by Fermat's theorem and the second by (7). More strongly their **exact integer values** are known from the true label alone. For a hypothetical label the formulas are
$$
 Z_a(\lambda)=z_a(d)^{2(a-1)}\quad(a\le b),\qquad
 Z_\ell(\lambda)=\beta_\ell(v_\ell)z_\ell(d)^2 v_\ell^{2t}
       \quad(\ell\in\Lambda).
$$
Choose the least nonnegative Chinese remainder idempotent $e_a$ for $a^c$ in $M$. Form
$$
 B=\sum_{a\in\Pi}e_a\big(1-(1-Z_a)^c\big)
$$
as a signed sum. Write $B(\lambda)$ for the explicit integer formula with $Z_a(\lambda)$ substituted. Then $B=0$ on negative inputs. On positive inputs $B=B(\lambda_*)$ and $B\equiv1\bmod M$.

For each guessed label calculate the ordinary integer
$$
 C(\lambda)=
 \begin{cases}
 (1-B(\lambda))/m(\lambda)&m(\lambda)\mid 1-B(\lambda),\\
 0&\text{otherwise}.
 \end{cases}
$$
This uses only known numbers calculated from the label and the input. In particular there is no appeal to closure of GapP under division. The true label passes the divisibility check. The desired signed predicate is
$$
 \boxed{\displaystyle B+\sum_\lambda C(\lambda)S(\lambda)}.       \tag{8}
$$
On a negative instance it sums to zero. On a positive instance it sums to $B(\lambda_*)+1-B(\lambda_*)=1$. No knowledge of the true label is used by the verifier.

## 5. Size and consequences

All flag lengths are at most $L$. The outer primes, the inner primes and the exponents in (4)–(8) have polynomial **counts**. Large primes occur through binary operations, never as numbers of witness copies. Only primes at most $b$ are used as powers in the first definition of $Z_a$. Each sum over orders or labels guesses one polynomial-length tuple. All formulas for $B(\lambda)$ and $m(\lambda)$ use polynomial-bit integers with polynomially bounded exponents. Even before cancellation the signed predicate uses polynomially many bits on a branch. In particular the computation of a normalizer order uses (2) and (4), never a recursive call to (6) or (8). The defining-characteristic lifts use ordinary polynomial work with uniquely checked field data. The nesting depth of signed products is bounded by an absolute constant independent of the group order.

Equation (8) proves the assertion by the exact GapP definition of SPP. The same argument permits polynomially many adaptive decisions in a deterministic reduction by the transcript rule. It gives a common upper bound to the two tensor problems. It supplies neither a deterministic evaluation of the gap nor a special-linear to ordinary decision reduction. The use of commutative algebra sections in the large-prime proof is specific to the input model. An arbitrary membership predicate for a matrix coset need not supply those sections.

# Adaptive marking chains and unsigned tensor counts

## 1. The reduction

A tensor comparison over an explicitly presented finite field has a set of solutions $X$ that is either empty or a left coset $gH$. Here $H$ is the stabilizer of the source with homogeneous determinant constraints. Use the dense model of [Ganz, Theorem 1.1](https://hexagonmath.org/pdf/2612.09926v1), including named spaces, repeated and dual slots, and simultaneous equations on products of determinants with binary exponents. In particular the discussion applies to ordinary and special linear tensor comparison.

Write $\Omega(a)$ for the number of prime factors of a positive integer, with multiplicity. A gap is a difference of two unsigned polynomial witness counts. All polynomial bounds below are uniform. An SPP test is a gap taking the exact values zero and one. An EP test is an unsigned count that vanishes on negatives and is a power of two on positives.

**Theorem 1 (adaptive marking).** Start at $H_0=H$. Suppose that on positive inputs a polynomial length succession of markings leads to
$$
 H_0\ge H_1\ge\cdots\ge H_b,
 \qquad H_{i+1}=\operatorname{Stab}_{H_i}(z_i).
$$
Here $z_i$ is a possible object to mark, for example a frame or a subspace. At step $i$ suppose that the orbit $H_i z_i$ admits a disjoint partition into nonempty parts such that

* each part has a polynomial length label, and the predicate that a label occurs has an exact signed test,
* at most polynomially many labels occur, out of a possibly exponential universe,
* the cardinality of each occurring part is obtainable in polynomial time with SPP queries, given the label and the history.

No generators for $H_i$, lists of the occurring labels, or normality of the point stabilizers are required. A part can be exponentially large. The initial data and every new choice can use polynomial time with SPP queries, including the bounded list recovery in Section 2. Alternatively the choices may use the signed selection rule there. At the end assume the bits of $\Omega(|H_b|)$ are obtainable in polynomial time with SPP queries. This last condition is automatic for a trivial final group.

Then the bits of $|H|$ have exact signed tests if those of $|H_b|$ do. In any case the comparison admits EP acceptance.

All promises concern the positive inputs only. A signed test used under a promise must be a uniform gap on every input, required to have the stated value only on the histories where it is used. The same convention applies to computations using such tests. All histories, including fictitious ones, must be polynomially clocked. Promised families give EP languages when the input construction guarantees the hypotheses.

**Why the exponent suffices.** We use two earlier arguments with different roles.

1. By [the supported comparison argument](../UniqueScoresAndIsomorphism/structure.md#4-where-cancellation-enters), there is a signed test for $X\ne\varnothing$ with both signs individually absent when $X$ is empty. This support condition is stronger than having signed sum zero.
2. The [unsigned subgroup count and scale removal, Theorem 1 and Lemma 3](../PowerCountsAndWitnessSeparation/structure.md) give an unsigned count $f$ vanishing on negatives and equal to $Q2^{e}$ on positives, where $Q>0$ and $m$ are computable in polynomial time and $e=(m+1)\Omega(|H|)$. It suffices to supply a supported gap equal to $2^e$ on positives.

For clarity the last conversion works as follows. Write $a-b=2^e$ for that supported gap on positives. Take an upper bound $s$ on $e$, let $K=\prod_{j=0}^s Q2^j$, and put
$$
 R(Y)=\frac{K-\prod_{j=0}^s(Q2^j-Y)}Y .
$$
This is an integer polynomial with polynomial degree and coefficient bit lengths. Write $2^T=CQ+r$ with $0\le r<Q$. The count
$$
 r a+(K-r)b+f\big(C-R(f)b\big)
$$
vanishes on negatives and equals $2^{T+e}$ on positives by $fR(f)=K$. To realize the bracket, express $R(f)b=u-v$ by ordinary gap operations. Choose $T$ polynomially large enough that $C$ contains the entire unsigned domain for $u$ in its first $C$ integers. Complement the deterministic test for $u$ in that interval and add $v$. Neither $u$ nor its domain depends on $T$.

## 2. Signed recovery and choices

**Lemma 2 (bounded list recovery).** Let $P(y)$ be a uniform gap taking values in $\{0,1\}$ on all fixed-length labels of a promised instance. Suppose at most $B$ labels satisfy $P(y)=1$, with $B$ polynomial. Each bit of the complete sorted list, with length and unique zero padding, has an exact signed test. In fact any polynomial-time integer weight of that list, of polynomial bit length, has an exact gap representation.

**Proof.** Let $u_j$ be the sum of $\prod_{y\in L}P(y)$ over strictly increasing lists $L$ of length $j$. Let $v_j$ be the analogous sum weighted by the prescribed function of the list. Include the empty list, with empty product one. If the actual list has length $c$, then $u_c=1$ and all rows above it vanish. Consequently
$$
 \sum_{j=0}^B v_j\prod_{k=j+1}^B(1-u_k)
$$
is the weight of the actual list. These operations use polynomially many factors per term and polynomially many guessed bits, including the ordered labels. The values of the lower rows need no bounds beyond their witness lengths. $\square$

The procedure also works with labels for choices of markings. If an exact local test admits between one and polynomially many choices at every reached node, the first passing choice is recoverable even when no direct search procedure is available. The number of complete histories can be exponential.

**Signed selection rule.** At any node one can instead assign an integer gap weight $w(y)$ to each proposed next choice, with
$$
 \sum_y w(y)=1
$$
and $w(y)=0$ on invalid choices. Only branches with nonzero weight must satisfy the hypotheses at the next node. No particular choice needs to be recovered. Suppose, for instance, there are several compatible families of valid choices, each with an exact signed membership test and known positive size $d_j$. If the sizes have gcd one, use tags distinguishing the families and integer coefficients $c_j$ with $\sum_j c_jd_j=1$. Give a member of family $j$ weight $c_j$. A polynomial list of polynomial-bit sizes suffices by successive extended Euclidean algorithms. Even all families taken separately can have exponentially many choices.

Here and throughout, adaptive deterministic queries to exact signed tests use the following convention. Guess all answer bits and replay the computation. Include the queried gap for a claimed yes and one minus it for a claimed no. The first false answer gives a zero factor in the sum. This works equally for an output integer of polynomial bit length by including that weight. A polynomial number of sequential decisions can be treated in one transcript. The local tests are uniform gaps on an explicitly given history. There is no recursive expansion of the entire earlier history inside each test.

**Proof of Theorem 1.** At a given step recover the list of labels by Lemma 2 and sum the corresponding sizes. This yields
$$
 r_i=|H_i z_i|=[H_i:H_{i+1}].
$$
Read $\Omega(r_i)$ by a unique sorted factorization transcript, checking primality, positive exponents and the product. The bit length is polynomial since the ambient general linear group orders have polynomial bit length. Equivalently the bits of the factorization have exact signed tests. The value at the end of every valid history is
$$
 \Omega(|H_b|)+\sum_{i<b}\Omega(r_i)=\Omega(|H|).
$$
With the stronger terminal hypothesis take $|H_b|\prod_{i<b}r_i$ instead. Fix a polynomial bound on every intermediate integer length and reject or truncate malformed trajectories.

Use the transcript convention and multiply the selection weights along each history. The signed mass of the histories is one by successive summation from the leaves, since every local mass is one. A first invalid choice or incorrect answer contributes zero even if subsequent local counts have arbitrary values. Thus each output bit has the required gap. The same procedure supplies $2^e$ directly as a weight. Multiply by the supported decision in Section 1 before removing the scale. This final multiplication ensures absence of paths of both signs on negatives, regardless of whether the marking procedure works there. $\square$

**A useful source of partitions.** A known group acting on the ambient set of potential images may preserve the realized orbit as a set. Its orbits inside that set give parts. An exact signed test for any one specified image suffices if a representative of each potential part can be found from its label and its size can be computed. The acting group need not be normal in the projected stabilizer. More generally a test for intersection with a whole part suffices when the entire part is present upon intersection.

## 3. A tower of subspaces with large linear images

**Corollary 3.** In the setting of Theorem 1 allow a step to mark a specified $d$-dimensional subspace $U$ of any named space $V$ and then fix $U$ pointwise. Suppose

1. the set of images of $U$ under the remaining stabilizer $J$ has polynomial size,
2. the image $L$ of $J_U$ on $U$ contains $\mathrm{SL}(U)$, where $J_U$ is the setwise stabilizer of $U$,
3. for each prime $\ell$ larger than a given polynomial bound, the $\ell$-part of $[\mathrm{GL}(U):L]$ is prescribed or recoverable by exact signed tests.

Then this step is allowed for Theorem 1. In particular condition 3 is automatic over a fixed field, for a polynomially smooth $q-1$, or if the determinant index has only polynomially bounded prime divisors. With a supplied verified generator of the multiplicative field group condition 3 can be dropped entirely.

The subspaces and their dimensions can vary from step to step. They can be chosen using Section 2. No list of potential subspaces is required. The hypotheses concern projected actions of successive stabilizers. For example an element inducing a given special linear map on $U$ may have to act nontrivially on other spaces, with no prescribed lift.

**Proof.** Skip $d=0$. Label a potential image $W$ by its unique echelon basis. Let $I_U,I_W:k^d\to V$ be the injections represented by the chosen bases, with $k=\mathbb F_q$. Introduce a new named space $k^d$ with free change of basis $t$ and append the comparison equation
$$
 g_V I_U=I_W t .
$$
This is an ordinary tensor comparison with a map in $V\otimes(k^d)^*$. Earlier pointwise markings are imposed by vectors, and all original stabilizer constraints remain in force. An auxiliary space uses the general linear group even when original spaces carry determinant restrictions, as allowed by the signed tensor theorem. Membership of $W$ in the orbit is therefore an SPP test. Lemma 2 recovers $[J:J_U]$.

At $W=U$ the matrix $t$ is the induced action. The extra equation $\det t=a$ gives an SPP membership test for the subgroup $D=\det L\le k^\times$. The containment hypothesis implies
$$
 L=\det^{-1}(D),\qquad
 [J_U:J_{(U)}]=|\mathrm{SL}_d(q)|\,|D|,
$$
where $J_{(U)}$ fixes $U$ pointwise. The first factor is $\big(\prod_{j=0}^{d-1}(q^d-q^j)\big)/(q-1)$.

To recover the second factor, use the verified factorization of $q-1$. For each prime $\ell$ up to the prescribed polynomial bound and each $\ell^a\mid q-1$, choose an element of order $\ell^a$. For $a=1$ take the first nonidentity root in the sorted complete root list of $Z^\ell-1$. For each further step take the first root of $Z^\ell-\zeta$ with $\zeta$ the previous choice. The needed polynomials split into $\ell$ distinct linear factors in $k$ by cyclicity and $\ell\ne\operatorname{char} k$. All choices are unique under a fixed encoding by checking the complete lists. An $\ell$-th root of a primitive element of order $\ell^j$ for $j\ge1$ has order $\ell^{j+1}$. This gives uniform signed access to these elements without a deterministic polynomial factorization hypothesis. With a supplied generator $\gamma$, use $\gamma^{(q-1)/\ell^a}$ even for the remaining primes. Verify the generator by the usual tests $\gamma^{(q-1)/\ell}\ne1$ for every prime divisor and require $\gamma\ne0$.

The chosen element belongs to $D$ precisely when $\ell^a$ divides $|D|$, since $k^\times$ has a unique subgroup of each allowed order. For any remaining large primes use hypothesis 3 and $[\mathrm{GL}(U):L]=(q-1)/|D|$. Thus the two indices, including their prime factorizations, are available by signed tests. The second orbit can formally be taken as a single part consisting of all attainable ordered bases of $U$ after marking its span, with size computed above. Subsequent steps impose the basis of $U$ pointwise. $\square$

### Large primes by signed selection

**Proposition 4.** The large-prime information in condition 3 is unnecessary also at any prime $\ell$ for which every maximal prime power dividing $\ell-1$ is polynomially bounded. There is no bound on $\ell$, on $\nu_\ell(q-1)$ or on the number of eligible primes.

**Proof.** Take $\ell>2$. For any element $\zeta$ of order $\ell$ in the ground field and any $a\ge1$ with $\ell^a\mid q-1$, test the equation
$$
 (\det t)^{\ell^{a-1}}=\zeta
$$
alongside the comparison imposing $U$ setwise. This is an SPP test with a binary exponent. By cyclicity its answer is $[\ell^a\mid |D|]$ for **every** such $\zeta$. In fact the image under this power map has order $|D|/\gcd(|D|,\ell^{a-1})$, which is divisible by $\ell$ exactly in the stated case.

Write $m=\ell-1$. For each prime $r\mid m$ put $s_r=r^{\nu_r(m)}$. In the auxiliary prime field $\mathbb F_\ell$ the $s_r$ roots of $Z^{s_r}-1$ form a group $E_r$ of order $s_r$. Its entire list has a unique sorted transcript by checking distinctness and the polynomial equation for every entry. The group acts freely on the $m$ possible choices of $\zeta$ by exponentiation, using exponents in $\{1,\ldots,\ell-1\}$. Indeed $\zeta^u=\zeta$ forces $u=1$ modulo $\ell$. Select only those $\zeta$ which are first in their $E_r$-orbit in a fixed field encoding. This test uses $s_r$ modular powers and no enumeration of all $m$ candidates. The full condition on a guessed root is simply $\zeta^\ell=1$, $\zeta\ne1$ and the orbit minimum test.

Summing the signed determinant test over these selected elements gives exactly $(m/s_r)[\ell^a\mid |D|]$. The integers $m/s_r$ have gcd one, since each prime of $m$ is missing from one of them. The signed selection rule recovers the exact bit. Sorted factorizations of $m$ are uniquely checked as before, and there are polynomially many prime and exponent tests. In particular the method does not require a primitive element of the ground field. $\square$

**For EP the entire two-part of $\ell-1$ can be arbitrary.** Require the polynomial bound in Proposition 4 only for the maximal **odd** prime powers. Include the identity exponent subgroup as an additional choice, giving count $m$ as well as the counts $m/s_r$ for odd $r$. Their gcd is $2^{\nu_2(m)}$. The construction therefore gives a gap of the form $2^u b$ for the desired bit $b$ and a known $u$ of polynomial size, even if there are no odd prime factors.

To use these tests, pad each answer gap to a common factor $2^v$ with $v\ge u$. A no answer uses $2^v-2^v b$. Pad the number of queries to a common polynomial bound $w$ using dummy true answers. Each correct deterministic transcript now contributes $2^{vw}$ times its prescribed weight and each incorrect one still contributes zero. The same padding works across different histories, using $w$ for the entire sequential computation. In the subspace tower the determinant tests occur once per required prime and exponent in that transcript. The packet recovery for the Grassmannian images uses its original exact tests. Thus the final supported gap gives $2^{vw+e}$ on positives. Multiply $f$ by $2^{vw}$ as well and apply Section 1 with the enlarged exponent bound. This proves the EP conclusion under the weaker odd prime power condition. It gives no general rule for dividing a gap by a power of two to recover exact SPP bits.

**Example over $\mathbb F_3$.** Allow a direct sum of arbitrarily many equal-dimensional blocks, with an arbitrary transitive or intransitive permutation group on the blocks. Suppose that after fixing any preceding blocks pointwise in the supplied order the setwise stabilizer of the next block induces a group containing its special linear group. The available images of that block number at most the number of blocks. If these ordered blocks exhaust the named spaces the terminal group is trivial. The corollary applies with no generators and no determinant-image information. The independent product of the block special linear groups, extended by a block permutation group and any invariant subgroup of block determinant signs, is one family satisfying these hypotheses. The permutation quotient, the number of independent signs and the number of large special linear factors can all grow together. Only the successive projection condition is used in the proof.

**A variant with affine freedom.** Suppose at a step a named vector space $V$ has a known $J$-invariant subspace $R$. To mark $v\in V$, assume the image of $v+R$ in $V/R$ has polynomially many possible values and every realized value has all its $|R|$ lifts realized as images of $v$. For example the lift condition holds if $J$ contains all shears $1+f$ with $f:V/R\to R$, acting via inclusion and quotient, and $v\notin R$. Use fixed echelon representatives of the quotient classes. Marking $v$ to one representative is an exact signed test by appending a vector comparison. Each present class is a full part of size $|R|$, so Theorem 1 applies. This variant can be interleaved with the preceding steps.

## 4. Scope

The signed choice rule also permits a block offered only as any one of several large families of valid next markings with certified coprime cardinalities. The continuation must obey the hypotheses for every choice of nonzero weight. There is no need for the individual indices or intermediate groups to be the same along different histories.

For a completely arbitrary tensor, appending any specified image of a frame gives an SPP predicate. That fact alone gives a gap for the size of its orbit. The gap need not have polynomially bounded value, and reading its binary digits does not follow from signed closure. The marking theorem avoids this step only when the orbit can be partitioned as above or its order can otherwise be recovered. No such chain for every stabilizer, or unrestricted EP inclusion, is established here.

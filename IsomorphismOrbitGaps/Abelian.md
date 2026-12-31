# Tensor stabilizers with an abelian subgroup of small index modulo the normal p-subgroup

Use the explicit tensor systems and field encoding of [Matrix, Theorem 1](Matrix.md), including general and special linear groups. For a source $X$ over a field $k$ of characteristic $p$, put
$$
H=G_X,\qquad Q=H/O_p(H),\qquad h=|H|.
$$

**Theorem 1.** Fix a positive integer polynomial bound $b=b(N)$ in the input length. Suppose $Q$ has **some abelian subgroup of index at most $b$**. The subgroup need not be normal, given, split over $k$, or of order prime to $p$. There are polynomial-time verifiable records with polynomially bounded integer scores having a unique maximum. The winning record reports $h$. For any target $Y$ it can also report the comparison bit and hence the exact number of transporters. Only the source needs the promise.

For comparison alone there is a version with no valid records on negatives and a unique maximum on positives. Thus on this promise comparison belongs to $M$ and $\mathsf{EP}$. Every polynomial-time predicate of the numerical outputs, in either orientation, belongs to $\mathsf{SPP}$ and admits globally unambiguous alternating polynomial time. Here $M$ means a polynomial-time witness relation, empty on negatives and with a unique maximum of a polynomially bounded integer score on positives. All assertions about classes on promises concern behavior on the specified domain.

The index hypothesis subsumes the central index and the characteristic subgroup hypotheses in [Matrix](Matrix.md). For example, in odd characteristic the group condition permits dihedral $2$-groups of arbitrarily large order with $b=2$. The central indices in this example are unbounded and generation by elements of odd order gives the trivial subgroup. This is a comparison of group hypotheses.

## 1. A short numerical test for a canonical subgroup

Use the [Chermak–Delgado measure](https://arxiv.org/pdf/2209.00705#page=2)
$$
m(I)=|I|\,|C_Q(I)|,\qquad I\le Q .
$$
Here is the whole group-theoretic argument. For two subgroups $I,J$ we have
$$
m(I)m(J)\le m(I\cap J)m(\langle I,J\rangle).
$$
Indeed $IJ\subseteq\langle I,J\rangle$, and the product set of the two centralizers is in $C_Q(I\cap J)$ while their intersection is $C_Q(\langle I,J\rangle)$. Apply the product-set size formula twice. Thus the maximizers are closed under intersection. Also $m(C_Q(I))\ge m(I)$ since $I\le C_Q(C_Q(I))$, with equality only for equality of subgroups in this inclusion.

Consequently the least maximizer $D_*$ is characteristic, it equals its double centralizer, and it is contained in its own centralizer since that too maximizes. In particular it is abelian. Testing the measure on the hypothesized abelian subgroup gives
$$
[Q:D_*]\,[Q:C_Q(D_*)]\le b^2.
\tag{1}
$$
Also $O_p(Q)=1$ by inverse images, so the characteristic abelian $D_*$ has order prime to $p$.

The useful feature of (1) is that the **product of two indices** has small numerical value. We will minimize that product and then maximize the first index. We need neither generators of $Q$ nor an algorithm to search its subgroup lattice.

## 2. Records

Use precisely the intrinsic flag, reduced generators of $P$, adapted bases, graded projection $\pi:B\to B/U$, field algebra $A$, $T=A^\times$, choice of $u$, field-section tests and lifts (3) of [Matrix, Sections 1–2](Matrix.md), with the following changes.

* Take $W$ to be the normalizer of $A$ in the graded group. Conjugate the algebra basis to check membership. Now $T$ is normal in $W$. Use at most $b^2$ representatives in the list specifying the explicit subgroup $F\le W/T$.
* Replace both final tests on $F$ in Section 2 by the single test $O_p(F_0)=1$, where $F_0$ is the kernel of the conjugation action of $F$ on $A$. A coset acts trivially exactly when its representative centralizes the basis. This is well defined since $T$ centralizes $A$. Test the core using normal closures in the explicit table of $F_0$.

As there, put $H'=u^{-1}Hu$, $D=H'\cap T$ with $k[D]=A$, and $Q_0=\pi(H\cap B)$. The reported order is $M=|P||D||F|$. The proof that $M$ divides $h$ uses only $D\le Q_0\cap T$ and the containment of $F$ in the image of $Q_0\cap W$ in $W/T$, together with $P\le H\cap U$. In particular **every** partial record has this divisibility.

Call a record full when $M=h$. Equality forces
$$
H\le B,\quad P=H\cap U,\quad Q_0\le W,\quad D=Q_0\cap T,\quad F\simeq Q_0/D .
$$
Now $D$ is normal abelian of order prime to $p$. Since it spans $A$, we have $F_0=C_{Q_0}(D)/D$ under this identification. Any normal $p$-subgroup of $Q_0$ centralizes $D$ because their commutators belong to their trivial intersection. Its image in $F_0$ is therefore trivial by the test. It lies in $D$ and is trivial itself. Thus $P=O_p(H)$, the flag is forced and $Q_0$ identifies with $Q$.

At full order a fixed $D$ determines **at most one** record. Indeed $A=k[D]$ and the graded cosets are forced. The possible $u$ before minimization form one double coset $PuC_U(D)$ by conjugacy of complements in the preimage of $D$, proved in [Matrix, Section 2](Matrix.md). This uses only the coprime orders. The equality $C_U(D)=C_U(A)$ makes the minimum test effective. For two lifts $r_i a_i\in H'$ with $\pi r_i=L$ and $a_i\in T$, the projected ratio is $a_1^{-1}a_2\in D$. Aligning these multipliers on the right leaves lifts differing by left multiplication by $u^{-1}Pu$. The prescribed reduction thus remains unique.

## 3. Attainment

Take the intrinsic flag for $O_p(H)$ and identify its graded image with $Q$. Set $A=k[D_*]$. It is commutative reduced by simultaneous diagonalization over the algebraic closure and is normalized by $Q$. Crucially,
$$
Q\cap A^\times=D_* .
$$
Every element of the intersection commutes with $C_Q(D_*)$, since the latter commutes with the whole span of $D_*$. Now use the double centralizer equality from Section 1.

The test on $F_0=C_Q(D_*)/D_*$ holds. The preimage of $O_p(F_0)$ in $C_Q(D_*)$ is normal in $Q$ by characteristicity of $D_*$ and invariance of the core. It has central kernel $D_*$ of order prime to $p$ and $p$-group quotient. Multiplying any Sylow $p$-subgroup by the central kernel gives the entire preimage by orders, hence that Sylow subgroup is unique. It is normal in $Q$ and must be trivial.

The coprime splitting argument of [Matrix, Section 2](Matrix.md), applied first inside $H$ and then in $U\rtimes D_*$, gives $u$ with $uD_*u^{-1}\le H$. Minimize in the indicated double coset. The intersection equality ensures $H'\cap T=D_*$. Each listed coset has a graded preimage in $H'$, giving the required reduced lift. The list fits by (1). Hence a full record for $D_*$ exists.

## 4. Selection and comparison

On **all** records put $d=|F|$, $e=|F|/|F_0|$ and maximize lexicographically
$$
\left(\lfloor\log_2 M\rfloor,\ b^4-de,\ d\right).
\tag{2}
$$
This is a polynomial-range integer by mixed radices. Every proper divisor loses in the first coordinate. Among full records $de=|Q|^2/m(D)$ and $d=[Q:D]$. By attainment the second coordinate forces a maximizing subgroup. Every maximizer contains $D_*$ and the third coordinate forces equality. Uniqueness per $D$ proves uniqueness of the winner. Several records may report the correct order before these tie breaks.

Use the orbit certificate of [Matrix, Section 3](Matrix.md). Its soundness is unconditional. At any full record the list (5) there is invariant because the graded image normalizes $T$ and maps onto $F$. For fixed representative the projected ratio is still $a_1^{-1}a_2$. Hence each target in the orbit has exactly one certificate for that record. Append a bit $c$, requiring this certificate if $c=1$ and empty padding otherwise. Replace the first coordinate of (2) by
$$
s=2\lfloor\log_2 M\rfloor+c .
$$
At full order the greatest feasible $c$ is the true answer, independently of $D$. This proves joint recovery. Requiring $c=1$ gives the one-sided assertion.

The signed cancellation and power-of-two witness construction of [Matrix, Section 7](Matrix.md) give the claimed $\mathsf{SPP}$ and $\mathsf{EP}$ consequences. For the alternating game, propose a candidate satisfying the desired predicate, then alternate proposing strictly higher scoring candidates without the predicate restriction. An illegal move loses. Whenever a winning move exists it is uniquely the global maximum, including after an incorrect earlier play. A polynomial bound on the score bounds the number of moves. This proves Theorem 1. $\square$

## 5. Fixed rounds with promises only on the true computation

**Theorem 2.** Consider a deterministic polynomial-time procedure with a fixed constant number of adaptive rounds, each a polynomial batch of the preceding requests for orders and comparisons. Only sources encountered in the true computation must satisfy the hypothesis. The output admits a joint unique-maximum description with polynomially bounded integer scores. It is also recoverable **deterministically in one parallel round** of questions to a promise predicate in $M\cap\mathsf{coAM}$. Every question asked meets that predicate's promise. Its outputs include arbitrary polynomial-time functions of the transcript.

**Proof.** Impose polynomial clocks on all paths. Guess a valid record for each request as it arises, continuing the computation from the reported numerical answers. For each round sum the primary scores $s$, with $c=0$ for an order-only request. Maximize the vector of sums lexicographically in chronological order. Pad absent rounds with zeros. The number of rounds is fixed, so a known polynomial bound on each sum gives a polynomial-range encoding $S$ of the vector. At the first round with any incorrect numerical answer the sum strictly decreases, since every request in that round is fixed by the earlier answers and none can beat its own true primary optimum. Later rounds cannot repair this. A true transcript exists. Thus every maximizer of $S$ reports the true numerical transcript, irrespective of promises on incorrect continuations.

Finish with the sum over all requests of the two secondary coordinates of (2), encoded together per request in fixed mixed radices. This polynomial-range tie break makes the maximum unique since on the true transcript the requests are fixed and the choices at them independent. This proves the first assertion.

For any desired bit $a$ of the computed output, ask all polynomially many questions of the form
$$
\exists\text{ valid transcript with }2S+a\ge j .
$$
These are in promise $M$ by restricting to qualifying transcripts and keeping the same final tie break. The maximum threshold yields the bit by parity. Only the primary score and the numerical output enter the threshold, a distinction needed for the next argument.

For $\mathsf{coAM}$ it suffices to verify the true numerical answers, then evaluate the reverse inequality deterministically. For the source orders and the orders in the pair action with exchange, use the unrestricted order protocol of [Queries, Theorem 6](../IsomorphismWitnessBounds/Queries.md). In brief, a proposed order is certified by generators fixing the object, an [AM check of their generated order](https://doi.org/10.1137/0405008), and a set-size lower test for the orbit at ambient order divided by the proposal. If the generated order is correct but the subgroup is proper the orbit is at most half that large, giving constant separation by pairwise independent hashing. For comparison, check orders on both objects and their pair. The pair order is twice the product exactly for equivalence and is the product otherwise. These AM checks require no structural promise on the target. Amplify the checks so that the sum of soundness errors over all polynomial-length proposed numerical transcripts and all their checks is less than $1/3$. Send all challenges in parallel, with slots fixed by the clocks. For every wrong transcript a first false numerical claim fails a check except within this error budget. On the true transcript simultaneous completeness follows from amplification. This gives the complement test and finishes the proof. $\square$

The same argument allows mixing in the unique full records of [Matrix](Matrix.md) or canonical graph subgroup records, assigning zero secondary score to such requests. On the promise of Theorem 1 the selection argument uses a numerical tie break. It does not turn a certificate of the correct order alone into a unique computation.

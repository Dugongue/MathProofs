# Simultaneous advice for arbitrary tensor formats

Write $\mathcal O$ for graph isomorphism, graph automorphism order, ordinary and special-linear finite-field tensor isomorphism, and both tensor stabilizer orders. We allow mixtures of ordinary and special-linear modes. Here each tensor request involves a single dense array or a pair of arrays of the same format over the same explicit field. The mode list is explicit. The number of modes can vary. A dense entry takes at least $\log_2 q$ bits up to constant factors. Graphs are explicit as well.

**Theorem.** Consider a fixed deterministic polynomial-time oracle computation on $n$-bit inputs with any polynomial number of adaptive requests to $\mathcal O$. Let $v$ be a bound on the number of vertices per graph and $L$ a bound on the dense bit length per tensor request. There is a polynomial-time nondeterministic verifier with one advice string of length

$$
O\big(n\log(n+2)+v\log(v+2)+L\big)
$$

for all inputs of length $n$. On each input there are at least one and at most

$$
B(n)=e(\ln 2)n-\tfrac12\ln(n+2)+O(1)
$$

accepting paths. All give the exact transcript and deterministic output. This includes the exact values of all requested orders. One may also return an actual transporter for each positive comparison on every accepting path. These transporters need not agree. The tensor argument uses the prime-power subgroup coding result specified in [Orders](Orders.md).

In particular GI, finite-field TI, special-linear TI **and their complements** admit $O(n\log(n+2))$ advice with at most $B(n)$ accepting paths. The same string can serve the two outcomes. In advised-machine notation this is

$$
\mathsf{FewP}(B(n))/O(n\log(n+2))
\ \cap\ \mathsf{coFewP}(B(n))/O(n\log(n+2)).
$$

We mean the bound on the selected advice, or equivalently on the nondeterministic circuits after hardwiring it. We do not conclude that a verifier with arbitrary strings on its advice tape always has few paths. There is also a formulation without this convention below.

## Proof

Theorem 4 of [Short advice](Advice.md) costs $O(n\log(n+2)+R)$ bits, with $R$ bounding the logarithms of the **individual** fiber sizes and ambient orders. For the [normalizer construction](Orders.md) every prime contributes a separate fiber of size $h$ at true order $h$. The exchange record for stabilizer orders $a,b$ has separate fibers of sizes $a$ and $b$, and on positives one further fiber of size $a$. The sorted ambient factorizations and derived true answers are common header data with unique encodings. Thus the logarithm of the ambient order alone suffices, using the exchange group of order $2|G|^2$ on pairs. The record of a positive exchange retains its transporter. For graphs one may instead use the canonical subgroup table and greedy transporter recovery. The cost there is $O(1+v\log(v+2))$.

For tensors simply using all ambient matrices can exceed the dense input bound even for fixed order. We first reduce the actual queries.

**Support reduction.** Write the tensor as $T\in\bigotimes_{i=1}^d V_i$ with $\dim V_i=n_i$. The image $U_i$ of contraction against all the other factors is intrinsic, of dimension $t_i$. In bases extending bases of the $U_i$, all entries outside $\bigotimes_i U_i$ vanish, by definition of contraction. Use a deterministic echelon basis, using the original basis on a full space. Deal with zero by direct comparison and the ambient order formula. For two nonzero tensors the supports must have matching dimensions, or the answer is negative.

Write $c_i=n_i-t_i$. In a mode with $c_i=0$ retain the original group. With $c_i>0$ the restriction on the support is an arbitrary general linear map, in either case. Indeed in adapted source and target bases the extension has blocks

$$
\begin{pmatrix} A_i & B_i \\ 0 & D_i\end{pmatrix}.
$$

For a prescribed invertible support map $A_i$, the block $B_i$ is free. For ordinary equivalence take any invertible $D_i$. For special equivalence prescribe its determinant to cancel both $\det A_i$ and the ratio of target and source basis determinants. This is always possible by changing the first complementary coordinate. Thus the mixed comparison on the supports is exact and every transporter lifts deterministically. For each positive $c_i$ the multiplier on the stabilizer order is

$$
q^{t_i c_i}
\begin{cases}
|\mathrm{GL}_{c_i}(q)| & \text{in an ordinary mode},\\
|\mathrm{SL}_{c_i}(q)| & \text{in a special mode}.
\end{cases}
$$

These numbers may be large but have polynomial bit length and are computed without advice.

**Variable order.** Among the supported dimensions equal to one, special factors are trivial. Combine all $j>0$ ordinary factors of dimension one into a single scalar factor acting by their product. This is surjective with kernel of size $(q-1)^{j-1}$, another explicit order multiplier. A scalar lifts by placing it in the first factor. If no nontrivial factor remains, equality is deterministic.

Sort the supported dimensions larger than one as $u_1\ge\cdots\ge u_k$. Conciseness gives $t_i\le\prod_{j\ne i}t_j$, so $k=1$ is impossible. For $k\ge2$, writing $D=\prod_i t_i$,

$$
u_1^2\le D,\qquad
\sum_{i=2}^k u_i^2\le (k-1)u_2^2
\le \frac{k-1}{2^{k-2}}D\le D.
$$

Including the possible scalar, the log order of the reduced ambient group is at most $(2D+1)\log_2 q=O(L)$. This covers $k=0$ too. The same estimate up to absolute constants holds for exchange. The reduction has polynomial cost in the original length, including every deterministic order multiplier. It does not require small characteristic or a fixed field size.

Now use the short-advice theorem with $s=n$ and $R=O(1+v\log(v+2)+L)$. A single maximum bound suffices over all formats and fields. Polynomial bounds on the parameters may be encoded in the advice in $O(\log(n+2))$ extra bits, with fixed polynomial clocks on all guesses. Direct cases, including malformed queries, use fixed deterministic answers. This proves the theorem. $\square$

## Smaller random seeds and oracle computations

**Corollary 1.** For any fixed $c>0$ the deterministic transcript has the public-coin Poisson law of mean one to total variation error $n^{-c}$ using only

$$
O\big(v\log(v+2)+L+\log^2(n+2)\big)
$$

random bits. For a single GI instance on $v$ vertices in adjacency encoding this is $O(v\log(v+2))$. For dense TI it is $O(n)$, including general rectangular formats and varying order. This version concerns deterministic answers. The [longer-seed theorem](Isolation.md) also specifies a joint law for transporters and allows exponentially small error.

**Proof.** Substitute the reduced groups in Section 7 of [Short advice](Advice.md). Projection and recovery of the deterministic answers cannot increase total variation. $\square$

**Corollary 2.** Suppose instead that the original oracle machine makes at most $a=a(n)$ binary guesses on any path and has at most $d=d(n)$ accepting paths, with $a,d$ polynomial. With $s=n+a+2$ one advice string of length
$$
O\big(s\log(s+2)+v\log(v+2)+L\big)
$$
gives between one and $B(n+\lceil\log_2\max(1,d)\rceil)$ copies **per accepting path**, and none for any other path. In particular unambiguous oracle computations retain the same linear cap in the original input length.

**Proof.** Regard the original padded choices as part of an input of length $n+a$ and reject noncanonical padding. Run the short-advice proof up to and including the transcript tree, before Lemma 3 there. By the same union bound there is a common seed leaving $P(1\pm s^{-2})$ words for exactly the true transcript of every input and choice string. Reject simulations of rejecting paths. In the unambiguous case there are now at most $2^n$ nonempty sets, irrespective of $a$. Apply Lemma 3 with parameter $n$ rather than $s$. The common $P$ is still polynomial in $n$ and at least $n^5$. The proof of Lemma 3 only uses these bounds and $F/P=1\pm O(n^{-2})$ for initial size $F$. This gives the stated cap for $d=1$.

For larger $d$ there are at most $2^n d$ such sets. Increase the parameter of Lemma 3 by $\lceil\log_2 d\rceil$, with no need to identify or rank the nonempty sets algorithmically. One may replace $d$ by $\min(d,2^a)$ here. This proves the claim by the same union bound. $\square$

**Tally version.** For each machine in Corollary 2 a fixed tally set $A\subseteq\{1\}^*$ suffices, with an actual $\mathsf{FewP}^A$ bound on all inputs. Encode the advice bits at unary lengths given by a polynomially bounded injective pairing of the input length with the bit position, using a length field and padding. Read the entire block before guessing anything. The block depends only on length. More strongly one tally set suffices for **all** such machines by including a machine index in the pairing and choosing good advice separately for each qualifying machine. No effectiveness of this tally set is required. Thus for a single $A$,
$$
\mathsf{UP}^{\mathcal O}\subseteq\mathsf{FewP}^A(O(n+1)),\qquad
\mathsf{FewP}^{\mathcal O}\subseteq\mathsf{FewP}^A .
$$
For a different uniform bound using every polynomial-time random oracle see [Isolation, Corollary 4](Isolation.md). Neither simulation removes the auxiliary resource.

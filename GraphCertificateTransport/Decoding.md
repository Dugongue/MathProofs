# Recovering a sparse signed population from central quotients

A one-bit gap encodes a decision. We show how to retain a polynomial list of answers even with adversarial errors, using only quotients by **one central element at a time**. The arithmetic is modulo three and the group itself has order a power of two. The counting queries need not be easy.

Let $d(x)$ for $x\in\mathbb F_2^l$ be the difference of two polynomial-time witness counts, reduced modulo three. Instance parameters are implicit. Suppose at most $s\ge1$ values are nonzero, where $l,s$ are polynomially bounded and known. Neither unsigned count needs to be small or sparse.

**Theorem 1.** Fix $a\ge3$. In deterministic polynomial time construct one finite group $W$ of class at most two and exponent dividing four by a presentation, central elements $z_0,\ldots,z_l$ of order dividing two, and a nonadaptive polynomial list of products $z$ of these elements. The answers
$$
                \nu_{2^a}(W/\langle z\rangle)\bmod 3
$$
determine the entire support and the values of $d$ in deterministic polynomial time, even if up to a fraction $1/(65536s)$ of the list entries have arbitrary errors. Positions in the list count with multiplicity.

The dependence on $s$ in this error fraction is optimal up to a constant for the underlying hyperplane measurements. The proof uses isolation by linear maps and decoding over small fields. Compare [Cheraghchi and Indyk](https://arxiv.org/abs/1504.07648) for nonadaptive sparse Walsh recovery with real-valued approximation guarantees.

## The measurements

Make a circuit with inputs including the explicit label $x$ that counts the positive predicate once and the negative predicate twice, using disjoint tags and zero padding. At each $x$ its count is $d(x)$ modulo three. Apply [Prime powers, Theorem 1](PrimePowers.md) with $p=2$ and modulus three. In the dual space $Z$ take $z_0$ to read $M_{00}$ and $z_i$ to read $M_{0i}$ at the corresponding label wire.

Killing $z_0^\epsilon\prod_i z_i^{u_i}$ keeps precisely the lines with $u\cdot x=\epsilon$. The abelian term vanishes modulo three. Subtracting the answer for one from the answer for zero therefore measures
$$
                F(u)=\sum_x d(x)(-1)^{u\cdot x}\in\mathbb F_3 .
$$

## Isolating each label separately

Assume $l\ge1$, adding a forced zero bit if needed. Let $B=2^b$ be the least power of two at least $16s$. Take a binary extension field $K$ of size the least power of two at least $16s(l+1)$. Write $P_x(T)=\sum_{i=1}^l x_iT^{i-1}$ and let $\pi$ be projection to $b$ binary coordinates of $K$ in a fixed basis. Use all the binary linear maps
$$
          h(x)=\pi(\beta P_x(\alpha)),\qquad \alpha,\beta\in K .
$$
Here and below frequencies on a binary coordinate space use its usual dot product. The construction is uniform since even trial division to find a defining irreducible polynomial takes polynomial time in the field cardinality.

For any fixed $x$, the proportion of maps that put a **different** support member in its bucket is at most
$$
          s\big((l-1)/|K|+1/B\big)\le 1/8.
$$
Indeed each difference has at most $l-1$ roots, and at a nonroot the varying multiplier is uniform before projection. The estimate applies to absent labels too.

For a second index $(t,v)$ with $t\in K$ and $v$ a binary linear functional on $K$, write $w_{t,v}\cdot x=v(P_x(t))$. For each $h,t,v$ measure the $B$ values $F(h^T u+w_{t,v})$ for all binary $b$-vectors $u$. Call this a row.
Walsh inversion of the row gives one value for each bucket $y$,
$$
 \frac1B\sum_u(-1)^{u\cdot y}F(h^T u+w_{t,v})
          =\sum_{x:h(x)=y}d(x)(-1)^{v(P_x(t))}.
$$
This holds in $\mathbb F_3$ by orthogonality since $B$ is invertible there.

## Decoding and voting

Each row uses $2B$ answers. Thus fewer than $1/1024$ of the rows contain any error, since $B<32s$. For all but at most $1/16$ of the maps $h$, the fraction of bad rows for that map is at most $1/64$. Call these maps good.

For each map and each bucket, try to decode a single pair $(x,\sigma)$ with $\sigma=\pm1$ as follows.

1. For each $t$ compare the received bucket values over $v$ with every word $(\sigma(-1)^{v(A)})_v$ for $A\in K$ and $\sigma=\pm1$. Take a closest pair, resolving ties by a fixed order. Distinct words differ on at least half the entries, by linearity.
2. Take the majority sign. Recover a polynomial of degree below $l$ agreeing with the selected $A$'s except at most $|K|/8$ times. Discard failures and nonbinary polynomials. Check the decoded $x$ hashes to this bucket and that the full signed word over $(t,v)$ differs from the received values on at most $1/64$ of the positions. Vote for this pair only if all checks pass.

For the polynomial step set $D=|K|/8$. Solve the linear equations $Q(t)=E(t)A_t$ with $E$ monic of degree $D$ and $\deg Q<D+l$. If the desired polynomial $P$ exists, take $E$ vanishing on all errors and $Q=EP$. Conversely for any solution $Q-EP$ has at least $|K|-D>D+l-1$ roots when such $P$ exists, so division recovers it. Verify the result explicitly.

For a good map, an isolated nonzero entry gives the true pair. At most $1/16$ of the $t$'s can have error rate at least one quarter, so the inner comparison succeeds at all other positions. Empty buckets make no votes on good maps because their genuine words are zero. Retain pairs voted for by strictly more than half of all maps, counting at most once per map. For each label separately, at least $1-1/8-1/16$ of the maps are good with no other support label in that bucket. They supply the correct vote for a present label, and no vote for an absent one. Checking the hash address prevents a vote for that label from any other bucket. Only polynomially many candidates are ever listed. This proves the theorem.

**Distance comparison.** Take any list of hyperplane sums. Let $H$ be a binary subspace of size $s'$ equal to the largest power of two at most $\min(s,2^l)$, with $s'\ge2$. For each nontrivial character $\chi$ of $H$ consider the signal $\chi$ on $H$ and zero elsewhere. A hyperplane sum can distinguish this signal from zero only if the defining character restricts to $\chi$, by orthogonality and zero total sum. Each measurement does this for at most one of the $s'-1$ choices. Hence for some signal a fraction at most $1/(s'-1)$ of answers distinguishes it from zero. This bounds the worst-case distance even with repetitions.

## Isomorphism and certificates

Take a polynomial-time deterministic computation using GI queries, with a fixed-length padded record of its complete transcript and desired output. By [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002), GI has a GapP indicator, meaning a difference of two witness counts exactly equal to its decision bit. For a proposed record replay the computation, check consistency of all deterministic data and multiply the indicator for each proposed yes and its complement for each proposed no. Wrong records have weight zero and the correct one has weight one. Products of polynomially many such differences are differences of counts by choosing a signed term in each factor and sorting the resulting paths by sign.

Thus $s=1$ suffices, including for a deterministic stabilizer table and the lexicographically first isomorphism or a failure symbol. To obtain these by GI queries, individualize matched prefixes and query each possible next image. On self-comparisons do so with each earlier point fixed, recording a least representative for every possible next image. The successive coset decompositions generate the full group and the product of the orbit sizes gives its order. Colors can be removed by attaching three paths of lengths $1,2,3+i$ at each original vertex of color $i$ using consecutive positive color labels. Degrees distinguish original vertices and path lengths record colors.

More generally let an explicit verifier have polynomially many score levels, with at most $s$ witnesses on the highest occupied level. The following variant requires **no uniqueness at the top**. Add a bottom sentinel with a fresh encoding so there is always an occupied level. Let $c_i$ count row $i$. Define
$$
 B(z)=1-\prod_{t=1}^s(1-z/t)
      =\sum_{j=1}^s(-1)^{j+1}\binom zj .
$$
The equality follows from the alternating binomial identity, or agreement at $0,\ldots,s$. Use the right side over the integers. The indicator of a particular labeled word $(i,w)$ at the highest occupied row is exactly
$$
         [w\text{ valid at }i]\prod_{j>i}(1-B(c_j)).
$$
Empty higher rows give one, and a nonempty top row kills every lower candidate. The binomial terms count increasing lists of distinct witnesses. The product is GapP even for polynomial $s$ and arbitrarily populated lower rows. Theorem 1 therefore recovers **every** top witness from the indicated noisy measurements. This applies separately to ordinary or special-linear tensor isomorphism given the proposed polynomial-range maximum presentation for that problem, with $s=1$ for a unique maximum. No such presentation is needed for GI.

There is also an unconditional application on each [tensor promise of Theorem 1](Tensor.md). Put the accepting words of that verifier into one row above the sentinel. The list recovers all the feasible projected cosets recorded by the verifier, or the failure symbol. This uses no additional hypothesis about maxima.

If a total unambiguous polynomial-time function supplies the answer list within the stated error rate, deterministic decoding preserves its one successful path. For the GI transcripts this suffices for both UP and coUP. The same holds for a maximum presentation on its promised inputs. If instead a single verifier supplies polynomially many successful records, at least one and **each** within the error bound, the analogous conclusion is FewP and coFewP. Separate ambiguous proofs for individual answers are insufficient for this argument, because their multiplicities would multiply. The deductions are sufficient conditions. The unconditional content of the measurement theorem is construction and decoding, with no algorithm assumed for computing the residues themselves.

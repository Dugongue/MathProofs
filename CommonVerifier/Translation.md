# Two accepting sets separated by one translation

The only positive integer that is both a power of two and a Mersenne number is one. A common verifier for the two restrictions is therefore precisely a UP verifier. Here we bring the two accepting sets into one binary space. They agree exactly after a translation and the correction of **one point**. The translation is unique, carries the entire highest-scoring word, and has exponentially small overlap competitors. The construction does not require recognizing that word.

## 1. Statement

Suppose a polynomial-time relation on $m$-bit words has polynomially bounded integer scores $0,\ldots,s$, with $m,s$ bounded by polynomials and computable from the input. It has no valid word on negatives. On positives it has a unique word $w_*$ of highest attained score $j$. There is no bound on lower multiplicities. Use canonical padding throughout.

**Theorem.** For any polynomial precision $r\ge 2$, two polynomial-time membership tests on the same polynomial-length strings define disjoint sets $A$ and $M$. Both are empty on negatives. Write $B=M\cup\{0\}$, where $0$ is the all-zero string. On positives,
$$
 |A|=2^{p_j},\qquad |M|=2^{p_j}-1,\qquad
 A=B\oplus u_*,\qquad u_*=u(j,w_*).
$$
Here the exponents can be made prime, and $u(i,w)$ simply writes a marker and $w$ in block $i$ of an otherwise zero string. In particular
$$
 A\setminus(M\oplus u_*)=\{u_*\}.
$$
For **every** other binary shift $v$, including shifts outside the record format,
$$
                |A\cap (B\oplus v)|\le 2^{-r}|A|.
$$
Moreover two deterministic polynomial-time decoders, on a uniformly selected word of $A$ and of $B$ respectively, each recover $(j,w_*)$ with error at most $2^{-r}$. The conclusions concern uniform measures as mathematical distributions. The theorem does not supply an efficient unconditional sampler.

Here and below $\oplus$ denotes bitwise exclusive-or. The construction puts **all** valid row markers in $A$, including those of losing rows. The single leftover is characterized by its action on other strings.

## 2. The two sets

Use $s+1$ ordinary blocks of $m+1$ bits each, writing $(1,w)$ for an occupied block. Set aside a separate area for either a blank or one tagged triple $(i,w,k)$ with $0\le k<2^{p_i}$. Besides the fixed-width index bits of $k$, include their pairwise products in separate positions, using zero extension to the largest index width. Require exact products, canonical parsing and zero padding. A nonblank triple has a presence bit. Denote the vector with that triple and all ordinary blocks zero by $f(i,w,k)$.

Begin at $A_{-1}=\varnothing,\ B_{-1}=\{0\}$. At stage $i$ write $A'=A_{i-1}, B'=B_{i-1}$. Reserve one distinct index of the new range for each element of the **tagged disjoint union** of $A',B'$. Denote the remaining indices by $I_i$. Section 3 implements this reservation by a local membership test.

Retain $A',B'$ in their respective sets. For every valid $w$ of score $i$, put $u=u(i,w)$ and add the following sets.

| Add to $A_i$ | Add to $B_i$ |
|---|---|
| $B'\oplus u$ | $A'\oplus u$ |
| $\{f(i,w,k)\oplus u:k\in I_i\}$ | $\{f(i,w,k):k\in I_i\}$ |

Earlier objects have block $i$ zero and no tag of row $i$. The first line occupies block $i$ but has no new tag. The second has the new tag, specifying $w$ even on the right. These observations prove disjointness within each set and across the two sets by induction. All higher blocks of the objects produced up to this stage are zero. Only $B_i$ contains the origin. At the end take $A=A_s,\ M=B_s\setminus\{0\}$.

On negatives all stages are inactive. On positives the last active stage adds contributions from just one word. Translation by its marker exchanges the old and new copies across the first line and matches the two new tagged sets across the second. This proves exact translation. Both sizes at that stage are
$$
          |A'|+|B'|+|I_j|=2^{p_j}.
$$
No regularity at earlier stages was used. Every nonblank ordinary singleton marker in $A$ with no tag arises by translating the origin for its own record.

## 3. Size and verification

Ignore the redundant product bits in the encoding of an old object as an index. With the side bit, all ordinary blocks, a tag flag, a row number, a word field and the old index field, this takes at most
$$
 L_i=2+(s+1)(m+1)+\lceil\log_2(s+2)\rceil+m+p_{i-1}
$$
bits, with $p_{-1}=0$. Use fixed positions and canonical zeros on unused fields. Encode into the low $L_i$ bits and require zero high bits. Choose
$$
                      p_i\ge L_i+r+4.
$$
This costs only additive growth in the required lengths. Polynomially bounded primes can be chosen by taking $s+1$ sufficiently separated primes, for example by the [spacing bound](../IsomorphismAndRestrictedCounts/Targets.md). More explicitly, take the required minimum gap $g=L_0+r+4$. Among the first $(s+2)(g+1)$ primes, discarding primes below $g$ and greedily skipping those less than $g$ beyond each choice leaves at least $s+1$ choices. These primes have polynomial magnitude by the prime number theorem and may be tested by trial division.

A putative reserved index first has to decode canonically, including the earlier row limits. Restore the product bits directly. Then test membership in **one** old set as specified by its side bit. If either test fails the index belongs to $I_i$. Membership at a stage rejects data from higher rows, then checks the new tag first, the occupied current block second and the retained case last. The new tag case tests the record, its required ordinary blocks and index availability. The occupied block case tests the record and removes its marker, switching sides. In any case at most one recursive call to the preceding stage occurs, even when the call is complemented. This bounds time and string length by polynomials. The product bits need never be encoded recursively inside the next index.

## 4. Separation

At the last active stage let $D=|A'|+|B'|\le 2^{L_j}$ and $N=2^{p_j}$. Each side has $N-D$ tagged points of this last stage. Reading the tag succeeds on all of them. An overlap for a wrong shift can use at most $2D$ pairs with at least one point outside these two large sets.

For two new tagged points to overlap under $v$, their indices $k,l$ must satisfy
$$
             f(j,w_*,k)\oplus f(j,w_*,l)=v\oplus u_*\ne 0.
$$
In particular $k\ne l$. Put $a=k\oplus l$ and choose a position $t$ with $a_t=1$. For each other bit $h$ the product difference at $(t,h)$ is
$$
        k_t k_h + l_t l_h = k_h + a_h k_t + a_h
        \quad\text{in }\mathbf F_2 .
$$
Thus a choice of $k_t$ forces all other bits. There are at most two ordered pairs for a given nonzero difference. The overlap is at most $2D+2\le 2^{-r}N$, as claimed. In particular the construction gives uniqueness among all translations, independently of any promise about how a competing shift is encoded.


## 5. What can test the shift?

On a positive input membership of a proposed marker in $A$ is only a first check. Define its number of failed translations by
$$
              D(v)=|\{z\in B:z\oplus v\notin A\}|.
$$
The correct value is zero. Every wrong shift has $D(v)\ge (1-2^{-r})2^{p_j}$. More specifically, after checking a valid score-$i$ marker, we can use the threshold
$$
                    L(i)=(1-2^{-r})\,2^{p_i}.
$$
Any proved upper bound **strictly below** $L(i)$ certifies the answer, since $i\le j$. This still works if a wrong marker ties another losing word. There is no need to know $j$ to perform the check.

An equivalent experiment is to draw one uniform binary string of the ambient length, condition on membership in $B$, and check its translate for membership in $A$. Completeness is one, and false acceptance under any wrong shift is at most $2^{-r}$. On negatives no proposed marker passes the first check. Conditioning may have exponentially small probability. The [squared norm method](Bounds.md) instead gives ordinary polynomial-time arithmetic tests for the threshold with no sampling, on specified domains.

For a more precise distributional statement, the entire best word is a common answer obtainable at either side. Draw a uniform element of $M$ on a positive instance. Removing the origin from $B$ only increases the fraction in the last new tagged set. Thus the same decoding guarantee holds even without the extra point on the Mersenne side. In the exact coupling outside the exceptional point, $z\mapsto z\oplus u_*$ is a bijection from $M$ to $A\setminus\{u_*\}$. On the last tagged sets both decoders agree for every paired word.

## 6. Applications to graph and tensor comparison

For GI take a canonical table of a subgroup of the source automorphism group and attach the least comparison in one right coset of that subgroup. Score by the integer part of the binary logarithm of the subgroup order. A proper subgroup has index at least two. The full group has one table, and on a positive input its sole comparison coset has one least element. For the verification of the table and coset see [Counts, §1](../IsomorphismClassMap/Counts.md). For ordinary and determinant-one comparison of dense tensors over explicit finite fields, use the [full-order theorem](../TensorUniqueMaxima/FullOrder.md) with its [stated model and dependencies](../TensorUniqueMaxima/Maximum.md). A proper divisor loses at least one score unit and the full-order record has exactly one successful attachment. These tensor applications are conditional on that earlier argument. The translation theorem itself needs only the stated abstract hypothesis.

It follows that one can arrange the two count restrictions for each comparison, with a common exponent and a single translation. The translation recovers the full-order certificate and its comparison attachment. This holds also for a conjunction of polynomially many such comparisons in any mix, by concatenating the records and adding their scores. The only way to achieve the largest sum is to maximize every term.

There is a useful extension for overlapping alternatives. Consider a polynomial list of comparisons. A word chooses a subset of the indices, supplies positive records on those indices, and must satisfy a fixed monotone Boolean test on the subset. Give each selected index a contribution of one plus its score. The full set of true indices with their best records strictly beats every other choice. If that set fails the test there are no words. The empty subset has one encoding. Thus the translation on a positive input recovers **all true indices and all their winning records**, even when one true index would already suffice for acceptance. This includes any polynomial-time monotone truth table on the comparison bits.

One may also apply this construction to the [reciprocal relation](../ReciprocalComparison/Matching.md) by using scored incident edges as the starting words. The translation then identifies the mutually preferred neighbor. The two auxiliary accepting sets need not themselves be undirected edge relations.

## 7. Scope of the common-verifier conclusion

A polynomial-time test certifying the correct shift on every valid positive input, with at most one successful certificate for that shift, would give UP. Guess the shift and that certificate, checking the marker first. The translation theorem does not furnish such a test on unrestricted inputs. It improves the relation between the entire accepting sets while isolating the remaining universal equality to be checked. In particular merely knowing both cardinalities, or seeing one successful pointwise translation, is insufficient for the argument.


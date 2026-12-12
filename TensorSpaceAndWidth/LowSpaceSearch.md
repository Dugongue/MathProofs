# Square-root tensor search with polynomial working space

**Research draft.** Fix a finite field $k=\mathbb F_q$ and let $M=(q^n-1)/(q-1)$. Consider the following comparison problems.

* Ordinary three-tensors of side $n$ under independent invertible changes in the three distinguished modes.
* Homogeneous cubic polynomials, symmetric trilinear forms, or alternating trilinear forms on $k^n$, each under a single invertible change of variables.

**Theorem.** There is a randomized algorithm with polynomial working space that, on **every** input pair, lists all isomorphisms with probability at least $1-q^{-n}$. All maps printed are genuine, without duplicates, even on a failure. For a uniform first input $A$,
$$
 \mathbb E_A\max_{A'\simeq A,\,B} \mathbb E_{\rm coins} T(A',B)
             \le \sqrt M\,\operatorname{poly}_q(n).
 \tag{1}
$$
The presentation and target can be chosen after seeing the source. The random bits of the algorithm are private. Output is streamed. The algorithm uses no random oracle or external storage. The ordinary result includes uniform $n$-dimensional spaces of $n$ by $n$ matrices under left-right equivalence, in arbitrary bases.

The space saving comes from a pseudorandom walk on an implicit list. Two issues are specific to this application. Repeated keys may signal automorphisms, and an unusually sparse list may make the walk ineffective. We use a second walk to test for automorphisms and charge sparse instances to a deterministic search.

## 1. A walk on an implicit list

We use [Lyu and Zhu, §4, Lemmas 3 and 4](https://arxiv.org/pdf/2210.07534#page=14) on pseudorandom walks for element distinctness. Here is the precise consequence needed. For a list of $L$ values $a_i$ from a polynomial-sized alphabet in $L$, put
$$
             F_2=\sum_y |\{i:a_i=y\}|^2 .
$$
Pad to a power of four by distinct fresh symbols if necessary, using $L$ for the padded length. From a short seed choose their hash $h$ from values into positions or a stop symbol, and a uniform starting position. Follow $i\mapsto h(a_i)$ to termination or repetition of a position. For the set $R$ of distinct positions visited, their estimates at $\frac12\log_2 L$ levels give
$$
 \mathbb E |R|\le C\sqrt L,\qquad
 \Pr[u,v\in R]\ge c/F_2\quad(u\ne v)
 \tag{2}
$$
for positive absolute constants. The first estimate follows by summing their one-vertex bound. The hash checks successive independent levels and takes the first defined value. A level independently in the limited-independence sense uses a fair defined bit and a uniform position, with independence order $20\log_2 L$. Thus the seed and evaluation cost are polynomial in $\log L$. For example evaluate a random low-degree polynomial over a binary extension and project its output bits. The extension can be constructed in polynomial time in the bit length by successive quadratic extensions, using an element of absolute trace one for $X^2+X+a$ at each stage. Such an element is found by testing a basis since the trace is a nonzero linear functional. Round the extension degree up to a power of two.

For polynomial-bit keys in the original problem, first hash to $\lceil 4\log_2 L\rceil$ bits by an independent random binary matrix, with separate tags for unmatched positions. With probability $1-O(L^{-2})$ this is injective on the keys used in the list, by a union bound. Apply (2) conditionally on this choice. Each independent trial resamples both the preliminary binary matrix and the walk seed. Test the original keys before using a match. All lengths, keys and list entries below can be computed with polynomial working space.

Here is why one walk suffices with constant probability when the desired unequal-position pairs with equal values number at least $\eta F_2$ for constant $\eta>0$. There is at most **one** unordered pair of distinct positions in $R$ with equal values. If the earlier and later positions have equal values then their common successor is defined, since the earlier one was followed. The later one is last before a repeat and the earlier one is the unique earlier predecessor of the repeated position. Consequently the pair events in (2) are disjoint for equal-value pairs. Sum their probabilities, and cap the walk at a sufficiently large constant times $\sqrt L$, losing at most half the resulting constant by Markov's inequality.

The walk requires no table of past positions. Use tortoise and hare cycle detection, treating a stop as termination. If a cycle is found, find its first position and length by resetting one pointer to the start and then traversing the cycle. If the initial path is nonempty, recompute its last position and the cyclic predecessor of the entry, the only possible pair. A pure cycle or a terminating path has no such pair. These operations take $O(|R|)$ evaluations. Cap the total evaluation count correspondingly. This proves the constant-probability assertion with polynomial workspace and a hard time bound per trial.

## 2. From one collision to all maps

At every successful projective point let the key be the least ordinary key of its records. Keep enough data to regenerate witnesses. The following properties suffice.

1. Transporters preserve success and the key. A match across two points yields the entire set of transporters carrying the first point to the second, by comparing just the occurrences of that key. In fact one fixed source occurrence suffices if all matching target occurrences and the indicated scalar choices are tried.
2. A known small subgroup of scalar automorphisms fixes all projective points. It is easy to enumerate and to test whether a map is in it.

Use an implicit list of $M$ positions per input. Assign a private value tagged by side and index to each unsuccessful position. Add the padding of §1. If the objects are isomorphic, each successful key of multiplicity $r_i$ occurs $r_i$ times on each side. With $L<8M$ we have
$$
                 F_2\le 8M+4\sum_i r_i^2 .
$$
The $\sum_i r_i^2$ unordered cross pairs supply a constant fraction of $F_2$ whenever at least $\delta M$ source points succeed for a fixed $\delta>0$. Thus §1 finds a match with constant probability even with large multiplicities.

Also use the walk on two copies of the source. Seek a pair giving an automorphism outside the scalar subgroup, regenerating the pointed transporter set to check this. Suppose such an automorphism exists globally. At any key of multiplicity $r_i\ge2$, the $r_i(r_i-1)$ cross pairs with different points all give nonscalar automorphisms. At a singleton key every automorphism fixes that point, so the lone cross pair reveals a nonscalar automorphism as well. Thus at least $\frac12\sum_i r_i^2$ cross pairs work. This proves a constant success probability for this second task under the same density hypothesis. One need not know the automorphism group or the multiplicities in advance.

Here is the algorithm, using a constant $\delta$ small enough that typical sources have at least $4\delta M$ successful points.

* Estimate the successful fraction by independent uniform probes. One can sample from a power-of-two padding of size below $2M$, count unused positions as failures, and multiply the sample mean by the known ratio of padded length to $M$. With $O_{\delta,q}(n)$ samples the absolute error exceeds $\delta$ with probability below $q^{-3n}$ by the bounded-variable tail bound. If the estimate is below $2\delta$, use the deterministic completion in §4.
* Run the automorphism test. On finding a nonscalar automorphism, use the same completion. Otherwise run the cross-input test. Each test uses $O_{\delta,q}(n)$ independent trials, with failure probability below $q^{-3n}$ whenever the density is at least $\delta$ and there is a desired pair as above.
* On a match, return a verified transporter composed with all members of the source scalar subgroup. Otherwise return the empty set.

On an accurate density estimate, passing the first step ensures the required density. Either the second step invokes exact completion or, except for the walk failure probability, only the scalar subgroup remains and one match suffices. A union bound proves the error guarantee on every pair. Even an erroneous estimate or missed collision cannot create a false map. We use exhaustive comparison in bounded dimensions.

## 3. Keys and their density

### Ordinary tensors

Use [the trace contraction record, §§1, 4–5](../ExactAverageTensorSearch/GramConsequences.md). For an injective pencil $A$ and invertible slice $A(x)$, normalize the image by left multiplication by $A(x)^{-1}$. Require the trace pairing on this space to be nondegenerate. In a basis $A_i$ with Gram matrix $G$, take the matrix $\sum_{ij}(G^{-1})_{ij} A_i A_j$ and its orthogonal projection to the space. Require them to generate the full matrix algebra. The multiplication matrices in a canonical ordered word basis, together with the normalized space expressed in that basis, give the key.

The ordered pair is intrinsic under conjugacy. A matching word basis determines the conjugator up to a scalar, since the centralizer of the full algebra is scalar. The anchors determine the remaining maps up to the two nonzero scalar choices. Thus the key has the full pointed property in §2. The scalar subgroup consists of triples with product one in trilinear coordinates. The cited empirical estimate gives a fixed positive density except on probability $q^{-n+O_q(\log(n+1))}$, and nonscalar stabilizers occur with probability $q^{-\Omega(n^2)}$. Key evaluation takes polynomial time.

### Forms

Use the records of [fixed-field form search, §§1–5](../FixedFormsWidthsAndMeasurements/FixedForms.md). They are based on a kernel of fixed dimension at the first point and two flags of subspaces of its quotient and dual. Every possible marked basis is tried, or determined by the marked data, and the key is the original form expressed in the resulting basis with a representative of the marked point first. Equal keys give a map by matching bases. For any given transporter, the image of a fixed minimizing occurrence is among the minimizing target occurrences. There are only boundedly many occurrences per point for fixed $q$, and the computations are polynomial. Use all scalar maps preserving the original input as the scalar subgroup. For polynomials, verify equality on the original coefficients, including in characteristics two and three.

We need a quantitative version of the density estimate. The probability of having fewer than a fixed positive fraction of successful points is at most $q^{-n+O_q(\log(n+1))}$. Here are the details of the exponent in the cited proof.

* For one candidate pair of independent marked lines, and for two such pairs on four independent lines, condition on the incidence equations and expose the entries with at least two marked indices. After removing the forced kernel positions, the cross rows into the unmarked coordinates have full row rank except with probability $q^{-n+O_q(1)}$, by testing the bounded number of nonzero linear combinations. The remaining independent square blocks have sizes $n-O(1)$ after the Schur reductions of §2 there. For any of the fixed admissible nullities the product formulas there differ from their parity-appropriate limits by $O_q(q^{-n})$. Indeed the Gaussian numerator factors and the omitted nonsingularity factors have total deviation bounded by the corresponding geometric tails starting at $n-O(1)$. In the symmetric case both parities have the same limit at fixed nullity. In the alternating case the reductions preserve parity. The separate nonzero diagonal tests use independent entries.
* Hence for the number $Z$ of pairs satisfying the incidence and rank tests, four independent lines contribute at most $(\mathbb EZ)^2(1+O_q(q^{-n}))$ to the second moment. Rank-three configurations cost at least $2(n-3)$ equations on the complementary positions and rank-two configurations at least $n-2$, so together they contribute at most $q^{n+O_q(1)}$. Since $\mathbb EZ=\Theta_q(M)$, Chebyshev gives the asserted error bound for a positive fraction of first points, using bounded multiplicity at each.
* The expansion estimate in §3 there has ample margin. For subspace dimensions $l\ge j\ge1$, $l+j\ge n-1$, the surplus in the exponent is at least $(d-1)(l-d-1)j/2-2lj$ with $d=20$ or $21$. This exceeds $2n$ for large $n$. Summation and Markov's inequality therefore preserve the claimed density bound. The nonscalar stabilizer bound is $q^{-\Omega(n^2)}$ by §5 there.

All density and stabilizer properties are invariant under changes of presentation.

## 4. Completing sparse or symmetric instances

For ordinary tensors invoke the singular-point scan and, if necessary, the simultaneous endomorphism stage of [exact average search, §§4–6](../ExactAverageTensorSearch/ExactAverage.md). For forms use a full scan with the enlarged lists of [Fourier certificates, §§4–6](../TensorThresholdsAndSearch/FormsCompletion.md) and then its simultaneous endomorphism stage if needed. We detail why these procedures can be used with polynomial working space.

Scan all points of the source for one occurrence, then compare that fixed occurrence against all points and occurrences of the target. For forms the scan can instead use all nonzero vectors with the actual vector first in each basis. Enumerate only the singular branch for ordinary tensors, with the raised cap and fixed path length from the cited proof. Each tried occurrence is equivariant in the sense that every transporter has an image occurrence tried on the target side. A match gives a verified map. Every actual transporter fixes the target index for the chosen source index. Remove local duplicates by rescanning earlier choices at that target index, which preserves polynomial space. All enumerations are loops over polynomial-size vectors, coefficient lists or bases, with polynomial-size linear systems. This scan costs at most $q^{n+o(n)}$ including local rescans, in both problems.

The cost of the scan must be charged only on calls to completion. The probability that a uniform source has low density or admits a nonscalar automorphism is at most $q^{-n+O_q(\log(n+1))}$ by §3. On all other sources an accurate estimate avoids completion, since the self test can return only a verified automorphism. Thus even under the maximum over presentations and targets, the mean contribution of the scan is $q^{o(n)}$.

For clarity, the last stage, which may be much slower, has a separate bound.

* For cubes, having no successful singular occurrence implies the rare event of the singular-point lemma with $D=32$ in the original presentation, of probability at most $q^{-32n}$. Minimize the simultaneous endomorphism dimension over twelve independent source labels. Try every target tuple and enumerate only the intertwiner spaces of matching dimension. As in §§5–6 of the cited proof, the size of the minimizing space has bounded second moment and the pencil kernel tail pays for lifting labels even on noninjective sources.
* For forms, the certificate at dimension $n$ in §§4–5 of the cited proof guarantees a successful point on the enlarged lists except with probability at most $2q^{-Dn}$ for any fixed sufficiently large $D$ with the caps chosen there. We do not compute the Fourier transform. Absence of a record implies this exceptional event. The minimizing space on fifty independent labels has second moment at most $q^{O(n)}$. Choosing $D$ as in §6 there, Cauchy–Schwarz pays for all target tuples and the entire last stage.

Both last stages use invariant upper bounds. Iterate through source tuples to retain a single minimizing tuple, then through target tuples and the individual solutions of the linear systems, checking each map. To avoid duplicate outputs require the enumerated target tuple to be the image of that fixed source tuple. Each transporter then determines the tuple and the solution, including its label map. Only polynomial space is required. This proves (1). To pass to matrix spaces, condition the uniform pencil on injectivity, which costs a bounded factor. Its image is uniform and the two ambient maps determine the label map. $\square$

## 5. Other widths

There is also a polynomial-space version for the broad range of dimensions in [Middle widths, §§1–6](MiddleWidths.md). Put $N=n^2$ and $r=\min(m,N-m)$. For uniform $m$-dimensional matrix spaces with $2\le r\le N/2$, randomized full listing in the convention of (1) takes
$$
                          q^{r/2+O_q(n)}
$$
in mean. For tensors of format $n,n,m$ with $2\le m\le N/2$ the corresponding bound holds for full listing, and for $N/2<m\le N$ it holds for decision and one witness. We give details because the fallback for noninjective pencils matters at the midpoint.

Pass to annihilators if necessary, first considering matrix spaces of dimension $r$. For $r<10^6 n$, the two- and three-label enumerations of §5 there fit $q^{O_q(n)}$ mean cost with polynomial space. Dimensions zero and one require only ordinary matrix rank for decision and a witness.

For larger $r$ choose a basis of the space as an injective pencil and apply §§1–2 here on the $(q^r-1)/(q-1)$ lines, taking the least key across all nonzero representatives of a point. Use the records in §5 of Middle widths. Each point costs $q^{O_q(n)}$ with polynomial space by regenerating candidates. Scale the number of density probes and walk trials with $r$ to bound the error by $q^{-r}$. The successful fraction is bounded below by a positive constant except at cost $q^{-r+O_q(1)}$. The nonscalar automorphism probability is also at most $q^{-r+O_q(1)}$ by the fixed-operator estimates there. Indeed the small-defect exponent before summing ambient pairs is at most $-rn/8+O(\log n)$, the other exponents are smaller for large $n$, and there are at most $q^{2N}$ pairs.

If completion is invoked, scan the entire source until one occurrence is found and scan the target as in §4 here. The $q^{r+O_q(n)}$ scan fits the mean by the preceding estimates. Absence of any record has probability at most $q^{-37r}$ by §5 there, so the twelve-label fallback with bounded second moment still fits. This yields the claimed matrix-space estimate.

For tensors condition on kernel dimension $l$ and use the result for image spaces of dimension $t=m-l$, lifting the label maps in a streaming enumeration. When $m\le N/2$ and $t\ge2$, the mean contribution is bounded by
$$
        4q^{m/2+O_q(n)}\sum_{l\ge0} q^{-l(N-2m+l)}
$$
using $\Pr[l]\le4q^{-l(N-m+l)}$ and at most $q^{ml}$ choices of lift per ambient pair. At $t=1,0$ use the direct enumeration and kernel charges of §6 there, which cost $q^{O_q(n)}$ in mean. For $m>N/2$ take only one lift. Use $\min(t,N-t)\le N-m+l$ and sum $4q^{l/2-l^2}$. All polynomial-space claims exclude the write-only output. Conditional error is at most $q^{-n}$ since the randomized branch uses effective dimension at least $10^6 n$. This proves the extension.

These are bounded-error time and space guarantees. The output stream can omit genuine maps with the stated small probability, and a no answer does not come with a deterministic certificate.

## 6. Polynomial space at the improved middle exponent

The subspace records of [Middle widths, §7](MiddleWidths.md) also admit the walk reduction. With the same ranges and output conventions as §5 here, one may replace its mean bound by
$$
                     q^{r(N-r)/(2N)+O_q(n^{3/2})}.
$$
In particular, at the midpoint this gives mean time $q^{n^2/8+O_q(n^{3/2})}$ using polynomial working space. The deterministic sorted lists of the companion result can be exponentially large.

First use annihilators for matrix spaces as needed. For $r<400 n^{5/4}$ the bound in §5 suffices. Otherwise, for the parameter $d$ of the cited §7 at width $r$, index the implicit list by **all** $d$-spaces in the domain. There are at most $4q^{d(n-d)}$ positions. Random access takes polynomial time. For instance, count completions of each pivot pattern prefix in reduced row echelon form by the column recurrence. A new pivot has one choice, and a nonpivot column after $j$ pivots has $q^j$ choices. Use the counts with the remaining number of required pivots to unrank columns successively. The counts have polynomial bit length.

At each position the recursive frame choices can be streamed depth first, storing only polynomially many field elements and loop indices. Use the least successful record. The graph normalizations commute with transport, so a specified minimizing occurrence has a matching target occurrence under every pointed transporter. Recovery allows a final affine space of shears. The walk only needs one witness or the existence of a nonscalar self map. This can be tested by a particular solution and a basis of homogeneous solutions. All solutions are invertible, and containment in the linear space of pairs of scalar matrices is a linear test. Thus regeneration of the target occurrences and these tests take $q^{O_q(n^{3/2})}$ per position in polynomial space, even on exceptional inputs. The self test also works on this action since scalar pairs preserve every marked subspace.

The cited estimate gives records at every position except on a source event of probability at most $q^{-N/2+O_q(n)}$. Use §§1–2 with $O_q(N)$ repetitions and estimation samples, choosing constants for combined error at most $q^{-2N}$. Its fast portion costs at most
$$
              q^{d(n-d)/2+O_q(n^{3/2})}
                  \le q^{r(N-r)/(2N)+O_q(n^{3/2})}.
$$
On a low density estimate or a detected nonscalar automorphism, use the **deterministic** point scan and subsequent twelve-label completion from §5 here, with no further randomized test. The probability of calling the scan is at most $q^{-N/2+O_q(n)}+q^{-\Omega(rn)}+q^{-2N}$ by the preceding bound, the stabilizer estimate and the sampling tail. The scan costs $q^{r+O_q(n)}$, so $r\le N/2$ suffices. The final stage already has negligible unconditional mean. This proves the matrix-space assertion.

For tensors use the same conditional image reduction as in §5. The function $b(t)=t(N-t)/(2N)$ changes by at most $l/2$ when the width decreases by $l$, and is invariant under taking complementary width. Hence the kernel summation costs at most a constant times $\sum_{l\ge0}q^{l/2-l^2}$ after extracting the desired bound, with zero- and one-dimensional images treated as before. The conditional error bounds remain valid. $\square$

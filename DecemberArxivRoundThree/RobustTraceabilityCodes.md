# Exact large-alphabet exponent for traceability with substitutions, erasures, and a score margin

A length-\(n\) \(q\)-ary traceability code is a set \(C\subseteq[q]^n\). A coalition \(Y\subseteq C\) can supply, at each coordinate, any symbol carried by some member. Compare unweighted Hamming agreement scores with a received word \(z\). An erasure contributes to no word's score. A nonerased symbol absent from the coalition's symbols at that coordinate counts as one substitution. This is equivalent to taking a coalition descendant, substituting at most \(e\) symbols and erasing at most \(f\) coordinates, because substitutions to other coalition symbols can be absorbed into the descendant.

Fix \(n\ge1\), \(t\ge2\), \(e,f\ge0\), and an integer margin \(a\ge1\). Require that for every nonempty coalition \(Y\) of size at most \(t\), every received word with at most \(e\) substitutions and \(f\) erasures, and every outsider \(x\in C\setminus Y\), some \(y\in Y\) satisfies
\[
 \operatorname{agr}(y,z)\ge \operatorname{agr}(x,z)+a.
\]
Let \(M(n,q,t,e,f,a)\) be the maximum possible number of codewords.

**Theorem.** With
\[
 B=(t+1)e+f+t(a-1),
 \qquad
 s=\max\!\left\{0,\left\lceil\frac{n-B}{t^2}\right\rceil\right\},
\]
we have \(M(n,q,t,e,f,a)=\Theta_{n,t,e,f,a}(q^s)\) as \(q\) tends to infinity through all positive integers. If \(s=0\), let \(r_*\) be the least \(r\in\{1,\ldots,t\}\) satisfying \(n\le e+f+r(e+a-1)\). Then the exact size is \(\min\{q,r_*\}\). If \(n=B+1\) or \(n=B+2\), the exact size is \(q\) for every \(q\). In all positive-exponent cases, polynomial evaluation codes attain the exponent. More explicitly, with \(k=n-s\), an upper bound is
\[
 M(n,q,t,e,f,a)\le\binom ns\,k!\bigl((t-1)k+1\bigr)^k q^s .
\]
The specialization \(e=f=0\), \(a=1\) recovers Chen's December result and its bound. Substitutions act in two ways: they increase the outsider's score and remove a scoring opportunity for the coalition. The factor \(t+1\) is exact. [Chen, Theorem 1](https://arxiv.org/html/2612.06173v1)

## Evaluation codes attain the exponent

For \(s=0\), a singleton code suffices. Suppose \(s>0\). Let \(Q\ge n\) be a power of two at most \(q\), with \(Q\ge q/2\), and evaluate all polynomials of degree less than \(s\) at \(n\) distinct elements of \(\mathbb F_Q\). The polynomials give \(Q^s\) distinct words, and distinct words agree at at most \(s-1\) positions.

For a coalition of size \(r\le t\), a received word with \(E\le e\) substitutions and \(F\le f\) erasures has at least \(n-E-F\) positions at which some member scores. A member therefore scores at least \(\lceil(n-e-f)/t\rceil\). The outsider agrees at at most \(r(s-1)\) positions supplied by members, plus at most \(E\) substituted positions. By the definition of \(s>0\),
\[
 n>t^2(s-1)+(t+1)e+f+t(a-1).
\]
It follows that \(\lceil(n-e-f)/t\rceil\ge t(s-1)+e+a\), which proves the required margin. For prime powers \(q\ge n\) one may use \(Q=q\) itself.

## Sunflowers through an outsider

For \(w\in C\), let \(\Gamma(w)=\{(i,w_i):i\in[n]\}\). A sunflower of words means their sets \(\Gamma(w)\) have all pairwise intersections equal to a common kernel. If the sunflower contains \(x\), its kernel is a subset of \(\Gamma(x)\) and its support is the corresponding set of coordinates.

Assume \(0<s<n\) and put \(b=(t-1)k+2\), \(k=n-s\). For each set \(S\) of \(s\) coordinates and each specified assignment on \(S\), consider its fiber in \(C\). Call a word bad in that fiber if it lies in no \(b\)-word sunflower entirely in the fiber. The sets of coordinate-symbol pairs left after removing the \(s\) fixed pairs are distinct \(k\)-sets. If there were more than \(k!(b-1)^k\) bad words in the fiber, the Erdős–Rado sunflower bound applied to these sets would give a sunflower of \(b\) of the bad words. Adding back the fixed pairs contradicts their badness. Thus the total number of words bad for at least one \(s\)-coordinate fiber is at most \(\binom ns q^s k!(b-1)^k\). For any code above the asserted bound, choose \(x\) outside these bad sets. Every \(s\)-set of coordinates then lies in the support of some \(b\)-word sunflower through \(x\). The case \(s=n\) already follows from \(C\subseteq[q]^n\). [Chen, Lemma 3 and §2](https://arxiv.org/html/2612.06173v1#S2)

Let \(L\) be the maximum support size of a \(b\)-word sunflower through \(x\), and start with a sunflower attaining it. Keep adding a sunflower through \(x\) which covers \(s\) fresh coordinates, or all remaining coordinates if fewer than \(s\) remain. This is possible by choosing an \(s\)-set containing the desired coordinates. Stop once all coordinates are covered or after \(t\) sunflowers. Write their supports as \(A_1,\ldots,A_h\), and let \(K=|\bigcup_{j=1}^h A_j|\). Either \(K=n\), or \(h=t\) and \(K\ge L+(t-1)s\).

Choose a word \(y_j\ne x\) from sunflower \(j\) so its petal \(\Gamma(y_j)\setminus\Gamma(x)\) avoids the union of the petals of earlier choices. There are \(b-1\) candidates with pairwise disjoint petals, and each earlier chosen word has at most \(k\) petal elements. Thus at most \((j-1)k<b-1\) candidates can be blocked. The chosen words are distinct since their petals are nonempty. They agree with \(x\) exactly on their respective supports \(A_j\). Outside the union of the supports, all their symbols are distinct from each other and from \(x\)'s symbol.

## Building the received word that defeats the margin

On the union of supports put \(x\)'s symbol. There the outsider scores \(K\) and member \(j\) scores \(|A_j|\). If \(n-K\le e+f\), use \(x\)'s symbol on \(\min(e,n-K)\) remaining coordinates and erase all the rest. These substitutions and erasures are permitted and every member has score at most \(K\), so the positive margin fails. This includes \(K=n\), where the word is an ordinary descendant.

Otherwise \(n-K>e+f\). Then \(h=t\). On \(e\) coordinates outside the union put \(x\)'s symbol and on another \(f\) outside coordinates put erasures. The outsider's final score will be \(K+e\). Each member can supply up to \(K+e+a-1-|A_j|\) of the remaining coordinates without exceeding the forbidden threshold \(K+e+a-1\), and each supplied coordinate then scores for that member alone. Since \(K\ge L+(t-1)s\) and \(L\ge s\), these capacities are each at least \((t-1)s+e+a-1\). Since \(n\le t^2s+B\) and \(K\ge ts\), the number of remaining coordinates satisfies
\[
 \begin{aligned}
 n-K-e-f
   &\le t(t-1)s+te+t(a-1)\\
   &=t((t-1)s+e+a-1).
 \end{aligned}
\]
Distribute them among the \(t\) members within these capacities and use the assigned symbols. The resulting received word witnesses failure of the required score margin, proving the upper bound.

## Exact sizes below and just above the positive-exponent threshold

Here the proof uses the number of coordinates shared by a word with at least one other selected word, including cases where different coordinates are shared with different words. Write \(h_0=e+a-1\), so \(B=e+f+t h_0\).

Select \(r+1\) distinct codewords for \(1\le r\le t\). For each selected word count its shared coordinates within this selection. Take an outsider \(x\) for which the count is largest, and use all the other selected words as the coalition. Let \(K\) denote its count and \(A_j\) its agreement set with member \(j\). We claim that
\[
 K\ge n-e-f-r h_0
\]
suffices to defeat the margin. Copy \(x\) on the \(K\) coordinates in \(\bigcup_j A_j\). If at most \(e+f\) coordinates remain, substitute \(x\)'s symbol or erase all of them, as in the preceding proof. Otherwise use the full budgets on coordinates outside the union. The outsider has score \(K+e\). Assign the \(n-K-e-f\le r h_0\) remaining positions to the members, at most \(h_0\) positions per member, and use the designated member's symbol at each one. Member \(j\) scores on \(|A_j|\) positions in the union and on at most \(h_0\) designated positions. Every additional score occurs at a coordinate outside the union where it shares a symbol with another member. Such positions are shared coordinates for member \(j\), disjoint from \(A_j\), and there are at most \(K-|A_j|\) of them by choice of the outsider. The member's score is at most \(K+h_0=K+e+a-1\), as required.

For use at small alphabets, if \(q\le t\) and the code contains \(q+1\) words, a repeated symbol exists at each coordinate within these words. Take a received word made from repeated symbols. Removing any one of the \(q+1\) words leaves a coalition of size \(q\) still able to supply all chosen symbols. Removing a maximum-scoring word violates the positive margin. Thus \(M\le q\) whenever \(q\le t\).

For \(s=0\), the definition of \(r_*\) ensures that the overlap claim applies to every \(r_*+1\) words even with \(K=0\). Hence \(M\le r_*\). Together with the small-alphabet observation this gives \(M\le\min(q,r_*)\). For a lower bound take \(\min(q,r_*)\) constant words, with distinct symbols. Against these words an outsider scores at most \(e\). If there is a coalition to test, its size is at most \(r_*-1\), and \(n-e-f>(r_*-1)h_0\) by minimality. Some member scores at least \(h_0+1=e+a\), proving the bound.

If \(n=B+1\) or \(n=B+2\), the same constant-word construction with all \(q\) symbols satisfies the margin because \(n-e-f>t h_0\). To prove optimality when \(q>t\), suppose the code contains more than \(q\) words. For \(n=B+1\), take any repeated pair at a coordinate and enlarge it to \(t+1\) words. The maximum shared-coordinate count is at least one, so the overlap claim applies.

For \(n=B+2\), no selection of \(t+1\) words can have a shared-coordinate count at least two. Since \(t\ge2\), if a word shared at two different coordinates anywhere in the code, it and one partner at each coordinate could be included in such a selection. Thus every word shares at no more than one coordinate throughout the code. The classes of repeated symbols at each coordinate are consequently disjoint sets of words, even across different coordinates. Regard words that share nowhere as singleton classes. There is a nontrivial class at every coordinate because the code has more than \(q\) words.

Choose an outsider and one member from one nontrivial class. If \(h_0\ge1\), complete the coalition with \(t-1\) words from distinct other classes, which exist because \(n=e+f+t h_0+2\ge t+2\). If \(h_0=0\), choose just one word from a different class. In either case, let \(r\) be the coalition size. The outsider shares exactly one coordinate with the coalition, and exactly one member supplies its symbol there. Outside that coordinate all coalition symbols are pairwise distinct. Copy the outsider on the shared coordinate, then use all \(e\) substitutions and \(f\) erasures outside it. The remaining \(r h_0+1\) coordinates can be assigned to coalition members with total capacity \(r(h_0+1)-1\ge r h_0+1\). The member sharing with the outsider has capacity \(h_0\) and every other member has capacity \(h_0+1\). With pairwise distinct symbols at these coordinates there is no collateral scoring. This defeats the margin and proves \(M=q\).
## The rest of the exponent-one range for two-member tracing

Suppose \(t=2\), and keep \(B=3e+f+2(a-1)\). At length \(n=B+3\), the exact extremal size for all \(q\) is
\[
 \max\!\left\{q,\left\lfloor\frac{n(q-1)}{n-1}\right\rfloor\right\}.
\]
At length \(n=B+4\) with \(e+f\ge1\), it is
\[
 \max\!\left\{q,\left\lfloor\frac{(n-1)(q-1)}{n-2}\right\rfloor\right\}.
\]
Together with the preceding two endpoints, these determine every exponent-one length for a two-member coalition whenever at least one substitution or erasure is allowed. When \(n=3\), \(e=f=0\) and \(a=1\), the first formula gives the known coefficient \(3/2\). [Chen, §4, with the prior length-three and length-four results](https://arxiv.org/html/2612.06173v1#S4)

For the upper bounds, assume a code larger than \(q\). A code with \(q=1\) cannot satisfy this assumption, so there are at least three words. In a selected triple, choose an outsider \(x\) with maximum shared-coordinate count \(K\). Denote the other words by \(y_1,y_2\) and their agreement sets with \(x\) by \(A_1,A_2\). Let \(w\) count coordinates where all three agree, and \(p\) count coordinates outside \(A_1\cup A_2\) where \(y_1,y_2\) agree. The coordinates with exactly two equal symbols divide into three classes according to the pair agreeing. Maximality of \(K\) implies that the class of size \(p\) is no larger than either of the other two, so \(p\le\lfloor(K-w)/2\rfloor\).

Write \(\delta=n-B\) and \(h_0=e+a-1\). If \(K\ge\delta\) the earlier overlap claim applies. When \(K<\delta\), use the \(e\) substitutions and \(f\) erasures outside \(A_1\cup A_2\) on as many coalition coincidences as possible. Copy \(x\) on its \(K\) covered coordinates. Its final score is \(K+e\), and the remaining \(2h_0+\delta-K\) positions must be supplied by the coalition. Of these, \(p'=\max(0,p-e-f)\) score for both members no matter which supplies them. Reserve those positions first. The available scores of the two members before reserving them are \(h_0+K-|A_1|\) and \(h_0+K-|A_2|\), respectively. If each is at least \(p'\), the other positions can be distributed within the leftover capacities whenever
\[
 p'\le 2K-w-\delta.
\tag{1}
\]
This is obtained by comparing total required scores with the sum of the two capacities, using \(|A_1|+|A_2|=K+w\).

For \(\delta=3\), a triple with \(K=2,w\le1\) always gives an attack. Indeed \(p\le1-w\), so (1) holds. If \(p'=1\), then \(p=1\) and \(w=0\), which force \(|A_1|=|A_2|=1\), so the individual capacities suffice. A word with two shared coordinates yields a triple of maximum shared-coordinate count at least two. In a robust code the only remaining possibility for such a triple is \(K=w=2\). If every codeword has the same two symbols on those coordinates, pigeonholing at a third coordinate in the code larger than \(q\) yields a pair that shares at least three coordinates, contrary to the overlap claim. Otherwise choose two of the three words and one that differs at one of those coordinates. This new triple has maximum count at least two and \(w\le1\), also impossible. Thus every word shares at most one coordinate anywhere in the code.

We now count and construct codes having this last property. Write \(v=|C|\) and assume \(v>q\). At coordinate \(i\), if \(m_i\) words belong to repeated symbol classes, the saving in the alphabet size is at most \(m_i-1\). To fit \(q\) symbols we need \(m_i\ge v-q+1\). The sets of these words are disjoint over coordinates, so \(\ell(v-q+1)\le v\) for a code of length \(\ell\). Conversely, whenever this inequality holds, choose disjoint sets of \(v-q+1\) words, one per coordinate, and assign one common symbol to its set and distinct private symbols to every other word at that coordinate. Exactly \(q\) symbols are used. Use \(\ell=n\) for the upper bound at \(\delta=3\). For the construction at \(\delta=3\), any code with this property works, since the outsider can score at most \(e+1\) and one of the at most two members scores at least \(\lceil(n-e-f)/2\rceil=h_0+2\). This proves the first formula.

For \(\delta=4\) and \(e+f\ge1\), a triple with \(K=3,w\le2\) or \(K=2,w=0\) gives an attack, since \(p\le1\) and we have \(p'=0\) in (1). A triple with \(K\ge4\) already fails by the overlap claim. Therefore no pair can share three or more coordinates. If a pair shares exactly three, either use a third word differing within those coordinates to obtain \(w\le2\), or every word shares the three coordinates. In the latter case pigeonholing at a fourth coordinate gives a pair sharing at least four.

If a pair shares exactly two coordinates \(i,j\), every other word must agree with that pair's symbol at \(i\) or at \(j\). Otherwise that triple has \(w=0\), and its maximum \(K\ge2\) gives an attack. Write \(S_i,S_j\) for these two agreement classes. If both \(S_i\setminus S_j\) and \(S_j\setminus S_i\) are nonempty, choose one word in each and one from the original pair. The three cannot agree at \(i\) or \(j\). If they have a triple agreement elsewhere, the original pair's selected word has shared-coordinate count at least three, and \(w\le2\) because no pair shares three. If they have no triple agreement, their attack follows from \(w=0\) and \(K\ge2\). Thus one of \(S_i,S_j\) is the entire code, giving a globally constant coordinate. If no pair shares two coordinates and some word shares at two different coordinates with different partners, that triple has \(w=0\) and \(K\ge2\), also an attack. Hence codes larger than \(q\) either have a constant coordinate or every word shares at most one coordinate.

Deleting a globally constant coordinate gives a code at length \(B+3\) with the same parameters. Indeed, extend any received word by the common symbol to see that the margin is preserved by deletion. Conversely, appending a common coordinate to any qualifying code changes every score by the same amount at that coordinate. The other case is bounded by \(\max(q,\lfloor n(q-1)/(n-1)\rfloor)\) by the counting argument, which is no larger than the bound obtained using \(\ell=n-1\). The second formula now follows, with equality attained by appending one constant coordinate to a code attaining the first formula.
## The singleton-coalition case

For \(t=1\), the condition is exactly minimum Hamming distance at least \(2e+f+a\) for distinct words, with a singleton code if this threshold exceeds \(n\). Indeed, before corruption the score gap between a coalition word and an outsider equals their distance. On differing coordinates each substitution can decrease that gap by two and each erasure by one. If the distance is too small, using substitutions on differing coordinates first and erasures second gets the gap below \(a\), or reaches a nonpositive gap by eliminating all differences. Puncturing \(2e+f+a-1\) coordinates gives the Singleton bound when the distance threshold is at most \(n\), and evaluation codes attain its exponent. Thus the stated exponent formula agrees with the classical singleton case as well.

## Scope and previous work

The theorem concerns the deterministic strict Hamming-score tracing rule. It gives the large-alphabet exponent for fixed length and fixed error, erasure, margin, and coalition parameters. Chen's result treats uncorrupted descendants. Error-robust probabilistic fingerprinting provides a different success criterion and keeps the alphabet size fixed while varying code length. [Chen](https://arxiv.org/abs/2612.06173) · [Bun–Ullman–Vadhan, error-robust fingerprinting model](https://arxiv.org/abs/1311.3158)

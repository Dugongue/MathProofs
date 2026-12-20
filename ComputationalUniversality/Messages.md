# Exchanging messages and tensors

The starting point is OpenAI, *The Tate conjecture for divisors in positive characteristic* (19 December 2026), Figure 1.3 and §2. There a geometric obstruction produces a family of rank tests. Tensoring independent copies keeps the correct summand large while suppressing the sum of incorrect ranks. The proof then realizes approximate addition and exchange, contradicting a bound on the available block operations. The gluing argument supplies the tests and the geometry of the approximations supplies their cost bounds. The exchange calculation uses both.

| Application | Conclusion |
|---|---|
| [Short rows from recovery codes](Codes.md) | For elementary abelian labels, every fixed positive power of the logarithmic alphabet size suffices as row length in a rank-test obstruction, with explicit error bounds. This uses the cited exchange lemma. |
| [Polynomial substitutions](ImageIdeals.md) | The number of distinct image ideals is exactly the message count. Under bounded composition degrees it decides which side of a grammar decidability dichotomy holds, including every singular affine alphabet. |
| [Placed tensors and erasures](Placement.md) | Identical cut prices at every power can coexist with a constant hardness gap. A strict majority of slots at one location gives an exact formula. A separate erasure theorem protects the gap. |
| [Retractions with side information](SideInformation.md) | On a fixed shift problem the exact costs for $n$ outputs are $2^n$ messages for arbitrarily small error, $2^n+1$ for correctness almost surely on each input, and countably infinite for deterministic Borel rules. |

These are different notions of a message. In the next theorem a message is a vector in a linear subspace, and the adversary may choose arbitrary vectors on the other channels.

## 1. Exact recovery without a rank gap

Work over any field. Fix a nonzero intended output space $U$ of dimension $d$ in a finite-dimensional space $E$ and wrong output spaces $V_1,\ldots,V_m\subseteq E$. At depth $t$ the receiver sees the intended vector in $U^{\otimes t}$ plus an arbitrary vector in
$$
                       W_t=\sum_{j=1}^m V_j^{\otimes t}.
$$
The same wrong index is used throughout each tensor term. Put
$$
 L_t=\dim(U^{\otimes t}\cap W_t),\qquad r_j=\dim(U\cap V_j),\qquad r=\max_j r_j .
$$
Take $m\ge1$. The largest dimension of a linear code with exact recovery, even by an arbitrary decoder, is $d^t-L_t$. Indeed quotienting by $W_t$ works on any complement to the intersection, while two signals differing by an element of $W_t$ can be made identical.

**Theorem.** For $t\ge m$,
$$
 r^t\le L_t\le
 \sum_{k=0}^{m-1}\binom tk\,d^k r^{t-k}.
$$
Consequently $\lim_{t\to\infty} L_t^{1/t}=r$. The following statements are equivalent.

* No single wrong space contains $U$.
* A positive-dimensional code exists at some depth.
* The recoverable fraction tends to one.

If $r=0$ all $d^t$ dimensions are recoverable for $t\ge m$. The dimensions of the wrong spaces themselves may be arbitrarily large.

**Proof.** The largest pairwise intersection raised to the tensor power gives the lower bound. To prove the upper bound, consider the annihilators of the wrong spaces restricted to $U$. The restriction of $V_j^\perp$ equals the annihilator of $U\cap V_j$ in $U^*$ by extending a functional on $U+V_j$ that vanishes on $V_j$. Its dimension is $d-r_j$.

Construct a basis of $(U^*)^{\otimes t}$ sequentially. Start at index one. At index $j$ use a basis of $U^*$ whose first $d-r_j$ members are restrictions of annihilators of $V_j$. If one of these members is selected, advance to the next index. Otherwise stay at $j$. After passing the last index use any basis. These adaptive choices still give a tensor basis, by induction on the remaining depth separately in each summand of the first basis decomposition.

Every path passing the last index lifts to a tensor functional on $E^{\otimes t}$ annihilating $W_t$. Lift the factor at each advance to the designated annihilator and extend all other factors arbitrarily. Each $V_j^{\otimes t}$ is killed by at least one factor. The intersection in the definition of $L_t$ therefore satisfies as many independent equations as there are completed paths. A path with only $k<m$ advances has at most $d$ choices at each advance and $r$ choices elsewhere. Counting these paths gives the bound. If $r=d$, containment makes recovery impossible at every depth. Otherwise the upper bound divided by $d^t$ tends to zero. $\square$

**Sharper finite estimate.** An unfinished path with $k$ advances has unique failure counts $b_1,\ldots,b_{k+1}$ before its successive advances and at its final index. Hence the same proof gives
$$
 L_t\le\sum_{k=0}^{m-1}\left(\prod_{j=1}^k(d-r_j)\right)
     \sum_{b_1+\cdots+b_{k+1}=t-k}\prod_{j=1}^{k+1}r_j^{b_j}.
$$
Here a sum over a negative total is empty and $0^0=1$. If $r>0$ occurs only once this is $O(r^t)$ by geometric summation over all smaller ratios. The constants here depend on the fixed family. When all spaces admit a common coordinate basis, an exact inclusion-exclusion formula is available by counting basis words lying entirely in at least one of the wrong coordinate sets within $U$.

**Example.** Let $U$ be a line spanned by $e_1+\cdots+e_m$ and $V_j$ the hyperplane missing coordinate $j$ in dimension $m\ge2$. Every basis word of length $t<m$ misses some letter, so the wrong spaces together span the entire received space. At depth $m$ the intended line is recovered perfectly. The cutoff $m$ in the disjoint-intersection case is sharp, even though every wrong matrix can have rank $m-1$ and the intended matrix has rank one.

## 2. Generator removal and computational cost

Allow a finite set of experiments $a$ with intended and wrong images $U_a,V_{ja}$ and with $U_a\ne0$. An experiment can be used any number of times once enabled. A word of experiments uses their tensor product and each wrong label stays fixed across the word. Define
$$
                    D_a=\{j:U_a\not\subseteq V_{ja}\}.
$$

**Resource theorem.** A stock permits positive recovery at some depth exactly when its $D_a$ cover all wrong labels. It then permits asymptotically full fractional recovery by repeating one word of length at most $m$.

Indeed any uncovered label contains the intended image at every depth. Conversely assign a separating experiment to each label and concatenate the chosen experiments. For each label there is a product vector in the intended space outside that label's product space, as witnessed by a functional vanishing on its factor at the assigned slot and nonzero on a chosen intended vector there. The theorem of §1 now applies to repetitions. In fact the first concatenation already admits one signal by multiplying the separating functionals, one per assigned slot.

For nonnegative installation prices the minimum price is precisely weighted set cover. Even deciding whether a stock of size at most $k$ works is NP-complete for explicit rational matrices. Containment is a rank test. To realize any set-cover instance take a common intended line, the zero wrong map on covered labels and identity on the rest for each experiment. This reduction also makes the shortest successful word equal to the minimum cover size. Conversely the cheapest removal destroying all recovery from a full stock costs the minimum, over labels $j$, of the sum of the removal prices of all experiments separating $j$. This follows by exposing a single uncovered label.

This gives a direct instance of the distinction in [Minimal generators](Generators.md). Detecting an available operation, acquiring the cheapest collection and removing every implementation can have different computational costs. For any fixed installed word, §1 additionally computes the exponential rate at which interference disappears from finitely many intersection dimensions. That rate requires neither a bound on the ambient dimensions nor a conjecture about tensor rank additivity.


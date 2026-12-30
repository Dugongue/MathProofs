# A sharp two-root threshold for filters on maps

Use the [index-two experiment](README.md). Write $c$ for the index. On a fixed source graph, sample a uniform permutation $\pi$ and form $Y=\pi X$. Normalize $\pi H$ and test that candidate with an independent filter tape.

Conditional on $Y$, the sampled map is uniform on all isomorphisms to $Y$. The normalized candidate is therefore uniform on the $c$ cosets, independently of the filter tape. If the isolation probability is at least $s$ on every promised instance, then

$$
\Pr(\text{pass}\mid c=1)\ge s,\qquad
\Pr(\text{pass}\mid c=2)\le s/2+(1-s)=1-s/2.
$$

The second bound allows both candidates to pass on every failed isolation. At $s=2/3+\epsilon$ the gap is $3\epsilon/2$. Use a common worst-case inverse polynomial margin for the possible encodings. Independent repetition and a threshold between these bounds decide the index with bounded error. Uniform permutations can be sampled up to negligible error in worst-case polynomial time by sorting independent long random keys and charging ties to error.

Use the two-root construction and two-pin reduction. Amplify each test to error smaller than the reciprocal of ten times the polynomial query bound. The first erroneous answer is on a promised input, so a union bound applies despite adaptivity. This proves GI in BPP.

If at least one candidate always passes, at index one the sampled candidate always passes. At index two it fails with probability at least $s/2$. This gives the same conclusion for inverse-polynomial $s$.

Conversely, with GI in BPP one can find the lexicographically least isomorphism by successive matched pin tests with small total error. Use the same random tape to compute this map regardless of the candidate being tested. Accept just the computed map if it is a valid candidate. With probability arbitrarily close to one the result is a singleton. If needed, to preserve nonemptiness on every tape, allow all candidates when the computed map fails direct verification.

## Boundary on the two-root subpromise

Suppose the root pair has its own color, $H$ fixes both roots and the only possible additional coset interchanges them. With probability $1/3$ retain every candidate. Otherwise choose one of the target roots uniformly and retain maps sending the first source root there. At index one the success probability is $1/3+(2/3)/2$. At index two it is $2/3$. Dyadic probabilities approximate this to arbitrary inverse-exponential accuracy. Thus exceeding the indicated threshold is the substantive requirement for this subpromise.

The forward proof used only the two-root subpromise. It concerns efficient predicates on actual normalized maps. A predicate with unbounded search over auxiliary certificates cannot be evaluated by this sampling algorithm.

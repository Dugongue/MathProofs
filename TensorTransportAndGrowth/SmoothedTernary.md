# Smoothed transport of ternary arrays at logarithmic expected row noise

*Research note with an informal proof*

Fix a field of order $q$ and an arbitrary ordered ternary array $C$ on $a$ vertices. Independently for each ordered triple of distinct vertices replace its entry by a fresh uniform element with probability $\rho$. All other entries can be arbitrary. Compare under a single simultaneous permutation, optionally preserving further explicit relations of bounded arity and polynomial size.

**Theorem.** For a sufficiently large constant $K_q$, when $\rho\ge K_q\log(a)/a^2$, there is a deterministic algorithm finding a match or rejecting, counting matches and generating the source automorphism group in polynomial mean time. The expectation includes the maximum over relabelings, auxiliary relations and targets of the specified size. At the lower endpoint only $O_q(a\log a)$ entries are refreshed in expectation. The proof is independent of recent bounded-degree results.

## Two colors and a fallback

Let $b_v$ count zeros in row $C(v,i,j)$ with mutually distinct indices. Give $v$ the signature consisting of $b_v$ and the integer histogram
$$
 H_v(s,t)=\#\{(i,j): v,i,j\text{ distinct},\ b_i=s,\ b_j=t,\ C(v,i,j)=0\}.
$$
Using both colors as an ordered pair gives quadratically many bins relative to the number of first colors. Signatures are equivariant and unchanged by multiplying the array by a nonzero scalar.

Check signature multiplicities and enumerate bijections between matching classes, testing the full records. Also do source self-comparison even if the target fails. If the product of source class factorials exceeds $a^h$ for $h=\lfloor a^{1/3}\rfloor$, use [Babai's quasipolynomial graph algorithm](https://arxiv.org/abs/1512.03547) instead. Give each ordered record a vertex colored by its type and value, linked through position-colored intermediate vertices to its arguments. Reserve a separate vertex color for original points. Encode colors by attaching distinct numbers of at least two leaves per vertex. Individualizing successive vertices yields witnesses by decision queries. Fixing previous points and finding one automorphism per feasible next image gives stabilizer chain transversals and hence generators. The product of orbit lengths gives the order. This takes polynomially many queries. During direct enumeration one can likewise retain just one transversal representative per level and image. Every nonempty comparison has the source group order.

## Collision bound

For $m$ distinct independently perturbed positions the zero count has maximum atom at most $A_q/\sqrt{m\rho}$. Each success probability $p$ is $\rho/q$ or $1-\rho+\rho/q$, so $p(1-p)\ge c_q\rho$. The squared modulus of its characteristic function is $1-4p(1-p)\sin^2(\theta/2)$. Fourier inversion on $[-\pi,\pi]$, independence and a Gaussian integral give the bound.

Fix $r$ disjoint pairs with $1\le r\le h$. Let $S$ be their endpoints. Reveal all rows outside $S$. Their first colors are independent with maximum atom at most $2A_q/\sqrt{K_q\log a}$ for large $a$. Put $L=\lceil\sqrt{\log a}\rceil$, using natural logs. Choose $K_q$ so each expected outside color multiplicity is at most $a/(32L)$. By Chernoff and a union bound over at most $a^2+1$ colors, except with probability $\exp(-\Omega(a/L))$ all outside classes have size at most $a/(8L)$.

Group whole outside classes into $L$ bins of size at least $a/(4L)$, accumulating to this threshold for the first $L-1$ and putting the remainder in the last. These bins are only used in the proof. Every ordered bin pair contains at least $a^2/(32L^2)$ ordered distinct index pairs for large $a$, including on the diagonal.

Reveal in rows of $S$ all entries touching $S$ in either remaining slot. Guess one common first color per matched pair, at most $(a^2+1)^r$ choices. For fixed guesses all contributions from these revealed positions are known, even when guessed colors occur outside too. **Do not condition on correctness of the guesses.** Keep only the necessary histogram equalities with these fixed offsets, summed over the outside color bins.

The remaining $L^2$ counts per row use disjoint independent positions, also independent across rows. Each count has maximum atom at most $A_q\sqrt{32}L/\sqrt{K_q\log a}\le e^{-16}$ on increasing $K_q$. Reveal one row per pair. Its partner must hit a specified vector, with probability at most $e^{-16L^2}\le a^{-16}$. Including the choice of pairs, the probability of any $r$ disjoint equal-signature pairs is at most
$$
 a^{2r}\left(\exp(-\Omega(a/L))+(a^2+1)^r a^{-16r}\right)\le a^{-10r}
$$
uniformly for large $a$. In particular signatures are discrete with probability at least $1-a^{-10}$.

## Mean and lower example

Let $m$ count vertices in nonsingleton classes. A maximum matching inside classes has size at least $m/3$. For $2\le m\le h$ the candidate count is at most $a^m$, and the probability of that value of $m$ is at most $a^{-10\lceil m/3\rceil}$. The sum of their products is bounded. For $m>h$ the probability is at most $a^{-10\lceil h/3\rceil}$, absorbing both the cap and the quasipolynomial fallback. These bounds depend only on source signature multiplicities and are uniform over the planted array.

For the all-zero starting array and $\rho=o(\log(a)/a^2)$, independent events that entire rows receive no refresh have probability $a^{-o(1)}$. Many such vertices occur with high probability. Their signatures agree because their first colors agree and deleting any one from the global color multiset gives identical pair counts. This proves sharpness in order for signature discreteness alone.

## Hidden tensor consequence

Apply this to the family in *Graph isomorphism, ordinary tensors and determinant-one tensors on a common class*, with vertex blocks of size three, edge blocks of size four and arbitrary core $C$. Perturb only distinct-index core entries before arbitrary independent changes of bases. Model recovery by derivation commutators and pencil adjoints costs polynomial time at fixed field. Its ambiguity on these entries consists of relabeling and nonzero global scaling. In characteristic two the additional ambiguity consists of sums of cubes of vertex and edge labels, supported on at most two indices. Hence the multiplicities are independent of all recovery choices.

For each scalar case keep adjacency and the full core records, using ordered differences on edge-supported mixed triples and omitting diagonals in characteristic two as in the cited note. Counts and witnesses for vertex bijections give tensor counts and witnesses by its block formula, including each prescribed determinant triple. There are constantly many scalar cases. Thus the polynomial mean bound holds uniformly over the graph, hidden bases and equally shaped target. This distribution is confined to the indicated family.

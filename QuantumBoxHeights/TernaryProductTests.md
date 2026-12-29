# Product tests with three coefficients detect marginal entropy costs up to a polynomial

An arbitrary list of tensor images, tested only on products of covectors with entries in $\{0,1,-1\}$, already gives a quantitative comparison of geometric upper support functionals. The loss is polynomial in the number of tensor factors, simultaneously for the entire simplex of marginal weights. The argument works over every field. In characteristic two the tests are binary.

We use two sources. The weighted box question and the attendant height budget come from the anonymous project *gln* as specified in Section 4. For the spectral theorem we use [*Tensor semistability and asymptotic slice rank over arbitrary fields*, Theorem B](https://hexagonmath.org/pdf/2612.01299v1#page=2). The key additional step here is to arrange short annihilators in nested families, separately on each leg. If every such product test fails to separate, one set of bases puts the whole target support into a controlled union of boxes.

## 1. Statement

Let $K$ be any field. Tensors have $d\ge2$ legs. A product $\boxtimes$ groups corresponding legs. For $\theta_i\ge0$ with $\sum_i\theta_i=1$, set $F_\theta(0)=0$ and for $A\ne0$ put
$$
 \log F_\theta(A)=
 \min_{\text{bases over }\overline K}
 \max_{P\text{ on the support}}\sum_i\theta_i H(P_i),
 \qquad H(p)=-\sum_x p(x)\log p(x).
$$
Here $P$ ranges over probability distributions on the nonzero entries in the chosen product basis, $P_i$ are the marginal distributions and $0\log0=0$. There are only finitely many possible support patterns. By the cited theorem $F_\theta$ is multiplicative, additive under direct sum, monotone under local linear maps, invariant under extension of fields and normalized to give a diagonal its size.

Fix a finite list $\mathcal B$ of tensors, a finite alphabet $E\subset K$ and a constant $b\ge1$. At any $k\ge1$ let $S$ be an arbitrary tensor in given coordinates of dimensions $n_i\le b^k$. For a finite list indexed by $j$, take products $W_j$ of $k$ members of $\mathcal B$, with repetitions allowed, and images
$$
 R_j=(M_{1j}\otimes\cdots\otimes M_{dj})W_j
$$
in the same spaces as $S$. Require all matrix entries to lie in $E$. There is no bound on the length of the list.

**Theorem.** Suppose every choice of covectors $z_i\in\{0,1,-1\}^{n_i}$ satisfies
$$
 \left[\ (\bigotimes_i z_i)R_j=0\ \text{ for all }j\ \right]
 \quad\Longrightarrow\quad
 (\bigotimes_i z_i) S=0. \tag{1}
$$
Then for a polynomial $P$ depending only on the fixed data $\mathcal B,E,b,d$, simultaneously for all $\theta$,
$$
 F_\theta(S)\ \le\ P(k)\sum_j F_\theta(W_j). \tag{2}
$$

In particular if $S=T^{\boxtimes k}$ and $T$ is available as a competing resource with identity maps, the minimum total cost in (1) is between $F_\theta(T)^k/P(k)$ and $F_\theta(T)^k$. No fixed target is needed for (2).

## 2. A finite support lemma

Work over a field $L$. In the space of $S$ take $m$ product subspaces indexed by $s$. For each leg $i$ and index $s$ we have a list of at most $a_{is}$ vectors spanning its corresponding factor. All $a_{is}$ are positive integers. Suppose each individual vector takes at most $2^B$ different pairing values against the binary covectors on its leg, for some $B\ge1$.

Assume every product of ternary covectors killing all these product subspaces also kills $S$. Then there are bases for which the support of $S$ is contained in the union of $m$ boxes with side lengths at most
$$
 m B a_{is} \qquad (i=1,\ldots,d)\tag{3}
$$
for box $s$. If $m=0$ the claim is immediate by coordinate tests.

To prove this, for each leg $i$ and threshold $a$ let $Z_i(a)$ be the $L$-span of the ternary covectors that kill every list on that leg with $a_{is}\le a$. For each such list keep all its vectors as constraints. The binary covectors have at most $2^{mBa}$ joint pairing patterns against this concatenated list. A largest fibre therefore has at least $2^{n_i-mBa}$ elements. Subtracting a fixed one from all members gives ternary covectors in $Z_i(a)$. An affine space of dimension $u$ meets the binary cube in at most $2^u$ points, since projection onto some $u$ coordinates is injective on it. Thus
$$
 \dim Z_i(a)^\perp\le mBa.
$$
The spaces $Z_i(a)^\perp$ in the primal leg are nested as $a$ increases. Choose a basis making them all initial coordinate spans.

Use the box whose $i$th side is the initial segment for $Z_i(a_{is})^\perp$. Given a tuple outside their union, assign each $s$ to one leg $i$ where the tuple misses this side. Set $t_i$ equal to the maximum $a_{is}$ assigned to that leg, or zero for no assignments. The dual coordinate covector for the tuple on leg $i$ lies in $Z_i(t_i)$, since it vanishes on that initial segment. Expand each of these covectors in the defining ternary generators of its span. Every product in the resulting expansion kills every product subspace, using the assigned leg. Hence each kills $S$. The coefficient of $S$ at this tuple is zero, which proves (3).

If a support lies in boxes with positive side bounds $c_{is}$, then
$$
 F_\theta(S)\le\sum_s\prod_i c_{is}^{\theta_i}.\tag{4}
$$
In fact assign each supported tuple to one box containing it. For any distribution on the support let $\pi$ be its box law. Each marginal entropy is bounded by $H(\pi)+\sum_s\pi_s\log c_{is}$ using conditional entropy. The weighted sum is at most the logarithm of the right hand side by the log-sum inequality. This proves (4) directly without using any spectral theorem.

## 3. Type decomposition and merging

We can discard all zero products. Work over $L=\overline K$, where the same implication (1) holds because the tests use prime field coefficients. Fix one minimizing basis for each realized optimal support pattern of each nonzero $Q\in\mathcal B$, making only finitely many choices in total. For a given $\theta$ choose one corresponding minimizing basis per tensor.

Expand $W_j$ in these bases and split into pieces by the counts of occurrences of each pair $(Q,x)$, where $x$ is a support entry of $Q$ in its chosen basis. The number of count patterns across **all** products of length $k$ is bounded by $M(k)=(k+1)^u$, with $u$ at most the sum of the sizes of the original coordinate arrays in the list. For a pattern $s$ let $k_Q$ be the number of copies of $Q$ and $P^Q$ the empirical law on its support entries when $k_Q>0$. Each piece is supported on a product subspace. On leg $i$ the spanning words in each group of equal factors have the corresponding marginal counts. Their total number $c_{is}$, taking products over $Q$, depends only on the pattern. The multinomial bound gives
$$
 c_{is}\le\exp\left(\sum_Q k_Q H(P^Q_i)\right),\qquad
 \prod_i c_{is}^{\theta_i}
 \le\prod_Q F_\theta(Q)^{k_Q}=F_\theta(W_j).\tag{5}
$$
Terms with $k_Q=0$ are omitted.

Apply the given maps to the spanning words. For each pattern $s$ occurring in $l_s$ products, concatenate all its transported lists, separately on each leg. This yields one product subspace per pattern, with bounds $a_{is}=l_s c_{is}$. Their sum contains every $R_j$. Since $\sum_i\theta_i=1$, merging lists of like pattern gives
$$
 \sum_s\prod_i a_{is}^{\theta_i}
 =\sum_s l_s\prod_i c_{is}^{\theta_i}
 \le M(k)\sum_j F_\theta(W_j).\tag{6}
$$
Indeed each $j$ contributes at most $M(k)$ times in (5).

Pairing one transported word with a binary covector gives a sum of at most exponentially many monomials of degree $k+1$ in a fixed finite alphabet. The alphabet consists of $E$ and the entries of the finitely many chosen basis vectors. The number of summands is bounded using the input and output dimensions. Commutativity gives only polynomially many distinct formal monomials, and each multiplicity has $O(k)$ binary digits. The number of possible values is therefore at most $2^{B(k)}$ for a fixed polynomial $B(k)\ge1$, uniformly in $\theta$ and in the matrices. This counting bound holds even if the field is infinite, imperfect or of positive characteristic.

Any product of ternary covectors killing the merged subspaces kills all $R_j$ and therefore $S$. Apply (3) with $m\le M(k)$ and then (4) and (6). We obtain (2) with $P(k)=B(k)M(k)^2$. $\square$

The only use of the cited spectral theorem in (5) is to identify the product of the separate costs with the cost of the product. Without it the whole proof still gives (2) with the charge of each product taken to be the product of the separate charges.

## 4. Arbitrary-characteristic weighted box comparisons

We give the precise application to the anonymous project *gln*, using [images](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean), [the hull condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean), [asymptotic restriction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). Replace finite weighted samples by their arrays of aggregate weights on tuples of local partition labels. A box is an intersection of inverse images of local subsets, so readings agree, also after merging sites.

Work over any integral domain $O$ with fraction field $K$, trivial absolute value and any ring seminorm $h$ with $h(1)\le1$ for the height budget. Fix a partition of the sites into $d$ nonempty groups. Apply $F_\theta$ after grouping the array accordingly.

Attach real charges to the tensors. In the specialization to the trivial absolute value, $(T,x)$ is approximated by a charged collection if some fixed finite subcollection has the following property. For every $\varepsilon>0$, all large $N$, every $k\le N$, and every experiment answer $S$ of $T^{\boxtimes k}$, there are at most $e^{\varepsilon N}$ competing answers $R_j$ in the same experiment. Each comes from a product $W_j$ of $k$ members of the subcollection, with total charge $y_j$. Every $O$-test of total height at most $e^N$ that is nonzero on $S$ must be nonzero on some $R_j$ with $y_j\le kx+\varepsilon N$. This follows from the strict threshold test by taking threshold parameter $-kx-\varepsilon N$, the largest parameter for which a nonzero pairing on the left could violate the conclusion.

**Corollary.** For each $r>0$, the function $F_\theta^r$ obeys all these comparisons. In other words, if $F_\theta(Q)^r\le e^y$ on the charged collection and $(T,x)$ is approximated by it, then $F_\theta(T)^r\le e^x$.


For $T\ne0$ take the coordinate experiment, asking at each site for a letter of the local alphabet of $T^{\boxtimes k}$ and listing all tuples of these questions. Singleton selections return exactly $S=T^{\boxtimes k}$. The competing answers are local zero-one images of $W_j$, since each site responds by selecting a subset as a function of its question. Grouping the sites preserves this property. Write $v$ for the number of entries in the original coordinate array of $T$. Every product test in (1) has total height at most $v^k$.

Take a fixed integer $C\ge\max\{1,\log v\}$ and set $N=Ck$. The sublist satisfying $y_j\le kx+\varepsilon N$ meets (1). By (2),
$$
 F_\theta(T)^k\le P(k)\exp\left(\varepsilon N+(kx+\varepsilon N)/r\right).
$$
Taking $k$th roots and then letting $\varepsilon$ decrease to zero proves the conclusion. The case $T=0$ is immediate.

Exact simulation, meaning inclusion of attainable answer sets in every experiment, persists under adjoining a tensor. Add that tensor's labels to the local questions, simulate the slices simultaneously and sum against its entries. Thus exact simulation implies the comparison above at equal charges. Taking the charge to be the logarithm of the simulating value, or arbitrarily negative for a zero value, gives monotonicity. In particular the functions descend to mutual simulation classes. Their multiplicativity and normalization come from the stated spectral theorem.

This proof uses only the trivial absolute value for detection. The requirement on the height seminorm allows arbitrary growth on the other elements of $O$, since every entry of the separating test is ternary. For a characteristic-zero treatment using balanced images without the arbitrary-field spectral theorem, see [Exponential-height tests for marginal quantum functionals](QuantumBoxHeights.md). These are informal arguments.

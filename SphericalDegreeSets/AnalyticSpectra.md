# One open five-manifold for all effective analytic degree spectra

**Theorem.** There exists one simply connected one-ended smooth open five-manifold $U$ with $H_3(U;\mathbb Z)=\mathbb Q$, free second homology and a computable exhaustion by finite homotopy models with the following property. For every $d\ge1$, as the marks range over distinguished blocks of $d$ basis spheres, the sets of simultaneous degrees of maps $U\to S^2$ are exactly the nonempty lightface analytic subsets of $\mathbb Z^d$ closed under all integer multiples. The marks can be selected effectively from an index for such a set. Every vector of degrees is attainable on each compact piece containing the marks.

The same upper bound holds for any source and marks with the effective exhaustion data of [the five-manifold construction](OpenFiveManifolds.md). Constant maps and postcomposition give zero and closure. An infinite compatible sequence of finite simplicial map and homotopy witnesses with the desired degrees gives precisely the analytic upper bound, by homotopy extension as in that construction.

**Proof of realization.** We use Theorem 1 of the accompanying [construction](OpenFiveManifolds.md), which realizes any computable countable list of homogeneous integral quadratic equations as the spherical class test in the coordinates of a free second homology basis. The compact stages are homotopy equivalent to wedges of spheres, with the chosen basis carried forward by the inclusions.

Enumerate all dimensions and all programs listing forbidden finite tuples $(b_1,\ldots,b_d,c_1,\ldots,c_r)$ of integers. A vector $b$ is accepted if some infinite integer sequence avoids every listed prefix with input $b$. These tests include every lightface analytic set by the recursive tree description. Reserve disjoint coordinate blocks for the tests. We show that a block realizes the union of zero and all integer multiples of its accepted inputs.

Use an anchor $h$, the $d$ marked variables $x_i$ and witness variables $v_j$ for the infinite sequence. For **each** input and witness variable $z$ impose a private infinite chain
$$
 z_0=z,\qquad h z_{k+1}=z_k^2\quad(k\ge0).
$$
If $h=0$ all these variables vanish. Otherwise $z_k=h(z/h)^{2^k}$, so any prime in the reduced denominator of $z/h$ would eventually make $z_k$ nonintegral. Thus every ratio is integral. Conversely any integer ratios give integral chains.

For each forbidden tuple impose with four private variables
$$
 \sum_i(x_i-b_i h)^2+\sum_{j=1}^r(v_j-c_j h)^2-h^2
     =\sum_{j=1}^4 w_j^2 .
$$
At nonzero $h$ the left side is negative for precisely the forbidden match and is otherwise a nonnegative integer, hence a sum of four squares. At zero the all-zero assignment works. Therefore every nonzero output is an integer multiple of an accepted vector, and every such multiple is realized by scaling the branch accordingly.

Dovetail the lists and chains using zero equations in unused time slots. Every equation has finite support, and variables and marks can be allocated by a computable pairing of indices. Unused blocks are satisfied by zeros, so projection to each block has the required range. Apply the geometric realization once to this entire system. The basis representatives can be chosen as the new disjoint two-sphere cores at their introduction stages, keeping earlier representatives in the inherited summands and using fresh summands for new ones. Any compact piece lies in a later stage where all requested degrees can be prescribed on the wedge. This proves the theorem. $\square$

Integrality here follows from unbounded iteration of squaring. No Diophantine definition of the integers in the rationals is used.

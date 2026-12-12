# Logarithmic contraction ranks and extraction by projections

Fix $k=\mathbb F_q$. For a trilinear form $T$ on $X,Y,Z$ let $r(y)$ be the matrix rank after contraction at $y$, and use corresponding notation on the other modes. Write $N$ for dense input length. A comparison is a triple of invertible maps carrying one form to the other by pullback. The desired answers include a witness and an exact count for every attainable triple of determinants on the same comparison.

**Results.**

1. For arbitrary tensors, a bounded-error algorithm extracts a short list containing all $T(-,y,z)$ with $r(y)\le r,\ r(z)\le s$. It uses $N^{O_q(r)}q^{O(s)}$ time. With high probability the list is invariant under every automorphism and transports exactly across a comparison using the same threshold. Neither set of arguments needs to span.
2. In particular, take $r$ constant and $s=O(\log N)$. If these values span $X^*$, polynomial time with ordinary TI decisions suffices for all requested answers with bounded error. It suffices also that the two sets of low-rank arguments span subspaces of total codimension $O(\log N)$. For **one ordinary witness**, there is a deterministic reduction on these same promises. For the full determinant and counting result one can use deterministic polynomial advice valid simultaneously for all inputs of each length.
3. When **both** rank bounds are logarithmic, Section 3 gives a different sufficient condition using a constant number of simultaneous kernels. Sections 4–6 give an oracle-free example on cubes with hidden bases. With high probability the minimum ranks in the three modes are $\Omega(n),\Theta(\log n),\Theta(\log n)$ and the two latter modes have bases with logarithmic ranks. No nonzero bounded-rank direction exists. The algorithm recovers the full comparison set with high probability for every target of a good source, even after arbitrary changes of basis. Its positive answers are certified.

The cubic distribution has independent vector entries on a random bipartite support. This differs from independent entries in the entire cube. For comparison see [Li, Li, Qiao, Tao and Wang](https://arxiv.org/abs/2604.00591) on average-case TI problems, including orthogonal comparison, and [CubeEscape](CubeEscape.md) on limitations of equivariant compression on cubes. The present sampling uses probes whose individual choices need not be equivariant. The general question of [Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/html/2306.03135v2#S1.SS5) remains open.

## 1. An intrinsic threshold without a column basis

Take an arbitrary matrix space $M\le U\otimes V$. We seek every nonzero $u$ for which
$$
  u\otimes v\in M,\qquad \lambda(v)\ne0,\qquad
                   \dim M\lambda\le s
 \tag{1}
$$
with some $v\in V,\lambda\in V^*$. The column at $\lambda$ has image space $M\lambda$. Extra vectors are allowed. Zero-dimensional cases are immediate.

Choose a uniform linear map $\pi:U\to k^{s+2}$. For each $a\ne0$ in its target, set
$$
 L_a=\{(D,w)\in M\oplus V:(\pi\otimes1)D=a\otimes w\}.
$$
Write $P$ for projection to $w$ and $Q_i$ for row $i$ of $D$ in a basis of $U$. Enumerate the $u$ admitting $x\in L_a,\lambda\in V^*$ with
$$
        Q_i x=u_i Px,\qquad \lambda Q_i=u_i\lambda P
             \quad\text{for all }i,\qquad \lambda Px\ne0 .
 \tag{2}
$$
Use [Uncover, Section 6](Uncover.md). In detail, split one coordinate $u_i$ at a time and keep the two solution subspaces of the linear equations so far. Discard a node exactly when their pairing via $P$ has rank zero. Different children are orthogonal across this pairing since $\lambda Q_i x$ would otherwise give two different multiples of $\lambda Px$. Thus the sum of the ranks of the children is at most the parent rank by taking a block diagonal submatrix. There are at most $\dim V$ survivors per depth and per $a$. Denote the union of outputs by $C_\pi$. It has size at most $B=q^{s+2}\dim V$.

For (1), $\pi$ is injective on $M\lambda$ with probability at least $1-q^{-2}$ by a union bound. In that event take $a=\pi(u)$. All $(D,w)\in L_a$ satisfy $D\lambda=u\lambda(w)$ by injectivity. The right witness is $x=(u\otimes v,v)$. Hence the **intrinsic** probability $p(u)=\Pr_\pi[u\in C_\pi]$ is at least $3/4$ for every desired point. Intrinsicity follows directly from (2) and uniformity of $\pi$ under a change of basis. In particular every individual $C_\pi$ is defined by equations independent of the chosen row coordinates, once the probe is given.

### A common threshold

Take $\eta=1/(256B)$. Estimate $p(u)$ by relative frequencies from independent probes, using
$$
                 O\big(\eta^{-2}(\dim U\log q+\log(1/\delta)+1)\big)
$$
trials. By the bounded-variable tail bound and a union bound, all errors are at most $\eta$ except with probability $\delta$. Only the union of the observed lists needs storage. On the source choose a rational threshold in $[1/4,1/2]$ at distance greater than $3\eta$ from all empirical frequencies. There are at most $8B$ empirical values at least $1/8$, counting points with repetitions of frequency, since the empirical mass sums to at most $B$. Their forbidden intervals have total length at most $48B\eta<1/4$. Use the same threshold on every target and on the source in all self comparisons.

When the estimates at both ends are good, the selected lists include every desired point, and for equivalent inputs every comparison transports the lists exactly. Indeed the matching true probabilities agree and the empirical values differ by at most $2\eta$. On the source the list is exactly the set exceeding the threshold in true probability. This also explains why merely using the union of the sampled lists as an invariant would be unjustified.

For (1) arising from tensors use the construction of [Uncover, Section 2](Uncover.md). To recall the essential step, let $U=X^*$ and $A=\{T(-,y,-)\}\le U\otimes Z^*$. Introduce $w=(w_1,\ldots,w_r)\in (Z^*)^r$, and let $\mathcal P_d$ be the polynomial functions of degree at most $d=(r-1)(q-1)+1$ in these variables. Multiply the relations
$$
                     L\left(\sum_i u_i\otimes w_i\right),\quad L\in A^\perp
$$
by all polynomial functions of degree at most $d-1$. Work with the $u_i$ as separate linear inputs in $U$. Intersect the resulting span with the summand using only $u_1$, and take its annihilator $M\le U\otimes\mathcal P_d^*$. In a rank factorization the vector $u_1\otimes\operatorname{ev}_w$ belongs to $M$. The column
$$
                   \lambda_z(w)=w_1(z)\prod_{i>1}(1-w_i(z)^{q-1})
$$
has image in $Az$. Indeed for $\alpha$ vanishing on $Az$ use $L=\alpha\otimes z$ and multiply by the displayed product, killing all terms except the first. Choose $u_1=T(-,y,z)\ne0$ as the first basis vector of the image of the slice, padding with zeros. Then $\lambda_z(w)=1$, proving (1). The construction has size $N^{O_q(r)}$. Include zero separately.

## 2. Determinants, witnesses and the cost of intrinsic lists

Use the list on $X^*$ and restrict to its common kernel $X_0$. If the desired values span $X^*$, then $X_0=0$. In the codimension variant let $Y_0,Z_0$ be the spans of the low-rank arguments. Then $T(X_0,Y_0,Z_0)=0$, so the restriction to $X_0,Y,Z$ has logarithmic slice rank. Apply [OneRound](OneRound.md) there. More generally one may iterate Section 1 in all orientations on the current restricted tensor, taking common kernels until all dimensions stop changing, then finish whenever the remaining slice rank is logarithmic.

First test ordinary equivalence. For equivalent inputs these operations give transported flags and spanning lists on the duals of successive layers, except on the sampling failure event. Use [Heavy, Section 4](Heavy.md) to pin the images of the dual basis marks by ordinary TI tests and fill the remaining triangular entries one at a time. Complete each feasible image along the source stabilizer chain and find one cross comparison. At the terminal vanishing triple use [Pinned](Pinned.md) with the [odd](Constructive.md) or [even](Even.md) algorithm. The orbit sizes times the terminal kernel order give the total count. The representatives and the kernel determinant image give the full determinant image with witnesses. Translate by the cross comparison and use the equal fiber sizes of a homomorphism. This is the procedure in [Uncover, Section 3](Uncover.md). Extra layers use the indexed diagram encoding in [Operators, Section 3](Operators.md). Sum failure probabilities over the polynomially many lists. Cost bounds and a failure exit can be imposed even on unlucky samples.

For fixed parameters giving polynomial time, one can choose a polynomial number of random bits in advance that works on **every** tensor of a given input length. For example reduce the failure probability to below $2^{-3N-3}$ for each pair of inputs using the sampling bound and fresh probes at each adaptive step. With binary input length at most $N$ there are fewer than $2^{2N+2}$ pairs. A union bound gives a fixed good string of field elements, stored as polynomial advice. This is a nonuniform conclusion.

### A deterministic ordinary witness without intrinsic lists

For the single-round hypotheses, make deterministic source and target lists by taking the union in (2) for an explicit family of maps. Use an extension $K/k$ of smallest degree with $|K|>(\dim U) q^s$. Try maps into $K$ given by $\pi(u)=\sum_i u_i\theta^{i-1}$ for all $\theta\in K$, interpreting $K$ as a based vector space. For every subspace of dimension at most $s$ some map is injective there by counting roots. The field can be built by exhaustive search in time polynomial in $|K|$. These lists at both ends include the desired vectors by (1), but may have different extras.

Maintain a feasible partial prescription of dual vector images, initially empty. Try all pairs of listed vectors with the source vector independent of the ones pinned so far. Whenever any test succeeds, keep the new prescription and repeat. Every success preserves extendibility because the query concerns the original tensor with exactly the recorded pins. Upon stopping, the pinned span contains all desired source values. Indeed any uncovered one could be paired with its image under any remaining comparison, since that image is a desired target value. Thus in the spanning case the whole mode is fixed and the other two are an ordered matrix tuple. In the codimension case the residual restriction to the common kernel again has logarithmic slice rank. Every remaining comparison preserves the pair of kernels by the existing pins. Use the same frequency lists and quotient completion procedure there, retaining the pins throughout. One feasible pinned completion suffices to obtain a concrete witness.

An arbitrary extra pin can cut down the determinant image. This explains why the last argument alone does not establish deterministic counting or a special-linear witness.

## 3. Several random contractions for two growing rank bounds

For $t$ independent uniform $x_1,\ldots,x_t\in X$ form
$$
 K_Y=\{y:T(x_j,y,-)=0\text{ for all }j\},\qquad
 K_Z=\{z:T(x_j,-,z)=0\text{ for all }j\}.
$$
Whenever a kernel has dimension at most $b$, output its vectors. This gives another list of at most $q^b$ vectors per mode per trial. A nonzero $y$ occurs with probability
$$
       q^{-t r(y)}
       \Pr[\dim K_Y\le b\mid x_j\in\ker T(-,y,-)\text{ for all }j] .
 \tag{3}
$$
Here $\ker T(-,y,-)$ denotes the kernel in $X$. This probability is intrinsic.

Consequently for fixed $t$, $b=O(\log N)$, it suffices that one mode has a basis with probabilities (3) at least a known inverse polynomial $\gamma$. The same conclusion holds for a spanning family. Use Section 1 with $B=q^b$ and a threshold in $[\gamma/4,\gamma/2]$. Empirical mass bounds the number of frequencies above $\gamma/8$ by $8B/\gamma$, so $\eta=\gamma^2/(256B)$ suffices. With high probability the intrinsic spanning list gives the full polynomial-time TI reduction. This is a condition on the kernels in addition to the rank bound. For example large kernels common to all probes could prevent the test from succeeding.

We give a family with both relevant ranks logarithmic and a more precise result requiring no oracle. Here individual probes can be discarded whenever their kernels have dimension greater than one.

## 4. A distribution of hidden cubes

Let $X,Y,Z$ all have dimension $n$. Put $h=10^4(1+\ln q)\ln n$ and $p=h/n$, for sufficiently large $n$. Form a bipartite graph with row and column sets of size $n$, retaining each edge independently with probability $p$. On its edges take independent uniform $u_{ij}\in X^*$. In hidden bases set
$$
                   T(x,y,z)=\sum_{ij\text{ edge}}u_{ij}(x)y_i z_j .
 \tag{4}
$$
Arbitrary invertible changes on all modes are allowed.

**Theorem.** With probability $1-o(1)$ in this model the following assertions hold simultaneously.

* The tensor is concise. Every nonzero contraction on $X$ has rank at least $n/4$. On $Y$ and $Z$ the nonzero directions of rank at most $D=\lceil1.2h\rceil$ are exactly the coordinate lines, each of rank at least $0.9h$.
* Even geometrically, the only self comparisons are the scalar triples with product one.
* For every target, a randomized polynomial-time algorithm without queries gives all the requested answers with failure probability at most $\delta$, in time polynomial in $n$ and $\log(2/\delta)$ for fixed $q$. If the pair is isomorphic the search can instead run until successful in expected polynomial time. There are no false positive comparisons.

The auxiliary algorithmic randomness is over uniform probes, even after choosing a good source, all basis changes and the target. The rank bound on $X$ concerns rational directions.

### A certificate for the two bases

With probability $1-o(1)$ all degrees lie in $[0.9h,1.1h]$ by the binomial tail bound, and no two vertices on the same side have more than two common neighbors by a union bound of order $n^2\binom n3p^6$. The graph is connected with high probability. For a subset of $a$ vertices on one side and $b$ on the other, with $1\le j=a+b\le n$, there are $nj-2ab\ge nj/2$ possible crossing edges. Sum $(2n)^j\exp(-hj/2)$ over $j$.

For every pair of rows take the union of their neighbor sets. The labels on **all** edges incident to this union are independent as vectors with high probability, simultaneously for all pairs and also with roles reversed. Each list has at most $2(1.1h)^2$ entries and dependence probability at most $q^{2(1.1h)^2-n}$ conditional on such a graph. Every coordinate row has contraction rank its degree. A vector with two or more active rows has rank at least the size of the union of the neighborhoods of any two of them, greater than $D$. Its columns in that union are nonzero combinations on disjoint independent lists of labels, even in the presence of all other active rows. This works over every extension. Check these conditions directly in any proposed bases.

For a fixed nonzero rational $x$ the scalar entries $T(x,e_i,e_j)$ are independent with largest atom $1-p(1-1/q)$. Expose the first $\lfloor n/2\rfloor$ rows. A new row belongs to the previous span with conditional probability at most $(1-p(1-1/q))^{n/2}\le e^{-h/4}$ by solving for pivot coordinates. Rank below $n/4$ requires at least $n/4-1$ such dependencies. The union bound $q^n2^n\exp(-(n/4-1)h/4)$ tends to zero.

### The probes isolate individual rows and columns

Use $t=3$. Fix row $i$, expose its graph edges and vector labels, then choose three probes uniformly and independently in their common annihilator. If its degree is at most $D$, this triple is linearly dependent with probability at most $3q^{2+D-n}$. Conditional on a fixed independent triple, all edges and labels away from this row still have their original distribution. The three evaluations on each fresh label are independent uniform field elements.

For a fixed vector $y$ supported on $a$ rows excluding $i$, the probability that it is in $K_Y$ is
$$
                      [q^{-3}+(1-q^{-3})(1-p)^a]^n .
$$
Each column either sees no active edge or its sum of evaluations is uniform in $k^3$, and columns are independent. An extra kernel vector can always be made zero in position $i$ since that coordinate vector lies in the kernel.

For $pa\ge6\ln q$ the bracket is at most $q^{-2}$, so the total probability over such vectors is at most $q^{-n}$. For $pa<6\ln q$ the bracket is at most $\exp(-pa/(12\ln q))$, using concavity of $1-e^{-x}$ on this interval and $(1-q^{-3})(1-q^{-6})\ge1/2$. Sum $(nq)^a\exp(-ha/(12\ln q))$ over $a\ge1$. Thus the expected conditional failure probability on rows of degree at most $D$ is $O_q(n^{-10})$, including the dependence event. By Markov's inequality and a union bound, with high probability in the drawn tensor every row and every column has conditional success probability at least $1/2$ in (3) at $b=1$.

Take $O(q^{3D}\log(2n/\delta))$ independent trials at each end. Retain one-dimensional kernels whose nonzero vectors have rank at most $D$. With probability at least $1-\delta$ all the hidden lines at both ends are found if the tensors are isomorphic, by (3) and a union bound. A proposed list must give exactly $n$ independent lines on each side. Run the certificate tests above at each end. A sampling or certificate failure is treated as rejection for the bounded-error comparison, or can be reported as a failure to certify.

## 5. Reading the row and column permutations

The low-rank lines force permutations and line scalings. The nonzero support forces these permutations to respect the graph. We give the short refinement argument for the bipartite model. For related results on sparse random graphs see [Verbitsky and Zhukovskii](https://arxiv.org/abs/2409.18109).

Give each column the histogram of degrees modulo six among its row neighbors. Give each row the multiset of these histograms among its column neighbors. Repeat with the sides exchanged. With high probability the final colors distinguish every pair within each side.

Fix two rows and expose both neighborhoods. For their union $J$ of at most $3h$ columns expose all incidences with the remaining rows. Except with probability $o(n^{-2})$ there are at most three remaining rows meeting $J$ twice or more. Indeed four such rows have probability at most $n^4(|J|p)^8$. Use the degree and common-neighbor bounds of Section 4 to discard bad exposure patterns. Each column of $J$ now has at least $0.8h$ remaining row neighbors exclusive to it in $J$. The number is at most $1.1h$.

Reveal the remaining degrees of the at most three shared rows. Conditional on the exposed data, the degrees of the exclusive rows are independent with distribution $1+\operatorname{Bin}(n-|J|,p)$. We impose no further conditioning on unexposed degrees. Each residue class modulo six has probability $1/6+o(1)$ by the roots of unity filter, since $|1-p+p\zeta|^{n-|J|}=o(1)$ for every nonidentity sixth root of unity $\zeta$. A histogram of $m$ such residues has maximum point mass $O(m^{-5/2})$. Indeed, if one count is below $m/20$, use a binomial lower-tail estimate. Otherwise Stirling's bounds for the multinomial formula give $O(m^{-5/2})$ times $\prod_j(p_j/f_j)^{mf_j}\le1$ as a multiplicative factor, with $p_j$ the probabilities and $f_j$ the empirical fractions. The inequality is weighted arithmetic-geometric mean.

Thus the column histograms in $J$ are independent with fixed offsets and point masses $O(h^{-5/2})$. Cancel the common columns of the two rows. Unless their remaining sizes agree the colors differ. Otherwise, with $a\ge0.8h$ columns left on each side, equality has probability at most $a!(C h^{-5/2})^a=o(n^{-2})$ by trying bijections. Sum over pairs and repeat on the other side. This proves the claim.

## 6. Reading the linear map and the scalings

The edge labels span $X^*$ and their individual line stabilizer consists only of scalars with high probability. Conditional on a graph as above take the first $2n$ labels in graph order. They span except with probability at most $q^{-n}$ by counting nonzero linear functionals. Choose a basis among them. Each pair of basis coordinates is jointly nonzero on some later label except with probability at most
$$
              n^2\big(1-(1-1/q)^2\big)^{|E|-2n},
$$
which tends to zero. Any endomorphism preserving each labeled line is diagonal in the basis, and each such joint occurrence equates two diagonal values. The result persists over extensions.

Check that the graph is connected, the colors distinguish all vertices on each side, and the source endomorphism space preserving individual label lines has dimension one. Match the two graphs by color, rejecting a mismatch. Solve linearly for maps on $X^*$ taking each label into its matched target line. If invertible solutions exist the solution space has dimension one, by removing one solution and using the source check. Reject any other dimension or a singular basis solution.

Write the natural comparison on this mode as $L=(g_X^{-1})^*$, where $g_X$ goes from source to target. For each nonzero scalar multiple of a basis solution, write $L u_{ij}=c_{ij}u'_{i'j'}$. The comparison equations are exactly $\alpha_i\beta_j=c_{ij}$ for the scalings of the row and column vectors. Choose one initial scaling arbitrarily in $k^\times$, propagate along a spanning tree and check all edges. This enumerates all comparisons in the original bases after undoing the basis choices. In a self comparison over any extension the permutations are identities, $L$ is scalar and connectedness gives a common scalar on each side, proving the geometric assertion. Over $k$, directly group the enumerated maps by their determinant triples.

The conclusions on this model use elementary independence estimates. In (4) all edges incident to one row use the same row coordinate, and conditioning the probes to kill its label span accounts for that shared index in (3). The shared-index viewpoint also occurs in [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). No asymptotic wire bound or arithmetic conjecture enters the proof. The sampling arguments do not give deterministic uniform reductions for arbitrary pairs of logarithmic rank bases.

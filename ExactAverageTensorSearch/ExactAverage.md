# Exact tensor isomorphism with deterministic average running time

## 1. Removing the inconclusive outcome

Let $k=\mathbb F_q$. Write $A:X\times Y\times Z\to k$ for a trilinear form on three copies of $k^n$, with $M(x):Y\to Z^*$ its slices. For $A,B$ let $\mathcal I(A,B)$ denote all triples of invertible matrices satisfying
$$
                    A(x,y,z)=B(fx,gy,hz).
$$

**Research draft. Theorem 1.** Over every fixed finite field there is a deterministic algorithm which on **every pair** lists $\mathcal I(A,B)$ exactly, without an oracle. Its bit running time $T$ satisfies
$$
           \mathbb E_{A}\max_{B} T(A,B)
                     \le q^{n/2+O_q(\sqrt n)}
                     \tag{1}
$$
for $A$ uniform. In particular the target may be chosen after seeing the source. The algorithm makes no distributional assumption to be correct.

The starting point is the [two-subspace algorithm](../TensorSearchAndDeterminants/SingularSlices.md). Its test may decline, and declaring that event rare alone does not justify (1). We supply two further stages with separate tail bounds. The last one involves a constant number of slices and a possibly very large space of intertwiners. The size of this space on the source side has bounded second moment.

**Consequences.** The same expected bound gives the exact number of isomorphisms, the entire automorphism group as a list, and search with any additional polynomial-time test on a triple. This includes arbitrary simultaneous determinant constraints, extra input tensors of polynomial total size, preservation of supplied forms, or requiring that the three maps coincide. In the last case one obtains ordinary change of variables of a general trilinear form. The source in the estimate is uniform on the full cube, so this consequence does not cover the distribution of a random alternating or symmetric form.

## 2. First stage and the size of a typical orbit stabilizer

Use the original cyclic walk of [the two-subspace proof](../TensorSearchAndDeterminants/SingularSlices.md), shortened to twelve first-mode vertices as in [the pencil shortcut, §§3–4](Rectangular.md). Specifically try the first slice plus a scalar times the twelfth over a fixed extension of size greater than $n$, with all the remaining marked matrices used in the basis queue. The two endpoint matrices have one missing column and one missing row respectively, and at most 22 more prescribed zeros between them. The singular pencil estimate in that proof applies, while $12s(n-s)/4$ still beats the exponent $2s(n-s)$ in the interior of the common-subspace count. At the endpoints eleven matrices still pay at least $n-2$ equations each before diagonal loss. This yields the same fixed-line failure bound $q^{-n+O(\sqrt n)}$ and the following two properties of the pointed comparison. Its work and number of choices at each projective line are at most
$$
                 R=q^{O_q(\sqrt n)}.
$$
Each occurrence of a record transports to a corresponding occurrence under every isomorphism. Matching two occurrences gives all triples realizing that match for invertible slices, by trying the two scalar parameters. For singular slices an occurrence specifies three ordered bases and equality of the recorded tensors gives the corresponding triple. For a fixed source occurrence and a fixed transporter the target data are determined up to the listed choices at the image point. We use the uncompressed lists.

As there, take complementary-sized coordinate spaces of dimensions $\lceil n/2\rceil$ and $n+1-\lceil n/2\rceil$. Run the test requiring nonempty lists on every enumerated source line. The failure probability is at most $q^{-n/2+O_q(\sqrt n+\log^2 n)}$. On acceptance sort and join the two lists by ordinary record, trying every matched pair. Remove duplicates by sorting. Completeness follows from the intersection argument applied to **each** triple. For each source occurrence, every match yields a transporter and the image line is forced by that transporter. There are at most $R$ choices at the image line. Thus the time is at most
$$
                    q^{n/2} R^{O(1)}(1+|\mathcal I(A,A)|),
$$
since a nonempty transporter is a coset.

For completeness $\mathbb E|\mathcal I(A,A)|=O_q(1)$. For a matrix let its defect $a$ be $n$ minus its largest geometric eigenspace dimension. If $a<n/2$ that eigenvalue is rational by Frobenius, so at most $q^{1+2na}$ matrices have this defect, by factoring the difference from a scalar through dimension $a$. The same bound is trivial otherwise. For a triple with maximum defect $a$, the fixed subspace on tensors has codimension at least $an^2$. Triangularize the other two actions over the algebraic closure and solve successively in the remaining factor. Each diagonal block has nullity at most $n-a$. Extension of scalars preserves rank. The contribution from $a>0$ is therefore at most
$$
                \sum_{a=1}^n (a+1)^3 q^{3+6na-an^2}.
$$
The scalar triples cost at most $(q-1)^3$. This proves the first-stage estimate.

## 3. A supply of singular slices

Here and below $D$ denotes an arbitrary fixed positive integer. All sufficiently-large-dimension thresholds in this argument may depend on $q,D$.

**Lemma 2.** There is a fixed integer $b=b(q,D)$ such that, on splitting a coordinate basis of $X$ into disjoint blocks of size $b$ and ignoring a remainder, at least $4D$ different blocks have a singular slice at some nonzero vector in their span, except with probability at most $q^{-2Dn}$.

**Proof.** First fix $b$. Let $L=(q^b-1)/(q-1)$ and take one representative $u_i$ of each projective point of a block. Expose the first $n-1$ rows of all the block matrices. If every $M(u_i)$ is invertible, all the resulting rectangular matrices have full row rank and their right kernels are lines $[v_i]$.

The chance that all these rectangular matrices have full row rank but the $v_i$ are dependent is $q^{-n+O_{q,b}(1)}$ or less. Indeed at the first dependence, say index $j$, the earlier vectors are independent. The tensors $u_i\otimes v_i$ through index $j$ are still independent. In an expression of $v_j$ in the preceding basis, a nonzero coefficient would require $u_j$ proportional to the corresponding earlier $u_i$ for a dependence of the tensors. For any specified sequence of this kind the kernel equations have probability $q^{-(n-1)j}$ by independence of rows. There are at most $q^{n(j-1)}q^{j-1}$ possible lines and a bounded number of indices for fixed $q,b$.

For independent $v_i$ the last-row evaluations are independent uniform scalars, still conditional on all the earlier rows. Thus the probability the entire block has no nonzero direction with singular slice is at most
$$
                       (1-1/q)^L + q^{-n+O_{q,b}(1)} .
$$
Choose $b$ so large that the first term is less than $\tfrac12 q^{-4Db}$. For sufficiently large $n$ the whole bound is at most $q^{-4Db}$. Disjoint blocks are independent, so allowing fewer than $4D$ exceptional blocks in a list otherwise having no singular slices costs at most
$$
          \sum_{i<4D}\binom{\lfloor n/b\rfloor}{i}
                        q^{-4Db(\lfloor n/b\rfloor-i)}
                      \le q^{-2Dn}.
$$
This proof is asymptotic even for fixed $q$. The dimension needed for this estimate can be very large. $\square$

## 4. A second stage with an arbitrarily small exponential tail

**Lemma 3.** For fixed $D$, a deterministic procedure finds one successful pointed record on the source, or reports failure, in time $q^{O_{q,D}(\sqrt n)}$. Its failure probability is at most $q^{-Dn}$.

Use Lemma 2 and select one singular line from each of $4D$ different successful blocks. Run the singular-slice construction of the [two-subspace proof, §§3–6](../TensorSearchAndDeterminants/SingularSlices.md) at each line, with the same twelve-vertex shortcut as in §2, changing the kernel enumeration cap to $\lceil\sqrt{(2D+3)n}\rceil$. This raised cap is also used for comparisons with target lines in this stage. A union bound on coranks over all three modes as in that proof gives probability at most $12q^{-(2D+2)n}$ that the cap can ever matter. Noninjectivity of the first slice map has probability at most $q^{n-n^2}$.

We give the joint estimate in detail. Fix the $4D$ root lines before exposing any entries. Their number of possible selections is at most $(nq^b)^{4D}$. We bound the event that all are singular and all their attempts fail. No conditioning on how the selection rule picked the lines is needed.

Start with all the roots marked. For counting purposes follow one path at a time in cyclic mode order. Each edge demands zero contraction on the pair of vertices. Continue until a path has its prescribed length, or its next vertex is dependent on the vertices already marked in its mode **anywhere**. In the latter case retain this final edge for counting, do not add its endpoint to the independent set, and end the path. Nonzero choices always exist by squareness. Successful full paths in this counting process are among the paths actually tried when the cap does not intervene. Let $j=O_D(\log(n+1))$ be the total number of edges and let $a$ paths end by dependence.

For any fixed such configuration the edge equations have rank at least $nj-O_D((1+j)^2)$. For example the edges from $X$ to $Y$ have independent first endpoints, since each marked independent vertex is used at most once as a departing vertex. Their two-vector tensors are independent even if some second endpoints are dependent. Evaluate the zero contractions only on a complement of the span of marked vertices in $Z$. This gives $n-O_D(1+j)$ equations per edge. Use the other two orientations in the same way. These three families involve disjoint blocks of entries in adapted bases because exactly one mode is in the complementary space, a different one in each family.

There are at most $q^{n(j-a)+O_D((1+j)^2)}$ configurations with these counts for fixed roots. Each independent new vertex has at most $q^n$ choices and each dependent endpoint has at most $q^{4D+j}$. The path lengths and dependence patterns fit in the displayed allowance. Therefore configurations with $a\ge2D$ cost at most $q^{-2Dn+O_{q,D}(\log^2(n+1))}$ in total.

If $a<2D$, keep just $2D$ complete paths, forgetting **all** requirements from the other paths. These complete paths have jointly independent vertices in each mode. Fix their vertices, extend to bases and condition only on their edges. All forced entries are zero. Each path uses its own disjoint list of $X$ slices for its tests of invertibility and generation. Relative to conditioning just on its own edges, the only additional constraints on this list are zero entries from the other paths' $Y$ to $Z$ edges, at most $O_D(\log^2(n+1))$ entries. Conditioning on that many independent coordinate zeros increases a probability by at most $q^{O_D(\log^2(n+1))}$. For each path the failure of its matrix tests for one fixed scaling has conditional probability at most $q^{-n+O_{q,D}(\log^2(n+1))}$ by the endpoint pencil estimate and spanning argument recalled in §2. Under the joint edge conditioning these failures are independent since they examine disjoint slices with independent remaining entries. The injectivity requirement for completing the bases was handled separately.

Multiplying the $2D$ bounds and summing over the configurations of the retained paths using the same count with no dependent endpoints gives $q^{-2Dn+O_{q,D}(\log^2(n+1))}$. Together with Lemma 2, the root count and the two exceptions above, this proves Lemma 3 for sufficiently large $n$. $\square$

When the first stage fails, use Lemma 3 with $D=32$. If a source record is found, keep one occurrence fixed and try all projective lines in the target, using the same raised cap. Every isomorphism takes this source occurrence to one that is tried. Conversely verify every returned triple. This stage has worst-case cost $q^{n+O_q(\sqrt n)}$, so after multiplying by the first-stage failure probability its contribution to (1) is acceptable. The probability of reaching the final stage is at most $q^{-32n}$ unconditionally.

## 5. Exact completion on the remaining inputs

Take $r=12$ and fix the first $r$ basis vectors of $X$. For smaller dimensions exhaustive search suffices. Write $A_i$ for the corresponding matrices. Let
$$
             E(A)=\{(P,Q): P A_i=A_i Q,\ 1\le i\le r\}
$$
with no invertibility condition. The notation $|E(A)|$ counts elements, not dimension. We claim
$$
                        \mathbb E |E(A)|^2=O_q(1).
                        \tag{2}
$$
For any pair $(P,Q)$ let $a$ be the larger eigenvalue defect as in §2, now allowing singular matrices. The linear map $M\mapsto PM-MQ$ has rank at least $na$. For the defect of $P$ triangularize $Q$ and solve for one column at a time. Transpose for the other bound. In the expansion of the second moment there are two pairs. Take $a$ maximum over their four matrices. Simultaneous membership costs at least $na$ constraints on each of the $r$ independent slices, using just the pair attaining the maximum. The contribution with $a>0$ is bounded by
$$
                   \sum_{a=1}^n(a+1)^4 q^{4+8na-rna}.
$$
At $a=0$ there are at most $q^4$ possibilities. This proves (2).

Enumerate the possible images of the $r$ basis vectors in the target's first mode, at most $q^{rn}$ lists. For corresponding target slices $B_i$ solve the linear system
$$
                         PA_i=B_iQ
$$
in matrix entries. **Skip any solution space whose dimension differs from that of $E(A)$.** Indeed an invertible solution $(P_0,Q_0)$ would identify the two spaces by left multiplication by $P_0,Q_0$ in their respective coordinates. For every space retained enumerate all its solutions. This protects the running time from arbitrarily large spaces of singular maps on an adversarial target.

For each invertible pair set $g=Q,\ h=P^{-\mathsf T}$ and solve linearly for all $f$ satisfying the prescribed images and $PM(x)=M_B(fx)Q$ on the entire domain. If $M_B$ is injective there is at most one. Otherwise let $l=\dim\ker M_B$. Reject at the start of this stage if the source and target kernel dimensions differ. There are at most $q^{nl}$ maps to enumerate, retaining only invertible ones. Thus time is at most a polynomial factor times $q^{rn}|E(A)|q^{nl}$, with $l$ now determined by the source.

For $l=0$, (2) and Cauchy–Schwarz bound the expected contribution, apart from polynomial factors, by
$$
                     O_q(1)\, q^{rn} q^{-16n}.
$$
For $l\ge1$ the probability that the slice map kills some $l$-space is at most $4q^{l(n-l)-n^2l}$ by a union bound. Again use (2) and Cauchy–Schwarz, this time discarding the condition of reaching the final stage. The extra contribution is bounded up to polynomial factors by
$$
                 O_q(1)\sum_{l=1}^n q^{rn+nl+(l(n-l)-n^2l)/2},
$$
which tends to zero. This proves (1). All cutoffs and all enumeration rules are deterministic. One may use any bounded-dimension exhaustive fallback needed in these arguments, or skip directly to the final stage when the stated lists cannot be formed. $\square$

The result is an expected cost over uniform first inputs for a total deterministic procedure. It supplies neither a worst-case bound of the same size nor a sublinear exponent. In particular it still leaves [the subexponential question for three-tensors](https://arxiv.org/pdf/2604.00591#page=14) open.

## 6. Adversarial presentations and uniform matrix spaces

**Theorem 4.** For fixed $q$ there is a deterministic exact listing algorithm satisfying the stronger estimate
$$
       \mathbb E_A\ \max_{A'\simeq A,\,B} T(A',B)
                      \le q^{n/2+O_q(\sqrt n)} .
$$
Here $\simeq$ permits independent changes of basis in all three modes. In particular this covers a uniform $n$-dimensional space of square matrices of side $n$, even if an adversary chooses its ordered basis and both ambient bases after seeing the space.

The following changes are important because a single predetermined set of source labels need not remain typical when the basis is chosen adversarially.

**First stage.** Use $d=\lfloor n/2\rfloor$. Construct $q^{n-d}$ pairwise disjoint sets of projective points of $d$-spaces. Identify $X$ with $U\oplus F$ where $F=\mathbb F_{q^{n-d}}$ and $U$ is a $d$-dimensional $k$-subspace of $F$. Use the graphs $u\mapsto au$ for $a\in F$. Distinct graphs meet only at zero. An irreducible polynomial for this construction can be found by enumeration and irreducibility tests in $q^{n-d}\operatorname{poly}_q(n)$ time. Try the graphs until one has complete coverage by the pointed lists. Then use the original target list in dimension $n+1-d$. Failed graphs need no target comparison.

Let $F_0(A)$ count the points of the entire projective space with empty first-stage list. This count is invariant under changing bases by equivariance. Its expectation is at most $q^{O_q(\sqrt n)}$ by the fixed-line estimate. At most $1+F_0(A)$ graphs are tried, even in the worst presentation. The cost of the single target comparison is bounded as in §2. The chance of exhausting the graphs is at most $q^{-(n-d)+O_q(\sqrt n)}$ by Markov's inequality. Thus the first stage has the desired mean cost.

**Second stage.** Instead of searching just the coordinate blocks, try every projective source point until one singular-slice record with the raised cap is found. Compare that occurrence against all target points as in §4. This still costs at most $q^{n+O_q(\sqrt n)}$, incurred only when the graphs are exhausted. Having no such point is invariant under changes of bases and implies failure of Lemma 3 in the originally sampled presentation. Its probability is at most $q^{-32n}$.

**Last stage.** Among all ordered independent $r$-tuples of source labels, select one minimizing the size of the space $E$ in §5, using linear algebra and comparing dimensions. The selection costs $q^{rn}\operatorname{poly}_q(n)$, charged only on reaching this stage. Extend the selected tuple to a basis, then apply §5 to these slices. The minimum is invariant, since a label map permutes the tuples and a change of ambient bases conjugates the two coordinates of their endomorphisms. In each presentation it is at most the size used in (2) on the originally sampled tensor. The kernel dimension is invariant too. Thus the same second-moment calculation applies to the maximum over presentations.

Finally condition on injectivity of the originally sampled pencil, an event of probability at least $1-q^{n-n^2}$ for $n>1$. Its image is a uniform $n$-space in $M_n(k)$ because every such space has equally many ordered bases. All presentations of that space are included in the maximum. This proves the matrix-space assertion. $\square$

# Subexponential tensor search on a set of density tending to one over growing fields

**Research draft.** Let $k=\mathbb F_q$. A cube is a trilinear form on $X,Y,Z$ of common dimension $n$. A transporter from $A$ to $B$ is a triple of invertible maps satisfying $A(x,y,z)=B(fx,gy,hz)$. The modes are distinguished.

**Theorem.** For every sequence of prime powers $q=q(n)\to\infty$, a deterministic algorithm recognizes a basis-invariant class of cubes of uniform probability $1-o(1)$. On each accepted source and against **every** target it lists the entire transporter. The test and comparison together take $q^{o(n)}$ bit operations. There is no isomorphism oracle. Rejection gives no decision.

More quantitatively, try lengths $3s$ for $3\le s\le S$, where $S\le n^{1/4}$. Put $H_S=\sum_{s=3}^S 1/s$. For $S/q$ sufficiently small and $n$ sufficiently large the acceptance probability is at least
$$
          1-O(1/H_S+S/q)-q^{-n+O(S^2)}
$$
and the time is $2^{O(nS)}q^{O(S)}$. Take for example $S=\lfloor\min(n^{1/4},\sqrt{\log_2 q})\rfloor$, declining if this is below three. The proof also gives a tradeoff with **fixed** $S$ and absolute exponential base in $n$.

The result extends [the rational six-cycle argument](SixCycles.md) by summing over periods. The harmonic sum is important. One bounded period alone has a bounded expected number of cycles. We use the elimination lemma of [the geometric construction, §4](NextSelection.md). The convention in [Li et al., Problem 1.5 and §2.1](https://arxiv.org/pdf/2604.00591#page=14) fixes the field. That case remains open. Nor does the density statement control the mean cost of a total algorithm.

## 1. Marked cycles

Use cyclic indices modulo $L=3s$, and let $e_i$ be successively in modes $X,Y,Z,X,Y,Z,\ldots$, starting at $X$. Write $A$ with arguments assigned by mode, even if displayed in a different order. Require the $s$ projective lines of each mode to be independent and impose
$$
                          A(e_i,e_{i+1},-)=0\qquad(i\bmod L).
                          \tag{1}
$$
For fixed representatives choose bases beginning with the marked vectors. The edges kill $L$ coordinate lines of entries. Within each pair of modes the edges form a matching. Exactly adjacent edges intersect and there are no triangles. The probability of (1) is $q^{-L(n-1)}$. Throughout §§2–3 we condition only on these zeros. All other entries are independent uniform.

Call an ordered cycle good if every marked slice has rank $n-1$, it is a simple zero on the product of projective spaces, and the basis construction in §2 works for at least one choice of representatives. These properties are invariant under cyclic shifts by three. For the basis construction this follows since generation uses the whole set of operators and seeds. We show that the conditional failure probability is
$$
                         O(s/q)+q^{-n+O(s^2)} .
                         \tag{2}
$$

## 2. Basis recovery

A uniform square matrix of side $a$ with a prescribed zero matching of at most $a$ positions is singular with probability $O(1/q)$ for $a\ge3$. For a kernel line supported on at least two coordinates every row still gives an independent equation. Sum $q^{-a}$ over these lines. The $a$ coordinate lines cost at most $a q^{-a+1}$ together. Each marked slice has one zero row and column, with just a zero matching additionally prescribed in the remaining square. This proves the rank requirement except at cost $O(s/q)$.

Use the $s$ slices $M_i:Y\to Z^*$ at the marked $X$ vectors. Their sum $D$ has independent uniform entries except for the zero matching between marked $Y,Z$ vectors. Indeed outside that matching at most two summands of an entry are forced to vanish, and $s\ge3$. Thus $D$ is invertible except at cost $O(1/q)$.

Start with all marked $Y$ vectors. Close their span under every $D^{-1}M_i$ by retaining successive independent vectors in a fixed queue order. If the result has dimension $a<n$, there are spaces $U\subset Y,V\subset Z^*$ of dimension $a$ with $U$ containing all marked $Y$ vectors and $M_iU\subset V$ for every $i$. Here $V=DU$. For each $s\le a<n$ the number of pairs is at most $16q^{(2a-s)(n-a)}$ by the Gaussian coefficient bound.

Set $b=n-a$. Of the $s$ zero rows, let exactly $j$ have their row hyperplanes containing $V$. Their defining vectors are independent, so $j\le b$. The pair count refines to at most $16\binom{s}{j}q^{(2a-s)b-aj}$ by choosing $V$ inside their intersection. In each slice the domain projects to dimension $a-1$ after omitting its zero column. Within its row hyperplane the codimension of the allowed image is $b-1$ for the $j$ containments and $b$ otherwise. Before imposing the extra zero matchings, the independent matrices therefore pay $(a-1)(sb-j)$ equations. The surplus over the exponent in the pair count is
$$
                  (a-1)(sb-j)-(2a-s)b+aj=(s-2)ab+j .
$$
The extra matchings cost at most $s^2$ in the exponent. Summing over $a,j$ gives failure probability at most $q^{-n+O(s^2)}$ since $a(n-a)=(n-1)+(n-a-1)(a-1)$ and $a\ge3$.

When the queue spans, use its basis of $Y$ and the dual of its $D$ image as a basis of $Z$. If the full slice map from $X$ is injective, use the reduced row echelon basis of its image in these coordinates and pull back to $X$. Noninjectivity costs at most $q^{n-n^2+O(s n)}$ by dividing the unconditional bound by the probability of (1). For the recovery estimate we used just one fixed choice of representatives. All scalings are tried by the algorithm. The images of the actual vectors under any transporter occur among these trials and then the recovered bases transport exactly.

## 3. Simplicity

Write a tangent vector at the tuple as $t_i$ modulo $ke_i$, taking the coefficient at $e_i$ to be zero. The differential equations are
$$
            A(t_i,e_{i+1},-)+A(e_i,t_{i+1},-)=0 .
            \tag{3}
$$
On the rank event in §2 any nonzero solution has all $t_i$ nonzero. Indeed a zero propagates to the next vertex by the one-dimensional kernel property. It suffices to work over $k$ because matrix rank is unchanged by field extension.

Call the unmarked $r=n-s$ coordinates in each mode external and let $u_i$ be the external projection of $t_i$. We bound the probability of (3) for fixed variations under the original conditioning (1). In particular we do not condition the free entries on rank.

**Independent projections.** Suppose the $u_i$ in each mode are independent. Use them as part of external bases. First test (3) at all external coordinates. Its terms using entries with two external indices have the form
$$
               R_i(-,u_{i+1})+R_{i+1}(u_i,-)
$$
where $R_i$ is the independent free matrix at $e_i$, ordered on the modes of $i-1,i+1$. These $Lr$ equations have full row rank in those matrices. A left relation with test vectors $w_i$ requires
$$
               w_i\otimes u_{i+1}+u_{i-1}\otimes w_{i-1}=0
               \quad\text{for each }i .
               \tag{4}
$$
A nonzero relation propagates around the cycle and forces $w_i$ proportional both to $u_{i-1}$ and to $u_{i+2}$, impossible.

Now test (3) at the marked vectors of the missing mode. These equations use no entries with two external indices. For edge $i$ the test at $e_{i-1}$ uses just one free one-external entry $A(u_i,e_{i+1},e_{i-1})$ in addition to internal terms. It coincides with the preceding edge tested at $e_{i+1}$. Retain one of each such pair. For each of the other $s-2$ tests on the edge both one-external entries are free. No such entry can appear twice among the retained equations. Indeed the external basis vector $u_i$ can occur only on the two edges incident to $e_i$, and repetition would require the two other indices to be its predecessor and successor, precisely the duplicated test just removed. Thus the marked tests add $L(s-1)$ independent equations. The total is $L(n-1)$. Summing over tuples up to one simultaneous scalar costs at most $1/(q-1)$ in probability.

**All projections nonzero, with a dependence.** The number of variation tuples is at most $q^{Lr-r+O(s^2)}$, by choosing all but one projection freely, the remaining one in a marked list's span, and all inner components freely. Equation (4) gives left nullity at most one since a nonzero $w_i$ must be proportional to $u_{i-1}$ and forces the whole relation. The external tests alone therefore bound this contribution by $q^{-n+O(s^2)}$.

**Some but not all projections zero.** Suppose $p$ projections are nonzero. At least $p+1$ edges meet a nonzero projection. Use just those external tests. In a left relation set $w_i=0$ on unused edges. For each used edge, either $u_{i+1}\ne0$, forcing $w_i$ into the span of $u_{i-1}$ by (4), or $u_i\ne0$, forcing it into the span of $u_{i+2}$ by the next equation. Hence the rank is at least $(p+1)r-L$. The tuples number at most $q^{pr+O(s^2)}$, including the choices of zero pattern, giving the same small contribution.

**All projections zero.** There are at most $q^{O(s^2)}$ tuples. For any edge with nonzero internal variation at its first vertex the first term of (3) tested on external coordinates uses a nonzero combination of free entries. Indeed in the matching the only partner of $e_{i+1}$ in the first mode of this edge is $e_i$, whose coefficient in $t_i$ vanishes. The second term uses disjoint entries. This costs $r$ equations. These four cases establish (2).

## 4. Counting different periods

Count good ordered cycles with weight $1/s$ for length $3s$, and let $W$ be the sum. Write $P=(q^n-1)/(q-1)$. The number of ordered tuples at period $s$ is
$$
              \left(\prod_{a=0}^{s-1}\frac{q^n-q^a}{q-1}\right)^3.
$$
Multiplying by $q^{-3s(n-1)}$ gives $1+O(S/q)$ uniformly in this range. Thus
$$
       \mathbb EW=H_S(1+O(S/q)+O(q^{-n+O(S^2)})).
$$
If two good cycles share any line, the one-dimensional kernels propagate the coincidence. Independence within each mode ensures the first return occurs at the stated period. Consequently the cycles have the same period and differ only by a shift. Their contribution to $\mathbb EW^2$ is exactly $\mathbb EW$.

For periods $s,t$ put $m=s+t$. If their joint lists in all modes are independent, there are at most $P^{3m}$ choices and all forced coordinate lines from different cycles are disjoint. The weighted contribution summed over periods is at most $(1+O(S/q))H_S^2$.

Suppose there is no shared line and the joint lists have dimensions $m-d_X,m-d_Y,m-d_Z$, with $d=d_X+d_Y+d_Z>0$. The number of choices is at most $q^{(3m-d)n+O(S^2)}$ by choosing spanning sublists. For a mode pair $X,Y$ let $l_{XY}$ be the dimension of intersection of the spans of the two cycles' $XY$ edge tensors. Define $l_{YZ},l_{ZX}$ similarly, with sum $l$.

We have $l_{XY}\le d_X,d_Y$, **strictly** in both bounds if $l_{XY}>0$. To see this, write elements of the intersection in the independent matched coordinates of the first cycle. Let $a$ be the number of matched positions used anywhere in this subspace. The span of all first-factor supports has dimension $a$, by contracting against dual coordinate vectors in the other factor. It is contained in the intersection of the two vertex spans, of dimension $d_X$. The same holds in $Y$. If $a=l_{XY}>0$, the intersection is the whole coordinate subspace on those positions. It would contain a rank-one edge tensor, which in the other matching must also be a single edge up to scalar. This contradicts disjointness. The three cyclic inequalities imply $d-l\ge1$.

Test each edge on a complement of the joint span in the missing mode. The three sets of tests use disjoint blocks of entries. They cost at least $(3m-l)(n-m)$ equations. Thus the contribution of dependent disjoint tuples, including summing the dimension choices and periods, is at most $q^{-n+O(S^2)}$. Altogether
$$
       \mathbb EW^2\le\mathbb EW+(1+O(S/q))H_S^2+q^{-n+O(S^2)}.
$$
Cauchy–Schwarz gives the asserted lower bound on $\Pr[W>0]$.

## 5. The algorithm

For each period take affine charts fixing a coordinate at each vertex to one. Keep the $ZX$ equations in full. Omit one component of each $YZ$ equation using the nonzero coordinate of the next $X$ vertex, whose contraction is already zero. For each $XY$ edge omit two components using a nonzero minor of its preceding and following $Z$ vertices. Their contractions are already zero by the other edges. This is valid locally also for the differentials, so the resulting $3s(n-1)$ equations of degree at most two have a nonsingular square Jacobian at every simple cycle on the chart. There are at most $n^{O(s)}$ charts including the minor choices.

Apply [simple-root enumeration](NextSelection.md) to each chart, keeping rational solutions only. Test all chart restrictions, independence, the original equations, the full differential rank, the marked slice ranks and recovery. Each chart takes $2^{O(ns)}q^{O(1)}$ time before the $q^{O(s)}$ scalar trials. Compare the bases for accepted cycles of like period on both sides, verifying every resulting triple and removing duplicates. The product of two such list sizes still fits the time bound. Equivariance in §2 proves completeness on acceptance. The test uses the source alone. This proves the theorem. $\square$

## 6. A sharper probability law

There is a more precise tradeoff. Suppose $3\le S\le n^{1/4}$, put $K=\lceil 12\log(S+1)\rceil$ with natural logarithms and assume $KS/q$ is sufficiently small. For the test using exactly the good cycles above,
$$
       \Pr[\text{decline}]
          = e^{-H_S}+ O\left(S^{-3}+\frac{K S^2}{q}\right)
                       +q^{-n+O(K^2 S^2)} .
          \tag{5}
$$
In particular for the growing choice of $S$ in the theorem the decline probability is asymptotic to $e^{3/2-\gamma}/S$, where $\gamma$ is Euler's constant. For any fixed finite list of distinct periods $s\ge3$ the numbers of good cycles up to rotation converge jointly to independent Poisson variables of means $1/s$ as $n,q\to\infty$.

**Joint incidence estimate.** Consider $h$ ordered, distinct cycles up to rotation, with specified periods $s_i$ and $m=\sum_i s_i\le KS$. Good cycles must be disjoint on lines by propagation. First count the tuples independent within every mode across the whole collection. All forced lines again intersect only at adjacent edges, so their incidence probability is $q^{-3m(n-1)}$. Given incidence, the chance that some cycle fails the other conditions is
$$
                    O(m/q)+q^{-n+O(m^2)}.
$$
Here are the changes to §§2–3 to justify this uniform estimate.

* Each marked matrix still has one zero row and column and at most $m$ further zeros in a matching. The sum $D$ for any one cycle still has just a prescribed zero matching, now of size $m$. The subspace count loses at most $s_i m$ in the exponent from these extra entries. The noninjectivity estimate uses $3m(n-1)$ for the cost of conditioning.
* In testing the differential of one cycle take all $m$ marked vectors per mode as internal, with $r=n-m$ external coordinates. Its variations have $m-1$ inner parameters each. All two-external blocks are free. With independent projections the tests on the additional marked vertices have both one-external terms free, since the other marked argument is on the original cycle. There are no extra repetitions. Thus the marked tests now add $3s_i(m-1)$ equations. In the three exceptional cases replacing $s$ by $m$ in the size of the internal spaces only changes the lost exponent to $O(m^2)$. In particular a nonzero internal variation still gives free coefficients when paired with the next vertex and tested externally. Sum the individual bounds over the cycles.

**Dependent tuples.** Write $a_X,a_Y,a_Z$ for the three joint span dimensions. The span of all $m$ edge tensors in $XY$ has dimension at least $a_X$, strictly greater if $a_X<m$. Indeed choose $a_X$ edges whose first factors are a basis. They are independent. If any further edge belonged to their span, contracting against a dual basis vector with nonzero coefficient would force its second factor proportional to an earlier one. This contradicts disjointness of the lines. The cyclically ordered pairs $YZ,ZX$ give the same bound using $a_Y,a_Z$. Thus with any dependence the total edge rank across pairs is at least $1+\sum a_i$. Testing on complementary coordinates as in §4 costs at least $(n-m)(1+\sum a_i)$ equations against at most $q^{n\sum a_i+O(m^2)}$ choices. The total contribution for these periods is at most $q^{-n+O(m^2)}$.

**Factorial moments.** Divide the independent ordered vertex count by $\prod_i s_i$ for rotations. By the product in §4 with $m$ in place of $s$, the expected number of the specified tuples is
$$
               \frac{1+O(m/q)}{\prod_i s_i}+q^{-n+O(m^2)}
$$
where the final term denotes an error bound. This holds also for any fixed $h$ and fixed periods once $n,q$ are large. It gives the asserted Poisson limits by joint factorial moments, since the limiting law has finite exponential moments. Equivalently one can apply inclusion-exclusion to each fixed vector of counts.

Summing the estimate over all period choices gives, for $1\le h\le K$,
$$
           \mathbb E\binom Wh
              =\frac{H_S^h}{h!}(1+O(KS/q))+q^{-n+O(K^2S^2)} .
$$
Here $W$ is integer-valued because all rotations are counted. The Bonferroni bounds through consecutive orders $K-1,K$ bracket its zero probability. The accumulated relative-error terms cost $O((KS/q)e^{H_S})=O(KS^2/q)$. Since $H_S\le\log(S+1)$, the alternating-series error is bounded by $(eH_S/K)^K=O(S^{-3})$. This proves (5). $\square$

## 7. Canonical representatives and matrix spaces

On acceptance, write the tensor in every recovered triple of bases. Return the lexicographically smallest array in fixed field coordinates, keeping a realizing triple of bases. The lists are equivariant because every choice of actual marked representatives is tried. Equal minimum arrays give an explicit isomorphism by matching bases, and isomorphic inputs have identical sets of arrays. This gives a **canonical representative** in the same time. The realizing bases need not be unique. Listing also permits imposing arbitrary polynomial-time conditions on the three maps, with the original uniform source hypothesis.

For a uniform $n$-dimensional subspace of $M_n(k)$ take its basis as slices. A uniform cube conditioned on injectivity has uniform image by counting bases, and the conditioning discards probability at most $q^{n-n^2}$. Acceptance and the minimum array are independent of the supplied basis and invariant under independent changes of row and column coordinates. Taking the span of the minimum array's slices therefore canonizes these matrix spaces under left-right equivalence. Dropping the label map lists every equivalence exactly once, since it is determined by the other two maps for injective pencils. In particular the growing-field result covers this distribution even with adversarial presentations. It does not imply the same density for ensembles with additional structure.

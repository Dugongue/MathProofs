# Joint quantum measurements for linear groups and tensor comparison

**Research draft.** We study algorithms given independently prepared quantum states encoding the same unknown transformation. A block protocol may process a fresh batch of states by an arbitrary quantum operation, keep unlimited classical information and carry a limited quantum register into the next batch. It may choose each operation from the preceding transcript. We count copies and give no upper bound on the gate cost of optimal joint measurements.

## 1. Results

* **General linear groups.** For coset states in $\mathrm{GL}_N(q)$ there is a family of order-two hidden subgroups such that distinguishing a uniform member from the trivial subgroup with polynomially many copies and constant advantage requires a joint measurement on $\Omega(N^2\log q)$ copies in the classical-memory block model. The lower bound persists with $o(N^2\log q)$ qubits carried between blocks. On this family even identification is possible with $O(N^2\log q)$ copies if processed jointly.
* **Projective actions.** Let $G=\mathrm{PGL}_n(q)$ act on $M=(q^n-1)/(q-1)$ lines. One sample of the hidden $g$ is the mixture, over uniformly random lines $x$, of the pure states
$$
                (|0,x\rangle+|1,gx\rangle)/\sqrt2.
                \tag{1}
$$
The threshold for identifying uniform $g$ is $\log_2 |G|$ copies up to an additive term tending to infinity in either direction. The same threshold holds for distinguishing the mixture over a common hidden $g$ from maximally mixed samples. For any fixed $\eta>0$, polynomially many copies processed in adaptive blocks with at most $(1-\eta)\log_2 M$ qubits retained between blocks require block size $\Omega(n^2\log q)$ for constant advantage.
* **Tensor application.** The projective lower and upper bounds transfer to one encoding of ordinary tensor comparison by pointed records, up to negligible error for polynomially many samples. The lower bounds concern the resulting state access model. They do not apply to arbitrary algorithms with access to the tensor entries.

The background includes [Ettinger, Høyer and Knill on distinguishing subgroup states](https://arxiv.org/abs/quant-ph/9901034), [Hallgren, Rötteler and Sen](https://arxiv.org/abs/quant-ph/0511148) and [Moore and Russell](https://arxiv.org/abs/quant-ph/0511149) on entangled measurements. In particular Corollary 17 of [Hallgren, Rötteler and Sen](https://arxiv.org/pdf/quant-ph/0511148#page=18) gives a lower bound of order $N(\log q+\log N)$ in the general linear group. We use a block-swap involution and give the full measurement calculation below. No priority claim is needed for the argument.

## 2. A representation estimate

All representations in this section are unitary over the complex numbers. For any finite group $G$ let $k(G)$ denote the number of conjugacy classes. Write $d_\sigma$ for the dimension of an irreducible $\sigma$. We use the orthogonal decomposition into irreducibles and Schur orthogonality. For clarity, averaging $\sigma(g)A\tau(g)^*$ gives an intertwiner. For inequivalent irreducibles it vanishes, and on identical irreducibles it is the identity times the normalized trace of $A$. Taking matrix units gives the coefficient orthogonality used below.

For representations $\pi,\tau$, consider $\pi(g)\otimes\tau(g)^*$, where $*$ denotes adjoint. Its mean acts as zero between inequivalent types and as the swap divided by $d_\sigma$ on a pair of identical irreducible factors, with multiplicity indices untouched. Indeed the coefficient expectation on these two factors is $\delta_{il}\delta_{jk}/d_\sigma$ for output indices $i,k$ and input indices $j,l$. This statement uses the adjoint, without requiring the whole expression to be a representation.

Let $v$ be a unit vector in the space of $\pi\otimes\tau$. Define $p_\sigma(v)$ to be the squared projection of $v\otimes\bar v$ onto type $\sigma$ under $\pi\otimes\bar\pi$ acting on the two first factors, leaving the other factors untouched. Put
$$
                  f_\pi(v)=\sum_\sigma p_\sigma(v)/d_\sigma .
$$
For unit $v,w$ the swap formula on the squared matrix coefficient gives
$$
 \mathbb E_g|\langle v,(\pi(g)\otimes\tau(g)^*)w\rangle|^2
       \le\sum_\sigma\frac{\sqrt{p_\sigma(v)p_\sigma(w)}}{d_\sigma}
       \le\frac{f_\pi(v)+f_\pi(w)}2 .
       \tag{2}
$$
Indeed in the squared expression the second representation is $\tau\otimes\bar\tau$. When taking norms of projections onto matched types one may drop the restriction on that second representation.

Suppose now $v$ is drawn from **any** ensemble with mean projector the normalized identity. Write $D=\dim\pi$ and $\chi_\pi$ for its character. Then
$$
               \mathbb E_v f_\pi(v)
                \le k(G)^{3/4}
                   \left(\mathbb E_g|\chi_\pi(g)/D|^2\right)^{1/4}.
                   \tag{3}
$$
To see this set $B(v)=\mathbb E_g|\langle v,(\pi(g)\otimes I)v\rangle|^2$. The character projector formula gives $p_\sigma(v)\le d_\sigma^2 B(v)$, by using $|\chi_\sigma(g)|\le d_\sigma$ in $d_\sigma\mathbb E_g\overline{\chi_\sigma(g)}(\pi\otimes\bar\pi)(g)$. Cauchy–Schwarz gives $f_\pi(v)^2\le\sum_\sigma p_\sigma(v)/d_\sigma^2\le k(G) B(v)$.

In the decomposition of $\pi$ write $m_\sigma$ for multiplicities and $w_\sigma(v)$ for squared projection weights of $v$ itself. Coefficient orthogonality gives $B(v)\le\sum_\sigma w_\sigma(v)^2/d_\sigma$. Indeed trace out all multiplicity and spectator coordinates of the projected vector in each type. Its positive matrix on the irreducible factor has trace $w_\sigma$ and squared Hilbert–Schmidt norm at most $w_\sigma^2$. Now $\mathbb E_v w_\sigma=d_\sigma m_\sigma/D$. Hence
$$
 \mathbb E_v B(v)\le\sum_\sigma m_\sigma/D
        \le \sqrt{k(G)\mathbb E_g|\chi_\pi(g)/D|^2}
$$
by character orthogonality. This proves (3).

## 3. Batches and quantum memory

On a bit and a $D_0$-dimensional space take states
$$
       \rho_g=\frac1{2D_0}
               \begin{pmatrix}I&U_g^*\\ U_g&I\end{pmatrix},
       \qquad \omega=I/(2D_0),
$$
where $U_g$ is unitary. In our cases $U_g$ is a representation evaluated at $g$, or the tensor product of one evaluated at $g$ with one evaluated at $g^{-1}$. The null input is $\omega$. Under the alternative the **same** uniform $g$ is used for every copy.

In a batch of $t$ copies put $D_*=(2D_0)^t$. Split $D_*(\rho_g^{\otimes t}-\omega^{\otimes t})$ as a sum over nonempty bit masks $S\subseteq[t]$. The mask operator carries bit string $b$ to $b\oplus S$, applying $U_g$ or $U_g^*$ on flipped positions according to the input bit, and identity elsewhere. Denote it by $A_S(g)$. For each $b,S$, rearranging factors gives $\pi(g)\otimes\tau(g)^*$ with spectators. One may replace $g$ by $g^{-1}$ for this individual second-moment calculation. Suppose the average of $f_\pi$ in (2) is at most $\beta_j$ on every normalized-identity ensemble for every such block of size $j=|S|$.

For any operation returning a classical result and a quantum system of dimension at most $R$, let $\Phi$ include both outputs. The average trace distance of its outputs is bounded by
$$
 \mathbb E_g\frac12\left\|\Phi(\rho_g^{\otimes t})-\Phi(\omega^{\otimes t})\right\|_1
       \le\sqrt R \sum_{j=1}^t\binom tj\sqrt{\beta_j}.
       \tag{4}
$$
An arbitrary fixed incoming auxiliary state can be included in the operation. The classical output may include an arbitrary transcript. We detail the dimension dependence.

Refine the classical result by retaining a Kraus index, so outcomes have operators $K_y$ with $\sum_y K_y^*K_y=I$. Discarding the refinement cannot increase trace distance. Write the rows as bras of vectors $v_{yi}$ with at most $R$ rows per $y$, and $w_y=\sum_i\|v_{yi}\|^2$. Omit zero weights. For one mask, write $v_b$ for the bit components of any row vector $v$. Put
$$
                  L(v)=\sum_b \|v_b\|^2 f_b(v_b/\|v_b\|),
$$
skipping zero terms. Use the function of (2) for the factor choice of that mask, with separate functions $L_{\rm in},L_{\rm out}$ on input and output. The output index corresponding to $b$ uses exactly the same rearrangement and choice of inversion as that input. For arbitrary row vectors $v,w$, the triangle inequality in mean square over $g$, followed by Cauchy–Schwarz over $b$, gives
$$
       \mathbb E_g|\langle v,A_S(g) w\rangle|^2
          \le \|w\|^2 L_{\rm out}(v)+\|v\|^2 L_{\rm in}(w).
$$
Indeed split the square root of the right side of (2) into the sum of two square roots divided by $\sqrt2$, use Cauchy–Schwarz on each sum and square. Each component sees a normalized-identity ensemble upon weighting the nonzero row components by their squared norms, by Kraus completeness. Thus the sums of either $L$ over all rows are at most $D_*\beta_j$.

Sum the entry bounds to obtain
$$
   \sum_y\mathbb E_g\|K_y A_S(g) K_y^*\|_2^2/w_y\le2D_*\beta_j ,
$$
where $\|\cdot\|_2$ is Hilbert–Schmidt norm. Use $\|\cdot\|_1\le\sqrt R\|\cdot\|_2$, Cauchy–Schwarz over $y$ with $\sum w_y=D_*$, and divide by $2D_*$. Summing over masks proves (4). Integrals replace sums for continuous outcomes.

For $B$ adaptive batches multiply the maximum bound in (4) by $B$. In the hybrid comparison, replace early batches by null states first. The incoming transcript and memory at the batch being changed are therefore independent of $g$. Condition on the transcript and absorb its fixed conditional memory state into the operation, so (4) applies. Pad stopped branches with empty batches. For fixed $g$ all later processing, including later unchanged samples, is a channel and contracts trace distance. This also bounds the distance of the joint output **including the hidden $g$ as a classical register**, with an independent uniform $g$ on the null side. Consequently average identification probability is at most $1/|G|$ plus the bound. The number of copies per batch may depend on the transcript up to the chosen cap.

## 4. A coset-state lower bound for linear groups

First let $G$ be arbitrary and let $W=(G\times G)\rtimes C_2$ with the nonidentity bit swapping factors. Use the subgroups generated by the involutions $(g,g^{-1},1)$ for $g$ uniform in $G$. Use uniform superpositions of pairs $\{x,s_gx\}$ for a uniform $x\in W$ and the indicated involution $s_g$. The opposite convention is equivalent by group inversion. For the trivial subgroup the sample is maximally mixed.

Pairing the zero-bit element $(x,y,0)$ with $(gy,g^{-1}x,1)$ and swapping the zero-bit coordinates gives exactly the state of §3 for
$$
                      U_g=L_g\otimes L_{g^{-1}},
$$
where $L$ is the left regular representation. For a nonempty mask of size $j$ the forward part is $L^{\otimes j}$ and the other part uses its adjoint. The normalized character of the forward part is the indicator of the identity. Equation (3) therefore gives $\beta_j=(k(G)^3/|G|)^{1/4}$. With $B$ batches of size at most $t$ and memory dimension $R$, the average trace distance bound is
$$
                      B\sqrt R\, 2^t (k(G)^3/|G|)^{1/8}.
                      \tag{5}
$$

Take $G=\mathrm{GL}_r(q)$, $r=\lfloor N/2\rfloor$. The wreath product embeds in $\mathrm{GL}_N(q)$ by independent action on the two blocks, a swap, and identity on the possible leftover coordinate. The same lower bound applies in the ambient group. Indeed write an element uniquely as a member of $W$ times a chosen right-coset representative. Left multiplication by the involution preserves the second coordinate. Thus the ambient state is the state just analyzed tensored with an independent maximally mixed register.

We have $|G|\ge q^{r^2}/4$ by the invertible column count, and $k(G)\le 2^r q^r$. To see the latter, the rational canonical form gives a list of monic invariant factors, whose degrees sum to $r$. Even allowing arbitrary compositions and all monic polynomials gives this upper bound. For $B$ polynomial in $N,\log q$ and $\log_2 R=o(N^2\log_2 q)$, (5) tends to zero for $t\le N^2\log_2(q)/100$ and sufficiently large $N$. In particular any successful worst-case hidden subgroup algorithm in this model must exceed that batch size. Section 6 proves the matching order of sample sufficiency for unrestricted joint measurements on this promise family.

## 5. Projective states

Take $G=\mathrm{PGL}_n(q)$, let $P_g$ be its permutation matrix on lines, and put $U_g=P_g$. The state in §3 is exactly (1) after averaging the pure-state projectors over lines. Write $\phi(g)=\operatorname{tr}P_g/M$. For a mask of size $j$ we can put the larger of the two directions first in (2), so the first representation is $\pi=P^{\otimes a}$ with $a\ge j/2$. Its normalized character is $\phi^a$.

### Estimates at large mask sizes

For $n$ large, outside a subset of probability $q^{-n^2/3}$, one has $\phi(g)\le q^{-n/5}$. Indeed a geometric eigenspace of dimension greater than $3n/4$ has rational eigenvalue, since distinct Frobenius conjugates cannot both have such dimension. The representing matrix then differs from a scalar by a map of rank at most $n/4$. Factoring this difference bounds the number of exceptions in $\mathrm{GL}_n(q)$ by $q^{1+n^2/2}$. Otherwise the at most $n$ rational eigenvalues contribute at most $n(q^{3n/4}-1)/(q-1)$ fixed lines. These arguments are invariant under scalar changes of representative. Hence
$$
 \mathbb E_g\phi(g)^{2a}\le q^{-n^2/3}+q^{-nj/5}.
$$
As $k(G)\le2^n q^n$ by the quotient from the general linear group, (3) gives for $j\ge200$ and sufficiently large $n$ the valid bound
$$
                  \beta_j=q^{-n\min(j,n)/32}.
                  \tag{6}
$$

### Small masks

There is a sharper estimate useful for $1\le j<200$. Put $H=\mathrm{PSL}_n(q)$ inside $G$. Every irreducible of $G$ nontrivial on $H$ has dimension at least $D_1=q^{n-1}-1$. Indeed restrict to the elementary abelian subgroup of upper unitriangular matrices with arbitrary entries only in the first row above the diagonal. If it acts trivially, conjugation gives all elementary transvections, which generate the special linear group by elimination. Otherwise some nontrivial character occurs, and conjugation by the lower block $\mathrm{GL}_{n-1}(q)$ gives all $q^{n-1}-1$ nontrivial characters. To see transitivity, use any nontrivial additive character of the field applied to the coordinate pairing. The remaining irreducibles factor through the cyclic determinant quotient $G/H$ and are one-dimensional.

For a unit vector $v$ as in §2 let $w$ be its squared weight on the $H$-fixed part of $\pi$ including spectators. The total $p_\sigma(v)$ on the types trivial on $H$ is exactly
$$
          \mathbb E_{h\in H}|\langle v,(\pi(h)\otimes I)v\rangle|^2
                       \le w^2+1/D_1 .
$$
The equality is the invariant projection. The inequality follows by the same coefficient argument as in §2 on $H$. For $n\ge3$ the dimension bound also holds on $H$ itself since the lower block $\mathrm{SL}_{n-1}(q)$ still acts transitively on nonzero characters. The other types contribute at most $1/D_1$ to $f_\pi$. In a normalized-identity ensemble the mean of $w$ is the fraction of $H$-invariants in $P^{\otimes a}$. Every orbit of tuples projects onto all $M$ lines in the first position, so this fraction is at most $1/M$. We may therefore take
$$
                           \beta_j=1/M+2/D_1.
                           \tag{7}
$$

### Total cost of the masks

Suppose $t\le n^2\log_2 q/256$ and $R\le M^{1-\eta}$ with $0<\eta\le1$. For $j<200$ the contribution to (4) is at most a polynomial in $n,\log q$ times $M^{-\eta/2}$. For $200\le j<n$ use $\binom tj\le t^j$ and (6). For large $n$ we have $t q^{-n/64}\le q^{-n/80}$ uniformly in $q$, so even after multiplication by $\sqrt R\le q^{n/2}$ the sum decays exponentially in $n\log q$. For $j\ge n$ the bound is $\sqrt R\,2^t q^{-n^2/64}$. All contributions still vanish after polynomially many batches. This proves the projective block lower bound.

## 6. Threshold with unrestricted joint measurements

For either family write $D=2D_0$ for the one-copy dimension. Each $\rho_g$ is uniform on a projection $\Pi_g$ of rank $D/2$. For $t$ copies use $P_g'=\Pi_g^{\otimes t}$. Uniform hidden-element identification by any measurement has success at most $2^t/|G|$, since each state is bounded by $(2/D)^t I$ and the measurement effects sum to the identity.

For distinct elements define the one-copy overlap as $\operatorname{tr}(\Pi_h\rho_g)$. In the wreath family this is $1/2$, since the relative regular permutations have no fixed points. For projective states it is $(1+\phi(h^{-1}g))/2$ by the two-by-two blocks. Write
$$
           S_t=\sum_{h\ne g}\operatorname{tr}(P_h'\rho_g^{\otimes t}),
$$
independent of $g$. In both cases
$$
    S_t=(|G|-1)2^{-t}(1+o(1))+o(1)
       \quad\text{if}\quad t=\log_2 |G|+o(\log_2 |G|).
       \tag{8}
$$

Here are details for the projective case, including near-scalar elements. For a representative let $b$ be $n$ minus the largest geometric eigenspace dimension. At $b\ge n/10$ one has $\phi\le 2n q^{-n/10}$, so $(1+\phi)^t=1+o(1)$ uniformly even for growing fields. For $1\le b<n/10$, factoring the difference from the rational dominant scalar bounds the total number by $n q^{1+n^2/5}$. The fraction of fixed lines is at most $(q^{n-1}+q-2)/(q^n-1)$, since the sum of dimensions of rational eigenspaces is at most $n$ and concentrating all but one dimension maximizes the number among nonscalars. Thus their one-copy overlap is at most $0.76$ for large $n$. Since $t=(1+o(1))n^2\log_2 q$, their total contribution is $o(1)$, proving (8).

For the upper bound on copies, project successively onto the support of each candidate, stop at the first yes and output that element. For a unit vector $v$ in the true support, let $w$ be the unnormalized vector on the branch rejecting all earlier candidates. At each rejection of $P$, the squared distance from $v$ increases by at most $\|Pv\|^2$, since the new difference is $(I-P)(w-v)-Pv$. Consequently the squared distance just before the true test is at most the sum of all earlier wrong projection probabilities on the original vector. Success probability on $v$ is at least one minus twice the square root of that sum. Averaging over the true state gives error at most $2\sqrt{S_t}$. A null input passes some test with probability at most $|G|2^{-t}$, since earlier rejections leave unnormalized density bounded by the original scalar identity. Thus $\log_2|G|+\omega(1)$ copies suffice for both tasks.

For the lower bound on detection let $\bar\rho$ be the average of $\rho_g^{\otimes t}$. Its squared deviation relative to the maximally mixed state satisfies
$$
          D^t\operatorname{tr}(\bar\rho^2)-1
                      =\frac{2^t}{|G|}(1+S_t)-1 .
$$
This follows by expanding the double sum and using the projection form. The right side tends to zero for $\log_2|G|-\omega(1)$ copies by (8), and its square root bounds the trace norm distance by Cauchy–Schwarz. For both directions it suffices to consider additive gaps diverging more slowly than $\log_2 |G|$, by monotonicity under discarding copies. This proves the threshold claims. The sequential candidate tests may act jointly on all copies and can require a very large circuit.

## 7. Pointed tensor records as projective states

We spell out one use of (1). Let the two inputs be trilinear forms on three distinguished copies of $\mathbb F_q^n$. The sampler uses the [pointed records of exact comparison, §2](../ExactAverageTensorSearch/ExactAverage.md) with the [uniform estimates](../TensorCyclesAndSearch/UniformSearch.md). Here are the properties needed.

* Each first-mode projective point has a list, possibly empty, computed in $q^{O(\sqrt n)}\operatorname{poly}(n,\log q)$ time. At a fixed point of a uniform cube the probability of an empty list is $q^{-n+O(\sqrt n)}$ or smaller. Successful keys include the type of the construction. For the singular path branch the first ordered basis starts with the pointed vector. For the invertible branch the normalized pencil identifies the indicated line with the identity line.
* All transporters preserve the sets of keys at matched points. Equal keys give an isomorphism taking one indicated line to the other. Use the complete lists before any suppression of keys shared between different lines, and return the least key at each successful point under a fixed encoding.
* Except on $q^{-\Omega(n^2)}$ of uniform cubes the automorphisms are scalar triples with product one, by [the stabilizer estimate, §5](../ExactAverageTensorSearch/GramConsequences.md). Thus successful keys cannot repeat at different points of one such input.

Call a cube typical if it has this stabilizer and at most fraction $q^{-n/2}$ of its points fail. By Markov's inequality this holds except with probability $q^{-n/2+O(\sqrt n)}$. The property is basis-invariant. The worst-case cost per point is an evaluation bound and need not be polynomial.

Prepare a uniform bit $b$ and projective point $x$ in superposition, evaluate the indicated key using input $b$, uncompute all scratch and discard the key register. A failure uses a separate tagged key containing $b,x$. The uniform point state can be obtained from a power-of-two superposition by measuring membership in an initial segment of size $M$, accepting with probability above one half and retrying on failure. All key computations are deterministic and can be run reversibly, for instance by retaining their Boolean gate history and then reversing it.

For two typical inequivalent cubes the state is exactly $\omega$. For typical isomorphic cubes let $g$ be the projective first map of any transporter. All transporters give the same $g$. On every successful point the state has precisely the coherence in (1). On the failed points the off-diagonal pair is missing. These two-dimensional blocks are disjoint for different points. Consequently the trace distance to $\rho_g$ is at most $q^{-n/2}/2$ and the distance for $T$ copies is at most $Tq^{-n/2}/2$ by telescoping.

Thus a supplier choosing a uniform first cube and an independently uniform triple of changes of basis gives the alternative with uniform projective $g$ up to negligible error for polynomially many samples. Two independent uniform cubes give the null case up to negligible error since equivalence has probability at most $q^{3n^2-n^3}$ by orbit size. Alternatively one can condition on typicality. The estimates apply to observers receiving only the reduced states and public shape parameters. The group action is implicit in preparations, and the sampled point keys do not accompany the states.

An observer identifying $g$ can, if subsequently given the input arrays, use one matched successful line to recover an actual transporter by the pointed comparison. Independent uniform points succeed with high probability, with failure at most $q^{-n/2}$ per trial on a typical source. This last reconstruction uses additional input access. The block lower bound does not exclude faster algorithms with that access throughout, or algorithms retaining the key registers, querying the sampler coherently or using a different encoding. The result quantifies the information and the joint measurement requirement of this particular construction. $\square$

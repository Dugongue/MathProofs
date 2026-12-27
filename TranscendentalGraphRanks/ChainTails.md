# Approximation at every common rank by rounding chain tails

Use the graphs, integers and sign equations of [the graph rank construction](Proof.md). At every common rank $r\ge1$ the ambient dimension for $G_c$ can be taken at most

$$
r(N_c-\theta_c)+O_c(\log(2r))
$$

both for real orthogonal representations and for idempotents over any field of characteristic different from two. The same upper bound holds for ranks of fitting matrices of the complement with diagonal blocks $I_r$. The constants are uniform in the field.

## Matching finite shifts

A chain of length $t$ has $t$ coordinate vectors. Its shift sends each to the next and kills the last. Its initial and final events omit the last and first vectors, respectively. Restricting to the final event shortens each chain by one. Squaring on that event separates the remaining coordinates into chains of lengths $\lfloor t/2\rfloor$ and $\lfloor(t-1)/2\rfloor$. Empty chains are omitted.

**Matching lemma.**
Let two finite collections of chains have counts of lengths at least $t$ differing by at most $b$ for every $1\le t\le l$, and suppose no length exceeds $l$. One can match coordinates injectively from a subset of the first collection onto a subset of the second, leaving in total at most $bl$ coordinates unused. The matrix $P$ of this partial matching, extended by zero, satisfies
$$
 \operatorname{rank}(BP-PA)\le 4bl+2
$$
for the two shifts $A,B$.

**Proof.**
Total length is the sum of the counts. Match equal lengths first, preserving order. At each length at most $2b$ chains in total remain, by differencing consecutive counts. Concatenate the remaining chains on each side in arbitrary order and match the two lists up to the shorter length. The only possibly bad columns correspond to ends of source chains, preimages of ends of target chains, and the cutoff. There are at most $2bl$ remaining chain ends in all. A source vector past the cutoff has no successor before it. This proves the stated bounds.

**Construction.**
For every integer $q\ge1$ the system of Section 4 of the linked proof has symmetric signs with residuals of rank $O_c(\log(2q))$ and
$$
 \operatorname{rank} F=2q+O(\log(2q)),\qquad D=2q/\theta_c+O_c(\log(2q)).
$$
The signs may be chosen simultaneously over the reals and all fields of characteristic different from two.

**Proof.**
Set $l=1+\lfloor\log_2 q\rfloor$. For $t\ge1$ define
$$
 n_t=\lfloor q\,2^{1-t}\rfloor,\qquad
 m_t=\left\lfloor\frac{n_t+m_{2t}+m_{2t+1}}c\right\rfloor .
$$
Set the second sequence to zero beyond $l$, then compute downwards. Both sequences are nonincreasing in $t$. For the second, compare the two numerators at $t$ and $t+1$, using monotonicity already established at indices greater than $t$. Thus they are the tail counts of genuine chain collections, with multiplicities $n_t-n_{t+1}$ and $m_t-m_{t+1}$ at length $t$. Put the first collection on $F$ and a copy of the second on each $E_j$, using the corresponding shifts $T,S_j$. The copy maps $V_j$ are exact. Summing the first sequence proves the formula for $\operatorname{rank} F$, since the omitted geometric tail is less than two.

For $(W_1,W_2)$ the source consists of two copies of the shortened chains on $F$. Its counts are $2n_{t+1}$ against $n_t$ in the target, a difference of at most one. Apply the matching lemma to the row, then split the matching according to the source copy. Take $F_j$ to be the matched range of copy $j$. These disjoint events miss $O(l)$ coordinates of $F$. For $U$ the source counts are $n_t+m_{2t}+m_{2t+1}$, by the two parity lengths above. The target counts are $cm_t$. The difference is between zero and $c-1$. Apply the matching lemma again. In both applications the matching extended by zero obeys the support and endpoint equations up to rank $O_c(l)$.

Each component matching lies in a single ambient $D$-space and extends to a permutation there. On each permutation cycle, indexed modulo its length, the maps $i\mapsto-i$ and $i\mapsto1-i$ give the cycle by composition. Thus the permutation is a product of two symmetric involutions. Compose it on the right with the prescribed source event. Relative to the matching this changes at most $O_c(l)$ columns, those of unmatched source coordinates. It gives exactly the word form required of the partial map. The same extension works without any error for the shifts and copy maps. All coordinate events have diagonal signs. Reversed equations are transposes, so all residuals have the stated rank bound. Estimate (2) of the linked proof now gives the formula for $D$.


## Preserving the rank error

The forward extensions in Sections 6 and 7 of the linked proof use a fixed amplification $A$ and blocks polynomial in the signs over $\mathbb Z[1/2]$. Each block of a partition, idempotence, symmetry or edge residual vanishes in the free algebra modulo the sign equations and their reversals. For transpose use block transposition with reversal on entries. Thus each is a fixed finite sum of two-sided multiples of relations. Evaluation costs $O_c(l)$ in rank, uniformly in the field. This holds for the whole block matrix by subadditivity.

Over the reals symmetrize each approximate event at that same cost. For each resulting matrix $B$ retain its action on the invariant subspace $\ker(B^2-B)$ and extend by zero on a complement, orthogonal over the reals. The codimension is $O_c(l)$. For the resulting idempotents $J_p$ project each image down to its intersection with the kernels of its neighbors and compose after $J_p$. This preserves the old kernel and costs at most the sum of $\operatorname{rank}(J_qJ_p)$ over neighbors $q$, hence $O_c(l)$. Real projections may again be orthogonal. We have exact zero products on edges. The partition deficit and the change to the distinguished rank are still $O_c(l)$ in total.

Repeating vertices with their prescribed weights gives total rank at least $M(J_c+\theta_c)-O_c(l)$ at dimension $M=AD$. Write $\lambda=2A/\theta_c$ and choose $C$ with $|M-\lambda q|\le C\log(2q)$. For large $r$ set $q=\lfloor(r-C\log(2r))/\lambda\rfloor$. Then $0\le r-M\le2C\log(2r)+\lambda$. Extend by zero to ambient dimension $r$. The layer construction has common rank exactly $r$ and ambient dimension $(L+n)r$ minus the total packing rank. This proves the estimates including the fitting matrix statement by block factorization. A larger constant handles the finite initial range by the zero packing.

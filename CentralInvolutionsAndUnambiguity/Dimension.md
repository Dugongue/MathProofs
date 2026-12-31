# A large intrinsic gap on pairs with a common translation

Fix $0<\varepsilon<1/2$ rational. For a finite group $W$ put

$$
 R(W)=\bigcap_{\substack{N\trianglelefteq W\\ [W:N]=24}} N,
 \qquad
 \rho(W)=\frac{\log_2|W/R(W)|}{\log_2|W|},
 \qquad
 \zeta(W)=\frac{\log_2|Z(W)/(Z(W)\cap R(W))|}{\log_2|Z(W)|}.
$$

We use only groups with nontrivial center and at least one such kernel. Both ratios are intrinsic to the abstract group.

**Theorem.** For every $L$ with a polynomial-range unique maximum verifier $M$, construct two explicit finite solvable groups $W^+,W^-$ in polynomial time. They satisfy the following simultaneously.

* $\nu(W^+)-\nu(W^-)=[x\in L]$, where $\nu$ counts index-24 normal subgroups.
* A single translation on kernel encodings matches all negative-side kernels to distinct positive-side ones. At most one positive-side kernel remains. Every incorrect translation matches at most a $4\cdot 2^{-b}$ fraction of either side, for any prescribed polynomially bounded $b\ge4$.
* On negative inputs both ratios on **each group** are less than $\varepsilon$. On positive inputs both ratios on **each group** exceed $1-\varepsilon$.

These statements apply to GI and, assuming their individual $M$ presentations, to ordinary and special-linear tensor comparison.

## Proof

Use [the two parity families](Periods.md) for desired bit one, with the sentinel below all native scores and the dummy below the sentinel. Genuine words have bit one and the sentinel has bit zero. Retain the rows above the sentinel and the dummy unchanged. The new blocks replace all old copy bits of the sentinel row. They supply the only multiplicity on that row. Its raw label includes a type and the particular higher word if any. Use the flag and pair code on the raw label as before. Include a separate bit $s$ for a synthetic token, determined by that raw record.

Choose $r=b+1$. Take $l$ disjoint blocks of $r$ fresh bits $u_{ij}$, $1\le i\le l$, $1\le j\le r$. Allow them freely precisely for a synthetic token, by imposing $(1+s)u_{ij}=0$. Add coordinates for all pair products within each block, and products of each raw flag or raw label bit with each bit of the **first** block. Use direct quadratic equations for these coordinates, with no other wires involving the fresh variables. A non-synthetic record, including the blank, has them all zero. All equations are included directly in the symmetric pencil of [Kernels](Kernels.md) via coordinate zero. In particular checking these equations does not require a choice of auxiliary witnesses.

### The period survives

On a negative input the sentinel wins and has only the native record and blank. Their new coordinates are zero. On a positive input the winning row is higher, hence a matched pair never changes the sentinel record. Thus the old translation still extends to a fixed shift, including the forced circuit wires.

For a losing sentinel row, fix a nonzero shift. If some $u_{ij}$ changes, then for every possible input raw label there is at most one output raw label since all its bits are present. For a synthetic input the prescribed differences of the pair products with bit $j$ force every other bit in that block after the bit $j$ is chosen. This leaves at most a fraction $2^{1-r}$ of its copies. If all $u$ stay fixed but some raw flag or label bit changes, the prescribed differences of its products with the first block force that block, leaving fraction at most $2^{-r}$. With raw data and $u$ fixed no nonzero shift can work. At most two input records are non-synthetic, which contributes an additional fraction at most $2/2^{lr}$ when this row loses. Choose $l\ge2$. The total overlap is at most $2/(2^b+1)$ for $b\ge4$. The other rows obey the original bounds. The dummy gives the same lower bounds on both parity families as in [Periods](Periods.md), proving the claimed matching estimate.

### The quotient sees almost all or almost none of the center

In the group law of [Kernels](Kernels.md), $Z(W)=Z$. Indeed $G$ has center $Z$ and an element of either outer coset acts nontrivially on $G/Z$. For the corresponding matrix pencil $\mathcal M$ the marked-kernel theorem gives

$$
  \log_2 |Z/(Z\cap R(W))|
      = \dim_k \langle ff^t : f\text{ is a normalized accepting evaluation}\rangle .
$$

The right side uses full coordinates before taking the common radical. Descent is injective on forms and preserves the dimension of their span. Let $h$ bound the number of coordinates outside the $l$ blocks and their internal products, including the constant, raw records, cross-products with the first block and all other wires. It can be fixed independently of $l$ because the block equations are imposed directly. Each block has $B=r+\binom r2$ coordinates. Put $A=h+lB$.

For a negative input all $lB$ coordinates vanish on every solution. The displayed dimension is at most $h(h+1)/2$. On a positive input fix a genuine word and use it as a synthetic record at the sentinel. Activate the dummy and adjust the winner flag to obtain either parity. Every choice of the fresh bits remains possible. For each pair of distinct blocks the cross entries of $ff^t$ include $B^2$ distinct squarefree monomials on their variables. The supports identify the block pair. All these monomials are independent as functions on the binary cube, as follows by evaluating in order of increasing support size. Thus the detected dimension is at least $\binom l2 B^2$.

On either input the dimension of the ambient center is at least $\binom l2 B^2$, since the matrix entries between distinct blocks are free in the linear equations. The upper bound is $A(A+1)/2$. Further,

$$
          \log_2 |W|=\dim Z +2\dim V+\log_2 3,\qquad \dim V\le A .
$$

Write $M_0=\binom l2 B^2$. On a negative input both ratios are bounded above by $(h(h+1)/2+2A+2)/M_0$. On a positive input both are bounded below by $M_0/(A(A+1)/2+2A+2)$. Taking, for instance, $l\ge100(h+2)/\varepsilon$ suffices, since $B\ge1$ and $h/(lB)<\varepsilon/100$. All dimensions remain polynomial. This proves the theorem.

## Consequences and scope

A total unambiguous estimate of either intrinsic ratio with fixed additive error $\delta<1/2$ on these constructed inputs gives both polarities of $L$, by choosing $\varepsilon<1/2-\delta$ and comparing with $1/2$. Here total unambiguous means one accepting computation on each required input, giving an encoded rational estimate. The proof gives a sufficient numerical test, with no claim of a general estimator.

The dimension gap alone can encode every NP predicate. In place of the rows take an always valid dummy branch with fixed zero witness, and an active branch requiring a genuine witness. Enable the blocks only on the active branch. The same cross-block proof gives both estimates on a single group. Thus the unrestricted large-versus-small distinction is NP-hard, even with at least one kernel guaranteed. A way to exploit the structure particular to an isomorphism verifier would have a narrower scope.


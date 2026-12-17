# Simultaneous symbolic powers for complementary ranks

**Working result.** Let $Y,Z$ be generic matrices of sizes $m\times t,t\times n$ in disjoint variables. For $0\le r\le t$ put $s=t-r$ and let $P_r$ be the vanishing ideal of

```math
 YZ=0,\quad \operatorname{rank}Y\le r,\quad \operatorname{rank}Z\le s.
```

Use the geometric ideal over the base field, equivalently the usual prime of complexes. Take any list of nonnegative integers $f_r$. The proposed formula over every field is

```math
 \bigcap_{r=0}^t P_r^{(f_r)}
 =\operatorname{span}_k\left\{\prod B_i:
     \sum_i w_r(B_i)\ge f_r\ \text{for every }r\right\},
```

where allowed factors and their weights are

| Factor | $w_r$ |
|---|---|
| Entry of $YZ$ | $1$ |
| Minor of $Y$ of size $h$ | $\max(h-r,0)$ |
| Minor of $Z$ of size $h$ | $\max(h-(t-r),0)$ |

Size-one minors allow ordinary polynomial coefficients. The span is a sum of products, without any assertion of a unique expansion.

In particular the simultaneous symbolic Rees ring is generated over the coefficient polynomial ring by each factor $B$ tagged with every integer vector between zero and its weight vector, componentwise. Indeed one can distribute the requested exponents over the factors independently in each coordinate. This gives a bounded generating list for the complementary-rank case of [Pandey, Tarasova and Walther, Question 5.9](https://arxiv.org/pdf/2310.01816). It does not treat $r+s<t$. The finite-generation question and an explicit description of generators are distinct; compare [Hoang and Tam, section 6](https://arxiv.org/abs/2612.20514).

## 1. Linear slices and weight bounds

Work first over an algebraically closed field. Fix a splitting of the intermediate space into dimensions $r,s$. Take the linear space of pairs with $Y$ supported on the first $r$ columns and $Z$ supported on the last $s$ rows. Its $\mathrm{GL}_t$ translates cover the indicated variety: choose an $s$-plane between the image of $Z$ and the kernel of $Y$. This also proves irreducibility. A polynomial in the symbolic power vanishes to order at least $f_r$ on that linear space by the Taylor argument in [Powers](Powers.md).

In bidegree $(p,q)$ in $Y,Z$, with the coordinate action making the $Y$ slots natural and the $Z$ slots dual, the count of forbidden variables in a monomial of weight $\mu$ is exactly

```math
 p-\sum_{i\le r}\mu_i.
```

This counts the $Y$ slots outside the first $r$ and the $Z$ slots inside. The intersection is stable, so all its dominant weights $\lambda$ obey

```math
 p-\sum_{i\le r}\lambda_i\ge f_r\quad(0\le r\le t).
```

These conditions define a lower ideal in dominance order within the finite weight range. Thus the intersection lies in the corresponding truncation of each polynomial multidegree. The truncation lifts from the ordered mixed tensor space $T$ by Section 2 of [Powers](Powers.md). Conversely each displayed factor has at least its stated symbolic order. For minors this follows by reducing the matrix over the local ring at the prime to a unit pivot block of size its residue rank and a remaining block in the maximal ideal, then expanding minors. Consequently only the upper containment needs proof.

## 2. Exterior sources for the truncation

Filter the truncated $T$ by costandards. For a highest weight $\lambda$ let $h_i$ be the column lengths of its positive partition and $k_j$ those of its reversed negative partition with signs changed. Write

```math
 g=p-\sum h_i=q-\sum k_j.
```

It is nonnegative because $\lambda$ is a weight of $T$. The tensor product

```math
 E=\bigotimes_i\bigwedge^{h_i}V\ \otimes\
   \bigotimes_j\bigwedge^{k_j}V^*
```

surjects onto the costandard as in Section 4 of [Powers](Powers.md). Exterior powers of the natural and dual modules are tilting (fundamental minuscule weights and determinant twists), so $E$ is Weyl-filtered. Thus one can lift this map across each preceding good-filtration step. The images of these maps $E\to T$ span the truncation. Composing with multiplication suffices.

For each $r$ one has

```math
 p-\sum_{i\le r}\lambda_i
 =g+\sum_i(h_i-r)_++\sum_j(k_j-s)_+ .
```

Here $x_+=\max(x,0)$. At most one tail sum is positive, since the maximum two column lengths add to at most $t=r+s$. This is the point requiring complementary ranks.

## 3. Alternating the inputs without dividing by factorials

We record the representation-theoretic lifting detail for a map $E\to T$. View it as a multilinear invariant in the slots of $E^*\otimes T$ by the canonical exterior **inclusions** into tensor powers. The $E^*$ slots come in alternating groups of the indicated sizes, and the $T$ slots are singletons. There are equally many natural and dual slots. The first and second fundamental theorems for the general linear group identify these invariants with the multilinear part of the generic scalar pairing matrix modulo minors of size $t+1$. Each row and each column has degree one. In particular the grouped rows and columns on the input side transform by the determinant under independent changes within each group. This formulation uses multilinear evaluation on decomposable wedges.

We need a lift with those determinant laws **before** imposing the size-$(t+1)$ minors. Here are the standard good-filtration inputs and the argument. In each degree the generic determinantal ideal has a good filtration for the two general linear groups on rows and columns, using the variable action natural on each index. Indeed the characteristic-free Cauchy filtration by bitableau shapes has sections the two Schur modules tensored together; the shapes with first column of length at least $t+1$ form the determinantal subfiltration by straightening. This uses the standard bideterminant basis and straightening theorem (De Concini, Eisenbud and Procesi, *Young diagrams and determinantal varieties*, and the characteristic-free Schur module construction of Akin, Buchsbaum and Weyman, *Schur functors and Schur complexes*). Restrict to the block-diagonal Levi with one block for each exterior group and each singleton separately. Good filtrations restrict to good filtrations for Levi subgroups by the Levi restriction theorem. Equivalently one can use the successive skew Schur filtrations on direct sums.

The tensor product of the determinant characters of all these blocks, including the singleton characters, is a Weyl module for that Levi. Its maps into the quotient therefore lift across the good-filtration ideal by Ext vanishing. The lift is multilinear since the diagonal torus has the prescribed degrees. This argument avoids the invalid step of averaging a lift over groups of permutations when the factorials vanish.

In the free scalar pairing matrix a multilinear polynomial is a linear combination of perfect matching monomials. Under permutations within exterior blocks its coefficients change by the sign, including in characteristic two. Thus it is a sum of signed orbit sums with one term per distinct matching. For each such sum fix the edges between input blocks and the edges between output singletons. Also fix which output singletons feed each input block. The remaining permutations biject the unused positions of each input block with those selected output slots. They give an ordinary determinant for each block, with independent signs up to a common factor. There is no multiplicity from permutations of already fixed edges. The reasoning works with determinant signs reduced modulo two.

Contracting with input basis wedges can now be done by evaluating on their ordered basis vectors. Input-input edges give scalars, output-output edges give entries of $YZ$ after multiplication, and each determinant just described becomes a minor of $Y$ or $Z$, possibly zero because of repeated variables. This proves the required spanning description in the polynomial ring.

## 4. Weight accounting

If $e$ edges join two input slots, exactly $g+e$ edges join two output slots by counting the unused inputs on either side. Each input column group loses as many determinant positions as its incident input-input edges. The total loss of positions is $e$ on each side. For any fixed $r$, only one side could have contributed positive tail weight before these deletions. Thus the total loss of tail weight is at most $e$. The extra $e$ entries of $YZ$ pay for it, **simultaneously for every cutoff**. Each product therefore has at least the required weight in every coordinate. This proves the reverse containment. Field descent follows by extension to an algebraic closure, contraction of minimal primes under flat going-down, and faithful flatness for the explicitly generated ideals.

## Consequences

For a single $0<r<t$, all powers of $P_r$ are symbolic precisely when $\min(m,t)\le r+1$ and $\min(n,t)\le t-r+1$. If these bounds hold, every positive weight is one. If the first fails, a size-$(r+2)$ minor of $Y$ belongs to the second symbolic power and cannot lie in the ordinary square: set $Z=0$ and compare degree $r+2$ with $2(r+1)$. The other side is symmetric. At $r=0,t$ the ideals are coordinate primes.

Setting all cutoffs equal describes the intersection over the rank primes. Every pair with zero product lies in at least one of their varieties by choosing an intermediate plane. A redundant prime containing a minimal prime imposes no extra condition at this common symbolic order by the Taylor argument in smooth ambient space (or the already proved ordinary-power equality in Powers). For each product of factors the inequalities concern the sum of tail weights, so this specialization alone does not automatically express it as a product of pairings. The independent mixed-tensor argument in [Powers](Powers.md) supplies precisely that step.

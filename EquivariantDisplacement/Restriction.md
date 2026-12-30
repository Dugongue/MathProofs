# A basis-free lower bound from a single pair of highest weights

The [rectangular summand bound](Blocks.md) applies to some pencils whose irreducible blocks are coupled. The criterion below concerns only one of the three special linear groups. It permits arbitrary multiplicities, and the displacement operators can mix all summands.

Let $F$ be an [admissible pencil](README.md). Write the input as $A\otimes D$, where $A=\mathbb C^n$ is the first defining factor and $D$ is the product of the other two tensor factors. The choice of first factor is arbitrary.

## The criterion

Decompose the source and target for $\mathrm{SL}(A)$ alone. A source central character of exponent $d$ modulo $n$ maps only to the character of exponent $d+1$. Fix such a sector. Lift all its source highest weights to nonincreasing integer lists of sum $d$ and its target weights to lists of sum $d+1$. This uses a common choice of integer representative $d$ and allows negative entries.

Call $(\lambda,\mu)$ an edge if the pencil has a nonzero block from the $\lambda$-isotypic source to the $\mu$-isotypic target. By Pieri, $\mu=\lambda+e_r$ for one row $r$. The chosen lifts make these blocks $\mathrm{GL}(A)$-equivariant, since scalar matrices act with the prescribed degrees. Write $\lambda'\succeq\lambda$ if each prefix sum of $\lambda'$ is at least the corresponding sum of $\lambda$.

**Theorem 4.** Suppose an edge is maximal in the following sense. Any edge $(\lambda',\mu')$ in this sector satisfying both $\lambda'\succeq\lambda$ and $\mu'\succeq\mu$ has $(\lambda',\mu')=(\lambda,\mu)$. Neither individual endpoint needs to be maximal.

Suppose further that on a consecutive interval $I$ of $m$ rows, $2\le m\le n$, the two lists have the form
$$
 \lambda|_I=(s^k,(s-1)^{m-k}),\qquad
 \mu|_I=(s^{k+1},(s-1)^{m-k-1})
$$
for an integer $s$ and $1\le k<m$. Exponents specify repetition counts. Then for **every** invertible Sylvester or Stein displacement $\mathcal D$,
$$
 \max_T\operatorname{rank}\mathcal D(F(T))
 \ \ge\ \frac{\binom{m}{k}}{324\pi^2 m^8}.
$$
In particular, if $k$ and $m-k$ are both at least $\epsilon n$ for a fixed $\epsilon>0$, this is $2^{\Omega(n)}$. Indeed $\binom{m}{k}\ge 2^{\min(k,m-k)}$.

## Proof

Let $H$ be the coordinate space indexed by $I$ and let $S$ be the torus scaling all basis vectors outside $I$ independently and acting identically on $H$. Restrict $T$ to $H\otimes D$. Each resulting map is $S$-equivariant in the lifted sector. The source and target spaces with the common outside weight
$$
 \tau=(\lambda_i)_{i\notin I}=(\mu_i)_{i\notin I}
$$
therefore form a block direct summand of the restricted pencil, possibly rectangular. The other central sectors and the other outside weights remain separate.

### Which blocks survive?

If a source type $\lambda'$ contributes to the outside weight $\tau$, a highest weight $\nu$ of any of its $\mathrm{GL}(H)$ constituents there has sum $m(s-1)+k$. Among nonincreasing integer lists of that sum and length $m$, the unique least one in dominance order is $\lambda|_I$. This follows by repeatedly transferring one unit from a largest to a smallest entry while they differ by at least two, reordering after each transfer.

Append the same outside entries $\tau$ and sort all entries in descending order. This operation preserves dominance, since a largest $j$-term sum is the maximum over splits of $j$ between the inside and outside lists. The resulting full weight therefore dominates $\lambda$. It is a weight of the $\lambda'$ module, by permutation invariance of its weight set. Hence $\lambda'\succeq\lambda$. If $\lambda'=\lambda$, the full sorted list must equal $\lambda$, and removing the fixed outside multiset forces $\nu=\lambda|_I$.

The same argument with $k+1$ applies to every surviving target. Thus both inequalities hold for every edge contributing to the restricted block. Maximality leaves only the original pair. After omitting zero rows and columns, the source and target are isotypic under $\mathrm{SL}(H)$, with types $\bigwedge^k H$ and $\bigwedge^{k+1}H$ respectively. The shared determinant twist for $\mathrm{GL}(H)$ is harmless.

### The selected edge remains nonzero

Choose $v\in D$ making the original edge nonzero on $A\otimes v$. Such a $v$ exists by linearity. Its simple factor is the unique Pieri map from $A\otimes U_\lambda$ onto $W_\mu$, up to scale. To see that this map is nonzero on the required weight spaces, take the adjoint for compact invariant inner products. The image of a highest vector of $W_\mu$ under this adjoint has the form $\sum_i e_i\otimes u_i$ in $A\otimes U_\lambda$. If $j$ is the largest index with $u_j\ne0$, the coefficient of $e_j$ after applying any simple raising operator shows that every simple raising operator kills $u_j$. Indeed the only possible additional term uses $u_{j+1}=0$. Hence $\mu-e_j=\lambda$ and $j=r$. In particular $r\in I$ and $u_r$ has outside weight $\tau$. The nonzero coefficient proves the claimed survival.

### Extracting the rectangular map

For this fixed $v$, let $x$ range over $H$ in $T=x\otimes v$. Multiplicity one for the exterior Pieri step makes the surviving block
$$
 (x\wedge -)\otimes C
$$
for a fixed nonzero matrix $C$ on multiplicity spaces. Fixed row and column operations put $C$ in rank normal form. This exhibits a rectangular direct summand $x\wedge -$ of the entire restricted pencil. Independent basis changes only conjugate the displacement operators and preserve the displaced ranks.

The [rectangular estimate](Blocks.md) applies with defining dimension $m$, source dimension $\binom mk$ and highest-weight width one. Its denominator is $4\pi^2 m^8(2\cdot1+1)^4=324\pi^2 m^8$. Taking the maximum over the original input space proves the theorem.

The criterion is sufficient. The exponential matrix size theorem does not guarantee the required interval in a maximal edge.

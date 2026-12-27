# From binary division laws to balanced limits

Let $K=\mathbb F_{q^h}$ with $q$ an even prime power at least four and $h\ge3$. Put $\sigma(x)=x^q$, $N=|K|$, $s=N-1$. Compare ordinary multiplication and the generalized twisted field law of Albert type

$$
B(x,y)=xy-c\sigma(x)\sigma^2(y),\qquad a=N_{K/\mathbb F_q}(c)\notin\{0,1\}.
$$

Such $c$ exists by norm surjectivity. Both are bilinear over $\mathbb F_2$ and division laws, since a nonzero solution with both inputs nonzero to $B(x,y)=0$ would give $a=1$. Thus every nonzero first or second input gives a bijection, and composing with any nonzero output functional gives a nondegenerate bilinear form. On all three binary wires the distances defined by the ranks of differences of these contractions are identical, constant off the diagonal.

**Even arbitrary permutations cannot identify the nonzero tables.** Write $R_y(x)=B(x,y)$. An isotopy to ordinary multiplication would make the permutations $R_yR_1^{-1}$ commute on nonzero elements, by conjugating them simultaneously to scalar multiplications. They fix zero. But

$$
R_1^{-1}=(1-a)^{-1}\sum_{j=0}^{h-1}(c\sigma)^j .
$$

In $R_yR_1^{-1}R_z$ the coefficient of the identity Frobenius power equals

$$
yz+\frac{a}{1-a}(y-\sigma^2 y)(z-\sigma z).
$$

Indeed expand $(y-c\sigma^2(y)\sigma)\sum_j(c\sigma)^j(z-c\sigma^2(z)\sigma)/(1-a)$, where field elements denote multiplication operators, retaining exponents zero and $h$. This coefficient changes on interchanging some $y,z$, since the maps $1-\sigma^2$ and $1-\sigma$ are linearly independent over $K$. Uniqueness of the Frobenius expansion follows from the degree bound for a polynomial vanishing on $K$. This contradicts commutation. Consequently the normalized duplicated nonzero tables give the [catalytic incomparability theorem](Catalysts.md) in every such size.

## Keeping zero and computing capacity

For either law $B$ write $[x,y,z]$ for the sixfold basis vector with each index duplicated on consecutive parties. Define complex tensors

$$
T_B=\sum_{x,y\in K}[x,y,B(x,y)],\qquad
L_B=s^{-1/(2N)}\left(\sqrt{s}[0,0,0]+\sum_{x,y\ne0}[x,y,B(x,y)]\right).
$$

Then the squared SL capacity of $T_B$ is $N s^{s/N}$, attained in its orbit closure at $L_B$. Take $D(t)=\operatorname{diag}(t^{-s},t,\ldots,t)$ with zero first. Apply $D(t)$ to one copy of each input and $D(t)^{-2}$ to one output. Terms with exactly one zero input acquire $t^N$, others remain fixed. Let $t$ decrease to zero and then apply $D(s^{-1/(2N)})$ on one input. This gives $L_B$. Its singleton densities are scalar after normalization because the zero entry has squared relative weight $s$ and every nonzero label occurs $s$ times. Hence it is balanced and has squared norm $N s^{s/N}$.

For the reverse inequality factor any local changes as unitary times triangular, upper on the first copy and lower on the second of each pair, using reverse Gram–Schmidt for the latter. Discard the outer unitaries. On projection to equal pairs only diagonal coefficients contribute, since a common output must be both at most and at least the input index. Let the squared moduli of the paired diagonal products be $u_x,v_y,w_z$, each list having product one. Restrict the squared norm sum to the zero tuple and nonzero table. Give these entries probabilities $1/N$ and $1/(Ns)$ respectively. Their marginals are uniform. Weighted AM–GM applied to $u_xv_yw_z$ divided by the entry probability gives the lower bound $\exp(H(p))=Ns^{s/N}$.

## What the spectra miss

For each of the two constructions separately all flattening singular spectra agree between laws. With no split pairs a nontrivial cut isolates one paired label. In $T_B$ the input row Gram has diagonal $N$ and off-diagonal one, while the output Gram is diagonal with entries $2N-1$ at zero and $s$ elsewhere. In $L_B$ all are scalar. With one split pair, fix its label in each orthogonal block. If the remaining pairs are together the block is a vector with norm fixed by these counts. Otherwise fixing a nonzero input gives a permutation matrix for $T_B$ and a scaled nonzero-table permutation for $L_B$. A zero input gives a single occupied row or column for $T_B$ and a singleton for $L_B$. A nonzero output gives a partial permutation and output zero gives the two coordinate axes or a singleton respectively. With two split pairs blocks are vectors, whose lengths and norms follow from fixing both inputs or one input and the output. For the latter a nonzero input determines the other input uniquely in the raw table, while a zero input allows all labels at output zero only. The limit retains just the nonzero table and weighted origin. Three split pairs give a diagonal matrix.

The displayed Grams are invertible, so every paired image is the full diagonal span. The [block relation argument](Catalysts.md) rules out equivalence between raw and limit by support size. It also distinguishes the two limit laws even with arbitrary nonzero common catalyst and equal powers, since the degree-one zero labels distinguish the singleton from the Latin table. For strict degeneration between limits the same stabilizer proof applies componentwise. In a power, each subset of nonzero coordinates defines a disjoint Latin table on its own labels (including the singleton for the empty set). Each label belongs to exactly one such component, whose sizes are independent of the law. Conditional averaging within each component therefore gives equal stabilizer dimensions. This proves incomparability for the balanced limits as well.

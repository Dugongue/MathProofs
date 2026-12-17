# Exponential integral rank gaps from an isolated unit

Adding one isolated unit changes how an arithmetic obstruction behaves under tensor powers. In the one-entry pencil of Hexagon 2612.02756v1 the integral excess over the flattening bound is at most one at every power. After adjoining the unit, on every failing input it lies between $(2^a-1)/3$ and $2^a-1$ at power $a$. Every local excess is still zero. More generally, the exponential base of the excess can be prescribed as any integer at least two.

The same lower bound applies to the two-test pencil in [*Tensor optimality under arbitrary products over subrings of the rationals*](../UniversalRank/Tensors.md). Its isolated unit already forms part of the construction. In particular an exponential excess can be programmed on a finite lattice of coefficient rings while keeping the independent full-subrank test.

## A bound for direct sums over a domain

Let $D$ be a commutative integral domain with fraction field $K$. Let $T_i$ be finite three-tensors over $D$ with $r_i$ third slices independent over $K$. Use disjoint coordinates in all three modes for a direct sum. Write $R$ for tensor rank over $D$, $N=\sum_i r_i$, and $b$ for the number of indices with $R(T_i)>r_i$.

**Lemma.** We have
$$
R\left(\bigoplus_i T_i\right)\ \ge\ N+\lceil b/3\rceil .
$$

The point is that the failure to attain $r_i$ can be purely integral. It may disappear over $K$ for every summand. We use no additivity conjecture for tensor rank. For the general failure of additivity see [Shitov, *Counterexamples to Strassen’s direct sum conjecture*](https://archive.intlpress.com/site/pub/files/_fulltext/journals/acta/2019/0222/0002/ACTA-2019-0222-0002-a003.pdf).

**Proof.** A rank decomposition supplies a list of nonzero simple matrices $M=xy^t$ spanning all slices over $D$. Conversely such a list gives a decomposition by recording the coefficients as third factors. Call a matrix pure if supported on one diagonal block, and mixed otherwise. A nonzero simple matrix with vanishing off-diagonal blocks is pure, by the rectangular support of an outer product.

Let $\pi$ retain just the off-diagonal blocks. Among the mixed matrices select $M_1,\ldots,M_s$ whose projections form a basis over $K$ of the projected span. Write $M_j=x_j y_j^t$, and $F=\operatorname{span}_K\{x_j\}$. We identify two sets of exceptional block indices.

* Let $P$ be the union of block supports of all vectors of $F$ supported on at most two row blocks. A basis for the span of those vectors can be selected from them. Thus $|P|\le2\dim F\le2s$.
* Let $C$ consist of those $i$ for which some mixed matrix in the original list has right vector supported only on column block $i$. Choosing one per such index gives nonzero projected matrices with disjoint column supports, so $|C|\le s$.

For every mixed $M=xy^t$ write $H$ for the unique linear combination of the selected matrices with $\pi H=\pi M$. All columns of $H$ belong to $F$. We claim that $M-H$ vanishes on every diagonal block $i$ outside $P\cup C$. Indeed choose a coordinate $v$ in a column block $j\ne i$ with $y_v\ne0$, possible since $i\notin C$. Column $v$ gives
$$
x=H_{:,v}/y_v+u,\qquad u\text{ supported in row block }j.
$$
For each coordinate $w$ in column block $i$, the vector
$$
(y_w/y_v)H_{:,v}-H_{:,w}=(M-H)_{:,w}-y_w u
$$
lies in $F$ and is supported on blocks $i,j$. Its block $i$ is zero since $i\notin P$. This proves the claim.

Every combination of mixed matrices with zero projection therefore vanishes on all these nonexceptional blocks. Indeed the corresponding combination of the $H$ matrices vanishes by projected independence. In an expression for any slice, the mixed terms together have zero projection. At a nonexceptional index the pure matrices of that block alone must consequently span its slices **over $D$**, with the original coefficients. No denominator enters this inference.

Let $l$ be the number of exceptional indices. At least $\sum_{i\text{ nonexceptional}}r_i+\max(0,b-l)$ pure matrices are needed there. The remaining list, consisting of the mixed matrices and the exceptional pure ones, spans the exceptional slices after restricting to the exceptional diagonal blocks together with **all** off-diagonal blocks. Its projected image has dimension $s$, and its kernel under projection contains the independent exceptional slices. Thus this list has length at least $s+\sum_{i\text{ exceptional}}r_i$. The excess is at least $s+\max(0,b-3s)\ge b/3$. Integrality gives the ceiling. $\square$

## Exact exponential rate with one varying entry

Take the fixed integral pencil $G(e)$ from [*Undecidable integral tensor rank with one variable entry*, Theorem 1.1 and §§8, 11.1](https://hexagonmath.org/pdf/2612.02756v1), contributed by David Ganz on 16 December 2026. We use the following inputs from the preprint. The $r$ slices split over the integers. For positive parameters, the integral rank of a nonempty grouped product of $h$ factors is $r^h$ when every parameter belongs to a fixed c.e.-complete set $S$, and $r^h+1$ otherwise. Over every nonzero commutative local ring the rank is always $r^h$. A grouped product tensors the respective first, second and third modes.

Write $I_t=\sum_{j=1}^t e_j^{\otimes3}$ for $t\ge1$, and put $P_t(e)=G(e)\oplus I_t$. The padded pencil has just one varying entry, all other entries binary, and all three flattenings split. Fix $a\ge1$ inputs. Suppose exactly $f$ of them lie outside $S$. Set
$$
B=(t+1)^a-t^f(t+1)^{a-f}.
$$
Then
$$
\left\lceil B/3\right\rceil
\ \le\ R_{\mathbb Z}\left(\bigotimes_{j=1}^a P_t(e_j)\right)-(r+t)^a
\ \le\ B .
$$

Indeed, distributing products over direct sums gives, up to mode permutations, one block for each word choosing the original tensor or one of the $t$ individual scalar units at each position. A word with $h$ original factors has flattening bound $r^h$, including the empty product convention. Exactly $B$ words select an original factor at some failing position. These and only these blocks have one unit of excess by the quoted theorem. Apply the lemma for the lower bound and concatenate decompositions for the upper bound. All local ranks attain $(r+t)^a$ by the same expansion and splitness.

In particular, on a single failing input the excess $E_a$ of the grouped power satisfies
$$
\lim_{a\to\infty} E_a^{1/a}=t+1,\qquad
\lim_{a\to\infty} R_{\mathbb Z}(P_t(e)^{\otimes a})^{1/a}=r+t .
$$
The first follows by squeezing between constant multiples of $(t+1)^a-t^a$, the second since $r>1$. On successful inputs every excess is zero. Thus distinguishing zero from the prescribed positive exponential rate is undecidable even with the same ordinary asymptotic rank and all the same local rank values.

## The programmable two-test pencil

Use the notation of §§2, 4–7 of the MathProofs paper cited above. Write its pencil as $T(e)=V(e)\oplus I_1$ after undoing the invertible slice and row changes. The isolated unit is a separate basis member. Write $r$ for the total slice count here. Over $D_U=\mathbb Z[1/p\mid p\in U]$ the one-copy rank and subrank optima encode independent monotone c.e. predicates $A_U,B_U$ on the prescribed finite prime lattice.

At any coefficient ring $D_U$ where the rank test fails, every positive grouped power of $V(e)$ fails its own flattening bound. To see this, suppose $V(e)^{\otimes h}$ attained $(r-1)^h$. A simple basis at the bound for $V(e)^{\otimes h}$ gives a simple basis for the first-pivot argument in §5 with auxiliary module the split slice module of $V(e)^{\otimes(h-1)}$. The isolated block there is used to recover optimality of the auxiliary. The first-pivot necessity itself remains valid by embedding the first factor back into the full module with isolated row and column zero.

More explicitly, project a putative simple basis to the first pivot block. Its images span the auxiliary module of rank $c=(r-1)^{h-1}$, since the pivot slice survives deletion. By the normalized-product rigidity and common residue property in §§1, 3, 5, all basis elements with nonzero pivot lie after reduction modulo the distinguished noninverted prime $q$ in a fixed line tensored with that auxiliary module modulo $q$. This uses the same evaluation in the full module, with zeros at the isolated coordinates. Splitness makes the reduced basis independent, so at most $c$ elements have nonzero pivot before reduction. Exactly $c$ must occur and their pivot images form a basis. Each image is primitive by splitness. The factorization in §5 writes the corresponding product as a normalized first-system matrix tensored with that image. A Bézout combination of the image entries therefore puts the normalized matrix over $D_U$, contradicting failure of $A_U$.

Consequently all $2^a-1$ blocks except the pure scalar block fail on every such power, and
$$
R_{D_U}(T(e)^{\otimes a})\ge r^a+\lceil(2^a-1)/3\rceil .
$$
On acceptance the rank equals $r^a$. The independent full-subrank test, the local optima and both ordinary exponential rates are unchanged, since this deduction uses the existing pencil itself. The lower bound here makes no assertion of an exact excess rate for the two-test pencil.

The direct-sum lemma is unconditional. The applications are written deductions from the indicated source results. Their priority has not been established.

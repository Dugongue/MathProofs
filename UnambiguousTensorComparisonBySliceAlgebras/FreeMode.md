# Leaving one entire mode free

## 1. A deterministic subspace calculation

A combination of the filtration and normalizer arguments permits **every mode except one** to have controlled flags. The free mode has no width, field-structure or group hypothesis. This works for single tensors of variable order over fixed fields and for a larger range at fixed order.

Use a dense tensor in map form
$$
             T\colon V=X_1\otimes\cdots\otimes X_r\longrightarrow Z
$$
over $k=\mathbb F_q$, where $T$ is onto, and independent changes of basis are allowed on the $X_i$ and on $Z$. One may dualize to this convention, reciprocating the appropriate determinant characters. Include simultaneous equations on products of powers of determinants. Write $N$ for explicit input length.

**Lemma 1.** Suppose the $X_i$ come with flags of grade dimensions at most $D$, and require comparison to preserve those flags. In each of the following regimes we can compute a comparison or report emptiness, and compute generators and order of the homogeneous group in deterministic polynomial time.

* Both $D$ and $q$ are bounded, with arbitrary $r$.
* The number $r$ is bounded and $q^{D^2}$ is polynomial in $2+N$.

The result also holds when the flags are concatenated flags on specified direct summands of each $X_i$ and one insists on preserving those summands individually.

**Proof.** Use adapted bases. By surjectivity the map on $Z$ is forced by carrying $S=\ker T$ to $S'=\ker T'$. A product of the flag parabolics acts on $V$ by block lower triangular matrices in lexicographic order of the grade tuples. Denote the blocks by $R_j$. We may restrict these parabolics to block diagonal products on prescribed direct summands.

We use the explicit group operations of [Full stabilizers by normalizers, Section 4](../TensorStabilizersByFlagsAndWeights/Fullness.md). In the stated ranges each diagonal group has polynomial order. After successively killing the grade images the remaining group is unitriangular, with a sequence of additive entries of polynomial order. Thus successive coset tables by generator insertion give membership, generator compression and orders. Homomorphisms to polynomial-size images admit enumeration with lifting and generators for the kernel by Schreier rewriting. The largest normal $p$-subgroup, $p=\operatorname{char} k$, is also computable as the intersection of the inverse images of the corresponding cores on the grades. This intersection has unitriangular kernel on all grades, so is a normal $p$-group. In a polynomial-order grade image test which elements have normal closure of $p$-power order.

The image on a single $R_j$ has polynomial order. For bounded $r$ this is immediate. Otherwise, if $s$ of the grades have dimension at least two then $2^s\le\dim R_j$ and the remaining grades act through one combined scalar. Thus the order is at most $(q-1)q^{D^2s}$. The simultaneous image on any pair of such blocks is still polynomial.

First impose on each grade tuple the mapping of the leading subspace $L_j$ of $S$ there to its counterpart. These are the projections of $S\cap\bigoplus_{i\ge j}R_i$. Enumerate the current image on $R_j$ with lifts and keep the required coset, including its kernel. After the graded tests use complements of $L_j$ to present $S$ by the graph blocks $F_{ij}$ of [Two filtrations, Section 2](Weights.md). The same triangular formula applies without restricting the diagonal groups to field multiplications. Process the blocks in increasing order of $i-j>0$. A source subgroup $H$ preserving the previous blocks acts on the next one by affine transformations. The linear part $\rho$ factors through the two diagonal actions, using the induced action on $R_i/L_i$ and inverse action on $L_j$. Its order is polynomial even if the additive translations have large order.

For a current comparison coset pull the target back by the representative. With $x$ the current source block and $v$ the pulled-back target minus $x$, require $d(h)=h\cdot x-x=v$ for $h\in H$. On $B=\ker\rho$ the displacement is an additive homomorphism. Its image is the prime-field span of the generator values. A solution there lifts by generator powers, and the kernel is computed one prime-field coordinate at a time by the group operations above. For each lifted image element $a$ the values on $Ba$ are exactly $d(B)+d(a)$. Find a lift of $v$ or conclude failure. One zero lift for each possible linear part together with the zero kernel in $B$ generates the full stabilizer of the block. The representative times this subgroup gives the next comparison coset. There are polynomially many blocks, and all vector space dimensions are charged to the dense input.

Finally compute the induced map on $Z$ for the comparison representative and the source generators by the quotient $V/S$, restoring all basis changes. Each determinant product is a character on the source with image of order at most $q-1$. Impose the requested values successively by the same image operations. This proves the lemma. $\square$

## 2. Only the other modes need a hidden subgroup

**Theorem 2.** In [Narrow augmentation flags, Theorems 1 and 2](Order.md) for a single tensor in the format above, omit all width, class and graded-image hypotheses on $Z$. Keep the other hypotheses on $X_1,\ldots,X_r$ on both inputs. The same exact count and two-sided unambiguity conclusions follow. In particular over fixed fields, for ordinary and special-linear three-tensors with surjective output, it suffices to have the hidden bounded-width, bounded-class subgroups in just the **two input modes**. These subgroups can be different and no generators or flags are supplied.

**Proof.** The ordinary rational stabilizer $H$ embeds faithfully in the product of the input groups since the output map is forced. Take $Q=O_p(H)$ and consider augmentation flags only on those inputs. The submodule estimate of [Narrow augmentation flags, Proposition 4](Order.md) controls all $p$-overgroups of $Q$ on those inputs. Guess just those flags. Lemma 1 computes their exact stabilizer in $H$, its $p$-core and every alternate flag stabilizer used in the bounded-index test. It also computes the comparison coset once the flags are certified. All these operations use the same width and field bounds as the corresponding theorems there.

The fullness argument uses faithfulness on grades only after quotienting by $Q$. Here the kernel on the input grades of the $Q$-flags is normal, contains $Q$, and embeds into the product of the input unitriangular groups. It therefore equals $Q$. Every nontrivial commutator in $H/Q$ used in Section 4 there is detected on an input grade. Thus the small-index normal subgroup contradicting an incorrect guess is still found in the same list, now using only input flags. The unique successful guesses give the exact counts, including zero. $\square$

## 3. Allowing repetitions within the adjoint grades

**Corollary 3.** In [Matrix factors, Theorem 1](Matrix.md) keep the second test. Replace the first by
$$
         D=\max_{i,j}[E_i:k]\max(x_{ij},y_{ij}),\qquad
                           q^{D^2}\le(2+N)^a
$$
for a fixed constant $a$. This gives a total, recognizable family with deterministic polynomial-time exact ordinary and special-linear counts, including determinant products, with no multiplicity-one requirement.

**Proof.** Use the same matrix units and repeat the aligned comparisons exactly as in Sections 3–4 of that proof. On the reduced spaces concatenate the radical flags within each specified summand. After taking one primitive corner the grade dimensions over $k$ are precisely $[E_i:k]x_{ij}$ and $[E_i:k]y_{ij}$. All actual aligned comparisons preserve these flags. Apply Lemma 1 with the specified summands, using the whole general linear groups on the reduced grades. Since an actual reduced comparison respecting the summands extends by repetition to the full tensor, this enlargement introduces no extra solutions.

For clarity about determinants, first obtain the unrestricted aligned comparison coset by Lemma 1. Adjoin independent parameters $\delta_i\in E_i^\times$ for the unit corrections of [Matrix factors, Section 4](Matrix.md). Each field has size at most $q^D$ since the simple factor occurs on the faithful inputs. The product of their orders need not be small. It can be included in the group chains by one coordinate at a time since each individual order is polynomial. The corrected determinant products on this enlarged coset are translates of characters with images in $k^\times$, computed from the repeated maps and the norm formulas there. Impose them successively, multiply the resulting order by the unit lift factor and divide by the centralizer order as in that proof. Sum over the allowed factor bijections. This is deterministic since the field sizes and characteristic permit the deterministic arithmetic of [Projective generators, Section 2](Slices.md). $\square$


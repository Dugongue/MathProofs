# A signed random bit for marked isomorphism

Use a finite group acting on base objects and on objects with a mark. Forgetting the mark is equivariant. Marks may have different alphabets over different base objects. All encodings have polynomially bounded length. The action, sampling an almost uniform group element to exponentially small variation, and the numerical data specified below must be efficient. Examples include products of symmetric, general linear and special linear groups over explicit finite fields with their natural actions. Write $h_X=|\operatorname{Stab}(X)|$ and $s_x=|\operatorname{Stab}(X)x|$ for a mark $x$ over $X$. A tuple is itself a possible mark.

All reductions use the high-entropy side of [Goldreich, Sahai and Vadhan, Entropy Approximation](https://eccc.weizmann.ac.il//eccc-reports/1999/TR99-013/). All logarithms are binary except $\ln$. Initially assume equivalent bases $X,Y$ with known base orbit size $L$. No group generators for the stabilizers, base comparison map, or marked stabilizer orders are supplied.

**Theorem 1.** On this promise marked isomorphism belongs to $\mathsf{NISZK}$ if **either** mark orbit has size at most a specified polynomial $B$. There is no bound on the ambient mark alphabet.

Choose a fair side, a uniform group element $g$, and a uniform public affine Boolean function on padded mark encodings. Write $F$ for its sign in $\{-1,1\}$. Output the function, the translated base $b$, and one sign. Use $F(gx)$ on the first side and $-F(gy)$ on the second, hiding the side.

Given $b$, let $P_x,P_y$ be the conditional mark distributions of the two experiments. They are uniform on orbits of the stabilizer of $b$, since the maps onto $b$ form a coset. They coincide on a match and have disjoint supports otherwise. The header has entropy $H(F)+\log L$. Given the header the sign has mean
$$
                  u=\langle F,P_x-P_y\rangle/2 .
$$
Pairwise independence gives $\mathbb E_F u^2=\|P_x-P_y\|_2^2/4$. The entropy deficit of a sign of mean $u$ relative to a fair one is at least $u^2/(2\ln 2)$, by the binary entropy derivative or its series. Thus a match has zero deficit and every mismatch has deficit at least
$$
               (1/s_x+1/s_y)/(8\ln 2)\ge 1/(8B).
$$
The high side is **isomorphism**. This argument can sum polynomially many tests when all have the equivalent-base promise, all must match, and at least one failed test has a small orbit on one side. Accurate estimates of the sum of the header entropies suffice.

## The other orientation

**Theorem 2.** Suppose instead that the entire mark fiber over either base is listable and of size $M\ge1$ polynomial, with the number $t$ of orbits of its base stabilizer known. The fibers are carried onto one another under base equivalences. Then marked comparison lies in $\mathsf{NISZK}\cap\mathsf{coNISZK}$. Orbit sizes and the partition into orbits can both be unknown.

Theorem 1 gives one direction. For the other, form $D=2M-1$ buckets from the two mark lists, keeping every entry separate except for merging the two queried marks. Choose a uniform bucket. In the merged bucket choose a fair side, hidden from the output. Independently choose $F,g$ as before. Output the bucket, $F$, the translated base and a sign of mean $\epsilon F(gz)$ on a chosen merged entry $z$, or $\epsilon F(gz)/2$ on a singleton. Choose a positive dyadic $\epsilon$ between $1/(40M)$ and $1/(20M)$. The header entropy is $\log D+H(F)+\log L$.

For each base, summing $\|P_z\|_2^2$ over all its marks gives $t$, since each orbit contributes one. The merged bucket replaces two separate squared norms by the squared norm of a sum with the same common coefficient. Thus for the conditional mean $u$ of the output sign,
$$
                \mathbb E u^2
                =\frac{\epsilon^2}{4D}
                   \left(2t+2\langle P_x,P_y\rangle\right).
$$
The inner product is independent of $b$. It is zero on a mismatch and at least $1/M$ on a match. For $|u|\le1/2$,
$$
 0\le 1-H_2((1+u)/2)-u^2/(2\ln 2)\le u^4 .
$$
Indeed the remaining terms are $u^{2j}/((2j)(2j-1)\ln 2)$ for $j\ge2$. Consequently the entropy deficit on mismatches is at most $\epsilon^2 t/(4D\ln 2)+\epsilon^4$, and on matches at least $\epsilon^2 t/(4D\ln 2)+\epsilon^2/(4DM\ln 2)$. The difference is inverse polynomial. This time the high side is **nonisomorphism**.

There is a useful variant with potentially inequivalent bases. Suppose $L_X$ and the source orbit count $t_X$ are known, both fibers have the same polynomial size, and on inequivalent bases $h_Y/h_X\le N^a$ for fixed $a\ge0$, with input length $N\ge2$. The nonisomorphism conclusion still holds. Use the second experiment calibrated at the source data and prepend sufficiently many independent copies of the biased **unmarked** comparison of [the next note](Hierarchy.md). Those copies have exactly their baseline entropy for equivalent bases and inverse-polynomial excess on inequivalent ones. The possible shortfall of the second experiment is at most its polynomial output length, so polynomially many copies suffice. The construction needs no target orbit count.

## Tensors and graphs

For graphs the base can be a graph and the marks vertices or ordered tuples. For instance, on equivalent graphs with known automorphism order, deciding whether a specified vertex can go to another belongs to NISZK. Knowing the number of vertex orbits gives both directions.

For finite-field pencils the base can be the pencil under independent linear changes, with determinant restrictions if desired. Marks can be projective points of the label space or its dual. Even when this space has exponentially many points the first theorem needs only a small orbit of **one queried mark**. The [pencil construction](Hierarchy.md) realizes ordered projective marks as part of ordinary tensor inputs. For example when $q^r$ is polynomial for label dimension $r$, a single projective mark admits the complete-fiber test, assuming the stated number of orbits. With a connected smooth base stabilizer the [connected order result](../TensorWitnessesAndEntropy/Connected.md) supplies the base order to the required accuracy. These are promised families of inputs. No count of mark orbits is inferred merely from the base order.

## Numerical conventions for both notes

A logarithmic baseline may be supplied to inverse-polynomial additive precision sufficiently fine for the displayed gap. Compute logarithms of positive integers by range reduction and the convergent series for $\ln x$ on $1\le x\le2$ using $(x-1)/(x+1)$. Use a rational intermediate threshold and independent repetitions to give margin at least two before rounding to an integer. Uniform finite ranges can be sampled with exponentially small variation by reducing additional random bits modulo the range size. Ordered independent columns give uniform general linear matrices and dividing one column by the determinant gives uniform special linear matrices. The entropy change for variation $\rho$ on $m$ output bits is at most $H_2(\rho)+\rho m$ by coupling. Choose the error below one tenth of the gap. Any internal randomized preprocessing used to form the translated objects must have negligible failure probability and a fixed polynomial clock. One may include its full uniform tape as a header **if** the conditional experiment on every successful tape retains the stated gap and baseline. This does not license using an arbitrary unambiguous computation as a deterministic estimate.

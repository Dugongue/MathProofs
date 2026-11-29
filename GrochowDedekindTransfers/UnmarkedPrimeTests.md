# Unmarked small-prime tests for rational multiplication tensors

For a finite étale algebra $A$ over $\mathbb Q$, let $\chi_A$ be the permutation character on its geometric points, equivalently on the union of the embeddings of its field factors in an algebraic closure. The Euler factor at a good prime is determined by the Frobenius cycle type of this action. Write $r_A(p)$ for the number of degree-one factors at $p$. Choose full-rank orders in $A,B$ and a positive integer $D$ divisible by the product of the absolute order discriminants. We call $p$ good if $p\nmid D$. Set $M=\log(2D)$ and $n=\dim A+\dim B$. Assume every field factor of $A,B$ is totally real or CM. The analytic conclusions use the corresponding Dedekind ERH from Axiom, subject to the three named literature inputs at its pinned release. All comparisons below are unmarked. [Axiom's statements](https://github.com/AxiomMath/erh-totally-real/blob/c578e9b1b80b7d649bde82eb8f0ff02d176ae301/main.lean) · [External assumptions](https://github.com/AxiomMath/erh-totally-real/blob/c578e9b1b80b7d649bde82eb8f0ff02d176ae301/external.lean)

## 6. Polynomial-size primes decide arithmetic equivalence of arbitrary products

There is an absolute effective $C$ such that $\chi_A=\chi_B$ if and only if $r_A(p)=r_B(p)$ at all good primes $p\le C n^2 M^2$. In particular this decides equality at every good prime of the full residue-degree multisets, and equality of the products of the Dedekind zeta functions. The test needs no splitting field, no labels on factors carried from one prime to another, and no Artin holomorphy assumption. For orders supplied by structure constants, the test is deterministic polynomial time in the input size. The size of the Galois closure never appears in the bound.

Let $U$ be any finite étale algebra with totally real or CM factors whose field discriminants divide powers of $D$. Put $s=\dim U$, $t=\#\{\text{field factors of }U\}$, and let $d_U$ be the product of their absolute discriminants. Use a fixed nonzero nonnegative smooth weight $w$ supported on $(1/2,1)$, and write $I=\int w$. For a degree-$e$ field $K$, the smoothed Dedekind explicit formula under ERH gives the degree-one prime sum, with weights $\log p\,w(p/x)$, main term $Ix$, and error $O_w(\sqrt{x}(\log|\Delta_K|+e))$ before exclusions. The critical-line zero sum has this bound by rapid decay of the Mellin transform and the unit-interval zero count $O(\log|\Delta_K|+e\log(2+|t'|))$ at height $t'$. Prime powers of exponent at least two and residue degrees greater than one contribute $O_w(e\sqrt{x})$ by the Chebyshev bound. Gamma terms give a smaller bound. Removing primes dividing $D$ adds $O_w(eM)$. [Grenié–Molteni's explicit formulas](https://arxiv.org/abs/1312.4465)

Keep the rational contribution exactly, with
$$
W(x)=\sum_{p\nmid D}(\log p)w(p/x)=Ix+O_w(\sqrt{x}+M).
$$
For each nonrational field, the error between its degree-one sum and $W(x)$ is $O_w((\sqrt{x}+M)\log|\Delta_K|)$: Minkowski's bound implies $e\ll\log|\Delta_K|$ for all $e\ge2$. For a rational factor that error is exactly zero. Summing yields
$$
\sum_{p\nmid D}r_U(p)(\log p)w(p/x)
=t W(x)+O_w\big((\sqrt{x}+M)\log d_U\big).
\tag{1}
$$

Apply (1) to $A\otimes A$, $B\otimes B$, and $A\otimes B$. Each constituent field is a compositum of two embedded constituent fields from the inputs. A compositum of totally real fields is totally real. If any constituent is CM, complex conjugation on the compositum restricts to the canonical automorphism on each CM factor and to the identity on totally real factors. Every embedding commutes with these restrictions, hence also with conjugation on the compositum. Its fixed field is totally real and the compositum is CM. Thus each field in (1) lies in Axiom's range.

Write $a=\dim A$, $b=\dim B$, and let $d_A,d_B$ be the products of the respective maximal-order discriminants. For finite étale $V,U$, the tensor product of the maximal orders is an order in $V\otimes U$. Its trace Gram matrix is the Kronecker product of the two trace Gram matrices, and the index-square formula gives
$$
\log d_{V\otimes U}\le (\dim U)\log d_V+(\dim V)\log d_U .
$$
These tensor products are unramified outside the input discriminants. Indeed a compositum of unramified local fields is unramified. The good-prime Frobenius action on $V\otimes U$ is the cartesian product, giving $r_{V\otimes U}(p)=r_V(p)r_U(p)$.

Work in any common Galois closure for purposes of averaging. Set $\nu=\chi_A-\chi_B$ and $\kappa=\langle\nu,\nu\rangle$. Burnside's lemma identifies the number of field factors of each tensor product with the number of orbits on the corresponding cartesian product. Thus the combination of (1) with coefficients $1,1,-2$ gives
$$
\sum_{p\nmid D}(r_A(p)-r_B(p))^2(\log p)w(p/x)
=\kappa W(x)+O_w(nM(\sqrt{x}+M)).
\tag{2}
$$
When $\nu\ne0$, $\kappa$ is a positive integer. Choose $x=C n^2 M^2$ with sufficiently large effective $C$. The main term is strictly larger than the error. This proves existence of a witness. In the reverse direction equality of characters gives equality of the counts everywhere good. Values of a character at all powers of an element determine its cycle type by Möbius inversion. Equality of characters also gives equal Artin $L$-functions including the local factors at ramified primes, because both are at once linear combinations of permutation representations and characters determine the representations up to isomorphism. Artin formalism identifies the products of zeta functions. Equality of the latter products conversely implies equality of the good-prime counts by uniqueness of their Dirichlet series and Chebotarev.

For a good prime, the dimension of the ideal generated by the values $b_i^p-b_i$ for an algebra basis $(b_i)$ is the sum of the dimensions of the factors of degree greater than one. The Frobenius map is $\mathbb F_p$-linear, and on each nontrivial factor some such difference is nonzero by the root bound for $X^p-X$. Multiply the differences by the basis vectors and take one rank. A rational multiplication table gives a full-rank order by clearing denominators of the structure constants and adjoining the unit. Its trace discriminant has polynomial bit size by linear algebra on the resulting lattice. One can therefore scan up to the polynomial cutoff using modular powers and linear rank computations. The operations use no isomorphism oracle.

The bound extends the prior cyclic rank census to equality of permutation characters in the permitted nonabelian case. Mantilla-Soler's effective comparison for fields with a common Galois closure and the literature on arithmetic equivalence are antecedents. Here the calculation uses only the discriminants of the two input orders and their pairwise tensor products, and works for arbitrary products under the stated signature condition. [Earlier splitting-type comparison](https://arxiv.org/html/2106.01166) · [Earlier cyclic tensor census](https://github.com/Dugongue/MathProofs/tree/main/AlpogeGrochowFurtherTransfers)

## 7. One normal field forces an unmarked, degree-independent tensor test

Under the same analytic inputs, let $A$ be a single normal field and $B$ any étale algebra of the same dimension satisfying the signature hypotheses. The rational multiplication tensors are ordinarily isomorphic if and only if the unmarked counts $r_A(p),r_B(p)$ agree at every good prime $p\le C\log^2(2D)$ with an effective absolute $C$. No factor matching across primes is used. The same scale detects a mismatch between one field and a product of two or more fields without the normality promise on the first field.

If $B$ has $t_B>1$ factors, subtract (1) for $A,B$ directly. The main term is $(1-t_B)W(x)$ and the error is $O_w(M(\sqrt{x}+M))$. This proves the product separation for $x=CM^2$. Now assume both are fields of degree $m$. Write them as fixed fields of $H,K$ respectively in a common Galois extension with group $G$. Normality of $A$ means $H$ is normal. Thus
$$
\langle\chi_A,\chi_A\rangle=m,\qquad
\langle\chi_A,\chi_B\rangle=|H\backslash G/K|=[G:HK]=[A\cap B : \mathbb Q]=s .
$$
The function $\chi_A^2-m\chi_A$ is zero, while $\chi_A\chi_B$ corresponds to $A\otimes B$. Set
$$
g=\chi_A(m-\chi_B).
$$
It is nonnegative because $\chi_A$ is either $m$ or zero. Its mean is $m-s$, since $\langle\chi_A,1\rangle=1$ and $\langle\chi_A,\chi_B\rangle=s$. If $A,B$ are distinct as subfields, $s\le m/2$. Estimate the prime sum for $g$ by (1) with coefficients $m$ on $A$ and $-1$ on $A\otimes B$. Its error is $O_w(mM(\sqrt{x}+M))$ from the tensor order estimate above, while the main term is at least $(m/2)W(x)$. For $x=CM^2$ the sum is positive. A prime with $g>0$ splits completely in $A$ and has fewer than $m$ degree-one factors in $B$. If $A,B$ are isomorphic, all counts agree. Normality ensures that a field isomorphic to $A$ has its same image inside the algebraic closure. Ordinary multiplication tensor isomorphism is equivalent to algebra isomorphism by the unital isotopy normal form in the companion proof.

## 8. Pairwise disjoint Galois closures yield reconstruction for unmarked products

Suppose every two distinct nonrational field types appearing in the union of $A$ and $B$ have linearly disjoint Galois closures over $\mathbb Q$. Multiplicities may be arbitrary and distinct pairs of closures need only be disjoint pairwise. Under the same signature and analytic hypotheses, equality of $r_A(p),r_B(p)$ at all good primes up to $C n^2\log^2(2D)$ decides ordinary rational tensor isomorphism. No supplied labels or global splitting field are used. This covers nonabelian closures, and pairwise disjointness does not impose joint linear disjointness.

Indeed, let $\chi_i$ be the action on embeddings of a representative of nonrational field type $i$, and let $a_i$ be the difference of its multiplicities. Include $a_0$ as the difference of the rational multiplicities. The centered functions $\chi_i-1$ are pairwise orthogonal: the Galois group of two linearly disjoint Galois closures is the direct product, and each centered function has mean zero. Inflation to the full group preserves these inner products. For each nonrational field the transitive action has at least two orbits on ordered pairs, the diagonal and at least one other. Therefore
$$
\langle\nu,\nu\rangle=
\left(a_0+\sum_i a_i\right)^2+
\sum_i a_i^2\left(\langle\chi_i,\chi_i\rangle-1\right)
$$
is zero exactly when all multiplicities agree. Apply Result 6 and the unital isotopy normal form. The input promise matters. In a biquadratic field with quadratic subfields $K_1,K_2,K_3$, the nonisomorphic products $K\times\mathbb Q^2$ and $K_1\times K_2\times K_3$ have identical characters. This classical relation was already present in the preceding cyclic census and belongs outside the theorem's promise.

The arithmetic tests have written proofs with the indicated analytic inputs. The comparison and its bounds are distinct from the unrestricted special-linear question. Priority of the exact formulations has not been independently established.

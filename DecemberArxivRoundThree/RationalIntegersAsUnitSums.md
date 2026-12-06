# Rational integers that are sums of units

## Results

Write \(U_K=\mathcal O_K^\times\). The largest subfield \(K_{\rm gal}\subseteq K\) that is Galois over \(\mathbb Q\) is the compositum inside \(K\) of all such subfields.

**Theorem 1.** For every number field \(K\) and every \(k\ge 0\), the integers that can be written as a sum of exactly \(k\) units of \(K\) form a finite union of sets of the form
\[
 \left\{\sum_{\nu=1}^{t}\operatorname{Tr}_{F_\nu/\mathbb Q}(\beta_\nu v_\nu):
 v_\nu\in U_{F_\nu}\right\},
 \qquad
 F_\nu\subseteq K_{\rm gal},\quad
 0\ne\beta_\nu\in\mathcal O_{F_\nu},\quad
 \sum_{\nu=1}^{t}[F_\nu : \mathbb Q]\le k.
\]
The fields and coefficients are fixed in each set. An empty list contributes the singleton \(\{0\}\); an empty union is permitted. For at most \(k\) units take the union over lengths from \(0\) to \(k\).

Consequently the least length with infinitely many integers is the least degree of a subfield of \(K_{\rm gal}\) of positive unit rank, with minimum \(+\infty\) when there is no such field. At that length, outside finitely many values, every representing tuple consists of the conjugates of a unit in one of the minimum-degree subfields. In particular, a number field with no proper intermediate fields that is non-Galois represents only finitely many integers at every fixed length.

**Theorem 2.** Suppose \(K/\mathbb Q\) is cyclic of prime degree \(d\), with positive unit rank \(r\), regulator \(R_K\), and \(w_K\) roots of unity. Set \(s=\lfloor k/d\rfloor\), \(j=k-sd\). Let \(E_j\) be the finite set of integers representable by at most \(j\) units. Let \(E_j^*\) consist of integers with a representation by exactly \(h\) units for some \(0\le h\le j\) such that \(1\) is a sum of exactly \(1+j-h\) units of \(K\). The empty sum gives \(0\).

If \(s\ge1\), the number of represented integers in \([-X,X]\) is
\[
 \frac{|E|}{s!}\left(\frac{w_K d^r}{d\,r!\,R_K}\right)^s(\log X)^{rs}
 +o((\log X)^{rs}),
\]
with \(E=E_j\) for at most \(k\) units and \(E=E_j^*\) for exactly \(k\). The positive-integer count has half that leading coefficient. If \(s=0\), both sets of integers are finite.

There is also a residue-class version for the symmetric interval \([-X,X]\). Fix \(m\ge1\), \(a\bmod m\), and let \(H_m\) be the image of \(U_K\) in \((\mathcal O_K/m\mathcal O_K)^\times\). Replace \(|E|\) in the coefficient by
\[
 \frac{\#\{(c,h_1,\ldots,h_s)\in E\times H_m^s:
          c+\sum_i\operatorname{Tr}(h_i)=a\bmod m\}}{|H_m|^s},
\]
where the trace is that of multiplication in \(\mathcal O_K/m\mathcal O_K\) over \(\mathbb Z/m\mathbb Z\). If the numerator vanishes the count is \(o((\log X)^{rs})\).

The December work of Premstaller, Vondruška and Ziegler gives an effective exceptional height for three units in a cyclic cubic field and identifies the conjugacy of the terms of any representation beyond it. For two units, Tinková, Visser and Yatsyna established the finite-exception description by real quadratic traces, and Visser and Ziegler give effective bounds under the hypotheses of their August preprint. Theorem 1 uses a finite-pattern argument covering arbitrary fields and lengths. Theorem 2 gives the leading asymptotic in the question of Jarden and Narkiewicz for every cyclic extension of prime degree and also counts exactly \(k\) summands. Its at-most quadratic case agrees with the leading term of Frei, Widmer and Ziegler, who give a sharper error there.

## Proof of Theorem 1

Take the Galois closure \(L\) of \(K\), \(G=\operatorname{Gal}(L/\mathbb Q)\), and \(H=\operatorname{Gal}(L/K)\). The case \(k=0\) is immediate. Fix a tuple \(u=(u_1,\dots,u_k)\in U_K^k\) of rational sum. For every \(g\ne1\) partition the signed occurrences in
\[
 \sum_i u_i-\sum_i g(u_i)=0
\]
into minimal vanishing blocks. Within each block, divide by any one signed term. The unit equation theorem of Evertse, Schlickewei and Schmidt then gives finitely many possible tuples of ratios. The blocks have no vanishing proper subsum, as required by that theorem. There are therefore finitely many patterns of partitions and ratios for all \(g\ne1\). Choose one reference solution \(u^0\) for each realized pattern.

Use vertices \((g,i)\) recording \(g(u_i)\). Connect occurrences in each fixed block and in every left \(G\)-translate of that block. Insert edges between \((g,i)\) and \((gh,i)\) for \(h\in H\). Ratios on the former edges are fixed across the pattern and conjugated in translates. Ratios on the latter edges are \(1\). The connected components carry the left \(G\)-action. On a component \(C\), any tuple of the pattern satisfies
\[
 g(u_i)=w_C\,g(u_i^0)\qquad ((g,i)\in C)
\]
for one unit \(w_C\in U_L\). The scalars satisfy \(w_{\gamma C}=\gamma(w_C)\). In particular \(w_C\in U_{F_C}\) for \(F_C=L^{G_C}\), where \(G_C\) is the stabilizer of \(C\).

Conversely choose the scalars independently in \(U_{F_C}\) for one representative of each orbit and extend by conjugacy. Define \(u_i=w_{C(1,i)}u_i^0\). The edges coming from \(H\) show that this belongs to \(U_K\). Galois equivariance gives the assigned value at each occurrence. Each minimal block stays minimal and vanishes after scaling, so the new sum is rational and integral. This proves that the independent unit parameters describe the entire pattern.

Write \(s_C(g)=\sum_{i:(g,i)\in C}g(u_i^0)\). For each \(g\ne1\) all relevant blocks at levels \(1,g\) lie entirely in \(C\) or outside \(C\); summing those in \(C\) gives \(s_C(1)=s_C(g)\). This also holds at \(g=1\). Consequently \(s_{\gamma C}(1)=\gamma(s_C(1))\). In particular \(\beta_C=s_C(1)\in\mathcal O_{F_C}\), and the sum contributed by the orbit of \(C\) is \(\operatorname{Tr}_{F_C/\mathbb Q}(\beta_C w_C)\). If \(\beta_C=0\), the entire orbit contributes zero. Otherwise every component in the orbit contains a vertex \((1,i)\). The \(H\)-edges imply that \(H\) stabilizes every such component, so the normal closure of \(H\) in \(G\) is contained in \(G_C\). Its fixed field is \(K_{\rm gal}\): it is Galois and contained in \(K\), and the subgroup fixing any Galois subfield of \(K\) is normal and contains \(H\). Thus \(F_C\subseteq K_{\rm gal}\). At least \([F_C : \mathbb Q]\) level-\(1\) vertices are used by this orbit. Summing over nonzero orbits gives the budget and proves the decomposition.

A trace of a unit of any \(F\subseteq K_{\rm gal}\) is a sum of \([F : \mathbb Q]\) units in \(K\): expand over embeddings, all of which take \(F\) into the normal field \(K_{\rm gal}\). If \(F\) has positive unit rank, a nontorsion unit \(u\) has maximum conjugate modulus \(M>1\) by the logarithmic form of Dirichlet's unit theorem. There are unbounded integers \(n\) for which the phases of the conjugates of modulus \(M\), raised to power \(n\), simultaneously approach \(1\). This follows from recurrence of powers in a compact torus, by taking positive differences of indices of powers in an arbitrarily small neighborhood of an accumulation point (and multiples of the period in the periodic case). Along these powers the remaining conjugates are \(o(M^n)\), so \(|\operatorname{Tr}(u^n)|\) is unbounded. Below the first positive-unit-rank degree, each parameter group in the decomposition is finite. At the first degree only one orbit with positive unit rank can occur, and it uses exactly one level-\(1\) vertex per component and all \(k\) vertices. Its \(\beta_C\) is a unit as it equals the sole term at the representative vertex. Equivariance then says the actual \(k\) units are the conjugates of \(\beta_C w_C\). The other patterns give only finitely many values. This proves the consequences.

## Height and counting estimates

We use the following consequence of the number-field Subspace Theorem. For fixed \(a_1,\ldots,a_\ell\in L^\times\) and \(\epsilon>0\), if
\[
 n=\sum_{i=1}^{\ell}a_i x_i\in\mathbb Z\setminus\{0\},\qquad x_i\in U_L,
\]
with no vanishing nonempty subsum, then \(\max_{i,\sigma}|\sigma(x_i)|\ll_{L,(a_i),\epsilon}|n|^{1+\epsilon}\).

To prove it, let \(B=\max_{i,\sigma}|\sigma(x_i)|\), let \(H(x)\) be the projective multiplicative height with product-formula absolute values, and write \(c_v\) for the positive normalizing exponent at an archimedean place \(v\). All finite-place coordinates have modulus \(1\), giving \(H(x)\le B\). At a place \(v\) and coordinate \(j\) attaining \(B\) in ordinary modulus, use the coordinate forms except replace \(X_j\) at \(v\) by \(\sum a_i X_i\). These forms are independent by \(a_j\ne0\). The product of their absolute values over the archimedean places is \((|n|/B)^{c_v}\) by the product formula for the units. For fixed \(0<\delta<1\), if \(|n|<B^{1-\delta}\), the product is \(<H(x)^{-c_v\delta}\). Equivalently the normalized product with each form divided by the local coordinate maximum is \(<H(x)^{-\ell-c_v\delta}\). Apply the Subspace Theorem for the finitely many \((v,j)\) to obtain finitely many proper \(L\)-linear subspaces. In each subspace a fixed nonzero linear relation holds. A minimal vanishing block of that relation has at least two terms, and the unit equation theorem fixes the ratio of two participating \(x_i\)'s to a value in a finite list. Use that ratio to combine those two terms in the *original* sum, which keeps all coefficients nonzero and all subsums nonvanishing because each new subsum lifts to an original one. Induct on \(\ell\), observing that the removed coordinate has height bounded by a fixed multiple of the height of the retained one. For \(\ell=1\) the equation directly proves the bound. For tuples outside the exceptional subspaces use \(|n|\ge B^{1-\delta}\), choosing \(\delta\) with \(1/(1-\delta)\le1+\epsilon\). This proves the estimate.

For the units of \(K\), put \(B(v)=\max_\sigma|\sigma(v)|\) and \(T=\log X\). The logarithmic embedding records \(d_i\log|\sigma_i(v)|\) at each archimedean place, where \(d_i=1,2\) for real and complex places, respectively. The coordinates sum to zero. On deleting the last coordinate, \(B(v)\le e^T\) cuts out a simplex of volume \((dT)^r/r!\) since \(\sum_i d_i=d\). The unit lattice has covolume \(R_K\), with \(w_K\) torsion units in each lattice fiber. Counting fundamental cells in the simplex gives
\[
 \#\{v\in U_K:B(v)\le e^T\}
 =\frac{w_K d^r}{r! R_K}T^r+O_K(1+T^{r-1}).
\]
For any fixed finite quotient of \(U_K\), each coset contributes equally to the leading term: its image modulo torsion is a translate of the kernel's sublattice, and its torsion fiber has size the order of the kernel on torsion. The lattice index times the torsion index is the quotient order.

## Proof of Theorem 2

Theorem 1 supplies finitely many patterns. In the prime-degree setting \(F_C\) is \(\mathbb Q\) or \(K\). Each nonzero orbit with \(F_C=K\) costs at least \(d\) occurrences. If there are exactly \(s\) of these orbits, in each orbit some component has just one level-\(1\) occurrence; an orbit with none would force at least \((s+1)d>k\) occurrences. Its coefficient is therefore a unit, and all components of this orbit contribute, at level \(1\), individual sums equal to conjugates of that unit times the chosen scalar. After absorbing the coefficient into the scalar, this pattern gives
\[
 c+\sum_{i=1}^s\operatorname{Tr}_{K/\mathbb Q}(v_i),\qquad v_i\in U_K.
\]
The level-\(1\) terms outside these \(s\) orbits sum to the rational integer \(c\) and use some \(h\le j\) units. For a representation of length exactly \(k\), divide each component's level-\(1\) sum by its unit value. This expresses \(1\) as a sum of as many units as that component has level-\(1\) occurrences. The possible excess lengths for representing \(1\) are additive, since replacing any one term by that unit times a representation of \(1\) adds the desired excess. The combined excess in the \(s\) orbits is \(j-h\). Hence \(c\in E_j^*\) in the exact case. Conversely for each indicated shift, the expression is representable within the length bound by expanding all the traces, and in the exact case by using one further splitting to make up \(j-h\). This proves the reduction in both cases.

An expression from a pattern with \(t<s\) nonconstant parameters has \(O((\log X)^{rt})\) possible values in \([-X,X]\). Indeed, expand the weighted traces into fixed coefficients times conjugate units, and include a nonzero constant when present. For a nonzero result repeatedly delete minimal vanishing subsums until the expression is nondegenerate. There are finitely many deletion patterns. Any unit variable with a surviving term has \(B(v_i)\ll_\epsilon X^{1+\epsilon}\) by the height bound, since applying a fixed embedding to a unit does not change \(B\). Variables with no surviving term may be ignored when counting output values. The lattice estimate gives the claimed bound; zero contributes at most one value.

To count the top families, call the \(sd\) labelled terms \(\sigma(v_i)\) the variable terms of a tuple. Use the unit equation theorem to fix a finite list of forbidden ratios for two terms in a minimal vanishing block in either a single expression (with its shift) or the difference of two such expressions. The allowed coefficients in these block equations are \(\pm1\) and the finitely many nonzero shifts \(c\) or shift differences \(c-c'\) multiplying the fixed unit \(1\). The lengths are at most \(2sd+1\); include the ratio \(1\) for equal terms, including different embeddings of the same \(v_i\). Exclude tuples with a forbidden relation between any two of their variable terms or between any variable term and the fixed unit \(1\) (using the relevant coefficient choices). Call the remaining tuples good. In a common bound \(B(v_i)\le e^T\), the excluded tuples number \(O(1+T^{r(s-1)})\). A relation between distinct variables determines one from the other. A relation between distinct embeddings of the same variable either has no solution or determines its value up to a rational unit, since the equalizer of two distinct embeddings of a cyclic prime-degree field is \(\mathbb Q\). A relation with \(1\) fixes a variable outright. These assertions suffice by the lattice count and a finite union. The definition of good is invariant under permutations of the \(s\) units and separate Galois conjugation.

For an equality between two top expressions with a good left tuple, partition the signed difference, including the shift difference when nonzero, into minimal vanishing blocks. Each block meeting the left tuple contains exactly one left term, no constant term, and at least one right term. Two left terms or a constant would give a forbidden ratio on the left. There are equally many left and right terms. Thus every block consists of one left and one right term, and the shifts agree. Equality of the multisets of embedded units is equivalent to permutation and separate conjugation of the original \(s\) units. Each good tuple has \(s!d^s\) such representations, since its unit orbits have size \(d\) and are distinct.

Bad tuples with bounded output also contribute only \(O(1+(\log X)^{r(s-1)})\) distinct values. Remove vanishing blocks as in the lower-order patterns. If an entire unit variable disappears, at most \(s-1\) parameters remain. If all survive, all are bounded by the height estimate on the reduced expression, and the bad-tuple count applies within this enlarged bound. The result \(0\) again contributes at most once.

For the lower bound on good tuples take \(B(v_i)\le (X-\max_{c\in E}|c|)/(sd)\); if \(E\) is empty there is no top family. For the upper bound, every good expression has no vanishing subsum, so the height estimate gives \(B(v_i)\ll_\epsilon X^{1+\epsilon}\). The lattice estimates, division by \(s!d^s\), and then \(\epsilon\downarrow0\) give the claimed asymptotic. Restricting the count to given unit classes in \(H_m\) multiplies the ordered-tuple count by \(|H_m|^{-s}\). The residue condition uses traces and is invariant under all the permutations and conjugations in the quotient count, giving the residue-class formula. Negating every unit maps representations of \(n\) to representations of \(-n\) without changing the length, proving the positive count.

## Two consequences

For a cyclic cubic field and \(k=3\), \(r=2\), \(w_K=2\), and \(E_0=E_0^*=\{0\}\). The symmetric count of integers represented by three units is \((3/R_K)(\log X)^2+o((\log X)^2)\). It is also the count to leading order for at most three units.

In a real quadratic field \(k=2s+1\), the exact-length shift set always contains \(\{-1,1\}\), and contains \(0\) precisely when \(1\) is a sum of two units. For \(K=\mathbb Q(\sqrt5)\) and \(s\ge1\), the units \(\phi=(1+\sqrt5)/2\) and \(-\phi^{-1}\) sum to \(1\), so every two-unit trace can be padded by one unit via splitting. The odd exact-length leading coefficient in this field is therefore \(3/s!\) in powers of \(2\log X/R_K\), giving an exception to the coefficient \(2/s!\) stated in Corollary 1 of the January preprint. This is the only real quadratic exception for \(s\ge1\): if \(u+v=1\) with \(N(u),N(v)\in\{-1,1\}\), then \(\operatorname{Tr}(u)=1+N(u)-N(v)\). Both norms \(+1\) give discriminant \(-3\) for \(u\)'s quadratic polynomial, and the other three choices give discriminant \(5\). The real cases generate \(\mathbb Q(\sqrt5)\).

## References

- Carina Premstaller, Jan Vondruška and Volker Ziegler, [On integers that are representable as the sum of three units](https://arxiv.org/abs/2612.05968), December 2026.
- Robin Visser and Volker Ziegler, [On integers that are representable as the sum of two units](https://arxiv.org/abs/2608.15903), August 2026.
- Christopher Frei, Martin Widmer and Volker Ziegler, [Rational integers as sums of units, the quadratic case](https://arxiv.org/abs/2601.09517), January 2026.
- Jan-Hendrik Evertse, Hans Peter Schlickewei and Wolfgang M. Schmidt, [Linear equations in variables which lie in a multiplicative group](https://arxiv.org/abs/math/0409604).
- Hans Peter Schlickewei, [The quantitative subspace theorem for number fields](https://www.numdam.org/item/CM_1992__82_3_245_0/).

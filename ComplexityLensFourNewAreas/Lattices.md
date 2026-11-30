# Graph Isomorphism inside one even unimodular genus

**Theorem.** There is a polynomial-time map from a binary self-dual code \(C\subseteq\mathbb F_2^n\), given by generators, to a positive definite even unimodular lattice \(L(C)\) of rank \(16n\), given by an integral Gram matrix. Code coordinate equivalence holds exactly when the lattice outputs are isometric. Each lattice isometry naturally yields a code coordinate isomorphism after choosing the coordinate order in each weight-two pair. Every such code isomorphism lifts, and the number of lifts is explicitly computable. It follows that lattice isometry is GI-hard even when the two inputs are in the same even unimodular genus. A further reduction makes the entire norm-two root system identical in each comparison.

Babai, Oral and Phelps proved GI-hardness of permutation equivalence of binary self-dual codes. Classical reductions from codes to general lattice isometry distinguish coordinate axes by lengths. The construction here uses discriminant gluing of fixed root lattices to retain unimodularity while recovering every code coordinate. It does not require a reduction to doubly even binary codes of minimum distance eight. Positive definite even unimodular lattices of the same rank lie in one genus, so isometries over every \(\mathbb Z_p\) and over \(\mathbb R\) exist automatically in the resulting comparisons. [Babai–Oral–Phelps](https://doi.org/10.1137/S089548019120256X) · [Haviv–Regev](https://arxiv.org/abs/1311.0366) · [Bennett–Fridberg, self-dual lattice isometry and genera](https://arxiv.org/html/2606.18662v1)

## 1. The fixed building blocks

For \(m=16,32\), set \(D_m=\{z\in\mathbb Z^m: \sum_i z_i\text{ is even}\}\) in the standard Euclidean metric. Its determinant is \(4\), because it has index \(2\) in \(\mathbb Z^m\). Its dual is \(\mathbb Z^m\cup(s+\mathbb Z^m)\) for \(s=(1/2,\ldots,1/2)\). The condition of integral pairing with all \(e_i-e_j\) makes all coordinates congruent modulo one, and pairing with \(e_i+e_j\) restricts that common value to zero or one half. Hence \(D_m^*/D_m\cong\mathbb F_2^2\). Let \(v\) be the class of \(e_1\), \(s\) the indicated half-integral class and \(c=s-v\). The vector class \(v\) has minimum squared norm \(1\). Each spinor class \(s,c\) has minimum squared norm \(m/4\), because every coordinate is half-integral and both spinor cosets have a representative with all coordinates \(\pm1/2\). Since \(8\mid m\), both spinor classes are isotropic for the discriminant quadratic form, defined by squared norms modulo \(2\mathbb Z\). In the basis \((s,c)\), this form is \((a,b)\mapsto ab\) in \(\mathbb F_2\), because \(s+c=v\).

The norm-two roots of \(D_m\) are \(\{\pm e_i\pm e_j:i<j\}\). They span, and their graph of nonorthogonality is connected. Indeed any two roots whose supports meet in one coordinate are nonorthogonal, and any two supports can be joined by a chain of two-element supports intersecting successively in one place. Different roots on the same support are also joined by using a support meeting it in one coordinate. The axes are intrinsic in the root configuration. Among sums of two orthogonal roots, the vectors \(\pm2e_i\) each have \(m-1\) unordered decompositions, and every other sum has four nonzero coordinates and exactly three unordered decompositions. The latter correspond to the three partitions of its support into pairs. Thus every isometry of the roots permutes their axes with signs. Conversely every signed permutation preserves \(D_m\) and its roots. The induced action on the discriminant group fixes \(v\). Even sign changes fix \(s,c\), and odd sign changes swap them, since changing one half-coordinate's sign adds an odd sum of integer coordinates. Write \(W(D_m)\) for the group of signed permutations with an even number of sign changes. Its order is \(2^{m-1}m!\).

The lattice \(D_{32}^+=D_{32}+\mathbb Z s\) is even unimodular and has exactly the roots of \(D_{32}\). In fact its added coset has minimum squared norm \(8\). Its isometry group is \(W(D_{32})\), because an isometry preserves the roots and consequently the chosen spinor class.


## 2. Discriminant glue recovers the code

First assume that \(C\subseteq\mathbb F_2^n\) is self-dual with no nonzero word of weight two. All its weights are even, since \(\langle x,x\rangle=0\) for \(x\in C\). Thus its minimum nonzero weight is at least four. Take \(R=D_{16}^n\). In the discriminant group \(R^*/R=\mathbb F_2^n\oplus\mathbb F_2^n\), use the two spinor coordinates on each block. Define \(L_0(C)\) as the preimage of
\[
 K_C=C\oplus C\subset R^*/R.
\]
This subgroup is isotropic for the discriminant quadratic form since its value on \((a,b)\) is \(\sum_i a_i b_i\) and \(C=C^\perp\). Thus every vector of the preimage has even integral squared norm. Polarization gives an integral inner product. The index is \(2^n\) because \(\dim C=n/2\); the determinant is \(4^n/(2^n)^2=1\). This proves even unimodularity.

Every nonzero glue class costs at least four in squared norm. If it has a spinor coordinate in any block, the cost in that block alone is at least four. Otherwise it consists entirely of vector classes \(v\) or zero and has the form \((x,x)\) for a nonzero \(x\in C\). At least four blocks then have cost at least one. Consequently the norm-two vectors in \(L_0(C)\) are exactly those of \(R\).

An isometry \(L_0(C)\to L_0(C')\) permutes the connected components of the graph of nonorthogonality of the roots. The components are the \(D_{16}\) blocks. It acts in each block by a signed permutation and fixes the corresponding vector class \(v\) on the discriminant. The part of the glue subgroup supported on the vector classes is exactly the diagonal copy \(\{(x,x):x\in C\}\), so the block permutation is a coordinate equivalence \(C\to C'\). Conversely any such coordinate equivalence lifts by permuting the full root blocks. These operations respect composition.

For a fixed coordinate equivalence, compose with the inverse of its block lift. The remaining isometries fix each block setwise and act on its discriminant only by a potential spinor exchange. An exchange mask \(e\in\mathbb F_2^n\) sends the glue pair \((a,b)\) to
\[
 (a+e\odot(a+b),\,b+e\odot(a+b)),
\]
where \(\odot\) denotes the coordinatewise product. The mask preserves \(K_C\) exactly when \(e\odot C\subseteq C\). Sufficiency follows by the formula, and necessity follows by setting \(a=0\). This also follows from [the Lean-checked partial swap criterion](LatticeGlue.lean). Set
\[
 B(C)=\{e:e\odot C\subseteq C\}.
\]
This is a linear subspace computable by imposing that all generator words, after multiplication by \(e\), pair to zero with every row of a parity-check matrix. For each admitted mask, the choices within a block form a coset of \(W(D_{16})\). Each code isomorphism therefore has exactly
\[
  2^{\dim B(C)}\,(2^{15}16!)^n
\]
lattice isometries above it. Conversely the same mask condition follows from any lattice isometry after normalizing its block permutation, so the calculation accounts for all lifts.

The dimension of \(B(C)\) also has a structural interpretation. It is a unital subalgebra of \(\mathbb F_2^n\) under coordinatewise product. Declare two coordinates equivalent when all masks agree on them. To get the indicator of any equivalence class, multiply a mask or its complement distinguishing that class from each other class, choosing each factor to be one on the class in question. Thus \(B(C)\) consists of the masks constant on the resulting classes. Multiplying codewords by their indicators gives a direct sum decomposition of \(C\) by these coordinate sets. None of those pieces can further decompose by supports, since that would yield another mask. The extra spinor choices amount to one switch per indecomposable coordinate component.

## 3. Weight-two pairs and a uniform rank

Distinct weight-two words of a self-dual code have disjoint support, since intersection in one coordinate violates orthogonality. If a word of weight two occupies a pair, orthogonality forces the two entries in every word to agree. Subtracting the corresponding multiple of the pair word splits off its one-dimensional repetition code. Checking all coordinate pairs by linear algebra detects these canonical direct factors. Thus \(C=C_0\oplus \bigoplus_{i=1}^r\langle 11\rangle\), with \(n_0=n-2r\) remaining positions and \(C_0\) self-dual and of minimum nonzero weight at least four. Choose an order on the positions of each pair. Define
\[
 L(C)=L_0(C_0)\perp(D_{32}^+)^r .
\]
Its rank is \(16n_0+32r=16n\). It is even unimodular and its root components are \(D_{16}^{n_0}\) and \(D_{32}^r\). The two types are distinguished by their ranks. Therefore every lattice isometry splits into an isometry on the reduced code lattice and a permutation of the pad blocks with arbitrary internal elements of \(W(D_{32})\). The first part yields a coordinate equivalence of \(C_0\). The second part permutes the weight-two pairs, and the parity of the internal permutation of the \(32\) axes tells whether the ordered positions are swapped in each matched pair. This assignment respects composition. All choices of such pair swaps occur, since a coordinate transposition in \(D_{32}^+\) has odd permutation parity and no sign changes. Every code isomorphism lifts, and its fibre has size
\[
 2^{\dim B(C_0)}(2^{15}16!)^{n_0}
    \left(\frac{2^{31}32!}{2}\right)^r.
\]
All maps can be computed in polynomial bit time from a given code isomorphism or lattice isometry and the displayed coordinate construction. An isometry supplied as a rational linear map can be converted into those coordinates by the constructed bases. The formulas hold when \(C_0\) is empty.

The reduction itself uses rational vectors whose denominators divide \(2\). Use a fixed integer basis of each root block and lift a basis of the appropriate glue subgroup in the dual, then take an integral Hermite normal form after doubling all generators. Divide the resulting basis by \(2\) and compute its Gram matrix. Its entries are integral by evenness and polarization. The matrices have polynomial dimensions and input bit size, and Hermite normal form gives polynomial bit complexity. The output does not require a distinguished root basis. [Kannan–Bachem](https://doi.org/10.1137/0208040)

## 4. The roots can also be identical on the two sides

Start with the hard comparison of binary self-dual codes. If the lengths and counts of weight-two pairs agree, delete those pairs on both sides and compare the two reduced lattices \(L_0(C_0)\) and \(L_0(C'_0)\). The original code equivalence holds exactly when the reduced codes are equivalent, because the deleted codes consisted of identical summands with pair-permutation and swap actions. The two lattice outputs now have exactly the same root system \(D_{16}^{n_0}\). If either preliminary comparison fails, output a fixed pair of nonisometric examples of the same rank with identical roots. If the two reduced codes are empty, output a fixed equal pair.

Here is an explicit fixed unequal pair. Let \(H_8\) be the binary code of affine functions on \(\mathbb F_2^3\). It is self-dual of length eight and dimension four, since all its weights are divisible by four, which forces self-orthogonality. Take \(H_8\oplus H_8\) as the first code of length sixteen. Take the second to be
\[
 C_*=\{(x,x+(\textstyle\sum_i x_i)\mathbf 1_8):x\in\mathbb F_2^8\}.
\]
It is self-dual since \(I_8+J_8\), with \(J_8\) the all-ones matrix, is orthogonal over \(\mathbb F_2\). If \(x\) has odd weight, the displayed word has weight eight, and if it has even weight, the word has weight twice that of \(x\). Thus the minimum nonzero weight is four. In \(C_*\) the weight-four supports have connected co-occurrence graph on the sixteen coordinates: any two distinct index pairs are joined by the support selecting exactly those pairs. In \(H_8\oplus H_8\), no weight-four support meets both halves. This distinguishes the two codes, hence their lattice images. Both of those images have root system \(D_{16}^{16}\).

This proves GI-hardness on pairs whose full real and prime-adic isometry data agree and whose integral norm-two root systems agree. The code is recovered from how the root components are glued in their discriminant group. The general lattice hardness, code hardness, and genus classification are the cited inputs. The fixed-root even unimodular reduction and the exact isometry fibre calculation are proved above.

## 5. The doubly even distance-eight route also works

**Theorem.** Permutation equivalence of binary doubly even self-dual codes of minimum distance at least eight is GI-hard. There is a polynomial-time compiler from every reduced binary self-dual code \(C\) of length \(n\) to a code \(E(C)\) of length \(24n\) in this class. It preserves answers and has an explicit uniform fibre over every original coordinate isomorphism. Construction A therefore gives GI-hardness of even unimodular lattice isometry even with identical root system \(A_1^{24n}\) on both sides.

Let \(G_{24}\) be the extended binary Golay code, a doubly even self-dual \([24,12,8]\) code. The supports of its weight-eight words are the \(S(5,8,24)\) Steiner system. The numbers of octads containing a given singleton, pair, or triple are respectively \(253,77,21\), by double counting five-subsets extending the specified points. [Golay code and its design](https://doi.org/10.1007/s10623-025-01724-7)

For an explicit fixed generator matrix, use the coefficient vectors of \(x^i(x^{11}+x^9+x^7+x^6+x^5+x+1)\) for \(0\le i\le11\), with twenty-three coordinates, and append an even parity coordinate to each row. This is the parity extension of the cyclic binary Golay code. This gives an explicit generator for computing \(D,s,c\) by binary elimination. [Cyclic Golay generator](https://gap-packages.github.io/guava/doc/chap5_mj.html)

Fix the distinguished coordinate pair \(P=\{1,2\}\), and put \(D=\{g\in G_{24}:g_1=g_2\}\). There are octads containing one position of \(P\) and avoiding the other, since \(253-77>0\). Thus \(D\) has dimension eleven. The all-ones word belongs to it, because \(G_{24}\) is self-dual and even. All words of \(D^\perp\) are therefore even. Put \(v=e_1+e_2\) and choose a word \(s\in G_{24}\setminus D\). Their classes generate the two-dimensional \(D^\perp/D\). The class \(v\) has quadratic value one for \(q(x)=\mathrm{wt}(x)/2\bmod2\), and \(s\) is isotropic. Also \(v\cdot s=1\), so \(c=s+v\) is isotropic. The form in coordinates \((s,c)\) is again \(ab\), since the polar form of \(q\) is the dot product on even words and \(D\) is doubly even.

The minimum weight in the class \(s+D\) is at least eight by the Golay distance. A word in \(c+D\) would have weight divisible by four. If it had weight four, adding \(v\) would give a word of weight at most six in the class \(s+D\), a contradiction. Thus the two spinor classes both have minimum weight at least eight. The class \(v+D\) has minimum weight two, achieved uniquely by \(v\), since two distinct weight-two representatives would differ by a nonzero word of \(D\) of weight at most four.

Define \(E(C)\) as the preimage of \(C\oplus C\) in \((D^\perp/D)^n\) under the quotient map on \((D^\perp)^n\), using the spinor coordinates. It has dimension \(11n+n=12n\), and its words have quadratic value zero since \(C=C^\perp\). In particular it is doubly even. Polarization and the dimension prove self-duality. A nonzero word lying in \(D^n\) has weight at least eight. A nonzero vector-only glue word uses the class \(v\) in at least four blocks, by the reduced source distance, making its weight at least eight. Any spinor class already costs eight in its block. Thus \(E(C)\) has minimum distance at least eight. Its generators come from the fixed inner \(D\) and a basis of the input code lifted in the two spinor coordinates.

### Recover the coordinates using octads

A weight-eight word of \(E(C)\) is either an octad of \(D\) in a single block, or is the union of the four distinguished pairs of a weight-four source word. A spinor class cannot appear in an octad: its entire weight budget would be in one block, which would require nonzero glue supported on one source coordinate. A vector-only glue word of weight eight uses exactly four classes, all uniquely represented by \(v\).

In the family of all weight-eight supports, two positions have identical occurrence precisely if they are the two members of a distinguished pair. The designated pairs have this property by the preceding classification. An ordinary position \(a\) can be distinguished from any other position in its block by a local octad containing \(a\) and avoiding \(P\) and the other position, since \(253-3\cdot77>0\). The same octads distinguish it from positions in other blocks. A distinguished pair occurs in local octads because \(77>0\), which distinguishes its occurrence from any position in another block. Hence the occurrence relation recognizes all the distinguished pairs intrinsically.

On the remaining ordinary positions, co-occurrence in a weight-eight support recovers a disjoint union of complete graphs on the twenty-two ordinary positions of each block. There is no cross-block co-occurrence on ordinary positions. Two ordinary positions in the same block lie together in an octad avoiding both positions of \(P\), since \(77-2\cdot21>0\). Each distinguished pair attaches to its own block through local octads containing that pair and an ordinary position, since \(21>0\). This recovers the entire block partition. The recovery is polynomial because weight eight is fixed and membership of each candidate support is a linear test.

Codewords supported only on the distinguished pairs must have either both positions or neither in each block, by orthogonality to local octads containing the pair. Their block indicators recover exactly \(C\): the corresponding class is \((x,x)\). Therefore every coordinate isomorphism of the compiled codes recovers a coordinate isomorphism of the source codes. Every source isomorphism lifts by permuting whole blocks.

To count the lifts, normalize by a block lift. A map inside a block preserves \(D\), the subcode supported in that block, and preserves its distinguished pair. It fixes \(v\) on the discriminant and can only interchange the other two classes. Both actions occur: swapping the two distinguished positions fixes \(D\) pointwise and sends \(s\) to \(s+v=c\). Let \(k_0\) be the order of the subgroup of coordinate permutations of the fixed block preserving \(D\) and \(P\) and inducing the identity on the discriminant. This is an explicit constant computable by even a finite enumeration of permutations of \(24\) points. For an exchange mask to preserve the full glued code, the same calculation in §2 requires \(e\odot C\subseteq C\). Thus the exact number of lifts per source witness is \(k_0^n\,2^{\dim B(C)}\).

### Construction A and the identical shortest-root system

For a compiled code \(E\) of length \(m=24n\), let
\[
 A(E)=\{x/\sqrt{2}:x\in\mathbb Z^m,\ x\bmod 2\in E\}.
\]
Evenness follows from squared norms modulo four and the doubly even weight condition. Self-duality follows from the determinant and integrality: the preimage of \(E\) has index \(2^{m/2}\) in \(\mathbb Z^m\), canceled by the scaling. The norm-two vectors are exactly \(\pm\sqrt{2}e_i\). Indeed a word with nonzero binary residue uses at least eight odd coordinates and so has squared norm at least four. Therefore a lattice isometry is precisely a signed permutation whose coordinate permutation identifies the two codes. Every such code isomorphism has \(2^m\) sign lifts, and the lattice is represented by an integral Gram matrix computed using Hermite normal form followed by the Gram scaling by \(1/2\).

For the GI reduction use the preliminary comparison and removal of weight-two pairs from §4. In the fixed no case use the two explicit inequivalent reduced codes in §4 before applying the Golay compiler and Construction A. All output pairs have identical roots of type \(A_1\) in every coordinate, as well as membership in the same even unimodular genus. This completes the route through doubly even self-dual codes of distance eight as well as the independent fixed-\(D_{16}\)-root route.

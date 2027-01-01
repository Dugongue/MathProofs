# Three adjoint algebras and the number of tensor witnesses

## 1. An ambiguity bound with no restriction on the mode dimensions

Use dense trilinear forms on three named spaces over $k=\mathbb F_q$ with an explicit polynomial basis over the prime field. A comparison is a triple $f=(f_i)$ of invertible maps such that
$$
             T'(f_1x_1,f_2x_2,f_3x_3)=T(x_1,x_2,x_3).
$$
Dualizing the maps converts the usual covariant convention to this one. Arbitrary prescribed nonzero determinants are allowed, and ordinary comparison imposes none. Write $N$ for total bit length. For now assume the forms are concise, meaning zero radical in each argument.

Let $G$ be the **ordinary** stabilizer of $T$ and let $K_i$ be the kernel of its projection onto slot $i$. These are the unit groups from the three nuclei or pair adjoint algebras. Put $D=K_1K_2K_3$. We use the inner automorphism structure studied by [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/1812.00275). The bound here concerns polynomial-time verification, including how to avoid listing the units.

**Theorem 1.** For both ordinary and special-linear tensor isomorphism there is a polynomial-time verifier on all inputs with at most
$$
                              [G:D]
$$
accepting words. In particular, polynomial index gives promise FewP, and $G=D$ gives promise UP. For prescribed determinants replace this bound if desired by $[G_0:G_0\cap D]$, with $G_0$ the determinant-one subgroup. There is no complete reducibility assumption on any of the projected groups.

The verifier can have fewer accepting words. The following description gives their exact number and a stronger sufficient condition.

### The records

Orient the three pairs around a triangle. For an arrow $i\to j$ use the algebra
$$
 A_{ij}=\{(a,b)\in\operatorname{End}(V_i)\times\operatorname{End}(V_j)^{\mathrm{op}}
          \mid T(\ldots,a x_i,\ldots,x_j,\ldots)
             =T(\ldots,x_i,\ldots,b x_j,\ldots)\}.
$$
Both projections are faithful by conciseness. Units act by $a$ at $i$ and $b^{-1}$ at $j$, giving precisely the kernel at the remaining slot. The two algebras touching a slot commute there. Indeed move their actions to the two other slots in either order and use conciseness. Thus the three kernel groups commute elementwise across pairs.

Write $J_{ij}$ for the Jacobson radical of $A_{ij}$ and $S_{ij}=A_{ij}/J_{ij}$. At slot $i$, with outgoing and incoming algebras denoted by $A,B$, use the intrinsic filtration
$$
 V_i^h=\sum_{u+v=h}J_A^u V_i J_B^v,\qquad h\ge0 .
$$
This ends in zero, and the successive quotients are bimodules over $S_A,S_B$. Each $S$ is a product of matrix algebras over finite extensions. For factors $M_a(E),M_b(F)$ of the two sides and a field factor $L$ of $E\otimes_k F$, the corresponding part of one grade is a sum of $m$ copies of the natural module for
$$
         M_a(E)\otimes_k M_b(F)^{\rm op}\quad
               \text{on factor }L,\qquad\text{namely }M_{ab}(L).
$$
Use just the nonzero parts. Call $m$ their multiplicity. These dimensions and all the flags can be obtained from $T$. The component of $L$ is determined by a primitive central idempotent in the indicated tensor product. Its identification under a comparison is forced by the two maps on centers.

Fix polynomial-size coordinates for all factors, modules and field maps using Section 5. An actual comparison induces isomorphisms of the $S_{ij}$ by conjugation. Record only their three center isomorphisms $\sigma$. For each such choice fix the corresponding isomorphisms of the semisimple algebras applying the field maps entry by entry in matched matrix factors. The actual isomorphisms can be made equal to these by right multiplication of the comparison by members of $D$. Indeed matrix-algebra automorphisms fixing the center are inner, units lift modulo the radical, and the other two pairs act trivially by conjugation on this algebra. For the elementary inner assertion, the images of the matrix units arise from a basis obtained by acting with the first column on a nonzero vector of the first diagonal image.

After this adjustment, an induced grade map on a matched part is a fixed identification followed by a matrix in $\mathrm{GL}_m(L)$ on the multiplicity space. This follows from commuting with the full matrix algebra on the natural factor. Record the matrix **up to scalar**, represented by dividing by its first nonzero entry. The adjustment did not introduce choices into the record. Two adjustments differ on the semisimple quotients by central units, which act by scalars in $L$ on every part. The center maps and all these projective matrices form the record of the original comparison. It is constant on each coset $fD$.

**Theorem 2.** There is exactly one successful word per distinct record realized by a comparison obeying the required determinants. In addition one can compute, with a unique polynomially verifiable transcript, the exact number of comparisons above any proposed record, including zero. All these assertions hold for every explicit finite field. The statement involves a separate transcript for one proposed record at a time.

For instance, let $b(T)$ be the order of the image of $G$ on the three semisimple centers together. The number of possible records on a positive pair is at most
$$
                      b(T)\prod_{\rm parts}|\mathrm{PGL}_m(L)|.
$$
One may replace $G$ by $G_0$ in $b(T)$ in the prescribed case. Polynomial size of this bound suffices for promise FewP. No test of the order of that image is required. If all center choices can themselves be listed by a deterministic rule with uniquely verified transcripts and the displayed product is polynomial, one may sum the counts over the list in total FUP on that domain. The list must include all feasible center choices and have polynomial length. A direct test uses the product over pairs and types $(a,[E:k])$ of $c![E:k]^c$, where $c$ counts factors of that type. This enumerates every possibility before any incidence refinement.

## 2. What must be checked for a fixed record

Reject incompatible factor sizes, field maps, grades, multiplicities or projective representatives. Require the comparison to respect the three flags, to act on the grades by the fixed identifications and prescribed multiplicity matrices times arbitrary scalars in their fields, and to have arbitrary strict triangular blocks. Impose the original tensor equation. This gives exactly the **normalized** comparisons, before determinants.

For necessity, normalizing the induced semisimple maps suffices to get these grade conditions. For sufficiency, a genuine tensor comparison necessarily conjugates all three pair algebras. The graded actions detect the induced semisimple maps faithfully. For example a nonzero simple factor in $S_A$ acts on some outgoing grade. Otherwise a lift of its identity acts strictly down the filtration, hence nilpotently, impossible by faithfulness and its nonzero idempotent residue. Thus the grade intertwining conditions force the actual induced maps to be the normalized ones. The same argument works if some multiplicity matrices are left free.

Let $P=\prod A_{ij}^\times$ be the abstract product mapping onto $D$ and $P_c$ its kernel on the three semisimple algebras by inner action. Every original comparison with the chosen record occurs precisely $|P_c|$ times as
$$
             f_{\rm norm}\cdot u,\qquad u\in P .
$$
Indeed the normalizing condition on $u$ specifies one fiber of $P\to\prod\operatorname{Inn}(S_{ij})$. For each such $u$ the normalized comparison is forced. The formula counts parameters even when $P$ does not act faithfully.

The unit orders follow from the usual orders of finite general linear groups, with factor $q^{\dim J}$ for each radical. For $P_c$ replace each general linear group by its scalar group. To impose determinants, introduce one further variable $z\in E^\times$ for each simple factor $M_a(E)$, giving the determinant of its unit matrix over $E$. All assignments are possible, each with the same multiplicity
$$
                  |P|\big/\prod_{\rm factors} (|E|-1).
$$
On the outgoing slot this variable contributes $\operatorname{Norm}_{E/k}(z)^h$, where $h$ is the total multiplicity of the corresponding natural module over the grades as a module for that side alone. On the incoming slot it contributes the inverse power with that slot's multiplicity, by the opposite algebra convention. This is the determinant of a restriction of scalars, multiplied over grades. Thus the triple for $u$ consists of monomials in the new variables. Multiply by the normalized determinants to test the prescribed triple. The latter determinants include the constants from every fixed change of bases, and a norm power for each unknown grade scalar. Apply the same counting rule without restrictions for ordinary comparison. Multiply by the indicated multiplicity and divide by $|P_c|$ to obtain the exact requested count. In particular a normalized comparison need not itself have determinant one.

## 3. Eliminating the remaining grade scalars

Pull back the target by the fixed identifications and the fixed projective representatives. In bases splitting the flags, the allowed group on the source is $U\rtimes C$. Here $U$ is the product of the full strict block unitriangular groups, and $C$ is the product of the scalar groups of the parts. Use the action $f\cdot T=T\circ(f_1^{-1},f_2^{-1},f_3^{-1})$. On dual slots take the opposite grade orders, so $U$ acts by identity plus terms increasing the grade. On each dual part a multiplier acts by the inverse multiplier on the dual module over its field.

Order tensor coordinates by increasing sum of the three grade indices and then by a fixed order within a sum. Split the tensor products of the three part fields into their field factors. Use bases over those factors. Thus each coordinate lies in a field $F$ of polynomial degree, $C$ multiplies it by a monomial $\lambda$ in embedded variables, and $U$ adds a value depending only on earlier coordinates. Products of three field degrees are polynomial in the input size.

Keep the two vectors adjusted by known elements of $U$. At each prefix retain a system of multiplicative equations whose solutions are precisely the feasible diagonals, with **each** such pure diagonal carrying the current source prefix to the current target prefix. Also retain the subgroups of $U$ stabilizing the two prefixes. Initially the prefix is empty. Test consistency of the multiplicative equations by Section 5 after every enlargement. The extra determinant restrictions can be imposed at the end.

At the next coordinate $x,y\in F$, let $W,W'$ be the displacement images of the two unipotent prefix stabilizers. These are additive homomorphism images because the earlier coordinates are fixed and the linear part on this coordinate is identity. Every surviving pure diagonal conjugates the two stabilizers and carries $W$ onto $W'$ by multiplication by $\lambda$. In particular the dimensions over the prime field agree.

* If $x\in W$, require $y\in W'$. Move both coordinates to zero by the respective stabilizers.
* Otherwise require $y\notin W'$. Solve for $z\in F$ by the prime-field linear conditions $zW\subseteq W'$ and $zx-y\in W'$. Two distinct solutions would give a nonzero difference mapping $W$ onto $W'$ and also taking $x$ into $W'$, impossible. The unique solution, if any, is nonzero. Impose $\lambda=z$ and move the target coordinate to $zx$ by its stabilizer.

Each movement acts on the full vector. Replace the stabilizers by the kernels of their displacements. The kernels are unchanged under these movements since the prefix stabilizers act by translations on the coordinate. The test is exact because for every surviving pure diagonal all lifts through the preceding prefix are its compositions with the target unipotent prefix stabilizer. Induction proves the invariant. At the end the common number of lifts per diagonal is the order of the resulting unipotent stabilizer, unaffected by the initial adjustments. Its elements have determinant one in every slot.

Here are explicit subgroup operations for $U$. Choose prime-field digits in its allowed entries, ordering entries by increasing block distance from the diagonal. In each digit the product law is addition plus terms in earlier entries. Start with elementary generators with all leading digits distinct, sorted in this order. Ordered products with exponents from $0$ through $p-1$ are distinct by the first differing digit, and initially exhaust $U$. To pass to the kernel of one additive prime-field coordinate, if it is nonzero choose the last generator of nonzero image. Clear that image coordinate on the earlier generators by right multiplication by powers of the chosen generator and omit the chosen generator. The remaining leading digits are unchanged. Their ordered products are distinct and count exactly the kernel by its index $p$. This proves the invariant at every stage. Applying this to all displacement digits yields the required subgroup. The displacement space itself is spanned by the images of the original list at the step. A linear combination written as a product of powers realizes any required movement. This works also when the displacement space is only prime-linear.

## 4. Forgetting even the projective records on small parts

**Theorem 3.** Fix a positive integer $c$. Under the transport bound in [Widths, Theorem 1](Widths.md), one can omit the projective matrix of **every** part with
$$
                    |L|^m\le (2+N)^c .
$$
For each remaining part for which $|L|\le(2+N)^c$, keep just the projective matrix as before. For a part with $|L|>(2+N)^c$, one must modify this rule as explained below. In particular, if every part meets the first bound, **only the three center isomorphisms need to be guessed**. The bound involves no natural matrix size $a$ or $b$, no total dimension of a mode, and no sum of multiplicities across different parts.

Here is the precise variant for a mixture of field sizes. If any field exceeds the threshold, one can always use Theorem 2 without this improvement. For a version still omitting the small parts, normalize the large-field scalar choices as part of the guess by retaining their full multiplicity matrices. This latter choice can give more than one word per record of Section 1. We first prove the version with all $|L|\le(2+N)^c$.

Take a fixed record omitting the indicated parts. The grade group at an omitted part is now a free $\mathrm{GL}_m(L)$, repeated identically $ab$ times. Its natural space over $k$ has dimension $w=m[L:k]$, with $q^w$ polynomial. At a retained part after pulling back the recorded matrix the group consists of $L^\times$ on each field line, repeated identically. This has $q^{[L:k]}$ polynomial. Groups here have explicit polynomial-size generating lists. For a general linear group use elementary matrices with parameters in a basis, transpositions and single diagonal units. The individual fields can be enumerated. The strict triangular group is unchanged. These are precisely allowed repeated actions in the indicated theorem.

Compute the exact number of normalized comparisons for each possible determinant triple, of which there are at most $q^3$. Combine these numbers with the determinant image of $P$ as in Section 2, using the norm powers and the constant fiber size. The factor $|P_c|$ is unchanged because the omitted matrices are unrestricted. This gives the same conclusion as Theorem 2 with the shortened record. The omitted parts are intrinsic to the data. The count of successful records is at most $[G:D]$, and also at most $b(T)$ times the product of the orders of the **retained** projective groups.

If full matrices on large-field parts are recorded, pull them back and impose the identity there. These fixed grades permit arbitrary dimension because their diagonal action splits into trivial one-dimensional actions. In this variant count normalized pairs $(f_{\rm norm},u)$ with the guessed full matrices, using **no division** by $|P_c|$ inside a single guess. Accept precisely for a positive pair count. Summing these pair counts over the full matrices and only then dividing by $|P_c|$ recovers the comparison count for that coarser record. Relative to the preceding projective bound there is at worst a factor $\prod (|L|-1)$ over full-matrix parts. If $q$ itself exceeds the threshold there are no omitted parts and Theorem 2 alone is preferable.

For the all-small case, listing polynomially many candidate center maps gives an exact count with unique transcripts as in Section 1. The assertion that only center maps are needed in this case depends on the cited width theorem. Theorems 1 and 2 do not.

## 5. Arithmetic and uniqueness of all auxiliary data

A uniquely verified arithmetic operation here has a deterministic polynomial-time checker with exactly one valid auxiliary string giving its complete answer. We give the details because even a choice of compatible bases could otherwise multiply the number of accepted records.

Use fixed echelon orders, canonical encodings of subspaces and fixed padding. Certify complete sorted factorizations of nonzero polynomials of polynomial degree over explicit finite fields. Verify the product including multiplicities, the leading coefficient and irreducibility of each factor by the finite-field Frobenius test. For degree $d$ over size $Q$, require divisibility into $X^{Q^d}-X$ and coprimality with $X^{Q^{d/r}}-X$ for each prime $r$ dividing $d$. This works since the first polynomial is squarefree and its irreducible factors have degrees dividing $d$. Binary powering modulo the factor suffices. Certify complete sorted prime factorizations of positive integers of polynomial bit length when needed, checking products and using [deterministic primality testing](https://annals.math.princeton.edu/2004/160-2/p12). Zero polynomials and trivial groups are handled separately. Uniqueness follows from unique factorization. No deterministic factorization procedure for arbitrary binary characteristic is presumed.

### Obtaining the algebras and their coordinates

The adjoint algebras are computed by linear equations. For each algebra guess the echelon basis of its radical, verify it is a nilpotent two-sided ideal by multiplication and successive powers, and verify the quotient is a product of matrix algebras over finite fields by the procedure below. These two properties force the correct radical since every nilpotent ideal is contained in it and the radical maps into the radical of a quotient. A correct guess exists by Artin–Wedderburn and the finite division ring theorem.

A product of fields over $k$ splits into explicit factors by taking the $q$-power fixed subspace. An echelon basis of it separates the field factors since this fixed subalgebra is a product of copies of $k$. Split the regular space into simultaneous eigenspaces for multiplication by those basis elements, using certified factorizations. Recover their units and bases by linear equations.

Apply this to the center of each proposed semisimple quotient and to tensor products of fields, reduced by separability. Certify each claimed field by starting from $k$ and adjoining the first basis element not yet in the constructed field, checking its irreducible minimal polynomial over the preceding field by powers and linear equations. Continue to the whole space, checking products, identities and all vector space identifications. Each extension step multiplies the dimension by at least two.

Here are details for obtaining canonical matrix coordinates in an abstract factor known to be $M_d(E)$. Work inside a current corner with unit $1$, initially the whole factor. For $d=1$ there is nothing to split. Starting with the central field, extend a current subfield by the first eligible centralizing basis element outside it. In a matrix algebra the centralizer of a field of degree $f$ over $E$ is the endomorphism algebra on a space of dimension $d/f$ over that field. If $f<d$, an eligible element thus exists. A reducible minimal polynomial gives a nonzero singular element by evaluating a proper nonconstant divisor with nonconstant complementary divisor. Otherwise the field grows.

If a degree-$d$ field $D_0$ is reached, choose a prime $r\mid d$ and let $F$ be its subfield of index $r$. Put $\tau(x)=x^{|F|}$. Take a nonzero solution $y$ of $yx=\tau(x)y$ for $x\in D_0$ by a fixed linear algebra rule. In the natural representation identified with $D_0$, the solutions are exactly $a\tau$ for $a\in D_0$. Thus $y^r=c$ is a nonzero norm in $F$. We need any canonically chosen $z$ of that norm. An $r$th root of $c$ in $F$ suffices. If absent then $r\mid |F|-1$ and $1+|F|+\cdots+|F|^{r-1}$ is divisible by $r$, so $c$ has an $r$th root in $D_0$ by cyclicity.
Such a root has degree $r$ over $F$ and norm $(-1)^{r-1}c$. In the negative case $r=2$ and the characteristic is odd. Start at $-1$ and take successive square roots in $D_0$ as long as possible. The resulting element has full two-primary order. Its norm has full two-primary order in $F^\times$ by the surjectivity of the norm. A power therefore has norm $-1$, correcting the sign. At every root choice use the first linear factor in the certified order.

Now $z^{-1}y-1$ is nonzero singular. Its semilinear part is nonidentity and its multiplier has norm one, hence equals $w/\tau(w)$ for some $w\ne0$ by comparing the order of this image to that of the norm kernel. Thus $w$ is fixed by $z^{-1}y$. From any nonzero singular $x$ obtain a proper nonzero idempotent $xu$ by solving $xux=x$ linearly. Such a generalized inverse exists by choosing complements in the natural representation. Recurse inside the smaller corner. A final primitive idempotent gives a minimal left ideal. Left action there, in fixed field bases, gives the desired matrix representation. Verify dimensions, multiplication, unit and bijectivity. The corner dimension drops strictly at each recursion. These explicit checks, with a polynomial clock on every branch, prevent an incorrect radical guess from passing. Once coordinates are given, multiplicity spaces are obtained by taking the image of the first diagonal matrix unit and transporting its fixed basis by the first column. This also defines the fixed identifications for matched parts after a proposed center map.

### Counting solutions of monomial equations

It remains to justify the multiplicative calculation in Sections 2 and 3. The variables run over multiplicative groups of finite extensions of $k$. Equations are products of signed binary powers in specified field embeddings, with prescribed constants. Norms can be written as powers. If an equation is valued in a subfield by a norm, we detail the common-coordinate convention below.

Factor the individual multiplicative orders and treat each prime $\ell$ separately, extracting primary components by the exponent congruent to one on that primary order and zero on the coprime part. Choose one displayed field $P$ of degree $f$ with largest primary order $M$. For each field $E$ of degree $e$ its primary subgroup, of order $m_E$, lies in the subfield of degree $\gcd(e,f)$ since
$$
                m_E\mid\gcd(q^e-1,q^f-1)=q^{\gcd(e,f)}-1.
$$
Identify this subfield with the corresponding subfield of $P$ by taking the two inclusions into the first simple factor of $E\otimes_k P$ and solving linear equations there. Use the same choice on every occurrence of $E$. Every specified field embedding is now, on the relevant subfield, a $q$-Frobenius power in these coordinates, determined by testing a basis. For an embedding $E\to E'$ this is legitimate since the two intersection degrees with $f$ are ordered by divisibility. Norm to $k$ acts by the usual norm exponent in $P$, since all identifications fix $k$. Thus all equations at this prime take place in the same cyclic subgroup of order $M$ in $P^\times$.

Parametrize the primary variable from $E$ by $y^{M/m_E}$ for $y$ in the full cyclic group of order $M$. This is onto with fiber size $M/m_E$. Diagonalize the exponent matrix over $\mathbb Z/M\mathbb Z$ by invertible row and column operations. At each step choose an entry of minimum valuation in the active rectangle, normalize its unit factor, then clear its column and row since it divides all entries there. Transform right sides by the corresponding multiplicative row operations. For a pivot $\ell^j$, a right side $b$ has $\ell^j$ preimages exactly if $b^{M/\ell^j}=1$, and none otherwise. Zero rows require one, and each free variable contributes $M$ choices.

Divide the resulting count by the product of substitution fiber sizes and multiply over primes. All arithmetic is polynomial in the explicit dimensions and bit lengths. The count requires no chosen solution. Fix all basis, ordering, length and parsing rules once and check each requested factorization, including on computations leading to a negative result. Thus a proposed record admits exactly one verified count. Guessing the record and accepting only for positive count proves Theorem 2. Theorem 1 follows because all constrained comparisons, if any, form a coset of the constrained stabilizer and the record is unchanged by the corresponding intersection with $D$.

## 6. Arbitrary sizes and nonsemisimple examples

Let $R=k[t]/(t^h)$, $h\ge2$, and $A=M_s(R)$ for any $s$. On three copies of $A$ consider
$$
        T(X,Y,Z)=[t^{h-1}]\operatorname{Tr}(XYZ).
$$
The pairing $\langle X,Y\rangle=[t^{h-1}]\operatorname{Tr}(XY)$ is nondegenerate by testing complementary matrix units times powers of $t$. Hence $T$ is concise. Its adjoint equation at the first pair gives $a(X)Y=Xb(Y)$ by this pairing, and setting the inputs in turn to the identity gives right and left multiplication by the same element. Cyclicity gives the other pairs. Radicals are multiplication by $tA$, the combined flags are the powers of $t$, and each grade is the natural matrix bimodule of multiplicity one. Each semisimple center is $k$. Consequently there is only one candidate record in comparisons of these forms, even in arbitrary changed bases. Theorem 2 computes exact counts with a unique transcript against any target, first rejecting incompatible data. More generally the same conclusion holds whenever all three semisimple quotients are single split matrix algebras and all nonzero part multiplicities are one.

All three mode dimensions $hs^2$ can grow without bound. Every projected ordinary stabilizer has a nontrivial normal $p$-subgroup, from the projection of an adjacent group of units $1+tA$. It is normal because the pair algebra and its radical are intrinsic. A normal $p$-subgroup acts trivially on any irreducible module in characteristic $p$, since its fixed subspace is nonzero by orbit counting on the finite vector space and invariant by normality. The displayed faithful projected actions therefore cannot be completely reducible. The same argument works for the determinant-one stabilizer since these units act unipotently.

For a nonconcise form, compare the dimensions of its three argument radicals with those on the target and pass to the concise quotient. In a chosen compatible basis the map on a radical of dimension $r$ is arbitrary invertible, and the shear from the quotient of dimension $s$ to that radical is arbitrary. If $r>0$ the radical map can achieve any needed determinant. This removes that slot's determinant restriction on the quotient, with lift factor $q^{rs}|\mathrm{SL}_r(k)|$ per comparison for a prescribed determinant, or $q^{rs}|\mathrm{GL}_r(k)|$ without one. If $r=0$, keep the determinant condition including any basis constants. In this extension use the quotient group and the surviving homogeneous determinant conditions in the ambiguity bound. The zero tensor is decided directly. This reduction multiplies counts but never the number of verifier words.

The results allow unbounded dimensions and radicals. They do not bound the number of records by a polynomial on every tensor. For example when the three pair algebras are just scalars the projective records can retain nearly the whole automorphism group. Unrestricted FewP remains open here.

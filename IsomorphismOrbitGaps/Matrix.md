# Unambiguous maximum records for tensor stabilizers with a small central quotient

Let $k=\mathbb F_q$ be an explicitly presented finite field of characteristic $p$. Take a list of based spaces, with ambient group $G$ the product of their general linear groups or of their special linear groups. A system $X$ consists of explicitly given dense tensors on these spaces. Factors may repeat and dual factors are allowed. Charge the space dimensions and field description in the input length $N$. Write

$$
H=G_X,\qquad R=O_p(H),\qquad Q=H/R.
$$

Here $O_p$ denotes the largest normal $p$-subgroup. In particular $O_p(Q)=1$, by taking inverse images.

**Theorem 1.** Fix any polynomial bound $b(N)\ge1$. Suppose

$$
[Q:Z(Q)]\le b(N).
\tag{1}
$$

The following are uniform polynomial-time certificate results. There is no requirement to supply a flag, any generators of $H$ or any field extension splitting its representations.

1. On $X$ there are polynomially verified records reporting positive divisors of $|H|$. Exactly one record reports $|H|$.
2. Given a record and a second tensor system $Y$ there is a polynomially verified certificate of $Y\in GX$. Acceptance implies membership for **every** valid record. At the full-order record each member of the orbit has exactly one certificate.
3. The record assertion in item 1 holds also for two objects under the action allowing independent transformations and exchange, provided each individual object satisfies (1). The full record decides equivalence. Both outcomes have a joint unique-maximum description with polynomially many numerical levels. Equivalence also has a one-sided description with no valid strings on negatives.
4. For a stabilizer contained in the product of monomial groups in the given bases, items 1–3 hold **without** (1), over every finite field. This condition concerns automorphisms of the given object. A transporter to a different object need not be monomial.

The promise in item 2 is on $X$ alone. The orbit certificate encodes a coset and need not name an individual matrix. Section 6 gives additional hypotheses for canonical matrix selection. Section 7 gives the counting, query and public-coin consequences.

Condition (1) includes every stabilizer simultaneously triangularizable over the algebraic closure. Indeed the diagonal projection in triangular coordinates has normal $p$-group kernel and abelian image of order prime to $p$. This kernel equals $O_p(H)$. Conversely, when $Q$ is abelian it has order prime to $p$. The successive fixed spaces of $R$ on quotients form an $H$-invariant flag on whose layers $Q$ acts by commuting semisimple matrices, simultaneously diagonalizable after scalar extension. Condition (1) also allows nonabelian $Q$ of unbounded order, with no bound on the size of its center.

The key distinction is between a large subgroup of field scalars and the small group outside it. We treat field scalars by equations and enumerate the latter group only after passage to a graded space and then to a quotient by a product of field-unit groups. For the subgroup calculations we use the unitriangular and field-section methods of [Ganz, *Exact signed counting for tensor isomorphism over finite fields*, Sections 5, 7 and 9](https://hexagonmath.org/pdf/2612.09926v1). We give the needed proofs below. The conclusion here is uniqueness of an unsigned maximum under a structural hypothesis.

## 1. Two elementary operations with unique transcripts

All bases of specified subspaces use reduced echelon coordinates, and all guessed lists have canonical length, order and padding. A calculation with a unique transcript means that the verifier may require auxiliary strings but exactly one choice gives a successful calculation of the indicated data. Use fixed orders for every search through an explicitly available polynomial-size list. Such calculations compose by rejecting any path with an unsuccessful subcalculation.

### 1.1. Unitriangular groups

Let $U$ be the product of the groups acting trivially on the layers of fixed flags and preserving those flags. Use adapted bases in which these groups are upper block unitriangular. List the permitted strict upper entries in order of increasing column minus row, with fixed tie breaks. Expand entries in prime-field coordinates. In multiplication the value of a digit is the sum of the two digits plus a function of earlier ones. In particular the first difference between two matrices is the first nonzero digit of their quotient up to sign.

A subgroup $P\le U$ has a unique reduced list of generators. At each digit where the subgroup fixing all earlier digits to zero has nontrivial digit image, take a row with that leading digit one, all earlier digits zero and all later leading digits zero. Such a row exists since the image is additive in $\mathbb F_p$, and later leading digits can be cleared by right multiplication. Two possible rows would first differ at a nonleading position, contradicting the quotient property. Successive clearing shows that the rows generate, that $a$ rows give order $p^a$, and that requiring zero at the leading positions gives a unique remainder for multiplication by $P$ on either specified side in $U$.

Verify the list from the end. Require the prescribed digit pattern. For each row test that its $p$-th power and its conjugates of all later rows reduce to identity under the verified suffix. The new row normalizes that suffix and has order $p$ modulo it by its leading digit. This proves sufficiency. Conversely the true list passes.

One can also construct a reduced list from generators. Insert generators by clearing their leading digits with the current rows until one is left at an unused position or the remainder is identity. In the former case normalize the digit, insert the row and clear all pivot columns again. Check powers and conjugates as above, inserting any nonidentity remainder, and repeat until the checks succeed. Clearing a later leading position from an earlier row does not lose a generator. Normalizing a leading digit uses an exponent prime to $p$, invertible on the cyclic subgroup generated by the remainder. Every new pivot increases the list length, bounded by the number of digits. Every row stays in the original group, and passing the checks and reducing all original generators certifies equality. Powers use binary powering.

We also need the minimum of $P u C$ for $P,C\le U$ and $u\in U$, in this digit order. Let $P\times C$ act by $(x,y)u=xuy^{-1}$. Fix the output digits successively. On the subgroup preserving the chosen prefix the next digit translates by an additive homomorphism to $\mathbb F_p$, as the earlier coordinates are fixed. Its values on generators are obtained by applying them to the current point. If nonzero, set that digit to zero using a power. Then pass to the kernel. For clarity, in a reduced generator sequence for the current group on two separate blocks, choose the **last** row with nonzero image. Clear the images of earlier rows by its powers and delete it. The remaining rows lie in the kernel and their distinct leading positions already give at least $p^{a-1}$ distinct products if the old list had $a$ rows. Thus they generate the full kernel, and the list can be reduced again. If the homomorphism is zero the digit is forced. The prefix stabilizer acts transitively on attainable points with the fixed prefix, proving the minimum assertion by induction.

### 1.2. Sections by products of fields

Let $A$ be a given commutative reduced unital $k$-subalgebra of the product of the endomorphism algebras. For an invertible tuple $r$, one can count with a unique transcript the elements $a\in A^\times$ satisfying

$$
ra\in G,\qquad (ra)X=Y .
\tag{2}
$$

The same is true with additional monomial equalities between the geometric field coordinates of $a$. For the homogeneous stabilizer section $S=A^\times\cap G_X$ one can check whether $k[S]=A$ without finding generators of $S$.

Here are details of the arithmetic. Check the algebra conditions by multiplication on a basis and injectivity of the linear $q$-power map. Indeed nilpotents are eventually killed, and the reduced finite algebra is a product of fields. The dimension of the fixed subspace of $q$-powering counts its field factors. In that many positions guess sorted nonzero orthogonal idempotents summing to one. Only the primitive set works. The resulting fields $E_i$ act on their module summands. Choose bases over each field by successive independence. Thus the action consists of field scalings, and on dual copies of the fields it consists of inverse scalings, using the nondegenerate trace pairing.

On each local tensor product of field copies split the product algebra by the same primitive-idempotent procedure. In each component field the action is multiplication by a monomial in embedded units and their inverses. Compare $X$ to $r^{-1}Y$ there, requiring matching zero patterns and the prescribed ratios for nonzero entries. For determinant conditions the determinant of multiplication by a field unit is its norm, with power the module multiplicity. These too are monomial equations, since the norm from $\mathbb F_{q^e}$ is the power $(q^e-1)/(q-1)$. The sum of dimensions of the local tensor product algebras, with copies counted, equals the dense table size. No extension splitting the entire system is needed.

For completeness the following procedure counts solutions of these simultaneous equations without choosing generators of field-unit groups.

* Give the finitely many extensions of $k$ compatible models. For each prime power maximal among the divisors of the listed degrees for its prime, take that degree subfield inside the first suitable field, using the fixed subspace of the corresponding Frobenius power. Smaller powers give nested subfields. Model any required degree as the tensor product over $k$ of its coprime prime-power pieces. This is a field by coprimality, with compatible inclusions and intersections of gcd degree. Only construct the requested degrees and divisors. Identify a presented field with its model by splitting their tensor product and taking the first field factor with its two isomorphisms. In these models each given embedding is the standard inclusion followed by a power of the $q$-Frobenius, found by basis comparison.
* Obtain sorted prime factorizations of the field-unit orders by verification of the products and [deterministic primality testing](https://doi.org/10.4007/annals.2004.160.781). For a prime $\ell$ let $M$ be the largest $\ell$-part among these orders, attained at degree $f$. For a field of degree $e$ let $m_e$ be its unit order's $\ell$-part. Take the $\ell$-part of each unit by Chinese remainder powering. It lies in the subfield of degree $\gcd(e,f)$ since $m_e$ divides both $q^e-1$ and $q^f-1$. Transfer it by linear algebra to the model of degree $f$. Thus all equations at this prime live in a single cyclic group $\mu_M$, with embedding twists incorporated as powers. The norm can be compared inside the larger field by the specified inclusion of the smaller one.
* Parametrize a variable from the order-$m_e$ group by $z^{M/m_e}$ with $z\in\mu_M$. The fiber size is $M/m_e$. Diagonalize the exponent matrix modulo $M$ by moving an entry of least $\ell$-valuation to the pivot, multiplying by a unit to make it an $\ell$-power and clearing its row and column. Row operations act by monomials on the target units. Column operations are invertible substitutions. A pivot $c$ dividing $M$ gives $c$ solutions precisely when the target raised to $M/c$ equals one. Zero rows require target one and free columns contribute $M$ each. Divide the count by the product of parametrization fiber sizes and multiply the resulting counts over primes.

The empty prime list gives the trivial unit group. All arithmetic uses polynomial bit length. Finally, over an algebraic closure $A$ becomes the functions on the geometric positions, one for each embedding of each field factor. A unital subalgebra is everything exactly when it separates every pair of positions. Indeed for any chosen position, multiply affine normalizations of separating functions to obtain its indicator. To test separation by $S$, add the equation that two coordinates agree and compare the count with $|S|$. This uses one additional field of lcm degree at most the product of the two degrees. Scalar extension preserves dimension, proving the claimed span test.

In the split case, with coordinates already given over $k$, the calculation uses just the ordinary integer Smith form of a monomial matrix. Unimodular multipliers act by invertible monomial substitutions. For a nonzero Smith entry $c$ use $\gcd(c,q-1)$ in place of $c$ in the preceding counting test. Polynomial-time Smith reduction with multipliers is available by [Kannan and Bachem](https://doi.org/10.1137/0208040).

## 2. Verifying the order record

**Intrinsic flag.** Guess a $p$-subgroup $P\le H$ by the reduced list above. The coordinates for this test are fixed as follows. From the proposed generators in original coordinates form in each mode the flag starting at zero and taking the inverse image of the common fixed space on the successive quotients. Reject a stalled flag. For a $p$-group this cannot happen since the number of fixed vectors of any nonzero quotient is divisible by $p$ by orbit counting and includes zero. Choose adapted bases deterministically by extending successive echelon bases. Verify the reduced list in these bases and check the original generators on the system and determinants. This gives a unique description per $P$.

Let $B$ be the whole flag stabilizer in the general linear product, $U$ the kernel on its graded space and $\pi$ its graded projection. Use the chosen bases to identify the graded group $B/U$ with block diagonal matrices. Then $P\le H\cap U$.

**Field algebra.** Guess in echelon form a commutative reduced unital algebra $A$ on the graded blocks. Write $T=A^\times$. Guess $u\in U$ and put

$$
H'=u^{-1}Hu,\qquad X'=u^{-1}X,\qquad P'=u^{-1}Pu,
\qquad D=T\cap H'.
$$

Use Section 1.2 to compute $|D|$ and require $k[D]=A$. Let $C=C_U(A)$, equivalently $C_U(D)$ by that span test. Require $u$ to be the minimum of $PuC$. To generate $C$, solve for the space of strictly upper block matrices commuting with $A$. Intersect this space with the successive digit-zero subspaces, and at each drop take one plus a vector with new digit one and earlier digits zero. These matrices generate by clearing digits. All elements have the required form since the strictly upper part is nilpotent.

**Small quotient.** Let $W$ be the centralizer of $A$ in the graded group. It contains $T$ centrally. There is a deterministic choice, given the unique field-product transcript, of an invertible representative of each coset $LT$ even for arbitrary invertible graded $L$. The linear space $LA$ determines the coset, because its invertible members are exactly $LT$. For each primitive field idempotent $e$, take the first echelon basis vector of the matrix space $LeA$ and sum these vectors over $e$. Each component uses a nonzero field multiplier, so the sum is invertible and lies in $LT$. Use this rule also for the identity coset, whose chosen representative need not be identity.

Guess a sorted list of at most $b(N)$ such representatives in $W$. Require their cosets to be distinct, contain the identity and form a group $F$ in $W/T$ by checking products. For each representative $L$ give a tuple $r\in B$ satisfying

$$
\pi r=L,\qquad H'\cap rT\ne\varnothing,\qquad
rL^{-1}\text{ reduced for left multiplication by }P'.
\tag{3}
$$

The middle test is (2) on $X'$ and itself. The final test is a unitriangular reduction. Impose two further checks.

* $O_p(F)=1$. With the explicit table test the normal closure of each nonidentity element by generating its conjugates and closing under multiplication. No such closure may have $p$-power order.
* For each representative of a nonidentity coset there must be a listed representative with which it fails to commute **as matrices**, even if their commutator belongs to $T$.

The reported order is
$$
M=|P|\, |D|\, |F|.
\tag{4}
$$

### Divisibility and rigidity at equality

Write $Q_0=\pi(H'\cap B)=\pi(H\cap B)$ and $R_0=H\cap U$. Then $D\le Q_0\cap T$ and by (3), $F$ is a subgroup of the image of $Q_0\cap W$ in $W/T$. Its kernel there is $Q_0\cap T$. Hence

$$
|P|\, |D|\, |F|
\ \mid\ |R_0|\,|Q_0\cap W|
\ \mid\ |R_0|\,|Q_0|
=|H\cap B|
\ \mid\ |H|.
$$

This argument does not assume that a partial list of lifts normalizes a proposed $P$.

At equality $H\le B$, $P=R_0$, $Q_0\le W$, $D=Q_0\cap T$ and $F$ is the whole image of $Q_0$ in $W/T$. Now $P\trianglelefteq H$, and any normal $p$-subgroup of $H$ has trivial image in $F$. Its image in $Q_0$ must then lie in $D$, which has order prime to $p$. So $P=O_p(H)$ and the flag and bases are forced. The representatives of $F$ differ from actual graded elements only by the central group $T$. The commutator test therefore says exactly $Z(Q_0)=D$. Hence $A=k[Z(Q_0)]$ is forced. With this algebra the list of cosets is forced as well.

### Existence and unique choices at full order

Take $P=O_p(H)$. Its intrinsic flag is preserved by $H$, and $H\cap U=P$ since the intersection is a normal $p$-subgroup containing $P$. Thus $Q_0\simeq Q$. Its center has order prime to $p$, since the $p$-part of an abelian center is characteristic. The algebra $A=k[Z(Q_0)]$ is commutative reduced because commuting elements of order prime to $p$ are simultaneously diagonalizable over the algebraic closure. It centralizes $Q_0$, and $Q_0\cap T=Z(Q_0)$. The quotient $F=Q_0/Z(Q_0)$ passes the $p$-core test. Indeed the preimage of a normal $p$-subgroup in $F$ is a central extension of a $p$-group by a group of order prime to $p$. A Sylow $p$-subgroup in that preimage, multiplied by the central kernel, is the entire preimage by orders. This Sylow subgroup is therefore unique and normal in $Q_0$, forcing triviality.

We recall the coprime splitting fact used to choose $u$. In a finite group with normal $p$-subgroup $P$ and quotient $D_0$ of order prime to $p$, complements exist and are conjugate by $P$. Induct on $|P|$, first dividing by the characteristic elementary abelian subgroup of elements of order dividing $p$ in the center of $P$ when $P\ne1$. After splitting in the quotient take the preimage of a complement. It remains to handle an elementary abelian kernel $E$. In additive notation a section's factor set satisfies

$$
f(g,h)+f(gh,t)=g f(h,t)+f(g,ht).
$$

Averaging in $t$ gives $f(g,h)=b(g)+g b(h)-b(gh)$, with $b(g)$ the average of $f(g,t)$. Division by $|D_0|$ is available in $E$. Subtracting $b$ gives a splitting. For conjugacy align the complements modulo $E$ by induction. The difference of the sections in the common preimage is a crossed homomorphism $d(gh)=d(g)+g d(h)$. Averaging in $h$ gives $d(g)=w-gw$, so conjugation by an element of $E$ aligns them.

Apply this first to the inverse image of $D_0=Z(Q_0)$ in $H$ and then to $U\rtimes D_0$. Some $u\in U$ has $uD_0u^{-1}\le H$. Every two such complements are conjugate by $P$, and this conjugacy is pointwise over $D_0$ because projection is unchanged. Therefore the allowable $u$ form exactly one double coset $PuC_U(D_0)$. The minimum required above exists uniquely and gives $D=D_0$.

Finally for each $L$ choose $h\in H'$ with $\pi h=La$ for some $a\in T$. Then $r=ha^{-1}$ meets the first two requirements of (3). For two such choices $h_i=r_i a_i$, the projected ratio $a_1^{-1}a_2$ lies in $Q_0\cap T=D$, which now lifts **itself** into $H'$. Multiplying $h_2$ on the right by $a_2^{-1}a_1$ aligns the projections. Hence $r_2r_1^{-1}\in H'\cap U=P'$. Conversely left multiplication by $P'$ preserves feasibility, so reduction gives exactly one $r$. The list bound holds by (1). This proves existence and uniqueness of the full record and finishes item 1.

## 3. A unique orbit certificate without selecting roots

Use the coordinates of the record and $X'=u^{-1}X$, so ordinary and special-linear orbit tests are unchanged. In this section matrices in the ambient general linear product need not individually lie in $G$. The constraint of membership in $G$ will be imposed on the full transporter.

Given an actual transporter $g$ from $X'$ to $Y$ for the moment, take the images of the source flags and choose a deterministic matrix $f$ carrying the source flags onto them by matching adapted bases. Then $f^{-1}g\in B$. Put $L_0=\pi(f^{-1}g)$. In the graded space choose the least representative of the list of cosets

$$
L_0 L_j T,\qquad L_j \text{ in the record list}.
\tag{5}
$$

At full order this list depends only on the transporter coset, since $Q_0$ centralizes $A$ and projects onto $F$. The minimum is realized modulo $T$ by some transporter, multiplying $g$ on the right by a lift in $H'$.

Here is the certificate, which does **not** guess $g$. Guess the target flags and compute $f$. Guess a graded invertible $L$ required to be its own selected representative and to be least in (5) with $L_0=L$. Guess $v\in U$ and form

$$
Y_0=(fLv)^{-1}Y .
$$

Require existence of $a\in T$ with $a X'=Y_0$ and $fLva\in G$, by (2) with $r=fLv$. Guess a reduced list for a subgroup $P_0\le U$ fixing $Y_0$ of order $|P|$. Require $v$ reduced for right multiplication by $P_0$. The data of the target flags are subspaces encoded by reduced echelon bases.

Acceptance is sound even for a partial record by the section test. At full order the flags and $L$ are forced as above. A transporter realizing this $L$ has a factorization $fLva$. If two transporters have these flags and $L$, their ratio in $H'$ projects to $a_1^{-1}a_2\in Q_0\cap T=D$. Thus $a_1 X'=a_2 X'$, forcing $Y_0$. Now

$$
U\cap G_{Y_0}=a_1 P'a_1^{-1}
$$

since $T$ normalizes $U$. Its order is $|P|$. This forces the guessed subgroup and its list. All possible $v$ sending $Y_0$ to $(fL)^{-1}Y$ form a right-multiplier coset $vP_0$, and every such replacement preserves the determinant constraints. Reduction gives exactly one $v$. This proves item 2.

In particular we never commute an arbitrary field-unit multiplier past $P'$ on the assumption that it normalizes $P'$. It is the stabilizer of the intermediate tensor $Y_0$ that is conjugated. This also explains why no explicit generator of $D$ and no preferred solution of a large scalar equation is needed.

## 4. Monomial stabilizers in given bases

Suppose instead $H$ consists of monomial matrices in each of the given spaces. Let $\mathcal D$ be the full product of diagonal groups, $D=H\cap\mathcal D$ and $F$ the image of $H$ on basis labels. Compute $|D|$ by the split-field calculation of Section 1.2. For any prescribed permutation tuple $\sigma$, membership in $F$ is decided by testing for a diagonal multiplier $a$ with $\sigma a\in G$ fixing $X$. Tensor support equations have monomials as multipliers, including inverse powers for dual factors, and the determinant equations incorporate the signs of the permutations.

Guess a canonical permutation table for a subgroup $J\le F$ by checking its generators this way. In a fixed label order the table records, along the pointwise stabilizer chain, the lexicographically least permutation realizing each attainable next image. The entries generate by successive cancellation. Compute the table from the given generators and require equality. This uses polynomial-time point stabilizers, orbits, membership and order from [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282). To minimize in a coset fix successive images by taking the least attainable next image and updating the representative with an orbit transporter. The reported order $|D|\,|J|$ divides $|H|$, and equality gives exactly one record. No individual lifts of the guessed generators are required.

For an orbit certificate guess the unordered sets of target column lines in sorted normalized form, separately in each space. Require that they are bases of lines. Take the matrix tuple $f$ of these normalized columns. Guess a permutation tuple $\tau$ least in $\tau J$. Test by (2) the existence of $a\in\mathcal D$ with $f\tau a\in G$ sending $X$ to $Y$. This implies membership at every record. At the full record all transporters give exactly the same unordered lines, because they differ on the right by $H$. The attainable permutations are a single coset of $F$. Thus there is exactly one certificate. Neither a polynomial bound on $q$ nor a restriction on the diagonal subgroup is used.

## 5. Direct sums with scalar-rigid ordinary atoms

For a third application let $X$ be a concise tensor of order $d\ge3$ on independent modes. Suppose all its intrinsic indecomposables have ordinary stabilizer consisting of the product-one scalars. Here we require **ordinary** scalar rigidity also when testing special-linear equivalence. The determinant-one constraint on a sum allows cancellation of determinants across different blocks.

The centroid consists of tuples of endomorphisms acting equally in every single mode. It is computed by linear equations. For centroid elements $A,B$ and three distinct modes,

$$
A_iB_i X=A_i B_j X=B_j A_k X=A_k B_i X=B_i A_i X.
$$

Concision gives commutativity and the same transfer of actions shows closure under multiplication. A direct sum gives orthogonal centroid projectors and, conversely, projector decompositions force all mixed components to vanish. Products of commuting projectors give common refinements, proving uniqueness of the embedded indecomposables. Finite commutative algebras are products of local rings. In each local ring a $q$-power fixed point is scalar because it reduces to a scalar in the residue field, and a fixed nilpotent difference is zero. Thus the fixed dimension of the centroid under $q$-powering counts its primitive projectors. Compute it linearly and certify the unique sorted list of this many orthogonal nonzero idempotents summing to one. Use deterministic bases on the summands. These steps have unique transcripts.

Equivalent atoms have one ordinary isomorphism normalized by setting the first nonzero entry of each of the first $d-1$ matrices to one with compensation in the remaining mode. Guess a partition of the $r$ source atoms with these normalized maps from the first member of each block to its other members. The partition refines the true type partition. Consider the subgroup consisting of within-block permutations and internal scalar actions. It has ordinary order

$$
(q-1)^{(d-1)r}\prod_B |B|! .
$$

Its determinant image is generated by the scalar image for every atom together with the signs of within-block swaps. A scalar image for format $(n_i)_i$ has monomial columns $n_i e_i-n_d e_d$ for $i<d$. A swap with a map and its inverse has determinant tuple $((-1)^{n_i})_i$. For odd $q$ include the column $((q-1)n_i/2)_i$ for each available swap, and omit it for even $q$. This monomial map has exactly the required image by cyclicity. Compute its size by the split test, dividing domain order by kernel size. Divide the ordinary order by image size for the special stabilizer order of the proposed subgroup. Both reported orders divide the corresponding true orders.

For ordinary comparison only the true partition can report full order. For special comparison a refinement can have the same special order, for example when the missing permutation cannot be corrected to determinant one. To obtain a unique maximum for the special **decision**, use the ordinary order for scoring and retain the exact special order as auxiliary data at that maximum. For a proposed orbit member $Y$, certify its decomposition and match atoms by normalized maps with increasing target indices within each source block. On special comparisons test whether the inverse determinant tuple of this ordinary transporter lies in the proposed subgroup image. Every positive certificate is sound, and at the true partition the matching and normalized maps are forced and the determinant test is complete. This gives a one-sided verifier in either case. The number of levels can be reduced to $r$ by scoring $r+1$ minus the number of blocks.

For an actual unique full-order record in the special case there is a different choice. Keep only the canonical table of a subgroup of the *special* permutation image on atoms. For each table generator certify its normalized atom maps, and test correction of the resulting determinant by the scalar image alone. A lift, if it exists, differs from the normalized maps by atom scalars. This is exactly the required test. Multiply the permutation subgroup order by the size of the kernel of the scalar determinant map on the $(q-1)^{(d-1)r}$ scalar choices. The resulting record satisfies item 1. For item 2 guess a matching least in its coset modulo the recorded permutation subgroup, with normalized atom maps and a test for scalar determinant correction. At full order the feasible matchings are exactly one coset, proving uniqueness. This works in the ordinary case as well by omitting the determinant test. The construction applies to arbitrary multiplicities and does not assume atom canonization.

## 6. Canonical matrix selectors

An orbit certificate as in item 2 gives one witness per orbit member. A matrix selector asks for the stronger representation by one actual element of every coset $gH$. Here are sufficient conditions for a deterministic polynomial-time predicate on matrices given the full record.

**Split field algebra.** For Theorem 1(1) suppose the factors of $A$ are copies of $k$ and the diagonal group $D$ has a polynomial-time coset selector in $T$. In Section 3 compute the flags of $gu$ for a candidate matrix $g\in G$, since we changed source coordinates to $X'=u^{-1}X$. Require its graded matrix after the $f$ correction to have the least coset from (5). With the fixed representative $L$, factor $gu=fLva$ uniquely by its graded map and require $a$ to be selected modulo $D$. Finally require $v$ to be reduced modulo $aP'a^{-1}$ on the right. The conjugate subgroup is computable by Section 1.1. Once the least graded coset is fixed, the attainable $a$ form a coset of $D$, since $D$ lifts itself. Once $a$ is fixed the attainable $v$ form a coset of the displayed conjugate. The conditions therefore select exactly one matrix. For the monomial case factor $g=f\tau a$ by sorted normalized columns as in Section 4. Require the minimum permutation and then the selected representative of $aD$. This gives the same conclusion.

To implement the required diagonal predicate, write $D$ as the kernel of the split monomial equations including all imposed determinant constraints. Smith column operations give unit coordinates in which the kernel is a product of $\mu_e$ with $e=\gcd(c,q-1)$ for each pivot $c$ and $e=q-1$ for free variables. Put $m=q-1$.

* For $\gcd(e,m/e)=1$ take the representative in $\mu_{m/e}$. It is obtained by the Chinese remainder exponent zero modulo $e$ and one modulo $m/e$. This includes every product of free and fixed coordinates in Smith form.
* For polynomial $e$ include in the record the sorted list of all $e$ distinct roots of $x^e=1$, checked by distinctness and powering. Minimize over their products with the given coordinate. This works simultaneously in all coordinates, in particular whenever $q$ is polynomially bounded.
* More generally if $e=e_1 e_2$ with $e_1$ polynomially bounded and $\gcd(e_2,m/e_2)=1$, first project off $\mu_{e_2}$ and then minimize over $\mu_{e_1}$. One can take $e_1$ to consist of precisely the prime powers in $e$ whose primes also divide $m/e$, extracted by repeated gcd and division.

Only the full record needs to support a selector. The auxiliary lists have unique encodings. A free-coordinate parametrization of $D$ also suffices directly, if restriction to a specified set of coordinates is bijective onto their full unit product. Require all those coordinates to be one. This covers the triangular lattice case with successive diagonal indices one or $m$, since successive free coordinates can be assigned arbitrarily and all other coordinates are then determined.

**Direct sums.** For fixed $d$ in Section 5 one gets a matrix selector even without a field-size bound. For a given $g$ sort the tuples of images of the source summand spaces by echelon descriptions. This is unchanged by right multiplication by $H$. Require the permutation mapping the input summands to the sorted positions to be least modulo the verified permutation group on atoms. With this permutation fixed the remaining ambiguity is precisely the internal scalar kernel. Express each atom map in the fixed source basis and the echelon basis of the corresponding image. In the first $d-1$ modes take its first nonzero entry on each atom. This vector of entries transforms freely by coordinatewise multiplication by the internal scalar parameters, the last mode scaling being forced by their product. For special comparison restrict the parameters by the $d$ determinant rows from Section 5. Their nonzero Smith entries are polynomially bounded by minors because the row number is fixed and entries are bounded by dimensions. Free variables and the polynomial-root rule above give a unique representative of the entry vector modulo the scalar kernel, and hence of the full matrix coset.

## 7. Uniform consequences and the role of the pair action

We give the transfer explicitly to distinguish the numerical and witness hypotheses. Suppose each object has records of items 1 and 2, with uniquely verified auxiliary calculations. A comparison of $X,Y$ admits a one-sided witness consisting of a record on $X$ and a certificate of $Y\in GX$. Score it by $\lfloor\log_2 M\rfloor$. There are no witnesses on negatives. On positives the highest score occurs once since every proper divisor loses at least one level.

A record on the pair consists of the two individual records with reported orders $M_X,M_Y$ and either a compulsory empty field or an orbit certificate from $X$ to $Y$. Use one bit $c$ distinguishing the two cases, with $c=1$ for the certificate. Report

$$
M_{\rm pair}=2^c M_X M_Y .
$$

The true order in $G\wr S_2$ is $2^{[Y\in GX]}|G_X|\,|G_Y|$, by considering transformations preserving and exchanging the two positions. Thus every report divides the true order and equality has exactly one witness. This remains valid even if the structural promise for individual stabilizers fails for the wreath-product stabilizer. A certificate for membership in the pair orbit at the full record can be obtained by giving membership certificates separately in both positions after a permitted ordering. If $c=1$ require the identity ordering, and if $c=0$ an attainable ordering is unique at full order because the orbits are disjoint. Every accepted certificate still proves actual pair-orbit membership.

Several consequences follow.

**Thresholds and recovery.** An order threshold retains the unique maximum whenever attainable, so belongs to the one-sided polynomial-score class $\mathcal M$ on the domain. Its complement has an $\mathsf{AM}$ test. Indeed, for a claimed order $M$ below the threshold, require a valid record. With $h$ the true order and $J$ the acting group, hash $t$-tuples of orbit members with a pairwise independent hash into $2^L$ bins. Accept a hit in the first

$$
\left\lfloor 2^L\, 8(M/|J|)^t\right\rfloor
$$

bins, capping at the entire range. Choose $L$ large enough to lose less than $1/4$ in expected hit count by rounding, using $|J|^t$ as a domain size bound for orbit members. The verifier receives the tuple and its orbit certificates. At full order, either every tuple hits or the mean is at least $8-1/4$, and variance at most the mean gives failure probability below $1/3$. On a false claim every valid $M$ is at most $h/2$. All hit conditions are nested for the **same** hash, so the probability any such record has a hit is at most $8\cdot2^{-t}$ by expectation on the true orbit. Take $t=6$. This is the set-size principle of [Goldwasser and Sipser](https://www.cs.toronto.edu/tss/files/papers/goldwasser-Sipser.pdf). Pairwise independent outputs may be obtained by a random affine binary matrix on fixed-length encodings.

For pair recovery set $S=\lfloor\log_2(2|G|^2)\rfloor$. Preliminary threshold queries locating the largest $j$ with $M_{\rm pair}\ge2^j$ cost at most $\lceil\log_2(S+1)\rceil$ adaptive queries to the preceding $\mathcal M\cap\mathsf{coAM}$ predicate, or one parallel round of all thresholds. At that level guess the unique surviving pair record. This recovers both orders, the comparison bit, the exact number of transporters, and the unique orbit certificate on positives. In particular decision and its complement have an unambiguous final stage. For a promise the threshold questions are asked on the corresponding promise. This count is for one joint comparison. An arbitrary adaptive computation with many comparisons need not preserve the parallel depth.

**No-query versions.** A supplied or unambiguously computed interval containing the pair order with upper-to-lower ratio strictly below two isolates its unique full record. Thus both decisions are in $\mathsf{UP}$ and the outputs in $\mathsf{FUP}$ under that additional hypothesis. Such an interval for the source order alone gives $\mathsf{UP}$ for equivalence via item 2. Unconditionally on the structural domain, a polynomial batch of pair comparisons has a joint unique optimum by using independent records and adding scores. For any polynomial-time output bit of the optimal tuple let $c_i$ count the witnesses at score $i$ and $d_i$ count those also outputting one. The signed polynomial-time sum

$$
\sum_i d_i\prod_{j>i}(1-c_j)
$$

equals that bit, by cancellation below the top. The scores have polynomially bounded **values**. A one-sided presentation also gives $\mathsf{EP}$. Beginning with zero accepting strings on zero bits, process scores upward. At a row with count $c_i$ and old acceptance $F$ on $t$ bits, retain old accepting strings with unique padding, and add in a disjoint branch one row witness paired with an old rejecting string. The new count is $F+c_i(2^t-F)$. Each row evaluates the old predicate once. The last occupied row makes the count a power of two and no rows means zero. This is the direction $\mathcal M\subseteq\mathsf{EP}$.

**Unique orbit certificates suffice for hashing.** In the threshold protocol every tuple at the full record has exactly one accepting description, so the hit count at that record equals the number of accepting transcripts. The same construction works for any property computable from the full record, requiring the proposed record to have that property. If the property is false all successful transcripts require a proper record. If it is true, except with probability $8\cdot2^{-t}$ no proper record has a hit. The comparison uses the pair record and the specified bit. This use of unambiguous orbit certificates does not require an actual canonical matrix in every coset.

For an explicit trade-off take a positive integer $\lambda$, use multiplier $\lambda$ instead of $8$, and for a tiny orbit pad the domain with a fixed extra index of range $\lambda$ while dividing the hit probability by $\lambda$. Then the full mean is within $1/4$ below $\lambda$ and all proper records together have hit probability at most $\lambda\,2^{-t}$. With a pairwise independent hash and $\lambda\ge16$ the hit count is in $[1,2\lambda]$ except with probability at most $3/\lambda$ by the variance bound. The overall good-coin guarantee on positives is therefore at least $1-3/\lambda-\lambda\,2^{-t}$, while negatives have probability at most $\lambda\,2^{-t}$ of any accepting transcript. This counts ambiguity only on good public coins. It imposes no bound on the number of accepting strings for a bad choice of coins.

**Exponential precision.** In fact let $r\ge1$ be a polynomially bounded integer error parameter. For linear ambiguity use $\lambda=r+5$ and for uniqueness use $\lambda=1$. Take $t=4(r+5)$, pad the tuple by an index in $[\lambda]$, and set $L$ so large that rounding loses at most $2^{-r-5}$ in the mean even on the largest possible domain. Use $k_0=16(r+5)$-wise independence. This is available uniformly by random polynomials of degree below $k_0$ over a binary extension field, evaluating at distinct encodings of the padded tuples, then taking $L$ output bits. The degree of the field extension can be a power of two at least both the encoding width and $L$. Starting from $\mathbb F_2$, double repeatedly by $z^2+z+a$ with $a$ the first basis element of absolute trace one. Such an element exists because the finite-field trace is onto. The image of $z^2+z$ is exactly the trace-zero subspace by kernel size and trace, proving irreducibility at each step.

At full order let $W$ count hits and $\mu$ be its mean. Its binomial moments through $k_0$ equal those under fully independent hits and satisfy $\mathbb E\binom Wj\le\mu^j/j!$. For linear ambiguity the probability of zero hits is at most
$$
e^{-\mu}+(e\mu/k_0)^{k_0}
$$
by the two consecutive inclusion-exclusion bounds through $k_0$ and $k_0-1$, which bracket the independent probability as well. The probability of at least $4\lambda$ hits is at most $(e/4)^{4\lambda}$ by the moment of that order. Including the proper-record error $\lambda 2^{-t}$, the sum is below $2^{-r}$.

For $\lambda=1$ the independent probability of exactly one hit is at least $\mu/e$. Indeed for $B$ trials of identical probability at most $1/B$ the factor after $\mu$ is at least $(1-1/B)^{B-1}\ge e^{-1}$, with the one-trial case immediate. The discrepancy under limited independence is at most $k_0\mu^{k_0}/k_0!$ by bracketing with the consecutive truncations of $\sum_{j\ge1}(-1)^{j-1}j\,\mathbb E\binom Wj$. These bounds follow by applying ordinary inclusion-exclusion to absence of all other hits conditional on a specified hit and summing over that choice. Thus the probability of exactly one accepting transcript on positives is at least $e^{-1}-2^{-r}$ after also excluding proper records. In both versions the probability of any acceptance on negatives is at most $2^{-r}$. For a positive orbit test one can require the source-to-target orbit certificate at the same time as the tuple certificates using a single source order record. This makes false acceptance impossible for every public string.

These conclusions apply to polynomial batches by taking independent product actions and multiplying the reported orders. Their product still divides the true order and has one full record. Taking $r>N+1$ in the linear-ambiguity version and fixing good coins simultaneously on inputs of length $N$ gives polynomial advice by the union bound.

## 8. A larger class allowing a noncentral abelian normal subgroup

The center in (1) can be replaced by a characteristic abelian normal subgroup that need not be central. For the fixed integer bound $b=b(N)$ let $E$ be the subgroup of $Q$ generated by elements whose orders have only prime factors exceeding $b$. Assume

$$
E\text{ is abelian},\qquad
D_0=Z(C_Q(E)),\qquad [Q:D_0]\le b .
\tag{6}
$$

Then items 1–3 of Theorem 1 and the conclusions of Section 7 hold. This includes (1) since in that case all the indicated elements are central. Under (6), $E$ is characteristic, $E\le D_0$, and $D_0$ is abelian characteristic with order prime to $p$, by $O_p(Q)=1$. For example at the group level, a dihedral quotient of order twice an odd prime exceeding both $b$ and $p$ has (6) for $b\ge2$, even when its center has index larger than $b$.

**Proof.** Modify the record in Section 2 by taking $W$ to be the graded normalizer of $A$, tested by conjugating a linear basis. Now $T$ is normal in $W$. Use the same coset representatives, list and tests (3). The product-divisibility proof is unchanged. Replace the last two checks as follows.

Compute the subalgebra $A_0=k[E']$ where $E'$ is the subgroup of $D$ of elements whose orders have only prime factors exceeding $b$. This requires no generators. In $A=\prod E_i$ take the least common multiple of the field-unit orders and strip its prime powers supported on primes up to $b$ by trial division. Requiring each component to be killed by the resulting exponent imposes exactly membership in $E'$, in addition to the equations for $D$. Determine which geometric positions agree on $E'$ by the character tests of Section 1.2. The algebra $A_0$ is given over $k$ by the linear equations of equality on these classes. Indeed its scalar extension consists of all functions constant on the classes, by the same separating-functions argument. To implement the linear equations compare each pair in a field of lcm degree, expanding in a $k$-basis. Each such equality implies all its simultaneous Frobenius twists, which also belong to the equivalence relation. After extension these are precisely the corresponding geometric equalities.

Require each listed representative to normalize $A_0$. Let $F_0\trianglelefteq F$ be the kernel of its action there. This is well defined since $T$ commutes with $A_0$. Impose the following conditions.

1. $O_p(F_0)=1$, tested by normal closures within $F_0$.
2. Representatives of $F_0$ centralize $A$.
3. Each representative of a nonidentity coset in $F_0$ fails to commute as a matrix with some representative of $F_0$.

At equality in (4) we still have $P=H\cap U$, $H\le B$, $D=Q_0\cap T$ and $F=Q_0/D$. The group $D$ is normal and abelian of order prime to $p$. Because $|F|\le b$, every element of $Q_0$ of order supported on primes above $b$ lies in $D$. Thus $E'$ is precisely the characteristic group defined by these elements in $Q_0$. A normal $p$-subgroup of $Q_0$ centralizes $D$, since its commutators with $D$ belong to their trivial intersection. Its image is therefore a normal $p$-subgroup of $F_0$, hence trivial. This proves $P=O_p(H)$ as before. Now $E'=E$, and $F_0=C_Q(E)/D$. Conditions 2 and 3 identify $D$ with $Z(C_Q(E))$, since in that subgroup the field multipliers commute with the representatives. Thus $A=k[D_0]$ and all remaining choices are forced as in Section 2.

Conversely take $P=O_p(H)$, $A=k[D_0]$. The graded $Q$ normalizes $A$ by characteristicity. Also $Q\cap T=D_0$ because every element of this intersection centralizes $E$ and commutes with all of $C_Q(E)$, the latter centralizing the span of $D_0$. The first modified check holds since a normal $p$-subgroup of $F_0$ lifts to a subgroup with a unique Sylow $p$-subgroup by centrality of $D_0$ in $C_Q(E)$. In particular the lift of $O_p(F_0)$ is normal in $Q$ because $F_0$ is normal in $F$. Its unique Sylow subgroup is normal in $Q$, forcing triviality. The remaining checks hold by the center formula. The double-coset and lifting arguments use only the preimage of $D_0$, so apply unchanged. In (5), normalization of $T$ by $Q$ suffices for invariance of the list. At a fixed $L$ the projected ratio is still $a_1^{-1}a_2$ regardless of centrality. This finishes the proof. $\square$

## 9. Exact residue witnesses for the order record

Here is a counting consequence independent of the hash analysis. Given any of the preceding total records, including a polynomial batch, let $w_*$ be its unique maximum. Let $f(x,w)$ be a polynomial-time computable integer of polynomial bit length, possibly signed, and let $m\ge2$ be supplied in binary. There is a uniform polynomial-time ordinary witness predicate with count congruent to $f(x,w_*)$ modulo $m$ on the domain.

Indeed replace $d_i$ in Section 7 by the sum of $f(x,w)$ over valid strings of score $i$. The same cancellation gives the integer exactly. To realize the residue by ordinary strings, choose a row and one valid witness in it and give it $f(x,w)\bmod m$ copies. Independently at each higher level take either the unique empty option or one valid witness with $m-1$ copy choices. All copy indices use canonical binary ranges and each unused field is zero-padded. The count realizes the product of $1-c_j$ modulo $m$ as required. For example, at the winning pair record one may use either the number of transporters or the number of orbit members $|G|/|G_X|$ and test any specified bit of either integer. These are consequences of the polynomial score range. They neither require that $m$ be prime nor turn the residue representation into an exact unsigned orbit count.

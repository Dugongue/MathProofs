# Arbitrary matrix orders in integral matrix pencils

## 1. Decision equivalences

Consider the following principality decision problem. The input gives a rational algebra in the explicit form
$$
             A=\prod_{i=1}^b M_{n_i}(K_i)
$$
with number fields $K_i$ given by defining polynomials, a unital order $E$ by an integral basis in $A$, and a full fractional right $E$-ideal $I$ by a lattice basis. Decide whether $I=hE$ for $h\in A^\times$. Write $\mathcal P$ for this problem. There are no assumptions of projectivity, maximality, a splitting of $E$ along the factors, or good reduction at any prime. The dimensions and field degrees are variable. The problem concerns decision only.

**Theorem 1.** The following problems are polynomial-time equivalent to $\mathcal P$ under deterministic truth-table reductions.

1. Similarity of two integral matrices under integral unimodular conjugation.
2. Isomorphism of rectangular integral matrix pencils with fixed variables.
3. Isomorphism of integral $2\times r\times s$ tensors under the three unimodular groups, promised that the pencil has at least three geometric rank drops.

For 1 and 2 the reductions in both directions are many-one. For 3 one direction uses polynomially many nonadaptive questions and accepts if any answer is yes. The reverse direction is many-one, even on regular square pencils whose first slice is the identity and with three distinguished rational rank drops. One can instead require identically singular square pencils. The hard instances of 1 can be chosen rationally similar, with a single common Jordan length on the unmarked part.

**Theorem 2.** In the variant of $\mathcal P$ with all $K_i=\mathbb Q$, the equivalent similarity problem can be restricted to **nilpotent integral matrices**, with no restriction on the number of rational matrix factors. Equivalence also holds with fixed-variable pencils having only singular Kronecker blocks. Both equivalences are deterministic polynomial-time many-one. For a single factor one Jordan length, or one singular Kronecker type, suffices.

Section 9 gives a further unconditional consequence. The rational-factor problems of Theorem 2 lie in $\mathrm{NP}\cap\mathrm{coNP}$, as does moving-variable pencil isomorphism with at least three rank drops, all rational.

The forward direction extends the comparison with commutative ideal decision in [Integral matrix pencils and one commutative ideal per substitution](../IntegralSubrankAndTensorIsomorphism/Orders.md). A related general framework for lattice isomorphism and principality is [Bley, Hofmann and Johnston](https://arxiv.org/abs/2202.03526). The main issue addressed here is the **reverse** direction. A single operator has relatively few possible rational centralizers. The construction arranges that after passing to the relevant integral lattices and discarding the nilpotent radical, the full prescribed order and its right ideal are recovered. In particular extending the earlier commutative reduction to all pencils would give a reduction for every order in the displayed matrix algebras.

## 2. Recording the columns of an arbitrary order

Take an instance $(A,E,I)$, and set
$$
         V_i=K_i^{n_i},\qquad V=\bigoplus_i V_i,\qquad
         m=\max_i n_i .
$$
The algebra $A$ acts on the left on $V$. For a lattice $H=E$ or $I$ let $L_{H,i}$ be the sum of the images of $H$ under **all** column projections in factor $i$ and put $L_H=\bigoplus_i L_{H,i}$. Each image is a full lattice.

This choice has two useful properties. If $hE=I$ then $h L_E=L_I$. Also the following column encoding $\mathcal C_H$ is contained in $L_H^m$. On the active positions $(i,j)$, $1\le j\le n_i$, prescribe the $j$-th columns of the $i$-th matrices of **one common** element of $H$. On all other positions allow independent members of $L_{H,i}$. This is a full lattice of $V^m$. In particular
$$
 \operatorname{diag}(h,\ldots,h)\mathcal C_E=\mathcal C_I
 \quad\Longleftrightarrow\quad hE=I
 \qquad(h\in A^\times).
$$
Here the forward implication just projects to the active columns, while the reverse uses the equality on $L_E,L_I$. The same argument with inclusions gives $\operatorname{diag}(h,\ldots,h)\mathcal C_E\subseteq\mathcal C_I$ exactly for $h\in I$, including nonunits.

Choose a positive integer $D$ killing both $L_H^m/\mathcal C_H$, for example the product of their indices. Then $D L_H^m\subseteq\mathcal C_H$. No factorization is needed.

## 3. Suppressing the off-diagonal terms of the centralizer

Put $r=2m$ and let
$$
                     W=\bigoplus_i V_i[t]/t^r .
$$
Choose integral primitive elements $\theta_i\in K_i$ with pairwise disjoint sets of conjugates. One may first scale each defining root to an algebraic integer and then translate by small integers. For a fixed earlier root set only the product of the two degrees many integers can create a common conjugate, and a polynomial gcd test finds a good shift. In a single rational factor take $\theta_1=0$.

On the $i$-th component let $T$ be multiplication by $\theta_i+t$. Its rational centralizer consists precisely of
$$
              H(t)=h_0+h_1t+\cdots+h_{r-1}t^{r-1},
              \qquad h_j\in A .
$$
Indeed if $f_i$ is the minimal polynomial of $\theta_i$, the annihilator of $\theta_i+t$ is $f_i^r$ by separability. The generated algebra on that component has dimension $r[K_i : \mathbb Q]$ and equals $K_i[t]/t^r$. The different annihilators are coprime. Thus commuting with $T$ is linearity over the product of these truncated polynomial algebras, giving the claim. Such a map is invertible if and only if $h_0$ is invertible.

In coefficient order $0,\ldots,2m-1$ take the lattice
$$
       \Lambda_H=
       D^{-1}L_H\ \oplus\ L_H^{m-1}\ \oplus\ \mathcal C_H
       \qquad (H=E,I).                                    \tag{1}
$$
The first summand is the only enlarged coefficient. The middle $m-1$ summands test the nonconstant coefficients of any proposed comparison. The last $m$ carry the entire original ideal.

**Lemma.** The set of possible constant coefficients of rational centralizer maps sending $\Lambda_E$ into $\Lambda_I$ is exactly $I$. For equality of lattices under invertible maps the possible constant coefficients are exactly the generators $h_0 E=I$.

**Proof.** Apply a proposed map to an element supported only in degree zero. At degrees $1,\ldots,m-1$ one reads
$$
                   h_j L_E\subseteq D L_I .
$$
Now take an element supported in the final $m$ positions. The contribution of all strictly positive powers of $t$ belongs to $D L_I^m\subseteq\mathcal C_I$, because all input coefficients belong to $L_E$. Subtracting gives the constant action $\operatorname{diag}(h_0,\ldots,h_0)\mathcal C_E\subseteq\mathcal C_I$. Projection to the active columns proves $h_0\in I$. Conversely every $h_0\in I$ maps $E$ into $I$ by left multiplication, and hence maps $L_E$ into $L_I$ and $\mathcal C_E$ into $\mathcal C_I$. The constant map works.

For equality apply the same argument to the inverse with the lattices interchanged. Its constant coefficient is $h_0^{-1}$, giving $h_0^{-1}I\subseteq E$, so equality follows. Conversely a generator works as a constant map in both directions. $\square$

Take integral lattice bases in (1) and multiply $T$ by one nonzero integer clearing the denominators of its two matrices in these bases. Denote the resulting integral matrices by $T_E,T_I$. Scaling by the same integer preserves the rational centralizer and the comparison problem. Thus $T_E,T_I$ are integrally similar exactly when $I$ is principal. They are automatically rationally similar, and are nilpotent when $A=M_m(\mathbb Q)$ with the choice $\theta_1=0$. All rational field coordinates, lattice indices and common denominators are of polynomial bit length by minors and Hermite reduction. In particular (1) uses only $2m\dim_{\mathbb Q}V$ dimensions.

Taking $I=E$ in the lemma identifies the image of the integral endomorphism ring under constant coefficient with **exactly** $E$. Its kernel is the intersection with the rational radical, the positive-degree terms. More generally the same projection on the comparison lattice recovers $I$ itself. Thus the construction realizes the given embedded order and right ideal even before testing principality.

## 4. Allowing changes of the two variables

The pencil $(1,T_H)$ with identity first slice already converts similarity to fixed-variable pencil comparison. To prevent additional substitutions pick three distinct integer eigenvalues outside the common spectrum and append scalar blocks of pairwise distinct sizes larger than the original dimension, the same on both sides. The resulting determinant has exactly three roots of these distinguished multiplicities. A unimodular substitution must preserve the multiplicities, hence must fix these three projective points individually. It is scalar and therefore $\pm1$ times the identity. The sign can be absorbed in one other map. The first slice now forces ordinary integral similarity.

Similarity of the marked matrices restricts to similarity of the original ones, since their rational primary subspaces at all unmarked eigenvalues sum to exactly the original rational summand and its lattice intersection is the original lattice. The converse extends by identity on the added blocks. The marks may have consecutive sizes and polynomially bounded eigenvalues. A final zero row and column in both slices, if desired, makes the determinant identically zero and preserves the rank drops. Quotienting by the common kernel and restricting the codomain to the saturation of the sum of the images undo this operation integrally and are intrinsic.

For a single factor $M_m(\mathbb Q)$ there is a shorter fixed-variable singular construction. Use the two embeddings of $V^{m-1}$ into $V^m$, omitting respectively the last and the first coordinate, where $V=\mathbb Q^m$. Take $L_H^{m-1}$ on the source space and $\mathcal C_H$ on the target. Multiply the two shifts by $D$ so that they are integral on these lattices. The rational intertwining pairs are simultaneous diagonal repetitions of one matrix on $V$. Indeed the two shift equations equate entries on successive block diagonals of the target map and force both outside edges off the diagonal to vanish. Equivalently these are copies of one singular Kronecker block. For $m=1$ the source vanishes and the assertion about target maps is immediate. The lattice comparison is therefore exactly $hE=I$, by §2.

## 5. Encoding products by nilpotent operators alone

Now suppose every $K_i=\mathbb Q$. We may have many factors of the same size and arbitrary arithmetic relations among them in the order. Separate them by different lengths instead of different eigenvalues. For $1\le i\le b$ put
$$
     a_i=im,\qquad r_i=2im,\qquad W_i=V_i[t]/t^{r_i}.
$$
Use the single nilpotent operator multiplication by $t$ on $\bigoplus_i W_i$. Reserve the positions of degrees $a_i,\ldots,a_i+m-1$ in $W_i$. On these reserved positions **jointly over all factors** impose the lattice $\mathcal C_H$ from §2. At degree zero of each $W_i$ use $D^{-1}L_{H,i}$ and everywhere else outside the reserved positions use $L_{H,i}$. As before multiply the common operator by an integer to make it integral on both lattices.

A homomorphism commuting with the rational operator has diagonal blocks $h_{i,0}+h_{i,1}t+\cdots$ on $W_i$. Its block from $W_i$ to $W_j$ sends a coefficient at degree $a$ into degrees at least
$$
                    a+\max(0,r_j-r_i)
$$
by the annihilator of the source generators. For $j<i$ we have $a_i\ge a_j+m$. For $j>i$ we have $a_i+r_j-r_i\ge a_j+m$. Consequently every off-diagonal block sends a vector on the reserved positions strictly beyond the reserved positions in the receiving component, possibly to zero.

Apply a proposed comparison first to degree zero in each single component, projecting back to degrees $1,\ldots,m-1$ in that same component. This gives exactly the divisibilities of §3. Next apply it to the common reserved lattice and project onto the reserved positions. Only diagonal blocks survive, and contributions from their positive powers belong to $D L_I^m$. Thus $h_0=(h_{i,0})_i$ satisfies $h_0E\subseteq I$.

The diagonal constant-coefficient projection is multiplicative since any return through a different length gains at least one power of $t$. For an isomorphism its inverse therefore supplies $h_0^{-1} I\subseteq E$. Conversely $h_0E=I$ gives a comparison by independent constant actions on the components. The dimensions are still polynomial because each length is at most $2bm$. This proves the reduction to nilpotent similarity, including orders with nontrivial gluing across all factors.

### A purely singular variant

There is a second way to separate the factors. For each $i$ put $l_i=(b+i+1)m$ and use the two shifts
$$
 V_i[t]_{<l_i-1}\longrightarrow V_i[t]_{<l_i},
 \qquad f\longmapsto f,\quad f\longmapsto t f.
$$
These pencils have only singular Kronecker types. Use the product of the ordinary coefficient lattices $L_{H,i}$ on the domain. In the codomain reserve the $m$ positions starting at degree $(b-i)m$ on component $i$. Impose $\mathcal C_H$ on all reserved positions jointly and the ordinary $L_{H,i}$ elsewhere. Scale the two shifts by $D$.

An intertwiner from block $i$ to block $j$ is multiplication by a rectangular matrix polynomial of degree at most $l_j-l_i$, with zero as the only choice for a negative bound. Indeed the first shift identifies the first $l_i-1$ coefficient columns of the codomain map with the domain map. The second shift forces each successive column to be $t$ times its predecessor, with no truncation since the predecessor lies in the shorter domain on the target side. The last column gives the degree bound. Therefore the maps are block triangular, the diagonal maps are constant, and a block with $j>i$ sends every reserved coefficient beyond the receiving reserved positions because the receiving interval starts at least $m$ positions earlier. Projecting a comparison and its inverse to these positions again gives $h_0 E=I$. The converse is the same constant comparison. This proves the second hardness direction in Theorem 2.

## 6. From a pencil comparison to one explicit order

For completeness we show why the decision oracle can take explicit products of matrix algebras as inputs even for variable sizes. The following construction avoids an algorithm for splitting a general rational simple algebra.

Fix the variables of the two pencils $X,Y$, incorporating any proposed substitution in $Y$. Compute the rational Kronecker types that could occur. A singular type has one of the two shift orientations and a length at most one more than the sum of the dimensions. A regular type has a power $f^j$ as elementary divisor. All possible underlying homogeneous factors $f$ divide a single nonzero maximal normal-rank minor of the pencil in which they occur. Indeed a regular root drops the rank, while the singular summands have constant rank. Find a maximal-rank rational specialization among a linear number of directions by the degree bound, select a nonzero minor there and factor the homogeneous minor. Include the point at infinity if appropriate. The zero pencil has only length-zero singular types, using the convention of length zero on the smaller side. All possible exponents $j$ are polynomially bounded by dimension. Enumerating this superset for the two pencils uses only polynomially many types.

Each potential rational indecomposable $U$ has a small standard model. For a finite regular factor use the identity and the companion matrix of $f^j$, in the chosen affine convention. At infinity interchange the slices of the nilpotent model. For the singular types use the shifts or their transposes. The endomorphism algebra of $U$ modulo its radical is $K_U=\mathbb Q[T]/f$ for a regular type and $\mathbb Q$ for a singular type. For the regular case this follows from cyclicity and reduction modulo $f$, and the shifts give the scalar description in the singular case.

For $Z=X,Y$ form the rational vector space
$$
 V_U(Z)=\operatorname{Hom}(U,Z)/
 \{a : ba=0\bmod\operatorname{rad}\operatorname{End}(U)
                \text{ for all } b\in\operatorname{Hom}(Z,U)\}.
$$
The operations are fixed-variable intertwining. This is a vector space over $K_U$ by precomposition. In a rational Kronecker decomposition it consists of exactly one field coordinate per copy of $U$. Indeed a composition through a different indecomposable gives a nonunit of the local ring $\operatorname{End}(U)$, since a unit would split off $U$. Projection onto each matching copy detects its individual residue. All of this is computable by rational linear algebra, testing against a basis of the reverse Hom space. A field basis is selected by independence of the spans of the field multiples.

Any intertwiner from $X$ to $Y$ induces field-linear maps between the displayed spaces. As the intertwiner varies rationally these maps fill the entire product of rectangular matrix spaces by using the matching copies separately. On endomorphisms of $X\oplus Y$ the kernel is nilpotent. In a sufficiently long path of component maps in the kernel some type is visited many times. Between consecutive visits the composites lie in its local radical, by reduction on a matching copy or the splitting argument for different intervening types. Once the number of returns reaches the nilpotence index for that type, the path vanishes. There is a uniform bound since there are finitely many types. Thus an inverse pair in the integral images of the two Hom lattices lifts to an actual integral comparison. Indeed both composites of arbitrary lifts are identities plus integral nilpotents and hence invertible by finite geometric series.

Reject unequal multiplicities. For equal multiplicities identify the paired field spaces by the computed bases, omitting zero dimensions. The four integral images of the two endomorphism rings and the two Hom lattices are now full lattices in
$$
                     A=\prod_U M_{\dim_{K_U} V_U(X)}(K_U).
$$
Denote them by $E,F,I,J$ respectively, with $I$ mapping source to target. These are images of the **integral** homomorphisms, obtained by integer kernels followed by the rational linear projections and lattice image operations. One must retain their indices. All matrices here have polynomial bit length by linear algebra, minors, polynomial factorization and integer normal forms.

A necessary test is $IJ=F$ as additive spans. If it holds, it suffices to ask whether the right $E$-ideal $I$ is principal. An inverse pair $h\in I,h^{-1}\in J$ implies $I=hE$ since $JI\subseteq E$. Conversely if $I=hE$ then $F=IJ=hJ$ since $EJ=J$. Hence $h^{-1}\in J$ as required. A zero object is tested directly. Preliminary yes or no outcomes can be encoded by fixed principality instances. For example the unit ideal of $\mathbb Z$ works for yes, and the full ideal $2\mathbb Z\times 2\mathbb Z$ of the order of pairs in $\mathbb Z^2$ congruent modulo two works for no, since its multiplier order is larger.

For nilpotent matrices or pencils with only singular blocks all fields here are rational. Matrix similarity is the comparison of $(1,T)$ and $(1,T')$ with fixed variables. This proves the remaining many-one directions, including those of Theorem 2.

## 7. The finite list of substitutions

If the geometric rank-drop set has at least three points, compute that set by testing each root of the selected minor of §6 for an actual rank drop. For the moving-variable problem the two sets must have equal size. Fix three distinct source roots and try every ordered triple of distinct target roots. The projective substitution matching the triples is unique. Rationality is tested in a tower obtained by adjoining at most six roots. The tower degree is polynomial by the constant height, and the required operations use [polynomial-time factorization over number fields](https://doi.org/10.1137/0214015). One can branch on irreducible factors at each adjunction, taking one representative per factor because rational maps persist under conjugation fixing the previous choices. Normalize a nonzero projective entry to one and test all ratios for rationality.

Clear denominators and divide by content for every rational substitution found. The only possible unimodular representatives are the two signs of this primitive matrix when its determinant is a unit. Apply §6 for each candidate. All questions are obtained before any answers, and any successful comparison suffices. This completes Theorem 1.

## 8. Consequences and boundary

The [compact certificates for integral pencils](../TensorDegenerationDistanceAndIsomorphism/Pencils.md) now imply NP membership for $\mathcal P$ by the marked construction. This transfer uses only the decision equivalence, without requiring that an oracle produce long matrices. In the other direction [Bley, Hofmann and Johnston, Theorem 8.4](https://arxiv.org/pdf/2202.03526#page=22) provides an arithmetic algorithm for the general principality problem, involving additional arithmetic tasks such as unit generation. The constructions above do not eliminate these tasks in favor of commutative ideal decision alone.

More precisely, reducing the moving comparison of Theorem 1 to commutative ideal principality by polynomial-time truth-table reductions is equivalent to doing so for $\mathcal P$. The same statement with only rational matrix factors holds for nilpotent similarity. These equivalences separate the general order issue from the additional difficulty of infinitely many first-mode substitutions.

## 9. Unconditional short certificates on both sides over rational matrix factors

**Theorem 3.** The problem $\mathcal P$ with all fields rational is in $\mathrm{NP}\cap\mathrm{coNP}$. This also holds for integral nilpotent similarity, fixed-variable purely singular pencils, and the moving-variable comparisons of Theorem 1 when all geometric rank drops are rational. No hypothesis on the number of factors or block multiplicities is needed.

We include a certificate argument so that randomized arithmetic subroutines need not be treated as deterministic verifiers. Conjugate the matrix model independently on each factor using the lattice generated by the columns of $E$ on that factor. It is stable under $E$, so now $E\subseteq R=\prod_i M_{n_i}(\mathbb Z)$. The right $R$-ideal $IR$ has form $bR$, by taking in each factor a basis of the full lattice generated by the columns of $I$. Indeed right multiplication by matrix units places any column in any position independently. Replace $I$ by $b^{-1}I$. Then $IR=R$ and $I\subseteq R$. For $N=[R:E]$ we have
$$
                NR\subseteq E,\qquad NR=I(NR)\subseteq I .
$$
The case $N=1$ is immediate. All generators $h$ of $I$ over $E$ satisfy $hR=R$, so are unimodular in every factor.

Give the factorization of $N$, verified by primality tests. For each $p^a\parallel N$ put $R_p=R/p^aR$ and let $S,M$ be the images of $E,I$ there. Their additive bases, orders and all submodule tests use integer lattice arithmetic. First determine whether $M=u S$ for any $u\in R_p^\times$. This requires $|M|=|S|$. With that equality it suffices that $M$ be cyclic over $S$, since a generator satisfies $uR_p=M R_p=R_p$ and hence is a unit.

Supply a nilpotent two-sided ideal $J$ of $S$ and a ring isomorphism
$$
                      S/J\simeq\prod_j M_{d_j}(k_j)
$$
with explicitly presented finite extensions $k_j$ of $\mathbb F_p$. Verify ideal closure, nilpotence by successive powers, and the isomorphism by additive maps inverse to each other preserving products. Irreducibility over the prime field is checked by Frobenius powering and polynomial gcd tests. Such data exist by taking the Jacobson radical, which contains the nilpotent ideal $pS$, and applying the finite semisimple algebra structure theorem. A nilpotent ideal reaches zero within $1+\log_2|S|$ powers by strict descent. For each factor use its first diagonal matrix unit $e_j$. The multiplicity of the simple right module in $M/MJ$ is $\dim_{k_j}(M/MJ)e_j$, computable from the additive order. Cyclicity is exactly the condition that this be at most $d_j$ for each $j$, by comparison with the regular module over $S/J$ and lifting across the nilpotent ideal. Indeed for a lift $u$ of a generator the quotient $M/uS$ equals its product with $J$, hence vanishes. These checks certify failure as well as success. On success give and verify one actual $u$.

All local choices are now $u S^\times$. To compute their possible determinant tuples use lifts of generators of the general linear groups in the displayed quotient, together with $1+x$ for additive generators $x$ of each $J^l$, $l\ge1$. These generate by the additive quotients of the filtration $1+J^l$. Lifts of units are units since $J$ is nilpotent. General linear groups over the finite fields are generated by elementary matrices with parameters in a prime-field basis and a diagonal primitive element. Supply each primitive element with the factorization of the group order $|k_j|-1$ and verify its order by powering.

Combine the determinant cosets over all prime powers. A global comparison exists exactly when their product in
$$
                  \prod_{p^a\parallel N}\prod_i
                    (\mathbb Z/p^a)^\times
$$
meets the subgroup of independent signs on the factors $i$, with each sign constant across primes. In fact the reduction of $GL_n(\mathbb Z)$ consists of exactly the matrices of determinant congruent to one common sign. Remove the sign by a diagonal matrix and use elementary elimination over each local residue ring, combining elementary coefficients by CRT and lifting to integer elementary matrices. For size one the sign is the whole criterion. A lift gives equality of the original lattices since each contains $NR$ and the lift preserves $NR$.

Finally this coset intersection is decided by integer linear congruences. Supply primitive roots and their order verifications in odd prime-power unit groups, using the usual generators $-1,5$ at $2^a$ for $a\ge3$ and the evident smaller lists at $2,4$. Supply logarithm coordinates of all the determinant data and signs, checked by powering. Ordinary Smith reduction now gives the answer, positive or negative. All group data have polynomial bit length, and every accepted transcript forces the correct answer. This proves the two certificate bounds for $\mathcal P$. The reductions above preserve them, since even for a polynomial list of nonadaptive questions one can give a correct transcript for every answer. $\square$

# Recovering hidden tensor automorphisms by relative subgroup counts

## 1. Results and scope

Let $k=\mathbb F_q$ have characteristic $p$. Use the explicit finite-field model of *Exact signed counting for tensor isomorphism*. The input contains the binary characteristic, dense field presentation, based spaces, explicit slot lists and dense tables. Allow any simultaneous determinant product constraints in that theorem, including ordinary and special-linear comparison. Write $G$ for the product of general linear groups, $H$ for the homogeneous automorphism group of the source, $X$ for the comparison set, and
$$
 h=|H|,\qquad C=H\cap Z(G),\qquad \overline H=H/C.
$$
Discard zero-dimensional vertices with the conventions of the tensor theorem. In particular $C$ consists of the admissible block scalars and has order prime to $p$.

We use $\mathrm{SPP}$ for zero-one integer gaps. A gap is a sum over polynomial-length witnesses of polynomial-time signs in $\{-1,0,1\}$. The class of integer gaps is $\mathrm{GapP}$. The corresponding definition of $\mathrm{WPP}$ allows a positive polynomial-time computable factor on yes instances and $\mathrm{LWPP}$ requires this factor to depend only on input length. See [Gap-definable counting classes](https://www.cse.sc.edu/~fenner/papers/gaps.pdf).

**Theorem A.** The following tests belong to $\mathrm{SPP}$ with no promise on $H$.

1. Is a given explicit list of projective matrices exactly $\overline H$?
2. Is $\overline H$ a $p$-group? More precisely, for a supplied defining-characteristic $p$-subgroup $U\le H$, is $H=UC$?
3. Is $|\overline H|\le b$, for any unary bound $b$?

On either the small projective order or projective $p$-group slice, the order of $H$, the number of comparisons and a description of the whole comparison coset are in $\mathrm{FP}^{\mathrm{SPP}}$, with a distinguished failure output off the slice. In the first case one recovers the entire sorted projective list of automorphisms and of comparisons. In the second one recovers generators of $U$ and one projective comparison when $X$ is nonempty. Scalar completions are specified by simultaneous scalar equations. With trivial $C$ one obtains an actual comparison.

This addresses a linear version of the [FIND-GROUP problem of Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). The permutation theorem there charges the permutation degree. These tests reject oversized or inappropriate hidden groups via exact gaps.

**Matrix membership version.** Over fields of polynomially bounded characteristic Theorem A holds also for an arbitrary polynomial-time subgroup membership test in a product of general linear groups, and an arbitrary comparison predicate defining either the empty set or a translate $gH$ of that subgroup. It holds with $C=1$ by choice, or with the full block scalar kernel, including when that kernel is given only by membership. For polynomially bounded characteristic one can recover an actual comparison and generators of the entire scalar kernel on the two slices, even when that kernel is large. In arbitrary binary characteristic the section hypotheses of [the matrix theorem](matrix.md) give the decision, order and projective outputs above. For an arbitrary membership predicate the scalar completions are described by that predicate with the projective representative fixed. The additional construction of a lift through a nontrivial scalar kernel uses generating lists for the relevant field unit groups, available here under the polynomial characteristic bound or with the supplementary input described there. In particular without a promise of small order, triviality and equality to a given defining-characteristic subgroup are exact bit tests in these models.

**Theorem B.** Without any size or structure condition, every polynomial-time predicate of the full binary values $h,|X|$ and the input belongs to $\mathrm{WPP}$. The bound continues to hold for deterministic polynomial-time adaptive access to such values when the possible characteristics of all queries lie in a polynomial-time supplied polynomial-size list on the original input. In fixed characteristic, or for a length-dependent polynomial-time list, the latter bound is $\mathrm{LWPP}$. With even an input-dependent such list the full-value oracle is low for $\mathrm{PP}$ and $\mathrm C_{=}\mathrm P$ under this query restriction. The proof gives a common multiplier for arbitrary signed oracle computations.

Theorem B concerns the Turing closure question in [Gap-definable counting classes, Section 10](https://www.cse.sc.edu/~fenner/papers/gaps.pdf#page=29) for this particular oracle family. General $\mathrm{WPP}$ closure does not follow. A relativized obstruction is given in [Counting Class Separations, Chapter 7](https://docserv.uni-duesseldorf.de/servlets/DerivateServlet/Derivate-3172/1172.pdf#page=94). Full-value recovery as a zero-one gap for arbitrary $H$ remains open in this argument.

## 2. What the tensor counting theorem supplies

We use the following results of the accompanying articles. Write $n$ for the sum of the dimensions.

* *Exact signed counting for tensor isomorphism*, Sections 1–2 and 5, gives the comparison bit and, for each prime $a$ in the factorization of $|G|$, the signed count
$$
 A_{a,j}(H)=[j=\nu_a(h)]h/a^j.
$$
The expression is zero off the indicated valuation. The factorization is uniquely verified. A harmless extra prime 2 can always be included.
* *Sylow indices with unrestricted prime divisors*, sections on canonical codes and simultaneous normalizers, supplies one code for each $a$-subgroup in defining characteristic or for a polynomially bounded prime $a$. It supplies containment, normalizing and canonical right coset tests from generators. These constructions depend only on the ambient matrices, using the hidden-group test on generators. For bounded $a$ outside the characteristic the same proof applies if $a>n$ since the rotation and cyclic digit constructions have polynomial cost in $a$ and $n$.
* The field section tests count solutions on a translate of the units of a prescribed commutative reduced algebra and test equality of two scalar characters on the solution subgroup or its primary part. For $a>n$, $a\ne p$, all $a$-subgroups are abelian. The large-prime codes are the algebras $k[T]$ of subgroups satisfying $T=(H\cap k[T]^\times)_a$, with subscript denoting the primary subgroup. The tests verify this property, compare inclusions and test normalization by conjugating the algebra.

All stated scalar tests include the determinant restrictions. Their auxiliary uniquely checked transcripts have multiplicity one. Sums, differences, polynomial products and sums over polynomial-length strings preserve gaps. An exact bit test can be used adaptively inside another signed witness computation by guessing the answer transcript and multiplying by the bit or its complement at each step. Only the correct transcript contributes. All uses below have a fixed number of nested constructions.

Represent a projective element by normalizing each nonempty matrix block at its first nonzero entry. Membership in $\overline H$ is tested by existence of a scalar completion, using the block scalar algebra in the field section test. The order $|C|$ is obtained by the same test on the identity. Conjugation on
$$
 W=\bigoplus_i \operatorname{End}_k(V_i)
$$
gives a faithful representation of the projective ambient product. For a proposed operator $D$ require preservation of each summand and solve $g_i M=D(M)g_i$ on a matrix basis of that summand. A valid solution has a one-dimensional intertwining space since the commutant of the full matrix algebra is scalar. Require that dimension and an invertible normalized generator, checking the original equations. This gives the needed membership predicate for $\overline H$ on $W$. No splitting of the central extension is assumed.

## 3. A relative cancellation identity

In a finite group $D$, let $P$ be an $a$-subgroup, and let $\mathcal F$ range over strict flags
$$
 P=P_0<P_1<\cdots<P_b
$$
of $a$-subgroups, each normal in the last. Include the singleton. Put $J_{\mathcal F}=\bigcap_i N_D(P_i)$. For $R\le N_D(P)$ one has
$$
 \sum_{\mathcal F/R}(-1)^b[J_{\mathcal F}:R\cap J_{\mathcal F}]
 =
 [P\text{ Sylow in } D]\,[N_D(P):R].
 \tag{1}
$$
Indeed the orbit of a flag under $R$ has size $[R:R\cap J_{\mathcal F}]$, so the left side is the sum over individual flags weighted by $|J_{\mathcal F}|/|R|$. Under $N_D(P)$ all orbits then have the same absolute weight. The [normal chain matching, Proposition 3.1](https://arxiv.org/pdf/2303.07882#page=4) appends a Sylow subgroup of the last joint normalizer if the last term is not Sylow there, and deletes the last term in the reverse case when $b>0$. Deletion is inverse on orbits since any larger $a$-group in the prefix normalizer would strictly enlarge the normalizer of the deleted subgroup there. The singleton survives exactly when $P$ is Sylow in $D$.

If all $a$-subgroups are abelian, one may keep only a conjugation-stable family containing $P$ and every Sylow subgroup. A Sylow subgroup of $D$ containing the final term centralizes the entire flag, so the appended group is always Sylow in $D$.

We need a second variant when $P=1$ but the $a$-subgroups may be nonabelian. Suppose $D$ is a matrix group of characteristic different from $a$. Keep only nontrivial terms $T$ that are **abelian and closed**, meaning
$$
 T=(D\cap k[T]^\times)_a .
 \tag{2}
$$
Then (1) remains true. First use all chains of nontrivial $a$-subgroups following $1$, without normality. The alternating number of $D$-orbits including the empty continuation is $[a\nmid |D|]$ by the [orbit complex theorem](https://ems.press/content/serial-article-files/42802). The actions preserve the order of each chain, so ordinary Euler characteristics of quotients count the chain orbits.

Delete nonabelian subgroups in order of decreasing size, one conjugacy class at a time. When deleting $T$, the entire lower interval of nontrivial proper subgroups remains. This interval contracts equivariantly under $N_D(T)$ using
$$
 S\ \le\ S\Phi(T)\ \ge\ \Phi(T),
$$
where $\Phi(T)$ is the Frattini subgroup. It is nontrivial since $T$ is nonabelian, and $S\Phi(T)<T$ since $S$ lies in a maximal subgroup. In the orbit count one may fix $T$ and a continuation above it, then take lower chains modulo their common stabilizer. The alternating sum over these lower chains, including the empty one, vanishes by the same contraction. Thus each deletion preserves the sum. On the remaining abelian poset the right side of (2) defines an equivariant increasing idempotent closure operator. Indeed the span is unchanged by taking this closure, and inclusion of abelian groups gives inclusion of their span algebras and primary subgroups. Comparable maps induce homotopic maps of the order complexes equivariantly, so the orbit Euler characteristic is unchanged. All remaining flags now satisfy normality. Multiplying the resulting orbit count by $|D|/|R|$ gives (1).

For a small $a\ne p$, closed codes in this variant can be checked by an exact bit even for the projective representation above. Given the ordinary code for $T$, require abelianness and sum with alternating signs over all strict chains starting at $T$ inside the $a$-subgroups of $D\cap k[T]^\times$. The latter group is abelian, with a unique maximal $a$-subgroup. Appending or deleting the maximum cancels every term unless $T$ itself is the maximum. The ordinary codes and membership tests suffice. There is no need to solve multiplicative equations in an unknown projective image.

## 4. Canonical subspace tuples under a defining-characteristic group

Given a generated $p$-group $U$ in characteristic $p$ and an explicit linear action on a space $E$, one can canonically reduce an ordered tuple of subspaces of $E$ under $U$ and obtain generators for its stabilizer in $U$. The cost is polynomial in the explicit data, with the same transcript convention.

Use the intrinsic successive fixed spaces to put the action in lower unitriangular form on column vectors, with coordinates read from the top. Reverse the order of the successive fixed-space layers for this column convention. Use a deterministic adapted basis from the original fixed coordinates and the acting group alone. A $p$-group acting in its defining characteristic has a nonzero fixed space on any nonzero module, by the orbit count on vectors.

For each subspace write its unique basis matrix $B$ with increasing leading pivot rows and identity on the pivot rows. Lower unitriangular action preserves these positions. If $g$ acts, write $D$ for the restriction of $gB$ to the pivot rows. It is lower unitriangular and the new matrix is $gB D^{-1}$. Read the rows in increasing order. At a nonpivot row $i$ with $j$ pivots already encountered, only the leading $j$ columns matter. The leading $j$ by $j$ block of $D$ uses only earlier rows of $B$. Read these $j$ entries **from right to left**. The new entry is the old entry plus a function of earlier rows and of entries already read in this row. Pivot rows are forced. This gives a triangular rule at the level of individual coordinates. Process the subspaces consecutively.

For the stabilizer of the chosen prefix, displacement in the next coordinate is therefore an additive homomorphism to $k^+$. Its image is the prime-field span of generator displacements. Reduce the coordinate modulo this span by fixed echelon reduction, apply a corresponding product of powers of the generators, and continue with the kernel. To obtain the kernel select generators with independent image basis, correct every other generator by those lifts, and include the lifts' $p$-th powers and pairwise commutators. Take the normal closure of these elements under the prefix stabilizer. The resulting quotient has at most the image order by the elementary abelian presentation, proving exactness. Generate this closure by conjugating and sifting in the original $U$, inserting only elements that enlarge the subgroup. Each insertion at least doubles the order. This uses the defining-characteristic subgroup codes, even if the action on $E$ has a kernel. Every choice of lift leaves the same orbit for the next stabilizer. Thus the final tuple is canonical. Conjugating the final stabilizer back by the accumulated transport gives the original stabilizer if required.

## 5. Relative counts in tensor stabilizers

Let $K\le\overline H$ be the proposed projective group. For an explicit list check membership, uniqueness of normalized elements, identity, inverses and closure. For the second test use the image of the proposed $U$ on $W$, which has the same order as $U$. Check the canonical $p$-code and membership on generators. We show how to realize, as a gap for each ambient prime $a$, the integer
$$
 [P\text{ Sylow in }\overline H]\,[N_{\overline H}(P):N_K(P)]
 \qquad(P\in\operatorname{Syl}_a(K)).
 \tag{3}
$$
The product over $a$ equals $[K=\overline H]$. If any valuation is too small the product vanishes, and if none is too small the groups coincide and every index is one. This explains why normalizer indices of unexpected size on individual branches cause no problem.

**Bounded primes and the defining prime.** Use $D=\overline H$ on $W$. Include every prime up to the larger of $n$ and the length of an explicit list under test, among primes in the ambient factorization. For listed $K$ find $P$ by starting at the identity and repeatedly selecting the first element in the current normalizer whose coset has order $a$ modulo the current subgroup. Adjoin it and update the subgroup by list operations. The normalizer property and Cauchy's theorem ensure termination exactly at a Sylow subgroup. Apply (1) with $R=N_K(P)$. One representative of each flag orbit is selected by minimizing the canonical subgroup codes over the explicit $R$. Conjugated generators can be recoded by the canonical code theorem or by guessing the unique code and checking equal orders and containment. The joint normalizer $J$ has an element test on the faithful representation. A single guessed element of $J$ minimal under right multiplication by the listed $R\cap J$ gives the decoration of size $[J:R\cap J]$.

For $K$ the image of $U$ and $a=p$ set $P=R=K$. Here $K\le J$ for every flag, since it is the first term. The action on flags is trivial, and the usual defining-characteristic right coset test gives $[J:K]$.

For the image of $U$ and bounded $a\ne p$, set $P=1$, $R=K$. Use the closed abelian flags of Section 3 in the representation on $W$. A closed subgroup is determined by its span, and an element of $D$ normalizes it exactly when it stabilizes that span under conjugation. Therefore Section 4 applied to the tuple of span subspaces of $\operatorname{End}_k(W)$ selects exactly one flag per $K$-orbit and gives generators for $K\cap J$. Require the given tuple to equal its reduction. The subgroup codes for it are unique, and the closure tests contribute exactly one or zero. The usual defining-characteristic right coset test supplies $[J:K\cap J]$. The proof does not require simultaneous splitting over $k$ of the eigenvalues in these flags.

**All remaining primes.** Here $a>n$, $a\ne p$ and $a\nmid |K|$. Work in $H$ on the original spaces. Let $\widehat K$ be the inverse image of $K$ in $H$ and $P_0=C_a$. This central subgroup is closed in $H$ because its algebra consists of block scalars. Its algebra can be recognized without generators. In a guessed closed code $T$ require its algebra to consist of block scalars and its order to be $|C|_a$, the $a$-part of $|C|$. These conditions force $T=P_0$, which itself passes. Use the closed flags starting at $P_0$ in (1) with $R=\widehat K$. Every Sylow $a$-subgroup is closed, since it is abelian and its own algebra cannot enlarge it inside an $a$-group of $H$. The value is
$$
 [P_0\text{ Sylow in }H]\,[H: \widehat K]
 =[a\nmid|\overline H|]\,[\overline H:K],
$$
exactly (3). This passage avoids any claim that large-prime section tests automatically descend through a projective quotient.

The action of $\widehat K$ on flags factors through $K$ because $C$ is central. Use the listed action, or Section 4 for $U$, on the tuple of algebras on the original spaces. The flag stabilizer in $K$ is $K\cap (J/C)$. Membership in $J/C$ is tested by a scalar completion in $H$ and simultaneous normalization of the flag algebras. The latter property is independent of the scalar completion. Thus the decoration is a right coset of $K\cap(J/C)$ in $J/C$, realized on $W$ by the list or defining-characteristic rule. The index is precisely $[J: \widehat K\cap J]$. This finishes the proof of (3).

**Extraction.** Guess a uniquely padded sorted projective list of length at most $b$ and apply the equality test. Only the full list can contribute. Alternatively guess the canonical code of a $p$-subgroup $U\le H$ and apply $H=UC$. Such a subgroup exists if $\overline H$ is a $p$-group, since any Sylow $p$-subgroup of $H$ then maps onto $\overline H$. It is unique since $H=UC$ and $C$ is central of order prime to $p$. Hence both sums are bits on all inputs. Specifying any bit of the correct code before summing recovers it via $\mathrm{SPP}$. No promise that the group is of the desired form is used in the test.

The order is $|C||K|$ and the number of comparisons is either zero or that order by the comparison theorem. If nonempty the projective comparisons form one orbit for right multiplication by $K$ on $W$. Guess a member, check scalar completability with the actual targets, and require the canonical right coset representative by the list or $p$-group rule. The representative is unique. In the listed case multiply it by the list and sort. For any projective comparison the field section equations describe all lifts. If there is a unique lift, guessing that lift gives each of its output bits by an additional exact test. This proves Theorem A.

The same argument with $C=1$ and no passage to the projective representation works directly on a matrix subgroup whenever every ambient prime admits ordinary subgroup codes and right coset tests of the kind in Section 2. It suffices to have those codes for primes at which the proposed group has nontrivial Sylow subgroups, together with codes for closed abelian flags at the other nondefining primes. In the latter case $P=1$ and $J$ is tested by algebra normalization, so only the proposed group's right coset tests are used. In particular all the small-list and $p$-group assertions hold for the **ordinary** tensor group itself even when the scalar subgroup is nontrivial. In that use of closed codes, failure of closure at the initial group $1$ gives a zero test immediately, as detailed below.

**Proof of the matrix membership version.** The subgroup tests just used require only the three scalar section quantities of *Matrix cosets from tests on products of fields*, Theorem 2. For closed codes at the large primes the span of the primary subgroup of $H\cap A^\times$ is recovered by the maximal-subalgebra test in Section 1 of that article, using the orders of intersections at subalgebras. This also checks normalization by the algebra. For the projective quotient the block scalar algebra gives $|C|$ and membership in the projected $H$ and $X$. Everything else uses element tests and explicit matrix operations. Without taking a projective quotient one works directly on the original spaces and takes $P_0=1$ in the large-prime case. If this initial group is not closed, reject the candidate for equality in that case, since then $H$ contains a nontrivial central $a$-group and $a$ does not divide the proposed order. Otherwise the argument applies unchanged. For polynomially bounded characteristic the required scalar section quantities follow for arbitrary subgroup and coset predicates from Section 1 of the same article. Its abelian coordinate construction also gives a point of each nonempty scalar completion coset and generators of the scalar kernel by taking the images of the triangular rows. Thus in the listed case one may lift every listed element of the projective group and adjoin those kernel generators. In the other case adjoining the generators of $U$ suffices. In either case one may lift a projective comparison to an actual comparison. These stronger outputs also hold in the polynomially bounded characteristic tensor case. Its signed tests can be used here because the depth of composition is fixed. For a coset predicate supplied without $H$, on positive inputs one may even test $g\in H$ by nonemptiness of $X\cap Xg^{-1}$, which is either $X$ or empty. This uses the general membership theorem there at polynomially bounded characteristic. Return a separate empty-set output if $X$ is empty.

## 6. Full values, adaptive queries and powering

Let $\Pi$ consist of the prime factors of $|G|$ together with 2, $t=|\Pi|$. For a proposed positive divisor $d$ of $|G|$ form
$$
 D(d)=\prod_{a\in\Pi} A_{a,\nu_a(d)}(H)
     =[d=h]\,d^{t-1}.
 \tag{4}
$$
This uses one normalizer decoration per prime. The product of all the removed prime powers on a match is exactly $d$. For invalid $d$ return zero. One consequence is the simple rigidity test $D(1)=[h=1]$.

For any gap $f(I,d)$ in the input and the proposed answer, exponential summation gives
$$
  \sum_{d\mid |G|} D(d) f(I,d)=h^{t-1} f(I,h).
 \tag{5}
$$
This is a restricted weighted composition result of the kind suggested by the discussion of composition in [Counting Complexity, Section 3](https://lance.fortnow.com/papers/files/counting.pdf#page=6). It also works with a dependence on $|X|$, since the comparison bit selects $0$ or $d$ as that argument. For a bit length bound $L$ on $|G|$ one may instead multiply each summand by the explicit integer $|G|^L/d^{t-1}$, taking $L\ge t-1$. The resulting gap is $|G|^L f(I,h)$. All divisions in this formula are on the guessed divisor and known integers. The prime list and $t$ can be read from the uniquely verified factorization, while the resulting multiplier itself is computable in deterministic polynomial time without factoring.

More generally, fix an input $x$ to a polynomial-time signed oracle machine. Assume a polynomial-time list of primes $\mathcal P(x)$ covers all query characteristics, and take polynomial bounds $N$ on the sum of the prime-field dimensions in each query, $L$ on the bit lengths of its ambient group orders, and $r$ on the number of queries. Set
$$
  M(x)=\prod_{\ell\in\mathcal P(x)}|\mathrm{GL}_{N}(\mathbb F_\ell)|^L .
$$
This positive integer has polynomial bit length by the general linear order formula. Every query group embeds by restriction of scalars and identity padding in one of these ambient groups. Thus $d^{t-1}$ divides $M(x)$ for each possible answer divisor to each such query, without advance knowledge of any dimensions, field extensions or tensors.

Guess a full transcript. For a query use (4) times $M(x)/d^{t-1}$ and test any requested comparison bit by its exact gap. Reject incorrect numerical answers using the guessed $d$ and bit, with no duplicate encoding of answers. For malformed queries assign the prescribed default answer and a factor $M(x)$. Padded unused query positions also contribute $M(x)$. Each correct transcript gives the same total factor $M(x)^r$ and all incorrect transcripts vanish. Thus for the original oracle gap $F$ one has
$$
                   M(x)^r F(x)\in\mathrm{GapP}.
$$
The multiplier is strictly positive so this preserves the sign and zero tests. For deterministic predicates this is the required $\mathrm{WPP}$ witness and for lists depending only on length it gives $\mathrm{LWPP}$. For a single query the characteristic can always be read from the input. The powers in these arguments are polynomially bounded, and the algorithm takes no exponentially long product of independent witnesses.

As a further consequence, for any fixed modulus $m\ge2$ coprime to the known multiplier, the result modulo $m$ is obtainable by multiplying the new gap by the explicit modular inverse. This holds also for a supplied binary modulus under that coprimality condition. It is unnecessary for the zero-one decisions in Theorem A, which already admit every modulus without restriction.

Finally, filtering the global labels in the comparison proof alone does not give an unscaled full-value oracle. The correction there has a baseline built from separate single-prime sums. Its normalized value need not survive imposing an additional condition on the whole valuation vector. Formula (1) removes multiplicities differently by counting orbits relative to a proposed subgroup. Extending that relative construction to arbitrary hidden groups would require further control of the flag orbits and their stabilizers.

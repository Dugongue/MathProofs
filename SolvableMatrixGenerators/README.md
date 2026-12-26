# Solvable matrix actions from generators alone

Let $G\le \mathrm{GL}_n(F)$ be solvable, with $F$ a coordinatized finite field of order $q$ and characteristic $\ell$. Suppose only the matrices of an ordered generator list are given, together with a positive integer $m$ coprime to $\ell$ divisible by the prime-to-$\ell$ part of every element order. In particular there is no supplied permutation action or normal series.

**Theorem 1.** In deterministic time polynomial in $q,m$ and the written length $N$ one can construct

- a normal series of $G$ with abelian factors, given by generators,
- an invariant flag on a faithful representation over $F$ and a permutation action of polynomial degree whose kernel acts trivially on every flag factor.

Consequently membership with product lifts, affine vector canonization, linear subspace canonization, simultaneous ordered constraints and canonical minimum realizations of multilinear recursive tensor systems under this group all take $(qmN)^{O(1)}$ time. Canonization uses common ordered group data and returns transporters and full stabilizers.

**Corollary 2.** If all prime divisors of $|G|$ away from the characteristic belong to a fixed finite set of primes, no $m$ is required and the bound is polynomial in $q,N$ for that fixed set. This includes solvable matrix groups of order divisible by just two fixed primes, with unrestricted derived length and exponent.

The input issue is that a derived series would allow one to decompose the action, while computing its generators by normal closure would ordinarily require membership. We first solve membership given **any** series normal in the whole group with abelian factors. That subroutine then applies to tails during construction of such a series. It never has to test membership in the group being built.

## 1. Preparations and order bounds

We recall three results used below.

1. From [thin arrow algebras, Section 2](../ThinArrowAlgebras/README.md) one constructs a splitting field $E/F$ for $X^m-1$ of degree at most $m$ and computes over it in time polynomial in $q,m$ and written length. Factor the square-free polynomial by the $q$-Frobenius fixed subalgebra and choose a factor supplying a root of order $m$. Eigenvalue splitting over $E$ for operators satisfying $z^{|E|}=z$ is implemented by the traces of $\alpha z$ over a field basis $\alpha$, using only eigenvalue tests in $F$.
2. [Optimal factor images, Theorem 1](../OptimalFactorImages/README.md) gives invariant flags with successive factors isotypic, by the radical of the generated algebra and the centers on its semisimple quotients. Each factor is a sum of copies of a single simple module. The trace procedure above makes this polynomial over $E$ without enumerating $E$. The construction uses only the matrix algebra, so a basis of that algebra is sufficient.
3. [Solvable linear actions, Lemma 3](../SolvableLinearActions/README.md) gives an absolute $a$ such that every completely reducible solvable subgroup of $\mathrm{GL}_d(\mathbb F_p)$ has order at most $p^{a d}$ for every prime $p$. We use this estimate only for small symplectic spaces arising from commutators.

The zero-dimensional cases are immediate. We may assume all linear spaces in the argument have positive dimension unless specified.

## 2. Computing a kernel span without matrix membership

Let $D$ be given by matrices over $E$ and let an auxiliary permutation action of $D$ be supplied on the same generators. The order of $D$ can be large. Write $T$ for the kernel.

**Lemma 3.** One can find a vector-space basis of $\operatorname{span}_E T$ consisting of actual elements of $T$ in polynomial time in the permutation degree, matrix dimension, field arithmetic cost and generator length. This does not use membership in $D$ or $T$.

*Proof.* Use deterministic permutation stabilizer chains on the given image with matrix lifts of all products. Take the matrix defects of the transversal rewriting relations and of the original generator expressions. More explicitly, at each stabilizer level rewrite a level generator times a chosen transversal as the new transversal times a product of deeper generators by sifting. The matrix discrepancy is in $T$. Include discrepancies for the original generators against their sifted expressions and between duplicate permutation lifts. These elements normally generate $T$ in $D$. Indeed modulo their normal closure every word reduces to a product of transversals by these relations, beginning at the right end of the word at each level. The number of resulting words is at most the order of the permutation image. This is the lifted-relations argument of [small-image matrix actions, Lemma 1](../LocalAlgebrasWithoutIndex/README.md), using only the permutation part of that argument.

Start with the identity and the defects and close their **linear span** under multiplication and under conjugation by generators and inverses of $D$. Whenever adding a new vector choose an independent actual product of basis members or an actual conjugate of one. Every retained element belongs to $T$. At stability the span contains the full normal closure since it contains all conjugates and is closed under products, and inverses are positive powers by finiteness. Thus the span is exact. At most the square of the matrix dimension in independent vectors can be retained. $\square$

The basis need not generate the group. Below it is used for an isotypic decomposition and, in one specific case, to recover all projective group elements.

## 3. A decomposition assuming a normal series

Suppose for now that generators of a series
$$
 D=D_0\ge D_1\ge\cdots\ge D_l=1,\qquad
 D_i\trianglelefteq D,\qquad [D_i,D_i]\le D_{i+1}
$$
are available. The group acts faithfully on an isotypic space $V$ of dimension $u$ over $E$. Any normal $\ell$-subgroup is trivial. Indeed the fixed vectors of an $\ell$-group on a simple module are nonzero by counting orbits modulo $\ell$, and normality gives the whole module. Thus abelian normal subgroups have order prime to $\ell$ and split into simultaneous weights over $E$. In particular central elements are scalars since every simple copy has the same scalar action.

**Lemma 4.** From these data one can find either a direct sum decomposition of $V$ into at least two equal-dimensional spaces permuted transitively by $D$, or a certificate by the following order argument that $|D|\le m u^{2a+2}$. The procedure has polynomial cost in the input parameters of Theorem 1 and the written series. It needs no faithful permutation action of $D$.

*Proof.* We adapt the small centralizer construction of [solvable linear actions, Lemma 4](../SolvableLinearActions/README.md). Write $Z_m$ for the group of scalar matrices of order dividing $m$. Maintain a matrix group $B$ normalized by $D$, containing $Z_m$, with scalar commutators and center exactly $Z_m$. It is convenient to allow $B$ outside $D$, always within $D Z_m$. Initially $B=Z_m$.

The order of $B/Z_m$ is at most $u^2$. Conjugating a member of $B$ by every member multiplies it by a tuple of scalars, with identical tuples exactly on the same central coset. Representatives of distinct cosets are therefore linearly independent in $\operatorname{End}_E(V)$. List $B$ by generators whenever needed.

Let $C=C_D(B)$. For each $i$ use Lemma 3 on $D_i$ acting by conjugation on the explicit list $B$. This gives a basis of the algebra spanned by
$$
 T_i=D_i\cap C
$$
consisting of elements of $T_i$. If the basis for $T_0$ is scalar then $C$ is scalar and the enlargement procedure stops. Otherwise take the last $i$ for which the basis is nonscalar. Then $T=T_i$ is normal in $D$ and has scalar commutators, because $[T_i,T_i]\subseteq D_{i+1}\cap C$.

Use the computed algebra basis to split into isotypic components for $T$. Restriction to $T$ is semisimple. A simple $T$-submodule of a simple $D$-copy has translates spanning that copy by normality and irreducibility, and a sum of simple submodules is semisimple. Its isotypic components are permuted transitively by $D$, and all copies give identical types. Thus multiple components give the first outcome.

Otherwise $Z(T)$ is scalar. In fact this center is abelian normal in $D$, so its elements are diagonalizable over $E$, and centrality together with the single isotypic component gives scalarity. The tuple argument above applies to $T$. One representative per scalar coset is independent in the matrix space and all members of that coset are scalar multiples of the representative. Hence **any basis of its span consisting of actual group elements meets every scalar coset**. Adjoin the basis members of Lemma 3 to $B$. The result is exactly $BT$ since $Z_m$ already contains every scalar of $D$. It is normalized by $D$. The groups $B,T$ commute with each other, so the center of their product consists of scalars and the commutators remain scalar. The enlargement is strict even modulo $Z_m$, because an element of $T$ already in $B$ belongs to $Z(B)$. This step explains the need to retain actual elements in Lemma 3. At most $\log_2(u^2)$ strict enlargements occur.

At termination $C$ is scalar. We include the remaining order argument to check that no hidden matrix membership is needed. Write $W=B/Z_m$. It is an explicitly listed abelian group of order at most $u^2$, with nondegenerate alternating pairing into $Z_m$ given by commutation. If a primary component $W_p$ has exponent $p^j$, $j\ge2$, the subgroup $p^{\lceil j/2\rceil}W_p$ is nonzero, invariant and has trivial pairing. Its preimage in $B$ is abelian and normalized by $D$. A nonscalar abelian subgroup of $D Z_m$ normalized by $D$ is diagonalizable over $E$ when contained in $B$. Indeed $|W|$ has no prime factors outside $m$ by nondegeneracy of the pairing, and all elements of $D Z_m$ have prime-to-$\ell$ order part dividing $m$. Its weight spaces give the first outcome by the same transitivity argument, since a $D$-invariant sum of weights in a simple copy must be zero or the entire copy and scalars preserve all copies.

We may thus assume each $W_p$ elementary abelian and use its nondegenerate alternating form. Distinct primary components pair trivially. Compute the radical $I$ of the algebra generated by the conjugation matrices on $W_p$ over $\mathbb F_p$ using the determinant procedure of [optimal factor images](../OptimalFactorImages/README.md). Here $p\le u^2$ for nontrivial components. If $I W_p\ne0$, take the last nonzero $U=I^j W_p$ for $j\ge1$. It is degenerate, since otherwise the invariant splitting $W_p=U\oplus U^\perp$ and $I^j U=0$ would contradict $I^j W_p=U$. Now $U\cap U^\perp$ is nonzero invariant with trivial pairing, giving the preceding decomposition.

If all radicals act trivially, each component action is completely reducible. By Section 1 the image on $W$ has order at most $|W|^a$. The kernel acts on $B$ by $x\mapsto x\lambda(xZ_m)$ for homomorphisms $W\to Z_m$, of which there are at most $|W|$ by cyclicity of $Z_m$. The remaining kernel $C$ has order at most $m$. This proves the stated estimate. $\square$


## 4. Building a faithful permutation action on a factor

**Lemma 5.** Under the hypotheses of Lemma 4 one can construct a faithful permutation representation of $D$ of polynomial degree, with permutations of the given generators, in deterministic polynomial time in the same parameters.

*Proof.* When the order estimate holds, enumerate the matrix group by generators and use the regular action. Otherwise let $V=\bigoplus_{j=1}^r V_j$ be the returned decomposition. Take the stabilizer $D_*$ of $V_1$ and compute generators by Schreier's lemma on the orbit of size $r$. For every $D_i$ compute $D_i\cap D_*$ by Schreier generators on its orbit of $V_1$, of size at most $r$. These subgroups are normal in $D_*$ with abelian successive quotients. Restrict the matrices to $V_1$ and use the resulting image and series.

This image acts isotypically on $V_1$. To justify that statement recall exactly how the decomposition was obtained. It consists of isotypic spaces for a normal subgroup, or weight spaces for an abelian subgroup normalized by $D$ inside $D Z_m$. In either case it restricts to the same decomposition on each simple $D$-copy. For one such copy a proper nonzero invariant subspace of its first summand under $D_*$ would transport by coset representatives to a proper nonzero invariant direct sum in the entire copy. Thus on that summand the stabilizer acts simply. The other copies contribute identical modules.

Recurse on the restricted image, which has dimension $u/r$. Transport the resulting permutation domain to $r$ copies by coset representatives $t_j$ carrying $V_1$ to $V_j$. A generator $g$ taking $V_i$ to $V_j$ acts between those copies by the permutation of the restriction of
$$
 t_j^{-1}g t_i
$$
to $V_1$. These elements occur in the chosen Schreier generator list, which may retain repetitions and identities. The formulas compose by cancellation of the middle representative. Any element acting trivially must preserve all summands and act as the identity on each by recursive faithfulness. Therefore the permutation action is faithful.

Only one recursive call is needed at each subdivision. The product of the indices along the branch is at most $u$. Each generator list grows by a factor at most $2r$ at a step, so the total increase is at most $u^2$. The permutation degree is at most $u$ times the terminal polynomial order bound. This proves the lemma. $\square$

**Consequence.** For any matrix group with a supplied series normal throughout with abelian factors, act on the isotypic flag factors of its faithful representation over $E$. Project the given series onto each factor. Lemma 5 gives a faithful permutation action on that factor image. Take their disjoint union. Its kernel acts trivially on all successive factors. By restriction of scalars the extended faithful space becomes a based $F$-space of dimension at most $mn$ and the same flag works over $F$. We have obtained the two representations in Theorem 1 from a supplied series.

For membership in this situation use [the permutation and unitriangular kernel procedure](../LocalAlgebrasWithoutIndex/README.md), Lemma 1. In the permutation image use stabilizer chains with matrix lifts, and close the kernel relations by unitriangular pivots in the flag basis. A candidate matrix can first be tested for preservation of the flag. To see that one can read its permutation on each factor, use the construction of Lemma 5 recursively. Check that it permutes the summands, and read its actions between them by conjugating with the chosen representatives. At the small terminal action test for the matrix in the explicit group list. Failure rules out membership. On success use the resulting permutation in the simultaneous image test and test the lifted discrepancy in the unitriangular kernel. On group elements the decoded action is faithful on each factor, and at terminal checks a matrix agrees exactly with the group element it names. Equivalently one may always check that the discrepancy acts trivially on every factor before testing it in the kernel. Thus the test is exact even for a candidate outside the group. This proves the required membership subroutine with lifts.

## 5. Constructing the normal series by correcting relations

Let $S_0$ be the original generators, and take initially empty lists $S_1,\ldots,S_h$ for an integer $h>\log_2|\mathrm{GL}_n(F)|$, for example $h=1+n^2\lceil\log_2 q\rceil$. Write
$$
 K_i=\langle S_i\cup S_{i+1}\cup\cdots\cup S_h\rangle.
$$
The invariant is $S_i\subseteq G^{(i)}$, the $i$th derived group starting with $G^{(0)}=G$. Since $G$ is solvable the last list always remains empty, by strict decrease of nontrivial derived terms.

Scan rows $i$ from $h-1$ down to zero. With $[x,y]=xyx^{-1}y^{-1}$ test
$$
 [x,y]\in K_{i+1}\quad (x,y\in S_i),\qquad
 [x,y]\in K_j\quad (x\in S_i,\ y\in S_j,\ j>i).
$$
On the first failure append this commutator to the list indexed by the failed membership target, and restart the descending scan. Both append rules preserve the invariant. The second uses normality in $G$ of every derived term.

The tests are legitimate before the desired series is constructed. At the moment of scanning $i$, the tests on all strictly later rows have already passed for the current lists. They imply that every $K_j$, $j>i$, has the supplied tail series $K_j,K_{j+1},\ldots,1$ normal throughout with abelian quotients. Indeed conjugation by each earlier tail generator preserves every later subgroup, by the second test on generators and finiteness. The first test then gives abelian quotients. Thus **every requested membership target has a certified tail**, and Section 4 supplies its membership procedure. No membership in $K_i$ is required to certify row $i$.

Each failure strictly enlarges the target subgroup and no subgroup ever shrinks. There are at most $h\log_2|G|$ such failures. The lists, scans, and all series supplied to Section 4 therefore have polynomial size. At termination the same argument applied to the full scan gives the required series normal in $G$. This proves the construction assertions of Theorem 1.

Finally apply Section 4 to the whole group. With its faithful flag and auxiliary permutation data available, [solvable linear actions, Theorem 2](../SolvableLinearActions/README.md) applies to affine vectors, subspaces and recursive systems. Its actions are given on the original generators, so this conversion adds no ambiguity to a fixed comparison. Its recursive system conclusion concerns a common movement of all external vector and dual occurrences on all finite observed trees. It simultaneously minimizes the state dimensions and prescribed tree bond dimensions. This proves Theorem 1. $\square$

## 6. Fixed sets of primes

*Proof of Corollary 2.* Let $\mathcal P$ be the fixed set with the characteristic removed. Every eigenvalue of an $n$-dimensional matrix over $F$ is in a field of order $q^j$ for some $j\le n$. Jordan blocks contribute only a power of $\ell$ beyond the eigenvalue order. Thus one may take
$$
 m=\prod_{p\in\mathcal P} p^{\max_{1\le j\le n}v_p(q^j-1)} .
$$
The integer can be found by divisions on the displayed integers of polynomial bit length.

For odd $p$, put $f$ equal to the order of $q$ modulo $p$. A positive valuation requires $f\mid j$ and then equals $v_p(q^f-1)+v_p(j/f)$. Indeed raising a number congruent to one modulo $p$ to a power prime to $p$ preserves the valuation of its difference from one, and raising to $p$ adds one by the binomial expansion. Hence the contribution is at most $q^{p-1} n$. For $p=2$ and odd $q$, odd powers preserve $v_2(q-1)$. Starting from $q^2$ each further squaring adds one since $q^2\equiv1\pmod4$. Thus the contribution is at most $q^2 n$. For fixed $\mathcal P$ the whole product is polynomial in $q,n$. $\square$

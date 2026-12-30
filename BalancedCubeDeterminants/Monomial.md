# One-cube phases with hidden alternating blocks

Work over $k=\mathbf F_4$, and identify $k^\times$ with $\mathbf F_3$ additively by a fixed generator. We give a sufficient condition for the last determinant test in *One determinant on a balanced cube with a binary presentation*. It permits arbitrarily many blocks and an unrestricted action permuting them. Neither the blocks nor their local changes of coordinates are part of the input.

## 1. The result

Use ordinary comparisons of explicit bounded-order named tensor systems over $k$. In a designated space $V$ of dimension $n$ let there be a transported list of $n$ lines in direct sum, with arbitrary nonzero representatives giving a basis at each endpoint. Thus every comparison permutes the lines from one list to the other. They may be supplied as markings. For raw inputs it suffices to obtain these lines deterministically in polynomial time with every original comparison and source automorphism transporting the lists.

Write $G$ for the ordinary source group and $\pi$ for its permutation on the lines $X$. In $\pi G$ take the three-cycles, meaning single three-cycles fixing every other point. On $X$ join two points when they are in one of these triples. Call the connected components blocks. These definitions are only for stating the hypothesis and proving correctness.

Take $d\ge3$ bounding tensor order and $D\ge2$ bounding individual space dimensions, including any markings needed for the ordinary group. Require that every block $B$ have size $b$ satisfying
$$
 3\mid b,\qquad b>40d(1+\log_2 D).
 \tag{1}
$$
There is no bound on the number of labels moved by a general element of the group.

**Theorem.** Under (1) the existence of a comparison with a prescribed determinant on $V$ reduces deterministically in polynomial time to one ordinary explicit three-tensor comparison over $k$. No test for the promise is used. The result applies with arbitrary additional ordinary tensor data on the named spaces.

For the one-cube problem use the first-mode line list and its conjugate, provided they satisfy the transport condition. Record the unitary groups by pairing the Frobenius-square subspaces in the symmetric squares with their original roles. All other data, including the balanced tensor, stay in the ordinary system. Under the one-cube promises the remaining two determinants are already one on every ordinary unitary comparison. Thus the theorem gives the required reduction for this class of cubes. In particular it does not require a binary basis, a lift of any particular permutation by a pure permutation matrix, or independence of the auxiliary actions.

For using the theorem, each block supports the full alternating group fixing the other points. Indeed start with one triple and enlarge along intersecting triples. Two alternating groups on sets of at least three points sharing two points generate the alternating group on their union, by three-cycles. If a new triple shares just one point, conjugate by the existing alternating group to obtain a second triple with the two new points in common. Their union then shares at least two old points. Every cross comparison must transport blocks, since it conjugates the two permutation groups.

## 2. When a local phase can vary

Write an ordinary comparison on this basis as
$$
 v_i\longmapsto \omega^{c_i} v'_{\pi i},\qquad i\in X ,
$$
where $\omega$ generates $k^\times$. Put $J=\ker(\pi:G\to\operatorname{Sym}(X))$. The exponents on $V$ of $J$ form a permutation-invariant linear subspace of $\mathbf F_3^X$ under $\pi G$.

**Lemma.** If an element of $J$ has two different exponents in the same block $B$, then $G$ induces a diagonal map on $V$ multiplying one axis by $\omega$ and fixing all others.

First the image of $J$ contains all sum-zero exponent lists supported on $B$. Subtract from the given list its transform by a three-cycle in $B$ that changes it. The resulting nonzero list is supported on three positions. Move one nonzero position by a three-cycle through two positions outside this triple and subtract again. This gives a nonzero multiple of a coordinate difference. Conjugation and addition give all such differences.

We give the details of the extension from sum-zero diagonal maps to a single-axis scaling, using the method of *Permutation parity needs exponentially large fixed tensor markers in odd finite characteristic*. Its parity statement does not apply over $k$. The small-support and local consistency arguments extend as follows.

Let $D_0$ be the indicated sum-zero diagonal group on the block, with all other coordinates fixed. In the subgroup of $G$ projecting by $\pi$ into $A_B$ take the normal subgroup acting on $V$ through $D_0$, and choose a Sylow three-subgroup $P$ of this normal subgroup. Then $P$ maps onto $D_0$. Its normalizer in the first subgroup maps onto $A_B$ by Sylow conjugacy. In that normalizer choose a subgroup $L$ minimal for surjecting onto $A_B$. The kernel $R$ of this surjection lies in every maximal subgroup by minimality. It is nilpotent, since for every Sylow subgroup of $R$ its normalizer together with $R$ generates $L$ by Sylow conjugacy and so the normalizer is $L$.

Over an algebraic closure of $k$ take all the simple $P$-types $\rho$ in each underlying space and set $P_\rho=P/\ker\rho$. All representations split into isotypic parts since $|P|$ is odd. Conjugation by $L$ transports the types and the corresponding quotient groups. Put
$$
 s=\max(1,\lceil 5\log_2 D\rceil).
$$
A type has an orbit of size at most $D$, since all conjugates occur in one space. By Lemma 1 of the parity result its stabilizer projects onto a subgroup containing the alternating group off at most $s$ labels in $B$. Use as support $S_\rho$ the least such exceptional set. It exists by intersection, since complements overlap in at least two points and their alternating groups generate the one on the union. These supports are equivariant and unchanged by field conjugation.

We will use the following version of Lemma 2 there. A finite matrix group $M$ of degree $u$ over the algebraic closure of $k$, with an irreducible normal three-subgroup $Q$, has no alternating section $A_t$ for
$$
 t>8\log_2 u+4 .
$$
Here a section is a quotient of a subgroup. We include the modifications for the change of prime.

* The permutation part of Lemma 2 is characteristic-free. In degree $a$ a permutation group with a transitive nilpotent normal subgroup has no alternating section $A_t$ for $t>4\log_2 a+4$. The matrix estimate used for odd primes in that proof also gives $t<4h+4$ for an alternating section of $\operatorname{GL}_h(3)$. Indeed in $\operatorname{GL}_h(9)$ a monomial subgroup contains a Sylow two-subgroup by the valuations of $9^j-1$. Its elementary abelian sections have rank at most $h+v_2(h!)\le2h$, whereas $A_t$ contains the even flips on $\lfloor t/2\rfloor$ disjoint pairs.
* For a permuted direct sum decomposition, $Q$ is transitive on the summands and its block stabilizer is irreducible on each corresponding summand, since translates of a proper invariant subspace would give a proper invariant subspace for $Q$. Use the permutation part and induction on degree for the block actions. A simple section in a group with a normal subgroup occurs in it or the quotient, and a simple section in a product occurs in a factor.
* In the primitive case every abelian $M$-normal subgroup inside $Q$ is scalar by the simultaneous eigenspaces. If $u>1$ take a minimal nontrivial $M$-normal subgroup $E/Z$ in $Q/Z$ for $Z=Z(Q)$, the scalars of $Q$. It is elementary abelian by the characteristic subgroup of central elements of order dividing three. The fixed space of $Q$ on $E/Z$ is nonzero and $M$-stable, hence all.
 The commutator pairing into the third roots of unity is nondegenerate because $Z(E)=Z$. Write $|E/Z|=3^{2a}$. The kernel on $E/Z$ is $E C_M(E)$, as the scalar changes on conjugating members of $E$ are characters of $E/Z$ realized by inner automorphisms. In particular $Q=E C_Q(E)$. Restriction to $E$ is isotypic by primitivity. The simple factor has dimension $3^a$, since representatives of $E/Z$ have distinct conjugation characters as matrices and span the full matrix algebra by split semisimplicity. Hence $C_M(E)$ acts faithfully on the multiplicity space of degree $u/3^a$, with irreducible normal subgroup $C_Q(E)$. Use induction there. The quotient on $E/Z$ embeds in $\operatorname{GL}_{2a}(3)$, so its alternating sections have $t<8a+4$. This proves the matrix estimate, with the degree-one case immediate.

For any five labels $T\subset B$, the stable derived subgroup of the preimage of $A_T$ in $L$ surjects onto $A_T$. It fixes every type supported away from $T$ and acts trivially on the corresponding quotient. Indeed for such a type take $U=B\setminus S_\rho$ and the preimage $L_U$ of $A_U$. This preimage acts on the $R$-orbit of the type by definition of its support. Since this orbit has size at most $D$ and $R$ is transitive there, the permutation estimate excludes a section $A_U$. Thus the image equals that of $R$ and is solvable. The stable derived subgroup of $L_U$ therefore fixes the type. Its induced automorphisms of $P_\rho$ are realized by conjugation on a simple representation of degree at most $D$. Choose matrices realizing these actions and adjoin $P_\rho$. They generate a finite group since their entries lie in a finite field.
 The matrix estimate excludes an $A_U$ section by (1), so the induced group of automorphisms is solvable by the same argument with the solvable kernel. It is perfect and hence trivial. This gives the assertion by inclusion for $T$.

Use a variable valued in $P_\rho$ at each type, supported on $S_\rho$. On each set of at most $ds$ labels require that all variables supported there lie jointly in the image of $P$. The characters giving its action on the lines in $B$ are distinct and have the respective singleton supports. Specify value $\omega$ at one of them and $1$ at all others. The homogeneous equations have the reindexing symmetries of Lemma 3 of the parity result, by the preceding assertion. All equations are subgroup or coset requirements. Every proper restriction is feasible, since one may compensate the prescribed exponent on any omitted label and then lift the sum-zero list to $P$. That lemma gives feasibility on the whole block since $2ds+5s+5<b$ by (1).

Act on each isotypic part by the selected element of $P_\rho$. These actions descend to $k$ since field-conjugate types have the same support and agree there with one actual element of $P$. For each component of a named tensor on a product of isotypic summands or their duals, the actions agree with one element of $P$ on the union of the supports, of size at most $ds$. Since the projections to such summands commute with $P$, the component is invariant. This gives an element of $G$ with the required single-axis scaling on $V$, proving the lemma. $\square$

## 3. Canonical differences in the other case

Suppose $J$ has constant exponents on each block, with possibly different constants on different blocks. For distinct $i,j\in B$ and a third $h\in B$, define
$$
 r_{ij}=c_i(g)-c_h(g)
$$
using a lift $g$ of any permutation in $A_B$ taking $i$ to $j$ and fixing $h$. We show that the definition is independent of all choices.

First, for a lift of a permutation in $A_B$ fixing $i,h$, the difference $c_i-c_h$ is zero. Indeed it is a character on this preimage and vanishes on $J$, so factors through $A_{B\setminus\{i,h\}}$, which is perfect. Taking ratios of lifts proves independence for fixed $h$. For two possible choices $h,h'$ take a common three-cycle carrying $i$ to $j$ and fixing $h,h'$. The difference at $h,h'$ is zero by the same argument. This proves independence.

Put $r_{ii}=0$. For any three distinct labels use a spare fixed $h$ and compose the indicated permutations. The exponent formula under composition gives $r_{ij}+r_{jl}=r_{il}$. Inversion likewise gives $r_{ji}=-r_{ij}$. Thus $r_{ij}=t_j-t_i$ on the block. Although the $t_i$ have a constant ambiguity, the sum of the $t_i$ on each block is independent of it by (1).

Write $r',t'$ for the same data at the target when an ordinary comparison exists. The constant-on-blocks condition transfers by conjugation. If a comparison has exponents $c_i$ and permutation $\sigma$, conjugating a lift of the indicated three-cycle by this comparison gives
$$
 r'_{\sigma i,\sigma j}=r_{ij}+c_j-c_i.
$$
The shift at the fixed $h$ does not change. Hence $t'_{\sigma i}-t_i-c_i$ is constant on each block. Summing gives
$$
 \sum_{i\in X} c_i=\sum_y t'_y-\sum_{i\in X}t_i .
 \tag{2}
$$

## 4. Encoding without finding the blocks

Require an ordinary comparison as a common conjunct. In one branch ask whether some three-cycle lifts on the source and some member of $J$ has different exponents on two of its three labels. Use a disjunction over the indicated triples and exponent values. These are ordinary tests. Marking every line image and, when required, matching a chosen representative vector to a specified multiple of another implements them. If the branch succeeds the lemma of Section 2 allows any determinant by precomposition. If $J$ varies in any block the branch succeeds, since every three-cycle on the block lifts.

In the other branch, use the following constraints separately at the two endpoints. For every ordered pair $i\ne j$ and $a\in\mathbf F_3$ permit a variable $z_{ij,a}\in\mathbf F_3$ to be nonzero only when the following ordinary guard succeeds.

* There are distinct $i,j,l,h$ with a lift of $(i\,j\,l)$ giving $c_i-c_h=a$, and there is also a lift of $(i\,j\,h)$.

The second lift merely certifies membership of $h$ in the same block. Use disjunctions over $l,h$ and individual values of the two exponents. When $J$ is constant on blocks, a variable is permitted exactly for a pair inside a block with $a=r_{ij}$.

Require flows with
$$
 \sum_{j\ne i,a} z_{ji,a}-\sum_{j\ne i,a} z_{ij,a}=1
 \quad\text{for each }i.
$$
In the constant case on each block these exist by routing from a chosen root to every other point, using (1) at the root. Every such flow gives the same value
$$
 \sum_{i\ne j,a} a z_{ij,a}
   =\sum_{i\ne j,a} (t_j-t_i) z_{ij,a}
   =\sum_i t_i ,
$$
where the middle sum uses permitted edges only. Take the difference of target and source outputs and test (2) against the desired exponent. Specifically, with representative basis matrices $M,M'$ and desired determinant $\delta$, the required right side is the exponent of $\delta\det M/\det M'$, since permutation signs equal one.

If the first branch fails, the constant case holds and the second branch is exact. If the first branch succeeds, every determinant is possible, so no further soundness property of the second branch is needed.

These guarded linear conditions use only polynomial size. To recall the implementation, represent additive variables by translations on copies of the three-element set with its right translations named. Homogeneous equations are subgroup relations and affine equations use the indicated cosets on the target, with intermediate sums keeping arities bounded. To guard a variable by a comparison, decorate position zero on both sides by its source and all other positions by its target. A nonzero translation lifts exactly when the guard succeeds. Disjunction is implemented by variables summing to one, each guarded by one alternative. Use independent decorations. Represent label sets by their coordinate algebras and decorated data by direct sums over labels with the corresponding algebra acting by projections. Use a separate named tensor per relation. As in *Reading one moving projective frame for all three tensor determinants*, this is a bounded number of layers, packed by *One three-tensor carrying three arbitrary determinant characters* with zero character weights. The coefficient group of order three therefore does not change the output field.

The construction covers large alternating blocks even when their quotient action has no small base and no prescribed normal series. Existence of the transported lines and (1) remain hypotheses. They are not consequences of balance or of the existence of a binary presentation.

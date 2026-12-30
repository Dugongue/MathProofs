# Detecting missing automorphisms by ranks on ordered pairs

Suppose that linear equations give an upper bound on the space spanned by the permutation matrices of graph isomorphisms. One can use the ranks of individual columns of this space to compute actual isomorphisms. For the search theorem only the **impossible** next images on self-comparisons need to have small ranks. There is also a certificate test for full automorphism groups and a version allowing many independent local choices of distinguished vertices. The bounds below are sufficient conditions. We have no bound of the required size on arbitrary graphs.

Use vertex-colored finite graphs, with isomorphisms preserving the names of colors. A pin is a matched, individually distinguished point. All linear spaces below are rational, given by polynomial-time constructions of bases or equations with polynomial bit length. Use $P_f e_u=e_{f(u)}$.

## 1. Transport inside small color classes

Write $Q(d)=\exp(O((\log(d+2))^C))$ for a sufficiently large absolute constant $C$. Throughout, polynomial factors in the input length are allowed in addition to $Q(d)$. In particular one can take $d$ to be any fixed power of $\log(n+2)$, or even $\exp(O((\log(n+2))^{1/C}))$, for a polynomial bound.

We use [Babai's quasipolynomial string isomorphism theorem](https://people.cs.uchicago.edu/~laci/quasi25.pdf) and the usual [permutation group algorithms](https://hdl.handle.net/1813/6282) for projection, stabilizers, lifting and generator reduction. Here is the precise small-class consequence. In a coset of bijections respecting matched colors of multiplicity at most $d$, impose any fixed-arity tables of labels on tuples. All surviving maps, as a coset or the empty set, can be found in polynomial time times $Q(d)$.

Indeed process the ordered lists of colors for each table. For arity $a$ one such constraint acts on at most $d^a$ tuples. Project the current coset to this action, perform string isomorphism there, and take the full preimage within the current coset. This last operation lifts a representative and subgroup generators and includes the projection kernel. The domain of each small string action and its action together with the involved points have degree polynomial in $d$. One can recover a representative and generators from decision by fixing successive images and running the same tests on the self-comparison stabilizers. There are polynomially many lists in total. This proof also handles tables involving different blocks of points when their color classes have separate names.

## 2. Turning column ranks into colors

For graphs $A,T$ on $n$ vertices let $L(A,T)$ be a linear space of matrices containing every isomorphism matrix. Assume the target covariance
$$
 L(A,T)=P_f L(A,A)\quad\text{whenever } f:A\longrightarrow T
 \text{ is an isomorphism}.
$$
The construction can use arbitrary fixed information about the source. For each source point $u$ form the set
$$
 D_u(T)=\{v:e_v\in L(A,T)e_u\}.
$$
The image $L(A,T)e_u$ is the column space obtained by varying the matrix, and $|D_u(T)|$ is at most its dimension by linear independence. The same construction gives $D_u(A)$ with $u\in D_u(A)$.

**Lemma 1.** If every dimension on the target side is at most $d$, the exact isomorphism coset is computable in polynomial time times $Q(d)$.

For every isomorphism $f$ one has $f(D_u(A))=D_u(T)$, with the index $u$ unchanged. Color points on both sides by their membership vectors in these sets. Reject unequal color multiplicities. Every source color cell lies in some $D_u(A)$, by taking a member $u$ of the cell. Its target cell thus lies in $D_u(T)$ and has size at most $d$. Apply Section 1 to adjacency. All isomorphisms survive the extra colors, proving the claim. In fact only the sizes of the resulting cells need be small.

This method relies on the transport of the sets as a whole. Merely constraining the images of individual vertices by short arbitrary lists is a different problem, NP-hard even at list size three by [Klavík, Knop and Zeman](https://arxiv.org/abs/1607.03918).

## 3. A rank bound on impossible images alone

Order the source vertices $1,\ldots,n$. For stage $i$ pin all positions before $i$ and put $\Gamma_i=\operatorname{Aut}(A)_{1,\ldots,i-1}$. Construct a space $B_i(A,T)$ of matrices on ordered pairs, with the specified prefix pins on the target. It must contain $P_f^{\otimes 2}$ for every prefix-respecting isomorphism. Require
$$
 B_i(A,T)=P_f^{\otimes 2}B_i(A,A)
$$
for each such $f$, where the self-comparison uses identical pins. For example, on the ordered pairs take matched lists of intrinsic operators $M$ and impose $M_T W=W M_A$ for all of them. One can use projections onto equality, adjacency and pin patterns, the coordinate exchange and the two operators summing over one coordinate. The equations have the required covariance by applying $f$ or its inverse.

For each possible next target $j$ take the slice
$$
 L_j(A,T)=
 \{(W_{(j,v),(i,u)})_{v,u}:W\in B_i(A,T)\}.
$$
For an isomorphism $f$ of the pinned prefixes the slice of its tensor square is $P_f$ at $j=f(i)$ and zero at every other $j$. Moreover
$$
 L_{f(a)}(A,T)=P_f L_a(A,A)
 \qquad\text{for every source point } a.
$$

**Theorem 2.** Suppose that on $A$ at every stage $i$ and for every $a\notin\Gamma_i i$,
$$
 \max_u \dim L_a(A,A)e_u\le d.
$$
Then comparison with an arbitrary $T$, finding a map on success and computing generators of $\operatorname{Aut}(A)$ cost polynomial time times $Q(d)$. The condition makes no demand on the ranks at feasible images.

Start at the empty prefix. At each stage consider unused target images in order. If all column dimensions are small, apply Lemma 1 with $L_i(A,A)$ on the source and $L_j(A,T)$ on the target, adding the proposed pin to the graphs for the final color test. The displayed covariance gives exactly the equality needed by that lemma. Otherwise provisionally accept the image. Extend by the first success. Reject if there is none, and verify the resulting full map directly.

If the prefix extends by some $f$, every impossible image is $f(a)$ with $a\notin\Gamma_i i$. Hence it has small dimensions and the exact test rejects. Every feasible image succeeds in either branch. Induction proves correctness on isomorphic inputs. The final direct check ensures soundness for every target, even where the prefix has no extension or the rank hypothesis fails.

For the group calculation start at each identity prefix and try every next image separately, completing any provisional success by the same procedure. This gives a representative for every feasible image at every level. Successive stabilizer decomposition shows that these representatives generate the full group.

The previous [ordered prefix search](../PrimeShiftCertificates/Prefixes.md) bounds lists of partial maps modulo actual automorphisms. Here just one prefix is continued per trial. The proof bounds an auxiliary linear space on the rejected branches. The two tests use different information.

### A single sufficient bound per stage

Let $\rho_2(K)$ be the dimension of the span of $P_h^{\otimes 2}$ for $h\in K$. An absent slice vanishes on the span for $\Gamma_i$. Thus the condition of Theorem 2 follows from
$$
 \dim B_i(A,A)-\rho_2(\Gamma_i)\le d
$$
at every level. The individual column tests avoid charging this entire excess to one image. This uses the [automorphism matrix rank](../AutomorphismMatrixRank/README.md) on the ordered-pair representation, with the ambient space chosen before the missing image is known.

## 4. Unambiguous certification by two pins

Here is a variant allowing data from the proposed group itself. Guess a subgroup $H\le\operatorname{Aut}(A)$ by its canonical table. Use the [least transversal convention](../SquareAutomorphismOrders/Unique.md). In each stabilizer row give the least permutation realizing each image and blanks elsewhere. Verify all entries as automorphisms, generate their group and recompute the table by successive point stabilization. This gives one encoding per subgroup. Set $H_i=H_{1,\ldots,i}$, $H_0=H$.

For every $j>i$ outside $H_{i-1}i$ and every $z>i$, compare copies of $A$ fixing the earlier points and carrying $(i,z)$ to $(j,i)$. Supply the groups
$$
 K=(H_i)_z,\qquad K'=(H_i)_j.
$$
As in the [two-pin reduction](../GraphIsomorphismAndOrderBits/Certificates.md), these are the exact automorphism groups of the two pinned graphs whenever $H_i$ is the true pointwise stabilizer.

Use a fixed deterministic procedure for excluding this comparison, sound whenever both supplied groups are exact. It may return undecided. For a concrete procedure reject unequal group orders. Otherwise use a space $L$ as in Lemma 1 with covariance required only on exact supplied-group inputs. For example include the matrix of the equivalence relation of being in the same vertex orbit among the operators to be intertwined. If
$$
 \dim L < \dim\operatorname{span}\{P_h:h\in K\},
$$
exclude the comparison. Indeed any solution $f$ would give all the independent directions in $P_f\operatorname{span}(K)$, writing $\operatorname{span}(K)$ for the displayed matrix span. The span can be computed by closing the identity under multiplication by generators until its dimension stabilizes. If the dimension test fails, use Lemma 1 when its color test is small enough, and otherwise return undecided. The next section supplies another option. Use a fixed polynomial time limit on all inputs.

**Theorem 3.** Require successful exclusion of every listed comparison. The accepted graphs are precisely those for which every prescribed exclusion succeeds on substituting the true group for $H$. Each accepted graph has one certificate, and the certificate supplies its full automorphism group.

If $H$ is proper, choose the largest $i$ at which $H_{i-1}$ differs from the true stabilizer of the earlier points. The groups fixing $i$ as well are equal. Orbit-stabilizer therefore gives a missed image $j$ of $i$ and a map realizing it. Its preimage $z$ of $i$ exceeds $i$. Both supplied groups on that test are exact, so the test cannot exclude the map. This rules out every proper table even if a test on an earlier row could misbehave. For the true table the deterministic tests give exactly the stated domain. Consequently any polynomial-time predicate of the full group on this domain, with rejection outside it, belongs to UP, as does the opposite predicate with the same domain restriction.

## 5. Many independent local choices

Suppose both inputs have matched named blocks, with every isomorphism preserving the names. Fix a constant $b$. Within each block $U$ let there be an explicitly given or polynomial-time computable label table $c(t,v)$ on an ordered $b$-tuple $t$ and a point $v$ of that block. All true maps must preserve these tables. Suppose in each source block one can find a tuple $t_U$ for which $c(t_U,\cdot)$ has multiplicity at most $d$. There is no bound on the number of blocks or the product of the numbers of possible images of the tuples. Empty blocks can be omitted after size checks.

**Theorem 4.** Under these conditions the full isomorphism coset can be found in polynomial time times $Q(d)$, with constants depending on $b$.

Within one block enumerate the possible images of $t_U$. For each choice impose the pins, original colors and the labels at the chosen tuple as unary colors, then impose the entire table using Section 1. Collect the resulting cosets. Their union is exactly the set of block bijections respecting the original table and colors. This is empty or a coset. To generate the union in the latter case take one representative and generate the source group from all surviving source subgroups and the differences of representatives relative to the chosen one.

Take the direct product of these block cosets. Impose adjacency on one or two blocks at a time. Project the **current** coset to the involved blocks. Enumerate there the images of their one or two chosen tuples and restrict by point stabilization. Every nonempty restriction now respects the small unary colors by table preservation. Impose the adjacency constraint by Section 1. Collect the cosets as before, since after forgetting the tuple choices the exact projected answer is a coset. Lift the result, retaining the projection kernel. This preserves all correlations with the other blocks and costs only polynomially many trials per pair. The final coset is exact.

To produce such tables from ranks, take spaces on a matched block with anchor tuples pinned. For each ordered source tuple $s$ and point $u$ include in $c_T(t,v)$ the bit
$$
 [\,e_v\in L((A,s),(T,t))e_u\,].
$$
Use the identical source indices to form $c_A$. Require that relabeling the target carries these spaces by left multiplication even when $(A,s)$ and $(T,t)$ are nonisomorphic. Intrinsic intertwining equations satisfy this stronger condition. Require containment of the identity on identical inputs. If for a source tuple $t_U$ the column dimensions on its pinned self-comparison are at most $d$, the bits with $s=t_U$ alone give multiplicity at most $d$ by Lemma 1's membership argument. All indices and tables have polynomial size for fixed $b$. The tuples can be selected independently by scanning the source tables.

For example, take separately named induced cycles of unbounded sizes, with arbitrary edges between different cycles. Use the distance within the induced cycle from one distinguished vertex as the label. Each distance occurs at most twice. These are also the membership colors obtained from the space of matrices supported on equal distances from the two pins. Even with no cross edges the product of the possible anchor image counts can grow exponentially, while Theorem 4 uses only pairs of local choices.

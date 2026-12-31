# Nonabelian socles, commutator coordinates and exact tensor comparison

## 1. A promise theorem without supplied groups

Let $G$ be the **unknown full permutation group** of an object with a fixed number of named nonempty sets $\Omega_i$ of sizes $n_i$. Write $G_i$ for its image on set $i$. The objects can be graphs, colored bounded-arity relations, or the finite-field tensor systems described below. We allow arbitrary coupling between the sets. Ignore singleton sets in the group hypotheses.

Here is the main local promise. Fix a constant $c$. Use an order $m_i\le n_i^c$ computable in polynomial time from the format, for example $n_i$ or $n_i^2$. Suppose $G_i$ has a transitive normal subgroup

$$
                S_i\simeq T_i^{r_i},\qquad |S_i|=m_i,             \tag{1}
$$

where $T_i$ is nonabelian simple. Require that the centralizer of $S_i$ inside $G_i$ be trivial. There is **no restriction on the orbits of the action on simple factors**.

No group, simple type, factor count, point coordinates or generators are supplied. The integer $m_i$ concerns only the normal subgroup. The order of $G_i$ need not be polynomial or known. As a separate alternative on any named set we allow $G_i$ itself to be a regular direct product of nonabelian simple groups, with no condition on factor orbits or even on equality of the simple types. Use $S_i=G_i$ in that case. Specify the alternatives by a common format rule. For singleton sets use $S_i=1$.

**Theorem 1.** On these promises the full group and exact comparison count, including zero, for graphs and explicit bounded-arity relations are in promise $\mathsf{FUP}$. In particular comparison belongs to promise $\mathsf{UP}\cap\mathsf{coUP}$.

The hypothesis covers transitive actions with regular socle $T^r$ for a nonabelian simple $T$ and trivial centralizer of that socle, taking $m_i=n_i$. It also covers left and right copies of $T^a$ acting on $T^a$, extended by arbitrary automorphisms and permutations of the $a$ coordinates, taking $m_i=n_i^2$. The latter includes the case of two distinct minimal normal subgroups. More generally consider the product of $a$ copies of $T^d$ acting on the cosets of its diagonal $T$, $d\ge2$. Take a group containing this product as a normal subgroup. With $d$ specified by the format take $m_i=n_i^{d/(d-1)}$ on these degrees. The centralizer in the symmetric group is trivial because a diagonal subgroup in $T^d$ is self-normalizing, by centerlessness. Indeed a commuting permutation on cosets is determined by the image of the identity coset, which must be fixed by its stabilizer. This applies also to the product of such actions. Neither $a,d$ nor the order of $T$ need be bounded.

### Tensor version

Use a fixed number of dense ordered tensors on a fixed number of named spaces over an explicitly presented finite field $k=\mathbb F_q$. This includes a single three-tensor. Slots can be dual and spaces may repeat. We work on the following line domains.

* Use [Compression, Sections 1–5](../TensorComparisonBeyondBoundedIncidence/Compression.md) on geometric weight lines with the corrected Frobenius. Smooth stabilizer schemes with one-dimensional maximal torus weight spaces in each named space suffice.
* Alternatively use intrinsic lines which all comparisons must permute, recovered together with normalized coordinates and dual frames by one polynomial-time transcript on the promise. Use ordinary Frobenius and the same coefficient and arrow equations. Examples of the recovery step are in [Finite rational symmetries, Sections 2 and 8](../FrobeniusActionsAndTensorComparison/Counting.md).

In either case $G$ consists of the permutations admitting **ordinary** scalar lifts in those equations, before determinant restrictions. We impose two more conditions for this direct tensor version.

1. Every solution of the homogeneous scalar equations over the identity permutation has a single common scalar on each named space. Scalars on different spaces need not be equal or independent. Section 4 gives an explicit test.
2. For $S=\prod_i S_i$ on the union of the line sets, the subgroup $G_0=G\cap S$ projects onto every $S_i$. No independence is required. Section 3 gives numerical conditions implying this automatically. In particular it is automatic for a three-tensor when the three socles in (1) have the same number of factors and each orbit on factors has size at least half that number. It is also automatic if all projected groups are regular as in the separate alternative.

**Theorem 2.** On these promises the full permutation group, the exact rational stabilizer order and the exact rational comparison count are in promise $\mathsf{FUP}$. Both ordinary and special-linear tensor comparison are in promise $\mathsf{UP}\cap\mathsf{coUP}$. Simultaneous determinant power prescriptions with binary exponents are allowed. There is no bound on the lengths or multiplicities of the Frobenius cycles, on the coefficient arithmetic or on the number of coefficients incident with a line.

There is also a transfer from Theorem 1 to single concise three-tensors with hidden bases over **every** explicitly presented finite field. For that transfer one needs neither extra condition above. The group promises are then on the decoded structure, as specified in Section 8.

The main points are that a candidate with the prescribed socle order already identifies the true socle, and that **commutators give explicit coordinates for comparing monomial lifts** even when no coherent choice of the lifts themselves is known. The proofs use no GI oracle. They complement [Primitive affine actions](../UnambiguousTensorComparisonBySliceAlgebras/Fullness.md) and the method for [primitive groups of small motion](../UnambiguousIsomorphism/SmallMotion.md).

## 2. Rigidity of the proposed normal subgroup

We use the following finite simple group results. A nonabelian finite simple group is generated by two elements, see [Guralnick and Kantor](https://pages.uoregon.edu/kantor/PAPERS/gkfinal.pdf). Every element is a commutator by [Liebeck, O'Brien, Shalev and Tiep](https://ems.press/journals/jems/articles/3979). We use the solvability of its outer automorphism group, the [Schreier consequence of the classification](https://homepages.math.uic.edu/~smiths/talkv.pdf#page=25), and the existence of a prime divisor at least five by Burnside's two-prime theorem. Thus this version allows classification inputs. All three group tests concerning generation, commutators and outer automorphisms could instead be made directly on explicit simple group tables for restricted families.

A normal subgroup of a direct product of nonabelian simple groups is a product of some of the factors. Indeed if an element has a nonidentity coordinate then commuting with that factor gives a nonidentity element supported there, and its normal closure gives the whole factor. In particular the individual factors are intrinsic as the minimal normal subgroups of the product. For $S_i$ as in (1) the products over the factor orbits are minimal normal subgroups of $G_i$. Every minimal normal subgroup of $G_i$ lies inside $S_i$, since otherwise it intersects it trivially and centralizes it. Consequently $S_i$ is the socle, the product of all minimal normal subgroups.

**Lemma 3.** Suppose $H_i\le G_i$ satisfies the same local tests as $G_i$ with the same order $m_i$. Then its proposed normal subgroup equals $S_i$.

**Proof.** Suppress the index. Write $S=T^r$ for the true subgroup and $A=U^s$ for the candidate, allowing different simple types. Let $B$ be the kernel on $A$ of the conjugation action on the $r$ simple factors of $S$. It is a product of some factors of $A$, so $A=B\times C$ for a complementary product $C=U^j$ acting faithfully on the $r$ factors.

Conjugation embeds $G$ into $\operatorname{Aut}(S)$ by the centralizer hypothesis. Inside the kernel on factors, the quotient by inner automorphisms embeds in $\operatorname{Out}(T)^r$, a solvable group. Since $B$ is perfect its image in that quotient is trivial. The inner automorphisms come exactly from $S$. Thus $B\le S$.

Let $o$ be the number of $C$-orbits on the $r$ factors of $S$, with sizes $d_1,\ldots,d_o$. Since $C$ centralizes $B$ pointwise, **one coordinate per orbit determines every element of $B$**. Indeed an element of $C$ carrying one factor onto another gives the isomorphism transporting the two coordinates of every fixed element of $S$. Thus $|B|\le |T|^o$. Using $|U|^s=|T|^r$ we obtain

$$
               |U|^j=|C|\ge |T|^{r-o},
                    \qquad jr/s\ge r-o .
$$

Choose an odd prime $\ell$ dividing $|T|$, which exists since a nonabelian simple group cannot be a $2$-group. Then

$$
       v_\ell(|C|)=\frac{jr}{s}v_\ell(|T|)\ge r-o.
$$

On the other hand, faithful action gives $C\le\prod_{h=1}^o\operatorname{Sym}(d_h)$, whence

$$
        v_\ell(|C|)\le\sum_h v_\ell(d_h!)
                    \le\sum_h\frac{d_h-1}{\ell-1}
                    =\frac{r-o}{\ell-1}.
$$

The factorial bound follows by summing the floors of successive divisions by $\ell$, equivalently subtracting the base-$\ell$ digit sum from $d_h$ and dividing by $\ell-1$. This forces $r=o$. Hence $C=1$ and $A=B\le S$. Equality follows by orders.

For the separate regular alternative, the transitive candidate already has at least the order of the true regular group and hence equals it. $\square$

## 3. Coupled projections

Let $G_0$ be as in Theorem 2. For each set in (1) let $d_i$ be the smallest factor orbit size. A sufficient condition for surjectivity of $G_0$ on this set is that some prime $\ell$ satisfy

$$
          d_i v_\ell(|T_i|)>\sum_{j\ne i} v_\ell(r_j!).           \tag{2}
$$

In the sum use zero for the regular alternative and singletons. For a regular alternative on the left one may instead require the inequality with the left side replaced by the valuation of the order of each simple factor in turn, allowing different primes.

To prove this, let $K$ be the kernel of the projection of $G$ to the product of the **other** quotients $G_j/S_j$. Its image $K_i$ on set $i$ is normal in $G_i$. If it contains $S_i$, every element of $S_i$ has a lift in $K$ and every such lift is in $G_0$. Otherwise $G_i/K_i$ has a normal subgroup isomorphic to $S_i/(S_i\cap K_i)$, retaining at least one whole orbit of the simple factors. But $G_i/K_i$ is a quotient of $G/K$, a subgroup of $\prod_{j\ne i}G_j/S_j$. The latter product has a solvable normal subgroup with quotient contained in $\prod_{j\ne i}\operatorname{Sym}(r_j)$ by the conjugation embedding and Schreier. This bound persists for subgroups and then for quotients, in the sense that after a solvable normal subgroup the remaining order divides $\prod_{j\ne i}r_j!$. A direct product of nonabelian simple factors intersects a solvable normal subgroup trivially. The retained factors contradict (2). For three equal factor counts $r$ with orbit sizes at least $r/2$, use a prime $\ell\ge5$ dividing the relevant simple order. Then $2v_\ell(r!)<r/2$.

We will use that a subgroup projecting onto each factor of a direct product of nonabelian simple groups is itself a direct product of nonabelian simple groups. Induct on the number of factors. On deleting the last coordinate, the kernel is normal in the last simple group, so either it is that whole group and splits off, or the subgroup is the graph of a surjective homomorphism from the preceding product to the last factor. In the second case it is isomorphic to the preceding product. Every normal subgroup is therefore perfect as well. This applies to $G_0$ and to its kernels on any one of the named sets.

## 4. Projective lifts and explicit commutators

For a proposed line bijection $\pi$ check names, nonzero support and directed arrows $z\to\tau z$. Let $a_X(R),a_Y(\pi R)$ denote the nonzero labels in a corresponding row. In the conventions of [Compression, Section 2](../TensorComparisonBeyondBoundedIncidence/Compression.md) the equation is

$$
           a_Y(\pi R)=a_X(R)\prod_{j\text{ in }R} t_{z_j}^{e_j}.       \tag{3}
$$

An occurrence has exponent $1$ or $-1$ according as its slot is primal or dual. Arrow occurrences have exponents $-q,1$ in tail and head order. Repeated occurrences are retained. The linear map takes $e_z$ to $t_z e_{\pi z}$ in the chosen frames. These equations compose by multiplying the monomial maps, as follows also by multiplying the row equalities. In the intrinsic line version the normalized vectors are exactly permuted by Frobenius, with arrow labels one.

Use integer Smith reduction with transformations of polynomial bit size by [Kannan and Bachem](https://doi.org/10.1137/0208040). For fixed $\pi$, the only consistency checks over the algebraic closure are that transformed zero rows have value one. Write the other equations as $u_j^{b_j}=v_j$, $b_j>0$. For $p=\operatorname{char} k$ put $b_j=p^{h_j}b'_j$ with $p\nmid b'_j$. A monomial is constant on the solution set exactly when its transformed powers are zero on free coordinates and divisible by $b'_j$ on every constrained coordinate. This follows by varying independently by the roots of unity of orders $b'_j$. In particular we can verify the common-scalar hypothesis by testing the ratios $t_z/t_o$ for one fixed origin $o$ in each space. When unique, a ratio is explicitly computable. For an exponent $b'_j w$ the contribution is the unique $p^{h_j}$-th root of $v_j^w$.

All these values admit exact comparisons in polynomial time with complete sorted polynomial factorizations as the only unambiguous field subroutines. Indeed let $L$ be the least common multiple of the unit orders of the individual polynomial-degree fields on both sides. Take inverse $p$-powers by exponent inversion modulo $L$ and keep products as lists of powers in individual fields. For clarity, the host calculation of [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md) works on all of $L$ here. Starting with $M=L$, for each field unit order $H$ extract

$$
             D=M/\gcd\bigl(M,(M/\gcd(M,H))^{1+\lceil\log_2 M\rceil}\bigr)
$$

and replace $M$ by $M/D$. By valuations $D$ consists of the entire prime powers of $M$ attained in $H$. This partitions the modulus into coprime pieces dividing specified unit orders. Project each factor of a product to the pieces by Chinese remainder exponents. A projected factor belongs to the indicated host field since its order divides the host unit order. Transport it through the intersection in the compatible field models of Selection and multiply there. This gives comparable tuples for arbitrary products without constructing a common splitting field of large degree.

Let $\widehat G_0$ be the group of ordinary monomial lifts of $G_0$ from (3). In space $i$ its map into the projective linear group factors through $G_0$ by the common-scalar hypothesis. The kernel of $G_0\to S_i$ is perfect by Section 3 and maps into the abelian projective diagonal group. Therefore its projective image is trivial. We get a well-defined homomorphism

$$
                      M_i:S_i\longrightarrow\operatorname{PGL}(V_i\otimes_k\bar k).
$$

To compute $M_i(a)$ use any lift of $a$ to $G_0$ and compute the unique ratios in (3). The product of the orders of all $S_i$ is polynomial, so given $G$ we can find such lifts by enumeration and membership. No compatible selection of linear representatives is needed.

Choose an origin $o_i$ and form for each $a,b\in S_i$ the **linear** commutator of arbitrary representatives of $M_i(a),M_i(b)$. The result is independent of scalar choices. Define $c_X(a,b)$ to be its multiplier on $e_{o_i}$, whose target index is $z=[a,b]o_i$, using $[a,b]=aba^{-1}b^{-1}$. Every point occurs, since $S_i$ is transitive and the commutator theorem applies coordinatewise.

Any ordinary comparison conjugates the two permutation groups, their intrinsic subgroups $S_i$ and thus $G_0$. Its linear maps conjugate the projective actions and hence their linear commutators. With target origin $\pi o_i$ this gives

$$
             \frac{t_z}{t_{o_i}}
                =\frac{c_Y(\pi a\pi^{-1},\pi b\pi^{-1})}{c_X(a,b)}
                    \qquad(z=[a,b]o_i).                          \tag{4}
$$

In fact comparing the two compositions on $e_{o_i}$ gives $c_X(a,b)t_z$ and $t_{o_i}c_Y(\pi a\pi^{-1},\pi b\pi^{-1})$. This identity is the reason projective data suffice.


## 5. Transporting tables without enumerating factor permutations

First consider colors on **all subsets** of an $h$-element set, with allowed bijections given by a permutation coset on the $h$ points. There is a deterministic $2^{O(h)}$ procedure, up to a polynomial in the input length, for all color matches as a coset or emptiness. We spell out the needed subset recursion. Use [Babai's coset intersection algorithm](https://arxiv.org/abs/1512.03547) only on degree $h$, which costs $2^{O(h)}$ even with the earlier subexponential bound cited there. Use standard [permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for generator reduction, stabilizers, orbits and membership. When using an intersection decision test, its coset is recovered by fixing successive point images, repeating at each level of a point stabilizer chain to recover transversal elements.

Tabulate states $(A,R;B,T)$ with disjoint $A,R$ on the source and disjoint $B,T$ on the target. A state asks for the members $f$ of the original coset mapping $A$ onto $B$ and $R$ onto $T$ such that

$$
       \operatorname{col}_X(A\cup U)=\operatorname{col}_Y(B\cup fU)
                                  \qquad(U\subseteq R).
$$

Each state is a coset if nonempty, since after one match the remaining choices are the automorphisms of the indicated source data in the source group. Reject unequal respective sizes. For $R$ empty intersect with the set mapping constraint and check the one color. Otherwise fix $x\in R$. For each $y\in T$ intersect $f(x)=y$ with the two states

$$
 (A,R-\{x\};B,T-\{y\}),\qquad
 (A\cup\{x\},R-\{x\};B\cup\{y\},T-\{y\}).
$$

They check the subsets omitting and containing $x$. The union over $y$ is exactly the state. Keep one representative and generate the source subgroup by the successful source subgroups and the relative representatives. There are at most $9^h$ states. Start the requested comparison at $A=B=\varnothing$ with the full remaining sets.

Now suppose the groups $S_i^X,S_i^Y$ are known. We want all conjugating maps preserving additional data. Choose each source origin once and try all target origins. A pointed bijection conjugating the actions gives an isomorphism $\alpha_i:S_i^X\to S_i^Y$. Conversely the formula

$$
                           g o_i\longmapsto \alpha_i(g)o'_i          \tag{5}
$$

gives such a bijection exactly when $\alpha_i$ sends the source point stabilizer onto the target point stabilizer. Encode this condition by a two-color table on group elements. Any relations on points can be pulled back to group elements by using **all** representatives $g$ for the point $g o_i$. We will also use tables indexed directly by group elements.

By minimal normality an isomorphism of these products permutes isomorphic factors and applies an internal isomorphism at each. Identify all copies of a simple type with one explicit table chosen from the two inputs. Given two tables we find all isomorphisms by finding a generating pair in the first and trying all possible images in the second. Traverse the first group by the pair, propagate the proposed images, and check bijectivity and the multiplication table. This gives at most $|T|^2$ choices for each factor of type $T$. Check equality of type multiplicities. Enumerate only the internal maps in the common models, at most $\prod_i |S_i|^2$ trials. Relabel the source coordinates by the chosen maps. What remains is an unrestricted shuffle of equal-type factors within each named set, acting simultaneously in every table.

Encode each group element in a table index by concatenating one binary block of length $\lceil\log_2 |T|\rceil$ per simple factor of type $T$. A tuple is encoded by concatenating its words. Give unused encodings a special color. The shuffles now act by permuting bit positions, so a word is exactly a subset of these positions. The total number $h$ of bit positions needed is $O(\log N)$ for input length $N$ in the following uses.

* One group word needs at most $2\log_2 |S_i|$ bits. A fixed number of words per named set suffices for stabilizer and commutator tests, as well as for any individual bounded-arity relational table.
* For a tensor table use a fixed number of words **per occurrence**. Then $\sum_j\log_2|S_{i(j)}|\le c'\sum_j\log_2 n_{i(j)}\le c'\log_2 N$ for a fixed $c'\ge\max(c,1)$ by density. Singleton slots cost zero bits. Arrows use only two occurrences.

Include one additional position per factor to record its permutation faithfully. Tables can use a common set of positions by allocating disjoint positions for all fixed tensor and auxiliary tables, with the simultaneous shuffles on all occurrences. For a varying number of bounded-arity relations, reuse positions for the same sequence of named sets. Outside the relevant positions the color ignores the other bits. Apply the subset procedure successively within the surviving coset. The result for this trial is therefore computable in polynomial time. The shuffles of a surviving coset yield a coset on points by (5). Indeed a representative gives a pointed isomorphism, and relative shuffles, transported back through the chosen identifications, give automorphisms fixing the point stabilizers setwise. Formula (5) on those automorphisms is a homomorphism. Evaluating it on generators suffices.

For relational structures put all actual relation colors into these tables. Every returned map is an isomorphism. Every isomorphism occurs, since it must transport the intrinsic subgroups. We next specify the tensor tables.


## 6. Tensor tables for the ordinary comparison coset

First compare support and arrow incidence. For each space compare colors on quadruples $(a,b,a',b')$ of group elements. Where $[a,b]o_i=[a',b']o_i$ use the color

$$
                         c_X(a,b)/c_X(a',b')
$$

and use a separate symbol otherwise. Use the corresponding target rule. By (4) these are necessary tests. They ensure that the right side of (4) is a function $d_z$ of the point alone for a surviving trial and map. In particular $d_{o_i}=1$ by the identity pair.

For each nonzero tensor row or arrow, decorate **each occurrence** $z_j$ by a pair $(a_j,b_j)$ reaching it from its origin by a commutator. Use all such decorations. These are tables indexed by two group words per occurrence since the pairs themselves specify the points. Give inactive entries, including non-arrows in an arrow table, a separate symbol. Use the normalized row label

$$
                  B_X(R,\mathcal D)
                       =a_X(R)\prod_j c_X(a_j,b_j)^{-e_j}.
$$

Classify rows by tensor name or by the space of an arrow. For each such type $u$, put $w_{ui}=\sum_{j\colon i(j)=i} e_j$. This is constant on the type. Equations (3) and (4) require, for the transported decoration,

$$
       \frac{B_Y(\pi R,\alpha\mathcal D)}{B_X(R,\mathcal D)}
                 =D_u,\qquad D_u=\prod_i\lambda_i^{w_{ui}},
                 \qquad \lambda_i=t_{o_i}.                       \tag{6}
$$

For each nonempty type fix one active decorated source record. Try every ratio of a target value of that type to this source value. Empty types must agree and require no constant. Since the number of types is fixed, the total list of candidate vectors $(D_u)$ has polynomial size. Check the equations for existence of the $\lambda_i$ by Section 4, retaining the full arrow types. For each successful trial require exact equality of target labels with the source labels multiplied by the corresponding $D_u$, using Section 5. Section 4 supplies ordinary comparable field colors throughout.

These tests suffice. For any surviving map choose any solution of (6) for the $\lambda_i$ and put $t_z=\lambda_i d_z$ in space $i$. Substituting the definitions in (6) gives (3) on every row. Thus all returned permutations actually admit lifts. Conversely every ordinary comparison passes in some trial by (4) and (6). The union of the returned cosets is therefore the ordinary permutation comparison coset, possibly empty. On nonemptiness merge them by the representative and relative-generator rule of Section 5. There is no counting of trials as comparisons.

## 7. Certifying fullness and obtaining both decisions

We now remove the supply of $S_i$ and $G$. On a single object guess a subgroup $H$ on the disjoint union of the named sets and candidate groups $A_i$ on the individual sets. Use unique subgroup encodings. In a fixed point order, for each prefix pointwise stabilizer give for every possible image of the next point the lexicographically least permutation attaining it, marking absent images. The entries generate the group by successive transversal decomposition. Recompute the encoding from the generated group and require equality. A least member of a permutation coset is found by successively taking the least possible point image and restricting to its fiber by orbit and stabilizer operations.

Check the following in order.

1. Each generator of $H$ is a genuine automorphism on the named sets, using (3) for tensor permutations. This gives $H\le G$. Compute its projections $H_i$.
2. Verify the specified order, transitivity, inclusion and normality of $A_i$ in $H_i$. For the separate regular alternative require $H_i=A_i$ regular. Require the asserted simple product form. All $A_i$ have polynomial order, so their full tables are available after the order check. The minimal normal subgroups are the inclusion-minimal nontrivial normal closures of individual elements. Compute these, test each for simple nonabelian structure by the same closure method internally, and check pairwise commutation, generation and equality of the product of orders with the group order. Check any required type equalities by the two-generator table test. For (1) require trivial centralizer in $H_i$. The centralizer of a transitive group in the symmetric group can be listed by trying every image of the origin and propagating by equivariance, checking each resulting permutation. Filter by membership in $H_i$.
3. In the tensor case verify the scalar hypothesis. List $H_0=H\cap\prod_i A_i$ by enumeration of the product and membership. Require surjectivity to every $A_i$. Compute the projective actions using the first available preimages in $H_0$.
4. Run the self-comparison of Sections 5–6 with these candidate subgroups and data. Require every returned coset to be contained in $H$ by testing a representative and its source generators.

On the promises, after step 2 Lemma 3 gives $A_i=S_i$ for every $i$. In step 3 all the projective actions computed on $H_0$ coincide with the true actions because the latter are independent of preimages in $G_0$ and $H_0\le G_0$. Thus the self-comparison in step 4 covers **all of $G$**, even though $H$ was only known to be a subgroup. It forces $H=G$. Conversely the true data pass. The encodings are unique, all searches over small alternatives are deterministic enumerations, and complete field factorizations are uniquely specified by sorting the monic irreducibles with multiplicities and checking irreducibility and product. All verifier loops can be stopped at the polynomial bounds on the promised sizes.

Recover on the two sides independently. For relations the comparison count is zero for emptiness and otherwise $|G|$ on the source. For tensors apply [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md) starting with the full ordinary permutation comparison coset obtained above. This extra step uses only permutation group operations and field and integer arithmetic. In particular it does not require another string comparison. It includes the frame determinant ratios and signs, tests the determinant discrepancy by a homomorphism on the feasible source group, and restricts to the required fiber or returns zero. Multiply the resulting permutation count by the product of the prime-to-$p$ parts of the Smith entries of the **unsaturated** scalar matrix including arrow and requested determinant rows. The arrow block has full column rank, so this is the number of geometric scalar choices per feasible permutation.

For intrinsic lines these are the actual rational comparisons by the Frobenius equations. For corrected Frobenius use exactly the connected-group conversion of Compression, Section 5, from the aligned count to the rational count, also for the requested determinant equations. Apply the same procedure on a single input with homogeneous prescriptions for stabilizer orders. In both cases there is one successful computation even at zero. Testing its output for positivity or for zero proves Theorems 1 and 2. $\square$


## 8. An unbounded number of tensors and hidden examples

**Corollary 4.** Theorem 2 continues to hold for any number of explicitly given dense tensors on a fixed number $k_0$ of named spaces.

**Proof.** Use one table at a time in Section 5, representing the current shuffle coset on the factors. For the next table induce that action on its bit positions and retain the extra faithful positions for the factors. After the comparison restrict the resulting coset to the faithful positions. This allows changing the bit positions for the next table without adding up the arities.

For the choices in (6), treat the nonempty coefficient types first. Each has an explicit polynomial list of possible $D_u$. Pick a rational row basis of the weight vectors $(w_{ui})$ from these types. Let its size be $b\le k_0$. Enumerate all choices of the values on those $b$ rows. Choose a nonsingular $b$-column minor of this basis matrix and let $m$ be its absolute determinant, with $m=1$ in rank zero. Then $m\le b!N^b$. For every coefficient weight row $w$, the row $mw$ is an integral combination of the basis rows, by Cramer's rule.

For fixed basis values extend the vector of candidate values one type at a time by its list, immediately discarding vectors inconsistent with any common $\lambda$ on the types processed, using Smith form. Deduplicate by actual field equality. At each stage the number of surviving distinct vectors is at most $m^b$. Indeed the lattice generated by the processed weight rows lies between the basis lattice $B$ and $m^{-1}B$. Relative to any one successful choice of values, every other choice gives by its ratios a character of the processed lattice modulo $B$. That group has order at most $m^b$, and a character determines all ratios. In rank zero all values are forced to be one. Finally try the at most $k_0$ arrow types and impose joint feasibility. In particular the binary size of $q$ enters the Smith calculation without a bound polynomial in $q$ on the number of trials. All earlier arguments now apply. $\square$

For concrete families let $T$ be any nonabelian finite simple group and $L=T^a$ for any $a\ge1$. On $\Omega=L$ take the relation

$$
                           z=x y^{-1} w .
$$

Its automorphism group consists of all left translations followed by group automorphisms. Indeed translation preserves the relation, and once the identity is fixed the specialization $y=1$ enforces multiplication. It contains the normal product of the left and right translations, of order $|\Omega|^2$ by centerlessness. The centralizer of this product is trivial because the centralizer of the left translations consists of right translations. Coordinate permutations give orbits of size at least $a$ on the $2a$ factors. Thus the theorem allows arbitrarily many factors with no given group coordinates. The action on factors can contain a full symmetric group of unbounded degree.

For a direct tensor example take a space $V$ with basis indexed by $\Omega$. Specify the diagonal projector on $V^{\otimes 2}$ keeping exactly the basis pairs with equal entries, the vector with all coordinates one, and the diagonal projector on $V^{\otimes 4}$ keeping exactly the displayed relation. Endomorphisms are tensors with dual slots. Allow arbitrary simultaneous change of basis on the named space. In arbitrary coordinates let $U$ be the image of the first projector. The algebra

$$
                    \{A\in\operatorname{End}(V):(A\otimes I)U\subseteq U\}
$$

is obtained by linear equations and is exactly the diagonal algebra in the hidden basis, by applying $A\otimes I$ to every equal pair. Its simultaneous eigenlines are intrinsic and recovered by successive eigenspace refinements with sorted factorizations. The vector fixes all scales in the original bases. Every permutation preserving the relation works, and the second projector forces preservation of the relation. This realizes the hypotheses of the direct theorem over every finite field.

For **single concise three-tensors** use [Single concise three-tensors with hidden coordinates, Theorem 1](../TensorComparisonWithLargeSmithFactors/Hidden.md). Apply its encoding to any relational class of Theorem 1 above. Its unique structural recovery in arbitrary independent bases and its count formulas transfer the structural count to the rational GL and SL counts on the encoded class over every explicitly presented finite field. Here the group conditions are checked mathematically on the decoded structures. There is no assertion that the encoded tensor's own permutation projections satisfy (1).


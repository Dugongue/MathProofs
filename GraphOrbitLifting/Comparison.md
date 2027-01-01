# Removing nonabelian simple factors from graph comparison

Let $X,Y$ be finite simple graphs, optionally with named colors. Supply generators of the individual factors of subgroups
$$
             E=\prod_{i\in I} T_i\le\operatorname{Aut}(X),
             \qquad F=\prod_{j\in J} U_j\le\operatorname{Aut}(Y),
$$
where the factors are nonabelian simple and the products are internal direct products. An empty product is allowed. Denote by $\mathcal I(X,E;Y,F)$ the graph isomorphisms $f$ with $fEf^{-1}=F$.

**Theorem 1.** In deterministic polynomial time on the pair, one can construct two graphs $Q_X,Q_Y$ such that
$$
       \operatorname{Iso}(Q_X,Q_Y)
                \ \longleftrightarrow\ \mathcal I(X,E;Y,F)/E
$$
bijectively, where the quotient means identification up to precomposition by $E$. The correspondence respects composition, and one can project an original map or lift a quotient map in polynomial time. In particular
$$
          \operatorname{Aut}(Q_X)\cong
               N_{\operatorname{Aut}(X)}(E)/E .
$$
No restriction is placed on the centralizer of $E$, on permutations of equal factors, on the number of vertex orbits, or on the projections of the point stabilizers. If $E$ is normal and the full group generators are supplied, so are computable generators of the full quotient group. The shared choices of model data may depend on both inputs.

For example, with exact groups supplied, if the full automorphism groups are direct products of nonabelian simple groups, this is a reduction to comparison of **rigid graphs**. We prove further consequences below.

## 1. Local coordinates and their cost

For each simple type appearing on either side choose a common model $T$ with a fixed ordered generating list. Use identifications $j_i:T\to T_i$, the group $A_T=\operatorname{Out}(T)$ and representatives $s_T(a)\in\operatorname{Aut}(T)$ for $a\in A_T$, with $s_T(1)=1$. Omit the type subscript when clear. For $t\in T$ put $\iota(t)(x)=txt^{-1}$. A representative function need not be a homomorphism.

We use the [simple group data procedure](../GraphSimpleFactors/Transport.md#2-simple-group-data), based on [Kantor, Luks and Mark, Theorem 6.2](https://darkwing.uoregon.edu/~kantor/PAPERS/klmFINAL.pdf#page=35) and [Luks and Miyazaki, Proposition 3.18 and Corollary 3.19](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=16). The identifications, outer classes and representatives are accessible on generators. In particular one can recognize an inner automorphism and find its unique inducing element in polynomial time. In a faithful permutation model of the automorphism group, express it as a straight-line program in the inner generators by constructive membership and evaluate that program on the original generators. The center is trivial. The same test against each representative computes outer multiplication. We give the graphs common labels for equal types, generator indices and outer elements, without naming individual factors in the graph.

For an orbit $B=Ex$, let $I(B)$ be the indices of factors moving $x$. This is independent of $x$ in $B$ by normality of the individual factors in $E$. The inactive factors fix $B$ pointwise. We will use
$$
             2^{|I(B)|}\le |B|,\qquad
             \prod_{i\in I(B)} |A_{T_i}|\le |B|^{O(1)} .           \tag{1}
$$
Here is the argument of [Activity, Lemma 1](../GraphSimpleFactors/Activity.md). Work only with active factors and let $D$ be the point stabilizer in their product. Write $P$ for the indices where $D$ projects properly, $L$ for the other indices, $E_S=\prod_{i\in S}T_i$ and $D_S$ for projection. Then
$$
    |B|=[E_P:D_P]\,[E_L:D_L]\,[D_L:D\cap E_L].
$$
The first term is at least the product of $d_i=[T_i:D_{\{i\}}]$ for $i\in P$. Each $T_i$ acts faithfully on $d_i$ points, so $|\operatorname{Out}(T_i)|=O(\log |T_i|)\le d_i^{O(1)}$ by the simple-group bound used by Luks and Miyazaki.

The subdirect product $D_L$ is a product of full diagonals on disjoint sets of isomorphic factors. To see this, project away one coordinate. The kernel in that simple coordinate is normal in it. A full kernel splits off the coordinate, and a trivial one makes the coordinate the image of a surjection from the previous product of diagonals. Exactly one diagonal factor can have nontrivial image, giving an isomorphism. This proves the description by induction. A diagonal on $h\ge2$ factors of type $T$ contributes $|T|^{h-1}$ to the second index, enough for both bounds in (1). The normal subgroup $D\cap E_L$ of $D_L$ is a product of diagonal factors. It contains no singleton factor by activity. Thus each singleton costs $|T|$ in the third index, proving (1).

## 2. The graph with coordinate labels

Use colored objects and relations of bounded arity for the moment. We describe the source. Use primes for the analogous target data.

* Give each factor a vertex colored by type. Attach to it a set of vertices indexed by $a\in A_T$. On the latter record the color $a^{-1}b$ on each ordered pair $(a,b)$ at that factor. Thus the allowed bijections between such sets are exactly left multiplications. The elements $a$ themselves are not individual colors.
* Give each orbit $B$ one vertex, linked to its active factors. For each local choice $\lambda=(\lambda_i)_{i\in I(B)}$ of one outer label per active factor add a copy vertex attached to $B$ and to those chosen label vertices. Attach to it vertices $x_\lambda$ for $x\in B$, retaining the original vertex colors. Use separate roles throughout. In particular a fixed vertex has one copy.
* In every copy record for each active $i$ and each generator $z$ of its type model the relation on the factor vertex and an ordered pair of point vertices
$$
                 (i,x_\lambda,(j_i(s(\lambda_i)(z))x)_\lambda),
$$
with the generator index as a relation name.
* Between any two point vertices $x_\lambda,y_\mu$ record the original adjacency bit when the choices agree at every common active index of their two orbits. Allow two points in the same copy. Distinguish absence of this relation from a recorded zero.

Finally join the copies of a given orbit by the following directed relations. For two choices differing in just the coordinate $i$, put $a=\lambda_i$, $b=\mu_i$ and compute the unique $k(a,b)\in T$ such that
$$
          \iota(k(a,b))=s(a)s(a^{-1}b)s(b)^{-1}.                \tag{2}
$$
This is inner by taking outer classes. Record, with a fresh relation name, the triples
$$
                  (i,x_\mu,(j_i(k(a,b))x)_\lambda).
$$
These relations ensure that changing a label cannot introduce a new independent permutation of the copy. In particular they do not require any splitting of the automorphism extension.

The size and work are polynomial by (1). The product of outer orders over **all** factors can be superpolynomial. Global choices below will be used for correctness or made once, never enumerated.

## 3. Projecting a comparison

Let $f\in\mathcal I(X,E;Y,F)$. Conjugation permutes the simple factors since they are the minimal normal subgroups of the product. Write $\pi$ for this permutation of indices. The induced automorphism of the common model on factor $i$ is
$$
                      \alpha_i=(j'_{\pi(i)})^{-1}c_f j_i,
$$
where $c_f$ means conjugation. Write $d_i$ for its outer class, using this notation locally from now on. Send label $a$ at $i$ to $d_i a$ at $\pi(i)$, giving transported choices $\lambda'$. Define $u_i(a)\in T$ uniquely by
$$
                     \alpha_i s(a)=\iota(u_i(a))s(d_i a).
$$
Send orbit and copy vertices by $B\mapsto fB$ and $\lambda\mapsto\lambda'$. On point vertices use
$$
           x_\lambda\longmapsto
           \left(
              \left(\prod_{i\in I(B)}
                j'_{\pi(i)}(u_i(\lambda_i)^{-1})\right) f(x)
           \right)_{\lambda'}.                                \tag{3}
$$
These adjustments give exactly the generator relations of the target. For a recorded adjacency pair the adjustments agree at each common index. Their union is one element of $F$, since any factor active at only one endpoint fixes the other. Thus the bit is preserved. The transitions in (2) are preserved by the identity
$$
             k(d_i a,d_i b)=u_i(a)^{-1}\alpha_i(k(a,b))u_i(b).
$$
Indeed substituting (2) and the definition of $u_i$ into the two inner automorphisms gives equality, and the model is centerless. This proves that (3) gives a comparison of the encodings.

Projection respects composition. For successive model maps $\alpha,\beta$ with outer classes $d,e$ the correction for $\beta\alpha$ at $a$ equals $\beta(u_\alpha(a))u_\beta(da)$ by its defining identity. Taking inverses gives the composite of (3). For a member of $E$ the induced factor maps are inner and (3) cancels them, including on orbits with inactive factors. Hence projection is constant on the stated cosets.

## 4. Lifting and uniqueness

Given an encoded isomorphism, read off the factor permutation $\pi$ and the left multipliers $d_i$. Select label $1$ on every source factor. For every orbit this selects one copy. The induced map of their points, forgetting the copy labels on the target, is an original bijection $g$. The image uses the single compatible global choice $d_i$ at target positions $\pi(i)$, so every pair is tested for adjacency. The generator relations on all active orbits, together with the inactivity on the rest, give
$$
                    c_g j_i = j'_{\pi(i)}s(d_i).
$$
Thus $g$ conjugates the prescribed products. In (3) for $g$, each $u_i(1)$ is the identity. Its projection agrees with the given encoded isomorphism on the selected copies and on all factor, label, orbit and copy vertices.

For a fixed orbit the graph of local choices joined by changes in one coordinate is connected. Each transition between adjacent copies is a specified bijection, so agreement on the selected copy forces agreement everywhere. This shows surjectivity of projection even for products with large centralizers. If the projection of $f$ is the identity, all $d_i=1$ and $\pi$ is the identity. On the all-identity copies equation (3) then shows $f$ equals the action of the single product $\prod_i j_i(u_i(1))$. Hence the kernel is exactly $E$. Taking differences proves the claimed bijection. The projection formula on input generators gives generators for the quotient whenever the starting normalizer is known.

For conversion to uncolored simple graphs see also [Rigid, Section 5](../GraphPrimitiveLifting/Rigid.md). Give every distinct relation tuple a vertex colored by relation and value, joined via separate slot vertices colored by slot to its entries. Keep the roles disjoint. Encode a vertex of color number $a\ge1$ by attaching three pendant paths of lengths $1,2,a+2$ to it. Original vertices have degree at least three and new ones have degree at most two. The lengths recover the colors. Both conversions extend comparisons uniquely, so they preserve the exact kernel statement. This completes the proof of Theorem 1.

## 5. Consequences for full groups

For $K=\operatorname{Aut}(X)$ supplied by generators, let $E$ be the product of its nonabelian minimal normal subgroups. This is characteristic and its individual simple factors can be found in polynomial time. Here are details to avoid assuming a full list of minimal normal subgroups of an arbitrary permutation group.

Use [Kantor and Luks, problem P15(i) and Section 9](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=7) for the socle. Its derived subgroup is precisely $E$, since the abelian part commutes with the nonabelian direct factors. In a direct product of nonabelian simple groups any normal subgroup is a product of factors, by taking commutators with each individual factor. The same holds for subnormal subgroups by induction along a subnormal chain. Thus the consecutive terms of a composition series of $E$ are nested subproducts differing by one factor. For a step $B<A$ recover that factor as $C_A(B)$ using the normal subgroup centralizer algorithm, problem P6(i) of the same reference. This gives the required generators even when $E$ is far from transitive.

Apply Theorem 1 simultaneously to these two characteristic products. Every comparison conjugates them, so the quotient graphs are isomorphic exactly when the original graphs are. The projection of each supplied generator gives a generator image for the next stage. This works without any assumption that the solvable radical is trivial.

**Corollary 2.** Let $h$ be any fixed nonnegative integer. For each group define
$$
    K^{[0]}=K,\qquad
    K^{[i+1]}=K^{[i]}/\operatorname{Soc}(K^{[i]})' .
$$
With exact full groups supplied, comparison reduces deterministically in polynomial time to comparison with the exact groups $K^{[h]}$ supplied in faithful graph actions. Every successful comparison lifts in polynomial time. In particular if $K^{[h]}=1$ on both sides the resulting graphs are rigid.

This follows by $h$ applications. For fixed $h$ a composition of these size bounds is polynomial. At a trivial product one can keep the graph unchanged when this holds on both sides. A trivial and a nontrivial characteristic product on opposite sides directly exclude isomorphism, or one can apply the construction to both as stated.

One can also end with any of the packet tests in [Descent, Sections 1–2](../GraphPrimitiveLifting/Descent.md) on the final graph actions. For example, the final groups can have arbitrarily large bases if each packet has a bounded base in its own action. The packet conditions are conditions on the actual outputs. They are not inferred from the abstract group quotient.

**The role of a negative certificate.** On the exact-group promise of Corollary 2 with trivial final groups, comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$ if and only if rigid graph nonisomorphism has a promise $\mathsf{UP}$ verifier. For sufficiency use the constructed rigid pair, with its unique positive map and the hypothetical negative certificate. For necessity give trivial group generators on rigid inputs. This does not supply the negative verifier.

To use this reduction without input generators, the [two-pin descent](../GraphPrimitiveLifting/Descent.md) can insert the quotient procedure at **each** comparison where the full groups of the pinned graphs are already known. For a precise sufficient condition, fix $h$ and require that for every individualization of vertices of either input the resulting full group has trivial $h$th quotient. The groups of those graphs need not be supplied. Starting with all vertices pinned, to release $i$ after releasing the higher indices, test the ordered extra pins $(i,z)$ against $(y,i)$ for each $z,y>i$, retaining all pins below $i$. Both test groups are obtained from the known group fixing through $i$, by fixing $z$ or $y$. The quotient pairs are rigid by the condition. Rigid comparison gives a map on success by further pinning of the rigid outputs and successive image tests, and a lift gives the original witness. Every attainable $y$ occurs by taking $z$ to be the preimage of $i$. These witnesses and the known stabilizer generate the group fixing through $i-1$. The final unpinned comparison also gives a rigid pair. Thus this promise has a smart polynomial-time reduction to rigid graph isomorphism. The condition here concerns all the specified stabilizers. A nonabelian simple group alone need not satisfy it after pinning.


## 6. Iteration without a height bound

Call a finite group *anabelian* if it has no abelian composition factors. This includes the trivial group.

**Theorem 3.** With the full groups supplied, graph comparison reduces in deterministic polynomial time to comparison with the full groups supplied and **abelian socles**. The new groups are the terminal quotients of the sequences in Corollary 2, with generators in faithful graph actions. Every comparison lifts in polynomial time. For anabelian full groups of arbitrary height this gives a reduction to rigid graph comparison. All the implications involving trivial final groups in Section 5 hold with the constant-height condition replaced by anabelianity.

Use colored relational structures of arity at most three until the final conversion of Section 4. At each step regard all existing objects as points. Retain factor and label vertices as new objects. Replace orbit and copy vertices by two equivalence relations on the new point copies, for membership in the same old orbit and membership in the same copy of that orbit. Link each point copy directly to its chosen labels. Thus the two omitted kinds of vertices with their incidence are exactly recoverable as equivalence classes, including on fixed points. Copy every old relation to tuples of point copies whose labels are compatible, meaning that at each index present in more than one entry the chosen values coincide. On compatible tuples use the old relation on the underlying entries. Formula (3) preserves this because the adjustments for the whole tuple combine to a single group element. A selection by a global choice retains all original relations as before. Use fresh relation and role names for each step. Hence the proof in Sections 1–4 still applies, with the same kernel and lifting statements. We must bound the multiplication of copies along a path through all the steps.

### 6.1. A weight estimate

For a finite group $U$ put
$$
          w(U)=\sum_{T}\log_2|\operatorname{Out}(T)| ,
$$
summing over its nonabelian composition factors with multiplicities. This is nonnegative and additive on extensions by Jordan–Hölder. It is $O(\log |U|)$ by the simple-group bound in Section 1.

For every subgroup $P\le S_q$ we have $w(P)\le c(q-1)$ for $q\ge1$, with an absolute $c$. For primitive $P$ use [Maróti, Theorem 1.1](https://www.renyi.hu/~maroti/primitive.pdf#page=2). The small order and Mathieu cases follow from $\log |P|=O(1+\log^2 q)$. In the alternating product case there is a normal subgroup $\operatorname{Alt}(\ell)^s$, $\ell\ge5$, with quotient of order at most $2^s s!$ and $q\ge\ell^s$. Its weight is $O(s\log\ell)$ even by the general outer bound, and $\log(2^s s!)=O(q)$. Increase $c$ for the bounded degrees. For an intransitive group use the action on one orbit and the kernel on the rest. For an imprimitive transitive group with $t$ blocks of size $b$, the kernel lies in $S_b^t$. Successively projecting and taking kernels bounds its weight by $tc(b-1)$ by induction. The quotient adds at most $c(t-1)$, as required. The case $q=1$ is immediate.

Consequently if $A$ is a transitive direct product of nonabelian simple groups on a set $R$ of size $m$ in a faithful action, then every subgroup $P$ of $N_{\operatorname{Sym}(R)}(A)/A$ satisfies
$$
                          w(P)=O(\log m).                       \tag{4}
$$
Indeed the kernel of the map to $\operatorname{Out}(A)$ has size at most $m$, as the centralizer of a transitive group acts freely. An outer automorphism of $A$ induces a permutation of its $q$ simple factors, with kernel the product of their outer groups. By (1) the product has polynomial order in $m$ and $q\le\log_2 m$. Apply the preceding estimate to the permutation image and the order bound to the two kernels. For $m=1$ the claim holds directly.

### 6.2. Descendants of one point

Start at any step, with current full group $K$ and a point $x$ in an orbit of size $v$. Follow any sequence $x_0=x,x_1,\ldots,x_h$ in which each point is one of the copies of its predecessor. Write
$$
      1=N_0\le\cdots\le N_h\trianglelefteq K,\qquad
      E_j=N_{j+1}/N_j\trianglelefteq K/N_j
$$
for the successive kernels and the groups removed in these steps, all $N_j$ normal in $K$. The group at stage $j$ is $K/N_j$. Set
$$
  B_j=N_jx,\quad R_j=\{N_jy:y\in B_{j+1}\},\quad
  m_j=|R_j|,\qquad \prod_{j<h}m_j=|B_h|\le v .
$$
Every descendant at stage $j$ of the initial orbit maps equivariantly to its ancestral $N_j$-orbit. Indeed a step of (3) adjusts the image by an element of $E_j$, which disappears on passing to the next ancestral orbit. In particular $x_j$ maps to $B_j$.

The action of $E_j$ on $R_j$ is transitive. Separate its simple factors into those acting nontrivially there and those fixing $R_j$ pointwise. Call the products $A_j$ and $I_j$ respectively. The former acts faithfully, since every normal subgroup of a product of nonabelian simple groups is a subproduct. Every factor of $A_j$ moves $B_j$ by transitivity and normality in $E_j$, hence moves $x_j$. Its contribution together with the other factors of $A_j$ to the logarithm of the number of copies at this step is $w(A_j)=O(\log m_j)$ by (1). Let $U_j$ be the product of those factors of $I_j$ moving $x_j$. We claim
$$
                   \sum_{j<h} w(U_j)=O(\log v).                \tag{5}
$$

Put $S=K_x$, $C_j=S\cap N_j$, and let $D$ be the common kernel in $S$ of its actions on all the $R_j$. Each of these actions is defined since $S$ stabilizes every $B_j$. There is an identification
$$
           C_{j+1}/C_j=(A_j)_{B_j}\times I_j                  \tag{6}
$$
inside $E_j$. In fact a lift in $N_{j+1}$ of any element fixing $B_j$ can be multiplied by an element of $N_j$ to fix $x$.

We show inductively that $D$ fixes $x_j$. This holds at $j=0$. Write $\bar D$ for its image in $K/N_j$. Each element of $\bar D$ centralizes $A_j$. Conjugation preserves $E_j$ and its kernel on $R_j$, hence permutes the factors acting nontrivially there. It acts identically on their faithful joint image because $D$ fixes $R_j$ pointwise. For every simple factor $T$ of $U_j$, equation (6) shows that $T$ normalizes $\bar D$. Thus $\bar D\cap T=1$ by simplicity since $\bar D$ fixes $x_j$. If an element $d\in\bar D$ sends $T$ to another factor, then $dtd^{-1}t^{-1}\in\bar D$ for $t\in T$. Taking its commutator with an element of $T$ not commuting with $t$ gives a nonidentity element of $\bar D\cap T$, a contradiction for $t\ne1$. So $\bar D$ normalizes $T$, and the trivial intersection gives centralization. Now all active factors are centralized, so (3) fixes each copy of $x_j$. This proves the induction.

Compare two normal series in $S/D$. First use $C_jD/D$. In passing from (6) to $C_{j+1}D/C_jD$, one kills the image of $C_{j+1}\cap D$. This image projects trivially to $(A_j)_{B_j}$ since $D$ fixes $R_j$ pointwise. It projects trivially to $U_j$ by centralization and trivial centers. Hence
$$
          w(S/D)\ \ge\ \sum_{j<h}\big(w((A_j)_{B_j})+w(U_j)\big).
$$
Next let $L_j$ be the common kernel in $S$ on all $R_a$ with $a\ge j$. Then $L_h=S$ and $L_0=D$. The action of $L_{j+1}$ on $R_j$ fixes $B_j$, normalizes $A_j$ and contains $(A_j)_{B_j}$, since $C_{j+1}\le L_{j+1}$ and (6) applies. Its intersection with $A_j$ is therefore exactly $(A_j)_{B_j}$. Its quotient by that intersection is a subgroup of the normalizer quotient in (4). Thus
$$
      w(S/D)=\sum_{j<h}w(L_{j+1}/L_j)
             \ \le\ \sum_{j<h}\big(w((A_j)_{B_j})+O(\log m_j)\big).
$$
Cancellation gives (5). This comparison uses additivity on extensions throughout. It does not assume that weight is monotone on subgroups.

### 6.3. Total size and termination

The logarithm of the product of the copy counts along our path is $\sum_{j<h}(w(A_j)+w(U_j))=O(\log v)$. Hence there are at most $v^{O(1)}$ descendants of the point at any given later step. For example, assign mass one to the point and divide evenly among its copies at each step. Every descendant then has mass at least $v^{-O(1)}$.

Let $n$ be the original total vertex count. Each point begins either as an original vertex or as a fresh factor or label vertex. Across all steps the sum of the logarithms of the orders of the removed simple factors is $O(n\log(n+2))$, by the order of the starting groups. Each contributes one new factor vertex and $O(\log |T|)$ new labels. The orbit at birth of such a vertex is contained among the fresh vertices of that step by the roles. Thus both the total number of starting points and every birth orbit size are polynomial in $n$. The descendant estimate proves a uniform polynomial bound on the point set at every step.

Stop when both current socles have trivial derived group. If just one is trivial, the construction can use the empty product on that side. Every nonterminal step decreases at least one group order by a factor of at least two. The number of steps is polynomial. By bounded arity the relations also have polynomial size. Their names accumulate additively since each step retains the old names and introduces only polynomially many new ones for its coordinate data. Generators of each new group are images of the supplied generators. All data can therefore be produced in polynomial total time and comparisons lifted back through every step. Convert to ordinary graphs only at the end.

Each removed group has only nonabelian composition factors. Conversely a nontrivial group with only nonabelian composition factors has a nonabelian minimal normal subgroup. Thus the terminal group is trivial precisely for anabelian starting groups, proving Theorem 3. The output guarantee for general groups is an abelian socle. Such a group can still have nonabelian composition factors.

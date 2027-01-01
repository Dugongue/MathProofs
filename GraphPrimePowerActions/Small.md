# Small linearly primitive stabilizers and maximal subgroups of table groups

Let $n=p^d$ with $p$ prime and fix an integer $c\ge 1$. Call a linear group primitive if it acts irreducibly and preserves no nontrivial direct sum decomposition as an unordered family. All bounds below are deterministic and polynomial in $n$ for fixed $c$.

**Theorem.** There are algorithms for the following tasks.

1. List representatives, allowing repetitions, of all primitive $K\le {\rm GL}_d(p)$ with $|K|\le n^c$, up to linear conjugacy.
2. Given two such groups, list all their linear conjugators.
3. Given such $A$, list in the given coordinates every $X\le {\rm GL}_d(p)$ of order at most $n^c$ containing $A$ as a maximal proper subgroup.

Consequently, for graphs or explicit colored relations of fixed arity whose full group is primitive affine with a primitive linear part of order at most $n^c$, the full group is uniquely certifiable in polynomial time. Isomorphism on this promise belongs to ${\rm UP}\cap{\rm coUP}$. No coordinates, translation group or linear generators need be supplied. The order restriction in this theorem applies to the full linear part, and the third algorithm also works inside a larger unknown group up to the stated order limit.

We use classification results explicitly. There is no priority claim for the auxiliary table algorithms.

## 1. Maximal subgroups from a multiplication table

**Lemma.** All maximal proper subgroups of an arbitrary finite group $L$ of order $m$, given by its multiplication table, can be listed in deterministic time $m^{O(1)}$.

This is a table version of the method of lifting maximal subgroups across a chief factor. Useful background includes Eick and Hulpke, *Computing the maximal subgroups of a permutation group I*, and the permutation group algorithms of [Babai, Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/BabaiKLuks.pdf). We use the following quantitative theorems.

* Liebeck, Pyber and Shalev, [On a conjecture of G. E. Wall](https://www.ma.imperial.ac.uk/~mwl/WALL.PDF), give a polynomial bound on the number of maximal subgroups in terms of the order.
* A finite nonabelian simple group is two-generated. A maximal subgroup of an almost simple group has at most six generators by Burness, Liebeck and Shalev. See also [the sharper generation results](https://arxiv.org/abs/1807.05400).

**Proof.** Find a minimal nontrivial normal subgroup $N$ by taking an inclusion-minimal nontrivial normal closure of an element. Recurse once in $L/N$ for maximals containing $N$, stopping at the trivial group. Every other maximal $M$ satisfies $MN=L$. Discard the whole group as a candidate. Check each remaining proposed answer by adjoining each element outside the proposed subgroup in turn and testing generation. Tables permit subgroup generation and normalizer computations by direct searches.

If $N$ is elementary abelian, $M\cap N$ is normal in $L$, so $M$ is a complement. Conversely, a proper enlargement of a complement must meet $N$ nontrivially and then contains $N$ by the same normality argument. Thus every complement is maximal. Relative to arbitrary lifts of all quotient elements, the offsets in $N$ defining homomorphic sections satisfy linear equations over the prime field. The number of solutions is polynomial by the maximal subgroup bound, since each complement determines just one section.

Otherwise $N=\prod_{i=1}^t S_i$ with isomorphic nonabelian simple factors, permuted transitively by $L$ and hence by $M$. Write $s=|S_i|$. Find the factors as the minimal normal subgroups inside $N$, again using element closures. Isomorphisms between factors can be listed by propagating all possible images of a generating pair, in particular there are at most $s^2$ of them.

Set $W=M\cap N$. When $W\ne 1$, we have $M=N_L(W)$ by minimal normality of $N$ and maximality of $M$. We list possibilities for $W$.

* If all projections are full, $W$ is a product of diagonal subgroups on a partition of the factors. Indeed, project away the last factor and induct. The kernel inside that factor is either full or trivial. In the latter case a surjection from the preceding product of simple groups to the last simple group factors isomorphically through just one factor, since the factor images are commuting normal subgroups. The partition is $M$-invariant and $N$ fixes all indices, so the partition is $L$-invariant. In the transitive action of degree $t$, each such partition comes from an intermediate subgroup above a point stabilizer. Adjoin at most $\log_2 t$ coset representatives, as each strict enlargement at least doubles the order. This gives $t^{O(1+\log t)}=2^{O(t)}$ choices. Each partition costs at most $s^{2t}$ choices of diagonal identifications.
* Otherwise every projection $W_i$ is proper and nontrivial. The product of the projections is normalized by $M$, so its product with $M$ is a subgroup meeting $N$ precisely in that product of projections. Maximality gives $W=\prod W_i$. Write $A_i$ for the group induced on $S_i$ by the factor stabilizer in $L$ via conjugation, and $B_i$ for the corresponding image from $M$. Identify $S_i$ with its inner group. Then $A_i=S_i B_i$, and $B_i$ normalizes $W_i$. No proper subgroup strictly between $W_i$ and $S_i$ is $B_i$-invariant, since transporting such a subgroup by $M$ to the other factors gives a well-defined product contradicting maximality just as above. Therefore $B_i\cap S_i=W_i$, as $B_i$ cannot contain $S_i$. Any strict proper enlargement of $B_i$ in $A_i$ would have larger proper intersection with $S_i$, again impossible. Thus $B_i$ is maximal in the almost simple $A_i$. Try six generators per factor, at cost $s^{O(t)}$, and take the intersections with the inner groups.

It remains to list maximal complements when $W=1$. Put $Q=L/N$, let $Q_1$ stabilize the first factor, and write $\rho:Q_1\to{\rm Out}(S_1)$ for the prescribed outer action. A section $\sigma:Q\to L$ gives a homomorphism $\psi:Q_1\to{\rm Aut}(S_1)$ above $\rho$. For $R=\ker\rho$, the image $\psi(R)\le S_1$ is trivial or full. Otherwise it transports under $M=\sigma(Q)$ to a proper nontrivial product of subgroups normalized by $M$, contradicting maximality.

If $\psi(R)=1$, then $\psi(Q_1)$ complements $S_1$ in $A_1$ and is maximal there. Indeed, a strictly larger proper subgroup would intersect $S_1$ in a proper nontrivial subgroup invariant under $\psi(Q_1)$, giving the same contradiction. Enumerate six generators and lift $\rho$ uniquely through each such complement.

If $\psi(R)=S_1$, enumerate the epimorphisms $R\to S_1$. For a minimal normal subgroup of $R$, the maps killing it are obtained recursively in the quotient. Every other map restricts to an isomorphism from that subgroup onto $S_1$, by simplicity of the image and minimal normality in the source. Such a restriction determines the map uniquely by conjugation since $S_1$ is centerless. This is a single recursive chain with polynomial work per level. The resulting epimorphism determines $\psi$ uniquely by the same conjugation test, since the centralizer of the inner group in ${\rm Aut}(S_1)$ is trivial. Test every map obtained.

Choose $q_i\in Q$ carrying $1$ to $i$, with $q_1=1$. Try the isomorphisms $\tau_i:S_1\to S_i$ induced by $\sigma(q_i)$, at cost at most $s^{2t}$. The action of $\sigma(q)$ on $S_i$ must be

$$
\tau_{q i}\,\psi(q_{q i}^{-1}q q_i)\,\tau_i^{-1}.
$$

Among the lifts of a given $q$ this action on all factors determines at most one element, because $N$ has trivial center. Search the table and check the section and maximality. This avoids any assumption that the whole group $L$ acts faithfully on $N$. All costs are polynomial since $s^t\le m$, and the recursion for maximals itself has a single chain. This proves the lemma.

## 2. A structural bound for primitive linear groups

Take any primitive $K\le{\rm GL}_d(p)$. Let $D$ be the solvable radical of $K$, let $U$ be maximal by inclusion among abelian normal subgroups of $K$ in $D$, and put $Y=C_K(D)$. We have the following facts.

* $U$ is cyclic, with $K$ acting through powers of Frobenius, and $U\cap Y=Z(D)$.
* $UY/U$ is radical-free. Its socle $S$ is normal in $K/U$ and is a product of $t\le\log_2 d$ nonabelian simple groups $T_i$.
* $[K:UY]\le 2^{O(\log^4(d+2))}$ and $[UY/U:S]\le |{\rm Out}(S)|\le t!\prod_i O(\log |T_i|)$.

An empty product is allowed. In particular if $|K|\le n^c$, both the index of $S$ in $K/U$ and $|{\rm Out}(S)|$ are at most $2^{O_c(\log^4\log(4n))}$.

**Proof.** Restriction to any normal subgroup is homogeneous. The translates of a simple submodule span by irreducibility, so the restriction is semisimple, and the isotypic subspaces form a permuted direct sum. Applied to $U$, this shows that its matrix algebra is a finite field. Thus $U$ is cyclic and its conjugation action is by powers of Frobenius. Also $U$ contains $Z(D)$ by maximality.

Write $L=C_K(U)$ and $X=L\cap D$. Then $[K:L]\le d$ and $Z(X)=U$ by maximality. Starting with $F=U$, while $C_X(F)>U$ adjoin to $F$ the inverse image of a minimal nontrivial normal subgroup of $K/U$ in $C_X(F)/U$. This subgroup of the quotient is elementary abelian by solvability. At every step $F$ is normal in $K$, $Z(F)=U$ by maximality, and $F/U$ is abelian since the new subgroup centralizes the previous one. The intersection of $F$ with $C_X(F)$ is $U$, so the process strictly increases $F$ and ends with $C_X(F)=U$.

Over the field generated by $U$, representatives of $F/U$ are simultaneous eigenvectors for conjugation by $F$ in the matrix space, with scalar commutators as eigencharacters. Distinct representatives modulo $U$ have distinct characters since $Z(F)=U$. They are linearly independent, giving $|F/U|\le d^2$. In the action of $X$ on $F/U$, kernel elements act on $F$ by offsets in ${\rm Hom}(F/U,U)$, of size at most $|F/U|$ since $U$ is cyclic. Thus

$$
|X/U|\le w=d^2(d^2)^{\lceil\log_2(d^2)\rceil}.
$$

The same argument for $L$ acting on $X/U$ gives $[L:C_L(X)]\le w w^{\lceil\log_2 w\rceil}$, since offsets factor through the abelianization.

Put $Z=C_L(X)$ and choose $y\in D$ generating $D/X$ modulo $X$, of order $a\le d$ there. The map $\delta(z)=zyz^{-1}y^{-1}$ on $Z$ takes values in $X$ by normality of $D,L$, and centralizes $X$ since $y$ normalizes $X$. Hence it takes values in $U$ and is a homomorphism with kernel $Y$. In additive notation for $U$, if $\sigma$ is conjugation by $y$, then $\delta(U)=(1-\sigma)U$. The operator $1+\sigma+\cdots+\sigma^{a-1}$ kills the image of $\delta$ since $y^a\in X$. Thus $\delta(Z)/\delta(U)$ is cyclic of exponent dividing $a$, giving $[Z:UY]\le d$ and the desired index estimate.

The radical of $Y$ is characteristic in $Y$, hence normal in $K$ and contained in $Y\cap D=Z(D)$. This proves the radical-free assertion since $Z(D)$ itself is solvable and normal in $Y$. The socle of a finite radical-free group is a direct product of nonabelian simple groups with trivial centralizer. Indeed a nontrivial centralizer would contain a minimal normal subgroup and meet the socle nontrivially. Thus the quotient by the socle embeds in its outer automorphism group. The displayed bound on that group follows from the action permuting isomorphic factors and [Kohl's simple group bound](https://stefan-kohl.github.io/preprints/outbound.pdf).

Finally lift $S$ to its inverse image in $Y$. This is a central extension by $Z(D)$, normal in $K$. The inverse images of distinct $T_i$ commute, since their mutual commutators are central and therefore induce bihomomorphisms on the perfect factors. By homogeneity a simple constituent of the restriction over $\mathbb F_p$ is faithful. Over the algebraic closure its simple constituents are Frobenius conjugate with the same kernel, by the finite field matrix algebra description of a simple module. Pull one back to the direct product of the commuting inverse images. An absolutely simple module of a direct product is a tensor product of simple modules, since the radicals of the factor algebras act trivially and the semisimple quotients are products of full matrix algebras over the algebraic closure. Each tensor factor has dimension at least two by faithfulness on its nonabelian inverse image. Hence $2^t\le d$, as required.

## 3. Enumerating the small groups and their modules

Set $M=\lfloor n^c\rfloor$, and let $B$ bound the two quantities in the last sentence of the structural assertion, for groups of order at most $M$. For example one may take the ceiling of

$$
d^2 w^{1+\lceil\log_2 w\rceil}
\lfloor\log_2 d\rfloor!\,(2\lceil\log_2(2M)\rceil)^{\lfloor\log_2 d\rfloor}.
$$

Here we used Kohl's bound $2\log_2 |T_i|$. For every fixed $b$, $B^{O((1+\log B)^b)}=n^{O_{b,c}(1)}$.

We give some details of the enumeration, since a brute force choice of images for $\log M$ generators into a group of order $M$ would be too expensive.

**Simple groups.** We use the classification and the standard constructions and order formulas for simple groups, for instance Wilson, *The Finite Simple Groups*. All nonabelian simple groups of order at most $z$ can be produced as tables in $z^{O(1)}$ time with repetitions allowed. For alternating groups list even permutations. For classical groups of rank $r$ over parameter $q$, the matrix dimension is $O(r)$ over an extension of bounded degree and the order is $q^{\Omega(r^2)}$. Thus even listing the ambient matrices is polynomial in the order. Use the usual form equations, derived subgroups and central quotients. Exceptional types have bounded rank, with standard Chevalley constructions in bounded matrix dimension, including the fixed groups of the prescribed twists over extensions of bounded degree. Here again the field size is polynomial in the group order. One may generate the untwisted groups by their root elements, apply a twist on those generators and propagate to the table to find its fixed elements, taking the prescribed derived subgroups and central quotients. Finite exceptional cases can be included as constants. Finite fields in this range can be built by exhaustive irreducible polynomial search. The order formulas allow the parameters to be filtered before construction.

To list direct products of such simple groups of order at most $z$, guess the ordered sequence of lengths $\lceil\log_2 |T_i|\rceil$. Their sum is at most $2\log_2 z$, so there are polynomially many sequences and the product of the costs for one sequence is polynomial as well. For a product with $t$ factors the full automorphism list costs at most $t!\prod_i |T_i|^2$ trials by two-generation and permutation of the factors. For our large product $S$ we impose $t\le\log_2 d$, and for products of order at most $B$ even $B^{O(1+\log B)}$ is affordable.

**Abelian extensions.** For a finite group $Q$ and a fixed action on a finite abelian group $A$, extension classes with specified kernel and quotient are represented by $H^2(Q,A)$. In the cyclic and elementary abelian cases needed here, normalized cocycles and coboundaries are given by linear congruences and images of linear maps. Ordinary linear algebra or polynomial-time integer Smith normal form gives generators and membership tests. Traverse the quotient by these generators, retaining one representative per class, in time polynomial in the data and the number of classes. This also yields the extension table by the cocycle multiplication formula.

We record the bounds for $|Q|\le B$. For each prime $r$ take the $r$-part of the kernel and restrict to a Sylow $r$-subgroup of $Q$. This is injective on cohomology by restriction and corestriction, whose composite is multiplication by an index prime to $r$. An $r$-group of order $r^a$ has a presentation with $a$ generators and $O(a^2)$ relations. Induct through a normal subgroup of index $r$, adding one generator, its power and its conjugation relations with the preceding generators. For a fixed action, the values of the relations on lifts of the generators in an extension lie in $A_r^{O(a^2)}$. Changing the lifts adds a fixed linear image of $A_r^a$. Modulo that image the values determine the extension, since adjoining the kernel with its conjugation laws and these modified relations presents a group of order at most $|A_r|r^a$ surjecting onto the extension. The resulting injection is additive by the fiber product description of addition of extension classes. For cyclic $A_r$ the target quotient has at most $O(a^2)$ generators and the cohomology is killed by $r^a$, so its size is at most $r^{O(a^3)}$ even for arbitrarily large $|A_r|$. For elementary abelian $A$ of order at most $B$, the crude bound $|A|^{O(a^2)}$ suffices. Multiplication over primes gives in either case

$$
 |H^2(Q,A)|\le B^{O((1+\log B)^2)}.
$$

**Short quotients.** List every group of order at most $B$ up to repetitions, in $B^{O((1+\log B)^b)}$ time for some fixed $b$. Build extensions by a minimal normal subgroup, starting with the quotient already listed for a smaller order. A minimal normal subgroup is elementary abelian or a power of a nonabelian simple group. In the former case list all actions by trying images of at most $\log_2 B$ generators in the automorphism group, then use the abelian extension procedure. In the latter case the kernel $P$ is centerless. Each outer action determines the extension as the pullback

$$
 {\rm Aut}(P)\times_{{\rm Out}(P)} Q ,
$$

where $Q$ is the quotient. Indeed conjugation and projection give an injection by centerlessness, and the orders agree. Enumerate the outer actions by generator images and check the tables. All branching per step is bounded by $B^{O((1+\log B)^{b_0})}$ for an absolute $b_0$, and the depth is at most $\log_2 B$. We may keep redundant descriptions.

**Large models.** List $S$ as above, with $|S|\le M$, $t\le\log_2 d$, $|{\rm Out}(S)|\le B$. List a short quotient $Q$ of order at most $B$. The possible $L=K/U$ with normal subgroup $S$ and quotient $Q$ are again obtained by the centerless pullback. This uses only $|{\rm Out}(S)|^{O(1+\log B)}$ trials for the outer action. Discard models over the required order bound.

Try all cyclic $U$ of order at most $M$ prime to $p$ with $p$ of multiplicative order at most $d$ modulo $|U|$, including the trivial group separately. Since $S$ is perfect, its action on $U$ is trivial. The allowed actions of $L$ on $U$ factor through $Q$, and require at most $d^{O(1+\log B)}$ trials since their values lie in the Frobenius group.

For fixed $L,U$ and action, the kernel of restriction
$H^2(L,U)\to H^2(S,U)$ comes from $H^2(Q,U)$. In fact a splitting over $S$, when it exists, is unique by perfectness, hence its image is normal in the extension. Quotient by the image gives an extension of $Q$ by $U$ whose pullback recovers the original extension. Also $H^2(S,U)$ has order at most $\prod_i |\mathcal M(T_i)|$, where $\mathcal M$ denotes the Schur multiplier. This follows by the universal coefficient formula and the product formula for perfect groups. Equivalently, central extensions of a perfect group are obtained from its universal central extension by a homomorphism of the multiplier into the kernel, and a finite abelian group has at most its order many homomorphisms to a cyclic group. The simple group multiplier tables give $|\mathcal M(T)|\le |T|^{O(1)}$ uniformly, see Gorenstein, Lyons and Solomon, *The Classification of the Finite Simple Groups*, Number 3, Section 5.1. Thus $|H^2(L,U)|\le n^{O_c(1)}$. Run the abelian extension procedure directly on $L,U$ to obtain the desired models, discarding those above the order limit.

**Modules and primitivity.** Compute the semisimple quotient of the regular group algebra of each model over $\mathbb F_p$, with maps to the simple matrix factors. This is deterministic in time polynomial in the algebra dimension and $p$, by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), which states the characteristic-dependent derandomization. The natural column modules over the indicated extension fields, viewed over the prime field, give all simple modules. Keep faithful modules of dimension $d$.

For a table group acting on the space, irreducibility can also be checked by spanning each nonzero vector orbit. To check linear primitivity after irreducibility, list the maximal subgroups by Section 1. For each maximal subgroup span the orbit of each nonzero vector under it, then test whether the distinct translates of that span form a nontrivial direct sum decomposition. This detects every imprimitive action. Indeed, coarsen any permuted decomposition through a maximal subgroup above a summand stabilizer, grouping the summands in the corresponding blocks. The summands in the original and coarsened decompositions are permuted transitively by irreducibility. A coarsened summand is simple for its stabilizer, since translates of a proper nonzero invariant subspace would otherwise span a proper nonzero invariant subspace for the whole group. Hence one vector suffices. This finishes the first algorithm.

## 4. Conjugators and immediate overgroups

We show that all abstract isomorphisms between two groups from the theorem can be listed within the same time bound. In each group try every cyclic normal subgroup $U$ by its generator, and in $L=K/U$ every product $S$ of nonabelian minimal normal subgroups. Find these by element closures, with at most $\log_2 M$ such direct factors. A normal product of nonabelian simple groups as in Section 2 does occur here, since its simple factors split into orbits under conjugation, each orbit product being minimal normal. Keep candidates with at most $\log_2 d$ simple factors, $[L:S]\le B$, and cyclic conjugation image on $U$. These conditions are intrinsic to the groups with their chosen subgroups, so every isomorphism takes a successful choice to another one. No canonical choice is required.

For each pair of choices list isomorphisms on $S$ by matching the simple factors as in Section 3. Extend to $L$ by trying images of lifts of at most $\log_2 B$ generators of $L/S$. For each lift the image must induce the prescribed conjugation on the target $S'$. Thus the possible images lie in one coset of $C_{L'}(S')$, a group of order at most $B$ because $S'$ has trivial center. Filter by direct verification.

Try each isomorphism on the cyclic kernel. For compatible actions, extensions of the two specified maps on kernel and quotient to isomorphisms of the original groups solve linear congruences for the offsets of arbitrary sections. The differences of two solutions are crossed homomorphisms $L\to U'$. On the kernel of the cyclic action they are ordinary homomorphisms, giving at most $|L|$ choices by abelianization and cyclicity of the target. One value on a lift of a generator of the action image determines the remaining values by the crossed homomorphism law. Hence there are at most $|L||U'|$ solutions and all can be listed by linear congruences.

For each abstract isomorphism, a linear intertwiner is determined by the image of one nonzero vector since the source is irreducible. Try all $n$ images, propagate on a basis from the orbit and verify. This gives all linear conjugators.

Finally, if $A<X$ is maximal and $A$ is linearly primitive, $X$ is linearly primitive as well. For each model of $X$ from Section 3 list its maximal subgroups and check their primitivity. For every primitive one list the linear conjugators carrying it to $A$. Applying them to the model of $X$ and checking the resulting groups gives precisely the desired immediate overgroups in actual coordinates.

## 5. Unique full group verification and comparison

For an input on $n$ vertices guess the sorted list of all elements of a proposed group $H$ of order at most $n^{c+1}$. Use a unique encoding and check the table and preservation of the input. Require a regular normal elementary abelian subgroup $V_H$ such that the point stabilizer in $H$ acts linearly primitively on $V_H$ and has order at most $n^c$. More precisely, use the conjugation action of $H_0$ for the least vertex $0$. Such a subgroup is minimal normal and self-centralizing, because the centralizer of an abelian regular group in the symmetric group is itself. Thus it is the unique minimal normal subgroup and can be found by the element closure test. Choose a basis deterministically and identify each vertex with the translation carrying $0$ to it.

On the promise, write the full group as $G=V\rtimes K$. Then $V_H=V$. Indeed $V_H$ is a $p$-group acting by conjugation on $V$, so it fixes some nonidentity element of $V$ by orbit counting. This element centralizes $V_H$, hence belongs to it. The intersection $V_H\cap V$ is normal in $H$, and minimal normality gives equality by the common order $n$.

In these coordinates $A=H_0$ is a subgroup of $K=G_0$. If proper, a minimal strict overgroup of $A$ inside $K$ occurs in the third list of the theorem. Reject whenever an enumerated strict overgroup preserves the given input. This test rejects every proper candidate and never rejects the full group. There is exactly one successful guess. All internal enumeration, including redundant model choices, is deterministic.

For two promised inputs recover both groups in this way. Every isomorphism must conjugate their unique translation subgroups. After composing with a target translation it fixes the chosen origin, hence is linear in the recovered coordinates. It must conjugate the two point stabilizers. Use Section 4 to list and test all such maps, restoring target translations if the whole isomorphism set is wanted. Deciding emptiness or nonemptiness on the unique surviving branch proves both unambiguous bounds. The one-vertex case is direct.

# Recovering the socle when its orbits have size a power of two

Let $X$ be vertex-transitive with radical-free full group $G$, let $N=\operatorname{Soc}G$, and write $P=\operatorname{Orb}N$. Assume $|P|=d>1$ is specified by a fixed polynomial-time invariant rule, $8\nmid d$, and $n/d=2^a>1$. In the [prime case](README.md) no rule beyond arithmetic on $n$ is necessary.

We prove that a single product of alternating groups passes the structural tests below **and** has a transitive normalizer in the graph group. The [orbit-action procedure](OrbitAction.md) will certify enough transitivity and recompute that normalizer, under the additional condition there. No normalizer is supplied.

## 1. The form of the actual socle

Write $N=\prod_i T_i$ as a product of nonabelian simple groups. For $B=Nx$ let $I_B$ consist of the factors moving $x$ by some element. Each factor is normal in $N$, so activity is constant throughout $B$. Each individual orbit $T_i x$ has size dividing $|B|$, because all the $T_i$-orbits there have equal size.

For $i\in I_B$ the group $D_i=(T_i)_x$ has nontrivial index a power of two. By [Jones and Sezer, Theorems 1.1 and 6.1, Corollary 6.2 and Proposition 6.4](https://arxiv.org/pdf/2402.13672), using the [simple-group classification of prime-power indices](https://doi.org/10.1016/0021-8693(83)90190-4), the simple possibilities are the natural alternating action of degree $m_i=2^{e_i}\ge8$ and the projective line action of $\operatorname{PSL}_2(2^{e_i}-1)$ with $2^{e_i}-1$ a Mersenne prime greater than three. For each fixed simple group the indicated stabilizers form one conjugacy class, for this prime. In particular all its active actions can be identified with one common action of that very group. Both actions are doubly transitive, and $D_i$ is maximal and self-normalizing.

Let $D$ be the stabilizer in the product of the active factors. The projection of $D$ to $T_i$ normalizes $D_i=D\cap T_i$, so equals $D_i$. As $D$ contains their product, equality follows. Hence $B$ is the entire Cartesian product of one letter set of size $m_i$ for each $i\in I_B$. Use the common actions just chosen throughout. Different orbits may use the same set of factors.

A simultaneous permutation of the $i$-letters on **all** orbits using $i$, fixing everything else, preserves the graph. On any pair of vertices its effect agrees with that of an element of $T_i$ by double transitivity, including when just one vertex uses $i$. Thus this symmetric group lies in $G$. It centralizes the other factors, and conjugation permutes the simple factors of $N$, so it normalizes $T_i$. A nontrivial simple normal subgroup of $S_{m_i}$ here must be $A_{m_i}$. This excludes a strictly smaller projective action. The use of both vertices in this argument is essential.

## 2. The certificate and its tests

Guess a product $H$ by its sorted individual factor tables as in the [word convention](README.md#verification-conventions). Require that it has $d$ orbits of the specified size, and has precisely the product description of Section 1 on them, with natural alternating factors of degrees powers of two at least eight. No letters, identifications or orders are guessed.

Here is a direct test. For each proposed factor $U$ list the distinct subgroups $U_x$ for vertices moved by $U$. Compare subgroups by mutual membership of generators. Their set is the alphabet, ordered deterministically. On it require the conjugation action to be faithful with image the alternating group. At an active vertex take $U_x$ itself as the letter. On each $H$-orbit check that this gives a bijection to the full product on its active names. The action on the letters is automatic by conjugation and commutation. Test simultaneous transpositions of each alphabet on the graph. For the true factors the letters are exactly the distinct point stabilizers in the natural action.

Impose two further tests.

* For every $U$ make a graph whose vertices are its **individual nonsingleton $U$-orbits**. Join two if applying $U$ just on the first side fails to preserve their adjacency rectangle. Test on generators. The condition is symmetric by simultaneous invariance. Require this graph to be connected, allowing a single vertex.
* For every two proposed names having identical supports (sets of vertices moved by the respective groups), test the permutations of their joint alphabet. Reject if all transpositions of joint values act as graph automorphisms when applied identically throughout that support and extended by the identity elsewhere.

Both tests take polynomial time. The joint alphabet for a tested pair occurs in a vertex orbit, so has at most $n$ values.

For the truth the first test holds. Otherwise restrict a nonidentity letter permutation from $T_i$ to one component of its individual orbit graph. It preserves adjacency there by the original action and across the boundary by the definition of the components, including the fixed vertices. This graph automorphism must normalize $N$. Conjugation by it sends $T_i$ to a true factor preserving every individual $T_i$-orbit, acting on each as the full alternating group. The only possibility is $T_i$ itself, since different factors act on different coordinates. On a nonsingleton orbit outside the component it induces trivial conjugation, hence it centralizes $T_i$ by faithfulness there. On the chosen component the nonidentity permutation cannot centralize the natural alternating action. This is a contradiction.

For the second test observe that graph automorphisms send true product orbits to product orbits and permute their factor coordinates, with common relabelings across occurrences. Indeed they transport the individual point stabilizers used as letters. They therefore preserve Hamming distance within an orbit. Swapping two joint values differing only in the first coordinate can change distance one to distance two against a word differing only in the second. This proves that the truth passes.

## 3. Forcing the orbit partition before identifying the factors

Require evidence of a transitive subgroup of $G$ normalizing $H$. This will be supplied by actual lifts, with no independent choice of a transitive subgroup as witness. Its action on the true set $P$ is transitive. Since it normalizes $H$, the $H$-orbits on $P$ all have the same length $u$. The equivariant projection of vertices to $P$ shows that $u$ divides $2^a$. It divides $d$ as well. Thus $u\le4$. A perfect group has trivial image in a solvable group, so $H$ acts trivially on each such orbit. It follows that $H$ fixes every true cell setwise, and equality of orbit sizes gives

$$
                      \operatorname{Orb}H=P.
$$

For odd $d$ the divisibility argument already gives $u=1$. This step is why transitivity of some actual normalizing action must be verified even on a false proposal.

## 4. Ruling out a strict refinement of the coordinates

On a common cell $B$, every proposed simultaneous letter transposition fixes at least $3/4$ of the words. A graph automorphism preserving $B$ and moving any active true name there fixes at most $1/8$ of them. Indeed, on a nontrivial cycle of true positions all the letters of a fixed word on that cycle are determined by the first. Consequently the proposed transpositions fix all true names, since every name is active somewhere. Each acts on each true alphabet by one common relabeling throughout its support.

Equality on a single true coordinate in $B$ is now an invariant equivalence for a product of independent proposed alternating groups. Such an equivalence is equality on a subset of proposed coordinates. To see this, the stabilizer of the class of a word contains the product of the point stabilizers. Its projection in each coordinate is either the point stabilizer or the full group, by maximality. In the second case it contains the independent full factor by conjugating the independent point stabilizer, which is nontrivial and normally generates that factor. These projections thus describe the class and all its translates. This is the product argument used in [GraphPrimePowerActions, Section 4](../GraphPrimePowerActions/NonAffine.md#4-why-a-surviving-product-is-the-true-one).

For each true coordinate the corresponding subset of proposed coordinates determines its letter bijectively. All these subsets cover the proposed positions by joint injectivity. They are disjoint since the product of their alphabet sizes, counting multiplicity, equals $|B|$. So each active proposed name acts on exactly one true coordinate in $B$.

Fix a proposed factor $U$. Any nontrivial projection of $U$ to the letters of a true name $i$ acts on every cell using $i$. Thus two different names receiving nontrivial projections from $U$ must have disjoint supports. Retaining just one such projection gives graph automorphisms, by the simultaneous symmetric actions of Section 1. On its region these agree with $U$ and outside they are trivial. If there were two regions the first connectivity test would fail. Hence $U$ acts on exactly one true name, and their supports coincide.

The subset of proposed names describing each true letter is therefore the same throughout that letter's support. The bijections from the proposed subproduct to the true alphabet agree across cells. Indeed they intertwine the same actions, and their differences centralize the independent natural alternating actions on the subproduct. This centralizer is trivial since the stabilizer of a word fixes only that word. If any subset had at least two names, every simultaneous transposition of the joint values of two of them would be realized by the symmetric permutations of that true letter. The second test forbids this. All subsets are singletons, the alphabet sizes agree, and the alternating factors coincide. Thus $H=N$. $\square$

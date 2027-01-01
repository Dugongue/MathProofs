# Recovering odd-order translations by reversing pair orbits

A permutation group $L$ on $\Omega$ partitions $\Omega^2$ into orbits, called orbitals. Its $2$-closure $L^{(2)}$ consists of the permutations preserving each orbital. This definition makes $L\mapsto L^{(2)}$ monotone. Call a permutation a reverser if it sends every ordered pair into the orbital of the reversed pair. These definitions concern the action in question. A local action of a graph automorphism group need not be $2$-closed.

We use reversal to remove the extra cubic charge at a class of regular steps of [Combined](../GraphRadicalActions/Combined.md). The steps may be coupled by arbitrary relations. All logarithms are binary. The general result in [Recovery](Recovery.md) removes the extra charge by a different argument. The procedure here can list the actual translations at much lower local cost when the reversal orbit is small.

## 1. A local algorithm

Let $P$ be a transitive $p$-group of degree $b=p^d>1$, where $p$ is odd. Fix an origin $o$. A translation group means a regular elementary abelian subgroup $V$ normal in $P$. Put $D=P^{(2)}_o$.

**Proposition.** From generators of $P$ one can compute $D$ and, if one exists, an involutory reverser $j$ fixing $o$, in deterministic polynomial time in the permutation input. When there is no such involution there are no translation groups. Otherwise put
$$
                    a=[D:C_D(j)] .
$$
One can list every translation group in time polynomial in $a$ and the input. In particular there are at most $a$ translation groups. The algorithm admits an early cutoff after a specified number of distinct involutions.

### A coset for reversers

Take a maximal chain of $P$-invariant equivalences, viewed as a rooted tree from all points to singletons. Each node has $p$ children. Indeed the child action of the node stabilizer is transitive and primitive by maximality, since any intermediate partition transports across the nodes. A faithful primitive $p$-group is cyclic of order $p$ because a central subgroup of order $p$ has a nontrivial orbit partition and hence is transitive. One can build the chain by starting with the endpoints and repeatedly inserting any intermediate equivalence. Try adjoining one pair to the finer relation and closing under generators and equivalence, keeping only strict intermediate outcomes. If an intermediate equivalence exists this succeeds using a pair in that equivalence.

At a representative node at each level identify the children with $\mathbb F_p$ so the cyclic action is by translations, and use fixed $P$ transports to the other nodes. Every map of nodes induced by $P$ acts by translation on the corresponding children. A reverser preserves the tree because every invariant equivalence is symmetric and a union of orbitals. For two children with labels $s,t$, take points in them. The images under a reverser of these two points agree with the images of the reversed pair under one element of $P$. Consequently the difference of the two new child labels is the negative of the old difference. The local map therefore has form
$$
                            s\longmapsto -s+c .
$$
The same proof gives $s\mapsto s+c$ for a member of $P^{(2)}$.

Thus the $2$-closure lies in the iterated tree group of independent local translations, a $p$-group. The reversers lie in one coset obtained by negating every coordinate. Color ordered pairs by their orbitals using orbit traversal in $P$. Compare this table with its transpose in that coset, also marking $o$ on both sides. Use the tuple procedure of [Verification, Section 1](../GraphLocalActions/Verification.md). In brief, split the current coset at a node pair by its effect on the child pairs, giving at most $p^2$ pieces. Within each piece process child pairs successively, restricting to the transporters of their subtrees. Reassemble nonempty cosets by taking one representative, all source subgroup generators and differences relative to the representative, since a transporter is a coset. The number of calls at each tree pair is bounded by $(p^2)^d=b^2$ and the number of tree pairs is polynomial. This uses the [usual polynomial permutation algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). A self-comparison without negation computes $D$. Reversal gives the whole coset of reversers fixing $o$, or emptiness.

### Extracting involutions and translations

No off-diagonal orbital of $P$ is symmetric. Interchanging two points would require a permutation of even order. Thus a reverser $u$ cannot lie in $D$, and it normalizes $D$ and squares into $D$. If the coset is nonempty, $j=u^{|D|}$ is an involution in it. All involutions in $\langle D,u\rangle$ are conjugate under $D$ by Sylow conjugacy, since $D$ has odd order and index two and the involution itself can absorb the other coset. List the orbit of $j$ under the generators of $D$ by ordinary traversal, stopping at any imposed cutoff. In particular the amount of work can be small even if $D$ is large.

Each translation group $V$ gives an involution $j_V$ by negation in its coordinates with origin $o$. It reverses orbitals since translating the pair $(y,x)$ by $-x-y$ gives $(-x,-y)$. Write $P=V\rtimes P_o$ in these coordinates. Negation centralizes the linear stabilizer and inverts translations. Hence
$$
                         [P,j_V]=V.
$$
Indeed the commutators lie in $V$ and include its squares, which exhaust it. For each listed involution take the normal closure in $P$ of the commutators with the given generators, first checking that the involution normalizes $P$. For $j_V$ this produces $V$, since modulo this closure the involution commutes with every generator. Check elementary abelianity, regularity and normality directly. This proves the proposition.

One may also impose commutation with a supplied group $J_o$ when seeking only translation groups normal in $J\ge P$. Add the graphs of the permutations generating $J_o$ as named binary relations to both sides of both comparisons, without transposing those relations. The resulting $D$ is $P^{(2)}_o\cap C_{\operatorname{Sym}(\Omega)}(J_o)$. Negation for a required group still passes, and the coset and Sylow arguments are unchanged.

## 2. Bounds supplied by a larger action

Suppose that $P\le F$ and $F$ normalizes a translation group $V$ contained in $P$. In particular $F$ acts affinely in those coordinates. Then
$$
    a=[P^{(2)}_o:C_{P^{(2)}_o}(j_V)]
          \le [F^{(2)}_o:C_{F^{(2)}_o}(j_V)]
          \le [F^{(2)}:F].
$$
Here we use the original $D$ of Section 1. The first bound follows by inclusion of the two conjugacy orbits, and the second from $F_o$ centralizing negation and transitivity. No claim that $P$ is Sylow in $F$ is needed.

If $F^{(2)}$ normalizes $V$, then $a=1$. In particular this holds when $F$ itself is $2$-closed. Thus **at most one** elementary abelian regular subgroup of $P$ normal in $P$ exists in this situation, and the single-involution algorithm finds it. This also follows algebraically from the description of regular abelian groups by radical rings in [Caranti, Dalla Volta and Sala](https://arxiv.org/abs/math/0510166) in the following special case.

Indeed let $V'$ be another such subgroup, in coordinates of $V$. Its element sending zero to $x$ has form $y\mapsto x+y+B(x,y)$. Commutativity at zero makes $B$ symmetric bilinear. Its values lie in $V\cap V'$ by taking commutators with translations, since the groups normalize each other. This intersection corresponds to the subspace annihilating $B$. The map
$$
                      h(x)=x+\tfrac12 B(x,x)
$$
is a permutation with inverse given by subtracting the quadratic part. For a pair $(x,y)$ its image difference is $x-y+B((x+y)/2,x-y)$. The linear map $z\mapsto z+B((x+y)/2,z)$ belongs to $P_o$, by following the corresponding element of $V'$ by a translation. Thus a common element of $P$ takes $(x,y)$ to $(h(x),h(y))$. It follows that $h\in P^{(2)}_o$. If this latter group is affine, $h$ is linear, and polarization gives $B=0$. The reversal algorithm makes the uniqueness conclusion constructive.

## 3. Consequence for hidden intervals

Use the notation of [Combined, Theorem and Section 2](../GraphRadicalActions/Combined.md). In particular assume transitivity of the solvable radical $R$ of the full group $G$ and $W_2\le c\log(n+1)$. In one maximal $G$-invariant chain take the steps where the image of the radical stabilizer on the children is regular and the width $p_i^{d_i}$ has $d_i>1$. Write $F_i$ for the full induced group at such a step and $V_i$ for the regular translation group. Define
$$
 z_i=[(F_i^{(2)})_o:C_{(F_i^{(2)})_o}(j_{V_i})]
$$
at odd primes. These are parameters of the true action, never supplied to the algorithm.

**Theorem.** The recovery and two-sided comparison conclusions of Combined hold if, on one such chain,
$$
 \sum_{i:p_i=2}d_i^3+
 \sum_{i:p_i\text{ odd}}\min\{d_i^3\log p_i,\log z_i\}
                  \le a_0\log(n+1)
$$
for a fixed $a_0$. In particular when the regular steps in question are odd and their full local $2$-closures preserve the translations, the quadratic hypothesis alone suffices. More generally one can replace $z_i$ by $[F_i^{(2)}:F_i]$ and still have a sufficient condition.

**Proof.** Use the proposed transitive solvable group $T$, the list of maximal solvable groups containing it, and the generated $H$ of Combined. Its intersection and normality checks force $R\le T\le H\le G$. On a true maximal chain the local image $S$ of the $T$-stabilizer contains the true translations $V$ and normalizes them. Thus $P=O_p(S)$ contains $V$ and is transitive. In a proposed chain use the reversal option only at odd prime-power steps meeting the quadratic local order and cost checks of Combined and with this $P$ transitive. The local groups there are explicitly enumerable. One obtains $O_p(S)$ by generating with every element whose normal closure is a $p$-group.

At each such step offer the translation list from Section 1 in addition to the original alternatives. Charge the quadratic cost of an affine trial as before and also charge the actual number of involutions multiplicatively against the extra budget $(n+1)^{a_0}$. Equivalently the original cubic alternatives use factors $p_i^{d_i^3}$ in this budget. Truncate an individual orbit traversal above the budget, discarding only that alternative. There are only a constant number of types of alternatives per level and $O(\log n)$ levels. Hence the total work stays polynomial by the product bounds and the tuple intersection argument of Combined.

On the specified chain, use its original zero-extra-cost choices at nonregular and prime-degree steps. On remaining steps take the cheaper of the indicated options. Section 2 bounds the actual orbit sizes by $z_i$, so the hypothesis puts a simultaneous trial containing the full group within budget. The trial uses independent local affine groups on the tree and intersects with all original relations at once, preserving couplings between nodes. Thus $H=G$ is forced. The full table still passes, and comparison after recovery is unchanged, giving promise $\mathsf{UP}\cap\mathsf{coUP}$ and the exact comparison coset. $\square$

The $2$-closure hypothesis applies to an induced permutation action on children. It is not inferred from the original input being a graph. In characteristic two negation is the identity, so this argument gives no replacement for the corresponding cost there.

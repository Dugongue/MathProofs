# How many simultaneous symmetries recover a finite solution space?

Consider a finite group $G$ acting on a set $X$ of solutions and on a set $B$ of boundary values. The restriction map $X\to B$ is equivariant. Write $X_b$ for its fiber and $G_b$ for the stabilizer of $b$. All sets below are finite. A test of order $r$ counts solutions over a specified $b$ fixed by a tuple of at most $r$ specified elements of $G_b$. The empty tuple counts the whole fiber.

**Theorem 1.** For every integer $r\ge 1$, put
$$
 T_r=2\prod_{i=1}^r(1+2^i).
$$
If two systems over $B$ agree on all tests of order $r$ and every fiber of the first has size less than $T_r$, there is a $G$-equivariant bijection over $B$. This threshold is sharp even for a point boundary and an elementary abelian group. The first three thresholds are $6,30,270$.

The bijection survives any further gluing along the boundary. In particular, replacing a system at a port preserves both labeled solutions and symmetry classes in every larger system formed by equivariant matching at that port. The result concerns existence of a bijection. Finding it, listing the tests, and evaluating them may be expensive.

The proof for solvable groups uses elementary subgroup arguments. The general proof uses finite group generation results stated below. The fixed-point counts at subgroups are the classical *marks* of a finite group action. For background see [tom Dieck, Representation Theory, Chapter 5](https://ncatlab.org/nlab/files/tomDieckRepresentationTheory.pdf#page=69).

## What orbit counts already measure

Let $P\to B$ be any equivariant map. Gluing means taking $X\times_B P$ with the diagonal action. Its orbit count, as a function of $P$, determines exactly the tests of order one.

Indeed, each orbit of $P$ has the form $G/H$ with identity coset over some $b$ and $H\le G_b$. The glued orbit count for this orbit is the number of $H$-orbits in $X_b$, since one can translate the second coordinate to the identity coset and the residual group is $H$. Counting pairs of a point and a group element fixing it gives
$$
 |H|\cdot |H\backslash X_b|
   =\sum_{\substack{C\le H\\ C\ \mathrm{cyclic}}}
       \varphi(|C|)\,|X_b^C|,
$$
where $\varphi$ counts generators of a cyclic group. Taking $H$ cyclic recovers each cyclic mark by induction on its order. Conversely these marks give all the orbit counts by addition.

Thus ordinary orbit counts in all contexts recover the equivariant solution space when each fiber has at most five elements. Already at six elements, the Klein four group acting on itself together with two fixed points has the same cyclic marks as the union of its three coset spaces of size two. Their global fixed-point counts differ.

## A subgroup estimate

Write $d(K)$ for the minimum number of generators of a finite group $K$. Put $\mu_K(J)=\mu(J,K)$ for the Möbius function on its subgroup lattice, so
$$
 \sum_{J\ge I}\mu_K(J)=\mathbf 1_{I=K}.
$$
Use actual subgroups, including all conjugates. Define
$$
 t(K)=\tfrac12\sum_{J\le K}|\mu_K(J)|,\qquad
 f(d)=\tfrac12\prod_{i=0}^{d-1}(1+2^i).
$$
In particular $t(1)=f(0)=1/2$. For nontrivial $K$, $t(K)$ is also the total magnitude of the negative terms.

**Lemma.** If $d=d(K)\ge 1$, then $t(K)\ge f(d)$. If $K$ is perfect, meaning $K=[K,K]$, then $t(K)\ge 2f(d)$.

*Proof.* A nontrivial group has $t(K)\ge 1$ from the top term. For $d=2$ there are at least three maximal subgroups, as every element belongs to a proper cyclic subgroup and two proper subgroups cannot cover a group. Each maximal subgroup contributes $-1$. If $K$ is perfect, every maximal subgroup $M$ has index at least five since the symmetric group on four letters is solvable. Also $M$ is self-normalizing, since a normal maximal subgroup would have a nontrivial simple quotient with no proper nontrivial subgroup, hence cyclic of prime order. Its conjugacy class therefore has at least five members. Their union has size at most $1+[K:M](|M|-1)<|K|$, forcing a sixth maximal subgroup. This proves both bounds in the base cases.

Proceed by induction on group order with $d\ge 3$. Passing to a quotient cannot increase $t$, since retaining just the subgroups containing the kernel gives its entire Möbius sum. Perfectness passes to quotients. Thus one may assume that every proper quotient has fewer generators.

Suppose $D$ is a minimal nontrivial normal subgroup and is abelian. Write $c$ for its number of complements. Then
$$
 t(K)=(1+c)t(K/D).
$$
To see this, give each $J\ge D$ weight $\mu_{K/D}(J/D)$. For every complement $M$ give each $J\le M$ additional weight $-\mu_M(J)$. The sum over overgroups of $I$ is
$$
 \mathbf 1_{ID=K}-\#\{M\text{ complement of }D\mid I=M\}.
$$
If $ID=K$ and $I<K$, then $I\cap D$ is normalized by $I$ and by the abelian group $D$, hence trivial by minimality. So $I$ is a complement. This proves the defining identity for $\mu_K$. The first weights and complement weights have disjoint support. All complements containing a given $J$ give it the same weight, since projection identifies their intervals above $J$ with the interval above $JD/D$ in $K/D$. Thus there is no cancellation in the absolute sum.

A generating tuple in $K/D$ lifts to a supplement. If proper, it is a complement and adjoining one nonidentity element of $D$ generates $K$, by the same supplement argument. Hence $d(K/D)=d-1$. Every lift of a fixed generating tuple of length $d-1$ generates a complement. Each complement contains exactly one such lift. Consequently $c=|D|^{d-1}$, and induction gives the result in this case. This finishes the solvable case since a minimal nontrivial normal subgroup in a solvable group is abelian.

### The case with no abelian minimal normal subgroup

We use [Gareth Tracey, *Generating minimally transitive permutation groups*, Theorems 2.1–2.3 and Lemma 4.2](https://pure-oai.bham.ac.uk/ws/portalfiles/portal/147250649/mintransgens.pdf) and [Kohl's outer automorphism bound, as quoted by Bors, Giudici and Praeger before (4.8)](https://arxiv.org/pdf/1910.11781#page=59). We state the precise consequences used. For a finite group $K$ with $d\ge 3$ requiring more generators than every proper quotient, the crown theorem of Dalla Volta and Lucchini presents it as
$$
 K=L_k=\{(x_1,\ldots,x_k)\in L^k:x_1N=\cdots=x_kN\},\qquad k\ge2,
$$
where $L$ has a unique minimal nontrivial normal subgroup $N$. Each coordinate copy of $N$ is minimal normal in $K$, so here $N$ is nonabelian, of the form $S^a$ for a nonabelian finite simple group $S$. The projection to $L$ is a proper quotient, hence $d(L)\le d-1$. The cited generation criterion and estimates imply that $L_k$ can be generated by $d-1$ elements whenever
$$
 k\le\frac{53}{90}\frac{|N|^{d-1}}{a|N|\log_2|S|}.
$$
Indeed the conditional generation probability is at least $53/90$ and the automorphism factor in the denominator is at most $a|N||\operatorname{Out}(S)|\le a|N|\log_2|S|$.

It follows that
$$
 k>\frac{53}{90}\frac{|S|^{a(d-2)}}{a\log_2|S|}>4\cdot16^{d-3}.
$$
For the last inequality use $|S|\ge42$, $16^{a-1}\ge a$ and monotonicity of $x/\log_2 x$ for $x\ge42$, with $42/\log_2 42>7$. To verify the order bound, prime powers are excluded by the center theorem. Below $42$ the remaining composite orders other than $12,24,30,36$ all have a normal Sylow subgroup by applying the Sylow congruence and divisibility conditions to the largest prime divisor. At orders $12,24,36$ a Sylow subgroup has index at most four, giving an impossible faithful action in a solvable symmetric group. At order $30$ absence of normal Sylow subgroups would give six Sylow $5$-subgroups and ten Sylow $3$-subgroups, already accounting for more than $30$ elements.

Pair off $m=\lfloor k/2\rfloor$ disjoint pairs of coordinates and leave any remaining coordinate free. In each pair impose equality of coordinates, independently conjugating its second coordinate by an element of $N$. This gives $|N|^m$ different subgroups because $N$ is centerless. They are conjugate in $K$ to the subgroup $U$ given by untwisted equalities.

The interval from $U$ to $K$ is Boolean on the $m$ pairs. Indeed, if an overgroup contains a tuple unequal in some pair $(i,j)$, conjugation by that tuple takes the diagonal copy of $N$ supported there to a distinct copy. The coordinate ratio lies in $N$ and acts nontrivially on $N$ because its center is trivial. Multiplying a member of the conjugated copy by a suitable inverse diagonal element gives a nonidentity element supported at $j$ alone. The projection of $U$ to $j$ is $L$, so conjugates generate the entire $j$th copy of $N$ by minimality. This releases precisely that pair. Conversely the released copies together with $U$ generate all tuples satisfying the remaining equalities, by correcting the second coordinates independently. Thus every subgroup constructed above has Möbius value $(-1)^m$, by the binomial identity for a Boolean lattice.

We obtain $t(K)\ge16^{2\cdot16^{d-3}}/2\ge 2 f(d)$. The last inequality holds at $d=3$ and persists since increasing $d$ by one multiplies the left side by $16^{30\cdot16^{d-3}}$ and the right by $1+2^d$. This proves the lemma. $\square$

## Recovering witnesses and proving sharpness

Work first over a point. All subgroup marks determine a finite $G$-set up to equivariant bijection. In fact inversion of $|X^I|=\sum_{J\ge I}x_J$ gives the number $x_J$ of points with stabilizer exactly $J$. An orbit isomorphic to $G/J$ contributes $|N_G(J):J|$ such points, and the other orbit types contribute none.

If $X,Y$ are inequivalent, choose a smallest-order subgroup $H$ at which marks differ. Interchange the two sets so that $e=|X^H|-|Y^H|>0$. In the restricted $H$-actions every smaller mark agrees. Consequently the exact stabilizer differences in these actions are
$$
 x_J-y_J=e\,\mu_H(J).
$$
The total size of either set is at least $e\,t(H)$, by taking absolute values and using equality at the trivial subgroup. If $H$ is not perfect it has a quotient of prime order $p$. Its kernel $M$ is maximal with $\mu_H(M)=-1$. Points of stabilizer exactly $M$ come in orbits of size $p$, since $M$ is normal. Thus $p$ divides $e$. If $H$ is perfect we use the doubled bound of the lemma instead. Agreement on tests of order $r$ implies $d(H)\ge r+1$, so in both cases
$$
 |X|\ge2 f(d(H))\ge 2 f(r+1)=T_r.
$$
Over a boundary, apply this argument to each $G_b$-action for one $b$ per orbit in $B$. Translate the resulting fiber bijections by $G$. Equivariance under the stabilizer makes the definition independent of the translating element. Taking the product of this bijection with the identity on $P$ gives the assertion about gluing.

For sharpness take $G=\mathbb F_2^{r+1}$. For a subgroup $J$ of codimension $j$, its Möbius value is $(-1)^j2^{j(j-1)/2}$. Here is a derivation. Write $b(n,j)$ for the number of codimension $j$ subspaces in dimension $n$. Classifying by containment of a fixed line gives $b(n,j)=b(n-1,j)+2^{n-j}b(n-1,j-1)$, since a subspace missing the line projects onto a subspace of dimension $n-j$ and lifts as the graph of a linear map. Thus
$$
 \sum_j b(n,j)2^{j(j-1)/2}z^j=\prod_{i=0}^{n-1}(1+2^i z).
$$
Evaluation at $-1$ proves the Möbius identity on each quotient. Evaluation at $1$ gives $t(G)=f(r+1)$. In the signed sum
$$
 \sum_{J\le G}\frac{2\mu_G(J)}{[G:J]}[G/J]
$$
all coefficients are integers since $1+j(j-1)/2\ge j$. The positive and negative parts give two actual sets. Their stabilizer differences are $2\mu_G(J)$ because $G$ is abelian, hence all proper subgroup marks agree and the top marks differ by two. Both sets have size $2t(G)=T_r$. $\square$

## Realization in constraint systems

Suppose a symmetry acts on each variable domain separately, preserving the solution set. For a tuple $g_1,\ldots,g_s$ fixing a boundary value, pin that value and intersect each variable domain with the fixed sets of all $g_i$ acting there. The ordinary labeled solution count of the restricted instance is exactly the desired mark. Consequently a translation preserving these restricted counts through order $r$ transports the full equivariant solution set below $T_r$, even if solutions have nontrivial stabilizers. This applies whenever such unary restrictions are available. If symmetries permute variables, the corresponding tests require equations identifying different variables through the specified maps. The sharpness example already uses a single unrestricted variable.

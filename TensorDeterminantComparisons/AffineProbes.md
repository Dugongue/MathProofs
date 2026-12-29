# Affine determinant probes at prime powers

Consider deciding whether a profile $D$ of simultaneous comparisons meets a subgroup $H$ of a finite abelian group $V$. A nonempty profile is a coset $x+L$ in $V$. The empty profile always fails. For tensor applications over a fixed finite field $F$, take $V=C_m^r$ with $m=|F|-1$ using additive determinant coordinates on $r$ named spaces.

We extend the profile problem of *The determinant interval over every fixed finite field* to arbitrary offsets in every probe. These can make adaptive and nonadaptive tests very different. The lower bounds concern an explicit information model. The upper bounds use individual probes which are restrictions on the first determinant of a three-tensor comparison. The construction of *One three-tensor carrying three arbitrary determinant characters* realizes each over the original field. No disjunction inside a probe is needed for the upper bounds.

## 1. Probes and primary directions

A probe with target finite abelian $B$ permits an arbitrary finite disjunction of tests
$$
 b+\sum_i f_i(d_i)+\sum_j g_j(l_j)+h(w)=0\quad\text{in } B .
 \tag{1}
$$
Here the maps are homomorphisms, $d_i\in D$ and $l_j\in L$ vary independently, the offset $b$ is arbitrary, and $w$ varies in an auxiliary finite abelian group. Each branch uses at least one $d_i$ even if with zero coefficient. Consequently an empty input gives only negative answers. No information besides answers to probes is used.

Let $X=H^\perp$ in the character group of $V$ with values in $\mathbb Q/\mathbb Z$. For a prime $p$ write $X_p$ for its primary part. We call a cyclic subgroup of $X_p$ maximal if it is contained in no strictly larger cyclic subgroup there.

For any nonzero $\lambda\in X_p$ consider a positive and a negative profile
$$
 D_\lambda^+=\ker\lambda,\qquad D_\lambda^-=\lambda^{-1}(1/p).
$$
The latter is nonempty and has the same direction as the former. Define
$$
 S_\lambda=\sum_i f_i(\ker\lambda)+\sum_j g_j(\ker\lambda)+\operatorname{im}h,
 \qquad f=\sum_i f_i
$$
for a particular branch. It passes on these two profiles respectively when $b$ and $b+f(x_\lambda)$ belong to $S_\lambda$, where $\lambda(x_\lambda)=1/p$. The two membership tests differ only in the $p$-part.

**Separation lemma.** If the branch distinguishes the pair, then $\lambda\in f^*(B^*)$ where $B^*$ denotes the character group. Indeed $f(x_\lambda)\notin S_\lambda$. Take a character $\chi$ of $B$ killing $S_\lambda$ but nonzero on $f(x_\lambda)$. Then $\chi f=t\lambda$ for some integer $t$ since it kills $\ker\lambda$. Evaluating at $x_\lambda$ shows $p\nmid t$.

Thus if the exponent of $X$ does not divide the exponent of $B$, some pair remains indistinguishable even adaptively. For **single-branch** nonadaptive probes, arbitrary $B$, one recovers the exact answer by covering each $X_p$ by subgroups embeddable into $B_p$ and taking the largest cover count, with at least one probe. Indeed each probe's distinguishing characters belong to the single subgroup $X\cap f^*(B^*)$, which embeds into $B$ by finite abelian duality. The cover upper bound is recalled below.

## 2. Exact nonadaptive count with disjunctions

Suppose $B$ is cyclic and its order is divisible by the exponent of $X$. For each prime with $X_p\ne0$ let $N_p$ count the maximal cyclic subgroups of $X_p$. Put
$$
 N=\max(\{1\}\cup\{N_p:X_p\ne0\}).
$$

**Theorem 1.** The exact deterministic nonadaptive probe cost is $N$. With $s\ge1$ nonadaptive probes and no false negatives, the optimal worst-case probability of detecting a negative input is $\min(1,s/N)$.

For the upper bound take one generator of each maximal cyclic subgroup. At each prime pad the list by repetitions up to $N$ and combine the prime lists entry by entry, giving characters $\theta$ with values embeddable in $B$. Test whether $\theta(D)$ contains zero in each position. If $X=0$, use a single test for nonemptiness. The general subgroup cover mentioned earlier works by replacing each cyclic group by a subgroup $Y\le X$, testing zero in the evaluation quotient $Y^*$ using its embedding in $B$. Indeed if $D$ is nonempty and misses $H$, there is a primary character trivial on $H+L$ and nonzero on $x$, by character separation in the quotient. The evaluation for any subgroup covering that character fails. Selecting a uniform subset of $\min(s,N)$ tests proves the randomized lower guarantee.

Here is the effect of permitting arbitrary translations. Fix generators $\lambda,\mu$ of two distinct maximal cyclic subgroups at the same prime. A branch distinguishing the $\lambda$ pair is affirmative on **both** profiles of the $\mu$ pair. In fact $S_\lambda,S_\mu$ agree away from $p$ and are comparable by cyclicity at $p$. If $S_\mu\le S_\lambda$, the separating $\chi$ in Section 1 gives $t\lambda=\chi f\in\langle\mu\rangle$, impossible by maximality. Thus $S_\mu>S_\lambda$. Since $pf(x_\lambda)\in S_\lambda$, cyclicity implies $f(x_\lambda)\in S_\mu$, and acceptance on one of the $\lambda$ pair yields $b\in S_\mu$. Finally $f(x_\mu)\in S_\mu$, since otherwise the same separation argument at $\mu$ would force $S_\lambda>S_\mu$.

A distinguishing disjunction has some distinguishing branch. Therefore one probe distinguishes at most one listed pair per prime. This proves necessity, even with an arbitrary Boolean decision on the answers. For the randomized assertion choose a prime attaining $N$ if $X\ne0$. On each random tape at most $s$ of the $N$ pairs can have different transcripts. A tape accepting all positive profiles must then accept the negative partner of every undistinguished pair. Average over the pairs to conclude.

## 3. Multiple rounds

Let $V=C_{p^e}^r$ with $r\ge2$, $H=0$, and $B$ cyclic with $p^e$ dividing its order. Write
$$
 a=(p^r-1)/(p-1),\qquad b_0=p^{r-1},\qquad N=a b_0^{e-1}.
$$
This $N$ counts the maximal cyclic subgroups because they are generated by primitive vectors (those outside $pV^*$), and one divides the number of primitive vectors by $p^e-p^{e-1}$.

**Theorem 2.** If an exact deterministic procedure uses at most $s$ probes along any path in at most $R\ge1$ rounds, then
$$
 s\ge R\big((N+1)^{1/R}-1\big).
 \tag{2}
$$
Even with unlimited rounds one has
$$
 s\ge a+(e-1)(b_0-1).
 \tag{3}
$$
For $1\le R\le e$ put $u=\lceil e/R\rceil$. There is an $R$-round procedure using at most
$$
 r+R a\sum_{i=0}^{u-1} b_0^i
 \tag{4}
$$
probes, all single-branch. Thus for $R\mid e$ the bounds differ by at most an absolute constant factor, uniformly in the rank, prime and exponent. The one-round count is exactly $N$ by Theorem 1.

### Lower bounds

Arrange the primitive directions (cyclic subgroups of order $p^e$) as leaves of a tree. At level $i$ a node records their subgroup of order $p^i$. The root has $a$ children and each subsequent nonleaf has $b_0$. To see this use a unit coordinate to normalize the generator at the previous level, and lift the other $r-1$ coordinates by one digit freely. A cone is the set of leaves below a node.

On the positive profiles of these leaves the set of **negative probe replies** is a cone or empty. For one branch the non-$p$ parts are constant. On the $p$-part failure means $b$ does not lie in $S_\lambda$. If the projected offset is nonzero, take the largest subgroup $C$ of the cyclic $B_p$ missing it. Then failure means $S_{\lambda,p}\subseteq C$. Choose a character of $B_p$ with kernel $C$. Apart from the constant test on $\operatorname{im}h$, failure means that all composites of this character with the maps $f_i,g_j$ belong to $\langle\lambda\rangle$. Thus a single fixed subgroup must lie in that leaf. This gives an empty set or a cone. If the offset projects to zero the conclusion holds directly. Intersecting cones for the disjunction preserves the claim.

Hence $t$ simultaneous probes give at most $t+1$ answer patterns on positive profiles, since cones are nested or disjoint. Moreover they distinguish at most $t$ pairs directly. All other pairs follow their positive paths to the next round. If $M(R,s)$ is the maximum number of pairs that can be separated on any subset of the leaves with the stated budgets, then $M(0,s)=0$ and
$$
 M(R,s)+1\le\max_{0\le t\le s}(t+1)(M(R-1,s-t)+1).
$$
The arithmetic-geometric mean inequality gives (2).

For (3) start with all pairs at the root. Keep a union of complete subtrees of the children at the current node. While at least two children remain, any probe can be answered retaining both profiles of every leaf in all but at most one of these children. Indeed a distinguishing probe is affirmative on every other leaf pair. For a probe distinguishing none of the remaining pairs use the cone property. Once just one child remains continue there. This costs at least the number of children minus one at every level, and a final probe is needed for the last pair.

### Finding the hidden characters by layers

For nonempty $D=x+L$, let $Y=L^\perp\subseteq X$. One affine probe tests membership of $\mu\in X$ in $Y$ by asking if
$$
 \mu(d_1-d_2)=1/p,\qquad d_1,d_2\in D .
$$
Indeed a nontrivial subgroup of the primary character values contains $1/p$. A negative answer means membership.

Split $e$ into $R$ positive increments of size at most $u$. Initially the known subgroup is $Y[p^0]=0$, where square brackets denote torsion killed by the given power. If we know $A=Y[p^j]$, and the next increment is $h$, every member of $Y[p^{j+h}]$ maps into
$$
 Z=(X/A)[p^h].
$$
Conversely every representative in $X$ of an element of $Z$ is killed by $p^{j+h}$. Test one representative of one generator of every nonzero cyclic subgroup of $Z$ for membership in $Y$. Those lying in $Y$, together with $A$, generate $Y[p^{j+h}]$. The number of cyclic subgroups of order $p^i$ in $Z$ is at most $a b_0^{i-1}$ for $1\le i\le h$, by embedding $Z$ into $C_{p^h}^r$ and counting generators. This proves the per-round bound for all but the last round.

In the final round use the same representatives and at most $r$ generators of $A$, now asking for each whether its character image on $D$ contains zero. Accept if all answers are affirmative. Necessity is clear. If $D$ is nonempty these tests include enough members of $Y$ to generate $Y$. Every tested member of $Y$ takes a single value on $D$, hence vanishes throughout $D$ when the test passes. Thus $Y$ annihilates $x$, so $x\in L$. The final round is nonempty even when the earlier replies are all negative, since the representatives and the chosen generators together generate the nonzero $X$. It rejects the empty profile. This proves (4).

For tensor comparisons, translate these probes into one-character comparisons by measuring the appropriate product of determinant powers, using independent named systems for the copies and a fixed target offset for $1/p$. Only fixed groups are needed at a fixed field and rank. For $r=3$ the one-round cost grows as $p^{2(e-1)}(p^2+p+1)$ and the unrestricted adaptive cost is $\Theta(ep^2)$. These are bounds on the number of comparisons. There is no assertion that the tensor construction is polynomial in the bit length of a variable field size, or that the adaptive tests combine to a single ordinary decision.

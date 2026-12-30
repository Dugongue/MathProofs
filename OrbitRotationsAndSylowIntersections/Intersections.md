# One certificate from many Sylow subgroups

Let $K$ be the color-preserving automorphism group of a graph on $n\ge 2$ vertices. Fix a prime $p\le n$, and constants $c,b,t$ with $c,b\ge 1$ and $t\ge 0$. We use the [tree bounds and groups](Sylow.md) with parameter $c$. For a $p$-subgroup $D$ passing those bounds the group $M(D)$ is computable from $D$ and the graph, contains $N_K(D)$, and is contained in $K$. These constructions commute with conjugation by $K$.

**Theorem 4.** Assume a Sylow $p$-subgroup of $K$ satisfies the tree bounds. There is a polynomial verifier for the exact value $v_p(|K|)$ with the following properties.

* Every accepting word gives the correct value. The number of words is the index $[K:L(P)]$ defined below, for any Sylow $p$-subgroup $P$. This number is prime to $p$.
* In particular there is just one word under the following two conditions. The graph on Sylow $p$-subgroups joining distinct $S,T$ when $[S:S\cap T]\le b$ is connected. Among the intersections $D=S\cap T$ on its edges, require the tree bounds only when $D$ is the largest normal $p$-subgroup of $N_K(D)$.

The second condition can be weakened further. It suffices to test bounds at edge intersections for which $N_K(D)/D$ has a strongly $p$-embedded subgroup. A proper subgroup $H$ of a finite group $G$ is strongly $p$-embedded if $p$ divides $|H|$ and $p$ does not divide $|H\cap gHg^{-1}|$ for any $g\in G\setminus H$.

Neither the Sylow subgroups nor their graph are input. Setting $p=2$ and reducing the certified exponent modulo two gives the single bit with the very same witness count. The index formula can yield uniqueness even without the stated connectivity hypothesis.

## Which intersections can matter?

For a permutation group $A$, let $A^{(2)}$ be the permutations preserving each $A$-orbit on ordered pairs individually, with diagonal pairs included. Call $D\le P$ relatively closed in $P$ if $P\cap D^{(2)}=D$.

**Lemma 1.** If $P,Q$ are Sylow $p$-subgroups of $K$ then $P\cap Q$ is relatively closed in $P$.

We recall the [pair-orbit argument for $p$-groups](../NilpotentShiftKernels/Tower.md). Contain $Q$ in a Sylow $p$-subgroup $R$ of the symmetric group. Up to conjugacy $R$ has one block of size $p^i$ per occurrence of $p^i$ in the base-$p$ expansion of $n$. On such a block use words of length $i$ over $\mathbb F_p$, allowing independent translations of the next digit at each prefix. The exponent of $p$ in the order on this block is $(p^i-1)/(p-1)$, and the sum over blocks equals $\sum_{j\ge 1}\lfloor n/p^j\rfloor$. This proves the Sylow assertion. The diagonal orbitals distinguish the blocks. On each block the common prefix length of two different words and the directed difference of their first unequal digits are invariant. Preserving these forces the prefix tree and a translation at every node. Hence $R^{(2)}=R$ and $Q^{(2)}\le R$ by monotonicity. Thus $K\cap Q^{(2)}=Q$ by maximality. Now $(P\cap Q)^{(2)}\le Q^{(2)}$, giving the lemma.

## A polynomial list despite many abstract subgroups

**Lemma 2.** For a generated permutation $p$-group $P$ there is a polynomial-size list of subgroups of index at most $b$ which includes every relatively closed subgroup in that range. The list is equivariant under conjugation and takes polynomial time to construct for fixed $b$. Extra subgroups are allowed.

Start with $P$. At each current group $A$ include every maximal subgroup containing the pointwise stabilizer in $A$ of some ordered tuple of at most $2b!$ points. Keep only groups of index at most $b$ in $P$ and continue recursively. Include the starting group. For a tuple $z$ the choices are the preimages of hyperplanes of

$$
A/(\Phi(A)A_z).
$$

Indeed every maximal subgroup contains $\Phi(A)$ and has index $p$. This elementary abelian quotient has size at most $[A:A_z]\le n^{2b!}$. One may list its cosets by the generator action with subgroup membership tests, choose a vector space basis, and enumerate the kernels of all nonzero linear forms. There are polynomially many tuples and choices for fixed $b$, and depth at most $\lfloor\log_2 b\rfloor$. These rules as sets are independent of bases and generators.

For completeness let $D<A$ be relatively closed in $A$ with $[A:D]\le b$. Some ordered pair $\alpha$ has $D\alpha\ne A\alpha$, since otherwise $A\le D^{(2)}$. Put $U=\operatorname{core}_A(D)$, the kernel on the cosets of $D$. In $\bar A=A/U$ of size at most $b!$ let $B$ be the image of $A_\alpha$ and $\bar D=D/U$. The set $\bar D B$ is proper because $D A_\alpha\ne A$ and $U\le D$. Write $V$ for the intersection of all conjugates of $B$ in $\bar A$. Then $\bar D V$ is a proper subgroup as $V$ is normal and contained in $B$. Choose a maximal subgroup containing it and pull back to $A$. This gives a maximal subgroup containing $D$.

Concatenate the pairs $r\alpha$ over representatives $r$ of $A/U$. The image of the pointwise stabilizer of this tuple lies in $V$, so the selected maximal subgroup occurs on our list. Relative closedness of $D$ persists in every intermediate subgroup containing it. Repetition reaches $D$, proving completeness.

## The subgroup attached to a Sylow

For a Sylow $P$ take the list of Lemma 2 and adjoin every pointwise stabilizer in $P$ of an ordered tuple of at most $t$ vertices. Use the original graph colors for the tree bounds. Define

$$
L(P)=\langle M(D):D\text{ on this enlarged list satisfying the tree bounds}\rangle.
$$

The optional tuple groups need not have bounded index. All operations take polynomial time for fixed constants. Since $P$ itself passes, $P\le N_K(P)\le L(P)\le K$. Under conjugation by $k\in K$ the result for $kPk^{-1}$ is $kL(P)k^{-1}$. In particular **every Sylow subgroup $S$ of $K$ contained in $L(P)$ gives the same $L(S)=L(P)$**, by Sylow conjugacy within $L(P)$.

Guess a subgroup $H\le K$ by its unique table as in [Theorem 3](Sylow.md). Choose a Sylow $p$-subgroup $S$ of $H$ deterministically. Require the tree bounds for $S$, the Sylow test inside $K$, and $H=L(S)$. Output $v_p(|S|)$. There are no extra guesses. Soundness of the value holds even without the promise.

Every accepting table is for one of the groups $L(P)$ and every such group passes by the preceding observation. They form one conjugacy class. Also $L=L(P)$ is self-normalizing in $K$. If $k$ normalizes $L$, conjugate $kPk^{-1}$ back to $P$ by some $\ell\in L$. Then $\ell k\in N_K(P)\le L$, so $k\in L$. Consequently the word count is $[K:L]$, prime to $p$ since $L$ contains a Sylow.

## Why connectivity suffices

Call a Sylow inside if it is contained in $L=L(P)$, and outside otherwise. If any Sylow is outside, connectivity gives a crossing edge $S,T$ with $S$ inside and $T$ outside. Choose a crossing edge maximizing $|D|$ for $D=S\cap T$. No inside and outside Sylows can have larger intersection, since then they would also be adjacent. We first show that this particular $D$ has the special normalizer required above.

Put $N=N_K(D)$ and $H=N\cap L$. The proper-subgroup normalizer property gives

$$
D<N_S(D)\le H,\qquad D<N_T(D).
$$

If $N_T(D)$ were contained in $L$, a Sylow of $L$ containing it would have larger intersection with $T$. Thus $H<N$ and $p$ divides $|H/D|$.

Take $k\in N\setminus H$. Conjugation by $k$ takes every inside Sylow to an outside Sylow. Indeed if $R$ and $kRk^{-1}$ were both inside, some $\ell\in L$ would conjugate the latter to $R$, giving $\ell k\in N_K(R)\le L(R)=L$, impossible. Now if $(H\cap kHk^{-1})/D$ had order divisible by $p$, lift a subgroup of order $p$ to a $p$-group $U>D$ in $H\cap kHk^{-1}$. Put $U$ and $k^{-1}Uk$ in inside Sylows $R_1,R_2$ respectively. Then $R_1$ and the outside Sylow $kR_2k^{-1}$ share $U$, a contradiction. Thus $H/D$ is strongly $p$-embedded in $N/D$.

A group with a strongly $p$-embedded subgroup has trivial largest normal $p$-subgroup. Indeed a Sylow of the strongly embedded subgroup is Sylow in the whole group, since otherwise its normalizer in a larger $p$-group would furnish a forbidden conjugate intersection. A normal $p$-subgroup then lies in every conjugate of the strongly embedded subgroup. This proves that $D$ is the largest normal $p$-subgroup of $N$.

Consequently either stated hypothesis on bounds applies to $D$. By Lemmas 1 and 2 it occurs on the list for $S$, giving $N\le M(D)\le L(S)=L$. This contradicts $H<N$. The proof never assumes monotonicity of the tree bounds. The verifier need not recognize strong embedding or compute $N$.

Thus all Sylows lie in $L$. For any $k\in K$, conjugate $kPk^{-1}$ to $P$ inside $L$. The same normalizer argument as above gives $k\in L$. This proves uniqueness.

## Examples

* On $s$ disjoint triangles of distinct colors, each triangle monochromatic, $K=S_3^s$. At $p=2$ there are $3^s$ Sylow subgroups. Changing the chosen transposition in one coordinate gives an edge at $b=2$. On that coordinate the intersection fixes the three points. Elsewhere it still acts by one transposition per triangle. Bucket multiplicities are at most three and every nontrivial split has dimension one. Thus a single certificate handles exponentially many Sylows.
* For the natural $S_n$ take $p=2$ and $t=2$. The tuple terms alone give $L(P)=K$. In the binary model from Lemma 1, fixing two points individually leaves the full independent tree groups on the maximal untouched subtrees, together with the two fixed points. There is at most one untouched original tree per size and at most two new sibling subtrees per size along the two paths. Hence multiplicity is bounded even at size one. On a complete binary tree the Frattini split is the top split. Indeed $\Phi(A)A_v$ is normal, is contained in the kernel of the top swap, and contains the full group on the half opposite $v$. By conjugacy it contains both half groups, which generate that kernel. Recurse to get dimension one everywhere. Thus all the indicated bounds hold for a fixed $c$. For each pair $u,v$ the transposition exchanging them centralizes $P_{u,v}$ and belongs to $M(P_{u,v})$. These transpositions generate $S_n$.

These examples illustrate the witness count. Neither asserts a complexity lower bound for a different method.

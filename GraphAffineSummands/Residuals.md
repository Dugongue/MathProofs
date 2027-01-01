# Finding perfect residuals without knowing the normal subgroup

Write $D^\infty$ for the last term of the derived series of a finite group $D$. It is perfect and $D/D^\infty$ is solvable.

**Lemma 1.** Given generators of a permutation group $J$ of composition length $l$, and an index bound $b$, one can list a family of normal subgroups containing
$$
                B^\infty \quad\text{as a list entry for every }
                     B\trianglelefteq J,\quad [J:B]\le b.
$$
The running time is polynomial in the permutation input length, degree, $2^l$ and $b$. One can keep only perfect entries. In particular no bound on the number of normal subgroups of index at most $b$ is needed.

**Proof.** Compute a composition series $1=J_0\triangleleft J_1\triangleleft\cdots\triangleleft J_l=J$ by [Luks](https://ix.cs.uoregon.edu/~luks/compfac.pdf). For each $i$ take the normal closure $K_i=\langle J_i^J\rangle$. These groups form a series from $1$ to $J$ in which every term is normal in $J$. Compute a closure by adjoining conjugates of generators under generators of $J$ until the subgroup stops growing, compressing generators after each round. Each strict increase at least doubles the order.

Each $K_i/K_{i-1}$ is trivial, solvable, or a nonabelian minimal normal subgroup of $J/K_{i-1}$. Indeed, the image of $J_i$ in $J/K_{i-1}$ is subnormal and either trivial or simple, as it is a quotient of $J_i/J_{i-1}$. Its normal closure is $K_i/K_{i-1}$. To justify the assertion for a subnormal simple subgroup $S$ of a finite group $G$, induct on the length of a subnormal chain. For $S$ normal in $G$ the claim is immediate. Otherwise let $H$ be the penultimate term, normal in $G$. If $S$ has prime order $p$, its normal closure in $H$ is a $p$-group by induction. All conjugates of this closure lie in the largest normal $p$-subgroup of $H$, which is characteristic in $H$, proving the same claim in $G$. For nonabelian $S$, by induction its normal closure in $H$ is a minimal normal subgroup of $H$ and a direct product of conjugates of $S$. Distinct $G$-conjugates of that closure are distinct minimal normal subgroups of $H$, hence commute. They form a direct product since their centers are trivial. Thus the normal closure in $G$ is a direct product of copies of $S$ permuted transitively by $G$. It is minimal normal in $G$, since a normal subgroup of a product of nonabelian simple groups is a product of factors. For this last fact, a nontrivial projection yields nontrivial commutators with the corresponding factor, forcing the whole factor into the normal subgroup.

For each subset $I$ of the steps form the subgroup
$$
   C_I=\{g\in J: gxg^{-1}x^{-1}\in K_{i-1}
                       \text{ for every } x\in K_i,\ i\in I\}.
$$
It is normal in $J$, being the intersection of the kernels of the conjugation actions on the indicated factors. Test membership by checking the congruences on generators of each $K_i$. Traverse cosets of $C_I$ in $J$, abandoning the trial above $b$ cosets. Use Schreier generators for $C_I$ and return $C_I^\infty$, obtained by iterating normal closure of generator commutators to stabilization. Orders, membership and generator compression here use [standard permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

For the desired $B$ take $I$ to consist of the nonabelian minimal normal steps for which the images of $K_i,K_{i-1}$ in $J/B$ differ. At each such step $(B\cap K_i)K_{i-1}/K_{i-1}$ is normal in $J/K_{i-1}$ and proper in $K_i/K_{i-1}$, hence trivial. Since $B$ and $K_i$ are normal in $J$, we get $[B,K_i]\le B\cap K_i\le K_{i-1}$. Thus $B\le C_I$ and the index test succeeds. Intersect the image of $C_I$ in $J/B$ with the images of this normal series. Each retained step now gives a central factor, since $C_I$ acts trivially on $K_i/K_{i-1}$. Every omitted step gives a solvable factor, either a repetition or a subgroup of a quotient of a solvable group. Hence $C_I/B$ is solvable. Consequently $C_I^\infty\le B$, and being perfect it lies in $B^\infty$. The reverse inclusion follows from $B\le C_I$. $\square$

## Application to irreducible linear groups

Let $J\le \mathrm{GL}(V)$ be irreducible, $n=|V|=p^d$. Use its permutation action on the vectors. Its composition length is $O(\log n)$ by [Glasby, Praeger, Rosa and Verret, Theorem 1.4](https://arxiv.org/abs/1712.05520). Also there is an absolute $c_1$ such that the product $a(J)$ of the orders of the abelian composition factors, with multiplicities, satisfies
$$
                       a(J)\le n^{c_1}.
$$

Here is a derivation of the second bound. Take any maximum system for $J$ with $t$ summands of size $N$, $n=N^t$. The position group has abelian product at most $24^{(t-1)/3}$ by [Guralnick, Maróti and Pyber, Section 6](https://www.renyi.hu/~maroti/pyber19.pdf#page=13). For the position kernel $F$ use the primitive local groups $L_i$. If their order is at most $N^{c_0}$, then $|F|\le n^{c_0}$. Otherwise use the local normal layers $D_i$ of [Wide, Section 1](Wide.md). Intersect $F$ with $\prod_iD_i$ at index at most $n^5$. The intersection projects either centrally everywhere or onto each $D_i$. Modulo its intersection with the coordinate centers it is therefore trivial or a product of nonabelian simple diagonal groups. Its central kernel has order at most $N^{2t}=n^2$. Thus $a(F)\le n^7$ in this case. One may use $c_1=\max(c_0,7)+2$.

**Lemma 2.** Fix $u\ge1$. For $|J|>n^{c_1+u+1}$ one can list in deterministic polynomial time a family of normal subgroups $T$ with
$$
                 \dim_{\mathbb F_p}\operatorname{End}_T(V)\le d
$$
such that every normal subgroup of $J$ of index at most $n^u$ contains some listed $T$.

**Proof.** Apply Lemma 1 with $b=n^u$, keeping only entries of order greater than $n$. For every required $B$, the order of its solvable quotient $B/B^\infty$ is at most $a(J)$ by normality. Thus $|B^\infty|\ge |J|/(n^u a(J))>n$.

For any retained $T$ the restriction of $V$ is semisimple, since translates by $J$ of a simple $T$-submodule span $V$. The isotypic components are permuted transitively. Let there be $v$ such components, each consisting of $a$ copies of a simple module of dimension $m$ over its commuting field of order $p^f$. The parameters agree by transport. The faithful action embeds $T$ in a product of $v$ groups $\mathrm{GL}_m(p^f)$, one per simple type. Hence
$$
        p^{vf m^2}\ge |T|>p^{v f m a}=n,\qquad
        \dim_{\mathbb F_p}\operatorname{End}_T(V)=v f a^2<d.
$$
The dimension formula follows by Schur's lemma and the matrix description on each multiplicity space. This proves the result. $\square$

The point of Lemma 2 is the quantifier over **every** small-index normal subgroup. The list is computed from the proposal alone, before the appropriate system of the unknown overgroup is known.

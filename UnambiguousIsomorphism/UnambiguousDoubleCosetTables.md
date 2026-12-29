# Unambiguous double coset tables and graph isomorphism

This note gives a sufficient condition for unambiguous polynomial-time verification in terms of the **number of double cosets**. The index of the automorphism group can be exponential. The certificate uses two facts. A complete table of transitions proves coverage, and an exact sum of upper bounds on cell sizes forces both disjointness and maximality of all guessed intersection groups.

## 1. An exact table with a unique certificate

Write permutations as functions acting on the left. Fix a permutation group $K$ on $n$ letters, subgroups $A,B\le K$, and an ordered generating list $S$ for $K$ closed under conjugation by $B$. All groups are given by generators. Let

$$r(A,B)=|A\backslash K/B|.$$

**Table theorem.** For any fixed polynomial bound $p$ in the input length, the predicate $r(A,B)\le p$ has a UP verifier. Its sole accepting certificate determines all the double cosets and the groups $A\cap gBg^{-1}$ at their representatives. A polynomial-size list of additional elements of $K$ can be located in the table with unique factorizations in the certificate. The cost is polynomial in $n$, the size of the input and $p$. In particular, one can use all transpositions in a symmetric group or the within-class transpositions in a product of symmetric groups.

Here UP means that every input has at most one accepting witness and that an accepting witness exists exactly for members of the stated language. We use standard deterministic polynomial-time operations on permutation groups, including membership, order, orbits, transporters of a point and point stabilizers. See [Furst, Hopcroft and Luks](https://doi.org/10.1109/SFCS.1980.34). Validity of the group and generating-list hypotheses can be checked by these operations, including conjugating the list by the supplied generators of $B$.

Two conventions remove representation choices. A permutation has its list of images in domain order. For a group $L$, use the point stabilizer chain fixing $1,\ldots,i-1$ at level $i$. For every element of the orbit of $i$ at that level, in increasing order, record the lexicographically first element of the level sending $i$ there. This list generates $L$ by successive stripping. It can be recovered from any generating set in polynomial time. Indeed in a left coset $uM$ the first image can be minimized in $u(M\cdot 1)$, after which the remaining candidates form a left coset of $M_1$. Repeat on the next point. A point constraint is imposed in the same way before minimization. A guessed subgroup must have exactly this encoding for the group its entries generate. All certificates use fixed field delimiters, lengths and order with no unused choices.

Guess a list $g_1=1,g_2,\ldots,g_m\in K$, $1\le m\le p$, and canonically encoded subgroups
$$N_i\le A\cap g_iBg_i^{-1}.$$
Inclusion is checked on generators. For each $i$ and $s\in S$ the table must give an index $j$ and a factorization
$$w=g_i s=a g_j b,\qquad a\in A,\quad b\in B.$$
Require $a$ to be the least element of $aN_j$ and derive $b$ from the equality. The table must use breadth-first order starting with $1$, scanning the rows in discovery order and generators in list order. On the first transition to a new index, that index must be the next unused one and its representative must be $w$ itself. Every row must be discovered.

Finally require
$$\sum_{i=1}^m \frac{|A|\,|B|}{|N_i|}=|K|.$$

To prove soundness, set $C_i=A g_i B$. The union contains $1$ and is closed under right multiplication by $S$. Indeed
$$a g_i b s=a g_i (b s b^{-1}) b,$$
and the middle transition occurs in the table. Since $K$ is finite, the union is $K$. Now
$$
|K|=\left|\bigcup_i C_i\right|\le \sum_i |C_i|
=\sum_i\frac{|A|\,|B|}{|A\cap g_i B g_i^{-1}|}
\le\sum_i\frac{|A|\,|B|}{|N_i|}=|K|.
$$
Every inequality is tight. Thus there are no duplicate cells and each $N_i$ is the full intersection.

For uniqueness, the genuine partition determines the index of every transition once the source representative is known. The discovery rule therefore forces the entire representative list. The intersection groups have forced encodings. In any factorization $w=a g_j b$ the possible left factors are exactly $aN_j$, so each transition is forced too. The same argument handles extra elements queried in the table. Conversely the true breadth-first table and these least factors pass all checks whenever $r(A,B)\le p$. The integers have polynomial bit length since the groups have order at most $n!$. This proves the theorem.

In particular, for given $A,B$ both predicates
$$
r(A,B)\le p\ \land\ x\in A y B,
\qquad
r(A,B)\le p\ \land\ x\notin A y B
$$
are in UP for $x,y\in K$ under the generating-list hypothesis. The table also gives the exact group intersection at the identity. If $y=a g_i b$, then $A\cap yBy^{-1}=aN_i a^{-1}$.

## 2. Unknown automorphism groups

Let $K$ act on explicit objects so that $kX=Y$ can be checked in deterministic polynomial time. For this section assume $S$ is closed under conjugation by $K$. Write $H_X=\operatorname{Stab}_K(X)$ and $r_X=r(H_X,H_X)$.

**Orbit theorem.** Each of the following is a language in UP for fixed polynomial $p$.

* $r_X\le p$.
* $r_X\le p$ and $X,Y$ are in the same $K$-orbit.
* $r_X,r_Y\le p$ and $X,Y$ are in different $K$-orbits.

For the first assertion guess $H\le K$ in canonical form, check that every generator fixes $X$, and certify its $H\backslash K/H$ table. Require every representative other than the first to move $X$. Fixing $X$ is constant on each cell, so the test forces $H=H_X$. Conversely $H_X$ passes. For the second assertion add the lexicographically least transporter, checked by minimizing its left coset modulo the now certified $H_X$.

For the third assertion certify both groups. The cross table $H_Y\backslash K/H_X$ has at most $p$ cells. Indeed if $f_H(k)$ is the number of fixed cosets of $k$ on $K/H$, orbit counting on $K/A\times K/B$ gives
$$
r(A,B)=\frac1{|K|}\sum_{k\in K} f_A(k)f_B(k)\le \sqrt{r(A,A)r(B,B)}
$$
by Cauchy-Schwarz. The orbit of $(uA,vB)$ corresponds to $Au^{-1}vB$. This identity is used solely for the bound. Certify the cross table and test that none of its representatives sends $X$ to $Y$. Again the test is constant on each cell. This proves the assertion on all inputs, with no guarantee of acceptance outside the respective rank conditions.

For graphs one can take $K=S_n$. More generally, one can first retain an isomorphism-invariant reduct for which generators of its automorphism group and a transporter between isomorphic reducts are deterministically available in polynomial time. For isomorphic reducts pull $Y$ back along that transporter and take $K$ to be the source reduct's automorphism group, provided it has the required polynomial generating list. All original isomorphisms are accounted for. For nonisomorphic reducts the positive test rejects and the two individual rank tests suffice for the restricted negative test. Ordered vertex colors give the within-class symmetric groups directly.

For example, the disjoint union of two cliques of distinct orders $m,m+1$ has $H=S_m\times S_{m+1}$ in $K=S_{2m+1}$. The index is $\binom{2m+1}{m}$, whereas the double cosets are classified by the intersection size of the first clique with its image, giving $m+1$ cells. This illustrates the difference in the hypotheses. Rigid graphs with $K=S_n$ have $n!$ cells, so the theorem alone does not place unrestricted graph isomorphism in UP.

## 3. When conjugating a generator gives too many choices

There is also a recursive version for arbitrary ordered generating lists. Fix a deterministic rule for generating lists at subproblems, for example the canonical subgroup encoding. Fix a polynomial cutoff for listing all conjugates under $B$ by orbit traversal. If the cutoff is respected, use the first theorem. Otherwise one can certify right multiplication by a generator $s$ from row $i$ using a smaller table
$$
Q_i\backslash B /D_s,\qquad Q_i=g_i^{-1} N_i g_i,\qquad D_s\le B\cap sB s^{-1}.
$$
Here $D_s$ is fixed by a polynomial-time rule, for instance the pointwise stabilizer in $B$ of the support of $s$. When $B=K$ just use one cell with representative $1$ and intersection $A$, with no recursion.

Require a transition of the previous kind for $w=g_i t s$ for each representative $t$ in the smaller table. In fact every $b\in B$ is $q t d$ with $q\in Q_i,d\in D_s$. Thus
$$
g_i b s=(g_i q g_i^{-1})\, g_i t s\,(s^{-1} d s)\in A g_i t s B.
$$
This proves coverage even if the guessed parent intersections are initially too small. Use the same discovery order with smaller-table representatives in their forced order inside each generator. The size equality at the parent now forces all $N_i$ to be exact. Consequently, starting with the first representative, each smaller table is for a uniquely specified triple of groups and the discovery order forces all later representatives as well. Induction on $|K|$ proves soundness and uniqueness, since the smaller ambient group is the proper subgroup $B$.

In a self table $A=B$ there is a stronger option. One may always take $D_s=B\cap sB s^{-1}$ by guessing a canonical lower subgroup and also requiring a location $s=a g_j b$ in the parent table with the same least-factor convention and $D_s=aN_j a^{-1}$. Check the lower inclusion directly. Coverage uses only this inclusion. Once coverage and the size equality hold, the extra location forces exactness, so there is no circular assumption.

For any fixed choice of these rules and a polynomial budget on the total size of the recursive tables, accepting exactly when the prescribed construction fits the budget gives an unambiguous verifier. The full mathematical tables exist by induction independent of the budget. Canonical encodings and fixed traversal order permit the verifier to reject oversized witnesses immediately. This extension replaces a restriction on the number of generator conjugates by a restriction on the number of intermediate double cosets and the total proof size.

## Context

General double coset membership and permutation group intersection are polynomial-time equivalent, as discussed by [Hoffmann](https://www.cs.purdue.edu/cgvlab/www/resources/papers/Hoffmann-Journal_of_Computer_and_System_science-1982-Subcomplete_generalizations_of_graph_isomorphism.pdf). [Double coset enumeration](https://webusers.imj-prg.fr/~jean.michel/gap3/htm/chap062.htm) is a classical technique. The point here is the unique certification of a whole table by the combination of one-sided subgroup checks, coverage and the tight order sum. The unconditional [SPP upper bound of Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002) uses a different kind of acceptance condition.

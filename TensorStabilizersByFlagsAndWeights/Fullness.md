# Certifying the full stabilizer by normalizers of subgroups of bounded index

## Result

Fix a bound on the size of the finite field $k=\mathbb F_q$, of characteristic $p$. A system consists of dense tensors on a list of named finite-dimensional spaces $V_v$ over $k$. Slots may be repeated or dual. The numbers of spaces, tensors and slots may grow. We charge for the dimensions, the slot lists and every dense entry. Zero spaces may be removed, with any tensor having a zero slot then contributing no condition. Comparisons may additionally prescribe any list of values in $k^\times$ for products of determinant powers, with signed binary exponents. On either object let $H\le\prod_v\mathrm{GL}(V_v)$ be its ordinary rational stabilizer, **before** imposing these extra equations. Put
$$
                 Q=O_p(H).
$$
This is the largest normal $p$-subgroup. Neither $H$ nor $Q$ is supplied.

For a $p$-group $P$ acting on a module $R$ let
$$
  J_P R=\sum_{a\in P}(a-1)R.
$$
Write $F(P)$ for the system of descending flags with terms $J_P^i V_v$ starting at $i=0$ and ending at zero. The width is the largest dimension of any single successive quotient on any one space. Every nonzero $P$-module in characteristic $p$ has nonzero fixed vectors by the orbit count modulo $p$, and likewise for its dual. Thus these flags decrease strictly down to zero. The sum defining $J_P R$ can use just a generating list by expanding words, or by dualizing the fixed-space test.

**Theorem 1.** Fix a positive integer $d$. Suppose that on each side
$$
 \operatorname{width} F(P)\le d
 \qquad\text{for every }p\text{-subgroup } Q\le P\le H.                 \tag{1}
$$
There is an unambiguous polynomial-time computation of the full group $H$ by generators and of its order. Comparison, including all the prescribed determinant equations, has an unambiguous polynomial-time computation of the exact number of solutions, **including zero**, and of generators of the homogeneous stabilizer. On a nonempty comparison it can also return a particular transporter. This places both ordinary and special-linear comparison in $\mathsf{UP}\cap\mathsf{coUP}$ on the promise.

It suffices, in particular, that for every named space and every $Q$-submodule $W$ of that space
$$
                       \dim_k W/J_Q W\le d.                         \tag{2}
$$
Indeed take $W=J_P^i V_v$ and use $J_QW\subseteq J_PW$. This criterion does not require normal Sylow subgroups, a bound on $[H:Q]_p$, a bound on the number of flag levels, or a bound on the number of generators of the represented augmentation ideal.

For positive verification alone it suffices that (1) hold on the source of every yes instance under consideration. No negative instance can pass the positive verification even outside the promise. The assertion for both decisions uses a two-sided promise and does not assert efficient recognition of that promise. The argument also works with $H$ defined by the homogeneous determinant equations throughout, provided (1) holds for these groups. In that version the recovered groups are the homogeneous ones.

There is also an alternative hypothesis concerning only $Q$ and its normal subgroups of bounded index. Fix $D_0\ge d$. With $b=q^{d(d-1)/2}$, it suffices that
$$
 \operatorname{width} F(Q)\le d,\qquad
 \operatorname{width} F(P)\le D_0
 \quad\text{for every }P\triangleleft Q\text{ of index at most }b.   \tag{A}
$$
The subgroups in (A) lie **below** the unknown core. The subgroups detecting a wrong answer in the proof lie **above** it. Section 3 explains why the former hypothesis is sufficient.

The proof is independent of any claimed unique-maximum theorem. Its key point is that a wrong candidate which contains $Q$ can be detected using a subgroup of **bounded index in the candidate**. Finding all relevant flags will cost polynomial time even if there are exponentially many such subgroups.

## 1. A group lemma

For a finite group $H$, the condition $K=O_p(N_H(K))$ on a $p$-subgroup is the usual radical-subgroup condition, as in Baoshan Wang, [On finite simple groups of p-local rank two](https://doi.org/10.2140/pjm.2009.243.375). We need an additional test. For an integer $b>0$ write $b_p$ for its $p$-part.

**Lemma 2.** Suppose $H/Q$ embeds in a finite direct product of groups each of order with $p$-part at most $b$. Let $K=O_p(N_H(K))$. Then $Q\le K$. If $Q<K$, there is $P\triangleleft K$ such that
$$
      Q\le P,\qquad [K:P]\le b,\qquad N_H(P)\not\le N_H(K).          \tag{3}
$$

*Proof.* Put $L=N_H(K)$. Then $Q\cap L$ is a normal $p$-subgroup of $L$, hence is in $K$. Therefore $N_{QK}(K)=K$. A proper subgroup of a finite $p$-group has strictly larger normalizer, by counting its fixed points in the left action on the cosets of that subgroup. Hence $Q\le K$.

Put $G=H/Q$ and $S=K/Q$. Thus $O_p(G)=1$. Suppose $S\ne1$. Choose $N$ minimal by inclusion among the normal subgroups of $G$ with $[S,N]\ne1$. Such a choice exists, since a nontrivial central $p$-subgroup would contradict $O_p(G)=1$. Choose one coordinate projection $\pi$ detecting $[S,N]$, and put
$$
                    M=N\cap\ker\pi,\qquad T=S\cap\ker\pi .
$$
Then $M$ is a proper subgroup of $N$ normal in $G$, so $[S,M]=1$. For $t\in T$ and $n\in N$ the commutator $t^{-1}t^n$ lies in $M$. Both $t$ and $t^n$ centralize $M$ since $M$ is normal. The commutator thus belongs to $Z(M)$, and it commutes with $t$. Consequently $t^n$ commutes with $t$, so $t^{-1}t^n$ has $p$-power order. The $p$-part of $Z(M)$ is characteristic in $M$ and hence trivial. We conclude that $[T,N]=1$.

On the other hand $N$ cannot normalize $S$. Otherwise $[S,N]\le S\cap N$, and $S\cap N$ would be a normal $p$-subgroup of $N$. But $O_p(N)$ is characteristic in $N$ and is trivial. This contradicts the choice of $N$. Thus $N$ normalizes $T$ without normalizing $S$. Taking the full inverse image of $T$ in $H$ gives $P\triangleleft K$ and (3), since $[S:T]=|\pi(S)|\le b$. $\square$

For our application $F(Q)$ is preserved by $H$. The kernel in $H$ on its grades is precisely $Q$. Indeed the kernel is normal, is a $p$-group by triangularity and contains $Q$. Thus $H/Q$ embeds in a product of general linear groups of degrees at most $d$ under (1). We may take
$$
                       b=q^{d(d-1)/2}.                              \tag{4}
$$
Only the existence of this embedding is required. The verifier has no access to it when it lists tests.

## 2. Finding the flags without listing the subgroups

**Lemma 3.** Given a $p$-subgroup $K$ by generators, one can produce a polynomial-size list of systems of flags of width at most $d$ containing $F(P)$ for every normal subgroup $P\triangleleft K$ with $[K:P]\le b$ and $\operatorname{width}F(P)\le d$. Here $q,b,d$ are bounded. The list can contain other flags.

*Proof.* Fix an order on the spaces. Generate flags from the top down, moving to the next space at zero. At all times keep only $K$-invariant subspaces. Let $D$ be the subgroup of $K$ acting trivially on all grades already chosen, **including those on completed spaces**. Initially $D=K$. Stop a branch when $[K:D]>b$. Suppose the current nonzero subspace is $R$. Compute
$$
                   A=J_D R,\qquad B=J_D^d R.
$$
If $\dim R/B>d^2$ stop the branch. Otherwise try all $K$-invariant $S$ satisfying
$$
               B\subseteq S\subseteq A,\qquad
               1\le \dim R/S\le d .
$$
There are boundedly many since the search is in $R/B$. Replace $R$ by $S$ and $D$ by the kernel in $D$ on $R/S$.

To check coverage, follow the choices for a desired $P$. Its flags are $K$-invariant by normality. At every step $P\le D$. The true next subspace $S=J_P R$ lies in $A$. The action of $D$ on $R/S$ is unitriangular in a suitable basis by successive fixed vectors, so $J_D^d R\subseteq S$. Also $J_D^d R\supseteq J_P^d R$, and the latter has codimension at most $d^2$ in $R$ by the next at most $d$ grades of $F(P)$. Thus no cutoff discards this path.

There is only one possible step that does not shrink $D$. Indeed trivial action on $R/S$ gives $A\subseteq S$, hence $S=A$. All other steps decrease $|D|$ by a factor of at least $p$. Thus each retained path has at most $\lfloor\log_p b\rfloor$ such steps. If $n=\sum_v\dim V_v$ and $C$ bounds the number of choices at a step, then a path is specified by its length, the positions of these exceptional steps and their choices. There are at most
$$
          (n+1)\sum_{j=0}^{\lfloor\log_p b\rfloor}\binom nj C^j
$$
retained prefixes, with another bounded factor for immediate rejections. Zero spaces can be omitted. The small image kernel computations and generator compression used here are described in Section 4. $\square$

The restriction to normal subgroups of $K$ is important. Invariance of the unknown intermediate subspaces makes the image computations possible. No guesses from the list enter the certificate.

### Testing the width bound on all subgroups of bounded index

There is a stronger version of Lemma 3. Keep $K$ and $b$ as there and replace the width parameter $d$ by any fixed $D_0$. In polynomial time one can either find a normal subgroup of $K$ of index at most $b$ whose flag width exceeds $D_0$, or certify that none exists and list **exactly** the distinct flag systems of all the normal subgroups of $K$ of index at most $b$.

Use the same tree, with the following additional check on every prefix. Compute the current kernel $D$, and, for every earlier transition $R'\to S'$ including the last one chosen, require
$$
                         J_D R'=S'.
$$
Discard a prefix failing the check. A desired subgroup $P$ could not realize this prefix, since $P\le D$ would give
$$
                    S'=J_P R'\subseteq J_D R'\subseteq S'.
$$
The last inclusion comes from the kernel condition. Conversely every surviving prefix is an actual prefix for $D$ itself. The subgroup $D$ is normal in $K$ because all chosen subspaces are $K$-invariant. We retain only $D$ of index at most $b$.

Before extending at $R$, test the **whole** $F(D)$ for the width bound. If it fails, return $D$ as a witness. Otherwise
$$
                   \dim R/J_D^{D_0+1}R\le D_0(D_0+1)
$$
since $R$ is a genuine term for $D$. Make the ordinary next-step trials of the lemma with bound $D_0$, always applying the prefix check. Also perform the following terminal tests, which do not extend the tree.

Enumerate every $K$-invariant subspace $S$ with
$$
               J_D^{D_0+1}R\subseteq S\subseteq R,\qquad
               \dim R/S=D_0+1 .
$$
Compute $D'$ as the kernel in $D$ on $R/S$. If $[K:D']\le b$ and all the **earlier** transitions $R'\to S'$ still satisfy $J_{D'}R'=S'$, return $D'$ as a witness. Indeed $D'$ is normal in $K$, $R$ occurs in its flag, and $J_{D'} R\subseteq S$ gives a grade of dimension at least $D_0+1$.

To prove completeness follow any violating $P$ up to the first too-wide step, unless a witness has already been returned. Now $R/J_P R$ is a $K$-module of dimension at least $D_0+1$. A $p$-group in characteristic $p$ has an invariant complete flag, so take a $K$-invariant quotient of this module of dimension exactly $D_0+1$. Its kernel in $R$ is a trial $S$ since the action of $D$ is unitriangular on this quotient. For this trial $P\le D'\le D$, so $[K:D']\le b$ and all earlier prefix equalities persist. Thus a violating subgroup will be found.

If none is found, every desired flag occurs and each completed path is realized by its own last kernel. The number of retained paths is bounded as before. The terminal tests cost at most $q^{D_0(D_0+1)^2}$ subspace trials per prefix by enumerating kernels of matrices. No enumeration of the abstract subgroup lattice of $K$ is needed.

## 3. Testing a candidate and comparing two objects

For a flag system $F$ let $H_F$ be its stabilizer in $H$. For prescribed flags of width at most $d$, Section 4 gives generators of $H_F$, its order and $O_p(H_F)$ deterministically in polynomial time. It also solves comparison carrying one prescribed flag system to another, including any prescribed determinant conditions.

For each input object guess just one system $F$ of strict flags of width at most $d$, with each subspace in its unique reduced echelon form. Use one length encoding and fixed zero padding. Compute
$$
                L=H_F,\qquad K=O_p(L).
$$
Require $F=F(K)$. This gives $L=N_H(K)$. Indeed $L$ normalizes $K$ and every normalizer preserves the intrinsic flags. Run Lemma 3 on $K$ with (4). For **every** listed system $E$ require
$$
                            H_E\le L .                              \tag{5}
$$
It suffices to test that all the generators obtained for $H_E$ preserve $F$.

The guess $F(Q)$ passes since then $L=H$ and $K=Q$. For any passing guess Lemma 2 gives $Q\le K$. If $Q<K$, take $P$ from (3). Condition (1) implies that $F(P)$ occurs on the list. But $N_H(P)\le H_{F(P)}$, contradicting (5). Therefore $K=Q$ and $F=F(Q)$. There is exactly one passing word and it returns the full group by generators.

For the two objects any comparison conjugates the two ordinary groups onto one another, hence carries the two $Q$-flags to each other. The same holds when using homogeneous determinant conditions throughout, since the determinant characters are unchanged by conjugation. Carry out both flag recoveries and then the prescribed-flag comparison. If types differ there are no solutions. Otherwise a nonempty answer is a coset of the source homogeneous group, which is calculated by the same fixed-flag procedure. Thus we obtain the exact answer with one transcript. Branching on whether this integer is zero gives both decisions without a guess of the outcome of an existence test.

Even when (1) fails on a negative input, a positive fixed-flag comparison would be a genuine comparison. This proves the separate soundness statement on negatives. On positives a source satisfying (1) has a conjugate target satisfying it as well.

**Proof under (A).** Guess $F$ with width at most $d$ as before, retaining the same tests up to $L=N_H(K)$. Apply the stronger version of Lemma 3 with parameters $b,D_0$ to $K$. Reject if any witness of excessive width is returned. Otherwise use (5) for every listed flag, allowing width $D_0$ for these auxiliary tests. The true guess passes by (A). For any false passing guess the embedding provided by $F(Q)$ still gives (3). The stronger list test on **the candidate** guarantees that $F(P)$ has been examined, whether or not the promise itself says anything about that $P$. Thus (5) fails. This proves the same conclusions.

Condition (2) implies (A) with $D_0=bd$. Indeed if $P\triangleleft Q$ has index at most $b$, each $R=J_P^i V_v$ is a $Q$-submodule. It is generated over $k[Q]$ by at most $d$ vectors, since the span over $k[Q]$ of lifts of a basis modulo $J_Q R$ would otherwise leave a nonzero quotient equal to its own augmentation image. Its quotient $R/J_P R$ is generated by their images over $k[Q/P]$, so has dimension at most $bd$.

It is enough in (1) to bound the width of $F(Q)$ and of $F(P)$ for the particular subgroups that can occur in (3). For instance an alternative promise is that $F(Q)$ has width at most $d$ and for each radical $K>Q$ of flag width at most $d$, every normal $P$ of $K$ containing $Q$ of index at most (4) has flag width at most $d$. No bound is used for other $p$-subgroups.

## 4. Deterministic operations with known flags

We give details to specify all the computational ingredients of Theorem 1. The argument uses only finite-dimensional linear algebra, small images, and successive coset corrections. For background on group chains see Furst, Hopcroft and Luks, *Polynomial-time algorithms for permutation groups*, FOCS 1980, and for a different matrix group setting see Luks, [Computing in solvable matrix groups](https://ix.cs.uoregon.edu/~luks/solmatgrp.pdf). The parabolics here can have unboundedly many nonsolvable diagonal factors.

### Generators and small images

Use deterministic adapted bases, obtained from echelon forms and fixed complement rules. The parabolic preserving the flags is a product of triangular block groups. It has a polynomial-size generating set from all diagonal blocks and elementary off-diagonal additions between distinct levels. There is a chain from the parabolic to the identity with bounded successive indices. First impose the identity on one diagonal block at a time. After that, the matrices are unitriangular and one can kill their off-diagonal entries in increasing distance from the diagonal. On each current group the next label, a diagonal block or an additive entry, is a homomorphism with the next group as kernel.

Here is an elementary compression procedure for any subgroup given by generators. On each chain level store one representative for each occupied coset modulo the next level, starting with the identity. To insert an element, read its label, and if a representative $a$ is stored strip it by left multiplication by $a^{-1}$ and continue downwards. At an unoccupied label insert the residue and stop. Insert the generators and close the tables under the following checks. At each level, for every stored representative $a$ at that level and every representative $s$ there or below, including inverses as generator letters, insert $sa$ starting at that level. Restart the checks on any growth. Each insertion uses group elements only and the number of stored entries is polynomial. When stable, write $A_i$ for the list at level $i$ and $B_i$ for the group generated by the lists from $i$ downwards. The set $A_i B_{i+1}$ contains the identity and is closed under left multiplication by the generators of $B_i$ and their inverses. It is $B_i$, with all indicated cosets disjoint. The top group contains the original generators by insertion and equals the desired subgroup. The product of the list lengths gives the order. The same construction applies to a given $p$-group acting in characteristic $p$ after computing a simultaneous triangular flag via successive fixed spaces.

For a homomorphism with polynomial-size image, traverse the image by generators, choosing a lift $t_c$ for each image element $c$, with $t_1=1$. The elements $t_{\rho(s)c}^{-1}s t_c$ for generator letters $s$ and image elements $c$ generate the kernel by rewriting a word from right to left. Compress this list as above. The inverse image of a subgroup is generated by the kernel and the lifts of its elements. Every traversal and insertion has a fixed tie convention.

To obtain $O_p(L)$ for a subgroup of the given parabolic, compute its image on each grade separately. These groups have bounded order, so compute their largest normal $p$-subgroups by exhaustive inspection. Intersect in $L$ the inverse images of these subgroups, successively using the small image operation. The intersection contains $O_p(L)$ by normality of its projections in the respective images. It is itself a normal $p$-subgroup since the common kernel on all grades is unitriangular and the quotient embeds in a product of $p$-groups. This proves equality.

### Comparison through the successive levels

After the two changes of basis, the unknown tuple is in one such parabolic. More explicitly, for source and target basis tuples $S,T$ the original map is $TaS^{-1}$ and the adjusted tensors are $x=S^{-1}X$ and $y=T^{-1}Y$. Divide each prescribed determinant value by the character evaluated at $TS^{-1}$. Maintain a coset $rD$ of allowed choices of $a$, starting with the whole parabolic. Each determinant character has bounded image and can be imposed by the preceding procedure on $D$, correcting $r$ by a lift and replacing $D$ by the kernel. Failure means the coset is empty.

Use the adapted splittings to decompose the tensor data into summands obtained by specifying one grade per slot. Give primal grades increasing filtration degree down the descending flag and dual grades the negative degree. Order summands by increasing total degree, with fixed tie order. Strict triangular terms go to strictly higher degree. The output through any summand depends only on the input through that summand. The diagonal action on summand $i$ is a homomorphism $M_i$ with polynomial-size image. In fact if $u$ slots there have grade dimension at least two, the summand has dimension at least $2^u$ and the image has order at most
$$
                  (q-1)\left(\max_{a\le d}|\mathrm{GL}_a(k)|\right)^u.
$$
The one-dimensional slots combine into a single scalar. Repeated spaces can only reduce this bound. The sum of the dimensions is charged to the dense input, so variable arity is allowed.

Suppose $rD$ satisfies all earlier equations, so $D$ fixes $x$ through the preceding summands. Define
$$
      f(a)=(ax-x)_i,\quad v=(r^{-1}y-x)_i\qquad (a\in D).
$$
Then $f(ab)=f(a)+M_i(a)f(b)$ because $bx-x$ vanishes on earlier summands. We require $f(a)=v$. Enumerate the image of $M_i$ on $D$ with lifts $t_c$ and kernel $N$. On $N$ the map $f$ is additive, so its image is the prime-field span of its values on generators. Lift any value in that span by a prescribed linear solution and the corresponding product of generator powers. The subgroup $N_0=\ker(f|_N)$ is obtained one prime-field output coordinate at a time using the bounded images, compressing after each step.

Over each $c$ the possible values on $Nt_c$ are precisely $f(N)+f(t_c)$. Test them to obtain one element $a_0$ with value $v$, or report failure. Similarly obtain one zero lift over every image element for which zero is possible. Those lifts together with $N_0$ generate the subgroup $D'$ of zero displacement, since lifts over the same $c$ differ on the left by an element of $N_0$. The new coset is $ra_0D'$ by the cocycle identity. Compress its generators and continue. All output dimensions and all list sizes remain polynomial. This completes the deterministic procedures and the proof of Theorem 1. $\square$

## 5. Larger fields and growing widths

A separate numerical bound on actual quotient images is useful. Write $N$ for total input length, and allow a prescribed polynomial-time computable width bound $d\ge1$ depending on the input format. Let $a$ bound the number of slots of dimension at least two in any one tensor, and let $c$ be a fixed nonnegative integer. Use explicitly presented finite fields.

**Corollary 4.** The conclusions of Theorem 1 hold under (1) and the following bounds, with fixed constants in the polynomial estimates.

1. $q^{d^3}$ and $q^{a d^2}$ are polynomial in $N$.
2. For each individual grade of $F(Q)$ the order of the image of $H$ on that grade has $p$-part at most $p^c$.

In particular this covers fixed arity and width over polynomial-size fields of bounded absolute degree, including growing primes. Indeed for $q=p^e$ one can use $c=e d(d-1)/2$ or a fixed upper bound on that quantity. It also allows $d$ of order $(\log N)^{1/3}$ at fixed field size and fixed arity under the actual image bound.

*Proof.* The embedding in Lemma 2 can use the actual images, whether or not they are known. Use the index cutoff $b=p^c$ in Lemma 3. There are at most $c$ nondefault steps. To list subspaces of codimension at most $d$ in a quotient of dimension at most $d^2$, list kernels of $d$-row matrices and discard duplicates. This costs $q^{d^3}$ times polynomial work and gives polynomially many choices at each exceptional step. The number of prefixes remains polynomial because $c$ is fixed. The estimates can be enforced by bit-length cutoffs before enumeration.

In Section 4 each individual diagonal group has order at most $q^{d^2}$, and a summand action has order at most $(q-1)q^{a d^2}$. The chain, traversals, lists and field work are polynomial. In a listed image group $D$ of polynomial order, avoid enumerating all subgroups. For each $g\in D$ generate the subgroup of all conjugates of $g$ by closure in the given table. It has $p$-power order exactly when $g\in O_p(D)$, since it is the smallest normal subgroup containing $g$. Thus the needed cores can still be computed in polynomial time. $\square$

The alternative (A) works here as well if one takes $b=p^c$ and uses $D_0$ in place of $d$ in the size bounds of item 1, retaining $d$ as the bound on $F(Q)$. The terminal search in the stronger version of Lemma 3 is polynomial since $D_0(D_0+1)^2\le4D_0^3$. The number of nondefault transitions is at most $c$.

For the bounded-field, fixed-width theorem the sharper summand estimate in Section 4 removes the arity restriction of item 1.

One may always enforce the determinant conditions **after** recovering the two ordinary flags. This permits ordinary and determinant-constrained problems to use precisely the same promise. In particular there is no need to prove rigidity or connectedness for successive determinant kernels.

## 6. Deterministic recovery from an auxiliary flag or subgroup

**Theorem 5.** Under (1) at fixed field size and fixed $d$, one can recover $H$ and $Q$ deterministically in polynomial time from **any** supplied subgroup $Q\le L\le H$ given by generators, for example one Sylow $p$-subgroup. It also suffices to give any bounded-width flag system invariant under $Q$. The flags need not be invariant under $H$. With such data on both sides the comparison count, including zero, is deterministic polynomial time. The two choices of auxiliary data need not correspond under any comparison.

For a supplied flag system $E$, first take $L=H_E$, computed by Section 4. This contains $Q$ by assumption. For any current list generating $L$ compute $K=O_p(L)$ as detailed below. Then $Q\le K$, so $F(K)$ has width at most $d$. Compute $L_1=H_{F(K)}$. It contains $L$ since $K$ is characteristic in $L$. If the inclusion is strict, replace $L$ by $L_1$ and repeat. The two orders can be computed in the common parabolic of $F(K)$. If equality holds, $K=O_p(N_H(K))$. Apply the list and inclusion tests of Section 3. If they pass then $L=H$. Otherwise some listed $E'$ has a generator of $H_{E'}$ not preserving $F(K)$. Adjoin that generator to $L$ and repeat. Every change at least doubles the order, and the logarithm of the ambient order is polynomial. Each new list can start with the compressed list for $L_1$.

### The intermediate core computation

Here the input generators of $L$ need not preserve a *known* flag. On every named module $V$ they preserve $F(Q)$, so all composition factors have dimension at most $d$. We show how to find a flag invariant under $L$ of width at most $d^2$, enough to apply Section 4 to the supplied generators. This is a bounded-degree special case of methods for finite algebras. See also L. Rónyai, [Computing the structure of finite algebras](https://doi.org/10.1016/S0747-7171(08)80017-X). We include the details to address traces in small characteristic.

Take the algebra $A=k[L]$ on the current nonzero module $V$, computed by span closure under the generators. Write $S_i$ for the distinct simple factors of a composition series of $V$ and $m_i$ for their multiplicities. These are for the proof only. The simultaneous action maps $A$ onto a product of full matrix algebras over finite extensions of $k$, one per $S_i$. Indeed the kernel lowers a composition series and hence is nilpotent by faithfulness of $V$ for $A$. The radical annihilates each simple factor, so this kernel is the radical $J$ and the assertion follows by Artin–Wedderburn and the finite division ring theorem. No factor of the semisimple quotient is missing by the kernel equality. Each matrix algebra has $k$-dimension at most $d^2$.

Start with $I_0=A$. For $r\ge0$ let $I_r$ be the ideal annihilating all factors with $p^r\nmid m_i$. On $I_r$ the function
$$
   \lambda_r(a)=\left([z^{p^r}]\det(1+za\mid V)\right)^{1/p^r}
       =\sum_{p^r\mid m_i}(m_i/p^r)\operatorname{tr}_k(a\mid S_i)
$$
is linear. This follows by multiplying the characteristic factors along a composition series and using Frobenius, taking the unique indicated root in $k$. Integer coefficients on the right are read in $k$. Then
$$
              I_{r+1}=\{a\in I_r\mid \lambda_r(ay)=0\ \text{for all }y\in A\}.
$$
Indeed one may vary $y$ on just one simple factor. On full matrices over a finite extension the trace pairing on the natural module over $k$ is nondegenerate by matrix units and separability of the field trace. Thus exactly the factors with nonzero coefficient at this step are additionally annihilated. Evaluate on bases by determinants and solve linearly. After $p^{r+1}>\dim V$ we have obtained $J$.

In $A/J$ solve the centrality equations and then $z^q=z$ on the center by linear algebra. These elements are precisely independent $k$-scalars on each simple factor. Act with lifts of a basis on the nonzero space annihilated by $J$, where the lifts give well-defined maps. Split by successive eigenspaces, trying all boundedly many field values for each basis element and keeping the first nonzero space each time. The resulting space is supported on one factor, since the central scalar tuples separate the factors. For any nonzero vector there, its $A$-span has dimension at most $d^2$. Use that invariant subspace as a step of the flag and repeat on the quotient, recomputing its image algebra. Its composition factors remain of dimension at most $d$. This terminates after at most $\dim V$ stages. Applying the procedure on each named space gives the required parabolic and proves Theorem 5. $\square$

## 7. Examples

### Many independent simple sections

Fix $q$ and $d\ge2$. For $i=1,\ldots,t$ take named spaces $V_i$ of dimensions $di$ and mark the coordinate inclusions $V_i\to V_{i+1}$. These are order-two tensors. Arbitrary further tensors are permitted in the theorem whenever its hypotheses continue to hold. For the bare inclusion system the ordinary stabilizer is the full parabolic of the resulting flag in $V_t$, with the smaller actions given by restriction. Its strict kernel $Q$ is the $p$-core. Indeed the diagonal quotient is $\mathrm{GL}_d(k)^t$, and a normal $p$-subgroup of each factor fixes a nonzero subspace pointwise which must be invariant under the full factor, forcing triviality.

Every nonzero $Q$-submodule $W$ of $V_i$ has a last block $j$ with nonzero projection. The differences of maps in $Q$ applied to one vector with this projection fill all earlier blocks, since the strict group has every rectangular addition from block $j$ to the earlier blocks. Consequently $W/J_Q W$ has dimension at most $d$. Meanwhile $[H:Q]_p=q^{td(d-1)/2}$. For $d\ge3$ the quotient has unboundedly many nonabelian simple composition factors as $t$ grows. The first superdiagonal in the algebra $J_Q$ of differences on $V_t$ already contributes $(t-1)d^2$ dimensions to $J_Q/J_Q^2$.

Even with determinant one on every space, the same construction has diagonal quotient $\mathrm{SL}_d(k)^t$ and the same $p$-core, by transitivity of $\mathrm{SL}_d(k)$ on nonzero vectors. Thus neither the residual $p$-part nor the number of small simple sections needs to be bounded by the theorem. These systems illustrate the scope of the group hypotheses, without a hardness claim about the inclusion system itself.

### A single concise three-tensor

Fix $b\ge1$ and let $A=k[t]/(t^m)$ and $W=A^b$. Consider
$$
               A\times W\longrightarrow W,\qquad (r,w)\longmapsto rw .
$$
This is concise by faithfulness, the identity element and surjectivity. Work with maps on the two input spaces and the output so a symmetry is a triple $(a,B,C)$ satisfying $C(rw)=a(r)B(w)$. This is the usual tensor convention after inverse transpose on the input matrices, which preserves determinant-one constraints.

Put $u=a(1)$. Then $C=uB$, so multiplication by $u$ on $W$ is invertible and $u\in A^\times$. Put $\sigma=u^{-1}a$. Now $B(rw)=\sigma(r)B(w)$. Applying this twice, using surjectivity of $B$ and faithfulness of $W$, shows that $\sigma$ is a $k$-algebra automorphism. Conversely these conditions suffice.

The triples of scalar multiplications $(v,w,vw)$ for $v,w\in1+tA$ form a normal $p$-subgroup. Here $w$ denotes the multiplier on the entire module $W$. Conjugation acts by the algebra automorphism on the multipliers, and the unique maximal ideal $tA$ is characteristic. These maps have determinant one, so they are also a normal $p$-subgroup in the special-linear case. The $p$-core thus contains multiplication by $1+t$ in the projection to every space. For a $Q$-submodule $U$ we have $tU\le J_Q U$. The dimension of $U/tU$ is the nullity of multiplication by $t$ on $U$, at most the nullity on the ambient space, which is one or $b$. The same bound holds on dual spaces since the inverse transpose action of $1+t$ has the same fixed dimension. Hence (2) holds with $d=b$ for arbitrarily large $m$, including independent changes of bases on both objects. The family can have nonnormal Sylow subgroups, for instance with $b\ge2$ in the ordinary group. Reduction of the semilinear map $B$ on $W/tW$ gives a quotient $\mathrm{GL}_b(k)$.

### Limits of the conclusion

If $Q$ is trivial the flags in (1) include $F(1)$, whose grades are the full named spaces. The hypothesis is therefore substantial. In particular these arguments do not establish unrestricted membership in $\mathsf{UP}\cap\mathsf{coUP}$. The theorem addresses the cost of certifying a full stabilizer in the presence of large normal subgroups in defining characteristic. All proofs here are informal.

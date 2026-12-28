# Abelian steps for whole maps in graph comparisons

Suppose a map takes values in the left cosets of a subgroup $K$ of a finite group $H$. A chain of subgroups from $H$ down to $K$ gives successively finer readings. When each step is normal with abelian quotient, the children of a fixed coset form a torsor for an abelian group. This works even when $K$ is far from normal in $H$.

We give a sharp bound in terms of the subnormal defect and the derived length of the permutation image. In the chart of [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), the defect has a short relative bound. A rank-two example shows why the derived length can still be unbounded even after fixing the top map.

## 1. The depth bound

Write $H^{(0)}=H$ and $H^{(j+1)}=[H^{(j)},H^{(j)}]$. A chain of defect at most $e$ has $e$ inclusions from $H$ down to $K$, each lower group normal in its predecessor. Repetitions are allowed. Write $\delta(H,K)$ for the minimum length of such a chain with all successive quotients abelian, or infinity if there is none. Put

$$
 \operatorname{core}_H K=\bigcap_{h\in H}hKh^{-1}.
$$

**Proposition 1.** The fastest chain of abelian steps toward $K$, in the sense of termwise inclusion, is

$$
 A_0=H,\qquad A_{t+1}=K[A_t,A_t].
$$

Suppose $K$ has defect at most $e\ge 1$. For every $d\ge 1$ one has

$$
 A_{e+d-1}\le K H^{(d)}.
$$

In particular, if $K<H$, its least defect is $e$, and $H/\operatorname{core}_H K$ has derived length $d$, then

$$
 \max\{e,d\}\ \le\ \delta(H,K)\ \le\ e+d-1. \tag{1}
$$

All chains used for the upper bound are equivariant under isomorphisms of pairs.

**Proof.** The inverse image of a subgroup of the abelianization is normal. Thus $A_{t+1}$ is normal in $A_t$ with abelian quotient. Every chain with abelian steps retaining $K$ must contain $A_t$ at step $t$, by induction. In particular it contains $H^{(t)}$. Since this last group is normal in $H$, reaching $K$ forces $H^{(t)}\le\operatorname{core}_H K$. This proves the lower bounds.

Take $S_0=H$ and let $S_{i+1}$ be the normal closure of $K$ in $S_i$. This chain is termwise contained in every subnormal chain retaining $K$, by minimality of the normal closure. Thus $S_e=K$. Put $R=H^{(d)}$. For $t\ge 0$ define

$$
 N_t=\left\langle K,R,\ S_i\cap H^{(j)}
     \ \middle|\ 0\le i<e,\ 0\le j<d,\ i+j\ge t\right\rangle .
$$

Then $N_0=H$ and $N_{e+d-1}=K R$. It suffices to check that commutators between the displayed generating subgroups of $N_t$ lie in $N_{t+1}$. Indeed the generators of $N_{t+1}$ also occur among those of $N_t$, so this first gives normality and then commutativity modulo $N_{t+1}$.

Commutators with $R$ stay in $R$. For $i<i'$ we have

$$
 [S_i\cap H^{(j)},S_{i'}\cap H^{(j')}]
     \ \le\ S_{i+1}\cap H^{(j)}.
$$

This uses $S_{i'}\le S_{i+1}\trianglelefteq S_i$ and normality of $H^{(j)}$ in $H$. The same containment holds with $K$ in place of the second subgroup. For $i=i'$ and $j\le j'$ the commutator lies in $S_i\cap H^{(j+1)}$. Each bound either increases the index sum by at least one from $t$ or reaches $K$ or $R$. Commutators within $K$ stay there. This finishes the check. Minimality of the $A_t$ gives the assertion. If the permutation image has derived length $d$, then $R\le K$, giving (1). $\square$

The truncation statement gives a chain ending exactly at $K H^{(d)}$, using the $N_t$. It gives no independence assertion for the map choices still left inside that subgroup.

**Proposition 2.** For every prime $p$, integer $d\ge 2$ and integer $e\ge 1$, some finite $p$-group and subgroup attain the upper bound in (1) with these parameters.

**Proof.** Choose a finite $p$-group $B$ of derived length $d-1$. For instance take upper unitriangular matrices of size $2^{d-2}+1$ over $\mathbb F_p$. Commutators of matrices with off-diagonal entries supported at distances at least $a$ and $b$ above the diagonal have distance at least $a+b$, by multiplication of strictly upper triangular matrices. The commutator of elementary additions at $(i,j)$ and $(j,k)$ gives the addition at $(i,k)$ up to sign. Successive doubling therefore gives the stated length.

Take the additive group

$$
 M=\mathbb F_p[B]\otimes_{\mathbb F_p}\mathbb F_p[x]/(x^e).
$$

Let $B$ act by left multiplication on the first factor and let $C=\langle c\rangle$ be the cyclic group generated on the second factor by multiplication by $1+x$. Its order is a power of $p$ since $(1+x)^{p^a}=1+x^{p^a}$, and it is trivial for $e=1$. Put $H=M\rtimes(B\times C)$ and $K=C$. The action of $C$ on $M$ is faithful, so the core of $K$ is trivial. Indeed an element in the core has every commutator with $M$ in both $M$ and $K$.

The first normal closure of $C$ is $C\cdot xM$, since $B$ centralizes $C$ and $[C,M]=xM$. Further normal closures give $S_i=C\cdot x^i M$ for $i\ge 1$. Thus the least defect is $e$.

The abelian kernel $M$ gives derived length at most $d$. For $0\le i\le d-2$ choose $b_i\in B^{(i)}\setminus B^{(i+1)}$. Starting with the basis vector of the identity in $\mathbb F_p[B]$ in degree zero, apply $b_i-1$ successively in increasing order. This is a succession of commutators with elements of $H^{(i)}$, giving a vector $v\in H^{(d-1)}\cap M$. In the expansion all subset products are distinct. Cancel common factors on the right up to the first differing index $i$ and pass to $B^{(i)}/B^{(i+1)}$. The products then differ by the nonzero image of $b_i$. Thus $v\ne 0$ and has $x$-degree zero. In particular the derived length is $d$.

Every candidate chain contains $v$ at step $d-1$ and $c$ throughout. Taking commutators with $c$ another $e-1$ times leaves $x^{e-1}v$ up to a unit at step $d+e-2$. This vector is nonzero and lies outside $K$. Hence at least $d+e-1$ steps are needed. $\square$

## 2. An equivariant partition of occurrences

Suppose $H$ acts on a set of occurrences. Write $H_y$ for a point stabilizer. Suppose $K_y\le H_y$ and $K_{hy}=hK_yh^{-1}$. Use a chain $A_i(y)$ of the kind just constructed from $(H,K_y)$, with a common length obtained by padding. This also works for any transported chains with normal abelian steps containing $K_y$. At stage $i$ form the cell

$$
 \mathcal O_i(y)=A_i(y)y .
$$

**Lemma 3.** These cells form nested partitions. Both $A_i(y)$ and $A_{i+1}(y)$ are constant on a cell at stage $i$. Suppose readings are given by $t_y K_y$ and every two readings admit a common representative in $H$. Then $t_y A_i(y)$ and $t_y A_{i+1}(y)$ are constant on that cell. In particular a homogeneous choice at level $i$ gives a single element of the abelian group $A_i(y)/A_{i+1}(y)$ throughout the cell.

**Proof.** For $y'=hy$ with $h\in A_i(y)$, conjugation by $h$ preserves $A_i(y)$ and its normal subgroup $A_{i+1}(y)$. This proves equality of cells and both subgroups. Nesting follows from the descending chains. For a pair in the same cell use its joint representative in the two cosets at each level. Equality follows since the subgroups agree there. $\square$

The coefficient can record more than just a permutation of the finer cells. A loop at a member may contribute to the quotient. If a group $J$ acts compatibly by automorphisms on $H$ and transports the given data, the stabilizer $J_{\mathcal O}$ of a cell $\mathcal O=\mathcal O_i(y)$ acts on its coefficient. There is a useful way to check that action at the original member. Write $U=A_i(y)$ and $U'=A_{i+1}(y)$. Then

$$
 (U\rtimes J_{\mathcal O})_y\longrightarrow J_{\mathcal O}
$$

is onto. Indeed each $a\in J_{\mathcal O}$ takes $y$ into $Uy$, so some $u\in U$ takes $ay$ back to $y$. The conjugation action of $(u,a)$ on $U/U'$ agrees with that of $a$ because $U/U'$ is abelian. This surjection remains onto on taking terminal derived subgroups on both sides, since a surjection preserves every derived term of finite groups.

These statements concern one cell at a time. Using the partitions for a locality argument also requires control of restrictions of witnesses, the point actions on coefficients and the unresolved maps inside the final subgroups.

## 3. Relative defect in a chart

Use the notation of Ye, Definitions 38.1–38.3. A chart node $D$ is perfect. Its scalar fixes an ordinary signed mark of size $s(D)$ pointwise. Its remaining rank $u(D)$ counts signed natural factors of the relative kernel grades. Write $P$ for the kernel of the scalar and $P_D=P\cap D$. For nodes $D\le B$ put

$$
 a=s(D)-s(B),\qquad b=u(D)-u(B).
$$

**Corollary 4.** Let $\lambda:H\to P$ be a homomorphism whose image normalizes $B$, with $H$ finite. Then $\lambda^{-1}(P_D)$ has defect at most $1+a+2b$ in $H$. The leading $1$ can be omitted if $\lambda(H)\le B$. The same upper bound holds for intersections of any number of these conditions when the bound holds for each condition.

**Proof.** Follow a parent chain in the chart between $D$ and $B$. Lemma 38.20 of Ye gives exactly $a$ ordinary releases and $b$ fixed-scalar steps. At an ordinary release from $D'$ to $E$ one has $P_{D'}\trianglelefteq P_E$. At a fixed-scalar step $\Phi(P_E)$ normalizes $D'$, where $\Phi$ denotes the Frattini subgroup. Thus

$$
 P_{D'}\ \trianglelefteq\ P_{D'}\Phi(P_E)
          \ \trianglelefteq\ P_E.
$$

The last normality follows from the elementary abelian Frattini quotient. Pull back the chain along $\lambda$. At the top $\lambda^{-1}(P_B)$ is normal in $H$ by hypothesis. For intersections pad the chains and intersect them level by level, as in Lemma 38.21 of Ye. $\square$

At a block $\beta$ take the subgroup of passing tuples fixing $\beta$, with any further subgroup restrictions. For $y=(\beta,v,D)$ use evaluation at $v$ and $B=B^\beta_v$, the upper node there. Lemmas 58.8 and 58.10 of Ye give normalization and $a+b\le w_0$. Hence the defect is at most $1+2w_0$ and the truncated chain to $K_yH^{(d)}$ costs at most $2w_0+d$ steps, with $K_y$ interpreted inside this subgroup. The bound is independent of the absolute rank of the upper node.

## 4. Two steps for a large core quotient

Let $V=\mathbb F_2^n$ with $n\ge 15$, $S=\mathrm{SL}(V)$ and $A$ the space of even-sum functions from $V$ to $\mathbb F_2$. Put $H=A\rtimes V$ with $V$ translating the argument. For each $u\in V$ put $K_u=\ker(\operatorname{ev}_u:A\to\mathbb F_2)$. The group $H$ acts on these names by translation of $u$. The $K_u$ are distinct since a function supported on two points can distinguish any prescribed two arguments. Their intersection is trivial. Consequently taking a normal subgroup of $H$ inside $K_0$ forces the trivial subgroup.

Instead use

$$
 H\ \trianglerighteq\ A\ \trianglerighteq\ K_u .
$$

The first cell consists of all names and has coefficient $V$ with its natural $S$-action. At the second step each cell is a singleton with coefficient $\mathbb F_2$ via evaluation. Its scalar stabilizer acts trivially. This depth is optimal since $K_u$ is not normal in $H$.

The two-step description also applies directly to readings. Write a representative as $(a,v)$ with $(a,v)(b,w)=(a+v\cdot b,v+w)$. Its coset modulo $K_u$ specifies $v$ and the bit $a(u+v)$. Common representatives on pairs force one translation throughout the first cell. Once it is fixed, two possible readings at a given member differ only by the evaluation bit. A test on any set of members asks for one even-sum function with the prescribed bits at the translated arguments. Its feasible bit tuples form the image of a linear map. This explains how a large module of functions can give small individual coefficients without any assumption of independence between those coefficients.

## 5. A rank-two interval with an arbitrary regular quotient

Neither the defect nor the moving count controls the derived length of the action on destination names. We illustrate this with a perfect top group, so that its whole map is already fixed.

Let $R$ be any finite $2$-group. Write $V=\mathbb F_2^n$ with $n$ sufficiently large for a chart of rank two, $I=V\setminus\{0\}$ and $S=\mathrm{SL}(V)$. Define

$$
 L=\ker\!\left(R^I\longrightarrow R_{\rm ab},
                    \ (r_i)\longmapsto\sum_{i\in I}\overline r_i\right),
 \qquad M=V^{I\times R}.
$$

The group $L$ acts by left translation of the $R$ coordinate separately in each fiber over $i$. The scalar $S$ permutes $I$ and acts naturally on the values of $M$. Use

$$
 H=M\rtimes L,\qquad B=H\rtimes S.
$$

Fix $f\in I$ and put

$$
 S_f=\operatorname{Stab}_S(f),\qquad
 L_f=\ker(\operatorname{ev}_f:L\to R),\qquad
 M_0=\{m\in M\mid m(f,1)=0\}.
$$

The subgroups in the interval are

$$
 D=(M_0\rtimes L_f)\rtimes S_f
 \quad<\quad E=(M\rtimes L_f)\rtimes S_f
 \quad<\quad B .
$$

**Claim.** All three groups are perfect. In the chart of $B$, their ranks in the displayed order are $2,1,0$. The $H$-action by conjugation on the names of $D$ has the regular $R$-action as an equivariant quotient.

**Proof.** We give details of perfection since the large quotient comes from the static part of an interval. For a finite set $J$ of at least three coordinates, the kernel $L(J)$ of the sum $R^J\to R_{\rm ab}$ has derived subgroup $(R')^J$. The upper inclusion follows by projection. To obtain any commutator at one coordinate, balance two prescribed elements there by their inverses at two different auxiliary coordinates and take the commutator. Thus $L(J)_{\rm ab}$ is the zero-sum submodule of $R_{\rm ab}^J$.

If a perfect group acts transitively on $J$, this zero-sum module has trivial coinvariants. In the coinvariants the class of a difference supported at $gj$ and $j$, with opposite entries $a,-a$, is a homomorphism of $g$ into an abelian group by telescoping. It vanishes by perfection. Such differences generate the zero-sum module. Apply this to $S$ on $I$ and to $S_f$ on $I\setminus\{f\}$. Both groups are perfect by Lemma 36.8 of Ye. The latter action is transitive since any two distinct nonzero vectors over $\mathbb F_2$ are independent. It follows that $L\rtimes S$ and $L_f\rtimes S_f$ are perfect.

For the additive layer $M$, consider each coordinate separately. The stabilizer in $S_f$ of any $i$ acts on the values as the pointwise stabilizer of the span of $f,i$. This group has zero coinvariants on $V$. Indeed linear additions on a complementary space span that space by differences, and shears into the fixed span give all its vectors by differences as well. These operations fix the coordinate $(i,r)$. Hence $[S_f,M]=M$ and $[S_f,M_0]=M_0$. This proves perfection of $B,E,D$.

The quotient $H/(M\rtimes L_f)$ is $R$ via evaluation at $f$, which is surjective by balancing at another coordinate. Both $E$ and $D$ act trivially there. The next interval from $M\rtimes L_f$ to $M_0\rtimes L_f$ has quotient $V$ via evaluation at $(f,1)$. This is a homomorphism since $L_f$ fixes the slot. On a complementary scalar to the line of $f$ it contributes one natural copy and a static line. A central elementary refinement of the first quotient and this second interval give the actual moving multiplicities by Lemmas 37.8–37.9 and 36.21 of Ye. The ordinary marks of $D,E$ both consist of the vector line of $f$, while $B$ has empty mark. This gives the claimed ranks.

Finally $D\cap M=M_0$. Any element of $H$ normalizing $D$ preserves this subspace, since $M$ is normal in $H$. A nonidentity translation in the fiber at $f$ moves the distinguished slot and changes the subspace. Thus

$$
 N_H(D)\ \le\ M\rtimes L_f.
$$

Consequently $hDh^{-1}\mapsto\operatorname{ev}_f(h\bmod M)$ is a well-defined surjective equivariant map to the regular left action of $R$. $\square$

In fact $E$ is the only intermediate node. A strict intermediate has rank one by Lemma 38.5 of Ye. If its scalar is $S_f$, then it has moving count zero, so equality with $E$ follows by taking the terminal above $S_f$ in $B$ and using Lemma 38.6. Otherwise its scalar is $S$ by mark containment. Such a subgroup contains $M_0$ and conjugates it by an element whose scalar moves $f$. The resulting two subspaces sum to all of $M$, since they omit different slots. Modulo $M$ the subgroup contains $L_f$ and a conjugate $L_i$ for some $i\ne f$. These generate $L$, since $L_i$ maps onto $R$ under evaluation at $f$ by balancing at a third coordinate. This forces the whole of $B$.

The coset action on $B/D$ supplies an actual record with point terminal $D$, since $D$ itself is perfect. Its size is $(2^n-1)2^n|R|$. Even imposing $\log_2|R|\le n$ allows unbounded derived length by increasing $n$. The whole map at the intermediate node $E$ reads precisely the $R$ coordinate on $H$. Once that map is prescribed, the remaining whole map at $D$ is an additive choice in $V$. Thus any general bound that bypasses $E$ has to address this static quotient. A bound on abelian depth alone cannot replace the independent correction of deep map choices in Lemmas 59.8–59.9 of Ye.

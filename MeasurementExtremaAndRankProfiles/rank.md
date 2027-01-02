# Undecidable finite-rank oscillations at a supplied rational graph optimum

## The result

For a finite simple graph $G$ write $D(r)$ for any one of the following integers at rank $r\ge1$.

* In the real or complex projective model it is the least ambient dimension of equal-rank orthogonal projections on $\overline G$ annihilating one another on edges.
* Over a field $F$ it is the minimum rank of a block matrix fitting $G$, with diagonal blocks $I_r$ and zero blocks on distinct nonadjacent pairs, without symmetry requirements.
* In the unrestricted fitting model it is the minimum of the latter integers over all fields.

The infima of $D(r)/r$ are respectively projective rank of the complement, the fractional Haemers bound, and its all-fields infimum.

**Theorem.** From a binary linear system one can effectively construct a finite graph $G$ and integers $n,q$ with $q>31$. In both projective models, in every fixed fitting field of characteristic different from two, and in the unrestricted fitting model, the same supplied rational number
$$
\rho=n+1/q
$$
is the unattained infimum. At **every** positive rank one has
$$
1\le E(r):=qD(r)-(qn+1)r\le q+30.
$$
In particular $1/(qr)\le D(r)/r-\rho<2/r$. The following alternatives hold simultaneously across these models.

1. If the linear system game has no perfect finite-dimensional quantum strategy, $E$ is eventually periodic with $\liminf E=16$.
2. If it has such a strategy, $\liminf E=8$. Up to finitely many exceptions
   $$
   E(r)=8\quad\Longleftrightarrow\quad r=8q(2^k-1)-8\quad(k\ge1).
   $$
   In particular $E$ is not eventually periodic.

Consequently each of eventual periodicity, deciding which lower limit occurs, and semilinearity of the feasible pairs $(r,D)$ is undecidable under the stated promises. Even equality with a second graph's entire profile, or with its tail, is undecidable when the second profile has an explicit eventually periodic correction and exactly the same $n,q$. In fixed characteristic two the construction instead gives
$$
D(r)=nr+\lceil r/(q-1)\rceil
$$
in both alternatives.

We also obtain an unconditional example with a common **exact formula at all ranks** and nonperiodic correction by using the trivial game. All statements concern the constructed graphs. No rate assertion for arbitrary nonattained values is made.

### Background and ingredients

The question of bounded numerator error on a common sequence of ranks appears in [Ganz, §16](https://hexagonmath.org/pdf/2612.09426v1#page=51). [NuShen, *One Missing Dimension*, Appendices F–H](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Graph-Theory/One-Missing-Dimension/paper.pdf#page=18) supplies the transfer graph, binary tree, controlled comparison and a simultaneous sequence with numerator error eight. We use the sign constructions of [Slofstra, §4](https://arxiv.org/pdf/1703.08618) in the matrix form in Ganz, Lemmas 10.1–10.2 and NuShen, Appendix G. The required constructions are proved below.

The new steps here use a cyclic shift to control every dimension, recover the exact tree loss from a decreasing sequence of quotient dimensions, and impose a linear system on a subspace containing the omitted root. This last subspace may be much larger than the root. A game requiring large dimension therefore does not enlarge the eight-unit signal.

## 1. Exact transfer, including nonsymmetric matrices

A packing of a graph $H$ assigns idempotents to vertices in a common space with products zero on ordered edges. In the projective models require self-adjointness. Write $M_H(m)$ for the maximum sum of ranks in dimension $m$, allowing zero ranks. Use $M_H(0)=0$. In a field model, possible images $U_i$ are characterized by
$$
 U_i\cap\sum_{j\sim i}U_j=0.
$$
Indeed one can project onto each $U_i$ with kernel containing its neighboring sum. In a projective model use pairwise orthogonality on edges.

For $H$ on $n$ vertices let $L$ consist of a clique of private vertices $b_i$, a copy $x_i$ of $H$, and a vertex $c$. Add $cx_i$ for all $i$ and $b_ix_j$ precisely for $i\ne j$. Take $G=\overline L$. Then
$$
 D(r)=nr+\min\{m:M_H(m)\ge r\}. \tag{1}
$$
For fitting matrices the equivalent problem on $L$ uses idempotents of common rank $r$. Factor the matrix through its column space in blocks $W_iU_j$, so $W_iU_i=I_r$ and the idempotents are $U_iW_i$. Conversely factor an idempotent through its image in this form to obtain a fitting matrix of rank at most the ambient dimension.

For the upper bound shrink the images of a packing to dimensions $a_i$ summing to $r$. Add $n$ private blocks of dimension $r$, one for each $b_i$, and give $x_i$ its shrunk image and $r-a_i$ coordinates of block $i$. Give $c$ all leftover coordinates. For the converse denote the idempotents by $B_i,X_i,C$. The kernel $R$ of $\sum B_i$ has dimension $m=D-nr$ and is the common kernel. Put $U_i=\operatorname{im}X_i\cap R$, $S=\sum U_i$. Starting with $S$ and adjoining the images of $X_i$ in order increases dimension by $r-\dim U_i$ at step $i$. The earlier space lies in $\ker B_i$ and the new image in all other $\ker B_j$. The total lies in $\ker C$. Hence
$$
\sum_i\dim U_i+m-\dim S\ge r.
$$
The $U_i$ satisfy the required image conditions. Add a complement of $S$ in $R$ to one image, orthogonally in the projective case. This preserves those conditions, proving (1).

For the graph join, which adds every edge between two graphs,
$$
 M_{A\vee B}(m)=\max_{u+v=m}(M_A(u)+M_B(v)). \tag{2}
$$
Direct sums give one direction. Orthogonal spans give the converse in the projective models. In the idempotent case let $S_A,S_B$ be the two spans. Keep $B$ in $S_B$ and pass $A$ to $(S_A+S_B)/S_B$. Every $A$-image injects and stays disjoint from the sum of its internal neighbors because the original projection kills $S_B$ and those neighbors. Unused dimensions can be added freely.

## 2. Two systems of involutions

Work first in characteristic different from two. A sign is an involution $x$ with selected idempotent $(I+x)/2$. Products of letters below are words in signs, with inverses obtained by reversal. Each indicated permutation can be written as two involutions. On each cycle indexed so it acts by adding one, use the reflections $j\mapsto-j$ and $j\mapsto1-j$ in that order. In the projective models all signs are required to be self-adjoint.

### The cyclic system

In dimension $t>0$ let $V,U$ each be a word of two signs. Require
$$
 UVU^{-1}=V^2,\qquad K=VWV^{-1}W
$$
with $W,K$ signs. The good space is the negative eigenspace of $K$. The minimum lost dimension is
$$
 c(t)=\begin{cases}1&t\text{ odd},\\2&t\text{ even}.\end{cases}
 \qquad c(0)=0. \tag{3}
$$
Indeed loss zero means $WVW=-V$. Over an algebraic closure the nonempty finite spectrum of $V$ is then closed under negation and is permuted by squaring. The two distinct eigenvalues $\lambda,-\lambda$ have the same square, impossible. Also $\det K=1$ forces even good dimension. For odd $t$ take $V$ the translation by one and $U$ multiplication by two on the cyclic set of size $t$. Take $W$ alternating in sign on representatives $0,\ldots,t-1$. Only the wraparound fails to change sign, so exactly one dimension is lost. For positive even $t$ use two odd summands.

### The tree system

Use idempotents $P,Q,R_0,R_1$ given by signs and words $V,U_0,U_1$ of two signs each. Impose
$$
 Q=VPV^{-1},\quad R_i=U_iQU_i^{-1},\quad R_0R_1=R_1R_0=0,
$$
$$
 PQ=QP,\qquad PU_i=U_iP,\qquad VU_iA=U_iVA,\quad A=PQ.
$$
The good idempotent is $R_0+R_1$. Denote its complement by $B_0$. In dimension $t$ the minimum loss is
$$
 \mu(t)=\min\{j:t=\textstyle\sum_{i=1}^j(2^{k_i}-1),\ k_i\ge1\}. \tag{4}
$$
The empty sum gives zero. Put $T=VP$. Then $QT=T$ and $TU_iQ=U_iTQ$. Induction gives $T^hU_iQ=U_iT^hQ$ for all $h\ge0$, since $QT^hQ=T^hQ$. Thus $T^hR_i$ has image in $\operatorname{im}R_i$ and rank $a_{h+1}$, where $a_h=\operatorname{rank}T^h$, using $Q=TV^{-1}$. Write
$$
 b_h=a_h-2a_{h+1}
 =\dim\left(\operatorname{im}T^h\big/T^h(\operatorname{im}(R_0+R_1))\right).
$$
The induced maps of consecutive quotients by $T$ are surjective. Hence $b_h$ decreases weakly, starts at the loss and eventually vanishes because $a_{h+1}\le a_h/2$. Expanding the recurrence gives
$$
 t=\sum_{h\ge0}2^h b_h=\sum_{k\ge1}(b_{k-1}-b_k)(2^k-1).
$$
This proves the lower bound. For the reverse use one summand per tree of binary words of length less than $k$, including the empty word. Let $P$ select lengths below $k-1$, $Q$ words starting in zero, $R_i$ words ending in $i$. Let $V$ prepend zero on $P$ and extend by a bijection of complements. Let $U_i$ fix the empty word and send $bw$ to $w(b\oplus i)$. On an internal word $0w$ both required compositions yield $0wi$. Precisely the empty word is lost. Take direct sums.

### The optional game constraint

For the given binary system use extra signs $Y_j$ and a selected idempotent $B$, commuting with the $Y_j$. Impose $BB_0=B_0B=B_0$. Within each equation require its signs to commute and their product to be $I$ for right side zero and $I-2B$ for right side one. No commutation of the $Y_j$ with tree variables is imposed.

By [Slofstra, Theorem 3.2 and Corollary 1.4](https://arxiv.org/pdf/1703.08618), existence of finite positive-dimensional complex self-adjoint signs solving those equations with $B=I$ is undecidable. In the solution group formulation restrict to the negative eigenspace of the central involution. Conversely such signs represent the group with central involution $-I$.

Existence is equivalent across both orthogonal and all characteristic-different-from-two models. Indeed any solution gives a finitely generated linear group containing $-I$. By Mal'cev's residual finiteness theorem it has a finite quotient separating $-I$ from $I$. Equivalently reduce the finitely generated entry ring of the generators and their inverses, with $1/2$ adjoined, modulo a maximal ideal. Its residue field is finite by the standard finite-type field lemma over the integers. For the resulting finite group with nontrivial central involution $z$, use the action by left translation on differences $e_g-e_{zg}$ with one representative per pair. This is by signed permutations, $z$ acts by $-I$, and involutory generators are symmetric. The same matrices work over every field of characteristic different from two.

In each model let $p$ be the least positive solution dimension of the game equations alone with $B=I$, or infinity if none exists. The gated tree in positive dimension $t$ requires $t\ge p$ because $B_0$ is nonzero by (4), and restriction to $B$ gives a solution. Conversely if $t\ge p$ one can still achieve (4). Choose a multiple of $p$ between $\mu(t)$ and $t$, inclusive. For $p\ge\mu(t)$ use $p$. Otherwise the least such multiple is at most $2\mu(t)-2\le t$ for $t\ge3$, since using threes and ones gives $\mu(t)\le\lceil t/2\rceil$ for $t\ge3$. The smaller cases are immediate. Select a coordinate subspace of this dimension containing all omitted roots, place solution copies there and take every $Y_j=I$ on the complement. This explains why a large minimum game dimension does not multiply the tree loss.

## 3. Enforcing exactly eight copies

We describe a finite list of sign conditions for each system. Every final condition is a table of allowed joint signs on commuting inputs. An input may have several occurrences. An output in a truth table is just another commuting sign. In particular idempotent intersections, complements, disjointness and unions of commuting idempotents are truth tables, as is conditional selection
$$
 C_A(x)=Ax+I-A
$$
when the selecting idempotent $A$ commutes with $x$. Give the good idempotent a designated sign, positive on the good space. Call all signs used to specify the system, including this one, the base signs.

We require two properties. Every exact solution of the final tables in characteristic different from two restricts on the base signs to eight identical copies of a solution of the specified system. Conversely an optimizing solution built in §2 lifts in eight times the dimension, preserving these copies. Here are the details.

**Restricted words.** The equations outside commuting tables are of the form $wA=A$, where $w$ is a word in base signs and $A$ either $I$ or the tree idempotent $PQ$. Indeed conjugacies of idempotents are conjugacies of signs, ordinary word equalities use the inverse on the left, and the restricted tree equality uses $w=(U_iV)^{-1}VU_i$.

Introduce signs $z,f$ commuting with all base signs and require $fzf=-z$. Intermediate conjugacies will be eliminated below. Write $B'=(I+z)/2$, $N=I-B'$. Let $W'$ be the word in letters $C_{B'}(x)$ corresponding to $w$. Form $D'=W'f(W')^{-1}$ by conjugating one letter at a time. Require $C_A(D')=C_A(f)$, including commutation with $A$. Then
$$
 W'=B'w+N,\qquad D'N=wfN,\qquad wfNA=fNA.
$$
Multiplying the last equality on the left by $f$ yields $wNA=NA$ and on the right by $f$ gives $wB'A=B'A$. Thus $wA=A$.

Conversely duplicate the base signs, take $z=\operatorname{diag}(I,-I)$ and let $f$ interchange the blocks. The resulting $D'$ has off-diagonal blocks $w,w^{-1}$ and diagonal blocks zero. For the tree witnesses $wA=A$ also gives $Aw=A$ by orthogonality of the permutation words and symmetry of $A$. The global word tests have $w=I$. Thus the selected comparisons hold even if extra game signs over a field were nonsymmetric, since those signs occur only in commuting tables.

**Conjugacy elimination.** For each current sign $x$ add signs $y_x,z_x,w_x$ and a common $g$. Require the commuting products $y_x z_x=x$, $g w_x=x$, and the conjugacy $g y_xg=z_x$. Replace any old $aba=c$ by $w_a y_b w_a=z_c$. Conjugating this last equation by $g$ gives $w_a z_b w_a=y_c$. Multiplication gives $w_a b w_a=c$, and $g$ commutes with every old sign, so $aba=c$. For a lift, duplicate the existing signs again, take $y_x=\operatorname{diag}(x,I)$, $z_x=\operatorname{diag}(I,x)$, $g$ the interchange, $w_x=g\operatorname{diag}(x,x)$. In each resulting conjugacy $iji=k$ the lift has $jk=kj$.

The six commuting products below replace each such conjugacy with fresh local signs.
$$
 ia=b,\quad jb=c,\quad cd=e,\quad ie=f,\quad kf=h,\quad ad=h.
$$
These force $iji=(ab)(bc)(ef)=a(ce)f=adf=hf=k$. For the third doubling write $D(x,y)$ for block diagonal and $O(x,y)$ for the matrix with off-diagonal blocks $x,y$ in that order. Duplicate existing signs and set
$$
 a=O(i,i),\ b=O(I,I),\ c=O(j,j),\ d=O(ji,ij),
 \quad e=D(jij,i),\ f=D(jk,I),\ h=D(j,k).
$$
The six products have respective values $O(I,I),O(j,j),D(jij,i),D(ijij,I),D(kjk,k),D(j,iji)$, as required. All are involutions because $iji=k$ and $jk=kj$. A product of two involutions that is itself an involution forces commutation. These formulas preserve self-adjointness in the orthogonal models.

**Multiplicity.** Finally add three pairs $(Z_i,X_i)$ of signs commuting with every base sign. For each pair of indices $i<j$ impose a magic square whose upper left two-by-two block is
$$
 \begin{pmatrix}a&b\\c&d\end{pmatrix}
 =\begin{pmatrix} Z_i&Z_j\\X_j&X_i\end{pmatrix}.
$$
Use fresh remaining entries. Each row and column is a commuting parity table of product $I$, except the last column with product $-I$. These tables give commutation between different indices. The last entry equals $(ac)(bd)=-(ab)(cd)$, giving $cb=-bc$. Also $(ac)(bd)=(bd)(ac)$ then gives $ad=-da$. Conversely these relations fill the square using products of the first two entries in each row and column, since the two sign changes cancel in the last row and in the last column.

Thus the $Z_i$ split the space into eight simultaneous eigenspaces. The $X_i$ identify them by independent sign flips and intertwine all base signs. Restricting the recovered base equations to one sector proves the first property. Conversely on the three doubling factors take the ordinary diagonal signs and coordinate flips, completing the squares. These need commute only with the base signs, which were copied identically. This proves both properties.

## 4. Turning loss into an exact graph invariant

Encode the final list by a graph of cliques, called one copy. Each sign has a two-vertex clique and each table has one clique indexed by allowed rows. Join a row to the opposite sign vertex of each declaration. All tables can have nonempty sets of allowed rows. Even an inconsistent equation on no variables is encoded by requiring $B=0$. In a packing in dimension $m$, a clique has total rank at most $m$. If every clique reaches $m$, each sums to the identity. In characteristic different from two recover the sign from its positive projection. On every row image the incident signs have the declared values because the opposite projections kill that image. The rows span, proving all table conditions. Conversely for a satisfying assignment use the two spectral projections and the products prescribed by each allowed row. Commuting involutions split into joint eigenspaces, so every clique is full.

Take **32 disjoint copies** of the graph for each system separately. In the cyclic graph add two separate singleton vertices, in the tree graph one. Each singleton is joined precisely to the negative vertex of the good sign in every copy of its system. For $q$ take the maximum of 32 and the two counts of designated cliques, including the singletons. Pad the smaller or both with isolated vertices until there are $q$ cliques each. Call the resulting graphs $C,T$. Write $J$ for $q-1$ mutually nonadjacent vertices, and set
$$
 H=C\vee T\vee J.
$$
Apply (1) with $n=|V(H)|$. For total rank $s$ in dimension $m$ call $qm-s$ the deficit.

In any packing of $C$ or $T$ of deficit at most 31, one of the 32 copies has every clique full, by integrality. In characteristic different from two this forces dimension $8t$. Each singleton image is contained in the recovered good space of that copy. Therefore the cyclic deficit is at least $16c(t)$ and the tree deficit at least $8\mu(t)$, with the tree requiring $t=0$ or $t\ge p$. Conversely these costs are attained in their allowed dimensions by duplicating the same full assignment in all copies and giving the singletons the good projection. This construction of packings applies even when the displayed cost exceeds 31.

In characteristic two, each copy already loses at least $m/4$. To prove it use just one of its magic squares. For each square sign let $M_x$ be the negative projection and $B_x$ the pair sum. In a triple table let $S$ be the sum of all row maps, $W_x$ the sum of rows declaring $x$ negative. The edge conditions give $B_xW_x=M_xS$. Thus
$$
 \operatorname{rank}(M_x-W_x)\le e_x+e_S,
 \qquad e_x=\operatorname{rank}(I-B_x),\quad e_S=\operatorname{rank}(I-S).
$$
With parity bit $b$ the three $W_x$ sum to $bS$ in characteristic two, so $\operatorname{rank}(\sum M_x-bI)\le\sum e_x+4e_S$. Adding the six row and column expressions cancels each $M_x$ twice and leaves $I$ up to sign. Rank subadditivity gives $m\le 2\sum_x e_x+4\sum_S e_S$, at most four times the copy's deficit. The 32 copies consequently lose at least $8m$. By (2) all dimension can optimally be spent on $J$, which loses just $m$. This proves the claimed characteristic-two formula by (1).

## 5. The exact profile

In each other fixed model, for integers $m\ge0$ put
$$
 \delta(m)=
 \min_{\substack{8u+8v+b=m\\v=0\ \text{or}\ v\ge p}}
 \left(16c(u)+8\mu(v)+b\right), \tag{5}
$$
over nonnegative integers. For unrestricted fitting use the minimum $p$ over fields of characteristic different from two, taking infinity if there are no solutions. The larger admissible set for smaller $p$ justifies this choice, and $J$ alone matches the characteristic-two alternative. For the trivial game take $p=1$.

All costs in (5) are realizable by (2). The choice $v=0$ alone achieves cost at most 31 for every $m$. Use $J$ alone for $m<24$ and otherwise take the largest odd $u$ with $8u\le m$, leaving at most 15 dimensions. Hence an optimum has total deficit at most 31. By (2) it decomposes into parts of nonnegative deficit, each at most 31. The full-copy argument now proves
$$
 M_H(m)=qm-\delta(m),\qquad
 D(r)=nr+\min\{m:qm-\delta(m)\ge r\}. \tag{6}
$$
In the unrestricted case (6) means the maximum packing over fields followed by the indicated minimum. This gives a direct formula at every rank with no game parameter in the trivial example.

For $m>0$ the deficit is positive, and $qm-\delta(m)$ increases strictly since $q>31$. If $m$ is the first crossing at $r$, then
$$
 \delta(m)\le E(r)=qm-r\le q+\delta(m-1)-1.
$$
This proves the bounds and nonattainment. The lower endpoint occurs at $r=qm-\delta(m)$.

When $p=\infty$, for $m\ge24$ the cost is exactly $16+((m-8)\bmod 16)$. Indeed among odd $u$ the largest is best, any positive even $u$ is beaten by $u-1$, and the largest odd choice is no worse than $J$ alone. Then (6) makes $E(r+16q)=E(r)$ eventually, with lower limit 16.

When $p<\infty$, for all sufficiently large $m$ a cost of at most eight forces $u=b=0$, $\mu(v)=1$, $m=8v$. Conversely $v=2^k-1\ge p$ gives cost eight. Thus the lower limit is eight and the stated description of $E(r)=8$ follows by the first-crossing bounds. The gaps in this infinite set tend to infinity.

Finally a semilinear set of feasible $(r,D)$ has ultimately periodic intersection parameters on the line $qD-(qn+1)r=8$ by the Presburger characterization of semilinear sets. In the second alternative these parameters are exactly the nonperiodic eight-level set up to finitely many exceptions, since eventually no smaller correction occurs. In the first alternative the entire epigraph is semilinear by the periodic formula and finite initial portion. Feasibility here allows all dimensions above the minimum by padding. For actual fitting ranks every intermediate integer up to $|V(G)|r$ is also possible. Replace individual scalar columns of a minimum matrix successively by the corresponding identity columns, preserving the fitting constraints and changing rank by at most one at each step. Intersecting with this upper bound therefore gives the same dichotomy for actual fitting ranks.

For the comparison graph drop the tree part and keep $C\vee J$. Restore the original number $n$ of vertices by replacing a vertex by an adjacent clique of twins with identical external neighbors. This preserves every packing maximum because their maps can be summed, or a map assigned to one twin and zero to the others. The comparison has exactly the $v=0$ profile. Equality at all ranks and equality on a tail are each equivalent to absence of a perfect strategy. The constructions depend only on the binary system, never on deciding the auxiliary parameter $p$.

All proofs are mathematical arguments. The undecidability input is Slofstra's finite-dimensional result, independent of any conjectural graph-value construction.

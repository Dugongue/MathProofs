# Which proportions of finitely many channels attain Shannon capacity?

For finite nonempty simple graphs put $\Theta(X)=\sup_{k\ge1}\alpha(X^{\boxtimes k})^{1/k}$, where $\alpha$ denotes independence number. In a strong product two words are confusable if their entries are equal or adjacent at every coordinate. A code is an independent set. Fix $d\ge1$. For $a\in\mathbb N_0^d$ write $n=|a|=\sum_i a_i$ and $G[a]=\boxtimes_iG_i^{\boxtimes a_i}$, using a single vertex for empty products. Suppose $\Theta(G[a])=K^n$ for all $a$, for an integer $K\ge2$. Define
$$
S=\{a: \alpha(G[a])=K^n\},\qquad D=\{a/|a|:a\in S,\ a\ne0\}.
$$
Thus $a/|a|\in D$ iff $G[a]$ attains its capacity at some finite power. Collinear nonzero integral vectors have a common positive multiple and codes concatenate.

**Theorem 1.** The possible sets $D$ are exactly the computably enumerable subsets of the rational standard simplex closed under rational convex combinations, including the empty set. From an enumerator and an integer $C\ge2$ one can effectively produce connected graphs and $K$ with fitting matrices of rank $K$ over $\mathbb F_{41}$ such that simultaneously
$$
(1-C^{-n})K^n\le\alpha(G[a])\le K^n\quad(n\ge1).
$$

For two graphs this gives precisely the enumerable rational intervals, with all endpoint conventions compatible with enumerability. This classifies the saturation of $S$ under taking positive integer multiples as witnesses. The classification of $S$ itself in Shah's Question 1 remains open.

Necessity follows by enumerating finite codes. A convex combination of attained proportions $a^j/|a^j|$ with rational weights $w_j$ uses numbers of copies proportional to $w_j/|a^j|$, clearing denominators.

The starting points are [Ganz, §18](https://hexagonmath.org/pdf/2612.06949v1#page=54), [Shah, §§2–8](https://hexagonmath.org/pdf/2612.11774v1) and [Goel, Lemma 3 and the complementary graph construction](https://hexagonmath.org/pdf/2612.07224v1). Shah obtains one undecidable cut via separated digits and an orbit of a scalar eigenvector. We use exact tests of rational frequencies, nondeterministic return paths and a simultaneous spectral conclusion without assuming commutation of the averaged colors. We give the multicolor graph transfer in §§4–5, using the finite matrix ingredients of Goel.

## 1. Tile systems

A finite alphabet has colors in $[d]$ and permitted triples (center, right, above). Periodic tilings use a finite rectangular torus. An operator model consists of commuting unitaries $U,V$ on a nonzero finite-dimensional complex Hilbert space and a resolution of the identity by orthogonal projections $P_t$ indexed by tiles. The three families $P_t,UP_tU^*,VP_tV^*$ commute pairwise. Each forbidden triple has zero product. Zero projections are allowed. Write $Z(g)=\sum_tg(t)P_t$ and $F_i=Z(1_{\mathrm{color}=i})$. The frequency vector consists of normalized traces of $F_i$. Local rules hold on a common eigenbasis of the three families and hence as operator identities or order inequalities.

**Transfer lemma.** If every color centers some permitted triple, the graphs can be constructed with the capacity identity and the bounds of Theorem 1 so that every periodic tiling has count vector in $S$ and every $a\in S$ of length $n>0$ yields an operator model of frequencies $a/n$ and dimension $nR^{2n}$. Here $R$ is a power of an absolute positive integer $R_0$.

To ensure the hypothesis, adjoin one dead tile per color with only the triple (dead tile, poison, poison), where a further tile called poison has no centered triple. Summing forbidden products shows first that poison has zero projection, then that every dead tile does. None can occur in a tiling. This avoids deciding which colors can occur.

## 2. A recognizer for any enumerable set A of rational proportions

Use a finite program with finitely many nonnegative counters, increments, guarded decrements, zero tests, state changes and binary guesses. These operations suffice for semidecision. Two stacks and finite control simulate a tape, encoding each stack with its top digit least significant in a fixed base with nonzero digits. Push and pop use multiplication with addition and division with remainder, implemented by transfers via scratch counters. Equality of rational inputs with enumerated vectors is testable by cross multiplication.

Every row carries a horizontally constant control label recording state and chosen branch. The row above has the prescribed successor state. Colors are constant vertically. Immediately after a distinguished halt row the program starts with counters and $d$ accumulators zero.

* Perform a guessed positive number $q$ of rounds. In a round guess bits $c_i$, and replace each real accumulator $x_i$ by $x_i+y_i-c_i$ within $[0,1]$, where $y_i$ is color frequency. Count the rounds and the ones guessed in each coordinate, obtaining $q,p_i$.
* On exiting the loop require every accumulator to be zero. Semidecide $(p_i/q)_i\in A$. Only success allows halt. Reset at halt and repeat.

The guesses are finite choices per step. Bookkeeping takes extra steps. Denote above by $+$ and right by $r$. These are the finite triple rules implementing the program.

1. Represent a counter $m$ by a bit $z$ of intended average $2^{-m}$. Use $z^+=\lambda z+h^r-h$ with $\lambda=1/2,2,1$ for increment, decrement or no change and a separate carry in $\frac12\mathbb Z\cap[-1,2]$. Zero requires $z=1$, positivity requires $z+z^r\le1$. Halt sets $z^+=1$ instead.
2. Use accumulator bits with round transition
$$
b_i^+=b_i+1_{\mathrm{color}=i}-c_i+h_i^r-h_i,\qquad h_i\in\mathbb Z\cap[-d-3,d+3].
$$
Copy between updates, test zero by $b_i=0$ and reset by $b_i^+=0$ at halt.
3. As in Shah, use $s\in\{1,\ldots,6\}$ and a horizontally constant $\mu\in\{2,1/3\}$. Away from halt require $s^+=\mu s+h_s^r-h_s$ with carry in $\frac13\mathbb Z\cap[-1,2]$. Halt imposes no condition on $s^+$.

**Periodic realization.** Given $y\in A$ choose a denominator $q$ and $p_i=qy_i$. Place events of color $i$ at times $j/y_i$ for $1\le j\le p_i$ when $y_i>0$. Sort the $q$ events with fixed tie breaking and repeat their colors horizontally on every row. The count $N_i(k)$ among the first $k$ positions differs from $ky_i$ by at most $d+1$. At the time $t$ of event $k$ in one period the counts differ from $ty_i$ by at most one and $|t-k|\le d$. Extend by periodicity. Choose $c_i=\lfloor jy_i\rfloor-\lfloor(j-1)y_i\rfloor$ at round $j$. The accumulators return to zero after $q$ rounds.

Represent average $x$ by successive differences of $\lfloor kx\rfloor$. For $x'=x+y_i-c_i$ take $h_i(k)=\lfloor kx'\rfloor-\lfloor kx\rfloor-N_i(k)+kc_i$. The discrepancy bound gives the asserted range. For $x'=\lambda x$ use $h(k)=\lfloor kx'\rfloor-\lambda\lfloor kx\rfloor=\lambda\{kx\}-\{kx'\}$. Differencing gives both rules. A positive counter has no two consecutive ones and zero has all ones. Start the auxiliary average at 6, doubling when at most 3 and dividing by 3 otherwise. It remains in $[1,6]$. A common multiple of $q$ and all row denominators is a horizontal period because the linear parts of the carries cancel. The finite accepting run including halt closes vertically. For dyadic $y$ one can choose a width with prime factors only 2 and 3.

## 3. A nonzero return path certifies all frequencies simultaneously

Let $\mathcal E$ average conjugation by powers of $U$ in the Cesàro sense. In an eigenbasis it drops entries between different eigenvalues of $U$, by summing a geometric progression. It preserves trace and order, commutes with conjugation by $V$ and allows factors commuting with $U$ to pass through on either side. A carry difference averages to zero. Put $W=V^*$ and $Y_i=\mathcal E(F_i)$. Each $Y_i$ commutes with $W$ by vertical constancy and with all control projections and $Z(\mu)$ by their horizontal constancy. The averaged counters and accumulators also commute with control projections. Here a control projection is the sum of tile projections for a set of labels.

Let $M$ be the orthogonal complement of the span of all simultaneous eigenvectors of the $Y_i$ whose eigenvalue vectors belong to $A$. It reduces $W$, every control projection and $Z(\mu)$ since these and their adjoints preserve each common eigenspace. It also reduces the self-adjoint $Y_i$ separately. We prove $M=0$.

Suppose $M\ne0$. Write $P$ for halt and $B=\mathcal E(Z(s))\ge I$. Averaging the last rule after multiplying on the right by $I-P$ gives
$$
W^* B W(I-P)=Z(\mu) B(I-P).
$$
If $P$ vanishes on $M$, compression gives $W_M^* B_M W_M=Z(\mu)_M B_M$. Taking determinants and canceling $\det B_M>0$ gives $2^u3^{-v}=1$ for multiplicities summing to $\dim M$, impossible. Thus choose a unit $\xi\in M$ at halt.

There is $j>0$ with $\langle\xi,W^j\xi\rangle\ne0$, since otherwise its forward orbit would be an infinite orthonormal sequence. Insert the sum of all branch projections at each intermediate step, and $P$ at both ends. Some term is nonzero. Follow that term until the first return to halt. Every prefix vector is nonzero and lies in $M$. This argument only needs one successful path. It does not require that the unitary preserve a guessed branch.

Indeed, for a label projection $L$ and its successor state projection $L'$ the local rule says $L\le W^*L'W$. Thus each step goes to a legal successor before the next branch projection. If $T$ is an averaged counter, away from halt $W^*TW L=\lambda TL$. After reset its eigenvalue is one. Inductively a prefix vector has eigenvalue $2^{-m}$, since the next projection commutes with $T$. The zero guard requires eigenvalue one and the positive guard forces at most $1/2$ by averaging. Thus all counter decisions agree with actual integers.

For an averaged accumulator $B_i=\mathcal E(Z(b_i))$ and a prefix vector $\eta$ after reset we have
$$
B_i\eta=(rY_i-p_i^{(r)}I)\eta ,
$$
where $r$ rounds have been executed with $p_i^{(r)}$ ones in that coordinate. This starts at zero. At an update $W^*B_iW L=(B_i+Y_i-c_i I)L$. Since $W$ commutes with $Y_i$ and the next projection commutes with both $B_i$ and $Y_i$, the formula propagates. Copy steps preserve it. At the zero guard the nonzero vector is therefore a simultaneous eigenvector for all $Y_i$ with eigenvalues $p_i/q$. The rest of the legal returning path certifies $(p_i/q)_i\in A$, contradicting membership in $M$.

Consequently the whole space has a joint orthonormal eigenbasis with tuples in $A$: distinct tuples give orthogonal subspaces by self-adjointness of a distinguishing coordinate. The trace vector is their rational average. This proves sufficiency in Theorem 1 by the transfer lemma, taking $A=D$ for any proposed enumerable rationally convex set.

## 4. Graph transfer and the dimension of the model

Here are the fixed inputs from [Goel, Lemma 3, pp. 8–10 and complementary graphs, pp. 7–8](https://hexagonmath.org/pdf/2612.07224v1), in the form used in [Shah, Lemmas 5 and 7](https://hexagonmath.org/pdf/2612.11774v1). A fitting matrix has diagonal ones and zeros at all nonconfusable pairs. Its rank bounds code size by restriction to an identity submatrix. Fitting matrices tensor under strong products.

* For any finite nonempty index set $Z$ there are symmetric outgoing and incoming matrices $O_L,I_L$ on $Z\times[R]$ with diagonal ones over each $L$ among the prime fields of orders $41,53,71,83$ and the reals. Their ranks multiply to at most $R$ for each field and the real matrices are positive semidefinite. If the outgoing comparison in one field and incoming comparison in another are both nonzero on the same pair, the two indices coincide. For the same field this conclusion holds when the $Z$ entries coincide. The bit-by-bit tensor construction in Goel uses a fixed free alphabet for each bit, so $R=R_0^b$ for a fixed $R_0$ and a positive bit length $b$ encoding $Z$.
* There are graphs $D_*,B_*$ of fitting ranks at most $\delta,\beta$ over the field of order 41, with $\alpha(B_*)=\beta$, $\alpha(D_*\boxtimes B_*)\ge\delta\beta$ and fitting rank of $D_*$ strictly below $\delta$ over the field of order 83.

All these choices are effective. We detail the argument from these inputs because recording the counts of every color requires more than just applying a binary bound to each color separately.

**Letters.** Write $W_j$ for the integral $\ell^1$ ball of radius $j$ in the plane, $W=W_2$, and $I=\{(u,v)\in W^2:v-u\in W\}$. A letter displays a tile and a tag at every displacement in $W_3$. Its central triple at $0,e_1,e_2$ is a permitted patch. Its central color selects the graph $X_i$ to which the letter belongs. A tag has two slots B and C, each blank, special symbol L, or a member of a cyclic group of prime order exceeding $2|W|+2|I|+3$. Reserve distinct group elements D and $a_{uv},b_{uv}$ for the indexed pairs. Label every unordered pair of distinct group elements by a displacement $w\in W$ so each label connects the group: assign one distinct nonzero difference up to sign to each label, giving a spanning cycle, then assign leftovers to zero.

For $g=e_1,e_2$ the outgoing port records the pair of radius-two arrays centered at $0,g$ and the incoming port records the pair at $-g,0$. Assign distinct primes $p_{g,o}$ to all direction-record pairs, and let $M_g$ be their product in direction $g$. Each port freely chooses $\sigma\in[M_g]$ and $r\in[R]$, splitting $\sigma$ by a fixed bijection into components of sizes $p_{g,o},M_g/p_{g,o}$ for its record. Apply the first input with $Z$ the set of triples $(g,o,\sigma)$. Write $N$ for the number of tags, $Q_0=R^2 M_{e_1}M_{e_2}$ and $Q=NQ_0$.

**Tests.** Two letters of the same graph are confusable if some field test passes. Each requires nonzero outgoing and incoming comparisons in that field on all corresponding ports. Additional requirements are as follows.

* At 41 and 83, require equal central tags and equal outgoing $\sigma$ values.
* At 53 and 71, require equal central tags. At matching records require equal first components outgoing and second components incoming for 53, reversing the choices for 71.
* Over the reals require equal outgoing $\sigma$ values and absence of the detections below. A change compares two letters in the indicated slot at the center unless displaced explicitly. In a blank versus nonblank change its side is the nonblank letter.

1. Detect a change between group elements at $w$ labeled $w$. At zero require equal patches as well.
2. Detect a blank versus $a_{uv}$ change in B unless C at $v-u$ has a blank versus $b_{uv}$ change on the opposite side. Use the reverse rule for C with displacement $u-v$. Also detect jointly those two changes at $u,v$ on opposite sides when patches agree.
3. Detect a blank versus L change unless the other slot somewhere in $W$ changes between blank and D. Detect D versus L unless the other slot somewhere in $W$ changes between blank and nonblank.
4. Detect all remaining central kinds of changes, including blank versus D. This never overrides exceptions above or applies to group versus group.

At 41 and 83 the product of the four port entries and equality indicators for the central tag and outgoing symbols fits $X_i$. Its rank is at most $Q$ by the tensor rank bound, or $Q_0$ with central tag fixed. Thus a code on $n$ sites has at most $Q^n$ words. Call equality full.

**From tilings.** Place the displayed arrays using the given torus. Independently choose each site tag and the pair $(\sigma,r)$ on each positive directed step, copied at both ends. This gives $Q^n$ distinct words. Suppose two pass a choice of field test at every site. A switch of fields along an edge forces agreement of its entire record and symbols. Therefore all sites within distance two of a changed central tag use the same field as the change, necessarily real, since a first switch would record the change. Blank versus D is impossible. A blank versus $a_{uv}$ change in B requires its opposite C partner at $v-u$, producing the joint detection at the site displaced by $-u$ since the tiling is fixed. The reverse argument handles C. Blank versus L would require blank versus D, so all blank statuses agree. D versus L is then impossible. A change between group elements labeled $w$ gives a detection at displacement $-w$ from the changed site. This excludes all tag changes. Consequently records agree. At edges with the same field the two ends together force equality of $\sigma$ and then of $r$. Thus the words coincide.

**From full codes.** For a word $X$ write $m_{g,o}$ for its outgoing minus incoming count of record $o$ in direction $g$ and $\eta(X)=\prod p_{g,o}^{m_{g,o}}$. At a fixed central tag array guess uniformly and independently at every port and possible record the component tested by 53. The retention probability of $X$ is $(M_{e_1}M_{e_2})^{-n}/\eta(X)$. On survivors the port matrices alone tensor to an identity since distinct survivors must fail the test. Hence at most $R^{2n}$ survive. Taking expectations and summing over arrays yields $\sum_X1/\eta(X)\le Q^n$. Using 71 gives $\sum_X\eta(X)\le Q^n$. Fullness forces equality termwise in $\eta+1/\eta\ge2$. Thus all $m_{g,o}=0$ by unique factorization.

Within each word match equal records to obtain permutations in both directions and use inverse permutations for negative steps. The overlapping arrays imply that any shortest path of displacement $w\in W$ reads the displayed tile and tag there. Choose paths for opposite displacements to be inverses. In particular a unique marker in a slot appears at displacement $w$ from exactly one site.

Fix all outgoing symbols at all sites. Give each word the tensor of its real Gram vectors for all ports, in a space $H_0$ of dimension $\ell=R^{2n}$ by padding. Nonorthogonal distinct words must have a detection somewhere. Consider the following central arrays with all unspecified slots blank:

* a single group element in either slot at one site,
* two elements, in B and C respectively at two possibly coinciding sites, of types (D,D), (D,L) or (L,D).

For any one array the words form an orthonormal basis of $H_0$. Indeed no central change is possible, and the only possible displaced changes in each slot are blank versus its one marker, excluding detections 1 and the joint part of 2. Thus there are at most $\ell$ words. Every central array reaches $Q_0^n$ across all settings of outgoing symbols by fullness and the fixed-tag rank bound. Dividing over $(M_{e_1}M_{e_2})^n$ settings gives equality for each of the listed arrays.

We use repeatedly that if two diagonal operators in two bases have agreeing entries on every nonorthogonal cross pair, they agree by taking mixed matrix elements. The same holds on a subspace selected diagonally in both bases.

For a single B marker at $x$ take the diagonal projection selecting appearance at displacement $w$ from $i$. It is independent of marker value: changing between values labeled $w$ can only allow detection 1 at the unique appearance at $w$ in both words, so the event agrees across nonorthogonal pairs. Connectivity for that label suffices. Write the projection as $P_B(w,i,x)$ and define $P_C$ similarly. At $w=0$ the same comparison gives value independence of the patch at the marker, meaning independence of all its spectral projections.

We have
$$
P_B(w,i,x)=P_C(-w,x,i).
$$
Indeed start with D in B at $x$, insert L in C at $i$, then change it to D. The only possible detection at each comparison is the corresponding central change from rule 3. Disagreement on the indicated B appearance would disable it. Thus the projection persists into the double-D basis. Starting instead with C at $i$ gives the reverse appearance there, the same event by inverse paths.

Compare a single B marker $a_{uv}$ at $x$ with a single C marker $b_{uv}$ at $y$. On the range of
$$
\Gamma=P_C(v-u,x,y)=P_B(u-v,y,x)
$$
both exceptional displacements in rule 2 occur. Only the joint detection can distinguish nonorthogonal pairs. Thus the two appearance sites agree and their patches agree there. In particular
$$
P_B(u,i,x)\Gamma=P_C(v,i,y)\Gamma .
$$
Taking $u=v$ and $x=y$ identifies the slots, giving $P(w,i,x)$, and taking also $u=0$ identifies patch projections across slots.

On $H=H_0^{\oplus n}$ take the block matrix $T_w=(P(w,i,x))_{i,x}$. Columns are partitions of unity by unique appearance, rows by reversal. Hence $T_w$ is unitary, $T_{-w}=T_w^*$ and $T_0=I$. Summing the preceding joint identity over $x$ yields $T_uT_{v-u}=T_v$. In particular $U=T_{e_1}$ and $V=T_{e_2}$ commute.

For any tile function $z$ let $Z_{w,i}$ read $z$ at $w=0,e_1,e_2$ from the marker at $i$ in its single-marker basis. Patch independence makes this well-defined. Use the joint comparison with $(u,v)=(0,w)$ and $(x,y)=(i,j)$. On the range of $P(w,i,j)$ the joint detection is at $i$ and the second word reads its central tile of $j$ at displacement $w$ from $i$. Thus
$$
Z_{w,i}P(w,i,j)=P(w,i,j)Z_{0,j}.
$$
Consequently the block diagonal operators of right and upper readings are conjugates by $U,V$ of the central reading. Taking tile indicators gives precisely the required operator model because every summand reads an allowed patch in one basis. Its color $i$ projection has trace $a_i\ell$ by the definition of the graphs. This proves the asserted dimension and all frequencies at once.

## 5. Passing from full codes to capacity

Write $mX$ for disjoint copies and $\vee$ for graph join. Fitting ranks over one field are subadditive for disjoint unions and bounded by the maximum for joins, by direct sum and by padding row-column factorizations into the same space respectively.

For joins $A_i\vee B_i$ with ranks at most $k$ on the first side and strictly below $k$ on the second, any code of size $k^n$ in their product avoids all second sides. Indeed choose such padded factorizations. Tensor columns $c_X$ and rows $r_X$ on the code are dual bases, so $\sum_X c_Xr_X=I$. Fix a site. The sum over words using the second side there is unchanged if one transforms just its second-side columns by any invertible matrix and rows by its inverse, since the other terms are fixed and the identity persists. Its image therefore lies in every translate of the proper column subspace at that site tensored with the remaining factors, hence is zero. But this sum fixes each included column, proving the assertion.

Choose $m$ so large that $\gamma=\delta/(\delta+m\beta)$ satisfies $2\sqrt\gamma\le1/C$. Form
$$
J_i=(\delta X_i)\vee(QD_*),\quad J'_i=(\beta X_i)\vee(QB_*),\qquad
G_i^0=J_i\sqcup mJ'_i,\quad K=Q(\delta+m\beta).
$$
The ranks over the field of order 41 are at most $\delta Q,\beta Q,K$ respectively. Words split into patterns choosing a disjoint component at every site. A pattern with $j$ first components has upper bound $(\delta Q)^j(\beta Q)^{n-j}$, summing to $K^n$ over patterns. A full code on $X_i$ attains every bound by using free copy choices. Conversely a code attaining the total attains the all-first bound. Apply the preceding join argument at 83 with $k=\delta Q$ to see it uses only copies of $X_i$. Splitting by the $\delta^n$ copy selections yields full codes since each class has at most $Q^n$ words.

Every pattern with $j\le n-j$ attains its bound unconditionally by pairing each $D_*$ with one $B_*$, using independent sets on leftover $B_*$ and free copy choices. Patterns do not interfere. The fraction of the total upper bound left uncovered is at most $\Pr[\mathrm{Bin}(n,\gamma)>n/2]\le 2^n\gamma^{n/2}\le C^{-n}$. Applying this to multiples and taking roots proves the capacity identity. Add one universal vertex to each graph. Replacing it anywhere in a code by a fixed original vertex preserves all separations, so the numbers are unchanged. A fitting factorization extends by duplicating an original row and column. The capacity lower bound forces rank exactly $K$. This proves the transfer lemma and Theorem 1.

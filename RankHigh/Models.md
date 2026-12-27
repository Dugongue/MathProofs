# Two matrices and a common target suffice for fractional Haemers approximation

Fix a field $k$ of characteristic different from two. Write $h_k(G)$ for the fractional Haemers bound of a nonempty finite simple graph. Let $\mathcal W$ be a finite nonempty list of nonempty **positive words** in two letters $X,Y$. Letters have no inverses and repetitions of words are permitted. Consider
$$
 E_k(\mathcal W)=\inf_{s\ge1,\ X,Y\in M_s(k)}
       \frac{1}{s}\sum_{w\in\mathcal W}\operatorname{rank}(I_s+w(X,Y)).
$$
Thus all terms measure distance from the same matrix $-I_s$. No relations are imposed on the two matrices.

**Theorem.** The following three problems admit effective reductions in both directions preserving values up to known additive integers. The reductions are independent of $k$.

1. Evaluate $h_k(G)$.
2. Evaluate $\mu_k(P)=\inf_{s,Z} \operatorname{rank}P(Z)/s$ for an integer affine matrix pencil. Its entries are integer linear combinations of $I_s$ and a tuple $Z$ of arbitrary $s$-square matrices. The pencil can be rectangular.
3. Evaluate $E_k(\mathcal W)$. One may restrict to lists for which some pair of positive integers $(a,b)$ gives all letter counts in
$$
 \{(a,b),(2a,2b),(3a,3b)\}.
$$
On the lists produced from pencils the same infimum holds on restricting both inputs to invertibles. In fact one may require $X$ to be a permutation matrix of order three and $Y$ to be an involution.

As a consequence any approximation gap for these word lists transfers without loss to ordinary fractional Haemers bounds. Over $\mathbb Q$ a single noncomputable value exists in any one of the three classes if and only if it exists in all three. Similarly the assertion that every right-c.e. real in $[0,1]$ occurs up to integer translation is equivalent for these classes. For the graph assertion one can increase any shift by adjoining isolated vertices, since their identity blocks split off. The proof below does not establish a noncomputable value.

## 1. Pencils as the intermediate problem

A fitting matrix for $G$ has diagonal blocks $I_s$, zero blocks on distinct nonadjacent pairs, and arbitrary other blocks. Minimizing its rank divided by $s$ gives $h_k(G)$ as an instance of problem 2.

The sum in problem 3 is the rank of a block diagonal polynomial matrix. Any occurrence of a product $UV$ in a block entry can be eliminated with a rank increase of $s$. More precisely for an entry $A+UV$ at position $(i,j)$ take out $UV$, add a last block column supported in row $i$ with entry $U$, a last block row supported in column $j$ with entry $-V$, and $I_s$ at the new corner. The Schur complement proves the claim. Splitting words until each entry is affine gives a two-variable pencil and an explicit integer shift.

The rest of the proof starts from a pencil $P$ of size $r$ by $b$, with $r,b\ge1$. We write $\mu=\mu_k(P)$, so $0\le\mu\le r$.

## 2. Recording a rank by signs

We use the [algebraic appendix](Appendix.md) and spell out the matrix presentation to which it is applied. A sign squares to identity, its positive event is half of identity plus half of the sign, and reversal fixes signs and reverses words. On block arrays reversal also transposes block indices. All equations include their reversals.

Adapt the corner construction of D. Ganz, *Universal optimal rate sets by changing one receiver price* (unrefereed manuscript). Impose a partition into four events, with three signs conjugating the first event $e$ to each of the others. Use the corner of $e$ for matrix variables, each written $euv e$ for two fresh signs. Introduce $r$ further events $q_i$ supported in $e$, so $eq_i=q_ie=q_i$, with no disjointness requirement. In this corner impose the single array identity
$$
 P(Z)=A\operatorname{diag}(q_1,\ldots,q_r)B ,
$$
where the constant identity in the pencil is replaced by $e$, and $A,B$ have respectively $r$ by $r$ and $r$ by $b$ new variable entries in the same corner.

Suppose the ambient dimension is $D$ and each equation has residual rank at most $\eta$. Then
$$
 4\sum_i\operatorname{rank}q_i\ \ge\ \mu D-C\eta . \tag{1}
$$
Indeed conjugacy makes the four ranks agree within $2\eta$. Their sum differs from $D$ by at most $12\eta$ by composing the addition map from the external sum of their images and the column of projections in the two orders. In one order the identity error has rank at most $\eta$ and in the other the twelve off-diagonal blocks each have rank at most $\eta$. Hence $4\operatorname{rank}e=D+O(\eta)$. Compressing the displayed array equation to $\operatorname{im}e$ gives a pencil of rank at least $\mu\operatorname{rank}e$ and an error of rank at most $rb\eta$. Factoring through the diagonal gives (1), also valid at a zero corner. The constant can be chosen effectively using $\mu\le r$.

Conversely for any tuple of size $s$, take $D=4s$ with four coordinate blocks. Use block swaps for the conjugacies. Distribute the rank of $P(Z)$ over $r$ coordinate projections of ranks at most $s$ in the first corner. A rank factorization gives $A,B$ as required. For every desired entry $H$ in this construction put
$$
 M=\begin{pmatrix}0&H^\top\\ H&0\end{pmatrix},
 \qquad v=\begin{pmatrix}M&I\\ I-M^2&-M\end{pmatrix}.
$$
Take $u$ to exchange the first two copies and fix the others. Both $u,v$ are involutions, and the first corners of $uv$ and $vu$ give $H$ and $H^\top$. Consequently all reversed equations hold as well. These exact models attain $4\sum_i\operatorname{rank}q_i/D$ arbitrarily close to $\mu$.

## 3. One integer penalty, two applications

Apply the sign-to-partition conversion in the [appendix](Appendix.md). Write $V$ for its event labels, $\mathcal E$ for its unordered conflicts including all within-partition pairs, $m_v$ for the partition multiplicities and $p$ for the number of partitions. Each $q_i$ has a binary partition with opposite part $\bar q_i$. A packing assigns idempotents $P_v$ in dimension $D$ with mutual products zero on conflicts. Set
$$
 \Delta=pD-\sum_v m_v\operatorname{rank}P_v .
$$
The finite penalty argument of the appendix bounds all sign-equation residual ranks by a fixed multiple of $\Delta$. This multiple is effective. Each recovered identity follows by polynomial operations from the partition equations and conflict products, so finite two-sided ideal certificates can be enumerated over dyadic rationals until found. Each summand with one defective relation costs at most $\Delta$ in rank. The recovered signs are twice the positive events minus identity and thus exact involutions.

By (1) choose an effective positive integer $K$ so that every packing has
$$
 4\sum_i\operatorname{rank}P_{q_i}+K\Delta\ge\mu D . \tag{2}
$$
Exact models of Section 2 give equality in the limit with $\Delta=0$, since the conversion repeats the original signs diagonally.

For the first application give label $v$ weight $K m_v$ and add four per occurrence as $\bar q_i$. Since each opposite part has rank at most $D-\operatorname{rank}P_{q_i}$, (2) shows that the supremum of normalized weighted packing sums is $Kp+4r-\mu$. Replace each label by as many independent twins as its weight in the conflict graph. The unweighted packing sum has the same supremum by duplication and maximum-rank selection. If there are $n$ twins in total, the layer transformation in the appendix gives one ordinary graph of value
$$
 2n-Kp-4r+\mu .
$$
This proves the reduction from pencils to graphs.

For the second application allow arbitrary idempotents $P_v$ without conflict constraints. Put
$$
 L=\sum_{\{v,w\}\in\mathcal E}
   (\operatorname{rank}(P_vP_w)+\operatorname{rank}(P_wP_v)).
$$
Now $\Delta$ can be negative. In each image intersect with the kernels of conflicting neighbors and postcompose its idempotent with a projection of the old image onto this intersection. The new kernel contains the old one. This produces a packing whose total rank loss is at most $L$. Its deficit is at most $\Delta+pL$, and its observed positive ranks have only decreased. Thus
$$
 \mu=\inf_{D,(P_v)} \frac{4\sum_i\operatorname{rank}P_{q_i}+K\Delta+KpL}{D}. \tag{3}
$$
Sharpness again follows from exact full partitions.

## 4. A common target and short products

For two idempotents $P,Q$ let $A=2P-I$, $B=2Q-I$. Then
$$
 \operatorname{rank}(PQ)+\operatorname{rank}(QP)
 =\operatorname{rank}P+\operatorname{rank}Q
    +\operatorname{rank}(I+AB)-D . \tag{4}
$$
Indeed $A(I+AB)=A+B=2(P+Q-I)$. The kernel of $P+Q-I$ is the direct sum of $\operatorname{im}P\cap\ker Q$ and $\operatorname{im}Q\cap\ker P$. To check this, write each vector in that kernel as $Pv+Qv$ and apply $P,Q$ separately. Rank-nullity gives (4).

Write $J_v=2P_v-I$. In (3) use (4) and the equalities
$$
 \operatorname{rank}P_v=\operatorname{rank}(I+J_v),\qquad
 -\operatorname{rank}P_v=\operatorname{rank}(I-J_v)-D .
$$
The result up to an integer shift is the infimum of a sum of normalized ranks, each term of type $I\pm J_v$ or $I+J_vJ_w$ with positive multiplicity. Keep repeated terms. The only conditions left are $J_v^2=I$.

These too can be removed. Write $b_v$ for the number of occurrences of $J_v$ among all terms. Add $b_v$ copies of $\operatorname{rank}(I-J_v^2)$ and allow $J_v$ arbitrary. Indeed a matrix can be repaired to a sign at rank cost at most $\operatorname{rank}(I-J_v^2)$ by keeping it on the invariant kernel of this defect and using identity on a complement. Each occurrence costs at most the repair rank by telescoping. Thus the infimum is unchanged.

Finally introduce one arbitrary letter $C$. Replace every minus term $I-U$ by $I+CU$, adding one copy of $I+C$ to the rank list per replacement. This preserves the infimum since each change costs at most $\operatorname{rank}(I+C)$ and $C=-I$ realizes the original sum. The new list uses only positive words of lengths one, two and three with target $-I$. All variables are unrestricted, yet the infimum is approached on tuples of involutions. If needed one can include an extra term $I+C$ at no change to ensure a nonempty list.

## 5. Two letters of orders three and two

The next lemma uses representations of the modular group $C_3*C_2$. The order constraints hold in the realizing models. No such constraints will be needed for the reverse bound.

**Lemma.** For each $m$ there are positive words $V_1,\ldots,V_m$ in $X,Y$ with the same counts $(a,b)$ such that every tuple of $m$ involutions $J_i$ occurs, up to common diagonal repetition, as the tuple $V_i(X,Y)$ with $X$ a permutation matrix of order three and $Y^2=I$.

**Proof.** First put $S_0$ equal to the block swap on two copies of the original space and $S_j=\operatorname{diag}(J_j,I)$ for $1\le j\le m$. For the commutator $[A,B]=ABA^{-1}B^{-1}$ we have
$$
 [S_0,S_j]=\operatorname{diag}(J_j,J_j).
$$
We shall place the $S_j$ at separated positions on a circle.

On four copies of the doubled space use the permutation $H$ sending copy $i$ to $3-i$ for $0\le i\le3$. For each $j$ let $g_j$ shift these copies forward cyclically and apply $S_j$ just on the crossing from $3$ to zero. Since $S_j^2=I$ the reflection gives $Hg_jH=g_j^{-1}$. Thus $M_j=Hg_j$ is an involution, and
$$
 [H,M_j H M_j]=(H M_j)^4=g_j^4
$$
is four copies of $S_j$. Denote this repeated sign by $\widehat S_j$.

Use the positions $p_j=4\cdot 2^j$ for $0\le j\le m$ modulo $T=4p_m$. For each cyclic index $i$ take three sites $L_i,R_i,C_i$, each carrying the space on which $H$ acts. Let $X$ cycle $L_i\to R_i\to C_i\to L_i$ without changing the internal coordinates. Let $Y$ swap $R_i$ with $L_{i+1}$ and act on $C_i$ by the involution $F_i$ given by
$$
 F_0=H,\qquad F_{p_j-1}=F_{p_j}=M_j,\qquad F_i=I\ \text{otherwise}.
$$
The specified pairs are disjoint and avoid zero.

Put $Z=XY$. On the $R$ sites it shifts forward by one with no internal action. It sends $L_i$ to $C_{i-1}$ unchanged and $C_i$ to $L_i$ by $F_i$. Consequently $B=Z^{2T}$ acts as identity on $R_i$, as $H_i=F_iF_{i+1}\cdots F_{i+T-1}$ on $L_i$, and as $H_{i+1}$ on $C_i$. We have $H_0=H$ by adjacent cancellations, and $H_{i+1}=F_iH_iF_i$. It follows that $H_i=H$ except at $p_j$, where $H_{p_j}=M_j H M_j$.

Therefore $[B,XBX^{-1}]$ is identity off the $L$ sites and has entry $[H_i,H_{i+1}]$ on $L_i$. Conjugating this commutator by $X$ gives a word $E$ with entry $\widehat S_j$ at both $R_{p_j-1}$ and $R_{p_j}$ and identity elsewhere. At the second of each pair the commutator is inverted, which is immaterial since $\widehat S_j$ is an involution.

For $1\le j\le m$ take $a_j=p_0-p_j+1$ and set $D_j=[E,Z^{a_j}E Z^{-a_j}]$. Its only possible nonidentity entry is at $R_{p_0}$. Indeed equality of an unshifted position $p_i-u$ and a shifted position $p_l-v+a_j$ with $u,v\in\{0,1\}$ forces $v=1,u=0$ modulo four. Then $p_i-p_l=p_0-p_j$ modulo $T$, hence also over the integers by the size of $T$. The differences of two distinct powers of two determine their ordered pair by the sign and the largest dividing power of two. Thus $i=0,l=j$. This gives the desired commutator $[\widehat S_0,\widehat S_j]$ on that site.

The product $\prod_{t=0}^{T-1}Z^tD_jZ^{-t}$ now repeats $J_j$ throughout the $R$ sites and is identity elsewhere. Multiply by its two conjugates by $X$ and $X^2$ to cover all three types of sites. These resulting words are products of conjugates of commutators, so each signed letter count is zero. Replace $X^{-1}$ by $X^2$ and $Y^{-1}$ by $Y$. The counts are then respectively multiples of three and two. Padding with powers of $X^3$ and $Y^2$ makes the positive counts identical across all $m$ words, as claimed.

Substitute these words for the unrestricted letters of Section 4. The simultaneous realization preserves all normalized ranks on sign inputs, and arbitrary matrices $X,Y$ still supply admissible unrestricted inputs to Section 4. These two inequalities prove the theorem.

There is a reason to allow several lengths. If every word had the same counts $(a,b)$, $a>0$, the unrestricted infimum would be zero by taking $Y=I$ and a scalar $X$ with $X^a=-1$ over a finite extension, then restricting scalars. The same argument works with the letters interchanged.

For arbitrary input lists one may also impose $X^3=Y^2=I$ in problem 3 and retain the equivalence with affine pencils. For the reduction to pencils, add the normalized ranks of $I-X^3$ and $I-Y^2$ with multiplicities the total numbers of the respective letters. Each matrix can be kept on the invariant kernel of its power defect and set to identity on a complement. The cost of this change in the original sum is at most the added penalty by telescoping. Linearize the augmented polynomial list as in Section 1. For the converse the constructed models already satisfy the relations.

## 6. The dihedral case

The same approximation problem on representations of $C_2*C_2$ has a simple exact answer. For any input list, the infimum over $X^2=Y^2=I$ is computable over $\mathbb Q$ or a specified finite field of odd characteristic. It is attained in dimension at most two over a finite extension, followed if necessary by restriction of scalars.

Indeed extend scalars to an algebraic closure. In a basis adapted to a composition series all terms are block upper triangular, and each has rank at least the sum of its diagonal block ranks by the kernel dimension bound. Thus some irreducible quotient of two successive terms has normalized cost no larger than the original. Put $A=XY$. Since $XAX=A^{-1}$, an eigenvector $v$ of $A$ and its image $Xv$ span an invariant subspace for both generators. In an irreducible representation this gives either a one-dimensional choice of signs or a two-dimensional model with
$$
 A=\operatorname{diag}(\lambda,\lambda^{-1}),\qquad
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad Y=XA
$$
for nonzero $\lambda\ne\pm1$. If $\lambda=\pm1$ the two-dimensional model is reducible by taking an eigenspace of $X$.

In the two-dimensional case each reduced odd word is a reflection and contributes $1/2$ to the normalized sum. Each even word $A^t$ contributes one unless $\lambda^t=-1$, in which case it contributes zero. Only the finite root lists of $z^{|t|}+1$ for nonzero $t$ and one generic choice need be considered, together with the four one-dimensional possibilities. The roots, their coincidences and the exceptional values $\pm1$ can be handled by polynomial gcds and factorization over the stated fields. All choices are defined over finite extensions. This proves the claim.

## 7. Quantitative interpretation

The reductions require a precision input only at the end. Every Schur step adds one to normalized rank, each partition weight is integral, and (4) changes the objective by integer constants after normalization. Thus the exact same tolerance works throughout. In particular, problems with a promised numerical separation in either direction have precisely the same gap after translation. Exact undecidability of attaining a specified sum alone would not yet show failure of uniform approximation.


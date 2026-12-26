# Undecidable sum capacity with three unknown neighbors and prescribed odd girth

Use an undirected side information graph $G$. Vertex $v$ wants its own vector of length $r_v\ge0$ and knows the vectors at its neighbors. Messages vary independently. Let $H=\overline G$ record the other messages each receiver lacks. Write
$$
 S_k(G)=\sup \frac{\sum_v r_v}{c}
$$
over linear broadcasts of positive length $c$ over the field $k$ allowing every receiver to recover its message. Individual lengths are unrestricted integers. There are no weights.

Let $\alpha_p(H)$ denote the supremum of the sum of ranks of complex orthogonal projections on a common nonzero finite-dimensional space, divided by its dimension, with adjacent projections multiplying to zero. This is the projective packing number.

**Theorem.** Fix any odd $g=2l+1\ge3$. There are effectively constructed graphs $H$ of maximum degree three and girth $g$, with a specified partition into induced even cycles and induced $g$-cycles. Put
$$
 T=\sum_{\text{cycles in the partition}}\left\lfloor\frac{\text{length}}2\right\rfloor.
$$

1. Both $S_k(G)$ and $\alpha_p(H)$ are at most $T$. It is not semidecidable whether equality holds, separately for each fixed field of characteristic different from two, for the supremum over **all** fields, or for the projective packing number. The same instances work simultaneously. In the negative case there is a positive gap uniform over the fields, with no computable positive lower bound in terms of graph order.
2. In a second family, given that the suprema just listed equal $T$, it is undecidable whether the optimum is attained by a finite model. Attainment and nonattainment are simultaneous for all fields of characteristic different from two and for orthogonal projections. In the nonattainment case even allowing arbitrary fields gives no finite optimum.
3. In both families $H$ admits a homomorphism to $C_g$ and contains it as an induced subgraph. The minimum asymptotic linear broadcast length per message symbol when **all lengths are equal** is always $g/l$, attained with length $l$ messages. The Lovász number of $G$ is $1+\sec(\pi/g)$. For $g\ge5$ the independence number of $G$ is two.

With maximum degree at most two in $H$, both sum parameters are the sum of the independence numbers of the path and cycle components of $H$, always attained. Thus three is sharp.

We use the word test in *The exact threshold three for fractional Haemers bounds is not semidecidable* and the squaring device in *Undecidable attainment of fractional Haemers bound four*. We give the arguments below.

## 1. Cycle bounds

For $S_k$ one can equivalently use arbitrary idempotents $P_v$ in dimension $c$, of ranks $r_v$, satisfying $P_vP_w=P_wP_v=0$ on edges of $H$. Each message maps injectively into the broadcast space and its image must meet the sum of its unknown neighbors' images trivially, or two possible inputs would be indistinguishable. Project onto that image killing the neighbors. Conversely broadcast a sum of embeddings into the images and project after subtracting known terms.

Adjacent ranks sum to at most $c$, giving the path and even-cycle bounds by disjoint pairing. For a cycle of length $2l+1$ write $U_i$ for the images in cyclic order starting at zero. The directed distance $d(U,V)=\dim(U+V)-\dim V$ satisfies the triangle inequality by submodularity. Since $U_{2i+1}$ meets $U_{2i}+U_{2i+2}$ trivially,
$$
 r_0=d(U_0,U_{2l})\le\sum_{i=0}^{l-1}d(U_{2i},U_{2i+2})
 \le\sum_{i=0}^{l-1}(c-r_{2i+1}-r_{2i+2}).
$$
One-dimensional assignments supported on maximum independent sets prove attainment in maximum degree two.

Given the homomorphism of part 3, pull back all $g$ translates of an independent $l$-set on the cycle. Broadcast one sum of fresh symbols per pullback. This proves the symmetric bound with equality by the cycle inequality. For the Lovász upper certificate take unit plane vectors of angles $2\pi lj/g$ at the cycle vertices, append a common coordinate $\sqrt{\cos(\pi/g)}$, normalize and pull back. The last axis is a common handle. For the lower certificate use $(I+D/(2\cos(\pi/g)))/g$ on the induced cycle with adjacency matrix $D$. Its trace is one, it vanishes on edges of the complement and its entry sum is $1+\sec(\pi/g)$. It is positive semidefinite by the cycle eigenvalues $2\cos(2\pi j/g)$.


## 2. Encoding a partition problem in a cycle cover

An event is an idempotent. A partition is a list of pairwise mutually annihilating events summing to identity. Conflicts require mutual annihilation. Work with a finite list of partitions and conflicts with shared event names. We may assume all partitions are triples. To force a zero event use its conflict with itself, using separate occurrences. Pad short lists by zeros. Replace $p,q$ at the start of a longer list by $s$ and add $(s,t,0)$ and $(p,q,t)$. Then $s=p+q$, with $p,q$ subprojections of $s$ on both sides. The replacement is reversible. Add a free triple so at least one triple is present.

For each event construct a long even cycle with positions alternately labeled $p,I-p$. Each connection to this cycle uses a fresh vertex of the indicated parity. Put an edge between event positions for each conflict and for each pair within each triple. For each triple $(p,q,r)$ make a fresh $g$-cycle with vertices labeled in order
$$
 (p,I-p)^{l-1},\ p,\ q,\ r .
$$
Connect each of these vertices to a position with the complementary label on the corresponding even cycle. These connecting edges and the edges between event positions form a matching.

Choose distances between successive used positions on each even cycle larger than $2g$, with the required parities. Then the graph has maximum degree three and girth $g$, since any other cycle using a matching edge includes a long even-cycle segment. An edge between two ports on the same even cycle could make a chord. To keep each cycle induced, **use two separate even cycles per event** and route each same-event edge between them. Enforce agreement by two more matching edges, from the positive position on either cycle to the negative position on the other, using fresh positions. Indeed the two corresponding projections are then subprojections of one another once the cycles alternate. All spacing choices are made after these additions.

Map the odd cycles in order onto $C_g$. Choose images of the matching endpoints on the even cycles so each matching edge maps to an edge, possible independently. Extend along the even cycles since a walk of any prescribed length above $2g$ joins any two vertices of $C_g$, by inserting a circuit to adjust parity and backtracking to adjust length. An unused even cycle maps to an edge.

An exact model supplies an assignment of the labels with total rank $Tc$. Conversely saturation forces each even-cycle edge to have rank sum $c$, since the edge inequalities sum to twice the cycle bound. Hence the idempotents alternate with their complements. The matching enforces the specified conflicts and bounds each odd-cycle projection by its label in both multiplication orders. Thus the cycle rank sum is at most
$$
 (l-1)c+\operatorname{rank}p+\operatorname{rank}q+\operatorname{rank}r\le lc.
$$
Equality forces the mutually annihilating triple to sum to identity.


The same equivalence holds asymptotically. Take any sequence of positive dimensions $c$, allowing changing fields. In the product of the matrix rings quotient by the two-sided ideal of sequences of rank $o(c)$. This is nonzero. Rank divided by $c$ is well-defined there as a sequence modulo $o(1)$. For clarity, a quotient idempotent has idempotent representatives. Restrict a lift $P$ to the invariant kernel of $P^2-P$ and extend by zero on a complement, changing rank by $o(c)$ at most in the sense of rank distance. For self-adjoint classes over the reals or complexes first symmetrize and take orthogonal complements. A finite family of quotient idempotents with pairwise zero products in both orders has additive normalized ranks up to $o(1)$. Indeed intersect each lifted image with the kernels of the other lifts at cost $o(c)$ in dimension. Project onto the reduced image after the given projection. These new projections agree with the original classes and annihilate one another exactly. For orthogonal inputs they can remain orthogonal.

Consequently a sequence tending to $T$ gives alternating complements in the quotient, since even-cycle slack on each edge tends to zero and an idempotent of negligible rank vanishes there. If $P$ is a subprojection of $Q$, then $Q-P$ is idempotent and ranks add. The odd-cycle bound in terms of its labels therefore still holds up to $o(c)$. The missing idempotent $I-p-q-r$ has negligible rank, so the quotient gives an exact partition model. Conversely a quotient model gives the specified alternating and odd-cycle labels in the quotient. Apply the preceding restriction to kernels of **neighbors only** to lift the graph with exact zero products. Total rank is $Tc+o(c)$. This works also for symmetric real models.

## 3. The equations for the reduction

We use involutions subject to signed product equations within commuting lists and conjugacies $iji=k$. The following two doublings from [Slofstra, Section 4](https://arxiv.org/abs/1703.08618) reduce to commuting lists. All backward arguments are ring identities, and the block formulas work also in the quotient just used.

Introduce for every involution $x$ new involutions $y_x,z_x,w_x$ and one common $f$. Impose
$$
 x=y_xz_x=fw_x,\quad y_xz_u=z_uy_x,\quad fy_xf=z_x,
$$
with commuting factors in each defining product. Replace $aba=c$ by $w_a y_b w_a=z_c$. Conjugating by $f$ gives $w_a z_b w_a=y_c$, hence the former relation. Conversely duplicate old matrices diagonally and take $y_x=\operatorname{diag}(x,I)$, $z_x=\operatorname{diag}(I,x)$, $f=T(I,I)$ and $w_x=T(x,x)$, where $T(g,h)$ has zero diagonal and off-diagonal blocks $g,h$ in that order.

In every remaining conjugacy $iji=k$, the two involutions $j,k$ commute. Impose the commuting triples with product identity
$$
 (i,u_1,u_2), (j,u_2,u_3), (u_3,u_4,u_5),
 (i,u_5,u_6), (k,u_6,u_7), (u_1,u_4,u_7).
$$
They give $iji=u_1u_3u_5u_6=u_1u_4u_6=u_7u_6=k$. For the forward construction duplicate all old matrices diagonally and take in order
$$
 T(i,i),T(I,I),T(j,j),T(ji,ij),\operatorname{diag}(jij,i),
 \operatorname{diag}(jk,I),\operatorname{diag}(j,k).
$$
Using $iji=k$ and $jk=kj$, the first two entries of each triple multiply to the third. These formulas preserve symmetry for symmetric inputs. A bare commutation is imposed by naming its commuting product.


Give each involution a binary partition of signs. Give each commuting equation a partition indexed by local sign assignments satisfying it. Impose conflicts with inconsistent variable signs. Multiplication by the equation partition sum on either side shows that each variable sign is the sum of its matching assignment parts. Thus over any unital ring with two invertible the differences of binary parts are involutions solving the equations. Conversely take $(I\pm x)/2$ for each variable and products within each list. This preserves self-adjointness.

In characteristic two a classically inconsistent sign system has no partition model in any nonzero unital ring. Indeed writing $p_i$ for the negative parts, a sign product of $(-1)^b$ gives the additive equation $\sum_i p_i=bI$ by summing over assignment parts. An inconsistent binary system has a sum of equations giving $0=1$. This argument uses no division by two.

## 4. Equality with the cycle bound

Fix [Kharlampovich's finitely presented solvable group with undecidable word problem](https://doi.org/10.1070/IM1982v019n01ABEH001405). For a word $w$ write each generator as $X_i=s_it_i$ with involutions $s_i,t_i$. Require the evaluated relators to commute with all $s_i,t_i$ and an extra involution $F$. Impose with involutions $B,A,J,C$
$$
 B=w(X)Fw(X)^{-1},\qquad BF=FB=A,\qquad C=JAJ,\qquad CA=AC=-I.
$$
Conjugations by words use named intermediate conjugates. The final sign system is classically inconsistent for every word, since commuting scalar signs would give $C=A$.

If $w$ is trivial, its evaluation is a product of conjugates of relators and their inverses, so commutes with $F$. Thus $A=C=I$, impossible when two is invertible. This argument works directly in the quotient. A sequence approaching $T$ over varying fields would have a subsequence in characteristic two or one with two invertible throughout. Section 3 excludes the former and the word argument the latter. This proves a uniform strict gap.

Suppose $w$ is nontrivial. A solvable group is amenable. Choose finite nonempty Følner sets of size $d$ with relative generator boundaries tending to zero. Extend the partial left translations to permutations $X_i$ of each set. Each is a product of two involutions by reflecting cycles. Each fixed word agrees with its translation except on $o(d)$ points, by summing the boundary errors along its letters. Relator commutations therefore hold modulo negligible rank and $W=w(X)$ has $o(d)$ fixed points.

Duplicate the permutation model once for every choice of $d$ signs and take $F$ diagonal with these signs in the corresponding copy. Use $B=WFW^{-1}$ and $A=BF$. Over all copies the two signs of $A$ have multiplicities differing by $o(d2^d)$ since each moved point uses two independent signs. Let $J$ exchange as many opposite signs as possible in pairs and fix the remainder. Then $CA=-I$ modulo negligible rank. The inputs are symmetric signed permutations. This proves equality over every field of characteristic different from two and for projective packing.

The trivial words are enumerable, so their complement is not enumerable. This proves part 1. A computable positive gap bound in terms of graph order for any of the stated parameters would allow enumeration of the nontrivial words by searching below the bound for a finite witness of near equality. More precisely, for a bound specific to one field use enumeration over finite extensions of its prime field and restriction of scalars. Polynomial idempotency, rank and zero-product conditions feasible over a field at given sizes are feasible over the algebraic closure of the prime field by elimination, hence over a finite extension, and restriction and extension of scalars preserve the ratio. For projective packing use real closed field decision for each finite size. For the supremum over fields one may enumerate the characteristics. Each search would contradict nonenumerability.


## 5. Undecidability of finite attainment

Use [Slofstra, Corollary 1.4 and Theorem 3.2](https://arxiv.org/abs/1703.08618) in the form that existence of finite-dimensional unitary involutions solving a given binary linear system of commuting sign equations is undecidable. Equivalently a finite group image of the solution group must retain its central involution $J$ as nonidentity. Here are details ensuring the field quantifier. Any matrix solution over any field with two invertible specializes to such a finite image. Reduce the finitely generated ring of entries with $1/2$ adjoined modulo a maximal ideal. Its residue field is finite by Zariski's lemma, since in characteristic zero a field finitely generated as a ring would be a number field with generators integral away from finitely many primes and could not contain every prime reciprocal. The central sign $-I$ stays nonidentity. Conversely take the regular permutation action of that finite image on the negative eigenspace of $J$, with basis $e_g-e_{Jg}$ over representatives of the pairs. The resulting signed permutations give solutions over every such field, symmetric over the reals. In particular existence of a partition model of the input is undecidable. If it has no such solution then its scalar sign system is inconsistent.

We need one further fixed system with approximate models and no exact finite model. With involutions $s,t,b,u,v$ put $x=uv$ and impose
$$
 sbs=-b,\qquad tbt=b,\qquad xsx^{-1}=s,\qquad xtx^{-1}=tst.
$$
Negative signs use the commuting product with value $-I$. Then $y=st$ satisfies $xyx^{-1}=y^2$ and $yby^{-1}=-b$. After the same finite specialization, $y$ must have odd order, contradicting the sign change. This system is also classically inconsistent.

For even $N$ on indices modulo $N$ take
$$
 s(i)=-1-i,\quad t(i)=-2-i,\quad b e_i=(-1)^i e_i.
$$
Let $x$ double indices modulo $N-1$ on the first $N-1$ positions and fix the last. Factor it into two involutions. The sign conditions are exact. On those first positions the reflections agree, up to boundedly many columns, with $i\mapsto-i$ and $i\mapsto-1-i$ modulo $N-1$. Doubling fixes the first reflection by conjugacy and takes the second to $i\mapsto-2-i$, the required product $tst$. Thus the remaining conditions hold modulo negligible rank. All generating involutions are symmetric.

Finally combine the input partition problem and this fixed one with a selector partition $(P,Q)$. Append $Q$ to every input list and $P$ to every fixed list before reducing long lists. Each system now acts in its corresponding corner, since every event occurs in a list and annihilates the opposite selector. Set $P=0$ and all input events zero to obtain approximate models independently of the input. In an exact finite solution the $Q$ corner must vanish by the fixed obstruction, also in characteristic two by classical inconsistency. Thus the input must have an exact solution on the whole space. Conversely an exact input solution extends by $P=I$ and zero fixed events. In the negative instance characteristic two cannot add a solution since there too the input sign system is classically inconsistent. Applying Section 2 proves part 2.


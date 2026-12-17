# Finite attainment at broadcast rate three for arbitrary zero-error codes

## A uniform gap

In a directed single-unicast instance each vertex demands its own independent message, knows the messages at its out-neighbors and hears a common broadcast. All message tuples are allowed. Encoders and decoders are arbitrary functions. Write $N_G(q)$ for the fewest broadcast values on a common alphabet of size $q$, and $\ell_b(G,t)=\lceil\log_b N_G(b^t)\rceil$ for fixed-length cost in base $b$.

**Theorem 1.** From a finite presentation of a group $\Gamma$ one can construct in polynomial time a graph $G$ with maximum induced acyclic set size three. For every $b\ge2$ and $t\ge1$,
$$
3t\le\ell_b(G,t)\le 3t+1.
$$

* If $\Gamma$ has a nontrivial finite quotient of order $n$, then $\ell_b(G,t)=3t$ for **every** $t\ge n$ simultaneously over every base.
* If $N_G(q)=q^3$ for even one $q>1$, then $\Gamma$ has a nontrivial finite quotient of order at most $(q-1)!$.

All constructive bounds use integer matrices interpreted modulo the base. They work equally over every finite field of the corresponding alphabet size. The lower bound applies even to encoders that mix every coordinate and use no algebraic structure.

By [Bridson and Wilton's finite quotient theorem](https://arxiv.org/abs/1401.2273), it is undecidable whether the extra symbol is needed at every positive width or dispensable at all sufficiently large widths. This holds even at one fixed base. The limiting rate is always three. There can be no computable upper bound in graph size on the first successful width when one exists, since finite function tables can be searched at bounded widths.

**Theorem 2.** There is also a polynomial-time reduction from 3-SAT with the same acyclic size and cost bounds. For a satisfiable formula all widths attain $3t$ over every base. For an unsatisfiable one every width costs $3t+1$ over every base. Consequently exact attainment at each fixed base and width is NP-hard, even under this uniform promise.

[One extra symbol in linear index coding](https://hexagonmath.org/pdf/2612.03015v1#page=1) gives the rate-three finite attainment phenomenon for linear codes. The issue here is to exclude arbitrary finite nonlinear witnesses. The key is that multiplication and two consequences of complementation suffice. One can read those operations from a single fiber without proving that the alphabet is a group. The proof gives a uniform eventual gap, with no assertion about general prime spectra or exact first widths.

## 1. Three distinguished messages

Use a finite list of formal wires including $I$ and $Z$, product constraints $M(A,B,C)$ meaning $C=B\circ A$, and complementary pairs $K(P,Q)$. Compare two expressions by multiplication by $I$. Reuse wires freely and introduce fresh ones for intermediate products.

The graph has three output messages $O_1,O_2,O_3$. Every other message is an input, either ordinary or a test. Each construction below specifies both the message and its receiver.

* For every wire $A$ put an ordinary input $A_{ij}$ on each of $12,13,23$. Its receiver knows all other inputs and $O_i$. Add a parallel copy of each $I_{ij}$ whose receiver knows all other inputs and $O_j$.
* Each constraint gets its own ordinary input $H$ incident with all three sites. Its receiver knows all other inputs and $O_1$.
* A test $(D,J)$ is a fresh input. Its receiver knows the outputs indexed by $J$ and all inputs except itself and those in $D$.
* Each output receiver knows all tests and all ordinary inputs incident with its site. It knows no other outputs.

For each identity edge test the edge and its copy together at their two sites. For every $M(A,B,C)$ add the following three tests, with the indicated pairs of ordinary inputs hidden.
$$
(\{H,A_{12}\},12),\quad
(\{H,B_{23}\},23),\quad
(\{H,C_{13}\},13).
$$
For every $K(P,Q)$ add
$$
(\{H,P_{12}\},12),\quad
(\{H,Q_{13}\},13),\quad
(\{H,I_{12},I_{13}\},123).
$$
Include $M(I,I,I)$, both $M(A,I,A)$ and $M(I,A,A)$ for each wire, and $K(Z,I)$. These normalizations add only linear size to the message list.

## 2. A pointed transformation model from one fiber

For fixed inputs, distinct output triples must give distinct broadcasts, by the three output decoders. Hence $N_G(q)\ge q^3$. In case of equality fix one broadcast value. Every input tuple occurs exactly once in this fiber. Each output is now a function of its known inputs. With all other inputs fixed, varying an edge gives a permutation at its tail, by the edge receiver. A copy gives a permutation at its head and a constraint input gives a permutation at site one.

Fix a test and fix all inputs except the test and $D$. For each of its $q$ values take the set of attainable output tuples on $J$ as $D$ varies. These sets are disjoint by decoding. In each two-site test one edge supplies a full projection onto its tail. Thus each set has at least $q$ elements, hence exactly $q$, and is a graph over the tail. For the identity test the copy supplies the other projection, giving a bijection.

Choose a base tuple of all inputs. Mark its output values as origins. Varying only $A_{ij}$ gives a pointed map from site $i$ to site $j$ via the two output values. Denote it by $a_{ij}$, using $\iota_{ij}$ for identity edges. For an $M$ input vary only $H$. Its projections must belong to the very same graphs as the corresponding edges varied alone, by the two-site tests at the base test values. As site one ranges freely, we get
$$
c_{13}=b_{23}\circ a_{12}.
$$
This argument imposes no surjectivity on $a_{12}$. The identity triangle identifies the three pointed alphabets consistently via $\iota_{12},\iota_{13}$. The two normalization products for each wire identify its three maps. Thus all products hold as equations of pointed functions, with $I$ the identity.

For the three-site test, with $H$ fixed, any pair of output sites ranges freely. For sites two and three this follows from the two separate identity edges, bijective at either end in every context by the identity tests. For sites one and two, set site two first via edge $12$, then vary $13$ to set site one. The same argument works for one and three. Disjointness therefore forces exactly $q^2$ triples per test value, determined by **any two** coordinates.

At the base test value, varying $H$ alone gives $(x,Px,Qx)$ by its first two tests. Varying edge $13$ alone gives $(x,0,x)$. Comparing the triples in pairs of coordinates gives
$$
Px=0\ \Longleftrightarrow\ Qx=x,\qquad
Px=Qx=0\ \Longrightarrow\ x=0.
$$
In particular $K(Z,I)$ forces the constant zero map. The argument needs no common addition law across tests.

## 3. Realization with a shared spare symbol

Conversely take wires to be integer matrices acting on width-$t$ columns, with $I$ the identity, $Z=0$ and $P+Q=I$ at each complementary pair. Suppose each product residual $C-BA$ is zero or has the form $w r$ for a column $w$ and row $r$ with some integer row $\lambda$ satisfying $\lambda w=1$.

Broadcast the three outputs plus contributions at their sites. Each edge with input $x$ contributes $(x,Ax)$ on its two sites. A copy contributes $(x,x)$. Product inputs contribute $(x,Ax,Cx)$ and complementary inputs contribute $(x,Px,Qx)$. Ordinary receivers can recover their own contribution at their known output after subtracting the other inputs. Output receivers know every contribution at their site.

For a two-site test, after subtracting known messages the hidden contributions $(u,v)$ obey $v-Lu=0$ for the indicated edge matrix $L$, except possibly on $23$ of a product, where $v-Lu=w r x$ for the hidden $H$ value $x$. Add the test message $h$ to the second site. In the exact case the receiver directly obtains $h$. In the defective case add $\lambda h$ to one extra scalar broadcast shared by all defective tests. Each knows the other test messages. From $d=h+w r x$ and $\lambda h$ it recovers $r x=\lambda d-\lambda h$, then $h$. For the three-site test the hidden contributions satisfy $u_1-u_2-u_3=0$. Add its message to site one. All additions are simultaneous since only a test receiver lacks its own test message among the tests. With exact products the spare is omitted.

These constructions work modulo any $b$ and over any field. They also prove the acyclic size assertion whenever the spare bound holds at all widths. An acyclic set of size $k$ requires $b^{kt}$ broadcasts by fixing its complement and decoding in reverse topological order. The outputs themselves form such a set of size three.

## 4. A selector for unequal words

Represent group generators by wires with two-sided inverses, and impose relators by products. In the pointed model these are permutations fixing the origin. Adjoin an independent auxiliary group with generators $a,b',c,d,e$ subject to
$$
b'=dad^{-1},\qquad c=eae^{-1},\qquad (b')^2=a=c^2.
$$
In any finite group $b'$ and $c$ must coincide. Indeed they have the same order as their square, so their order is odd and each is the same power of $a$.

Given a list of word pairs $(U,V)$, give each pair six slots. Each slot $j$ has fresh $F_j,G_j,P_j,Q_j$ and requires
$$
F_jUG_j=P_j,\qquad F_jVG_j=Z,\qquad K(P_j,Q_j).
$$
Products are ordinary compositions with the right factor applied first. Evaluate $UG_j,VG_j$ separately and impose the two displayed equalities directly as final product gates. Let $E$ be the ordered product of all $Q_j$. If all pairs agree, all $P_j$ vanish and Section 2 forces $E=I$.

For a matrix realization suppose one pair acts by permutations on the $t$ basis positions and $V^{-1}U$ moves at least $t/2$ of them. Choose a set $S$ disjoint from its image under this permutation by taking $\lfloor k/2\rfloor$ alternate positions in each nontrivial cycle of length $k$. Then $|S|\ge t/6$. Partition the basis into six parts of sizes at most $|S|$. On slot $j$ of this pair, let $P_j$ project onto part $j$, $Q_j=I-P_j$, and map part $j$ injectively into $S$ by $G_j$, killing the remaining basis vectors. Define $F_j$ to invert $UG_j$ on that part's image and vanish on all other basis positions. This kills $VG_j$ since $US$ and $VS$ are disjoint. Inactive slots have $F_j=G_j=P_j=0$ and $Q_j=I$. Thus $E=0$ exactly.

## 5. Proof of Theorem 1

Use the pairs $(g,I)$ for all original generators $g$ together with $(b',c)$. Require $E=Z$. In an attaining fiber the auxiliary pair agrees, so some original generator must act nontrivially. The image of $\Gamma$ permutes the $q-1$ non-origin elements, proving the order bound. Conversely, if a nontrivial quotient has order $n$ and $t\ge n$, take $\lfloor t/n\rfloor$ copies of its regular action on basis positions and fix the remainder. A generator with nonidentity image moves at least half the positions. Set the auxiliary group trivial and apply Section 4.

For the unconditional spare bound set the original group trivial. At $t\ge4$ put $m=\lfloor t/2\rfloor$ and use two rows indexed by $i$ modulo $m$, fixing any remaining position. Write $D$ for simultaneous unit shift in both rows. Set
$$
\begin{aligned}
b'(i,0)&=(i,1), & b'(i,1)&=(i+1,0),\\
c(i,0)&=(i+1,1), & c(i,1)&=(i,0).
\end{aligned}
$$
Both permutations square to $D$ and are single cycles on the two rows. They disagree at every row position. Let $a$ be $D$ followed by the swap of $(0,0)$ and $(0,1)$. The swap joins the cycles, so conjugators $d,e$ exist. Use permutation matrices. All products are exact except the two square comparisons with $a$, each imposed directly with output $a$. Each residual is a difference of two basis vectors times a row, since the swap exchanges two rows of the permutation matrix of $D$. A coordinate row with the appropriate sign is a left inverse of that column. The auxiliary pair activates the selector exactly.

At widths one through three take all group permutations trivial and use one slot of the auxiliary pair per basis position. Set $F_j=G_j=P_j$ to the corresponding singleton projection and $Q_j=I-P_j$. Only the final comparisons $F_jVG_j=Z$ in these slots fail, with residual minus a singleton projection. Again $E=0$ and Section 3 applies. This proves Theorem 1.

## 6. A simultaneous Boolean witness

For Theorem 2 use just the auxiliary group and its pair. Retain $E$ as a wire with its defining product, freeing it from the requirement $E=Z$. For each variable introduce complementary literal wires $P_i,Q_i$ with $K(P_i,Q_i)$. Impose idempotence of both, $P_iQ_i=Q_iP_i=Z$, and pairwise commutation among all literal wires. For each clause require the product of $E$ and the three wires of the **negated** literals to be $Z$.

In an attaining fiber $E=I$. Starting from any nonzero point, process the variables in order, applying either $P_i$ or $Q_i$ so that the current point stays nonzero. Section 2 ensures a choice. Idempotence makes the chosen map fix the new point, orthogonality makes the other kill it, and commutation and preservation of the origin keep every earlier decision valid. At the final nonzero point interpret each fixing literal as true. A false clause would make its product fix this point, contradicting the zero requirement.

Conversely a satisfying assignment gives identity matrices for true literals and zero matrices for false ones. Use trivial group elements and inactive slots, so $E=I$. For a general formula choose arbitrary Boolean values and use the spare construction of Section 5 with $E=0$. All clause products then vanish exactly, proving the uniform gap.

The two selectors serve different purposes. The unequal-word selector permits one violated equation to be detected across many coordinates. The commuting literal maps extract a single consistent Boolean assignment even when the alphabet carries no prescribed operations. Both rely only on identities that survive in a fiber of an arbitrary encoder.

## 7. Guessing games

For the same graph with $v$ vertices, give each vertex one symbol and require it to guess its own symbol using only its out-neighbors. Let $g_q$ be the base-$q$ logarithm of the maximum number of simultaneous winning assignments over deterministic local functions. Then $g_q\le v-3$. On fixing all inputs the three output guesses are fixed. If equality holds, every input occurs with exactly one triple. The functions satisfy every consistency condition in Section 2, since any two winning assignments agreeing on a receiver's known symbols must agree on its demand. Thus all the converse arguments there apply to this single winning set.

Conversely an exact $q^3$-value encoder supplies a winning set of size $q^{v-3}$ by fixing one broadcast and using its decoders. Consequently both the eventual undecidability dichotomy and the all-width Boolean gap hold for equality $g_{b^t}=v-3$. This implication does not require a tiling by translates of a maximum winning set.

For context, [Li's network coding undecidability theorem](https://arxiv.org/abs/2205.11461) and the [reported December 3 reduction to finite attainment in ordinary index coding](https://www.gokhanmergen.com/agentic-information-theory/problems/index-coding-single-letter.html) already concern undecidability over variable block lengths. The features at issue here are the fixed acyclic bound three, all bases, the one-symbol overhead and the eventual dichotomy for unrestricted encoders.

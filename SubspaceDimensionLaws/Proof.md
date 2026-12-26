# Hom order beyond every stabilized degeneration

For representations of a quiver put $[M,X]=\dim_k\operatorname{Hom}(M,X)$ and write
$$
 M\le_{\rm hom}N
 \quad\Longleftrightarrow\quad [M,X]\le[N,X]\quad\text{for all }X .
$$
Representations and test objects are finite-dimensional. We compare $M,N$ of the same dimension vector. The equivalent test with arrows of Hom reversed is recalled below. Over an algebraically closed field, $M\le_{\rm deg}N$ means that $N$ lies in the Zariski closure of the change-of-basis orbit of $M$. Consider the condition
$$
 M^{\oplus r}\oplus Z\ \le_{\rm deg}\ N^{\oplus r}\oplus Z
 \qquad\text{for some }r\ge1\text{ and some }Z .
 \tag{1}
$$
At $r=1$ this is virtual degeneration. Any witness to (1) implies Hom order by upper semicontinuity of Hom dimensions, cancellation and division by $r$.

**Theorem 1.** For a finite acyclic quiver $Q$, the following conditions are equivalent.

1. Each connected component is Dynkin or extended Dynkin.
2. Over every algebraically closed field, Hom order implies (1).
3. Over some algebraically closed field, Hom order implies (1).
4. Hom order on inputs given by integral matrices is decidable over some fixed field.

In the first case one can take $r=1$ and $Z=0$, and the decision holds over every fixed field. In every other case Hom order is co-r.e. complete over each fixed field, even on a fixed finite list of integral representations with only direct-sum multiplicities varying.

More strongly, in each such wild case there is a computable family of pairs $M_e,N_e$ indexed by programs, of this fixed-list form, satisfying simultaneously
$$
\begin{aligned}
 M_e\le_{\rm hom}N_e\text{ over }k
 &\quad\Longleftrightarrow\quad e\text{ does not halt}
 &&\text{for every field }k,\\
 \text{(1) fails for }M_e,N_e
 &&&\text{over every algebraically closed field}.
\end{aligned}
$$
Thus even a promise excluding all common summands and all positive amplifications as witnesses leaves the full hardness. Choosing a program that loops forever gives pairs separating the two conditions.

**Theorem 2.** The same family conclusion holds for simultaneous similarity of matrix pairs. Both pairs can satisfy the identities
$$
 A^5=0,\qquad B^2=B .
$$
The Hom comparison here is equivalent to
$$
 \operatorname{rank} L(M_e)\ \ge\ \operatorname{rank} L(N_e)
 \quad\text{for every affine linear matrix pencil }L
 \tag{2}
$$
of every size. In particular universal pencil rank comparison is co-r.e. complete for pairs. For single matrices it is decidable.

These results address the relation between Hom order and virtual degeneration asked about by Bongartz. [Qiyue Tang, Part 2, Theorem 1.1](https://hexagonmath.org/pdf/2612.00521v1) gives a counterexample for the three-arrow Kronecker quiver over the complex numbers in which two copies do degenerate. Here the obstruction survives any number of copies over all characteristics. Our construction is algorithmic and gives no small dimension bound. For the matrix question compare [Derksen, Klep, Makam and Volčič, Section 6](https://arxiv.org/abs/2109.09418).

The external hardness input is [Ruiyang Chen, Corollary 7 and its proof](https://arxiv.org/abs/2612.24918). The underlying geometric statement is independent of that input. Over every field, the rank vectors of arbitrarily many subspaces are integral linear retracts of lists of ordinary Hom dimensions on each of these wild quivers, and likewise on matrix pairs.

## 1. Hom tests and matrix pencils

For two representations $M,N$ of the same dimension vector,
$$
 [M,X]\le[N,X]\ \text{ for all }X
 \quad\Longleftrightarrow\quad
 [X,M]\le[X,N]\ \text{ for all }X .
 \tag{3}
$$
We include the proof also for the one-vertex quiver with two loops, that is, arbitrary pairs of endomorphisms without imposed relations.

Given a particular $X$, work in the finite-dimensional algebra obtained as the image of the path algebra on $M\oplus N\oplus X$. Any module over it is an admissible test representation. Take a finite projective presentation $P_1\to P_0\to X\to0$ using sums of vertex projectives. For each $P$ write $\nu P$ for its corresponding injective. Concretely $Ae_i$ corresponds to the linear dual of $e_i A$ for this algebra $A$, so
$\operatorname{Hom}(P,V)^*\cong\operatorname{Hom}(V,\nu P)$ naturally. Taking dimensions of the kernel in the presentation and then dualizing the cokernel gives
$$
 [X,V]=[P_0,V]-[P_1,V]+[V,\ker(\nu P_1\to\nu P_0)] .
$$
The first two terms depend only on the dimension vector of $V$. This proves one direction. Dualizing representations and using the same proof for the opposite algebra proves the other.

For a pair $V=(A,B)$ an affine linear pencil is evaluated as
$$
 L(V)=T_0\otimes I+T_1\otimes A+T_2\otimes B ,
$$
with coefficient matrices of the same rectangular shape. Zero padding permits square shapes. Over the finite-dimensional image algebra on $M\oplus N$, the solutions of $L(V)x=0$ for $V=M,N$ are morphisms into $V$ from the module with one generator per column and relations given by the rows. Hence (3) implies (2) with the direction indicated. Conversely morphisms from any finite-dimensional pair $X$ into $V$ solve such a pencil, by writing the intertwining equations on the images of a basis of $X$. This proves the equivalence.

For a single matrix use Smith form over $k[t]$ on each pencil. Unimodular operations remain invertible upon evaluation. Over the algebraic closure the nullity of a nonzero scalar polynomial on a matrix is the sum of the nullities of its distinct primary powers. It suffices to compare $\dim\ker(A-\lambda I)^j$ for the finitely many eigenvalues of the two inputs and $j$ up to their common size. Each such power can be tested by a linear pencil with auxiliary variables recording the successive iterates and setting the last iterate to zero. Its kernel has exactly the desired dimension. A violation over an algebraic extension descends by using matrices for scalar multiplication on a finite extension in place of scalar coefficients, multiplying both ranks by its degree. This gives a decision algorithm for integral inputs in every fixed characteristic.

## 2. Ordinary Hom dimensions encode subspace sums

Let $K$ be the quiver with three arrows $a,b,c$ from a left to a right vertex. Write $V=(a,b,c\colon L\to R)$. For $i\ge1$ take left variables $u,v_1,\ldots,v_i$ subject to
$$
 av_1=cu,\qquad av_{j+1}=bv_j\ (1\le j<i),\qquad bv_i=0 .
 \tag{4}
$$
Write $H_i\le R$ for the subspace of possible outputs $av_i$. Set $B=b(\ker a)$.

For every subset $S\subseteq\{1,\ldots,n\}$ take independent copies of (4) for $i\in S$ and an extra left variable $w$ with $aw=0$. The dimension of this solution space is $[P_S,V]$ for a fixed representation $P_S$. Imposing also
$$
 \sum_{i\in S} av_{i,i}=bw
 \tag{5}
$$
gives dimension $[Q_S,V]$, where $v_{i,i}$ is the final variable in the copy indexed by $i$.

Indeed, use one left basis vector per variable, and on the right take the free space on their three formal images modulo the stated relations. A morphism out of this presentation amounts exactly to the indicated choices in $L$. All matrices can be integral and independent of characteristic. Eliminate the formal images $av_j$ successively, then set each $bv_i$ at its final index to zero and $aw$ to zero. The final equation (5) eliminates $bw$. These are distinct unit pivots. Thus $P_S$ and $Q_S$ have dimensions $(g,2g)$ and $(g,2g-1)$ for $g=1+\sum_{i\in S}(i+1)$.

For $d_S(V)=[P_S,V]-[Q_S,V]$ the rank of the additional equation gives
$$
 d_S(V)=\dim\left(B+\sum_{i\in S}H_i\right).
$$
Consequently
$$
 h_V(S)=d_S(V)-d_\varnothing(V)
 \tag{6}
$$
is always a rank vector, namely that of the images of $H_i$ modulo $B$. The subtraction makes this a difference of Hom functions from two objects of **equal dimension vector**, $P_S\oplus Q_\varnothing$ and $Q_S\oplus P_\varnothing$.

Conversely let subspaces $U_1,\ldots,U_n$ span $W$, with $h(S)=\dim\sum_{i\in S}U_i$. Use $L=R=W^n$. Choose $a=I$, take $b$ to shift the coordinates to the left with zero filling the last position, and let $c$ be the direct sum of projections onto $U_j$ in their respective coordinates. Then $B=0$, and (4) requires $b^icu=0$ with output $b^{i-1}cu$. This reads precisely $U_i$ in the first coordinate, with no other possible outputs. In fact
$$
 [P_S,V]=\sum_{i\in S}\left(nh([n])-\sum_{j>i}h(\{j\})\right),\qquad
 [Q_S,V]=[P_S,V]-h(S).
 \tag{7}
$$
The intermediate variables are unique given $u$, the last constraint kills the projected coordinates beyond $i$, and $w=0$.

Equations (6) and (7) give an integral linear retraction and section on individual profiles, hence also on their closed conical hulls by continuity. In particular every homogeneous integer rank inequality becomes a single Hom comparison between equal dimension vectors by collecting the two sides and taking direct sums with multiplicity.

## 3. Transport of comparisons

Let $F$ be an additive, $k$-linear, fully faithful exact functor from finite-dimensional representations of $K$ to those of another quiver, possibly with loops. For every finite-dimensional target object $Y$ there is a finite-dimensional representation $G(Y)$ of $K$ with
$$
 \operatorname{Hom}(F(M),Y)\cong\operatorname{Hom}(M,G(Y)).
 \tag{8}
$$
Indeed at the two vertices take $\operatorname{Hom}(F(P_i),Y)$ for the vertex projectives of $K$. Each arrow induces the corresponding map by precomposition from a map between the projectives in the opposite direction. This gives (8) on projectives and their sums, naturally for maps between them since these are matrices of path combinations. Apply a finite projective presentation of $M$ and take kernels, using exactness of $F$. Full faithfulness gives $G(F(V))\cong V$.

Thus all Hom profiles measured from a fixed list are unchanged as a set on replacing the list by its image under $F$ and allowing **every** target $Y$. This proves both directions of the transfer, including preservation of (6) and (7). Our functors below also take equal dimension vectors to equal dimension vectors and preserve integral presentations by explicit integral matrices.

### Matrix pairs

For $V=(a,b,c\colon L\to R)$ set $D=L\oplus R$, let $p$ project onto $L$, and denote the endomorphisms of $D$ with only the indicated block $L\to R$ by $\bar a,\bar b,\bar c$. On $D^5$ take $A$ to be the downshift with identity subdiagonal. Take $B$ zero except for its first block row
$$
 (I,\ p,\ \bar a,\ \bar b,\ \bar c).
$$
Then $A^5=0$ and $B^2=B$. Intertwiners of the shifts are lower triangular block Toeplitz by the successive-column equations. The first column of the equation intertwining $B$ forces all strict subdiagonals to vanish, because the top left block of $B$ is identity and the other rows vanish. The repeated diagonal block must respect $p$ and intertwine all three arrow blocks. These are precisely the morphisms of $K$ and every one works. This gives the required fully faithful functor, exact by its direct-sum construction.

### Wild acyclic quivers

We give the construction to control both the field and the integral matrices. It suffices to work inside a single connected component neither Dynkin nor extended Dynkin. One can extend by zero on omitted vertices and arrows of a subquiver, preserving full faithfulness and exactness. Three parallel arrows suffice directly. Otherwise there is a connected extended Dynkin subgraph $H$ and one further vertex $u$ adjacent to it.

Here is the elementary graph check, ignoring orientations. A doubled edge or a shortest simple cycle gives $H$ unless it is the entire graph, already excluded. For a tree of maximum degree at least four take the four-leaf star. With maximum degree three and at least two branching vertices take a shortest path between branching vertices and retain two further edges at each end. With one branching vertex write the three arm lengths as $p-1,q-1,r-1$ with $2\le p\le q\le r$. The finite cases have reciprocal sum $1/p+1/q+1/r>1$. Equality gives the affine triples $(3,3,3),(2,4,4),(2,3,6)$, and every smaller reciprocal sum contains one of these componentwise. A path is finite type.

Fix a vertex $v$ of $H$ attached to $u$. We need an integral representation $E$ on $H$ with
$$
 \operatorname{End}_k(E)=k,\qquad \dim E_v\ge3
 \tag{9}
$$
after base change to **every** field. We give the reflection argument. Each of the graphs above has a positive integer vector $\delta$ with $2\delta_i=\sum_{j\sim i}\delta_j$, counting multiplicity. Use constant ones on cycles including the doubled edge, twos along the central path and ones on leaves for the two-branch graph or four-leaf star, and on an affine three-arm tree interpolate linearly from the central common multiple of $p,q,r$ to zero one step past each endpoint.

Start with the simple at a sink. At each step reflect a source $i$, replacing its space by the cokernel of the outgoing map to the direct sum of neighbors, reversing the incident arrows and using the quotient maps from each summand. Visit the vertices in a topological order and repeat. Each is a source when visited, and a sweep restores the orientation.

For dimension vector $x$ use the defect
$$
 \partial x=\sum_j\delta_j x_j-\sum_{j\to h}\delta_j x_h .
$$
Initially this is negative at the chosen sink, since the incoming neighbor weights sum to twice its weight. At a source simple it is positive. Inductively the endomorphisms over every field are just scalars, so there is no source simple summand by negativity. The outgoing map is therefore injective, as a kernel at a source would split off. The cokernel step replaces $x_i$ by $\sum_{j\sim i}x_j-x_i$. Substitution shows that defect for the new orientation is unchanged, using $2\delta_i=\sum_{j\sim i}\delta_j$. Endomorphisms correspond bijectively since the reflected step is undone by taking the kernel of the new incoming map, recovering the original injection. Integral construction is possible at every step. An integer matrix injective over every field has free cokernel by Smith form, so one may choose an integral quotient basis compatibly with all base changes.

The dimensions at the ends of sweeps are unbounded. Otherwise the orbit of the integral invertible sweep would be periodic. Its sum over a period would be fixed. Each coordinate changes just once per sweep, so a fixed vector must satisfy the same neighbor equations as $\delta$. The form
$$
 q(x)=\sum_i x_i^2-\sum_{ij\text{ edge}}x_i x_j
 =\frac12\sum_{ij\text{ edge}}\delta_i\delta_j
 \left(\frac{x_i}{\delta_i}-\frac{x_j}{\delta_j}\right)^2
$$
then vanishes, making that vector a multiple of $\delta$ by connectedness. This contradicts negative defect since $\partial\delta=0$. Also $q$ is invariant under each step by the replacement formula, so all differences of neighboring ratios remain bounded. Unbounded dimensions force the dimension at $v$ to exceed any bound along a subsequence. This terminates the construction of (9).

Use the first three members $e_1,e_2,e_3$ of the resulting basis at $v$. Write $f_1,f_2,f_3$ for the maps $L\to R$.

* If the arrow is $u\to v$, use $L$ at $u$, $E\otimes R$ on $H$, and the arrow $x\mapsto\sum_i e_i\otimes f_i(x)$.
* If it is $v\to u$, use $R$ at $u$, $E\otimes L$ on $H$, and the arrow sending $e_i\otimes x$ to $f_i(x)$ for $i\le3$ and killing the other basis components.

A morphism on $H$ is identity on $E$ tensored with one linear map by (9). Compatibility on the new arrow gives exactly the three intertwining equations. Exactness is vertexwise immediate. This completes the transport for all required quivers.

## 4. Uniform decision and hardness

For integral inputs the Hom comparison is co-r.e. over each fixed field. A counterexample with given test dimensions is specified by finitely many polynomial rank conditions on the test matrices, since morphisms solve linear systems. If a violation exists, it exists over the algebraic closure of the prime field by the Nullstellensatz, hence over a finite extension of the prime field. Restriction of scalars on the test object multiplies both Hom dimensions by the degree, since the compared representations are defined over the prime field. Extension from the prime field to any given field preserves those dimensions. Thus one can enumerate counterexamples just over the prime field. This also proves that the comparison can be tested after extension to an algebraically closed field of the given characteristic.

For Dynkin and extended Dynkin quivers over algebraically closed fields we use the degeneration theorems of Bongartz for [representation-directed algebras](https://www.sciencedirect.com/science/article/pii/S0001870896900535) and [tame quivers](https://www.numdam.org/item/10.24033/asens.1728.pdf). Hom order implies degeneration. The result applies componentwise since orbits are products and individual components may be tested separately. Orbit closure membership is decidable here by elimination. Write the change-of-basis equations using matrices and their inverses as variables with the inverse equations imposed. Eliminate those variables to get defining equations for the closure of the orbit and test the entries of the second representation. This settles the positive case of Theorem 1.

We recall the precise uniformity used from [Chen, Corollary 7](https://arxiv.org/pdf/2612.24918). For one sufficiently large fixed $n$, a program index $p$ effectively gives an integer linear inequality on $n$-subspace rank vectors. If the program never halts the inequality holds over every field. If it halts the inequality has a counterexample over every field. The common choice follows from the proof of that corollary, which uses the field-independent path extension and the same halting construction in all characteristics.

Use (6) to translate this inequality to $M(p)\le_{\rm hom}N(p)$ over $K$, with the two objects of equal dimension vectors. Keep the coefficients as multiplicities on a fixed list of integral objects, making copies as necessary for ordinary matrix inputs. Transport by Section 3. Thus for matrix pairs and for **each** wild acyclic quiver there is a computable reduction with the same truth value over every field. The graph and reflection choices can all be made deterministically from the quiver. This proves co-r.e. completeness and the failure of decidability. It remains to ensure that even nonhalting never allows (1).

## 5. Excluding every amplification and every common summand

For a given integral pair, existence of a witness to (1) in **some** algebraically closed characteristic is recursively enumerable. We explain this also for simultaneous similarity, where the original path algebra need not be finite-dimensional.

For fixed $r,Z$ put $U=M^{\oplus r}\oplus Z$ and $V=N^{\oplus r}\oplus Z$. Use the [Riedtmann–Zwara exact sequence criterion](https://www.cambridge.org/core/journals/compositio-mathematica/article/degenerations-of-finitedimensional-modules-are-given-by-extensions/4BE71C7F23DFA1FFFEF0D68EDB0F289C). The condition $U\le_{\rm deg}V$ is equivalent to existence of a finite-dimensional $W$ and an exact sequence
$$
 0\longrightarrow V\longrightarrow U\oplus W\longrightarrow W\longrightarrow0 .
 \tag{10}
$$
For an acyclic quiver the path algebra is finite-dimensional. For matrix pairs, given a degeneration, both objects factor through the finite-dimensional image algebra of the free algebra on $U\oplus V$. The relations of that algebra cut out a closed invariant subset containing the orbit, so the same degeneration holds there. Conversely, given (10), take the finite-dimensional image algebra on all its objects and apply the criterion there. The resulting degeneration holds also in the ambient pair space. The common summand in (1) may be an arbitrary matrix pair, without the identities of Theorem 2.

In the quiver case one can equivalently take the orbit closure in the module variety on a fixed total space. Locally near a given decomposition by vertex idempotents, choose bases of their images by projecting fixed lists of vectors that give bases at the given point. Their concatenation is invertible on a neighborhood, giving a regular change of basis to fixed vertex spaces there. Thus the module-variety closure gives precisely the vertexwise orbit closure on the fixed slice.

Now enumerate $r$, the dimensions of $Z,W$, and the characteristic, including zero. The unknown matrices of the two representations and of the maps in (10) satisfy finite polynomial conditions. Use the intertwining equations, zero composite and the required ranks. Solvability in each indicated algebraically closed characteristic is decidable by elimination. Dovetailing gives the required enumeration.

For a program index $p$ let $C(p)$ be the following assertion. Among the reductions of Section 4 for $p$, in the matrix-pair construction or in any one of the wild acyclic quivers, a witness to (1) exists in some algebraically closed characteristic. This condition is recursively enumerable by the preceding argument and effective enumeration of all the quivers. Moreover
$$
 C(p)\ \Longrightarrow\ p\text{ never halts}.
 \tag{11}
$$
Indeed even one such degeneration implies the corresponding Hom comparison in that field and Section 4 gives the implication.

Given a program $e$, form an index $p(e)$ whose program halts if and only if $e$ halts or $C(p(e))$ holds. This elementary use of the recursion theorem can be made explicit. Let $s(t,x)$ compile the program of index $t$ on hardwired input $x$ to a no-input program. Write a program of index $t_e$ which on input $x$ runs $e$ and the search for $C(s(x,x))$ in parallel, stopping as soon as either succeeds. Set $p(e)=s(t_e,t_e)$.

If $C(p(e))$ held, the program would halt, contradicting (11). Hence it never holds, and $p(e)$ halts exactly when $e$ does. Use Section 4 on these indices. This gives the promised family, excluding simultaneously **every** witness in (1) even as the characteristic, the ambient quiver, the amplification and the stabilizing representation vary. It proves the remaining assertions of both theorems.

In particular, on integral inputs of equal dimension vector, the joint property of satisfying Hom order and failing (1) over a fixed algebraically closed field is itself co-r.e. complete in every wild case and for matrix pairs. Its complement is enumerable by either a failed Hom test or a witness to (10). The constructed family supplies hardness.

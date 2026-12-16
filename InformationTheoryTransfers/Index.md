# Three transmissions and one extra symbol

A directed single-unicast index instance has one independent message per receiver. Each receiver wants its own message and knows all other messages except its **interference set**. Write $b_F(G,t)$ for the minimum length in field symbols of a linear broadcast over a finite field $F$ at message width $t$, with exact decoding. Decoders may be arbitrary. Write $\beta_F=\inf_{t\ge1} b_F(G,t)/t$ and $\beta_{\rm lin}=\inf_F\beta_F$. Concatenation makes the first infimum a limit. Write $\beta$ for unrestricted asymptotic broadcast rate.

**Theorem 1 (one-symbol promise).** On a computable family of graphs every receiver has at most three interferers, every message interferes at most seven times, and

$$
 \operatorname{MAIS}=\beta=\beta_F=3,\qquad
 b_F(G,t)\in\{3t,3t+1\}\quad\text{for every finite field }F\text{ and every }t\ge1.
$$

It is undecidable whether the lower value ever occurs. In the yes case one positive width works over all finite fields. In the no case the entire length function is $3t+1$ over every finite field. Even over the binary field there is no computable bound in the number of vertices on the first attaining width on yes instances.

**Theorem 2 (asymptotic comparison).** With the same bounds on interference and the promise $\operatorname{MAIS}=3$, $3\le\beta_F\le4$ for every finite field, no computably enumerable set contains all instances with $\beta_F=3$ for every finite field and excludes all instances with $\beta_{\rm lin}>3$.

The gap above three may depend on the instance. The second case makes no assertion about nonlinear codes. Three is the **first undecidable integer threshold** for linear asymptotic comparison. We prove the assertion at two below. Adding isolated messages shifts the linear results to higher integer thresholds if the interference bounds are dropped. Their column spaces must be direct and independent of the old span, so quotienting gives the old problem.

### Context

The anonymous manuscript *Undecidability of Asymptotic Single-Unicast Index Coding Capacity and Optimality Tests*, §§5.6–5.8 in the version distributed by anadim, gives threshold six with an unrestricted negative conclusion. Its use of sofic approximations motivates Theorem 2. We specialize to linear encoders and build point configurations directly in the broadcast space, keeping the width and controlling each extra symbol. The arithmetic is related to [Kühne, Pendavingh and Yashfe on von Staudt constructions](https://arxiv.org/abs/2012.07361) and to Dougherty, Freiling and Zeger, *Linear Network Codes and Systems of Polynomial Equations* (2008). We include the construction in full.

## 1. From matrix equations to a graph

**Lemma.** Given finitely many noncommutative polynomial equations over the integers, described by addition and ordered multiplication circuits with equality tests, construct a graph of linear size in the circuit description, counting vertices and missing side-information arcs. Constants are zero and one. Negatives can use a separate wire with sum constrained to vanish.

1. At every positive width $t$, $b_F(G,t)=3t$ exactly when the equations hold in $M_t(F)$ with unit $I_t$.
2. If an assignment makes every equation residual have rank at most $d$, then $b_F(G,t)\le3t+d$. Evaluate internal wires exactly.
3. Along any sequence of fields and widths, codes of length $3t+o(t)$ give assignments with every residual of rank $o(t)$.

### Points, tests and repeated occurrences

In an $L$-symbol broadcast each encoder block must have column space of dimension $t$ in $F^L$, meeting the sum of its interferers' spaces trivially. Necessity follows by subtracting two inputs, sufficiency by linear projection. Any such spaces yield blocks by choosing bases.

Use points for $t$-spaces. Use distinct message occurrences in each test and identify repeated uses as explained below. To test independence of $P,Q,R$, give the occurrence of $Q$ an interferer representing $P$ and the occurrence of $R$ interferers representing $P,Q$. Use two separate occurrences of $P$ and the same $Q$. A line test introduces a fresh receiver with three point occurrences as interferers and no other uses. At $L=3t$ it imposes precisely $\dim(P+Q+R)\le2t$. Its space is chosen independently for each test. All unspecified demands have empty interference.

To identify consecutive occurrences $P,P'$ of a point, take fresh $U,V$ with interference sets $\{P\},\{P,U\}$, respectively. Impose line tests on $(P,U,P')$ and $(P,V,P')$ using these actual occurrences. At length $3t$ the triple $P,U,V$ is direct, so $P'$ lies in both planes and equals $P$. Identical copies always extend by choosing and splitting a complement. Chain all occurrences. An interior occurrence interferes four times on the outgoing identification, twice on the incoming identification and at most once inside its test.

Add three mutually interfering messages that know everything outside the triple and are known to everyone outside it. They force $L\ge3t$. The maximum size of an induced acyclic set (MAIS) is exactly three. A sink of a four-element acyclic set would have to miss three others. Only line receivers can do this. The three interferers in an ordinary line test all know one another. In an identification test $P'$ and the fresh auxiliary know each other. Either way there is a cycle.

### Arithmetic

Choose a direct frame $H,V,O$ of coordinate axes. A point required to be direct with $H,V$ has the unique affine form

$$
 [A,B]=\{(Au,Bu,u):u\in F^t\}.
$$

Requiring a point to lie in the plane of two direct points uses a line test. Choose affine points $I,J$ in $O+H,O+V$ respectively, requiring $I,O,V$ and $J,O,H$ direct. Independent changes of bases in the first two axes give $I=[1,0]$ and $J=[0,1]$. Take $D$ in both $H+V$ and $I+J$, giving the direction $(u,-u,0)$.

A wire is an affine point $X(A)=[A,0]$ in $O+H$. Use $O,I$ for zero and one. Each intersection below specifies its point by two line tests.

* Intersect $X(A)+D$ with $O+V$ to get $Y(A)=[0,A]$.
* Intersect $X(A)+V$ with $Y(B)+H$ to get $[A,B]$. Project along $D$ onto $O+H$ to get $X(A+B)$.
* Intersect $J+X(A)$ with $H+V$ to get $D_A=\{(Au,-u,0)\}$. Intersect $Y(B)+D_A$ with $O+H$ to get $X(AB)$. The parameter in the direction must be $Bu$, fixing the order even for noncommuting factors.
* Test $A=B$ by the line test $(X(A),V,X(B))$. The dimension of their sum is exactly $2t+\operatorname{rank}(A-B)$.

Equating coordinates shows that each defining pair is direct and each intersection has dimension $t$, including for singular matrices and coincident wire values. This proves the exact claim. For defect $d$ embed the diagram in a fixed $3t$-space inside dimension $3t+d$. Only final equality tests can have excess rank. Each fresh receiver can choose its own disjoint space. Thus the **maximum** individual defect suffices regardless of the number of equations. Taking arbitrary input values gives a $4t$ upper bound.

### Stability

Call two $t$-spaces close when their intersection has codimension $o(t)$ in either. This is transitive by the dimension inequality. Replacing finitely many spaces by close ones changes any sum dimension by $o(t)$, by restricting all summands to their intersections.

In dimension $3t+o(t)$ every line test gives a sum dimension at most $2t+o(t)$. The copy planes intersect exactly at $P$, and each contains a subspace of $P'$ of codimension $o(t)$. Intersect these subspaces to get closeness. The graph is fixed, so every intended direct triple has dimension at least $3t-o(t)$ even after merging occurrences.

Replace the frame by close spaces in direct sum by retaining independent subspaces of total dimension $3t-o(t)$ and extending bases. Replace each other space by a close one inside the frame sum, retaining its intersection with that sum. An affine point projects onto the third axis with rank $t-o(t)$, so make it an exact graph by retaining a complement of the projection kernel and extending the coordinate maps. On a horizontal wire the second coordinate then has rank $o(t)$ and can be set to zero. The vertical case exchanges coordinates. For $I,J$ the remaining maps have rank $t-o(t)$ by the direct triples, so make them invertible by changing them on complements of dimension $o(t)$. Normalize as before.

Proceed in circuit order. Each prescribed intersection uses two exact planes of dimension $2t$ meeting in dimension $t$. The candidate lies up to codimension $o(t)$ in each plane by its line tests. Hence it is close to the exact intersection and can be replaced by it. The final dimension formula now bounds every residual by $o(t)$. This argument is uniform in the field.

## 2. Exact attainment with one spare symbol

We first construct a system with no exact finite-dimensional models but with defect at most one at **every** width. Use invertible $S$ (include an inverse variable), and impose

$$
 SX=X^2 S,\qquad AX^2=X^2A,\qquad (AX-XA)B=I.
$$

Indeed the centralizer of $X$ is contained in that of $X^2$. Conjugation by $S$ identifies them, so they coincide by finite dimension. Then $AX-XA=0$, a contradiction. The accompanying Lean lemma proves the reverse inclusion for any automorphism of a finite ring taking $X$ to $X^2$.

For an approximate model, let $X$ shift $e_j$ to $e_{j+1}$ and the last basis vector to zero. Let $A$ project onto the odd positions. Then $A$ commutes with $X^2$, and $AX-XA$ is a shift with weights $\pm1$, of rank $t-1$ in every characteristic. Choose $B$ to invert it on its image, so the last residual has rank one. The operator $X^2$ consists of the odd and even chains. Joining the end of the odd chain to the start of the even chain changes rank by at most one and makes a single chain conjugate to $X$. Use this conjugator for $S$. The same bound holds at $t=1$ with no join.

Next, given a finite presentation of a group with generators $g_i$, impose the relators on invertible matrices $G_i$ and require

$$
 \sum_i\sum_{j=1}^2 U_{ij}(G_i-I)V_{ij}=I .
$$

An exact model over a finite field gives a nontrivial homomorphism to a finite general linear group. Conversely take a nontrivial finite quotient of order $t$ and its regular permutation representation over the field of choice. Some generator acts without fixed points. The kernel dimension of its difference from identity is the number of cycles, at most $t/2$, including in modular characteristic. If a matrix has rank $r\ge t/2$, two terms $UMV$ suffice to sum to identity. Reduce it by independent row and column operations to a diagonal rank-$r$ projection, then select and relocate at most $r$ pivots for each of two complementary coordinate projections. Set the other terms to zero. The width $t$ is independent of the field.

Combine the two systems by a projection $E^2=E$. Use $E$ as unit of the group system, $I-E$ as unit of the shift system. For each variable $T$ on a side with unit $P$ impose $T=PTP$. Evaluate all constants in that corner. Exact solutions split on the two images, and the shift image must have dimension zero. Conversely any group solution extends with $E=I$ and all shift variables zero. At every width take $E=0$, zero group variables and the approximate shift model. Each equation still has defect at most one. For implementation, expand a difference as a signed expression with exact additive inverses, then compare the two sides by a single final equality. No approximate relation is substituted into a later circuit.

Apply the lemma. The bound $3t+1$ gives asymptotic cost three. The same unrestricted lower bound follows by decoding the independent triple given everything else, using Fano's inequality for vanishing error. Binary linear codes already give the matching upper bound. By [Bridson and Wilton](https://arxiv.org/abs/1401.2273) no algorithm decides whether a finitely presented group has a nontrivial finite quotient. This proves Theorem 1. A computable width bound would permit exhaustive search over binary encoder matrices up to that width and decide the same problem.

## 3. Equality of the limiting cost

By [Kühne and Yashfe, Theorem 2.11](https://arxiv.org/pdf/2206.03465), fix a finitely presented torsion-free sofic group with undecidable word problem. For a word $w$ use its presentation on invertible matrices and the additional test

$$
 (w(G)-I)B=I.
$$

If $w\ne1$, soficity supplies a sequence of generator permutations whose relators fix all but a vanishing fraction of points, and for each fixed $k\ge1$ the fraction fixed by $w^k$ tends to zero. Indeed $w^k$ is nonidentity by torsion freeness. Apply asymptotic multiplicativity to the finitely many prefixes in each word, using a diagonal sequence. A permutation differing from the identity on $s$ points has matrix difference of rank at most $s$. The fraction of points in cycles of $w$ of length at most $m$ tends to zero for fixed $m$, by taking the union of the first $m$ fixed-point sets. The remaining cycles number at most $t/(m+1)$. Thus the number of cycles is $o(t)$. In each field choose $B$ to invert the difference on its image. All residuals have rank $o(t)$, proving $\beta_F=3$ for every field.

If $w=1$ and $\beta_{\rm lin}=3$, the stability lemma gives matrix assignments with normalized ranks of all residuals tending to zero, possibly over changing fields. Work in the product of these matrix rings modulo sequences of normalized rank tending to zero. This is a proper two-sided ideal by rank subadditivity and the product bound, since the identity has normalized rank one. In the quotient the generator images are units satisfying the presentation. Thus $w$ maps to the identity, contradicting the last test. Therefore $\beta_{\rm lin}>3$. A separating enumeration would enumerate the nonidentity words by computable preimage. Identity words are enumerable by finite derivations, contradicting undecidability. This proves Theorem 2.

### Why two is different

Generate an equivalence relation on messages by identifying every pair in each interference set. If a receiver ever faces its own class, asymptotic cost at most two is impossible. In ambient dimension $2t+o(t)$ (pad if needed), each interference sum has dimension at most $t+o(t)$. Thus co-interferers are close and so are all members of a class, contrary to disjointness from that receiver. This also excludes a sequence over varying fields.

Otherwise choose one distinct line in a two-dimensional space over a sufficiently large finite extension per class. Use that line for every member and restrict scalars to the prescribed field. This attains cost at most two. Cost at most one for a nonempty graph is equivalent to empty interference everywhere. This gives a decision procedure for all smaller nonnegative integer thresholds, with the empty graph handled separately.

## 4. Exact width spectra

The same construction characterizes all sets of widths attaining three over a fixed finite field. After adjoining zero these are precisely the additive submonoids of the nonnegative integers. Necessity follows by direct sum. A nonzero submonoid is finitely generated by its smallest positive element and the least element in each occupied residue class modulo it. For generators $d_1,\ldots,d_s$, use a separate matrix-unit family of size $d_i$ for each, with relations

$$
 E^i_{ab} E^j_{cd} =
 \begin{cases} E^i_{ad} & i=j,\ b=c,\\ 0 & \text{otherwise},\end{cases}
 \qquad \sum_{i,a} E^i_{aa}=I.
$$

The diagonal images are a direct decomposition, and the off-diagonal maps identify the images within each family. Thus the dimension is a sum of multiples of the $d_i$, and every such sum occurs by direct sums of standard blocks. For the zero submonoid take $0=1$. Combining any of these systems with the shift corner preserves all positive attaining widths and forces length exactly $3t+1$ at every other width, simultaneously over all finite fields.

### A short specification for large first widths

For $N=2^a$ one can instead use $O(a)$ vertices over characteristic two. Start at $x_a=1$ and impose $x_{j+1}=x_j+x_j^{-1}$ with two-sided inverses for $0\le j<a$. In a field tower, both $x_j$ and its inverse have absolute trace one. This holds initially in $\mathbb F_2$. Given $y=x_{j+1}$, the polynomial $T^2+yT+1$ is irreducible since dividing by $y^2$ gives an Artin–Schreier equation with right side $1/y^2$ of trace one. The image of $z\mapsto z^2+z$ is the trace kernel by dimension. The new roots are inverses with relative trace $y$, proving the induction.

In a binary matrix solution the ring generated by $x_a$ and the identity is the scalar field. Descending one step, $x_j$ commutes with the previously generated field because the later elements are rational expressions in $x_j$ and all inverses commute with it. The irreducible quadratic therefore embeds the next field unitally. The resulting $\mathbb F_{2^N}$ action forces $N\mid t$, and conversely multiplication on copies of this field realizes every such width. Over $\mathbb F_{2^b}$ the exact condition is $N\mid bt$. Necessity follows by restriction of scalars and sufficiency by using the extension of degree $N/\gcd(N,b)$ containing $\mathbb F_{2^N}$. This connects the binary completion tower to exact coding widths. The shift corner again gives a one-symbol penalty everywhere else.

These are written proofs. The Lean supplement checks the finite-ring centralizer step only.

## 5. Two transfers at the same finite width

Here are two consequences for the architectures in §4.2 of the index manuscript and §1 of *Arc descriptions, distributed rate-distortion and private feedback*. For the second, the sum counts every separately charged description even if two contents coincide. We use exact linear encoders and arbitrary exact decoders.

**Three central links.** Give each source a width-$t$ link to a splitter. It forwards to a common encoder and to the destinations knowing that message. The encoder has three width-$t$ links to a fan-out node, which has three width-$t$ links to each destination. At full input width $t$, the least extra aggregate central budget is exactly $b_F(G,t)-3t$, allowing the same extra budget on each fan-out bundle. For necessity the central transcript is a linear broadcast since each destination can compute its side links from known messages. For sufficiency forward the side messages and relay the broadcast. Thus full-rate finite attainment is undecidable even when one extra scalar per bundle always suffices. With the original three links, width $t-1$ always works at link length $t\ge2$ on Theorem 1 instances. The asymptotic symmetric rate is exactly one by the source cut.

**Multiple descriptions.** One encoder sees the independent width-$t$ source words. Send a common description and one description for each arc $i\to j$ of the side-information graph. A singleton decoder must recover word $j$ from that arc alone. Decoder $i$ must recover word $i$ from its outgoing row and the common description, with no other information. If there are $a$ arcs the exact minimum linear sum length is

$$
 at+b_F(G,t).
$$

For the upper bound give every arc its required word, and use the index broadcast as common description. Conversely the linear row space of an arc of length $\ell$ contains the $t$ coordinate forms of the required word, since the encoder kernel lies in the kernel of that projection even for nonlinear decoding. Extend the forms to a basis using at most $\ell-t$ additional rows. Broadcast all additional rows and the common description. Each index receiver knows the required words for its outgoing row and can reconstruct those descriptions, hence decode. This proves the lower bound with no rounding. The same noncomputable first attainment and arbitrary width spectra therefore occur at the sum threshold $a+3$.

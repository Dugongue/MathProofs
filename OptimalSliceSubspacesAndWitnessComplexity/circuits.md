# A rank distribution theorem for unrestricted Boolean circuits on graph orbits

## 1. Results

Take the positive and negative graphs $X,Y$ from [Large spans of gate functions on a single negative orbit of CLIQUE, Sections 2 and 9](../BooleanComplexityAndSymmetry/circuits.md). Write $r=\min(k,n-k)$, with $r$ sufficiently large. The underlying cubic graph has $m=\Theta(r)$ vertices. Use the class-two permutation group $G$ there, with $D=\Theta(n/r)$ and $D\ge2$. Fix any field $F$. Take $q=2$ if its characteristic differs from two and $q=3$ otherwise. For any circuit node $v$ with Boolean value $f_v$, define its rank by
$$
 R_v=\operatorname{rank}_F\big(f_v(abY)\big)_{a,b\in G}.
$$
Only the negative orbit enters this definition. Circuits have arbitrary Boolean gates of fan-in at most two, arbitrary depth and arbitrary fan-out. A separator must accept $GX$ and reject $GY$. We discard nodes that have no path to the output.

**Theorem 1 (simultaneous bounds at all scales).** For an absolute $c>0$, every separator has the following property for **each** integer $2\le s\le cm$. Some connected set of $\Omega(m/s)$ internal gates all have $R_v\ge D^s$. Every gate in this set reaches one common gate by a directed path internal to the set except for the last vertex. The common gate has rank below $D^s$.

In fact, if computation inside the set is replaced by a single Boolean map at that common gate, its multilinear degree over $F$ as a map of the incoming boundary bits is $\Omega(m/s)$. This degree statement holds with the boundary bits treated as independent variables.

**Theorem 2 (sharp aggregate and size on this promise).** Write
$$
 W(C)=\sum_v\log(1+R_v),
$$
including internal gates and distinct input nodes used. The minimum over separators is
$$
 \Theta\!\big(m(D^2+\log m)\log D\big).
$$
The minimum number of internal gates is $\Theta(mD^2)$. One circuit attains both upper bounds and has only $O(m/s)$ nodes with $R_v\ge D^s$ for every integer $s$ above an absolute constant. The $\Omega(m\log m\log D)$ contribution already holds counting just internal gates.

Thus all these lower bounds hold for circuits deciding CLIQUE. They hold equally for the total polynomial-time graph predicate of [the companion note, Theorem 7](../BooleanComplexityAndSymmetry/circuits.md). The matching upper bounds concern separation on the two indicated orbits. In particular, the rank distribution can be achieved there by polynomial-size circuits.

## 2. The two facts used from the orbit construction

Here are the definitions and a verification of the transfer we need. Use a simple connected cubic graph $B$ with $m$ vertices for which deleting any set $S$ of at most $L=\lfloor\delta m\rfloor$ vertices leaves a unique component $K(S)$ of size greater than $m/2$. Here $\delta>0$ is absolute. We can take $m\le r/100$ and $m=\Theta(r)$ by [the expander construction used in Section 2](../BooleanComplexityAndSymmetry/circuits.md), based on [Marcus, Spielman and Srivastava](https://arxiv.org/abs/1304.4132).

At each vertex $u$ use the plane $P_u$ of zero-sum triples over $\mathbb F_q$ indexed by incident edges. For a charge $z_u$, add a linear section $\theta_u(z_u)$ of the sum to the label $x\in P_u$ to obtain the assignment represented by $x$. Select one active fibre of $q^2$ points per block, with no edges inside it. Distinct active blocks are completely joined except across edges of $B$, where assignments must sum to zero in the shared coordinate. Padding consists of a clique of $k-m$ vertices joined to the active points and the remaining vertices isolated. Write $X(z)$ for this graph. A $k$-clique exists exactly for $\sum z_u=0$, by solving for opposite edge values on a spanning tree. Take $X=X(0)$ and $Y=X(e_o)$ for a fixed vertex $o$.

In each block reserve $P_u\times W$ with $W=\mathbb F_q^d$, $D=q^d$, using $d$ maximal with $q^{2+d}$ at most half the minimum block size. The blocks are as equal as possible. The fibre at zero is active. All other reserved fibres have a common padding role, possible by using the more numerous role. Indeed the reserved inactive points number at most half the total padding. Independently in each block act by
$$
 (x,y)\mapsto(x+c+My,y+h)
$$
with arbitrary $c\in P_u$, $M\in\operatorname{Hom}(W,P_u)$, $h\in W$, fixing all points outside the reserved set. The product group is $G$. Let $A=\prod_u P_u$ act by the central constant translations. Let $H\le A$ be the translations with opposite values across every edge. This group fixes all charge graphs.

Over an algebraic closure of $F$, let $U_j$ denote the span of characters of $A$ trivial on $H$ and supported on at most $j$ blocks. Products of elements of $U_i,U_j$ belong to $U_{i+j}$. We need the following facts.

* If $R_v<D^s$, then $a\mapsto f_v(\sigma aY)$ belongs to $U_{s-1}$ for every $\sigma\in G$. Each edge input belongs to $U_2$ regardless of rank.
* There is a compatible family of linear maps $T$ on $U_j$ for $j\le L$ fixing constants, taking each input on $aY$ to that input on $aX$ and satisfying $T(fg)=T(f)T(g)$ whenever $f\in U_i$, $g\in U_j$, $i+j\le L$.

For the first fact, the matrix row space is stable under translations. Restrict to the abelian group with $h=0$ in every block. Any character seen on $A$ extends to one seen on that group, and projecting the corresponding row by character averaging gives a nonzero eigenvector in the row space. This averaging is valid since $q$ is invertible. For each nonzero central frequency $\lambda$ the conjugates under changes of $h$ give $D$ distinct eigencharacters by adding the functionals $M\mapsto\lambda(Mh)$ up to sign. Choices multiply over blocks and distinct eigencharacters give independent vectors. All rows on $A$ are invariant under $H$. Edge inputs involve at most two blocks.

For the second fact, choose $\tau_w\in A$ carrying $Y$ to $X(e_w)$ by moving the defect along a path from $o$ to $w$. Explicitly, take opposite half-edge values along the path of vertex sums $e_w-e_o$ and subtract the section change. Two path choices differ by $H$. For a character $\chi$ define $T\chi=\chi(\tau_w)\chi$ with $w\in K(\operatorname{supp}\chi)$. Any two such choices are connected by a path outside the support, so the scalar is independent of the choice. The components are nested under additional deletions. Thus for a product one can pick $w$ outside the combined supports in their surviving component. This gives the product rule by linearity. For an input choose $w$ in the surviving component after deleting both endpoint blocks. The graph $X(e_w)$ agrees there with $X$ on that pair, giving the input assertion.

## 3. Eliminating large-rank parts of the circuit

**Proof of Theorem 1.** Declare all inputs and constants low regardless of rank. An internal gate is low if its rank is below $D^s$ and high otherwise. The output is low since its negative-orbit value is zero. Assume $2\le s\le L/8$.

For each low internal gate $v$, walk backwards from $v$ through high gates only and stop at every low predecessor. Let $Q_v$ be the Boolean map from the distinct stopping nodes to $v$ computed by this part of the original circuit. Repeated occurrences of one stopping node use one formal bit. Write $p_v$ for the unique multilinear polynomial over $F$ representing $Q_v$ on the full Boolean cube, obtained by interpolation in each bit.

If every $p_v$ has degree at most $L/s$, then $T$ carries every low node on $aY$ to that node on $aX$. Indeed, induct in the original topological order on just the low nodes. At each such node the stopping bits on $aY$ are in $U_s$, and each monomial in the substituted polynomial has total support bound at most $L$. The product rule and induction give the required correspondence. The output would have $T0=1$, impossible. This argument requires neither a disjoint decomposition into subcircuits nor acyclicity after arbitrary contractions.

Take $v$ with $\deg p_v>L/s$. If there are $h$ high gates visited at $v$, then at most $h+2$ distinct bits can enter the visited part including $v$. Indeed, among at most $2(h+1)$ predecessor wires, at least $h$ lead from a visited high gate toward $v$. Every visited gate reaches $v$ by such a path. If these high gates are connected after forgetting edge directions, we are done.

Otherwise there are exactly two components, each feeding a different predecessor port of $v$. Each component computes a Boolean function of its own stopping bits. The degree at $v$ is at most the sum of the two degrees, since the operation at $v$ is multilinear in the two port values and multilinearizing repeated stopping bits cannot increase degree. Count a port ignored by the operation as contributing degree zero. Choose a component with contributing degree greater than $L/(2s)$. Keep the other port as a single independent boundary bit. For some fixing of this bit, the operation at $v$ is a nonconstant unary map of the chosen port. The combined degree of the chosen part and $v$ is therefore greater than $L/(2s)$, even upon that fixing. The same wire count gives at least $L/(2s)-2$ high gates in the chosen connected part. Taking $c$ sufficiently small proves the assertion.

**A consequence for decomposition.** In any acyclic description by Boolean maps with designated interface nodes that include the output, suppose each such node has rank below $D^s$. Inputs may have arbitrary rank. Then some map has Boolean multilinear degree greater than $L/s$ in its formal arguments, hence also more than $L/s$ distinct arguments. This is the same induction with the designated nodes in place of low gates. The claim allows unrestricted computation inside the maps.

**Summing the bounds.** With $N_s$ the number of internal gates of rank at least $D^s$, we have
$$
 \sum_{v\ \mathrm{internal}}\log(1+R_v)
 \ \ge\ (\log D)\sum_{s=2}^{\lfloor cm\rfloor} N_s
 \ =\ \Omega(m\log m\log D).
$$
The inequality counts each gate at most $\log_D R_v$ times when $R_v\ge1$ and zero times otherwise.

## 4. Sharpness on the promise

**Proof of Theorem 2, local lower bound.** For a relabelling with active fibres $h_u$ and shifts $c_u$, the cross matrix between the two active fibres at $e=uv$ is
$$
 [x_{u,e}+x_{v,e}=w_e],\qquad
 w_e=c_{u,e}+c_{v,e}-\theta_u(z_u)_e-\theta_v(z_v)_e .
$$
Here $x_{u,e}$ denotes the displayed label coordinate after relabelling. Every vector $w$ of total sum $-\sum z_u$ occurs, independently of the choices of active fibres. In fact, summing zero-sum vertex triples onto the edges has image the whole zero-sum edge space. A triple supported at a vertex can transfer a unit between any two incident edges. The line graph is connected, so these transfers span.

Fix an edge $e=uv$ and any pair of fibre positions at its ends. Put the active fibres at these positions and choose all other positions identically in both instances. Take $w=0$ on the positive instance and $w$ supported just at $e$ with value $-1$ on the negative instance. These two labelled graphs differ only between the indicated two fibres. Hence every separator must read an input from that cross matrix. The collections of input positions obtained for the $|E(B)|D^2$ choices are disjoint. At most two distinct input nodes can feed one binary gate, giving the asserted size lower bound.

Each input so used has rank at least $D^2$. Indeed, choose $\sigma$ putting those two fibres in play. As a function of the two translated labels its bit tests an equation between two nonzero linear coordinates, each surjecting onto $\mathbb F_q$. Character expansion of the equality indicator has nonzero terms on both blocks simultaneously, since $1/q\ne0$ in $F$. The first fact of Section 2 applies. This gives the additional $\Omega(mD^2\log D)$ cost for used inputs. Together with Section 3 it gives the full aggregate lower bound.

**Upper bounds.** For each base edge inspect the $D^2$ cross matrices on the reserved fibres. Exactly one is nonconstant, since inactive fibres consist entirely of a common padding role. Read $w_e$ from the unique nonconstant matrix by testing the $q$ possible patterns. Each fixed pattern is a constant-size test. For each possible value take an OR of its tests over the candidate pairs. This takes $O(D^2)$ gates per edge and every intermediate bit depends on at most two block group elements.

Add the resulting symbols in $\mathbb F_q$ in a balanced binary tree and test for zero. This works for both charge cases by the sum identity. Each addition uses a constant number of Boolean gates. The total number of gates and used inputs is $O(mD^2)$.

Any function on the group depending on $j$ blocks has rank at most $(q^2D^3)^j\le D^{5j}$, by counting possible distinct rows. Thus all local gates and inputs have rank at most $D^{10}$. Pad the sum tree with zero symbols to a power of two. At height $i$ above its leaves there are $O(m/2^i)$ gates, each involving at most $2^{i+1}$ blocks. Their contribution to $W$ is $O(m\log D)$ per height. The zero test adds $O(m\log D)$. This proves the aggregate upper bound. For $s>10$, only heights with $10\cdot2^i\ge s$ can contribute gates above threshold, giving $O(m/s)$ gates in total, including the zero test whenever it can contribute. This proves Theorem 2.

Theorems 1 and 2 compare circuits using one fixed orbit and one fixed group throughout. Increasing the group only increases the individual ranks by the submatrix observation. The matching upper estimates are specific to this class-two group.

## 5. Gap CLIQUE on each fixed negative orbit

The preceding argument can remove the loss in the fraction of negative instances in [Section 8 of the companion note](../BooleanComplexityAndSymmetry/circuits.md). The key is to lift **individual characters** from one prescribed orbit. No distribution over right sides is needed in the lower-bound proof.

**Theorem 3.** Fix $0<\alpha<1$ and a field $F$. For all sufficiently large $k$ and $n\ge C_\alpha k$, the incidence construction of that section has a positive graph $X$ with a $k$-clique and a family of negative graphs $Y$ with clique number at most $\alpha k$. The negative graphs arise from at least $1-e^{-\eta k}$ of all incidence arrays, for $\eta>0$. Use its class-two group $G$ with $D=\Theta_\alpha(n/k)$, $D\ge2$.

For **every fixed** such $Y$, every Boolean separator of $GX$ from $GY$ satisfies Theorem 1 with $k$ in place of $m$ and a suitable $c_\alpha$. In particular $\Omega_\alpha(k\log k\log(n/k))$ is a lower bound for the sum of log ranks $\log(1+R_v)$ over internal gates on that very orbit. This holds with any fixed positive array in place of the designated one.

Over the reals the same counts and degree bounds hold whenever the two uniform orbit acceptance probabilities differ, in either direction. Here one may use an extra identity gate on the output as the common terminal, exempt from its rank requirement. Thus for a distribution of Boolean circuits with an acceptance gap $\epsilon>0$ between the two orbits, a fraction at least $\epsilon$ of the circuits satisfy these bounds simultaneously at every scale on this $Y$. If the span of gate values including inputs is closed under $G$ on this one negative orbit, the resulting exact size lower bound is $\exp(\Omega_\alpha(k\log(n/k)))$. The randomized version with closure for each circuit has the same worst-case size bound.

### Incidence arrays and frequency lifts

Recall the construction. Choose a bounded prime $q$ depending on $\alpha$ and the field, invertible in $F$ and with $1/q<\alpha$. Each of $k$ rows involves three distinct variables. Some $\gamma>0$ has the property that every nonempty set of at most $\gamma k$ rows has at least half as many variables appearing exactly once in those rows. Each incidence carries an element of $\mathbb F_q$. For the array $\theta$ the graph $Z(\theta)$ has one active fibre per row, labelled by the zero-sum triples $x$. The represented assignments are $x+\theta_u$. Two points in distinct fibres are adjacent if the assignments agree on every common variable. All remaining points are isolated. The maximum clique size equals the maximum number of row-sum equations simultaneously satisfied. The existence argument in [Section 8](../BooleanComplexityAndSymmetry/circuits.md) gives these row sets with at most $e^{-\eta k}$ of arrays having clique number greater than $\alpha k$. The all-zero array gives the designated $X$.

Fix a negative array $\theta$ and a positive one $\theta'$. Parameterize the two orbits initially by $Z(\theta+a)$ and $Z(\theta'+a)$ for $a\in A$, where $A$ is the row-wise zero-sum subspace. This corresponds to translating labels by $-a$. Use frequencies in the whole incidence space, with
$$
 e_\lambda(b)=\zeta^{\langle\lambda,b\rangle}
$$
for a primitive $q$th root $\zeta$ over an algebraic closure of $F$. Let $\mathcal C$ consist of frequency arrays with sum zero in each variable column. Write $\pi\lambda$ for restriction of $e_\lambda$ to $A$. Its support is the rows where the frequency triple is nonconstant. The total support of $\lambda$ is the set of rows with nonzero triple.

Two simple consequences of the row-set property suffice.

1. If $\lambda\in\mathcal C$ has total support size at most $\gamma k$ and $\pi\lambda$ has support size $h$, then $\lambda$ has total support size at most $7h$. Indeed, if $j$ nonzero constant triples occur, at least $j/2$ different variables occur exactly once among those $j$ rows. Their nonzero entries must be cancelled by the $h$ other rows, so $j/2\le3h$.
2. Restriction $\pi$ is injective on the set of members of $\mathcal C$ with total support size at most $L'=\lfloor\gamma k/2\rfloor$. The difference of two candidates lies in $\mathcal C$, has support size at most $\gamma k$ and has $h=0$, so is zero by the first assertion.

Let $V_j$ be the span of $\pi\lambda$ with $\lambda\in\mathcal C$ of total support size at most $j$. For $j\le L'$ define
$$
 T(\pi\lambda)=e_\lambda(\theta'-\theta)\,\pi\lambda .
$$
This is well-defined by uniqueness, preserves the mean and is multiplicative on $V_i\times V_j$ when $i+j\le L'$. Indeed products add the unique lifts within that bound. Each input belongs to $V_2$ and transfers correctly. To see this, expand its function on the **whole** incidence space first. It depends on at most two rows and is invariant under adding a common value to all incidences of any variable. Thus every frequency in that expansion lies in $\mathcal C$ and uses at most two rows. Restriction to $\theta+A$ multiplies the corresponding character by $e_\lambda(\theta)$, and $T$ changes this factor to $e_\lambda(\theta')$.

### Induction and the output issue for randomized circuits

Fix $2\le s\le L'/56$. Use the low and high classification from Section 3 with the rank on $GY$. For the argument about acceptance probabilities, append a unary identity output and designate this last node a stopping point **regardless of its rank**. For exact separation this is unnecessary, since the original output is low.

Suppose every stopping map has degree at most $L'/(7s)$ in its boundary bits. Inductively every ordinary low node belongs on $\theta+A$ to $V_{7s}$ and transfers correctly. Indeed, polynomial substitution at the next stopping map first gives membership in $V_{L'}$ and correct transfer, using the degree bound. For an ordinary low node every character in the result has support below $s$ by the rank test. Its unique lift therefore has total support at most $7s$ by assertion 1. Inputs already belong to $V_2$. This proves the induction. At the auxiliary output we need only the first step giving membership in $V_{L'}$ and transfer. Exact separation is impossible, as zero cannot transfer to one.

For a comparison of means, carry out the same argument with inputs $\sigma Z(\theta+a)$ and $\sigma Z(\theta'+a)$ for each fixed $\sigma\in G$. Input bits are merely permuted and the rank test applies to these restrictions. The output means over $a$ are equal by the transfer. Averaging over $\sigma$ makes both distributions uniform on their respective orbits. Thus whenever the orbit means differ we obtain a stopping map of degree greater than $L'/(7s)$. The connected-component and summation arguments of Section 3 give the bounds. In the auxiliary-output case the common terminal may be the added identity, with no rank requirement on that terminal. Every counted high gate belongs to the original circuit.

A random circuit's signed difference of means is bounded above by the indicator that the means differ. Averaging proves the claimed fraction, interchanging the orbits in this comparison if necessary. Finally, under span closure the dimension of the span bounds each rank from above, proving the size consequence by taking $s=\lfloor c_\alpha k\rfloor$. All assertions are individual to the specified pair of orbits. The high gates can vary with that pair.

For the exact conclusion about existence of a high-rank gate alone, the same induction works for arithmetic circuits with arbitrary linear combinations and binary products, assuming every gate has rank below $D^s$ and taking $14s\le L'$. The connected-set count uses binary Boolean interfaces.

## 6. Matching bounds for the gap family

**Theorem 4.** On every fixed positive and negative pair of Theorem 3, the minimum exact separator size and minimum aggregate $W$ are respectively
$$
 \Theta_\alpha(kD^2),\qquad
 \Theta_\alpha\big(k(D^2+\log k)\log D\big).
$$
Moreover, one distribution of circuits attains both upper bounds simultaneously for **all** positive and negative arrays and their $G$-translates with one-sided error at most $1/3$. In the real case the corresponding lower bounds hold in expectation for any distribution with a constant acceptance gap on even one fixed pair of uniform orbits. In this last statement the implied constants can also depend on the gap.

**Input lower bound.** Count the distinct inputs used between reserved fibres of different rows sharing a variable. Call their number $Q$. Under uniform relabelling, condition first on the active fibre positions, independent uniform variables on $W$. The shifts of their point labels remain independent uniform zero-sum triples. All other inputs are then deterministic given the positions, including those between rows with no common variable. The expected number of counted inputs meeting two active fibres is $Q/D^2$.

If at most $\gamma k/2$ counted inputs meet two active fibres, the rows involved form a set $S$ of size at most $\gamma k$. The incidence matrix on these rows, with entries one at the three variables in a row and zero elsewhere, has full row rank over $\mathbb F_q$. Any nonzero dependence would contradict the variable occurring exactly once on its support. Hence there are variable values whose sums on the rows of $S$ equal the differences of the two prescribed row sums there. Subtract those common variable values from the incidence-array difference on $S$. The remainder is a zero-sum shift in each row, absorbed by the independent uniform label shifts. Common variable values cancel in all adjacency comparisons. Consequently the entire joint distribution of queried bits conditional on these positions is identical for the two arrays.

By Markov's inequality the absolute difference in acceptance probabilities is at most $2Q/(\gamma kD^2)$. Each counted input has rank at least $D^2$ on the negative orbit. Indeed two rows share at most two variables by the same unique-occurrence condition. Their zero-sum planes project surjectively to the shared coordinates. Equality there, up to a fixed offset, has a nontrivial frequency on both rows simultaneously when the two fibres are active. The rank test applies as in Section 4. This proves the size and local aggregate lower bounds, also in expectation by averaging. Theorem 3 supplies the remaining aggregate term.

**Upper bounds by linear tests.** Let $M$ be the full row-by-variable incidence matrix and $z$ the array of row sums. A positive instance has $z\in\operatorname{im}M$. For a fixed negative array choose $b\in\ker M^{\mathsf T}$ with $b^{\mathsf T}z\ne0$. Such a vector exists by linear algebra. Test whether $b^{\mathsf T}z=0$. For the simultaneous randomized version use two independent uniform choices from the kernel and require both tests to pass. For each inconsistent array the probability of passing is $q^{-2}\le1/4$, while every consistent array always passes.

To implement one test, for each variable $j$ with occurrences choose a reference row $r(j)$ containing it. Denote by $\phi_{uj}$ the offset of its displayed point coordinate after relabelling. The row sums of $\phi$ are still $z$. Since $\sum_{u\ni j}b_u=0$ we have
$$
 b^{\mathsf T}z=\sum_j\sum_{u\ni j} b_u\big(\phi_{uj}-\phi_{r(j),j}\big),
$$
omitting absent variables and zero reference terms. Each difference is read from a single pair of rows. As in Section 4, inspect all $D^2$ candidate fibre pairs. The active pair has the only nonempty adjacency matrix. It determines the differences on all shared coordinates by any adjacent pair of displayed points, which exists by surjectivity. All these tests use constant-size logic per candidate pair for fixed $\alpha$.

There are at most $3k$ terms. Balanced addition and the rank count of Section 4 give both upper bounds on every orbit. Combining two tests costs only a constant factor and one extra gate of log rank $O_\alpha(k\log D)$. This proves Theorem 4.

These circuits know the incidence pattern and the reserved labels. The random test distinguishes the indicated orbit family. It makes no guarantee on arbitrary graphs outside this family.

## 7. Scope

The arguments refine the use of a movable defect originating with [Cai, Fürer and Immerman](https://doi.org/10.1007/BF01305232). Compare the symmetry assumptions in [Anderson and Dawar](https://arxiv.org/abs/1401.1125) and [Dawar and Wilsenach](https://arxiv.org/abs/2107.10986). The use of positive and negative orbits in [Ganz's work on monotone span programs](https://hexagonmath.org/2612.06968) concerns a different model. Here the Boolean circuit itself can use arbitrary wiring and negations. Only the exponential **size** corollaries require control of translates. The exact size and aggregate upper bounds in Theorem 2 illustrate the limitation of turning these rank distributions into unrestricted size bounds. The results do not resolve P versus NP.

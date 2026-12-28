# Local equations at sparse slice optima and the choice of one candidate

We study a three-tensor with **linear support**, meaning that different nonzero positions share at most one index. Its degree in a mode is the maximum number of positions using any one index of that mode. We consider optimal slice tuples that select no subspace in the third mode.

* At degrees at most $(2,2,2)$ the local Hilbert series at every supplied rational optimum is $(1+t)^b/(1-t)^a$. We give a classification of its entire pivot chart, including charts whose coordinate origin is not a solution.
* At a coordinate optimum the same local formula holds at degrees $(2,\text{unbounded},2)$ and with the first two modes exchanged.
* At degrees at most $(3,3,2)$ an isolated optimal tuple can have the independence polynomial of any graph as its local Hilbert series. A specified last possible coefficient can count accepting witnesses exactly. Deciding whether the corresponding power of the maximal ideal survives is NP-hard.
* For each input length one can fix the tensor, its optimal tuple and the exponent in advance. On this family, selecting which of two marked products annihilates that power, promised at least one does, is polynomial-time solvable exactly if P equals NP. For first-negation prediction the dimensions of the two marked spaces can be the exact numbers of errors of the two candidates.

The threshold is for the **local ring**, including nilpotents. For comparison, [Ganz's graph tensors](https://hexagonmath.org/2612.04195v3) give a rank formula by vertex cover. Our hard tensors below have a direct rank certificate independent of the graph's cover number. For background on the subspaces defining minimal slice decompositions see [Karam](https://arxiv.org/abs/2308.07101). We give direct arguments and make no historical priority claim.

## 1. The chart at degree two

Over a field $F$ write the tensor as matrices in the first two modes, indexed by the third. A slice tuple of profile $(r_1,r_2,0)$ consists of subspaces of dimensions $r_1,r_2$ such that every matrix vanishes on passing to the two quotient spaces. Its cost is $k=r_1+r_2$. The slice rank is the least total cost allowing any profile. Indeed in bases adapted to a tuple, vanishing in the tensor product of the quotients means each surviving input term has some index in a selected subspace, so one can collect slices on the selected basis vectors.

Fix pivot sets $S_1,S_2$ of those sizes and let $S$ be their disjoint union. On the standard affine chart replace each selected basis vector $v\in S$ by a vector $X_v$ of variables in the unselected coordinates of its own mode. The other vectors retain their basis images. This is the quotient map by the span of $v-X_v$. The entries of the resulting matrices generate the chart ideal. This convention absorbs the signs in the chart variables. We call an original entry **uncovered**, **single** or **double** according as zero, one or two of its indices belong to $S$.

**Theorem 1.** Suppose the support is linear, all three degrees are at most two, and $k$ is the slice rank. Every nonempty chart of the above profile has coordinate ring a tensor product over $F$ of factors
$$
 F[y],\qquad F[y]/(y^2),\qquad F[y,y^{-1}],\qquad
 F[y,y^{-1}]/(y^2-c),\quad c\in F^\times .
$$
The empty tensor product is $F$. For a chart containing its coordinate origin only the first two types occur. More generally the last two types arise from components involving uncovered entries.

### Counting in the chart ring

Let $A$ be the nonzero chart ring, with no reducedness assumption. Let $T$ consist of all $v\in S$ whose vector $X_v$ has some nonzero coordinate in $A$. Put $t=|T|$, let $f$ count single entries at these indices, and let $h$ count double entries whose two indices are in $T$. Then
$$
 f+2h\le 2t.
$$
Write $a$ for the number of these double entries with **nonzero outer product** in $A$, and $c$ for the number of uncovered entries. These counts distinguish nonzero factors from a nonzero product.

Each matrix has at most two terms. Every nonzero contribution to its quotient must therefore occur in a pair canceling exactly. An uncovered contribution cannot cancel another uncovered one. Nor can it cancel a single entry, since the latter retains one original index and the matrix index, which would then both be shared. Thus every uncovered entry pairs with a nonzero double contribution and $a\ge c$.

Replace the $t$ choices in $T$ by the third indices of the $(f+a+c)/2$ matrices having nonzero contributions, and for each of the $h-a$ remaining internal double entries add one covering index. This is a coordinate cover. A single entry outside the counted set was already covered by a retained index and so was any double entry not internal to $T$. A coordinate cover gives a slice bound, hence
$$
 k\le k-t+(f+a+c)/2+h-a\le k+(c-a)/2\le k.
$$
All inequalities are equalities. We use the following two consequences.

1. $a=c$. Every double entry outside the specifically paired uncovered matrices has zero outer product, as an identity **in the chart ring**.
2. $f+2h=2t$. Each member of $T$ occurs twice and every double incident to it has both indices in $T$.

The use of the minimum over all profiles is essential. The cover in this proof is allowed to use third-mode indices.

### Links and invertible parameters

After imposing the identities just proved, all single contributions cancel among themselves or vanish separately. Two single terms in the same mode of selection have distinct retained indices and must each vanish. A lone single contribution must vanish as well. Either situation sets an entire vector to zero. Two singles of opposite modes, say with entries $(v,b)$ and $(a,w)$ inside their matrix, give a link between $v,w$. Their only possible coordinates are $X_v$ toward $a$ and $X_w$ toward $b$, related by multiplication by a specified nonzero scalar. An uncovered entry $(a,b)$ paired with a double $(v,w)$ gives another link. Now the same coordinates have product a nonzero scalar. Both are units, and the other coordinates vanish by multiplication by these units. Parallel links are allowed.

All statements so far are identities in $A$. They also present $A$. Indeed adding the zero products changes no ideal, and after this addition the original matrix equations are precisely the indicated links, forced zeros and individual zero products.

In any component containing an uncovered-entry link, every vertex has a unit coordinate, propagated through the links. By the second equality in the count, both incidences must be links. A zero product with a unit coordinate would force the other vector to vanish, contrary to both endpoints being in $T$. Thus this is a cycle. Every link must prescribe the same coordinate at a shared vertex. Choose one invertible parameter and follow the cycle. Each step multiplies by a unit of $F$ or takes a reciprocal times such a unit. Closure either imposes no relation, gives $y^2=c$ for some $c\ne0$, or makes the chart empty. This yields exactly the last two factor types.

### Paths and squares

Replace all selected vertices of these unit cycles by the third indices of their link matrices. This costs the same number, covers all previously uncovered entries and loses no covered entry since the vertices on these cycles have no other incidences. We now have a minimum coordinate cover. In particular every remaining selected vertex has at least one single entry, or it could be dropped.

On the remaining vertices, components of links are paths, cycles or isolated vertices. Any single entry without a link forces its vertex to zero and this propagates along all links. Inconsistent coordinate requirements or a nontrivial scalar around a cycle also force zero. All isolated vertices are thus zero. For a component still carrying a parameter, every single entry is a link, and all nonzero coordinate expressions are scalar multiples of one variable.

A cycle has no room for any further entry and supplies a free polynomial variable. A path on $l\ge2$ vertices has $l-1$ links. Replacing all its vertices by the third indices of these links would save one choice unless a double entry joins two vertices of this path. Indeed a double meeting another remaining selected vertex would still be covered. Only the two ends have room for the internal double. Hence the two ends are joined by such an entry and have no other free incidences. Its zero outer product imposes precisely the square of the path variable. No relation between surviving components remains. This proves Theorem 1.

**Corollary 1.1.** At any supplied rational optimum of the indicated profile, the local Hilbert series for powers of the maximal ideal $\mathfrak m$ is
$$
 \sum_{j\ge0}\dim_F(\mathfrak m^j/\mathfrak m^{j+1})t^j
 =\frac{(1+t)^b}{(1-t)^a}.
$$
The exponents and the test $\mathfrak m^s\ne0$ are computable in polynomially many field operations and equality tests. This gives deterministic polynomial time over any fixed finite field.

Indeed ordinary and Laurent variables contribute one smooth parameter each after translation. A quadratic Laurent factor at a rational point has simple root in odd or zero characteristic, contributing no local parameter. In characteristic two it becomes a square-zero variable by translation. Together with the path factors this gives the formula by taking monomials, using each square-zero variable at most once. Powers survive forever if $a>0$ and otherwise through degree $b$.

To implement the classification there is no need for an oracle testing zero in $A$. Choose pivots at the supplied point. The paired uncovered matrices are recognizable in the support. All other double products vanish by the counting argument. The remaining steps are graph traversal and comparisons of scalars. At a coordinate optimum the same procedure decides whether any specified product of chart entries annihilates $\mathfrak m^s$. A product is zero if it has a zero factor or repeats a square-zero variable. Otherwise, with no smooth variables, subtract the number of used square-zero variables from $b$ to obtain the largest exponent for which the product times that power survives. With a smooth variable every exponent survives.

### Removing one degree bound at a coordinate optimum

**Theorem 1.2.** Retain linear support and the optimal profile with third mode unselected. At a coordinate optimum it suffices that the first and third degrees are at most two, with no bound on the second. The local ring is a localization at the origin of a polynomial algebra with some individual variable squares set to zero. The same local algorithms apply.

**Proof.** Work in the local ring at the coordinate origin, where all displacement entries belong to the maximal ideal. There are no uncovered entries. Every selected vertex has a single entry, by minimality of the coordinate cover. Let $x,y$ count selected vertices with nonzero displacement vectors in the first and second modes respectively. Call these vertices live.

Every live second-mode displacement has just one possibly nonzero coordinate. To see this, choose a single entry at each such vertex $v$. It must be canceled in its matrix. An opposite single forces the asserted direction. A double partner with selected indices $w,u$ in modes one and two gives, on reading the row of the single entry,
$$
 X_v=\lambda X_w(i) X_u,\qquad \lambda\in F^\times ,
$$
where $i$ is the single entry's first index. The scalar multiplier belongs to the maximal ideal and $u$ is live. Following these dependencies cannot cycle, since a vector equal to itself times an element of the maximal ideal is zero. Every chain therefore ends at a prescribed direction. Let $B$ denote the set of target indices of these live second-mode displacements.

Each single entry of a live first-mode vertex uses a second index in $B$, since any canceling partner must displace a live second-mode vertex to that index. Replacing just the $x$ live first-mode choices by $B$ covers all entries. Double entries retain their second-mode choices. Thus $x\le |B|\le y$.

Let $p$ count matrices with two canceling live singles and let $h$ count double entries with both endpoints live. Replace **all** live choices by the third indices of these $p$ matrices and of the $h$ double entries. This is a cover since a live single outside the $p$ matrices must be paired with an internal double. Each of the $p$ pairs uses one first-mode incidence, as does each of the $h$ entries. Hence
$$
 x+y\le p+h\le 2x\le x+y.
$$
All inequalities are equalities. No two internal doubles share a third label, since duplication would make the cover smaller. No live first-mode single pairs with a double, since that would use an additional first-mode incidence. No live second-mode single pairs with a double either, since the displayed vector identity would force two different live second-mode vertices to have the same target, contradicting $|B|=y$. Thus every double product vanishes separately in this local ring.

Consequently the local presentation is obtained by solving the linear single-entry links and imposing individual zero products. Indeed these equations are identities in the original local ring and imply all original equations. The surviving link components each have one scalar parameter, eliminating inconsistent directions and scalings as before. Each such parameter survives in the local ring since all remaining relations are quadratic monomials. Thus these components are precisely the live ones.

Within one connected live component with $x'$ first and $y'$ second vertices one again has $x'\le y'$ by replacing its first choices by its second targets, since each single has its partner inside that component. Since $x=y$, equality holds separately. Its link count is therefore at least $2x'-1$ by connectivity and at most $2x'$ by the first-mode degree bound. In the latter case no first vertex has room for an internal double. In the former case, replacing the component by its link matrices would save one unless a double joins two of its own vertices. This uses the only available first-mode incidence and kills the parameter square. Across all components there is now no first-mode incidence left for a cross product. This proves the claimed presentation and algorithm. $\square$

## 2. One extra incidence in each of two modes

**Theorem 2.** For every finite simple graph $G$ there is a concise binary three-tensor of degrees at most $(3,3,2)$ with linear support, of mode lengths and support size $O(1+|V|+|E|)$. It has a specified optimal coordinate tuple, with third mode unselected, whose entire pivot chart has ring
$$
 A_G=F[t_v:v\in V]/(t_v^2,\ t_v t_w\text{ for }vw\in E).
$$
The construction works over every field. Each $t_v$ is a named individual chart coordinate. The chart has one geometric point, and its Hilbert series at this point is the independence polynomial of $G$.

**Proof.** Orient the edges arbitrarily. For each $v$ use $h_v=3+\deg(v)$ copies of a two-dimensional space on each of two sides $X,Y$. Put $N=2\sum_v h_v$. The tensor is a list of maps $Y\to X$ in $X\otimes Y^*\otimes F^m$, each with its own third label. Use a zero tensor with empty spaces for the empty graph.

Within a vertex block include identities from $Y_j$ to $X_j$ and $X_{j+1}$, cyclically. Add one arrow per oriented edge from a source copy to a target copy and a loop arrow per vertex. Each arrow is the rank-one map $(a,b)\mapsto(b,0)$ on its indicated copies. Use distinct source copies for outgoing arrows and distinct target copies for incoming ones. For the loop avoid both identity targets of its source. The chosen numbers of copies allow this, for instance by assigning loops first. Each matrix is zero outside its one indicated block. No pair of copies is reused. Each physical coordinate occurs twice in identities and at most once more, which proves all support claims. Nonempty disjoint supports of the rows of each flattening give conciseness.

The slice rank is $N$. The upper bound uses all of $X$. To see the lower bound, project to the identity slices. Give each $X$ copy its own weight $\alpha_i$ and each $Y^*$ copy its own weight $\beta_j$. On coordinate $u\in\{1,2\}$ use weights $\alpha_i+\gamma_u$ and $\beta_j-\gamma_u$ respectively, with weight $-\alpha_i-\beta_j$ at the corresponding identity label. Choose integer values of the independent weights giving distinct weights within each mode, avoiding finitely many proper equality hyperplanes. This diagonal scaling with parameter $t$ preserves all identity entries. A slice tuple over an algebraic closure specializes to a coordinate cover of equal size. Indeed put the selected subspaces in echelon form in increasing weight order, scale, divide each row by its pivot monomial and set $t=0$. The quotient vanishing conditions are closed. The projected tensor has $2N$ entries, each index covering exactly two. This proves the lower bound since projection cannot increase slice rank.

Write the tuple as $(U,W^\perp,0)$, for $U\subseteq X,W\subseteq Y$ both of dimension $N/2$. The chart takes the first coordinate of every copy as pivot for $U,W$. Its equations require each matrix to send $W$ into $U$. For an identity link, apply it to its source pivot column. The resulting pivot coefficients are exactly those of the target pivot column, so it must equal that column. All other source-basis columns have zero image under this link since their images have zero pivot coefficients. Thus the bases split by copies, and connectivity identifies all their lines at $v$ with the same line $(1,t_v)$. Conversely repeating these lines satisfies every identity.

The arrow from $v$ to $w$ requires $(t_v,0)$ to be a multiple of $(1,t_w)$, giving exactly $t_v t_w=0$. A loop gives $t_v^2=0$. These eliminations work over rings by the unit pivot entries. Taking every $t_v=0$ gives the promised optimum. The surviving monomials are indexed by independent sets and form a basis, and degree equals the associated graded degree. This proves Theorem 2.

The whole local length on this explicit family counts independent sets, hence is #P-complete under polynomial-time Turing reductions by [Valiant's theorem on counting vertex covers](https://doi.org/10.1137/0208032) and complementation. The coefficients have a stronger parsimonious property described next.

## 3. A fixed tensor with varying products

Let $V(d,b,w)$ be any polynomial-time check on an $l$-bit instance $d$, a selector bit $b$ and a polynomially bounded witness string $w$ of specified length. Use a uniform family of bounded fan-in circuits, including one input object per bit even for unused inputs. There is one tensor of Theorem 2 per length $l$, with a supplied coordinate optimum and an integer $s$, for which
$$
 \mathfrak m^{s+1}=0,\qquad\mathfrak m^{s-1}\ne0,\qquad
 \dim_F P(d) t_b\,\mathfrak m^{s-l-1}
 =\#\{w:V(d,b,w)=1\}.
$$
Here $P(d)$ is the product of $l$ individual chart coordinates, one chosen from a fixed pair per bit according to its value. The two coordinates $t_0,t_1$ are also fixed. The equality is an integer equality in every characteristic.

**Construction.** Build a graph with one clique for each input bit and gate and one final singleton demanding that the output equal one. An input clique has the two possible bit values. A gate clique contains its possible local truth-table records, including its incoming bits and output bit. For each wire join records in its two cliques if they disagree on the bit. Apply the same rule on the final output wire to the singleton. Use a simple graph, suppressing repeated edges. Its size is linear in the circuit description including wires. Let $s$ be the number of cliques. Every independent set has size at most $s$. Selecting one record per clique forces a single consistent accepting evaluation, with one independent set for each accepting string. Omitting the last singleton permits the evaluation of any input string, yielding size $s-1$.

Apply Theorem 2 to this graph. Use as the marked coordinates those for the chosen input and selector records. Multiplying by this fixed product kills incompatible monomials. Its product with $\mathfrak m^{s-l-1}$ has as basis exactly the size-$s$ independent sets extending those records. This proves the formula. The exponent may be increased by inserting identity gates before the last demand.

With only witness bits as inputs and no marks, the same proof identifies the top possible Hilbert coefficient with an arbitrary verifier count. In particular testing $\mathfrak m^s\ne0$ is NP-complete and computing this coefficient is #P-complete under parsimonious reductions **on the family indexed by circuits**. Membership there follows by guessing the records. The lower bounds also hold with only tensor, pivots and exponent supplied. No general upper bound for all degree-$(3,3,2)$ tensors is asserted.

### A one-bit question

Choose $V$ to evaluate an encoded width-three CNF on $(b,w)$, with unique zero padding on unused witness bits. All well-formed formulas have a free first assignment bit, adding one when needed. Promise that at least one of the two marked spaces vanishes. Ask for a bit $b$ with **nonzero** space if one exists, and allow either bit if both vanish. Equivalently return the opposite index of a vanishing space.

**Theorem 3.** A polynomial-time procedure for this promise problem exists exactly when P equals NP. The equivalence holds also under the promise that precisely one space is nonzero.

If P equals NP, test satisfiability on one branch and use the other if necessary. Conversely, for a formula restrict the variables already chosen and put the next free variable first. Run the procedure and follow its answer. If exactly one branch is live, it is forced. If both are live, any answer preserves satisfiability. If neither is live, no assignment will pass verification. Use a polynomial clock on every query, including off-promise ones, and verify the final assignment. This decides SAT. Only the chosen factors in the product vary within any fixed input length. By padding each successive restriction to a common length one can use a single tensor throughout the entire search. For instance use an encoding with a length field and a zero-filled suffix, listing variables by position after renumbering.

### The first NOT gate

For a second fixed family take $d$ to describe an ordinary target circuit and two proposed implementations, indexed by $b$, each with at least one negation. Let the verifier check whether the proposed implementation at $b$ disagrees with the target on input $w$. With unique padding, the two dimensions are the exact numbers of errors of the proposed implementations. If at least one is correct then at least one space is zero. Selecting a zero space and evaluating that candidate's first negation on the designated observation gives a valid prediction. This is a sufficient choice rule even if some other correct implementation could give a different bit.

The reverse hardness for the bit itself uses instances with a forced direction. Here is a short direct construction. Use $n=2M-1$ with $M=2^r\ge8$ and at most $r$ NOT gates. Write $u_j=1^j0^{n-j}$ and use observation $u_M$. For two width-three formulas $A,B$ on equally many assignment bits, pad the number of bits to an even $a\ge2$ and choose $M\ge2a+4$ of linear size. A schedule fills the first $M$ positions and then the remaining $M-1$. Each block starts with $a$ pairs. Expose one bit per pair in order, choosing either position, then fill the missing positions in order, then the spare positions in order. Accept exactly the even stages of valid schedules, requiring $A$ at weight $a$ and $B$ at weight $M+a$ on the exposed choices.

Each even stage is a conjunction of fixed literals, exactly-one constraints on pairs and at most one extra width-three CNF. All odd words have value zero. On a chain from bottom to $u_M$ respecting a satisfying choice for $A$ there are $M/2$ decreases. A satisfying choice for $B$ gives $M/2$ decreases from $u_M$ to the top. In a budget circuit read its negation outputs in topological order as a binary number, first bit most significant. This integer never increases along a chain and strictly decreases on any decrease of the output. At the first difference the prior negation outputs agree and the remaining inputs to that gate are monotone with these prior values fixed. The same reasoning applies to the output if no negation differs. Thus the first chain forces first bit zero, the second forces one. Every scheduled chain loses at most two decreases from $M$ and so requires at least $r$ negations.

For the two candidates delete the entire left or right checkpoint respectively. Each variant has an empty even layer and has an explicit polynomial-size implementation with $r$ negations by the construction below. An unsatisfiable checkpoint gives a correct deletion, a satisfiable one an incorrect deletion. Thus when exactly one branch of a SAT restriction is live the candidate corresponding to the dead branch is the sole correct one, and the first bit of **every** correct budget implementation selects the live branch. The self-reduction above applies verbatim. This proves the equivalence in polynomial-time solvability between the marked-space rule and predicting a legal first bit under the two-candidate promise at this budget. All three tasks would be easy under P equals NP, since disagreement has a polynomial witness.

### Compiling an empty even layer

We give details for completeness, using the thin-layer method of [Kardeş](https://arxiv.org/abs/2612.00464). Suppose $f$ has a polynomial-size ordinary circuit and vanishes at odd weights and on an entire even layer $t$ with $0<t<2M-2$. Put
$$
 j(x)=\left\lfloor\frac{|x|+1-f(x)}2\right\rfloor,\qquad
 R(x)=j(x)-[\,|x|>t\,].
$$
Then $0\le R\le M-1$ and $R$ is nondecreasing, with strict increase whenever $f$ decreases along a chain. Indeed $j$ has these increment properties on each edge. On the step from $t$ to $t+1$ both function values are zero and $j$ increases by one, allowing the subtraction.

The predicates $T_i=[R\ge i]$ and $G_i=[R>i]\vee([R=i]\wedge f)$ are monotone and have ordinary circuits of polynomial size. They are fixed to zero below and one above intervals of constantly many consecutive weights, since $j-1\le R\le j$, handling constant thresholds separately. For such a monotone predicate $g$ with interval $[a,b]$, push negations to the inputs by computing both gate polarities. Replace every $\neg x_i$ by $g(x_{i\leftarrow0})\vee[|x_{\ne i}|\ge b]$. This lies between the zero and one restrictions. It preserves every true negative literal on inputs accepted by $g$ and every false negative literal on rejected inputs, so it preserves the output. The replacement has interval $[a,b-1]$. Recursing with sharing and standard monotone threshold circuits takes polynomial size at bounded width.

Compute the complemented digits of $R$ from most to least significant, using one negation per digit. For the next uncomplemented digit take the OR over prefixes $v$ of the threshold with expansion $v1$ followed by zeros conjoined with the previous complemented digits at the zero positions of $v$. Larger prefixes fail the threshold, smaller ones fail a digit test. Negate once. The complemented representation gives monotone comparisons $[R<i+1]$ against constants. Return the OR over $0\le i<M$ of $G_i\wedge[R<i+1]$. Only the actual rank can contribute. This supplies the two circuits uniformly.

## Scope

One can test an individual basis monomial in the hard charts by inspecting edges of the graph. Asking whether it has **any** extension to the last possible degree recovers the existential verifier. The first move in the SAT search asks for a compatible direction while allowing arbitrary behavior on a two-live-branch input. The classification at degree two supplies an efficient rule on its own domain. No step here extends that rule to the hard family or excludes every polynomial-time procedure there.

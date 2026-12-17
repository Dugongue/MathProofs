# Signed paths, canonization and rank-two completion

Raw mathematical notes. No computations or formal verification. The statements below concern nonuniform circuits. Priority has not been checked exhaustively.

## Audit verdict and conventions

The two-path discrepancy proof survives the audit. Its probability space must be specified. A system has two standard signed presentations, and we sample those two with equal probability. There is no uniform distribution on all integral solutions. A selector fixes one solution for each system, with no dependence on the supplied presentation. It need not be computable. Candidate circuits have ordinary fixed output fields with accessible sign and low bits. The selector can choose larger integers than those fields can hold, in which case the circuit cannot agree on that input.

In the earlier binary notation put $a_1=0$, $t_i=t_{i-1}+a_i$ for $i>1$, $u_i=c_i+t_i y_i$ and $x_i=x_{i-1}+u_i+b_i$ with $x_0=0$. Set $r_i^e=x_i+e t_i$ and $r_0^e=e t_1$. Then

$$r_i^e=r_{i-1}^{e+y_i}+b_i+c_i+(e+y_i)a_i$$

over the two-element field. Toggling $t_1$ changes $x_i$ by the prefix parity of $y$ through position $i$. This verifies both the first-level convention and the switching direction. Fixing $x,t,u$ is valid for the unconditional mate-prediction event on uniform records. Conditioning first on being the nonselected view could destroy the uniform distribution. The half-baseline proof only bounds the intersection by the unconditional prediction event.

The two-rail construction alone cannot give a lower bound against parity gates. Its paths and sign updates can be followed by parallel prefix parities. The extension below uses three rails for a common distribution against all prime moduli, five for bounded-fan-in logarithmic depth, and growing width for deterministic logarithmic space.

## 1. The permutation family

Fix any nonzero integral bilinear map $B$ and two fixed integral vectors $e,f$ with $v=B(e,f)\ne0$. Use $w\ge2$ rails from level zero to level $m$. At each vertex put a fresh pair of unknowns, writing $Z_{i,j}=B(U_{i,j},V_{i,j})$. Fix a distinguished free start $s$. The system is

$$Z_{0,j}=v\quad(j\ne s),\qquad Z_{i,\pi_i(j)}=\sigma_{i,j} Z_{i-1,j}.$$

Here $\pi_i$ is a permutation and $\sigma_{i,j}\in\{-1,1\}$. Each row has at most two terms with coefficients $\pm1$, and each unknown occurs at most twice. The paths are disjoint. Even as width grows, the graph on individual unknowns has bags of at most four vertices along each path. Input order is by level. Traversal order could disclose the answer.

Draw the permutations independently uniformly, and draw the edge signs independently fairly. Choose the free initial sign fairly. Realize each vertex with sign $a$ by $(ae,f)$. Equivalently, choose all noninitial vertex signs independently and the free initial sign independently, then take edge signs as endpoint products. Conditional on the permutations this is a bijective reparameterization, since signs propagate from level zero. This second description makes the supplied solution local. Both standard presentations exist and the decision problem on the family is constant.

Choose a coordinate $v_l\ne0$. Modulo $2^{2+v_2(|v_l|)}$ its two signs are distinct. The corresponding coordinate of $B$ modulo this constant depends on a constant number of low bits of the realizing vectors. Sign-magnitude and two's complement both permit constant-depth lookup. Thus comparing the supplied realization and an arbitrary output requires no large-word multiplication.

**Extraction.** On agreement with a selector, every anchored initial residue agrees with the supplied one. At most one of the two presentations also agrees at the free start. On every successful presentation with a different free residue, disagreement propagates precisely along the path from $s$. Multiplication by either sign is invertible in the residue ring. No assumption that the new free value is a sign of $v$ is required.

A circuit with agreement $1/2+\gamma$ therefore gives a path predictor of success at least $\gamma$. It marks each discrepant vertex. A constant-depth Boolean check demands the prescribed singleton at level zero and requires every next vector of marks to be the permutation of the preceding one. This certifies the complete path even for a malformed proposal. No verification of the entire proposed integral solution is needed. For a list of outputs, test the marks of every proposal. The baseline $1/2$ is paid only once. The same extraction succeeds with at least half the probability that a procedure returns one common valid answer on both presentations. The identity attains the half baseline for the selector with positive free sign.

## 2. From a rare success to all permutation words

Let $g_1,\ldots,g_m$ be any prescribed permutation word on $w$ letters. Take independent uniform $R_1,\ldots,R_m$ and $R_0=1$. Present

$$\pi_i=R_i g_i R_{i-1}^{-1}.$$

For fixed $g$ the transformation from $R$ to $\pi$ is bijective, so this has exactly the original product distribution. The marked vertex at level $i$ is $R_i g_i\cdots g_1(s)$. After undoing $R_i$ the whole trajectory is available. The last permutation must be masked too.

Suppose a family of words is indexed by $n$ input bits and its permutation tables can be supplied in constant Boolean depth and polynomial size. On each fixed input a trial succeeds with probability at least $\gamma$, with no erroneous certified answers. With $\lceil(n+1)\ln(2)/\gamma\rceil+1$ independent trials the failure probability is less than $2^{-n}$. Some fixed choice of masks and supplied signs works on every input simultaneously. Combine verified marks by OR after undoing the masks. The depth overhead is constant. Size is at most

$$O((n+1)/\gamma)\cdot\operatorname{poly}(m,w,n,S),$$

where $S$ bounds the original circuit size, field widths and list size. The same proof covers independent circuit randomness by including it in the fixed trial data. No ability to sample exactly uniform permutations inside the circuit is presumed.

**Width three.** For a fixed prime $p$, choose $q\in\{2,3\}$ distinct from $p$. Take $g_i$ to be either the identity or a fixed $q$-cycle through $s$ according to input bit $i$. The terminal mark returns to $s$ exactly for Hamming weight divisible by $q$. The Razborov–Smolensky lower bound, for example [Theorem 51 in Aaronson's survey](https://www.scottaaronson.com/papers/pnp.pdf#page=53), requires size $2^{\Omega(m^{1/(2D)})}$ at fixed depth $D$ over AND, OR, NOT and mod-$p$ gates. Therefore on the **same uniform three-rail distribution** every fixed-depth circuit of size $S$ with $\log(2S)=m^{o(1)}$ has selector agreement at most

$$1/2+\exp(-m^{\Omega(1)}).$$

The exponent may depend on depth and the prime. Every candidate list within that size bound has the same estimate for inclusion of a fixed selector. This includes ordinary shallow circuits. For $w=2$, prefix XORs give the path of each starting rail, and prefix XORs of the signs on the chosen edges give a canonical signed realization. Hence three is the first width of this family that resists every fixed prime separately. The argument does not give a lower bound for circuits with arbitrary composite moduli.

**Independent copies.** Put $k$ independent systems side by side, permitting a joint selector and shared circuitry. Conditional on all systems, the probability that all initial free residues already match its choices is at most $2^{-k}$. On any other success some block reveals its path. For each specified block randomize that block and sample the remaining presentations independently as trial data. The path proof bounds the probability of successful extraction in that block even if its prediction uses all other blocks. Consequently

$$\Pr[\text{agreement}]\le 2^{-k}+k\exp(-m^{\Omega(1)}).$$

For any fixed depth and prime one can choose $k=\lfloor m^a\rfloor$ with a sufficiently small constant $a>0$ to obtain $(1+o(1))2^{-k}$ for polynomial-size circuits. The standard positive-start selector and identity attain $2^{-k}$. This bound is unconditional. The selector need not factor across the blocks.

## 3. Exact class thresholds

For concreteness let the comparison class be nonuniform polynomial-size constant-depth threshold circuits, or constant-depth circuits with fixed modular gates. More generally we use classes containing ordinary constant depth, closed under constant-depth composition, projections, polynomial replication and fixed advice. All statements of excess below require one inverse-polynomial bound at every sufficiently large length. The converse uses polynomially many parallel output bits.

**Five rails.** Inverse-polynomial excess over half for some selector is equivalent to the class containing nonuniform $\mathrm{NC}^1$. By [Barrington's theorem](https://people.cs.umass.edu/~barring/publications/bwbp.pdf), any such language has a polynomial-length width-five permutation program whose product distinguishes the identity and a prescribed five-cycle. Choose the starting point on that cycle, pad with identities, and apply Section 2. Conversely, compute all prefix products of signed permutations by balanced trees on a constant-size group. Taking the free start positive gives an exact selector.

**Growing width.** On the diagonal family $w=m$ the corresponding condition is containment of $\mathrm{L/poly}$, deterministic logarithmic space with polynomial advice. Here are the reduction details to avoid assuming that irreversible transitions are permutations.

Unroll a halting deterministic logspace computation with fixed advice into a polynomial-length layered branching program with polynomially many states per layer. Pad halting states and merge final results into two sinks. The transition out of a state depends on at most one input bit after standard bit-query normalization. On forgetting orientation this graph is a forest, since the earliest vertex of an undirected cycle would have two outgoing edges. Each component has exactly one sink. Add a new leaf pointing at the start so the starting directed edge is fixed.

For each edge take both directions, named by the edge's original tail and a direction bit. These names are independent of the input. Reverse a directed edge and then take the next outgoing edge in cyclic order at its new tail. This is a permutation of the directed edges. At a leaf it simply reverses. It has one cycle per nontrivial tree: deleting a leaf splices out the excursion to that leaf and back, proving the assertion by induction. The table is in ordinary constant depth. Endpoints are determined by the transitions, and cyclic succession tests adjacency in a fixed order by ruling out every intermediate incident name in parallel. Iterate this same permutation for twice the number of edges starting from the fixed new edge. The trajectory visits the accepting sink exactly when the computation accepts. It is important here that extraction gives the entire trajectory. Pad state space and program length to the same polynomial $m$. The method is related to [Cook and McKenzie's permutation and graph reductions](https://www.cs.utoronto.ca/~sacook/homepage/cook_mckenzie.pdf).

In reverse, for any vertex trace predecessors using logarithmic storage for the time, rail and accumulated sign. This gives each bit of the canonical signed realization in deterministic logarithmic space. The equivalence follows. These are containment criteria. They do not assert separations of threshold circuits from logarithmic space.

**A small-width contrast.** Width at most four admits exact canonization in constant depth with fixed composite modular gates. The signed permutation group is an extension of a solvable symmetric group by an elementary abelian group. For completeness, products in a fixed finite abelian group reduce to constant-modulus counts of the occurrences of each element. Given an abelian normal subgroup, compute all prefix products in the quotient recursively and choose fixed lifts $r_i$ of the prefix products, $r_0=1$. The factors $r_i^{-1}g_i r_{i-1}$ lie in the normal subgroup and telescope in reverse order. Multiply them there and restore the final lift. Induction on a solvable series completes the construction. The fixed moduli can be combined by taking a common multiple and duplicating inputs appropriately. Thus width five already reaches the full $\mathrm{NC}^1$ containment question in this scale.

## 4. Uniform bits, locality three in both directions

There is a version with no promise on the presented record. For each width and length we construct a fixed Boolean invariant from $N$ bits to $N-1$ bits. Every fiber has exactly two points. Each output reads at most three inputs, and each input occurs in at most three outputs. A selector picks one preimage for each invariant value. The input to the circuit is a uniformly random record. This connects with [Ganz, Theorem 4.3](https://hexagonmath.org/pdf/2612.00981v1#page=26) on local invariants. The point here is simultaneous control of the read bound, distribution, fiber size and computational thresholds.

Use bits with addition modulo two. Initially all rails are zero except for a single input bit on $s$. Each step has a predetermined pair $L,R$, a control input $y$, two auxiliary inputs $t,u$ and fresh rail inputs $x'_j$. With $x$ the previous rail vector, output

$$y,\quad a=t+x_L+x_R,\quad c=u+yt,\quad b_L=x'_L+x_L+u,\quad b_R=x'_R+x_R+u,$$

and $b_j=x'_j+x_j$ elsewhere. A rail bit appears in its defining output and at most two outputs at the next step. The auxiliary $u$ occurs three times, $t$ and $y$ twice each. Given the initial bit and all outputs, solve successively for $t,u,x'$. This proves exact fiber size and surjectivity. Between the two records,

$$\Delta t=\Delta x_L+\Delta x_R,\qquad \Delta u=y\Delta t.$$

Thus the difference on rails undergoes exactly the optional transposition. The extraction and local check in Section 1 apply verbatim using bit equality. In the other direction the rail update is the controlled permutation plus offsets $b_j+c+ya$ on the pair and $b_j$ elsewhere. Prefix signed products recover the positive convention (initial bit zero), followed by local auxiliary recovery.

**A schedule with polynomial length.** Use $m$ blocks. Each block repeats a fixed sweep of all $r=\binom w2$ transpositions with independent fair controls. Write $G=S_w$. On real functions on $G$ with counting norm, a fair switch acts by the orthogonal projection $P_\tau=(I+L_\tau)/2$ for left translation $L$. Starting with a mean-zero vector $v$, write $v_i$ for the vectors after successive switches and

$$D=\|v\|_2^2-\|v_r\|_2^2=\sum_i\|v_i-v_{i-1}\|_2^2.$$

At the occurrence of $\tau$, the new vector is fixed by $L_\tau$, so $\|v-L_\tau v\|_2\le 2\sqrt{rD}$. Every permutation is a product of at most $w-1$ transpositions. Telescoping and then averaging over all translations gives $\|v\|_2\le 2w\sqrt{rD}$. Hence each sweep loses at least a fraction $1/(4w^2r)$ of squared norm. Apply this to point mass at the identity minus uniform measure, initially of norm at most one. After $\lceil8w^2r\log(4m|G|)\rceil$ sweeps the pointwise absolute error is at most $1/(4m|G|)$. The record length is polynomial, and $O(m\log(2m))$ for fixed width.

**Preserving very small advantages.** Mask each desired block as in Section 2. Given its uniform masked permutation, draw its control string from fair bits conditioned on realizing that permutation. Use fresh fair inputs elsewhere. If $p(h)$ is the original block probability of $h$, the likelihood ratio on each string is $1/(|G|p(h))$. The joint ratio is at least $(1+1/(4m))^{-m}>1/2$. Thus even an exponentially rare certified event of probability $\gamma$ retains probability at least $\gamma/2$. An additive approximation alone would not justify this step.

For each trial and block whose desired permutation is a binary choice, preselect one conditional string for each of the two masked options. A Boolean multiplexer supplies the appropriate string. For each fixed input the marginal law is the one just proved. No table indexed by $w!$ is needed. For the forest in Section 3, reversal is fixed. The cyclic order on incident names $a_1<\dots<a_d$ is implemented by swapping $a_1$ successively with $a_2,\ldots,a_d$ in that order. Schedule all pairs at each vertex in advance, enabling a pair precisely when its first name is least incident and the second is incident. These tests have constant depth. Concatenate the rotations for all vertices and read the trajectory at complete tour-step boundaries. Pad by fixed points and identity steps to the diagonal after this expansion, using the original vertex and edge counts to schedule the operations.

Consequently Sections 2 and 3 hold on the full uniform cube for this family, including the common width-three distribution against each prime, the independent-copy estimate and both containment equivalences. The reverse simulation at growing width follows each rail backwards with an index and a parity bit. The invariant can itself be supplied for free by constant-depth preprocessing. Nothing in this reduction requires recognition of a sparse promise set.


**Sharp output locality.** In this onto two-to-one setting, locality two always has an exact constant-depth selector. Each coordinate is balanced, and every balanced function of at most two bits is affine over $\mathbb F_2$ (the two ones in a two-bit table form an edge or a diagonal). The invariant therefore has a fixed one-dimensional kernel. Select the member whose bit at a fixed nonzero kernel position is zero by conditionally adding the kernel generator. This uses the presented record. Inverting an affine map given only its image is a different task.

## 5. Two completions, even allowing arbitrary field entries

Here is a transfer to rank-two matrix completion. Work over any field of characteristic different from two. For circuits use a fixed finite field or integral matrices over the rationals with ordinary binary equality. All prescribed entries and the two completions come from fixed finite sets in the integral version.

Prepend three identity transitions with positive signs to the permutation word. Level zero starts the resulting paths. Each even vertex supplies two scalar rows and each odd vertex two scalar columns. Denote the free initial path by $F$ and choose one anchored path $A$. Write $D(a)=\operatorname{diag}(a,1)$. Give each even vertex a known invertible left basis $L_i$ and each odd vertex a right basis $R_j$, initially identities. At level two on $A$ take the second row of the identity to be replaced by $(-1,1)$. At level three on $F$ replace its first column by $(1,1)^T$. At all levels from four onwards take

$$L=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad R=L^T.$$

Prescribe on each path edge the full block $L_i D(\sigma) R_j$, with the even endpoint first regardless of edge direction. Chain together the anchored paths in any fixed order by identity blocks from level zero of one to level one of the next. Between level zero of $A$ and level one of $F$ prescribe the identity except leave its top left position open.

Add one scalar row and one scalar column, with factor vectors denoted by $r,c$. Prescribe five cells.

* The new row has value one against the first column of $A$ at level one and zero against the first column of $F$ at level three.
* The new column has value one against the first row of $F$ at level zero and one against the second row of $A$ at level two.
* Their mutual entry is $-1$.

**Elimination.** An invertible observed block forces rank at least two. In any rank-two factorization every vertex factor is invertible, and we may normalize the initial row factor of $A$ to the identity by a basis change. Each complete edge then determines the factor at its other end. The anchor chain fixes all anchored factors. The column factor at level one of $F$ must be $Q=D(t)$ for $t\ne0$ by the three prescribed positions. The free level-zero factor is $Q^{-1}$ and the free level-three factor is $QR_3$. The first four new cells force

$$r=(1,-t),\qquad c=(t,1+t)^T.$$

The last cell gives $-t^2=-1$. Conversely for either root $t=\pm1$, assign vertex signs $a_i$ by the paths starting with free sign $t$ and anchored signs one. Row and column factors $L_iD(a_i)$ and $D(a_j)R_j$ together with $r,c$ realize everything. The open top left cell distinguishes the roots. Hence exactly two matrices complete the data, also over the integers when rank is measured over the rationals. This controls extraneous completions without any bound on factor sizes.

Observed positions, counting observed zeros, form a connected bounded-degree bipartite graph of pathwidth $O(w)$ by consecutive-level bags with the initial gadget kept in the first few bags. In fact one can follow each path separately in anchor-chain order, keeping the constant gadget vertices throughout and the endpoints needed for the next join. This gives constant pathwidth even at growing width. The order witnessing that width is not supplied.

**Distribution and extraction.** Use independent vertex signs after the three initial transitions and the free initial sign as in Section 1. All dense entries are local products of the supplied factors, so generating the presentation takes constant depth. The observed system determines the signed word from its edge positions and blocks. Both completions are equiprobable conditionally. Compare the first row of $A$ at level zero against the first columns of all later odd vertices, and the first column of $A$ at level one against the first rows of all later even vertices. These cells equal the vertex signs. On a switch of completion exactly the free trajectory changes in these probes. Thus Sections 2 and 3 apply with the same excess bounds, using the indicated level encoding. For the upper directions one reads the signs on edges and fills the factors with positive initial convention. Dense output only costs polynomial size. For independent copies use separate completion tasks, since leaving inter-copy blocks unspecified in one matrix would introduce additional choices.


## 6. Allowing errors on a dense matrix

For width two, measure the fraction of unequal scalar entries over the whole rectangle. For every fixed $\delta<1/2$ and ordinary constant-depth Boolean circuits of size $S$ with $\log(2S)=m^{o(1)}$, the probability of distance at most $\delta$ to a fixed selector is at most

$$1/2+\exp(-m^{1-o(1)}).$$

The output need not be a completion. For fixed $\delta>1/2$ the identity succeeds everywhere for sufficiently large $m$. The endpoint is left aside.

Indeed the bulk of levels at least four accounts for $1-O(1/m)$ of all entries. In the bulk each cell is a product of its two vertex signs plus a fixed constant, by the first column of $L$ and first row of $R$. Switching completions changes exactly the pairs on different paths. This is exactly half of the bulk. Now on the event that the target is the opposite completion and the error bound holds, test inequality of the proposed entries with the supplied entries. This predicts the path-difference bits with accuracy at least $1/2+\epsilon$ on the bulk for a fixed $\epsilon>0$. Average over scalar rows, column rail labels and within-block column indices. Some such choice predicts with this accuracy over all bulk odd levels.

Encode each permutation by its swap bit. For that choice the target sequence is, up to one common flip, the prefix parity of the swaps through each odd level. The flip can depend on the whole input because the row path is unknown. Take a union over both flips and all $O(m)$ choices. Drop the conditioning on target orientation. Fix the independent vertex signs, free start sign and even-level swaps. The odd-level swap bits remain independent fair bits, and the even contributions are fixed output flips. All presented cells and observed positions are computable locally from this data. We are left with simultaneous prefix prediction.

**Prefix estimate used here.** For $n$ fair bits, let a depth-$A$ circuit with $S\ge n$ gates predict all prefix parities, with negations pushed to inputs. Round $W=\lceil\log_2(2S)\rceil$ up to a power of two. Use the common partial decision tree lemma [Håstad, as stated by Servedio and Tan, Theorem 3.4](https://theoryofcomputing.org/articles/v018a004/v018a004.pdf#page=13). Apply it layer by layer with live probabilities $1/96$ then $1/(96W)$ in each subsequent round, product $p$. For bottom gates the clause width is one. At later layers flatten an AND of depth-$W$ decision trees into width-$W$ CNF and dually for OR, complementing as needed. With common query budget $t$ per round the total failure probability is at most $AS4^{-t}$. Follow each common tree with fair answers, leaving individual trees of depth at most $W$. All unexposed bits stay fair. Independent live marks may be assigned in advance for all rounds, including to bits later queried.

Put $h=\lceil DW/p\rceil$, $b=\lfloor n/h\rfloor-1$, $t=\lfloor bW/A\rfloor$, with $D$ sufficiently large depending on $\epsilon,A$. For large $n$ and $\log(2S)=n^{o(1)}$, agreement at least $1/2+\epsilon$ implies agreement at least $1/2+\epsilon/2$ at endpoints $jh+r$, $1\le j\le b$, for some $1\le r\le h$, since fewer than $2h$ positions are omitted across offsets. For a fixed offset the disjoint windows of length $h$ ending there each have at least $DW/2$ all-round survivors except for at most $\epsilon b/16$ windows, with failure $\exp(-\Omega_\epsilon(DWb))$ by binomial tails and a union over subsets. The common trees and the $b$ final predictions query at most $2bW$ bits, emptying at most $4b/D$ more good windows. Thus at most $\epsilon b/8$ windows are empty for $D\ge64/\epsilon$ outside the stated failures.

Retain one unqueried survivor per nonempty window and expose everything else. On those windows the corresponding endpoint truths are independent fair bits by a triangular matrix with unit diagonal. Predictions are fixed. Even crediting every empty window, the desired agreement has probability $\exp(-\Omega_\epsilon(b))$ by a fair-coin tail. The switching failures and the union over offsets and row choices preserve $\exp(-n^{1-o(1)})$. This proves the dense estimate. It does not extend the switching lemma to modular gates.

## 7. Other transfers and limits

* For [Manin's bilinear systems](https://hexagonmath.org/pdf/2612.00484v2#page=1), Section 1 needs just one nonzero value of the fixed integral map. It concerns presented solutions of the displayed equations. Additional syntactic restrictions on allowed systems require a separate embedding.
* In the integral upper unitriangular group of degree three write $X,Y$ for arbitrary elements with first superdiagonal coordinates $(a,b),(c,d)$. Multiplication adds these pairs and adds the cross term $ad$ to the central coordinate. Hence $XYX^{-1}Y^{-1}$ has central coordinate $ad-bc$. Replace every $Z$ in Section 1 by such a commutator, signs by inversion as needed and $v$ by the central generator. Use $(a,b)=(\pm1,0)$ and $(c,d)=(0,1)$ for presentations. Arbitrary selected solutions in these coordinates are covered by the same residue test. This yields the thresholds for equations equating commutators or their inverses, with central constants at anchors.
* In all these examples a valid presentation is part of the input. Every sampled instance is satisfiable. The extraction relies on checked trajectories and the independent masks. No conclusion on general polynomial-time decision or $\mathsf P$ versus $\mathsf{NP}$ follows.

# NEXP-completeness of attaining a group lower bound for integral tensor catalysts

A constant number of ladders suffices. Given a tensor and a binary rank budget, the decision is NEXP-hard even when a feasible catalyst within three times the budget is guaranteed. On the structured inputs with group data below the equality problem is NEXP-complete. Lower bounds permit arbitrary nonzero integral catalysts.

We use integral restriction as in [Ganz](https://hexagonmath.org/2612.03148v1) and the simultaneous cut lemma of [Products, Theorem 1](../IncidenceAndCatalystLaws/Products.md). The new step forces a compatible choice on every translated edge, even on an exponentially large torus. The hardness source is [Tobies, Corollary 3.3](https://www.cs.cmu.edu/afs/cs/project/jair/pub/volume12/tobies00a.pdf).

## 1. Saturation turns words into simultaneous constraints

Let $G$ be a finite abelian group given by binary cyclic orders, and $\pi:\mathbb Z^d\to G$ a homomorphism given on the basis. Each test $j$ has a nonempty explicit list $D_j\subseteq\{-1,0,1\}^d$ projecting to a single $g_j$. These directions generate $G$. We ask for an integral potential
$$
 P:G\to\mathbb Z^d,\qquad P(x+g_j)-P(x)\in D_j\quad(x\in G,\ \text{all }j). \tag{1}
$$

Choose a distinct pair of primes per coordinate and let $m$ be their squarefree product. Make one ladder per test, two unit paths with corresponding vertices joined by one rung per list entry $u$. Its weight has exponent pair $(1+u_i,1-u_i)$ at coordinate $i$. Identify one initial vertex on the first path of each ladder, leaving the rest separate. For this connected triangle-free graph put $r=|V|-1$ and
$$
 W=\sum_e w_e a_e\otimes b_e\otimes a_e
$$
with oriented endpoint differences in the zero-sum lattice and distinct middle basis vectors. Write $c$ for the least rational middle flattening rank of a nonzero integral tensor $C$ admitting an integral restriction by three linear maps
$$
 W\otimes C\longrightarrow m\Delta_r\otimes C
$$
with corresponding slots grouped and $\Delta_r$ the unit diagonal. Use infinity if infeasible.

**Theorem 1.** Always $c\ge |G|$. Equality holds exactly when (1) has a solution. Then a weighted diagonal catalyst suffices.

**Proof.** Cutting off each second path selects exactly its rungs. Their valuation increments $(u_i,-u_i)_i$ have total zero. By the simultaneous cut lemma a catalyst of cost $s$ supplies at most $s$ states with integral potentials and paths spelling every finite word of tests with the prescribed increments. Retain the first coordinate of each pair and project by $\pi$.

One finite walk from zero in the directed Cayley graph traverses every labelled edge, since positive sums reach every vertex by finiteness. Realize its word on the states. The projected walk is a translate of the chosen walk, so still traverses every edge. This proves the bound. At equality every group element has a unique state. Reading its retained potential gives (1) simultaneously for all edges.

Conversely take any finite nonempty state set with a permutation per test and potential changes along each permutation belonging to its list. Give each state a diagonal coefficient with exponents $(P_i,-P_i)_i$ translated by a common vector to make them nonnegative. In each state take all unit paths and one rung per ladder realizing the required increment. This is a spanning tree, whose differences form an integral basis by leaf elimination. Map the corresponding outer bases on that state to target positions indexed by unit edges and ladder names. At unit positions retain the state and at each rung apply its test permutation. These assignments are bijective. Project the middle slot onto the selected edges in each state and implement the same assignment, multiplying unit positions by $m$. Each chosen rung weight times the old coefficient equals $m$ times the new one. Use translations by $g_j$ for (1). $\square$

## 2. Encoding colors by differences

**Theorem 2.** Let $A$ be a finite abelian group with generating directions $h$. Suppose ternary increment lists projecting to these directions admit a simultaneous potential on $A$. Given a nonempty finite alphabet and directed relations $R_h$, existence of a labeling with $(t(x),t(x+h))\in R_h$ for all $x,h$ reduces to equality in Theorem 1 on $G=A\times\mathbb Z/3$ in polynomial size in lists, group description and alphabet.

**Proof.** Use one test $f$ for the last generator and tests $h,h+f$ per horizontal direction. Use given increments in old coordinates on both tests involving $h$, zero on $f$. Add markers
$$
 r=(1,0),\quad b=(0,1),\quad R=r,\quad M=b-r,\quad B=-b.
$$
Project markers by $(a,c)\mapsto a+2c$ modulo three, sending each capital marker to one. Add red and blue basis vectors $u_i,v_i$ per color ignored by projection. Independently of old coordinates allow these marker and color changes.

* Along $f$ allow $(R,u_i),(M,v_i-u_i),(B,-v_i)$ for any $i$.
* Along $h$ the marker is zero. Allow zero or a difference of two basis vectors in the same color block.
* Along $h+f$ allow $(R,u_i),(B,-v_i)$ for any $i$, and $(M,v_j-u_i)$ for $(i,j)\in R_h$.

Given a labeling use layers $(0,0),(r,u_{t(x)}),(b,v_{t(x)})$ with the old potential unchanged in all layers. This satisfies every test.

Conversely markers are constant across each layer by generation. Around a three-cycle each marker occurs once by zero sum. The color sum forces the same index $t(x)$ on its three edges. Across an $R$ edge the mixed test has only red coordinates. Subtracting the vertical edge at either end of the horizontal step shows that both incident layers have purely red horizontal changes. Similarly both layers incident with $B$ have purely blue changes. Their shared layer therefore has constant color potential, which we subtract.

In cyclic order $R,M,B$ the shared layer is the source of $R$. The others have values $u_{t(x)},v_{t(x)}$ as above. The mixed $M$ test imposes the relation. In order $R,B,M$ the shared layer is the target of $R$. The source of $R$ has value $-u_{t(x)}$ and the target of $B$ has value $-v_{t(x)}$. The mixed $M$ test imposes $(t(x+h),t(x))\in R_h$. Replacing $x$ by $-x$ recovers the required orientation simultaneously. $\square$

**Theorem 3.** On $A=(\mathbb Z/2^n)^2$ with coordinate steps one can also demand occurrence of some color in a designated nonempty subset. Six tests suffice with polynomial size in $n$ and alphabet size.

**Proof.** Project binary digits by place value per axis. A step allows any binary successor difference on its axis, zero elsewhere in the old coordinates. The low ones become zeros and the next zero becomes one, or all ones become zeros. Ordinary digits witness feasibility. In any solution each axis block depends only on that axis, since the other step and $f$ leave it fixed. In each period exactly one step uses the all-ones overflow. Indeed the integer place-value change is one except there, where it is $1-2^n$, and the sum vanishes.

Add the test $h_1+h_2+f$. Allow both successor lists together with the mixed marker rules for unrestricted relation, except when both overflow restrict the $R$ choice to the designated set. Both overflows coincide at one grid site by independence. In forward orientation the mixed $R$ records the color at the destination and in reverse orientation at the source by the normalized formulas above. Thus a designated color occurs. Conversely translate a valid labeling so a designated color occurs at the destination of simultaneous overflow for ordinary digits. The forward construction then works. $\square$

## 3. Feasibility and complexity

**Theorem 4.** Suppose an instance has a second system of lists for the same directions and projection with a known solution. In polynomial size one can preserve equality for the original instance while guaranteeing $c\le 3|G|$, doubling the test count.

**Proof.** Include each test and its reverse with negated list and direction, doing this in both systems. Add two coordinates ignored by the projection. Permit each original choice with extra increment zero, and each second-system choice with any extra increment among $r,b-r,-b$ of Theorem 2. At equality (1) holds. On any step followed by its specified reverse the two extra increments sum to zero. Each projects modulo three by the marker rule to zero or one, so both are zero. This forces the original system. Conversely extend an original solution by zeros. For feasibility use the second solution on three copies of the group with extra potentials $0,r,b$. Each test translates by its direction and cycles the copies forward, even for reverse tests. Apply the permutation construction of Theorem 1. $\square$

**Theorem 5.** Equality on the structured inputs of Theorem 1 is NEXP-complete, already for twelve tests, squarefree $m$, cube-free weights and $|G|\le c\le3|G|$. In particular deciding $c\le L$ for integral tensors with a binary budget is NEXP-hard under this feasibility promise with $L=|G|$. The same hardness holds if only weighted diagonal catalysts are allowed.

**Proof.** For membership guess the potential of (1) with value zero at the origin. Every coordinate is bounded in absolute value by $|G|-1$ by simple directed paths. Guess and check the full table in nondeterministic exponential time.

For hardness take the fixed domino system of Tobies, Corollary 3.3, on the square torus of side $2^{l+1}$ with prescribed nonempty initial row prefix of length $l$. Add a tag to each tile, either blank or an index from one to $l$. A numbered tag requires the corresponding tile of the word. Horizontally each tag below $l$ other than blank requires its successor. Keep all original adjacency rules and demand occurrence of tag one. Translating an occurrence gives precisely the desired prefix. Conversely tag just the prescribed segment. Theorem 3 now gives six tests. A second list system with all relations and all tags allowed as designated colors has the constant labeling solution with the usual digits. Apply Theorem 4. All lists are polynomial in $l$, including the simultaneous overflow test. The first $2d$ primes suffice for the final dimension $d$ and have polynomial construction cost by elementary sieving and the prime number theorem. Even dense output has polynomial bit length. The lower bound covers arbitrary catalysts and both upper constructions are diagonal. $\square$

This result concerns a binary budget. It gives no constant ratio gap at exponential budgets and makes no upper complexity claim for unrestricted tensor inputs.

In particular even on these promised tensors there is no polynomial-time verifier with polynomial-length certificates that is complete on yes instances and sound on no instances. Otherwise composing with the reduction would put NEXP in NP, contradicting the [nondeterministic time hierarchy](https://doi.org/10.1145/322047.322061). This concerns certificates for meeting the budget. The three-copy construction already certifies feasibility above it.

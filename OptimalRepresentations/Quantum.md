# Counting shortest product ensembles and shortest mixed-unitary ensembles

**Theorem.** From a Boolean formula $f$ one can construct, in polynomial time, a bipartite state and a mixed-unitary channel, each with an explicit shortest ensemble. In each case the exact number of shortest ensembles is

$$
1+\#\mathrm{SAT}(f).
$$

For the state we count ensembles of pure product states. For the channel we count ensembles of unitary conjugations. We allow complex vectors and unitaries, count unordered ensembles with their probabilities, and identify global phases. Repeated identical atoms can always be combined and are absent at minimum length.

The state is rational, real, supported on the symmetric subspace and invariant under either partial transpose. Every product atom in any ensemble has identical local factors with a binary representative. The channel has rational real Choi matrix. Every unitary in any ensemble is real orthogonal up to phase, and every shortest unitary ensemble has uniform weights. In both cases even the space of **all** representing measures on distinct atoms is affinely isomorphic to a fractional exact cover polytope.

The main step is a version of the simplex toggle argument for binary tensor counting over ordinary real probabilities. Pairing faces through a common vertex lets two nonnegativity inequalities impose an exact equality.

## A tripartite exact cover instance with a known solution

Add a selector bit to $f$ and accept if it is one and $f$ holds, or if it is zero and the original inputs are all zero. There is a known solution. Compile into exact-one clauses of three literals, treating NOT by complementing literals. For an AND output $z=x\land y$ use fresh $a,b,c$ and clauses

$$
(z,\neg x,a),\quad(z,\neg y,b),\quad(a,b,c).
$$

They give $a=x-z$, $b=y-z$ and $a+b\le1$ in ordinary integers, which determine the gate and its auxiliaries uniquely. Pin the final output $o$ by $(o,\neg o,\neg o)$, counting repeated positions separately. Constants may be pinned in the same way. Include a tautological clause $(x,\neg x,\neg o)$ for every variable so it occurs at least twice.

Use a disjoint cycle of length $2k$ for each variable having $k$ occurrences. The two classes of the bipartition of the cycles form the first two parts of the universe $V$. Clause vertices form the third part. The two alternating perfect matchings of a cycle encode the truth value. Assign each occurrence one edge from each matching bijectively. For each edge make a set of its endpoints, enlarged by the corresponding clause vertex exactly when that matching makes that literal true. Call the resulting family $E$. Each set has size two or three, with at most one element in each part. Exact covers are in bijection with satisfying assignments, because covering cycle vertices chooses a matching, and covering clause vertices enforces the exact-one tests.

Write

$$
P=\{t\in\mathbb R_{\ge0}^E\mid \sum_{e\ni i}t_e=1\text{ for all }i\in V\}.
$$

All coordinates are at most one. The sum of the coordinates is fixed at $K$, the size of the first part, since every set meets it once. We have a supplied integral point $t^0$.

## A real moment fibre

Enlarge each $e$ to a four-set $B_e$ using fresh private vertices. Add a common vertex $p$. Make a graph on the resulting labels by taking the union of the complete graphs on $S_e=B_e\cup\{p\}$. A clique avoiding private vertices has size at most four by tripartiteness. A clique containing a private vertex lies in that vertex's $S_e$. Hence the largest cliques are exactly the $S_e$, each of size five.

A probability distribution on cliques, including the empty clique, has squarefree moments $\Pr(A\subseteq C)$ through degree four. Use unnormalized masses $m_C$ first. For a clique $D$ avoiding $p$, write $D^+=D\cup\{p\}$ and $u_D=\sum_{e:D\subseteq B_e}t_e$. Define the following masses for $t\in P$.

* For $D$ empty or a singleton in $V$, give both $D,D^+$ mass zero.
* If $D$ is contained in no $B_e$, give both mass zero.
* Otherwise give $(D,D^+)$ masses $(1-u_D,u_D)$ for even $|D|$ and $(u_D,1-u_D)$ for odd $|D|$.

For the last rule $D$ is nonempty. If it contains a private vertex then $u_D=t_e$ for a unique $e$. Otherwise the cover equation at any of its vertices gives $u_D\le1$. Let $L$ be the number of pairs in the last rule. The total mass is $L$, independent of $t$, and $L>0$.

**Claim.** The distributions on cliques with the same moments through degree four as $m(t^0)/L$ are precisely $m(t)/L$ for $t\in P$.

For each $e$ take the signed vector on subcliques $C\subseteq S_e$ with entries $(-1)^{5-|C|}$, zero elsewhere. These vectors form a basis of the kernel of the degree-four moment map, including the constant coordinate. Each annihilates the tests by cancellation. Independence follows from the private size-five coordinates and completeness from the triangular unit-diagonal matrix on cliques of size at most four. Differences of the displayed masses are exactly the corresponding combinations with coefficients $t_e-t_e^0$, using the fixed cover sums and total at the exceptional pairs.

Conversely rescale a distribution in this fibre by $L$ and read $t_e$ at $S_e$. The signed expansion is forced. At each $i\in V$ the two masses at $\{i\},\{i,p\}$ are $\sum_{e\ni i}t_e-1$ and its negative. Nonnegativity gives the cover equation. Also $t_e\ge0$ by construction. This proves the claim.

Every distribution in the fibre uses at least $L$ atoms, with equality exactly at the integral points. Indeed each nonzero pair has total mass one before normalization, and the pair for $D=B_e$ detects any fractional $t_e$. At equality every occupied atom has probability $1/L$.

## A separable state with precisely this fibre

For each clique let $x_C=(1,\mathbf1_C)$ and $v_C=x_C\otimes x_C$. Define

$$
R=\sum_C m_C(t^0)v_Cv_C^*,\qquad \rho=R/\operatorname{Tr}R.
$$

These entries are the degree-four and lower moments by binary idempotence and the initial coordinate one. All such moments occur. The state has the symmetries in the theorem. Every product vector of a positive ensemble lies in the range, since vectors in the kernel are orthogonal to every summand. Identifying the range with a space of matrices, each matrix is symmetric and obeys $M_{ii}=M_{0i}$ and $M_{ij}=0$ for nonedges among graph vertices. A rank-one matrix here is a scalar times $xx^t$, even over the complex numbers. If $x_0=0$ then all $x_i^2=0$, impossible. After normalization $x_0=1$, the coordinates satisfy $x_i^2=x_i$ and the support forms a clique. Thus every possible product ray has the prescribed form.

Converting ensemble probabilities $w_C$ to unnormalized masses by $m_C=w_C\operatorname{Tr}R/\|v_C\|^2$ recovers exactly the fibre above. The converse follows by reversing this formula and taking traces. This is an affine bijection preserving support. In particular the supplied shortest product ensemble has explicit rational probabilities.

The same proof counts shortest positive sums of real fourth powers for the quartic $\sum_C m_C(t^0)(x_C^t z)^4$. Equality of quartics implies equality of symmetric coefficient tensors by the multinomial formula. Flattening into two pairs gives $R$ and forces every real summand onto the same rays. Here a term is a fourth power with positive coefficient, with rescaling absorbed in the coefficient.

## A mixed-unitary channel with precisely this fibre

For bits $\mathbf1_C(i)$ write $s_i=1-2\mathbf1_C(i)$. Set $a=3/5,b=4/5$. Construct a block diagonal orthogonal matrix $U_C$ with one scalar block $1$, one block for each vertex and one for each unordered pair $i<j$, respectively

$$
\begin{pmatrix}a&b s_i\\ b s_i&-a\end{pmatrix},
\qquad
\begin{pmatrix}a&b s_i\\ b s_j&-a s_i s_j\end{pmatrix}.
$$

Take the channel $\Phi(X)=\sum_C (m_C(t^0)/L) U_C X U_C^*$. Its unnormalized Choi matrix is the corresponding average of outer products of vectorized matrices. Indeed its entries are the coefficients $U_{ik}\overline{U_{jl}}$ averaged over the ensemble, obtained by evaluating on matrix units.

Every unitary in any ensemble lies in the complex span of the supplied matrices by the range argument. Normalize its scalar block to one by a global phase. The remaining blocks have the same linear pattern with parameters $s_i$ and formal pair parameters $y_{ij}$ in place of $s_i s_j$. The first blocks force $|s_i|=1$ by row norms and $\overline{s_i}=s_i$ by row orthogonality. In the second blocks row orthogonality gives $s_j=s_i\overline{y_{ij}}$, hence $y_{ij}=s_i s_j$. The linear identities $1-s_i-s_j+y_{ij}=0$ for nonedges persist from the supplied span. Thus the signs specify a clique and the unitary is exactly $U_C$ up to phase.

The matrix entries linearly span the functions $1,s_i,s_i s_j$ on cliques. Their pairwise products therefore span all squarefree moments through degree four, equivalently those of the original bits. Conversely every Choi entry is such a linear combination. Ensemble equality is precisely equality in the moment fibre. This proves the channel assertion, also giving an example with a rational Choi state having maximally mixed marginals and shortest ensembles of maximally entangled pure states.

## Counting consequences and scope

All graph sizes are polynomial and every clique can be listed in polynomial time since it has at most five elements. All entries and probabilities used to specify the instances have polynomial bit length. On these constructed families counting shortest ensembles is #P-complete under polynomial-time metric reductions. Indeed the number is $1+\#\mathrm{SAT}(f)$, and excluding the supplied ensemble gives a parsimonious reduction. Membership on the families can use the graph construction data, or just the state or channel together with the supplied ensemble length. For the state guess a sorted set of that many distinct binary rays $x_C$ with initial coordinate one, add the corresponding unnormalized outer products with unit masses, normalize by trace and compare. For the channel guess a sorted set of distinct sign patterns and test their uniform average. These polynomial tests define total #P functions agreeing with the counts on the stated families. No membership claim for arbitrary quantum inputs is needed.

Deciding whether a second shortest ensemble exists is therefore NP-hard even given the first. A polynomial-time deterministic approximation within any fixed multiplicative factor would decide satisfiability, by adjoining sufficiently many free input bits before the selector so the two approximation intervals are disjoint. This statement concerns ensemble counts. The instances themselves are explicitly separable or explicitly mixed-unitary.


## Hardness of the minimum itself with a feasible ensemble supplied

A related construction always supplies an ensemble, and attaining $L$ is now NP-hard. Start directly with a three-literal CNF. For each clause with literals $\ell_1,\ell_2,\ell_3$ introduce exact-one selectors $w_1,w_2,w_3$ and impose

$$
w_i\le\ell_i,\qquad w_i\le1-\ell_j \quad(j<i).
$$

An inequality $u\le v$ is the exact-one clause $(u,1-v,h)$ with a fresh slack bit $h$. Thus the first true literal is selected uniquely on Boolean solutions. Give every variable at least two occurrences by duplicating all clauses. There is a universal fractional solution with original inputs $1/2$, selectors $1/3$ and slacks $1/6$. On a cycle put the variable's value on every edge of its true matching and the complementary value on every other edge. This gives a rational point of $P$ since the clause sums are one. The moment proof works unchanged with this fractional reference point, and the explicit masses give a feasible ensemble for each object. Consequently the number of ensembles with exactly $L$ atoms equals the number of satisfying assignments, including zero.

One can amplify the additive gap. Repeat each exact-one clause $r\ge2$ times before making the cycles. In any fractional cover the edge values on a cycle necessarily alternate between a value and its complement, by the degree-two cover equations there. If the input is unsatisfiable some cycle must be fractional. It has at least $2r$ edges, all fractional. Each contributes a distinct pair at $D=B_e$ with both masses positive. Hence the optimum is at least $L+2r$ in the no case and equals $L$ in the yes case. For original formula size $n$, $L=O(nr)$ since each four-set contributes at most sixteen subsets. Choosing $r$ a sufficiently high fixed power of $n$ rules out deterministic polynomial-time additive error $L^{1-\epsilon}$ for every fixed $0<\epsilon<1$ unless P equals NP.

## A gap approaching six fifths

For every fixed $\gamma<6/5$ with $\gamma>1$, it is NP-hard to distinguish minimum length $L$ from minimum length at least $\gamma L$ for each of these three problems, even supplied a rational feasible ensemble. This statement uses a separate reduction for length alone.

Start with [Håstad, Some Optimal Inapproximability Results, Theorem 6.5](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/max3satl.pdf#page=37). For fixed sufficiently small $\epsilon>0$, it is NP-hard to distinguish satisfiable instances with $m$ clauses from those in which every assignment violates at least $(1/8-\epsilon)m$ clauses. Drop tautologies and duplicate literals within a clause, and propagate unit clauses to exhaustion. Each remaining clause has two or three distinct variables. Every assignment on the remaining variables extends using the forced values, so the same lower bound holds in the no case. Trivial terminal outcomes may be replaced by fixed examples, a single satisfiable binary clause for success or all four signed binary clauses on two variables for contradiction, resetting $m$ to the example size. In the latter case every assignment violates one clause.

Use only the exact-one test on each clause's selectors and the inequalities $w_i\le\ell_i$. No priority among true literals is needed. For a clause of size $k$ use $k$ selector positions and $k$ three-position tests. The cycle construction works unchanged with a two-position selector test. Replicate each test $r=2$ times. A feasible fractional assignment is given by inputs $1/2$, selectors $1/k$ and slacks $1/2-1/k$. Integral feasibility is exactly satisfiability. Drop unused variables.

Consider any fractional cover. Independently round every fractional input by a fair coin and keep integral inputs. Call a clause exposed if no literal is integrally true. In each exposed clause at least two selectors are fractional, since they sum to one and none can be one. At least two literals are therefore fractional. Such a clause fails after rounding with probability at most $1/4$, and unexposed clauses never fail. In the no case there are thus at least $(1/2-4\epsilon)m$ exposed clauses by expectation.

Each exposed clause gives at least six fractional positions before replication, two selectors each appearing twice and two literals in their inequality tests. Each fractional position after replication gives two fractional sets, one of size two and one of size three. For their respective four-sets $B_e$, at least twelve and eight subsets contain a private vertex. Each such subset is unique to the set, has $u_D=t_e$ strictly between zero and one and adds one atom beyond the baseline. Hence each fractional position costs at least twenty extra atoms.

There are at most $12rm$ positions after replication. Per position the size-two and size-three sets contribute at most thirteen and twelve pairs respectively to $L$, excluding the empty set and the original singletons. Consequently $L\le300rm$ and every no-case ensemble has length at least

$$
L+120r(1/2-4\epsilon)m\ \ge\ (6/5-8\epsilon/5)L.
$$

Taking $\epsilon$ sufficiently small proves the stated gap. This argument uses the same support count for product states, mixed-unitary channels and positive fourth powers.

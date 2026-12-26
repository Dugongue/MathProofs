# How hard is finite convergence in the NPA hierarchy?

For rational two-player games with private verifier coins let $c,t,u$ be the classical, finite-dimensional tensor and commuting values. Write $u_d$ for the full-word projective [Navascués–Pironio–Acín bound](https://arxiv.org/abs/0803.4290) at level $d$. We ask whether $u_d=u$ for some finite $d$. This is distinct from the existence of an optimal commuting strategy.

**Theorem.** Finite convergence is computably enumerable complete even on the promise $c=t=u=1/2$. In particular no computable function of description length bounds the first exact level over the converging instances of this promise.

More generally, on any specified list of $l\ge1$ possible rational commuting values, the problem is $(2l-1)$-c.e. For each $l$ the bound is sharp, with completeness on the list
$$
 r_i=\frac12-\frac{i}{192l},\qquad 0\le i<l,
$$
even with $c=t=r_{l-1}$. With a finite rational list supplied as input, the promise problem is complete for sets admitting a computable bound on the number of changes. For unrestricted games this gives hardness for every such set and a $\Sigma^0_2$ upper bound.

We use computable many-one reductions. A $k$-c.e. set has a computable approximation starting false and changing at most $k$ times on each input. Membership for a promise means that some set of the indicated class separates its two sides. These are informal proofs.

## Moments and a fixed obstruction

Use normalized moments through degree $2d$, positive on squares of degree-$d$ polynomials, with the measurement projection, orthogonality, completeness and inter-party commutation identities at the available degrees. These compact finite systems have decidable comparisons of their optima with rationals by real closed field decision. Boundedness follows by contractivity of projections on word vectors and Cauchy–Schwarz. Their optima decrease to $u$. We can omit levels below three.

Use the notation $\|P\psi\|^2=\langle P^*P\rangle$ for the moment seminorm. Conditioning by a Bob projection $B$ with $s=\langle B\rangle>0$ gives moments $\langle B(\cdot)B\rangle/s$ feasible one level lower. For $s=0$ the corresponding outcome vectors of degree at most three formed by applying joint projections to $B\psi$ have norm zero by contractivity. The square root of a weighted event probability satisfies the triangle inequality on such vectors by taking a direct sum over questions and outcomes, with square roots of the event weights. These facts also hold on actual commuting strategies. We use projection measurements, as permitted by local dilation with separate ancillas for each party. The unitary completions of the columns of square roots of effects can be taken with entries in the party's von Neumann algebra, preserving inter-party commutation.

Extra independent questions can be fixed and then averaged out, and outcomes merged by summing orthogonal projections. Independent systems can be played together at the same level by tensoring word vectors, interpreting a joint outcome as one outcome in each component and an ignored measurement as identity. The moment of a word is the product of its component moments. This preserves all the truncated identities. Thus publicly flagged mixtures average the bounds exactly at each level, as well as the actual values. Restricting to each flag proves the upper inequality and independent play gives the lower.

Use [Fanizza et al., Definition 4.1 and Theorem 4.4](https://arxiv.org/pdf/2510.04943#page=22) for the halting set. For each machine the resulting constraint game has loss $L$, a distinguished Bob variable with probability $D$ of answer $-1$, and a computable positive integer $C$. If the machine never halts, $D\le CL$ for every commuting strategy. If it halts, the tracial strategy in their Theorem 4.2 has $L=0$ and $D>0$. We can sample $D$ by asking Bob the identical variable question and Alice a dummy question.

Fix a nonhalting machine for which the truncated optimum of $D-4CL$ is positive at **every** level. Such a machine exists since otherwise the nonhalting set would be c.e. by searching for a level with optimum at most zero, a test that never succeeds on halting inputs. The signed objective is a rational linear form in the moments. The fixed game and constant can be hardwired into reductions. This uses the robust constraint inequality in addition to the existence of a nonconverging example.


## An anchor estimate

Alice reports an active flag $A$ along with her answers. Sometimes Bob receives a special anchor question asking for that flag. Use identical Alice question distributions in the anchor and main test. Write $B$ for Bob's active anchor projection, $p$ for the probability of Alice being active and $\delta$ for disagreement on the anchor. Then $s\le p+\delta$. Suppose a main-test game has value at most $9/16$, allowing extra independent pairs of questions as above. At finite level $d$ use its bound at level $d-1$ instead. Its success contribution restricted to active Alice is at most
$$
 \left(\sqrt{9s/16}+\sqrt{\delta}\right)^2
 \le 3s/4+4\delta\le 3p/4+19\delta/4.                     \tag{1}
$$
Indeed split $\psi=B\psi+(I-B)\psi$. On the first vector drop the active restriction and apply the value bound after conditioning. On the second, active mass is at most $\delta$. The event norm inequality gives (1). No simultaneous measurement of the anchor and Bob's test is used.

## Switching convergence without changing the optimum

Take a game $H$ with $u(H)=1$ or $u(H)\le1/2$. Draw its questions independently of a test of the fixed constraint system, the latter chosen equally between ordinary play for $L$ and the distinguished question for $D$. Alice sees both her questions and gives both answers and a flag. With probabilities $1/3$ each Bob receives the anchor, his constraint question alone, or his $H$ question alone. Bob gets no tag distinguishing the two constraint tests.

Let $D_a,L_a$ be the two conditional constraint events restricted to active Alice in their respective tests. Let $L_H$ be the probability of active Alice and failure in the $H$ round, conditional on that round. Define $R(H)$ with expected payoff
$$
 1/2+\frac{D_a-4CL_a-(12C+42)\delta-8L_H}{1000(C+1)} .
$$
This is a game by starting at payoff $1/2$ and multiplying the applicable signed event coefficient by the reciprocal of its sampling probability. Even the largest adjustment stays below $1/2$.

On each conditional constraint test the directional flag disagreement probabilities are at most $2\delta$. Denote the active contributions to $D,L$ on the unnormalized vector $B\psi$ by $D_B,L_B$. The event norm inequality in both directions gives
$$
 D_a\le2D_B+4\delta,\qquad L_B\le2L_a+4\delta .
$$
On a commuting strategy, ignoring Alice's flag on that vector can increase the loss by at most $2\delta$ and can only increase distinguished success. Thus $D_B\le C(L_B+2\delta)$, by the fixed obstruction after normalization and averaging away the extra question. Consequently $D_a\le4CL_a+(12C+4)\delta$. Always playing inactive attains the upper bound $1/2$ classically. Hence $c=t=u=1/2$.

If $u(H)\le1/2$, eventually $u_{d-1}(H)\le9/16$. By (1), $p-L_H\le3p/4+19\delta/4$, hence $D_a\le2p\le8L_H+38\delta$. At such a finite level the same payoff ceiling follows. If $u(H)=1$, take a perfect commuting strategy by compactness and combine it at each level with positive truncated score $D-4CL$ for the fixed system. Always play active with matching anchor. Both penalties $\delta,L_H$ vanish and the level bound strictly exceeds $1/2$.

[Lin's commuting-value reduction](https://arxiv.org/abs/2510.07162) gives $H_x$ of value one on nonhalting inputs and below one half on halting inputs. Thus $R(H_x)$ converges finitely exactly on halting. Under the promise $c=u$ one can search for equality with the computable classical optimum. This proves the first assertion, including the impossibility of a computable level bound, which would decide halting.


## A game that hides the obstruction until a value drops

Let $F$ be the fixed game of [Ji et al., Theorem 12.10](https://arxiv.org/pdf/2001.04383#page=196) with $t(F)\le1/2$ and $u(F)=1$. Form $G=F\land H_x$ by independently asking both and requiring both wins. Independent strategies give the product lower bound and ignoring either game gives the minimum upper bound, using shared randomness to generate the ignored pair. Thus $t(G)\le1/2$ and the high versus low commuting alternative for $H_x$ is preserved.

Take an independently chosen game $R$ of the preceding form. In $T(G,R)$ sample both question pairs. Alice answers both and supplies her flag. With probability $5/6$ Bob is asked the anchor and success means agreement. Otherwise he answers both games. On this test use the $G$ payoff if active and $3/4$ plus a quarter of the $R$ payoff otherwise. Put $q=5/6+(3/4+1/8)/6=47/48$.

Relative to always scoring the fallback rule on the test, the increment is at most the active success in $G$ minus $3p/4$. Whenever (1) applies this is at most $19\delta/4$, covered by the anchor penalty since $19/24<5/6$. Always playing inactive realizes the fallback optimum. In particular $c=t=q$. If $u(G)\le1/2$, then $u(T)=q$ and eventually
$$
 u_d(T)=5/6+(3/4+u_d(R)/4)/6.
$$
The lower bound uses inactive play, the upper bound uses (1) with $u_{d-1}(G)$ and unrestricted fallback at level $d$. Finite convergence is therefore equivalent to that of $R$. If $u(G)=1$, always playing active gives commuting value one and convergence is automatic since the bounds never exceed one.

## Counting changes

Order any promised list decreasingly. Start false and test at each stage whether the current bound, clamped below by the smallest listed value, equals a listed value. Each value is visited in at most one interval and the last cannot be left. Thus there are at most $2l-1$ changes, even off the promise. On the promise this decides finite convergence in the limit.

For hardness use the explicit list in the theorem. For an approximation starting false with at most $2l-1$ changes, take machines halting exactly when at least $j$ changes have occurred. Write $H_j$ for their Lin games, $R_j=R(H_j)$ and $G_j=F\land H_j$. Take a public mixture of
$$
 S_0=R_1,\qquad S_i=T(G_{2i},R_{2i+1})\quad(1\le i<l).
$$
Use weight $1/4$ on $S_0$ and $1/(4l)$ on each other component. Add a constant win with weight $1/2-1/8-(l-1)/(4l)$ and a constant loss with the remaining weight. All are positive. The commuting value starts at $1/2$ in the zero-change case and drops by $1/(192l)$ for each completed pair of changes. Both other values are fixed at $r_{l-1}$.

The component $S_0$ fails to converge finitely exactly for zero changes. Each later $S_i$ fails exactly for $2i$ changes. Since the excess over the limit is a positive weighted sum of nonnegative excesses, the mixture converges finitely exactly for odd final change count. This proves completeness.

For strictness against a smaller bound $k-1$, on index $e$ simulate the candidate approximation program $e$ on itself in order by bounded stages. Start false, adopt the opposite of each consecutive observed bit and freeze after $k$ switches. This defeats every total approximation with at most $k-1$ switches, even allowing either starting bit. Computable precomposition preserves the bound. With the list supplied, choose $l$ computably per input to cover its prescribed change bound. The upper and lower arguments are uniform in $l$. Finally unrestricted convergence is expressed by $\exists d\,\forall j\ge d,\ u_j=u_d$, with decidable finite-level comparisons. No unrestricted completeness claim is needed.

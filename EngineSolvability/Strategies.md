# The cost of an observation in an integer game

A hidden play is an integer vector. Each participant sees finitely many bits about that vector and must choose one of finitely many actions. Several constraints may involve the same action. We want one collection of response functions which works on **every** legal play.

## A sufficient rule and a finite obstruction

Use quantifier-free [linear integer formulas](Arithmetic.md) for legality, each signal and the condition for a particular tuple of actions to satisfy a rule. There is no bound on the integers. The participants may see incomparable, overlapping or identical selections of signals. For participant $i$ let $O_i$ be its ordered list of observed signals, $d_i$ its action count. For rule $e$ let $P_e$ be its participant list and put $U_e=\bigcup_{i\in P_e} O_i$.

**Theorem.** The following counts suffice to reduce the entire strategy problem to [finite constraints](Graphs.md).
$$
 V=\sum_i 2^{|O_i|},\qquad
 T=\sum_e 2^{|U_e|}\prod_{i\in P_e}d_i .
$$
The finite problem has $V$ variables. Exactly $T$ existential integer sentences specify all its relations, and the filled graph determines the number of local assignments before any of those sentences are solved. If no strategy exists, at most $T$ actual legal plays already prevent a strategy. These plays can be found effectively. If strategies exist the finite solution gives response tables, and the count of optima is the number of full tables, including choices on unreachable views.

**Proof.** Create one variable for each participant and each possible bit string it sees. Reuse the variable whenever that view recurs. For a rule $e$, a string $u$ on $U_e$ and an action tuple $a$, ask whether there exists a legal integer vector having that string and violating the payoff for $a$. Keep $a$ exactly when the answer is no. An impossible string imposes no restriction. Use one constraint for each pair $(e,u)$ on the variables selected by the projections of $u$. Their scopes and domain sizes are now known independently of arithmetic feasibility.

A strategy satisfies each resulting constraint because every forbidden tuple fails on some play. Conversely, evaluating a satisfying table on a play gives an allowed tuple for each rule, hence a correct response. In the losing case take one witness for each forbidden tuple and take their union. Any strategy on these plays would avoid every forbidden tuple, a contradiction. The witnesses can be obtained by repeated winning moves in each true existential sentence, using the projection argument in Arithmetic. The solver records replayable arithmetic certificates without listing large play coordinates.

## Format

The following game requires the two actions to have the same parity sum as the two hidden integers. Only the first participant has a signal.

~~~json
{
  "kind": "strategies", "variables": ["x", "y"], "legal": true,
  "signals": [["mod", {"x": 1}, 1, 2], ["mod", {"y": 1}, 1, 2]],
  "players": [{"sees": [0], "actions": 2}, {"sees": [], "actions": 2}],
  "rules": [{"players": [0, 1], "payoffs": [
    ["mod", {"x": 1, "y": 1}, 0, 2], ["mod", {"x": 1, "y": 1}, 1, 2],
    ["mod", {"x": 1, "y": 1}, 1, 2], ["mod", {"x": 1, "y": 1}, 0, 2]
  ]}]
}
~~~

Number participants, signals and actions from zero. Each rule lists payoffs in lexicographic order of its action tuple, last action fastest. The witness in the finite decision certificate concatenates the tables in participant order. Within a table the first observed bit is most significant. Empty observations give one constant choice. This game loses by fixing $x$ and changing the parity of $y$. Giving the second signal to either participant suffices. In the first case that participant computes the whole answer, and in the other each returns its own bit. For the latter game $V=4$, $T=16$ and the elimination order uses 22 local assignments. Without that signal the counts are 3, 8 and 10.

## All minimal ways to restore a strategy

Take one candidate for each missing pair (participant, signal). The query `frontier` returns every inclusion-minimal winning addition and every inclusion-maximal losing addition. It replays the certificates for the boundary cases. The proof uses monotonicity. An added observation can be ignored. Thus scanning subsets in increasing size can skip all supersets of an established win. Removing a recorded loss only when a larger loss is found preserves all maximal losses. This search can be exponential in the number of missing pairs.

Let $C$ denote the candidates, and take as edges the complements in $C$ of all maximal losing additions. A subset wins **if and only if** it hits every edge. Indeed a loss extends to some maximal loss, and conversely every subset of a loss loses. Thus the entire information requirement is a finite hypergraph. The always-winning case has no edges. An empty edge means that even all signals together do not suffice.

**Converse.** Every monotone access requirement on finitely many bits occurs already with one hidden integer, one participant and two actions. Write it in the edge form just described, with edges $E_1,\ldots,E_m$. Legal integers range from zero through $m$. Signal $i$ is true at $j>0$ exactly when $i\in E_j$, and false at zero. The required action is zero at zero and one elsewhere. Failing to hit $E_j$ makes zero and $j$ indistinguishable. Hitting every edge permits the Boolean OR of the visible signals. The function `from_edges` implements this construction, including the constant cases. Redundant supersets disappear on computing the boundary.

**Transfer to tensor catalysts.** In the nonconstant case let $\tau$ be the least number of extra observations that restore success. Applying the algebra construction of [Graphs](Graphs.md) to these edges gives a pair of multiplication tensors with exact rational catalyst dimension $2^\tau$ in each mode at every positive power. When observations can be acquired only in a subset $S$, the same equality uses the restricted minimum and localization at the corresponding vertex primes. Thus the loss boundary determines both a least information purchase and an exact tensor resource.

The program uses `work` equal to the number of integer queries plus the local assignment count. This excludes the work inside each integer test. Each such test has its own trace. Exact counts at these interfaces give no wall-clock guarantee.


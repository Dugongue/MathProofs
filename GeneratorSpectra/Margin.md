# Extracting the all-depth noise margin without a supplied certificate

Fix a compact rational semialgebraic carrier $K$ in finite dimension with maximum norm, finitely many constant symbols and a fixed finite list of total semialgebraic operations with rational descriptions. A semialgebraic root test returns zero or one. At each node of a finite expression tree an adversary may change the result by at most $\delta$ inside $K$, independently at every occurrence, including leaves and the root. All trees are allowed. The nominal evaluation is deterministic.

Write $\rho$ for the infimum of tolerances at which **some** finite tree has two executions with opposite observations. Assume at least one constant and a nonconstant observation. Otherwise the trivial cases can be removed. The diameter of $K$ is an upper bound. Stability at the exact infimum is deliberately left open.

**Margin theorem.** Given any positive rational $\eta$, one can enclose $\rho$ in an interval of length at most $\eta$ by a finite mathematical construction. A cover by $m$ nonempty semialgebraic cells of diameter at most $\eta$ gives a single finite minimax calculation on $m^2$ ordered pairs. Any instability found with slack has a witness tree of height at most $m^2$ and a shared syntax description of at most $m^2$ nodes. Thus a positive uniform noise margin can be certified without guessing its size first. There is no claimed running-time bound polynomial in the precision bits.

## Pair transitions

Use a finite cover by small rational boxes intersected with $K$. Overlaps are harmless. At a constant symbol $a$, the cost of an output cell $B$ is $\inf_{z\in B}\|z-a\|$. At gate $f$ with input cells $B_i$ and output cell $B$, use the cost
$$
 \inf_{x_i\in B_i,\ z\in B} \|z-f(x_1,\ldots,x_r)\|.
$$
Use infima because the graph of a semialgebraic operation need not be closed. All these values are effectively real algebraic by real closed field quantifier elimination: a lower bound and arbitrarily close values above it give a first-order definition of the infimum.

Use two copies of the cells but **one common symbol** at each node. A paired transition takes the maximum of the two costs, with separate choices of arguments in the two copies. A root pair is bad if its two cells contain points with opposite observations. This is another semialgebraic test. Requiring a common symbol and pairing the corresponding children ensures that both runs refer to exactly the same expression.

The cost of a paired derivation is the maximum transition cost anywhere in it. Let $v$ be the minimum cost of a derivation ending in a bad pair. Take the distinct transition costs in increasing order. At any candidate value close the paired states under all transitions costing at most that value, starting with the constant pairs. The first threshold reaching a bad pair is $v$. There are finitely many costs, and the diameter threshold suffices. Each state needs just one derivation when it first appears. Recording its transition into earlier states gives the height and shared description bounds. Unfolding this description permits independent perturbations at repeated occurrences. It does not impose equality of their numerical states.

## Why the error does not accumulate

Every pair of actual executions on one tree at tolerance $\delta$ supplies such a derivation by choosing cells containing their states. Hence $v\le\rho$.

Conversely take a minimum derivation and prescribe opposite-answer points in its root cells. At any node with a prescribed output point, choose witnesses for its transition within $\epsilon>0$ of the local infimum. Use the selected child points as prescriptions for the children. Changing the locally selected output to the prescribed output costs at most the cell diameter. Thus the actual error at **that node** is at most $v+\eta+\epsilon$, independently of the tree height. The same argument applies to constants. Induction down the tree builds the two runs. It is essential that each child has only one parent in the unfolded expression. No Lipschitz bound or repeated error summation occurs.

Therefore
$$
 v\le\rho\le v+\eta.
$$
At any tolerance strictly above the upper endpoint the recorded tree admits opposite answers. Below the lower endpoint all trees are stable. One can also test with transitions defined by actual existential feasibility at a rational threshold instead of infima. That version either certifies stability at the threshold or gives a conflicting tree at threshold plus the cell diameter.

## From margin to classification

Take successively finer covers. If $\rho>0$, eventually $v>0$. Pick a rational noise budget strictly between zero and $v$. Choose a sufficiently fine semialgebraic grid with one algebraic representative per nonempty cell. Round every operation at this grid and form the finite [observable quotient](Contexts.md). By [uniform robustness](Robust.md) this is the exact quotient of the original observed language. Apply [the pair-transport tests](Recovery.md) or the general preservation tests. Thus the extraction step terminates for every positive-margin library of this form. At zero margin the refinement need not certify positivity, and a positive margin by itself does not force the resulting finite algebra into one of the complete classification cases.

This is a theorem about discrete compositions with adversarial error after each operation. It does not assert that a continuously evolving flow admits such a decomposition. It also does not apply unchanged to a directed acyclic circuit in which all consumers must share one perturbed value.

# A finite variational formula for universal deterministic rounding

Suppose there are finitely many sites $i$, each with a finite nonempty output alphabet $A_i$. A local input is any probability law $p\in\Delta(A_i)$. A deterministic rule at site $i$ must choose a letter $f_i(p)$ in its support. We allow arbitrary rules, with no continuity assumption.

Each of finitely many tests $e$ has a nonempty scope $I_e$ of distinct sites, a forbidden output relation $B_e\subseteq\prod_{i\in I_e}A_i$, and a real cost table $C_e$ on the same product. Write $F_e((p_i))$ for the expectation of $C_e$ under the independent laws. A family of rules works at threshold $t$ if, for every test and every choice of input laws,

$$
F_e((p_i))\le t\quad\Longrightarrow\quad (f_i(p_i))_{i\in I_e}\notin B_e.
$$

Assume at least one forbidden relation is nonempty. The costs need not be indicators of the forbidden relations.

## The formula

Choose one law $z_{i,U}\in\Delta(U)$ for each site and every nonempty subset $U\subseteq A_i$. All choices are simultaneous across the tests. Define

$$
\Gamma=\max_{(z_{i,U})}\ 
\min_{\substack{e,\ (U_i)_{i\in I_e}\\
(\prod_i U_i)\cap B_e\ne\varnothing}}
F_e\big((z_{i,U_i})_{i\in I_e}\big).
$$

**Theorem.** For every $t<\Gamma$ there exist rules working universally. For every $t>\Gamma$ there is a finite collection of local input laws on which no rules work. Thus $\Gamma$ is exactly the supremum of feasible thresholds. It is the optimum of a finite system of polynomial inequalities. For rational tables the value is real algebraic by elimination of real quantifiers.

The proof uses only that each cost is affine separately in the site laws. The threshold case $t=\Gamma$ requires attention to ties. Both possibilities occur for unanimity tests in [ManySites.md](ManySites.md).

## From the finite data to rules on entire simplices

Compactness gives an optimizing family of center laws. For $t<\Gamma$ perturb each center toward the uniform law on its own face by a sufficiently small amount. Now every center is interior to its face, and all the tested expectations in the formula remain strictly above $t$.

Triangulate each simplex recursively. A vertex stays itself. On each higher face cone its already triangulated boundary to its chosen interior center. Every simplex of the resulting subdivision has vertices indexed by a chain of nonempty supports under inclusion.

For an input $p$ take the unique subdivision simplex containing it in relative interior, and choose any fixed letter of the smallest set in its chain. This letter belongs to the support of every center in its barycentric representation, hence also to the support of $p$.

Suppose a forbidden tuple were obtained. For every choice of one contributing center at each participating site, the product of its supports contains that forbidden tuple. Therefore the expected cost at those centers is strictly above $t$. By separate affinity the actual expected cost is a convex combination of these center costs, hence is also above $t$. This proves sufficiency with one rule per site for all tests simultaneously.

## From a finite obstruction to the converse

Let $L=1+\max_e\max |C_e|$ and $r=\max_e |I_e|$. For $t>\Gamma$ choose $\delta>0$ with $rL\delta<t-\Gamma$. Take the finite vertex sets of subdivisions of all site simplices of $\ell^1$ mesh less than $\delta$. Suppose there were compatible support-preserving choices on these vertices.

On every face $U$ at every site the support condition is a Sperner labeling. As in [Rounding.md](Rounding.md), choose a small simplex displaying all letters of $U$ and take one of its vertices as $z_{i,U}$. By the variational formula some test and supports with a forbidden tuple in their product have cost at most $\Gamma$ at these representatives. In the chosen small simplex at each site select the vertex carrying the required letter of that forbidden tuple. Each law changes in $\ell^1$ by less than $\delta$. Replacing one site at a time changes the expected cost by less than $rL\delta$ altogether, by the bound on the tables. Thus the chosen vertices have cost below $t$ and forbidden outputs, a contradiction.

## Interpretation and reuse

The same data also solve the strict input convention. If a rule must be correct only at $F_e<t$, the endpoint follows when the optimizing centers are interior on their faces, by using the same subdivision proof with weak inequalities on center costs. For the non-strict input convention the argument above leaves only the endpoint open in general.

For multiple budgets one can put the same test into the list with different cost tables, subtract local target levels from those tables and apply the formula to a common additive slack. Crucially one retains a single center per site and support throughout. Optimizing separate tests with unrelated centers would lose the requirement that the same local conversion work in every use.

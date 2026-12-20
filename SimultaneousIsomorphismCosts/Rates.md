# Adaptive observation with hard budgets and lists of answers

## 1. Model and result

A finite nonempty set $X$ of worlds and a finite answer alphabet $A$ are given. There is a finite menu of deterministic questions with finite reply sets. Question costs are vectors in $\mathbb R_+^p$. The loss of answer $a$ in world $x$ is a finite vector $d(x,a)\in\mathbb R_+^s$. Every world admits an answer of loss zero in all components simultaneously.

On $n$ copies allow every input in $X^n$. Questions address one coordinate, with arbitrary adaptive interleaving. Every path of a deterministic decision tree must cost at most $B$ componentwise. Each leaf supplies a list of answer tuples. For every input reaching the leaf some tuple on the list must have total loss at most $D$ componentwise. Let $L_n(B,D)$ be the minimum worst-case list size. The choice of a successful tuple is existential. There is no promise that it can be selected from the transcript alone.

Here is a one-copy formula accurate to a polynomial factor, uniformly over **all** caps. All logarithms used for information are binary. For a nonempty set $S\subseteq X$ and $\mu\in\mathbb R_+^s$ put
$$
 h_\mu(S)=-\log_2 \max_{q\in\Delta(A)}\min_{x\in S}
                       \sum_a q_a\,2^{-\mu\cdot d(x,a)} .
$$
By choosing a uniform mixture of one perfect answer per world we have $0\le h_\mu(S)\le H=\log_2|X|$.

Use the finite collection $\mathcal T$ of one-copy trees with no output requirement. Include immediate stopping. Prune impossible branches and questions constant on the current residual set. Such questions can be omitted in any strategy at no cost. Each surviving question strictly reduces the residual set on every branch. Write $c_\ell,S_\ell$ for path cost and residual set at leaf $\ell$.

For $\lambda\ge0$ and any finitely supported probability distribution $\nu$ on nonnegative loss prices define
$$
 F(\lambda,\nu)=\min_{T\in\mathcal T}\max_{\ell\in T}
      \bigl(\lambda\cdot c_\ell+\mathbb E_{\mu\sim\nu}h_\mu(S_\ell)\bigr),
$$
$$
 R(b,\delta)=\sup_{\lambda,\nu}
 \bigl(F(\lambda,\nu)-\lambda\cdot b-(\mathbb E_\nu\mu)\cdot\delta\bigr).
 \tag{1}
$$

**Theorem 1.** For a constant $C$ depending only on the finite task, for all $n\ge1$ and nonnegative $B,D$,
$$
 nR(B/n,D/n)\le\log_2 L_n(B,D)
              \le nR(B/n,D/n)+C\log_2(n+1).
 \tag{2}
$$
A sequential strategy achieves the upper bound. Its tree for the next copy may depend on previous transcripts. For zero loss the fractional list optimum has an additive constant error in logarithms. If correct answers are unique and loss must be zero, the same constant-error statement holds for actual lists.

For the zero-one loss of giving an unacceptable answer, a single price $\mu$ suffices in (1), as proved in §6. Arbitrary vector losses can instead be handled by the mixtures in (1). The distribution there is a dual variable, not randomness in the observer.

The proof combines a conditional type argument with a boundedness game on one-copy trees. For context on exact deterministic direct sums see [Jain, Klauck and Santha](https://arxiv.org/abs/1004.0105), and on boundedness games with vector moves see [Le Roux, Pauly and Raskin](https://arxiv.org/abs/1609.07048). The finite argument below gives a uniform bound on the number of observations that must be modified to enforce hard caps.

## 2. Lists on one rectangle

Every transcript leaves a rectangle $\prod_{i=1}^n S_i$, since a question restricts just one coordinate. For that rectangle define
$$
 J(D)=\sup_{\mu\ge0}\left(\sum_i h_\mu(S_i)-\mu\cdot D\right).
$$
The logarithm of its minimum covering list lies between $J(D)$ and $J(D)+O(\log(n+1))$, with a constant depending only on the task.

For the lower bound fix $\mu$. The finite minimax theorem gives in each coordinate a distribution on $S_i$ under which each answer has expected weight $2^{-\mu\cdot d}$ at most $2^{-h_\mu(S_i)}$. Multiply the distributions. For any one tuple the probability of meeting all caps is at most $2^{\mu\cdot D-\sum_i h_\mu(S_i)}$, by the weight bound. Sum over the list.

For the upper bound group the coordinates by residual set $S$, with multiplicities $n_S$, and then partition the input words by their empirical distributions $p_S$ in each group. The number of types is polynomial in $n$ since the task is fixed. Omit empty groups.

For a given type minimize
$$
 \sum_S n_S I_{p_S}(X;A)
 \quad\text{subject to}\quad
 \sum_S n_S\,\mathbb E_{p_SW_S}d(X,A)\le D
 \tag{3}
$$
over conditional distributions $W_S(a\mid x)$. Here mutual information is evaluated under the joint law $p_SW_S$. This minimum is at most $J(D)$. Indeed the Lagrange dual for price $\mu$ has separate terms
$$
 \min_W\{I_p+\mathbb E_{pW}\mu\cdot d\}
   =\min_{q\in\Delta(A)}
      \sum_x p_x\left[-\log_2\sum_a q_a2^{-\mu\cdot d(x,a)}\right]
   \le h_\mu(S).
$$
For the identity, replace $I_p$ by the minimum over $q$ of the average relative entropy of the rows of $W$ to $q$. Subtraction of $I_p$ leaves the relative entropy of the output marginal to $q$. Minimizing each row then gives the normalized weights $q_a2^{-\mu\cdot d(x,a)}$. The inequality follows by choosing a maximizing $q$ in the definition of $h_\mu$. Strong duality with caps $D+\epsilon\mathbf1$ holds by convexity of mutual information in the channel and strict feasibility from the zero-loss answers. Let $\epsilon$ decrease to zero. Compactness and continuity give the original minimum, and the dual upper bound $J(D)$ holds throughout.

Turn the joint distributions in (3) into integer counts. For each input row round all counts down and put the remaining units in one zero-loss answer. This preserves row sums and cannot increase any loss. Each count changes by a bounded amount. In the entropy formulas each term $u\log_2 u$, with $0\log_2 0=0$, changes by at most $O(\log(n+1))$ under a bounded change of an integer or real count in $[0,n]$. There are boundedly many terms, so the rounded objective is at most $J(D)+O(\log(n+1))$.

Independently in each group draw an output word uniformly from the prescribed output type. For any fixed input of the given type, the chance of the prescribed joint counts is
$$
 \prod_S
 \frac{\prod_x \binom{n_{S,x}}{(n_{S,x,a})_a}}
      {\binom{n_S}{(n_{S,a})_a}} .
$$
The multinomial entropy bounds, or Stirling's formula, bound this below by $2^{-J(D)}(n+1)^{-O(1)}$. These joint counts meet the caps. Taking the reciprocal of this lower bound times $1+n\ln |X|$, rounded up, independent trials covers the type with positive probability by a union bound. Fix such a list and unite the lists over all types. This proves the rectangle assertion.

## 3. Adaptive lower bound

Fix $\lambda,\nu$ and write $g(S)=\mathbb E_\nu h_\mu(S)$. Let $F_S$ be the one-copy value beginning at $S$ for these prices. Immediate stopping gives $F_S\le g(S)$. For a question of cost $c$, some feasible child $S'$ satisfies
$$
                      F_{S'}\ge F_S-\lambda\cdot c.
$$
Otherwise grafting optimal child trees would improve the value. The inequality also holds for a constant question.

Answer every question in its own coordinate by this rule. There is a path on which $\sum_i g(S_i)\ge nF(\lambda,\nu)-\lambda\cdot B$. The rectangle lower bound dominates its average over $\nu$. Subtracting $(\mathbb E_\nu\mu)\cdot D$ and optimizing proves the first inequality of (2).

## 4. A bounded remainder for sequential play

Put $b=B/n$, $\delta=D/n$, $R=R(b,\delta)$. Associate to a leaf the pair consisting of its cost and its residual set. Call a distribution on leaves good when
$$
     \mathbb E c\le b,\qquad
     \mathbb E h_\mu(S)\le R+\mu\cdot\delta
                       \quad\text{for every }\mu\ge0.
     \tag{4}
$$

**Lemma.** Choose one leaf from each tree, arbitrarily. The chosen leaves support a good distribution.

**Proof.** Otherwise by compactness finitely many inequalities already fail jointly. Separate the convex hull of the corresponding violation vectors from the nonpositive orthant. A nonnegative weighted sum is strictly positive on every chosen leaf. There must be a positive total weight on the $h$ inequalities because of the immediate-stop tree. Normalize this weight to one. The remaining weights give $\lambda$, and the normalized weights of the $h$ inequalities give $\nu$. On every tree the chosen leaf would then exceed $R+\lambda\cdot b+(\mathbb E_\nu\mu)\cdot\delta$ for the scalarized payoff, contradicting (1). $\square$

Keep a nonnegative real counter for each tree-leaf pair, initially zero. Let $M$ be the number of these pairs. Before each step some tree has all its counters below one. Play that tree on a fresh coordinate and increment the realized leaf by one. While every tree has a counter at least one, select such a leaf per tree and subtract the good distribution supplied by the lemma from the selected counters. No counter becomes negative, and every subtraction removes one unit. Thus the loop terminates. Each counter always stays below two, since a tree is played only when all its counters are below one.

Consequently after $n$ plays the empirical multiset of realized leaves, counted with total mass $n$, is the sum of good distributions and a nonnegative remainder of mass below $2M$. The observer uses real weights only for bookkeeping. No input is randomized or divided. For the resulting path, with $c_j^{\max}$ the largest one-copy path cost in resource $j$,
$$
 \sum_i c_{ij}\le B_j+2M c_j^{\max},\qquad
 \sum_i h_\mu(S_i)\le nR+\mu\cdot D+2MH
                           \quad\text{for every }\mu .
 \tag{5}
$$
The estimates hold regardless of which leaves are realized, uniformly over all targets and prices.

## 5. Exact caps

Simulate this strategy, keeping the actual remaining budgets. If a question cannot be paid for, abandon that coordinate and complete its simulated path by any feasible continuation. Continue planning with the simulated leaf. The actual residual set on the abandoned coordinate is the one at abandonment. The simulation is deterministic after fixing choices of continuations.

Assign each abandonment to a component $j$ that could not pay for the refused question. Ignore components on which all questions are free. Let $\epsilon_j>0$ be the smallest positive cost in that component. At the first abandonment assigned to $j$, more than $B_j-c_j^{\max}$ has already been paid in that component. Every abandonment assigned to $j$ adds at least $\epsilon_j$ to the simulated cost beyond those payments. By (5) there are at most $(2M+1)c_j^{\max}/\epsilon_j$ such abandonments. Thus only a task-dependent constant number of coordinates change, each raising $h_\mu$ by at most $H$ simultaneously for all $\mu$.

The adjusted rectangle has $J(D)\le nR+O(1)$ on every actual path. Section 2 proves (2).

For zero loss let $\mu$ tend to infinity in every component. The weights converge to the indicator of zero loss. The limiting $h_\infty(S)$ is the binary logarithm of the fractional cover number of $S$ by valid answers, by normalizing fractional covers. Fractional covers multiply on products by multiplying primal weights and, for the reverse inequality, multiplying dual weights. Thus (5) and the abandonment bound give an additive constant error for fractional lists. When each world has exactly one valid answer, a leaf needs precisely the product of the numbers of possible answers per coordinate, which already equals that fractional bound.

## 6. Errors and the zero-loss endpoint

For the loss indicator of an invalid answer put $p_S=2^{-h_\infty(S)}$. Then
$$
 h_\mu(S)=-\log_2\bigl(p_S+(1-p_S)2^{-\mu}\bigr).
$$
It is increasing and concave in the scalar $\mu$. Jensen's inequality consequently permits replacing $\nu$ by the point mass at its mean in (1), without decreasing the objective. At zero allowed loss, even for vector losses, a single limiting price suffices because $h_\mu\le h_\infty$ and there are finitely many residual sets.

With one resource and zero loss, the rate vanishes precisely when a one-copy tree can always return one valid answer within budget $b$. Such a tree gives the upper implication directly. If none exists at any price, every tree has some positive terminal ambiguity, so price zero gives a positive lower bound. Otherwise let $v$ be the optimal worst-case exact cost. For small positive $\lambda$ all inexact trees lose to an exact tree, by finiteness and the positive gap in terminal ambiguity. The scalarized value is then $\lambda v$, proving positivity whenever $b<v$.

All constants and all conclusions concern this finite model. The set of one-copy trees may be enormous. The bounds do not assert a polynomial-time method for choosing trees or computing an optimal distribution.

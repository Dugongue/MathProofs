# Parallel parity halving with limited cat advice

For bounded-error **relations** in the unitary model we obtain

$$
 \mathsf{QNC}^0\ \subsetneq\ \mathsf{QNC}^0/\mathrm{cat}
 \subsetneq\ \mathsf{QNC}^0/\mathrm{qpoly}.
$$

Here the middle class receives **one** cat as in the [Complexity Zoo entry](https://complexityzoo.net/Complexity_Zoo%3AQ). Every additional independent cat strictly increases the power of any fixed number of cats. This concerns simultaneous output constraints and gives no such hierarchy for a single decision bit.

The problem and upper circuit are from Watts, Kothari, Schaeffer and Tal, [Exponential separation between shallow quantum circuits and unbounded fan-in shallow classical circuits](https://arxiv.org/abs/1906.08890), Sections 2 and 4.1. Their introduction already identifies the single-instance distinction. Our focus is a quantitative lower bound against quantum circuits including the step from one cat to two.

## Model and bound

A depth $D$ circuit uses disjoint gates of arity at most $b\ge2$ in each layer. Each classical input bit occupies one computational-basis wire. There is no free input replication, intermediate classical control or postprocessing of measured outputs. Allow arbitrary product ancillas, nonuniform gates and shared classical randomness. A cat of length $m$ is $(|0^m\rangle+|1^m\rangle)/\sqrt2$.

There are $r$ blocks of $n$ bits each of even weight. Output one string per block whose parity is half the corresponding input weight modulo two. Output lengths may vary by block but are fixed before seeing the input. Take independent uniform even inputs. Set $\eta=2^{-n/(2b^{4D})}$.

**Theorem.** With $k$ independent cats of arbitrary lengths the probability of satisfying all the blocks is at most

$$
 \min\{1,\ 2^{k-r}(1+2\eta)^r\}.
$$

For fixed depth allowing controlled phase and Hadamard layers, $0\le k\le r$ and $r$ polynomial in $n$, this is tight up to a factor tending to one. With $r$ cats success is exact.


## A matrix element bound

Fix the classical randomness. First take pure product ancillas $|a\rangle$ only. For a nonempty subset $J$ of blocks let $Z_J$ be the product of Pauli $Z$ on all their output wires, and put $V=U^\dagger Z_J U$ for the circuit $U$. This is Hermitian and implemented by depth $2D$ with an extra layer of one-wire phases.

Fix all inputs outside $J$, including them in $a$. On the $s=n|J|$ remaining wires take any diagonal product $T$ of phase gates $\operatorname{diag}(1,\pm i)$. We claim

$$
 \left|2^{-s}\sum_x T_{xx}\langle x,a|V|x,a\rangle\right|
 \le 2^{-s/(2b^{4D})}.
$$

Let $|\Phi\rangle$ be $s$ independent Bell pairs between these inputs and fresh reference wires. Apply $V$ on the original wires only, producing $|\psi\rangle$ from $|\Phi\rangle|a\rangle$. The displayed expression is the absolute overlap with $(I\otimes T^\dagger)|\Phi\rangle|a\rangle$ where the phase acts on the references. **The overlap with the opposite phase has the same absolute value** since every diagonal expectation is real. The two targets are orthogonal locally on each Bell pair, with local vectors $(|00\rangle\pm i|11\rangle)/\sqrt2$.

Choose at least $s/b^{4D}$ output pairs with disjoint backward cones, treating each original Bell pair as one input site. Each cone meets at most $b^{2D}$ sites. The untouched reference adds no new site since the input wire lies in its own structural cone, taking all incident wires of each gate as dependencies. Each site feeds at most $b^{2D}$ such pairs. Greedy deletion removes at most $b^{4D}$ candidates per choice. On the selected pairs the reduced state of $\psi$ factors, by pulling back arbitrary local observables to disjoint sites of a product state.

Write $p_j,q_j$ for the two local target probabilities at each selected pair. Then $p_j+q_j\le1$. The common absolute overlap squared is at most each of $\prod_j p_j$ and $\prod_j q_j$, since we may omit the other target projections, including the ancilla projection. Their geometric mean is at most $2^{-m}$ for $m$ selected pairs. This proves the claim without assuming that the ancillas return cleanly.


## All blocks at once

On block $j$ put $W_j=(-1)^{|y_j|+|x_j|/2}$. The expected product for $J$, after fixing the other inputs, is the mean of the diagonal expectation of $V$ times the target signs. Replace each even-input average with an unrestricted average weighted by

$$
 2\,\mathbf1_{\{|x_j|\ {\rm even}\}}\,i^{|x_j|}
 =i^{|x_j|}+(-i)^{|x_j|}.
$$

Each of the $2^{|J|}$ terms is a matrix element of the preceding form. The absolute correlation is at most $(2\eta)^{|J|}$. Expanding the success indicator $\prod_j(1+W_j)/2$ now gives the bound with $k=0$. Convexity includes mixtures of product preparations.

Let $\sigma$ be the result of independently dephasing each cat into its two classical branches. The initial cat density matrix is bounded above in positive semidefinite order by $2^k\sigma$, since $\sigma$ is the normalized projection on the branch span. Success is a positive linear functional of the initial density matrix, giving the stated bound even for gates coupling different blocks and cats.

More generally, if the advice density matrix is dominated by $K$ times a separable state, replace $2^k$ by $K$. For a normalized vector expressed as a sum of unit product vectors with coefficients $c_i$, one may take $K=(\sum_i |c_i|)^2$ by weighted Cauchy–Schwarz, using the mixture with weights proportional to $|c_i|$. Thus high success forces a lower bound on every such decomposition.

## Attainment and separation

For each of $k\le r$ blocks apply the phase $\operatorname{diag}(1,i)$ to each corresponding cat qubit controlled by its input bit. The relative phase becomes $i^{|x_j|}$. Hadamards and measurement yield exactly the required parity. If cats have the full input length, leave surplus qubits unphased but include their Hadamard outcomes in the same block output. Use independent fair parity guesses on other blocks, attaining $2^{k-r}$. Output lengths equal to the total input length per block suffice.

For each fixed $k$ take $r=k+1$. Success with $k$ cats is at most $1/2+o(1)$ on the stated distribution, whereas $k+1$ suffice exactly. Allow arbitrary outputs off the promise and at unused lengths to obtain total relations. The case $k=1$ separates the single-cat class from polynomial quantum advice. Even at growing $r$ polynomial in $n$, success at least $2/3$ requires at least $r$ independent cats for all sufficiently large $n$ in this model. Preparing the cats by binary trees also puts each fixed separating relation in logarithmic quantum depth.

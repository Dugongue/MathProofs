# The cost of approaching a sharp constant on three graphs

Let a fixed two-stack machine accept a nonempty prefix-free language B of nonempty binary words by halting, running forever otherwise. Write T(w) for its number of steps from the designated entry of the simulation below until first halt. Set

$$
a=\sum_{w\in B}2^{-|w|},\qquad
R(s)=\sum_{w\in B,\ |w|+T(w)>s}2^{-|w|}.
$$

**Theorem.** There are three connected simple graphs $G_0,G_1,G_2$ of the same order and size. For a finite simple host of order N let $t_i$ be their homomorphism densities. Among hosts with $t_0>0$ and $D=\log_2(t_2/t_0)>0$, the sharp supremum of

$$
Q=\frac{\log_2(t_0/t_1)}{D}
$$

is a. Moreover the following bounds hold for all sufficiently large integers s with a constant C depending on the template.

* Every host with $(\log_2 N)/D\le 2^s/C$ has $a-Q\ge R(s)/2$.
* Some host with $(\log_2 N)/D\le C(s+1)^C 2^{2s}$ has $a-Q=R(s)$.

The lower bound uses a normalized size. A bound for N alone does not follow when D can be arbitrarily small. Equivalently the least nonnegative real x for which $t_0^{1+x}\le t_1 t_2^x$ universally is a. The same threshold holds on graphons by continuity for positive exponents.

In particular a single triple can have a noncomputable sharp exponent. Even at exponent **one**, convergence in this normalized budget can be forced to be as slow as any prescribed computable schedule. The analogous conclusions below hold for linear ranks over every field and for almost-entropic vectors.

## Sources and contribution

The exact compiler for the entropy constant is Ruiyang Chen's [Universal linear images of entropy and rank cones](https://arxiv.org/pdf/2612.24922), Lemmas 2–3 and Theorem 12, abbreviated U. The balanced query and graph construction is Chen's [Undecidability of bag query containment and unconditional linear information inequalities](https://arxiv.org/pdf/2612.24918), §§7–8, abbreviated G. For context see Lund and Xu, [Entropy cones as exposed faces of graph homomorphism profiles](https://hexagonmath.org/2612.02152v1). We use G directly because we need size control on finite hosts. The argument retains the execution cost of a whole tail of accepted words in U, then transfers both bounds through a common distribution in G. It does not require an effective approximation algorithm for the entropy cone.

## The linear estimate

Use the template in the proof of U, Theorem 12, before converting to individual premises. Use bits for entropy. Let F be the sum of the six frame entropies, $e=4096\Delta$ the scaled nonnegative defect, Z the empty load potential and $\Psi$ the empty return potential. Define integer forms
$$
P=Z-106e,\qquad D_*=\Psi+3e.
$$
For every nonnegative integer s we claim
$$
 P\le (a-R(s))D_*+2^{-s}R(s)F. \tag{1}
$$
This holds on the almost-entropic cone and every closed linear rank cone.

Here are the details of the refinement. In the finite common extension of U, expand the load recurrence to depth m. The relation $4L_w=L_{w0}+L_{w1}+4J_w$ has absolute error at most $16(|w|+2)e$ before dividing by four. Thus the entry potentials $J_w$ have weights $4^{-|w|}$ for $|w|<m$, with remainder at most $2^{-m}F$ and error at most $96e$ by summing the geometric series. For accepted words with $|w|+T(w)\le s$ use the shared return estimate $J_w\le 2^{|w|}D_*$. For every other accepted word use U (3) at its actual execution length,
$$
J_w\le 2^{-T(w)}F+(|w|+4)e.
$$
For nonhalting words use the same inequality at a common arbitrary horizon H. The total further error is at most $e\sum_{n\ge0}2^{-n}(n+4)=10e$. The nonhalting frame contribution is at most $2^{1-H}F$. The remaining long computations contribute at most $2^{-s}R(s)F$ since $4^{-|w|}2^{-T(w)}\le 2^{-|w|-s}$. For fixed m only finitely many paths are needed, so a common interval exists, regardless of whether we can recognize the accepted words. Let H and m tend to infinity. This proves (1) and it passes to conic combinations and limits by linearity. In particular $P\le aD_*$.

Conversely take the finite nonempty set of all accepted words with $|w|+T(w)\le s$. The shared-return model of U gives $e=0$, $D_*=3c$ and $P=3c(a-R(s))$, with c a common multiple of the required powers of four. Its binary linear distribution has joint entropy at most
$$
 C_1(s+1)^{C_1} 2^{2s}c. \tag{2}
$$
Indeed there are fewer than $2^{s+1}$ words. Each contributes at most $c2^s$ roots per execution level by doubling from $c2^{|w|}$. There are at most s steps. Its proper prefixes need at most $c2^s$ return roots each, even if counted repeatedly. Its contribution to each ancestor load is at most $c2^{|w|}$ by the backward recurrence in U. The bounded number of intermediate arithmetic controls per node uses fixed sums and copies of those multiplicities. Each root carries only $O(s+1)$ stack digits. All variables are linear readouts of the six frames of U, Lemma 2. This proves (2), also bounding F up to a constant. The same basis construction works over every field. Thus (1) and (2) already give the two budget estimates for $P/D_*$ with budget $F/D_*$.

## The host budget

Apply G §§7–8 to the two forms $-P,D_*$. Duplicate each variable into a pair, substitute the pair for the old variable, then apply the linear balancing operator of G §7. Write $E_1,E_2$ for the results. Write $E_F$ for the same operation on F. Balancing preserves every universally valid nonnegative linear combination in the sense that if the original combined form is valid, so is its balanced version. This holds for real coefficients by the same coloring estimate of G, which uses their absolute values. In particular $E_2\ge0$. Also $E_F$ is at most six times joint entropy, because the corrections for a sum of frame entropies subtract nonnegative conditional entropies.

The construction uses a common base query and one query per balanced form. Use only $E_1,E_2$ for this step. G needs no prescribed number of forms, since its common block includes the union of all positive auxiliary relations and pads to the maximum block count. Its seven-color encoding and common rigid anchor give three connected graphs of equal order and size. For each assignment b of the anchor, write $q_j(b)$ for the corresponding extension counts. When $q_0(b)>0$, G (G2) gives one law $X_b$ on assignments to the common row with
$$
\log_2(q_j(b)/q_0(b))\ge E_j(X_b),\quad j=1,2.
$$
In particular both counts are positive. Each coordinate is a host vertex, so with d coordinates its joint entropy is at most $d\log_2 N$. Average with weights proportional to $q_0(b)$. By concavity of log, ignoring extra nonnegative counts on zero-base assignments, each left average is at most $\log_2(t_j/t_0)$. Thus $D\ge0$ and applying the balanced version of (1) gives
$$
\log_2(t_0/t_1)\le (a-R(s))D+6d\,2^{-s}R(s)\log_2 N.
$$
Taking s to infinity proves the claimed inequality even at $D=0$. Dividing when $D>0$ proves the lower bound on the deficit with $C\ge12d$.

For the reverse direction duplicate the binary linear model by identical pairs. Every balancing correction vanishes. It is quasi-uniform, so the support database of G §7 attains equality in both logarithmic comparisons. The typed graph and anchors of G §8 preserve both ratios exactly since the common multiplier cancels. Each relation has at most $2^{H_{\rm joint}}$ tuples, and each used alphabet has at most this size. The fixed graph encoding adds a bounded number of vertices per tuple and a fixed anchor. Hence $\log_2 N\le H_{\rm joint}+O(1)$. Here $D=3c$. Equation (2) gives the asserted budget, and the ratio is exactly $a-R(s)$. This completes the proof.

## Consequences

Every left-computably-enumerable real in $(0,1]$ occurs. Approximate it from below by increasing dyadic rationals starting at zero, subdivide each new half-open interval into finitely many dyadic cells and enumerate their binary names. Split the whole unit interval if necessary. Disjointness ensures prefix freedom. For a concrete noncomputable value take words consisting of $2n+1$ ones followed by zero for halting indices n starting at zero. Each weight exceeds the whole tail by a factor of three, so a computable sum would decide halting successively.

For any prescribed total computable integer function g, accept exactly $1^n0$ for $n\ge0$, delaying acceptance beyond $g(n)+n$ machine steps (take g nonnegative). Then $a=1$. At normalized budget $2^{g(n)}$ and all sufficiently large n, use $s=g(n)+n$ in the lower estimate. The deficit is at least $2^{-n-2}$. The triple depends on g. Here the graphs vary with the proposed schedule.

These are written deductions from the cited constructions. They do not assert priority.

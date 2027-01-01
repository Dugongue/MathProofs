# Symmetric VNP witnesses for IPS certificates over every field

We answer the last question of [Dawar, Grädel, Kullmann and Pago, §7](https://arxiv.org/pdf/2504.16820#page=16) about a symmetric counterpart of the [Grochow–Pitassi VNP certificate](https://arxiv.org/pdf/1404.3820#page=27).

Use the Boolean-sum definition of symmetric VNP with a joint action on visible and witness variables, as in [Depth Hierarchies for Symmetric Algebraic Circuits, Definition 7.1](https://arxiv.org/pdf/2611.23541#page=19), replacing the matrix action by the action of the CNF symmetry group. We require polynomial **total** formula size for the summand, which in particular bounds its gate orbits. For this purpose formulas allow unbounded fan-in and we count occurrences. All degrees and sizes are polynomial in the encoding length of the instance over each fixed field.

**Theorem.** Every unsatisfiable CNF has an IPS certificate of the form

$$
C(X,Y)=\sum_{a\in\{0,1\}^n} H(X,Y,a)
$$

where $H$ has a symmetric polynomial-size constant-depth arithmetic formula. There is just one witness bit per propositional variable. The formula respects every variable permutation preserving the clause set, acting on witness bits in the same way and permuting placeholders by clauses. In characteristic zero the certificate is linear in the placeholders. In characteristic $p>0$ it is multilinear in them. Neither construction needs the Boolean axioms as generators.

Assume clauses are sets of literals and discard tautologies, setting their placeholder contributions to zero. This convention is equivariant. There are $m\ge1$ remaining clauses. For each $i$ put

$$
b_i=a_i x_i+(1-a_i)(1-x_i),\qquad W=\prod_i b_i .
$$

For each clause $j$ let $V_j$ be its set of variables. Write $f_j(X)$ for the violation monomial in literals, using $x_i$ for a negated literal and $1-x_i$ for a positive literal. Thus $\delta_j=f_j(a)$ is its violation bit. Define

$$
R_j=\delta_j Y_j\prod_{i\notin V_j} b_i .
$$

At every Boolean witness $a$, after substituting $Y=f(X)$ we have $R_j=\delta_j W$. This is an identity in the unrestricted polynomial variables $X$. When a clause is violated its missing factors in the product are exactly $f_j(X)$.

## Characteristic zero

Take a univariate polynomial $L$ of degree at most $m-1$ with $L(s)=1/s$ for $s=1,\ldots,m$. Use

$$
H=L\left(\sum_j\delta_j\right)\sum_j R_j .
$$

At zero placeholders the summand vanishes. Under the axiom substitution every assignment has a positive number of violations, so the summand becomes $W$. Summation gives $\prod_i(x_i+1-x_i)=1$. This works also for characteristic greater than $m$.

## Positive characteristic

Choose the least power $q$ of $p$ with $q\ge m$. Use the summand

$$
H=W^q-W^{q-m}\prod_{j=1}^m(W-R_j).
$$

At zero placeholders the two terms cancel identically. At $Y=f(X)$ every Boolean witness has some violated clause, making one factor zero. Therefore

$$
C(X,f(X))=\sum_a W(X,a)^q=
\left(\sum_a W(X,a)\right)^q=1
$$

by Frobenius. This avoids division even if every assignment violates a multiple of $p$ clauses. The product uses each placeholder only once.

## Size, symmetry and consequences

For $m\ge2$ the power used above satisfies $q<pm$. For $m=1$ take $q=1$. Expand powers by repeated copies under a single multiplication gate. In characteristic zero evaluate $L$ by its monomials, using at most $O(m^2)$ copies of the sum of violation bits. Copying every subformula separately is still polynomial in size and gives constant depth. Relabeling the clause, variable and incidence indices carries each occurrence to the corresponding occurrence with the same outer copy index. The arbitrary scalar coefficients of $L$ are independent of these indices. Hence the action extends to formula automorphisms. Even the expanded certificate has a symmetric circuit by taking the sum over all assignments, though this last circuit can be exponentially large.

Consequently a superpolynomial lower bound against symmetric IPS for an unsatisfiable CNF family separates this Boolean-sum class from polynomial-total-size symmetric circuits for the same group actions. This implication concerns the circuit size of the certificate itself. The theorem supplies small formulas for its summand. The linear variant works in characteristic zero, while in positive characteristic the [fixed point criterion](PlaceholderDegree.md) explains exactly when linearity is possible without a size restriction.

For example, take disjoint contradictory pairs $(x_i),(\neg x_i)$ for $1\le i\le p^e$ with all index permutations. The all-zero assignment and a transitive cyclic $p$-group give a lower bound $p^e$ on placeholder degree. The symmetric certificate $\prod_i(Y_{i,+}+Y_{i,-})$ attains it, since each substituted factor is one. Thus even width one permits unbounded optimal placeholder degree alongside linear formula size.

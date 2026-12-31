# Multilinear Ramsey bounds over arbitrary fields

Let $F$ be a multilinear map of $d\ge 2$ variables with values in $W$. All spaces are finite dimensional over a field $K$. Take $s,t\ge d$.

* For alternating $F$ on $V^d$, put $n=\dim V$. A complete $t$-space is a subspace $U$ of dimension $t$ on which $\bigwedge^d U\to W$ is injective. An isotropic $s$-space is an $s$-space on which the map vanishes. Use exterior powers as quotients, including in small characteristic.
* For general $F$ on $V_1\times\cdots\times V_d$, put $n=\min_i\dim V_i$. A complete box of side $t$ consists of subspaces $U_i$ of dimension $t$ on which $\bigotimes_i U_i\to W$ is injective. An isotropic box of side $s$ is defined by vanishing on the product.

The two parameters we use are

$$
(D,B)=
\begin{cases}
(\binom td,\binom{s-1}{d-1}) & \text{alternating},\\
(t^d,s^{d-1}) & \text{general}.
\end{cases}
$$

**Theorem.** Either there is a complete space or box of size $t$, or there is an isotropic one of size $s$, under the following sufficient bounds.

Over a finite field of order $q$, take $n\ge s+DB$ in the alternating case and $n\ge s+DB+\lceil\log_q d\rceil$ in the general case.

Over an infinite field the respective bounds are

$$
n\ge s+\sum_{a=1}^d \binom da
\left(\binom{t-d+a}{a}-1\right)\binom{s-1}{a-1},
\qquad
n\ge s+\sum_{a=1}^d\binom da(t^a-1)s^{a-1}.
$$

Thus both Ramsey numbers have order $\Theta_d(s^{d-1}t^d)$ as $s,t$ grow, uniformly over all fields, including imperfect fields.

[Qiao, §5](https://arxiv.org/pdf/2007.12820) posed the alternating Ramsey problem. [Chen and Ye, Theorem 1.5, Proposition 1.6 and Corollary 6.8](https://arxiv.org/pdf/2510.27387) established existence, an alternating lower bound and several sharp-order cases. See also their rank comparisons for [infinite](https://arxiv.org/abs/2605.04859) and [finite](https://arxiv.org/abs/2611.30721) fields. Here we give direct bounds with explicit coefficients. The infinite-field proof also bounds partition rank by completeness regardless of the field's imperfection.

## Failure of completeness

Choose a list of $t$ vectors in $V$, or one list of $t$ in each $V_i$. Make $D$ columns in $W$ by evaluating $F$ on all increasing $d$-subsets of the list, or all choices of one vector per list. Independent columns imply independent lists. Indeed, a nontrivial dependence within a list would give a column relation by multilinearity, fixing $d-1$ other indices avoiding a chosen nonzero coefficient in the alternating case. Independent columns thus certify completeness.

Assume there is no complete space or box of size $t$. Every choice of lists gives dependent columns.

## Finite fields

Let $\rho$ be the probability that $F$ vanishes on inputs sampled uniformly and independently. Write $L_j=(q^j-1)/(q-1)$.

**Claim.** $\rho\ge 1/L_D$.

There are $L_D$ possible relations up to scale. On random lists some fixed relation holds with probability at least $1/L_D$. Normalize one coefficient to one and condition on all entries except the $d$ vectors in this column. The equation has top term $F$ plus terms missing at least one variable. For each variable in turn, discard all terms independent of it. For fixed other inputs, an affine linear equation has at most as many solutions as its homogeneous part. Each discard thus weakly increases the zero probability. Only $F$ remains, proving the claim.

**Correlation observation.** Two systems of multilinear zero equations on independent uniform vectors have joint probability at least the product of their probabilities. Each equation may involve its own subset of vectors and must be homogeneous linear in each vector used. First give the systems independent copies of their common inputs. Identify corresponding copies one pair at a time. Conditional on every other input, the permitted sets for the two copies are subspaces or empty. The density of an intersection of subspaces is at least the product of the densities by the dimension formula. Average at each identification.

In the alternating case let $P_j$ be the probability that $j$ random vectors span an isotropic space. Appending the last vector and imposing the $B$ new equations one at a time gives

$$
P_s\ge P_{s-1}\rho^B.
$$

For a fixed projective linear relation on the $s$ vectors, its joint probability with isotropy is $q^{-n}P_{s-1}$. Solve for one vector and use the fact that the other $s-1$ span the same space. The probability of dependence and isotropy is at most $L_s q^{-n}P_{s-1}$. Since $L_s<q^s$ and $\rho\ge q^{-D}$, the stated dimension leaves positive probability for an independent isotropic list.

In the general case let $P$ be the probability that all evaluations on $d$ lists of size $s$ vanish. Write $P_i$ for the analogous probability with list $i$ shortened by one. Again $P\ge P_i\rho^B$ for each $i$. By the same linear relation argument the probability of vanishing with some dependent list is at most

$$
\sum_i L_s q^{-\dim V_i}P_i \le d L_s q^{-n}\rho^{-B} P<P.
$$

All these probabilities of vanishing are positive since the lists can be zero. This finishes the finite-field proof.

## Infinite fields

Use independent indeterminates for the coordinates of all lists. All minors of order $D$ vanish identically by infinitude of $K$. Over the rational function field, express one column as a linear combination of the others,

$$
F_{I_0}(x)=\sum_{J\ne I_0} c_J(x) F_J(x).
$$

Choose a point $x$ over $K$ avoiding the finitely many denominator zeros. Number the entries of the distinguished column from $1$ to $d$ in evaluation order. Perturb these entries only, replacing entry $i$ by $x_i+z_i h_i$ with independent scalar variables $z_i$. Extract the coefficient of $z_1\cdots z_d$ in the power series at zero. On the left we obtain $F(h_1,\ldots,h_d)$.

Each term on the right is a scalar multilinear form in $(h_i)_{i\in A}$ from $c_J$ times a $W$-valued multilinear form in the remaining directions from $F_J$. Indeed, the squarefree coefficient for $A$ in a rational function is multilinear in those directions by formal expansion of the reciprocal of a series with nonzero constant term. No factorial division is needed. Column $J$ must contain every distinguished entry outside $A$, so $A$ is nonempty. For fixed $A$ of size $a$ the number of possible $J$ is at most

$$
M_a=
\begin{cases}
\binom{t-d+a}{a}-1 & \text{alternating},\\
t^a-1 & \text{general}.
\end{cases}
$$

The subtraction omits $I_0$. Pairing the output with a dual variable gives a partition-rank decomposition of the associated $(d+1)$-tensor into at most $\sum_a\binom da M_a$ terms. Each term splits off the nonempty block $A$, and the other block contains at least the dual variable.

For alternating $F$, choose $s$ independent vectors successively. Require each scalar factor of arity $a$ to vanish on every increasing $a$-tuple of chosen vectors, using the order of its argument indices. Each factor costs at most $\binom{s-1}{a-1}$ linear equations at each step since the new vector occurs last. The stated dimension leaves a common kernel of dimension at least $s$. Choose the next vector outside the earlier span. Then $F$ vanishes on increasing $d$-tuples and hence on the whole span by alternation.

For general $F$, build the lists one space at a time. Require each scalar factor to vanish on its whole product of lists. When its last involved space is reached, impose at most $s^{a-1}$ linear equations on that space, one per choice from the earlier lists. The common kernel has dimension at least $s$, as needed.

**Tensor consequence.** For a tensor of order $d+1$ denoted by $T$ over an infinite field with subrank $r$,

$$
\operatorname{PR}(T)\le (r+2)^d-2^d.
$$

View the last factor as output. A complete box of side $r+1$ would give a diagonal restriction of size $r+1$ by sending its independent outputs to the corresponding basis vectors on diagonal indices and to zero elsewhere. Set $t=r+1$ in the general decomposition, valid for every $t\ge 1$, and use the binomial theorem.

## Lower bounds

Take all input dimensions equal to $n$, with $s,t$ sufficiently large in terms of $d$. Use an output of dimension $D-1$, excluding completeness. For fixed candidate isotropic spaces the zero condition imposes $(D-1)E$ independent linear equations on the map, with $E=\binom sd$ or $s^d$ respectively, by extension of a basis. Write $b=1$ or $d$ for the number of lists. If $bns<(D-1)E$, a map avoiding every candidate exists.

Over finite fields this follows by a union bound over at most $q^{bns}$ choices of ordered bases. Over infinite fields the incidence of maps and full-rank lists has dimension at most the dimension of the map space plus $bns-(D-1)E$, as seen on pivot charts by solving the independent linear equations. Its projection lies in a proper algebraic subset, which cannot contain all rational points of affine space over an infinite field. Taking $n$ just below the displayed threshold proves the asserted order in both settings.

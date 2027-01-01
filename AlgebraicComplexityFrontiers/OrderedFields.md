# The field boundary for VNP-complete ordered IPS certificates

[Grochow and Pitassi, Question 7.8](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=42) asks about the complexity degrees realized by their ordered certificates. We use p-projections, meaning substitution of variables by variables or field constants with polynomial reindexing. We extend the [construction over fields with more than two elements](../SymmetryAndCounting/ClauseOrder.md).

**Theorem.**

1. Over a field $K$, there exist polynomial-size CNF families with VNP-complete ordered certificates under p-projections **if and only if** $|K|>2$. Over $\mathbb F_2$ even a particular family in VP cannot be a projection of any such certificates. The exclusion works for affine linear substitutions too.
2. There is a single family of minimally unsatisfiable CNFs of width at most three with two orders giving **strictly different** p-projection degrees over every field. The easier order has a polynomial-size sum of products of literals. The harder one is VNP-complete for $|K|>2$.
3. Over every field, including $\mathbb F_2$, one coefficient in one auxiliary indeterminate after projection of the harder order gives the directed Hamiltonian cycle polynomial up to a sign. The sign can be made positive by padding. This coefficient operation is stronger than projection over $\mathbb F_2$.

All polynomial identities concern formal polynomials. The negative result in part 1 does not assert a separation under arbitrary oracle circuits.

## Ordered certificates

For a bit $a$ let $b(a,x)$ equal $x$ for one and $1-x$ for zero. If $C$ is a clause on distinct variables, let $f_C$ be the product of these factors on its unique falsifying local assignment. For an unsatisfiable ordered list the [Grochow–Pitassi construction](https://arxiv.org/pdf/1404.3820#page=28) is

$$
G(X,Y)=\sum_C Y_C\sum_{a\,\mid\, C\ {\rm first\ false\ at}\ a}
\prod_{i\notin\operatorname{var}(C)} b(a_i,X_i).
\tag{1}
$$

Substituting $Y_C=f_C$ completes each weight, giving one by the partition of all assignments. The first-failure test on bits is a polynomial-size product of the earlier satisfaction indicators and the present violation indicator, so (1) is in VNP. An unconstrained bit sums out with weight one.

## The two-element obstruction

On bit inputs the coefficient of $Y_C$ in (1) is exactly a Boolean CNF test. Force the variables of $C$ to their falsifying bits and check all preceding clauses on the resulting input. Indeed just one assignment with those fixed bits can have weight one. This argument applies also when the list repeats a clause. Thus over $\mathbb F_2$ the function of $G$ on bits is a sum modulo two of clause-list tests times the corresponding placeholder inputs.

We give details of the [Razborov–Smolensky approximation method](https://www.cs.toronto.edu/~yuvalf/Smolensky.pdf) in this setting. Suppose there are $M$ clauses. On any fixed input, OR of any number of bits $b_j$ can be approximated by

$$
1-\prod_{h=1}^t \left(1-\sum_j r_{hj}b_j\right)
$$

with independent uniform binary $r_{hj}$. It is exact on the zero vector and errs with probability $2^{-t}$ otherwise. Complementing gives the analogous bound for AND. Apply this first to the clauses of the tests, then to their conjunctions. With the same parameter $t$ at both levels the total error at a given input is at most $(M^2+M)2^{-t}$ by a union bound. One can count failures of the second-level polynomials on the true intermediate bits. The final multiplication and sum are exact. Consequently for $t=\lceil\log_2(16(M+1)^2)\rceil$ any affine substitution in $G$ admits a polynomial of degree at most $t^2+1$ agreeing on at least $15/16$ of the input cube, by averaging. With width bounded by $w$ the bottom clauses can be evaluated exactly, giving degree $wt+1$ instead.

Take $N=2k+1$ and let $B_N$ be the multilinear representative of strict majority. It lies in VP over $\mathbb F_2$, since it is the sum of coefficients of $T^{k+1},\ldots,T^N$ in

$$
\prod_{i=1}^N(1-x_i+T x_i).
$$

All coefficients are obtained by the successive product recurrence with $O(N^2)$ gates.

If a polynomial $P$ of degree $d\le k$ agrees with majority outside an error set $E$, then

$$
|E|\ \ge\ \sum_{j=0}^{k-d}\binom Nj.
$$

Otherwise a nonzero multilinear polynomial $Q$ of degree at most $k-d$ vanishes on $E$ by dimension. Multilinearize $PQ$ on the cube. It has degree at most $k$ and vanishes on every input of weight at most $k$. Hence it vanishes everywhere by triangular evaluation on subsets. On the upper half, $Q$ now vanishes as well, since there either $P=1$ or $Q=0$. Complementing all coordinates and using the same triangularity forces $Q=0$. This proves the inequality.

The largest binomial coefficient is $O(2^N/\sqrt N)$ by Stirling's formula. Thus error at most $2^N/16$ requires $d=\Omega(\sqrt N)$. An affine substitution giving $B_N$ therefore needs $M\ge 2^{\Omega(N^{1/4})}$ clauses, or $2^{\Omega(\sqrt N)}$ for bounded width. This excludes VNP-completeness under p-projections over $\mathbb F_2$. It also gives a negative answer to universal degree realization under these projections over this field. Even the degree of $B_N$ cannot occur, since equivalence would in particular require a projection onto $B_N$.

## One family with two orders

Start with a list of clauses $B$ of widths one or two, each on distinct variables. We describe its contents below. For each clause $C_j$ introduce a new selector $r_j$ and the block

$$
D_j=(\neg r_j\vee C_j),\qquad
E_{j,\ell}=(\neg r_j\vee\neg\ell)\quad(\ell\text{ a literal of }C_j).
$$

For a fresh selector $r_0$ add the unit $\neg r_0$. If there are $m$ blocks, append the chain

$$
(r_0\vee t_1),\qquad
(\neg t_j\vee r_j\vee t_{j+1})\quad(1\le j<m),\qquad
(\neg t_m\vee r_m).
$$

This is minimally unsatisfiable. Every block forces its selector off, while the chain requires some selector on. Deleting a block clause permits just that selector on, by making all its literals false for a deleted $D_j$ or just the corresponding literal true for a deleted $E_{j,\ell}$. The unit deletion permits just $r_0$ on. With $r_j$ alone on take $t_i$ true exactly for $i\le j$. Deleting a chain clause permits all selectors off and a transition from true to false at the deleted clause.

The easy order puts the unit first, then entire blocks with $D_j$ first in each, then the chain left to right. Every placeholder coefficient in (1) is a product of literals or zero. Indeed passing earlier complete blocks just forces their selectors off. Failure of $D_j$ fixes the variables of that clause. Failure of $E_{j,\ell}$ forces $\ell$ true, so $D_j$ passes, and the preceding $E$ clauses in that block force their literals false. For a first failure in the chain, all selectors are off and the preceding chain variables are forced true. In each case omit the failing clause's weights and sum out the remaining free variables. Denote the resulting family by $G^{\rm easy}$.

In the hard order put all $D_j$ first in the specified list order, followed by the unit, then all remaining clauses. Set all polynomial variables $r_j$ for $j>0$ to one. The unit coefficient is then the weighted satisfying sum of $B$. The coefficient for a $D_j$ is the weighted sum for the earlier $B$ clauses with the variables of $C_j$ fixed to falsify it and their weights omitted. Use separate variables in the following parts of $B$, indexed by $n\ge3$.

### Products of literals and the reverse reduction

The first part has $n$ groups. Group $a$ consists of

$$
(\neg s_a\vee u_{aj}),\quad(\neg s_a\vee\neg v_{aj})
\quad(1\le j\le n),
\qquad \neg s_a\ \text{last}.
$$

Set each polynomial input $s_a$ to zero. A complete group sums to one, since the switch is then off. For the $D$ corresponding to the last clause of group $a$, its coefficient instead forces the switch on and omits its weight. The result is $\prod_j u_{aj}(1-v_{aj})$. Keep only these placeholders. Specializing them and the inputs in these products realizes any sum of at most $n$ products with at most $n$ positive and $n$ negative literals each and one variable or scalar multiplier. Pad missing factors with ones and unused multipliers with zeros. Consequently $G^{\rm easy}\le_p G^{\rm hard}$ by a polynomial increase of the index, since the easy formula has the indicated form.

### A rank witness for strictness

Include $n$ independent conflicts $(\neg x_i\vee\neg y_i)$ next. With the unit placeholder one and all others zero, setting the switches off and all later parts to satisfying bit assignments projects the hard family to

$$
\prod_{i=1}^n(1-x_i y_i).
$$

Its matrix of coefficients on squarefree monomials with rows indexed by subsets of the $x$ variables and columns by subsets of the $y$ variables is diagonal of rank $2^n$. Every projection of an easy summand is a product of univariate factors, hence separates across this partition and has matrix rank at most one. A polynomially reindexed easy family cannot project to this witness. This proves strictness over every field, including fields where a minus sign equals a plus sign.

## Hamiltonian cycles and coefficient extraction

For the remaining part of $B$ use $n$ cyclic layers of candidates for directed arcs $(i,j)$ on $[n]$ with $i\ne j$, requiring $i=1$ in layer one. Give each candidate a bit $a$, and impose pairwise conflicts between candidates in the same layer, with the same tail, or in consecutive layers with the head of the earlier arc different from the tail of the next. For each candidate add $(\neg a\vee u_a)$ on a fresh bit. In each layer add two extra bits conflicting with each other and with every candidate there, and a further bit conflicting with every candidate there but unrestricted otherwise. Finally add a separate conflict on two fresh bits. The all-zero assignment satisfies this part.

Keep just the unit coefficient as before and neutralize the independent conflicts and the first groups by setting their inputs to zero. Send $u_a$ to the variable $X_{ij}$ for the arc of $a$. It contributes $X_{ij}$ when selected and otherwise sums out. Write $L$ for the total number of candidates. Exactly one candidate selected per layer gives a Hamiltonian cycle, and each directed cycle is represented once, by the prescribed starting tail.

For $|K|>2$ take $\alpha\notin\{0,1\}$. Give all candidates input $\alpha$, the two conflicting extras in each layer inputs $\alpha,\alpha^{-1}$, and the further bit input zero. A layer with no selection gives a factor $1-\alpha\alpha^{-1}=0$. A full selection therefore gives the cycle monomial times the common nonzero scalar

$$
\lambda=\alpha^n(1-\alpha)^{L-n}
\big((1-\alpha)(1-\alpha^{-1})\big)^n .
$$

Use inputs $1$ and $1-\lambda^{-1}$ in the separate conflict to cancel the scalar. This gives the directed Hamiltonian cycle polynomial, [VNP-complete under projections over any field](https://arxiv.org/abs/2606.26653). Together with the two-element obstruction this proves part 1.

For arbitrary fields send each candidate and the further bit of every layer to a common indeterminate $T$. Set the two conflicting extras and the separate conflict to zero. A compatible selection of $s$ candidates contributes its arc monomial times

$$
T^s(1-T)^{L-s}(1-T)^s=T^s(1-T)^L,
$$

since the further bit is forced false precisely in a selected layer. Thus only full selections contribute at $T^{L+n}$, giving $(-1)^L HC_n$. To ensure positive sign when $L$ is odd, one may instead use one extra unused independent conflict from the earlier part with inputs $1,T$, multiplying by $1-T$, and extract at $L+n+1$. This convention reserves that conflict only for the coefficient projection. In either case the highest homogeneous component in the combined variables $T,X$ is the same cycle polynomial times the indicated power of $T$, since the arc degree is $s$. Thus after taking that homogeneous component one may simply set $T=1$.

In particular over $\mathbb F_2$ the p-projection closure of ordered certificates is not closed under taking a single specified homogeneous component. Otherwise it would contain $HC$ and hence the majority family excluded above.

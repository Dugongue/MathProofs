# Only the fixed full-support centers carry the endpoint problem

Let $A_i$ be finite nonempty alphabets. A test $e$ on finitely many distinct sites has a set $B_e$ of forbidden output tuples and a separately affine real cost $F_e$ on the product of the probability simplices. The threshold $t_e$ may depend on the test. Rules are deterministic and must select a letter of positive probability. The inclusive requirement is avoidance whenever $F_e\le t_e$. The strict requirement uses $F_e<t_e$.

A **weak family** $c$ specifies $c_{i,U}\in\Delta(U)$ for every nonempty $U\subseteq A_i$. For every test it must satisfy

$$
F_e((c_{i,U_i})_i)\ge t_e
\quad\text{whenever}\quad
B_e\cap\prod_i U_i\ne\varnothing .
$$

By [Endpoint.md](Endpoint.md) existence of such a family is equivalent to strict feasibility for finite systems. Here we determine the extra information required for inclusive feasibility, **without selecting a favorable weak family**.

Take any nonempty collection $\mathcal C$ of weak families. At site $i$ retain a point $p$ exactly when

$$
c_{i,\operatorname{supp}p}=p\qquad\text{for every }c\in\mathcal C.
$$

Write $D_i$ for the retained set. There is at most one such point per nonempty support, and all vertices are retained. In particular one can take *all* weak families to make this set as small as possible by this definition.

**Theorem.** Inclusive rules exist if and only if one can choose a supported letter at each point of $D_i$ so as to avoid forbidden outputs just on the retained tuples satisfying $F_e=t_e$. Every successful choice extends to actual rules simultaneously. For finite systems the extension uses a fixed piecewise constant retraction of each simplex onto $D_i$, independent of the chosen letters. The assertion about existence and extension also holds for countably many sites.

A consequence is that a single arbitrary weak family suffices. If some weak family has successful inclusive labels, *every* weak family has successful inclusive labels. With all weak families used jointly, a site with no fixed full-support center on any nonsingleton face needs no free tie decisions at all.

## A synchronized descent

For one weak family $c$ and one law $p$ at a site put $U=\operatorname{supp}p$. If $p=c_{i,U}$ stop. Otherwise subtract the largest multiple $\lambda c_{i,U}$ keeping all entries nonnegative, divide the residual by $1-\lambda$, and repeat. Here $0<\lambda<1$ in the nonterminal case and the support strictly decreases. We obtain an expression

$$
p=\sum_j \alpha_j c_{i,U_j},\qquad
\alpha_j>0,\qquad \sum_j\alpha_j=1,\qquad
U_1\supsetneq U_2\supsetneq\cdots\supsetneq U_l .
$$

Send $p$ to the final center $L_i^c(p)=c_{i,U_l}$. Its support equals $U_l$. This map either fixes $p$ or strictly reduces its support. It is piecewise constant on polyhedral pieces with boundary decisions allowed. Indeed one may keep unnormalized residuals and at each step take the least ratio of a residual entry to a fixed positive center entry. Each comparison is linear on each preceding piece.

Apply the same family to all sites at a step. Suppose $F_e(p)\le t_e$ and a forbidden tuple is supported after the step. The tuple lies in every product of indexing sets in the expansion of $F_e(p)$ by separate affinity. Every term is therefore at least $t_e$. Since every coefficient is positive, all terms equal $t_e$, including the term from all the final centers. Thus

$$
F_e(p)\le t_e,\quad
B_e\cap\prod_i\operatorname{supp} L_i^c(p_i)\ne\varnothing
\quad\Longrightarrow\quad
F_e(p)=F_e((L_i^c(p_i))_i)=t_e.
$$

For $F_e(p)<t_e$ no forbidden tuple can remain supported. These conclusions rely on making the **same** choice of weak family throughout a step.

## Reaching the retained points

Take one family in $\mathcal C$ and, for each site and face where its center is variable in $\mathcal C$, one other family differing there. This list has the same retained points. For finitely many sites cycle through the list $\max_i |A_i|$ times. A whole pass either reduces the support at a site or leaves its point unchanged throughout, which means the point already belongs to $D_i$. The resulting map $r_i$ takes values in $D_i$ and fixes that set pointwise.

For countably many sites arrange that each family on the countable list occurs infinitely often. Along the sequence every individual point changes only finitely many times by strict support descent, so it eventually reaches a retained point. Define $r_i$ by this eventual value. On any given test tuple only finitely many sites are involved, so a finite initial segment reaches all their eventual values.

If an initially triggered test has a forbidden tuple supported at the end, it was supported throughout by nesting. The single-step implication gives equality at the retained tuple. Hence any successful choice of letters on the retained points extends simply by composition with $r_i$. Conversely any actual inclusive rules restrict to such a choice. This proves the theorem. For a single family, successful labels for centers of smaller support than their indexing set are obtained by evaluating these extended rules there.

## Consequences

* If the only retained points using all weak families are vertices, inclusive feasibility is equivalent to $F_e(v)>t_e$ at every forbidden pure tuple $v$ of every test.
* For rational tables and rational thresholds in a finite system, each retained point for the collection of all weak families has algebraic coordinates. Indeed each fixed coordinate is the unique value in a projection of the real semialgebraic set of weak families, so real quantifier elimination defines a singleton over the rationals. The final letter choices thus take place only at algebraic laws.
* Equip the space of actual rules with the topology of pointwise convergence on the discrete alphabets. Restriction to the finite retained sets has a continuous section on successful choices, even for countably many sites. Every coordinate of this section reads just one retained label.
* In the construction of [Ties.md](Ties.md) the retained points really can carry an arbitrary Boolean circuit. The extension theorem separates the source of that difficulty from the choice of weak family.

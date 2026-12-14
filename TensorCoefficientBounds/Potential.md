# An order potential for all six orientations of pairs

This note gives a restricted sharp inequality with no common-row assumption. It uses the local counting proof of [the reciprocal-pair bound](../ExactGenericBorderSubrank/Reciprocal.md). The key is that incidences in which a full packet has an entry above both entries of a pair vary monotonically as the pair's smaller entry increases. An order potential absorbs those incidences along with the reciprocal contributions.

## 1. The two excluded configurations

Consider finite nonnegative masses on packets with two or three nonnegative entries of sum one in rows $A,B,C$. Write $b,c$ for the pair and full masses. Let $H$ be the product of the three row marginals applied to the event that the entries sum strictly below one. Omitted entries contribute no marginal mass. A success on a triple of labelled packets means a bijective assignment of the three rows with all entries present and their sum strictly below one.

For every permutation of the row names consider
$$
 D=(u,v,z),qquad E=(1-e,e,*),qquad
 e\le 1/2,\quad u<1-e,\quad v<e,\quad e<z\le1-e.       \tag{1}
$$
Here $*$ denotes omission. Call (1) a middle incidence. When entries of a pair tie, fix one of them as the smaller one. Assume for each middle incidence that

1. for every full $Q$, the triple $D,E,Q$ has at most two successes, and
2. for every pair $F=(*,1-g,g)$ with $0\le g<e$, the triple $D,E,F$ has at most one success.

**Theorem.** Under these hypotheses $H\le(2c+b)^3/12$.

Condition 1 excludes the full-neighbour surplus at a middle incidence. Condition 2 excludes the pair-neighbour surplus there when the earlier pair has a different larger row. Neither condition concerns a full packet with $z>1-e$. The result permits all six pair orientations and for instance applies with a single full type and any set of pairs whose larger rows avoid the second excluded configuration. At the end we give an explicit bound on the error without hypotheses.

## 2. Local accounting

Use the reference counts $4,2,1,1/2$ on triples with respectively three through zero full packets. They integrate to $(2c+b)^3/12$ with unordered counting. Use the inside and outside corrections of [the clipping argument](../ExactGenericBorderSubrank/Clipping.md), except that we delete both large and middle incidences from the inside sets used for the square. Thus at $D$ and row $C$ these sets retain just the inside pairs with $z\le\min(e,1-e)$. The outside sets are unchanged. The integral of the corresponding corrections is nonpositive by the same square as before.

Here are the other corrections and why the deletion is allowed.

* For triples with two full packets keep the additional negative corrections in the clipping proof, testing inside membership in the original sets. For three successes the clipping proof requires an inside incidence where $z<1-e-Q_A$ or $z<e-Q_B$. A large incidence $z>1-e$ cannot serve, and a middle incidence cannot occur by condition 1. Thus every required positive correction is still present.
* Use exactly the large-incidence rule in [the reciprocal-pair argument](../ExactGenericBorderSubrank/Reciprocal.md). It adds one at the later pair when the earlier smaller row is its omitted row, and subtracts one otherwise.
* At a middle incidence (1), add one when the earlier pair has larger row $A$ and smaller row $C$. Subtract one whenever the earlier pair has smaller row $B$. The latter subtraction is valid since the earlier large entry $1-g$ cannot be used with either entry of $E$, as $g\le e\le1-e$. Its smaller entry on $B$ would require $E_A=1-e$ with $D_C=z>e$, also impossible. There is no overlap with inside or outside subtractions because $E$ was deleted from the inside set for the square and belongs to no outside set at $D$. The later pair is unique. To see that the positive corrections suffice, the two-success tests in the clipping proof require the other pair to have smaller entry on $C$ strictly below both entries of $E$. If its larger entry is on $B$, condition 2 excludes two successes. The other possibility is exactly the stated addition.

These checks use only triples with a deleted inside incidence. All other local inequalities follow from the same two proofs.

## 3. Ordered variables

Order pairs by their smaller value $e$, breaking ties with independent continuous auxiliary marks. At any point let $x_{AB}$ denote preceding mass with larger row $A$ and smaller row $B$, and let $r_B=x_{AB}+x_{CB}$ be total preceding mass with smaller row $B$. Use the corresponding definitions for all row permutations. In addition set
$$
 h_C(e)=\mu\{D\text{ full}\mid D_C>1-e\}.
$$
This quantity is nondecreasing. At an $AB$ pair it is exactly the mass of large incidences, since $D_C>1-e$ implies $D_A+D_B<e$.

For the current $AB$ pair put $q=r_C-r_B-r_A$, $h=h_C(e)$ and let $m$ be the mass of middle incidences (1). The three-pair loss from the clipping calculation is $q^2/4$. The two-full corrections contribute $-((h+m)^2+h^2)/2$. The large and middle rules contribute $hq$ and $m(x_{AC}-r_B)$. Thus the net surplus per unit mass is at most
$$
 -\frac{(q-2h)^2}4-\frac{m^2}2+m(x_{AC}-r_B-h)
 \le\frac{2(x_{AC}-r_B-h)_+^2-(q-2h)^2}{4}.               \tag{2}
$$
We use $s_+=\max(s,0)$.

## 4. The potential

For each ordered pair of distinct rows $A,C$ use $B$ for the remaining row. Write
$$
 T_{AC}=(x_{AC}-r_B-h_C)_+,\qquad
 U_{AC}=(x_{AC}-r_B-r_A-2h_C)_+,\qquad
 W_{AC}=2T_{AC}^2-U_{AC}^2.
$$
Define
$$
 \Phi=-\frac13\sum_{A\ne C}(2T_{AC}^3-U_{AC}^3).
$$
It is initially zero and always nonpositive. Also $0\le U_{AC}\le T_{AC}$ gives
$\partial_{h_C}\Phi=2\sum_{A\ne C}(T_{AC}^2-U_{AC}^2)\ge0$.

We claim
$$
 \partial_{x_{AB}}\Phi\ge 2 T_{AC}^2-(q-2h_C)^2.          \tag{3}
$$
Indeed differentiating gives
$$
 \partial_{x_{AB}}\Phi=W_{AC}+W_{CA}-W_{AB}-U_{BC}^2-U_{BA}^2.
$$
Since $W_{CA}\ge0$ it suffices to check
$$
 U_{AC}^2+U_{BC}^2+W_{AB}+U_{BA}^2\le(q-2h_C)^2.         \tag{4}
$$
First $U_{AC}^2+U_{BC}^2\le(q-2h_C)_+^2$ by $r_C=x_{AC}+x_{BC}$ and $a_+^2+b_+^2\le(a_++b_+)^2$, using the same nonnegative subtraction in both positive parts. If $r_C\ge r_B$ then $W_{AB}=0$, while $U_{BA}\le(r_A-r_C)_+\le(2h_C-q)_+$. This gives (4).

Otherwise put $d=r_B-r_C>0$. Both $U_{AC}$ and $U_{BC}$ vanish, and $U_{BA}\le r_A$. For $s=x_{AB}-r_C$ the function
$$
 2(s-h_B)_+^2-(s-r_A-2h_B)_+^2
$$
is nonincreasing in $h_B\ge0$ and nondecreasing in $s$. This follows by differentiation using $0\le(s-r_A-2h_B)_+\le(s-h_B)_+$. Since $s\le d$, we obtain
$$
 W_{AB}\le 2d^2-(d-r_A)_+^2\le d^2+2d r_A.
$$
Therefore the left side of (4) is at most $(d+r_A)^2\le(q-2h_C)^2$. This proves (3).

Integrate (3) as the ordered list is processed. For a tie one may order packet types consecutively, splitting the masses continuously by auxiliary marks. Between successive values of $e$ all changes in the $h_C$ only increase $\Phi$. Thus the integral of (2) is at most one quarter of the final potential, which is nonpositive. This proves the theorem.

## 5. An error term in the general case

Without conditions 1 and 2 the same proof gives
$$
 H\le \frac{(2c+b)^3}{12}+\frac{\Phi_{\rm end}}4+J,
$$
where $J$ is the product-mass integral over triples $D,E,Q$ or $D,E,F$ in conditions 1 and 2, respectively, violating the required bound. Sum over the row names as in (1), counting $D$ as the specified centre and $E$ as the specified middle neighbour. Indeed at most one extra success is possible in either case, so adding one for each indicated occurrence suffices even if an unordered triple is counted more than once. This reduction does not bound $J$ by the available losses.

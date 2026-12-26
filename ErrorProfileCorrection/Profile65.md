# Exact correction from the tails of arbitrary local error profiles

Two local allowances no longer suffice when the permissible error depends on the site. Here the entire list of larger allowances enters through two scalar tail functions. A pair of simultaneous inequalities decides whether every admissible instance has a common correction. The obstruction may involve many different allowances. Conversely only one row size and one column size are needed to describe it.

## 1. Profiles

Consider a rectangular block matrix over an arbitrary field, with row and column sites of positive rational masses. An ideal $L$ has row and column height at most $h\ge1$. On each side this means that starting from zero there can be at most $h$ strict increases in span by adjoining whole sites of scalar rows or columns. The scalar rank is unrestricted. Nonzero column combinations have support on row mass at least $D$ and nonzero row combinations on column mass at least $E$.

A trusted rectangle omits at most $p$ row mass and $q$ column mass. Outside it observations are unrestricted. On the rectangle each row site has errors on opposite mass at most $a$ and each column site at most $b$, except for specified marked classes.

* Disjoint row classes have allowances $A_i\ge a$ and masses **at most** $u_i$, $1\le i\le m$.
* Disjoint column classes have allowances $B_j\ge b$ and masses **at most** $v_j$, $1\le j\le n$.

Allow the lists to be empty. All bounds are rational and nonnegative. The unmarked or ordinary sites have no upper bound on total mass. Assume $D,E$ are positive and at most the corresponding total masses. Write
$$
 d=D-2p,\qquad e=E-2q,\qquad U=\sum_i u_i,\qquad V=\sum_j v_j.
$$
Assume the individual bounds $e>2A_i$ and $d>2B_j$ for all marked classes and the following ordinary rectangle hypotheses:
$$
 d-U>2b,\qquad e-V>2a,
$$
$$
 d-U>2(h+1)b\quad\text{or}\quad e-V>2(h+1)a,
$$
$$
 D-U>3p\quad\text{or}\quad E-V>3q. \tag{1}
$$

Define the tails
$$
 F(y)=\min\left(2hb,\ \sum_{i: \ 2A_i\ge e-y}u_i\right),\qquad
 G(x)=\min\left(2ha,\ \sum_{j: \ 2B_j\ge d-x}v_j\right).
$$

**Theorem 1.** Under (1) and the individual bounds, a universal guarantee of simultaneous correction holds if and only if there is **no** pair of positive rational numbers $x,y$ with
$$
 x\le F(y),\qquad y\le G(x). \tag{2}
$$
The guarantee means that whenever an explanation exists there is one matrix of the true rank agreeing with every explanation on its entire trusted rectangle. It holds over every field for arbitrary site dimensions, counts and masses subject to the stated upper bounds. Any obstruction in (2) is realized over the rationals with scalar sites of rank-$h$ products.

**Theorem 2.** To decide the criterion, start at
$$
 (x_0,y_0)=(\min(2hb,U),\min(2ha,V))
$$
and replace $(x_t,y_t)$ by $(F(y_t),G(x_t))$ until stationary. This takes at most $m+n+2$ updates. The guarantee holds exactly when the result is $(0,0)$. If both ordinary triple bounds in (1) hold, the successful decision gives a deterministic reconstruction in $2^{\operatorname{poly}(h)}N^{O(1)}$ field and elementary operations, with polynomial bit costs for rational data and absolute polynomial exponent in the explicit input length $N$. With just one triple bound we still obtain finite exact reconstruction.

## 2. The decision rule

Both functions are nondecreasing. The first update cannot increase either coordinate, so the whole sequence decreases weakly. During strict decreases, tails can only lose classes. Each coordinate initially caps the mass of the entire list, so every strict decrease costs at least one previously counted class. This proves termination in the asserted bound. By induction any pair satisfying (2) lies coordinatewise below each iterate. Conversely a nonzero stationary point is positive on both sides since $F(0)=G(0)=0$. It is itself an obstruction. Thus stationarity decides (2) exactly. The same reasoning would cover real witnesses because the terminal point is rational.

## 3. Recovery by successive extensions

Apply [Exact asymmetric simultaneous repair](../ExactAsymmetricHeight/ExactHeight63.md) on the ordinary rectangle. Its minimum supports are at least $D-U,E-V$, since restriction on either side preserves rank and costs at most the mass removed. It gives a full-column-rank product of the true rank there. Return zero for rank zero. For each explanation the ordinary trusted rectangle still has full rank, so its true factors may be expressed in the frame where they agree with the recovered factors on the ordinary trusted sites.

Maintain factors on an increasing collection of classes, correct on trusted sites in this same frame for each explanation. At the beginning of step $t$ let $U_t,V_t$ be the sums of upper mass bounds for the still unresolved classes, with
$$
 x_t=\min(2hb,U_t),\qquad y_t=\min(2ha,V_t).
$$
Resolve every remaining row class with $2A_i< e-y_t$ and every remaining column class with $2B_j<d-x_t$, using only information available at the start of the step. Previously resolved classes continue to satisfy their strict tests as the thresholds improve. Thus the new capped sums are precisely the next iterate. One may continue a further step after reaching zero to resolve all remaining classes, including zero-mass classes and cases of a zero cap.

We detail the column extension. If $x_t=U_t$, then
$$
 D-U_t>2p+2B_j.
$$
Fit each observed column of class $j$ to the already recovered row factors at tolerance $p+B_j$ on their domain. The ideal design there has minimum support at least $D-U_t$ and height at most $h$. On trusted columns the correct predictor and target sites jointly omit mass at most $p+B_j<(D-U_t)/2$. Hence the true fit is found by the height fit list of [Simultaneous correction at bounded site height, Section 1](../HeightMixedRepair/HeightRepair61.md) with scale $D-U_t$, and every passing fit is correct.

If $x_t=2hb<U_t$, use instead
$$
 D>2p+2hb+2B_j.
$$
Use bases of at most $h$ **ordinary** columns spanning the recovered column design. For each basis, extend the ordinary row factors temporarily to every marked row by solving against observed entries at that basis, using an independent selection of scalar coordinates. On a trusted basis this gives correct coordinates except on at most $p+hb$ row mass. Indeed each of these ordinary columns has at most $b$ erroneous trusted row mass even on the unresolved classes. Fit the requested column against these temporary factors at tolerance $p+hb+B_j$ and scale $D$. As before every trusted basis gives the true vote for a trusted request.

Keep a value if removing any $q$ or less mass of ordinary columns leaves a basis voting that value. The ordinary trusted columns continue to span after such a removal by $E-V>2q$. Hence a true value is kept, and no other is kept since the untrusted columns could all be removed. This test can be made by enumeration, or when $E-V>3q$ by the deterministic sampler of [Two levels of local corruption, Section 4](../TwoLevelCorrection/TwoLevels64.md). That sampler uses the ordinary column scale and the number $h$ alone in its relative precision. The only allowance of a marked column used in a vote is the individual $B_j$. No bound on the marked rows beyond the ordinary columns' own budget enters this step.

Apply the transpose to extend row classes. In all extensions use any retained value and zero on failure. Every step is correct for each explanation in its analysis frame. When the limiting pair is zero, the resulting product is exact on all trusted rectangles and has the correct rank by the ordinary restriction alone. With both triple bounds all steps have the time bound stated in Theorem 2. In particular the number of levels multiplies the cost by a polynomial and does not occur in the parameter exponent.

## 4. Every obstruction yields an incompatible pair

Suppose (2) holds. Take marked row mass $x$ distributed among classes with $A_i\ge(e-y)/2$ without exceeding any $u_i$. Take marked column mass $y$ among classes with $B_j\ge(d-x)/2$ in the same way. This is possible by the two tail sums, and all masses can be chosen rational. No other marked mass is needed.

Put $A_*=(e-y)/2$, $B_*=(d-x)/2$. These exceed $a,b$ respectively by (1). Also
$$
 x/h\le2b,\qquad y/h\le2a .
$$
The marked sites will need only allowances $A_*,B_*$. We give the construction explicitly to allow classes of unequal size even within one coordinate group.

Choose a rational $h$ by $h$ matrix $R$ with every square minor of $R$ and $R+I$ nonzero. Each such minor is a nonzero polynomial in the entries and finitely many nonzero polynomials can be avoided simultaneously over the rationals. Take $h$ ordinary row groups of mass $2B_*$ each, with coefficient matrix $I$ in both ideals. Similarly use $h$ ordinary column groups of mass $2A_*$ each with coefficient columns $I$. Split the chosen marked row mass into $h$ groups of mass $x/h$ each, allowing a group to contain several classes and a class to meet several groups. Do the same with the marked column mass into groups of mass $y/h$. Each site in a group repeats that group's coordinates.

The marked row coefficient matrices for the two ideals are $-(R+I)$ and $-R$. Their marked column coefficient matrices, written with one vector per column, are $R$ and $R+I$. Form the two products. They coincide on both ordinary-ordinary and marked-marked blocks by commutativity of $R$ and $R+I$. On each mixed rectangle they differ exactly on equal-index group products.

Add two sets of ordinary rows of mass $p$ each and two sets of ordinary columns of mass $q$ each, as singleton groups of mass at most $2B_*$ or $2A_*$ on the respective sides. Omit zero-mass sets. Before these additions every $h$ distinct groups on either side are independent by the minor conditions. Choose new vectors successively for both products preserving this property by avoiding finitely many proper spans. Any nonzero functional vanishes on at most $h-1$ groups. Ordinary coordinate groups are largest, so the minimum support on rows is
$$
 2hB_*+x+2p-2(h-1)B_*=D
$$
and on columns it is $E$. The minima are attained by annihilating $h-1$ ordinary coordinate vectors.

Split each common group into equal halves, splitting every class portion equally between the halves. Use one scalar site per nonempty portion in each half. On a differing group product take the first ideal on matching halves and the second on opposite halves. Each marked row then has error mass $A_*$ and each marked column $B_*$ under either explanation, while ordinary rows and columns have error masses at most $y/(2h)\le a$ and $x/(2h)\le b$. On common entries of agreement take their common value. Give each explanation its own additional row and column sets together with the original rectangle. Copy its entries on blocks trusted only by it, and fill the remaining blocks arbitrarily.

The two explanations have rank $h$, meet every class budget, and conflict on their common trusted rectangle. This proves necessity and completes both theorems. $\square$

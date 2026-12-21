# Detecting arbitrary real algebraic extensions with one Boolean predicate

Use the same triple system and field of input laws as in [Fields.md](Fields.md), with inclusive comparisons. Let $\mathbb A$ denote the field of real algebraic numbers. The following classification concerns all subfields $F\subseteq\mathbb R$, including those with transcendental elements.

**Theorem.** The possible feasibility conditions of finite systems are precisely the conjunctions of finitely many clauses

$$
E\not\subseteq F,
$$

where each $E$ is a finite set of real algebraic numbers. The empty conjunction is allowed, and a clause with empty $E$ always fails. For countable systems replace finite conjunctions by countable ones.

All the realizing systems can use planar incidence graphs, at most three designated triples per site and intersections of size at most one. They have a unique real center vector and permit strict-comparison rules on the entire real interval. In particular, allowing arbitrary transcendental input probabilities on top of the algebraic part of a field never changes feasibility.

## Necessity

For a finite system the equations $(1-ab)z=1/2$ in the unit cube are rational polynomial equations. If they are inconsistent, use the empty-set clause. Otherwise there is a solution in real algebraic numbers by real quantifier elimination, since the real algebraic numbers form a real closed field. Use that one solution in the field test of [Fields.md](Fields.md). Feasibility depends only on the membership of its finitely many coordinates in $F$.

More explicitly, requiring the tie relations at an increasing set of available centers can only remove possibilities. Any successful labeling restricts to the smaller list. For each subset of these coordinates whose available labels are already inconsistent, forbid containment of that subset in $F$. This is the required finite conjunction. The same compactness argument as in [Fields.md](Fields.md) takes intersections over all finite subsystems for countable systems.

## Arithmetic transmitting prescribed tie labels

Write $W(a,b)=1/(2(1-ab))$. Each occurrence $W(a,b)=z$ denotes a designated triple. The labels on its centers when both factors are positive and all three centers belong to the field must satisfy

$$
R(u,v,w)\quad\Longleftrightarrow\quad w\in\{u,v\}.
$$

Use the pinned rational centers of [Fields.md](Fields.md) with either label. Additional fixed centers $1/3,1/4,3/8$ can also be given either label $j$. To realize $u=ab/r$ impose $W(a,b)=W(u,r)$, using a fresh common last site. Pin both $a,b$ with label $j$ and $r$ with label $1-j$. This forces label $j$ at the last site and at $u$. Use respectively

$$
(a,b,r)=(1/2,1/2,3/4),\quad (1/3,1/2,2/3),\quad
(1/2,1/2,2/3).
$$

Encode a number $0<x\le1$ by a site of threshold $\widehat x=x/2$. Refer to its label as the bit of $x$. We describe arithmetic operations that, on real centers, permit exactly the relation $R$ on the corresponding bits. The necessity of their bit relations applies whenever all points in the device are in the input field. Write $H_j$ for a half with label $j$.

**Products.** To express $xy=z$ set

$$
W(\widehat x,\widehat y)=W(\widehat z,H_0)=W(\widehat z,H_1).
$$

The common last site must have the bit of $z$, since the two half labels disagree. Therefore the allowed bits are exactly $R(x_{\rm bit},y_{\rm bit},z_{\rm bit})$. All the auxiliaries are unique in threshold.

**A decreasing affine operation.** To represent $A=1-x/4$, first set

$$
v=W(\widehat x,H_0)=W(\widehat x,H_1),\qquad
W(g,v)=U_0,\qquad W(g,v)=U_1,
$$

where $U_j$ is a $3/4$ site with label $j$. This forces $v$ to have the bit of $x$, forces $g$ to have the opposite bit, and gives $g=(2/3)(1-x/4)$. With $V_j$ a $3/8$ site of label $j$, set

$$
W(g,V_0)=W(g,V_1)=W(\widehat A,H_0)=W(\widehat A,H_1).
$$

Thus $\widehat A=3g/4$ and its bit is the bit of $g$. Every displayed equation is satisfied with the prescribed opposite bit for $A$.

**Sums.** To express $x+y=s$ put

$$
A=1-x/4,\quad D=1-s/4,\quad y=Aq,\quad B=1-q/4,\quad AB=D.
$$

Eliminating gives $x+y=s$. Conversely for positive summands and $s\le1$, $q=y/A$ lies in $(0,1]$. The auxiliary thresholds are unique. If the bits of $x,y$ both equal $j$, the bit of $A$ is $1-j$, so $y=Aq$ forces the bit of $q$ to be $j$. Now $A,B$ both have bit $1-j$, forcing the same at $D$ and hence $j$ at $s$. Conversely for any output bit among the input bits, use the bit of $y$ for $q$. The two product relations and all three affine operations then hold on bits. This proves the exact $R$ rule.

The encoded constants $1$ and $1/2$ are the physical half and quarter already supplied. Products and positive additions now pin every encoded positive dyadic up to one with either bit, using that same bit throughout its construction.

## A monotone defining polynomial in a new coordinate

Fix any real algebraic number $\alpha$, of degree $n$. Take its rational minimal polynomial $P$, with sign chosen so that $P'(\alpha)>0$. We claim there exist rationals $l<\alpha<u$ for which

$$
\beta=\frac{\alpha-l}{u-\alpha}\in(0,1),\qquad
\sum_{i=1}^n c_i\beta^i=d
$$

with all $c_i,d$ strictly positive dyadics and $\sum_i c_i<1$, $d<1$. Indeed consider the polynomial

$$
Q(Y)=(1+Y)^n P\left(\frac{l+uY}{1+Y}\right).
$$

Temporarily take $l=\alpha$, $u=\alpha+\delta$. Then

$$
Q(Y)=\sum_{k=1}^n \frac{P^{(k)}(\alpha)}{k!}
      \delta^k Y^k(1+Y)^{n-k}.
$$

The first-order term in $\delta$ has strictly positive coefficients at every degree from one through $n$. For all sufficiently small positive $\delta$ these coefficients of $Q$ therefore remain positive. Take such a rational upper endpoint $u$ and move $l$ slightly below $\alpha$ to a rational point. Those coefficients stay positive, the constant term $P(l)$ becomes negative, and the displayed ratio for $\beta$ lies in $(0,1)$. Clear denominators and scale by a sufficiently small positive power of $1/2$. This proves the claim. The polynomial equation has only one nonnegative solution by strict increase, and $\mathbb Q(\beta)=\mathbb Q(\alpha)$ by the inverse fractional linear formula.

## An algebraic center with prescribed bit

Make one site for the encoded $\beta$ and evaluate

$$
y(c_1+y(c_2+\cdots+y c_n\cdots))=d
$$

at the unknown encoded number $y$, using the preceding arithmetic. Equivalently take $h_n=c_n$, $h_i=c_i+yh_{i+1}$ descending to $i=1$, and $yh_1=d$. Pin every coefficient with bit $1-j$ and the last output $d$ with bit $j$.

All thresholds are uniquely forced. Indeed the arithmetic identities from the triples remain valid by elimination before assuming any bit values. The input $y$ is nonnegative and must solve the displayed polynomial, hence equals $\beta$. Every partial value is positive and at most one by the coefficient bound. Thus all intended devices exist in their indicated ranges. All thresholds are rational functions of $\beta$ over $\mathbb Q$.

On real laws any solution must have bit $j$ at $y$. Otherwise the common bit $1-j$ of the input and coefficients propagates through every product and sum, contradicting the bit at $d$. Conversely give bit $j$ to $y$ and to every intermediate expression involving $y$. Each corresponding product or sum then uses one of its input bits, so the choices extend to real rules. In particular they restrict to rules on every field. When $\alpha\in F$, all these thresholds are in $F$ and necessity of the pinned bit still holds there.

Use two independent copies, pinning bits zero and one at their respective encoded $\beta$ sites $b_0,b_1$. With $h$ a Boolean signal carried at an ordinary half add

$$
W(b_1,H_1)=z=W(b_0,h).
$$

The center equations are automatic apart from fixing $z$. If $\alpha\in F$, the first triple forces label one at $z$, and the second forces label one at $h$. If $\alpha\notin F$, neither $b_0$ nor $b_1$ belongs to $F$, so neither triple requires a tie condition. The two separate arithmetic devices admit the restrictions of their real solutions, and $h$ can take either bit. This proves the exact field test.

For each clause requiring $E\not\subseteq F$ use one such test at each $\alpha\in E$, and require the disjunction of the negations of its signals. Use separate tests for separate clauses. The rational Boolean circuit of [Ties.md](Ties.md) is unchanged by restricting the input field. An empty clause uses a rejecting constant circuit. This proves the classification.

## Incidence details

The displayed expressions use repeated pairs for clarity. They may be separated without changing the conclusion. For any scalar site of threshold $p\in(0,1)$ used many times, replace it by an alternating cycle with sites $p_i,q_i$ and triples

$$
(p_i,H_1,q_i),\qquad(p_{i+1},H_0,q_i)
$$

using private pins. The equations force all $p_i$ equal and $q_i=1/(2-p_i)$. Conversely every such value extends. Both types of sites are available in a field together. When available their labels are all equal by the cycle of implications. Use one distinct $p_i$ per original occurrence in the required cyclic order, with cycle length at least three. Use this replacement also at a common last site whenever needed. All shared arithmetic values are strictly between zero and one on the forced solution. The endpoint sites inside the private constant devices retain their original construction.

To see planarity first draw the unexpanded junctions. A product is a path from its input triple through the common last site to the output, with parallel paths to that output for the two half pins. The affine operation is a chain from $\widehat x$ through $v,g$ and the final common last site to $\widehat A$, using parallel paths between successive junctions. Private constants can be attached along these paths. Addition has the cycle through $A$, the product for $y$, $q$, the affine operation to $B$, $B$ and the product for $D$. Its exterior arms lead to $x,y,s$. Thus all three arithmetic ports can be put on the exterior in either order. The nested polynomial evaluation is a chain of alternating operations with one shared input $y$ joined to each product along one side and the private constants on the other. Its $y$ junction is exterior. The final field test joins two such pieces to one Boolean port, and the disjunctions are trees.

Expand repeated junctions into the cycles just described, with their private pin devices on the interior. Use separate ports even for repeated occurrences in the same equation. Every external triple then meets any particular cycle triple in at most one site, since only the $p_i$ are used outside. Distinct external triples use separate ports and the remaining private devices have the intersection bounds of [Cubic.md](Cubic.md) and [Ties.md](Ties.md). There are at most three triples at each site. The copies are forced by the original threshold equations and transmit exactly the labels claimed above. This proves all incidence assertions.

# Unrestricted local error profiles at height one

At height one every active site carries the entire scalar rank, which may be arbitrarily large. We give an exact criterion and a polynomial reconstruction algorithm for arbitrary profiles of row and column error allowances. There is no requirement that the smaller allowances already suffice for correction on a subrectangle. The criterion replaces them by two quantiles determined by the minimum supports.

## 1. Model

A matrix over a field is partitioned into sites of scalar rows and sites of scalar columns. Each site has positive rational mass. A height-one ideal $L$ of rank $k$ has the property that every row site has rank zero or $k$, and likewise on columns. Rank zero is allowed. Every nonzero column combination has support of mass at least $D>0$ and every nonzero row combination support at least $E>0$. For positive rank these are bounds on the total masses of active row and column sites respectively, because each active site alone spans.

An explanation of an observation specifies such an ideal and a rectangle of trusted rows and columns missing mass at most $p,q$ respectively. Observations outside the rectangle are arbitrary. Inside, errors of each row have total column mass at most its allowance and errors of each column total row mass at most its allowance. The site classes and allowances are given. Ordinary rows have allowance $a>0$ with no upper bound on their total mass. Additional disjoint row classes have allowances $A_i\ge a$ and total masses at most $u_i>0$ individually. Columns have the analogous data $b>0$, $B_j\ge b$, $v_j>0$. The two lists may be empty. Use rational parameters with $p,q\ge0$, and require total row and column masses at least $D,E$ respectively.

We ask for a guarantee over all fields and all finite configurations within these profile bounds. Whenever at least one explanation exists, the output must have the rank of every explanation and agree with each on its full trusted rectangle. Define the available mass functions
$$
 R(t)=
 \begin{cases}
 \infty & t\le a,\\
 \sum_{A_i\ge t}u_i & t>a ,
 \end{cases}
 \qquad
 C(t)=
 \begin{cases}
 \infty & t\le b,\\
 \sum_{B_j\ge t}v_j & t>b .
 \end{cases}
$$
Write $d=D-2p$ and $e=E-2q$.

## 2. The criterion

**Theorem.** The universal guarantee holds precisely under all three conditions below.

1. $e$ exceeds twice every row allowance and $d$ exceeds twice every column allowance.
2. $D>3p$ or $E>3q$.
3. With the positive $d,e$ from the first condition, set
$$
 \alpha=\max\{t:R(t)\ge d\},\qquad
 \beta=\max\{t:C(t)\ge e\}.
$$
Define
$$
 X=\min(d/2,2\beta),\qquad Y=\min(e/2,2\alpha).
$$
There is no pair of positive rational numbers $x\le X$, $y\le Y$ satisfying
$$
 x\le R((e-y)/2),\qquad y\le C((d-x)/2). \tag{1}
$$

The criterion and a simultaneous reconstruction in the successful range are deterministic polynomial time in explicit input size, using field operations and ordinary rational arithmetic. Neither an exponent nor a parameter factor depends on scalar rank. All failures have scalar rational examples.

For comparison, the ordinary-rectangle hypotheses in [Correction from the tails of local profiles](../ErrorProfileCorrection/Profile65.md) permit a criterion at every bounded height. Here the profiles can place the entire support in marked classes. The quantiles are taken at $d,e$, which can be much smaller than the total masses.

## 3. Computing the criterion and locating an initial side

Assume conditions 1 and 2. Write $F(y)=R((e-y)/2)$ and $G(x)=C((d-x)/2)$. Start at $(X,Y)$ and replace the pair by
$$
 \big(\min(X,F(y)),\ \min(Y,G(x))\big).
$$
The sequence is coordinatewise nonincreasing since the maps are nondecreasing. After the first step each strict decrease uses up a jump of a finite tail, so the number of steps is linear in the number of classes plus a constant. Every pair satisfying (1) in the box is bounded above by every iterate. Conversely a nonzero terminal point is such a pair since $F(0)=G(0)=0$ by condition 1. Hence success means termination at zero.

In that case at least one of $F(Y)<X$, $G(X)<Y$ holds. Transpose if necessary to suppose $F(Y)<X$. Then $Y=2\alpha<e/2$. Indeed if $Y=e/2$ we would have $\alpha\ge e/4$ and $F(Y)=R(e/4)\ge d$. In particular $e>4\alpha$. After the first strict decrease in $x$ one may alternate the **uncapped** updates
$$
 x_1=F(Y),\quad y_1=G(x_1),\quad x_2=F(y_1),\ \ldots
$$
until zero. If $x_1>0$ and $G(x_1)\ge Y$, the pair $(x_1,Y)$ contradicts success. Thereafter monotonicity keeps the values below the caps. The same termination argument applies.

## 4. Coordinating the first rows

Fix one explanation for analysis. On a trusted row of allowance $s$, the mass of observed nonzero blocks is at most $q+s$ if inactive and at least $E-q-s>q+s$ if active. In the latter case the same lower bound holds for blocks of rank exactly $k$, since on any pair of active sites the ideal block has rank $k$. All positive ranks other than $k$ occur on mass at most $q+s$. Thus activation and rank of any trusted active row can be read without knowing the trusted set.

Call rows with allowance at most $\alpha$ low. The total mass of all higher classes is strictly below $d$ by the definition of $\alpha$ and finiteness of the classes. If $k>0$, the low trusted active rows have mass strictly above $D-d-p=p$. If the mass of low rows reporting activity is at most $p$, return zero. Otherwise $k>0$ and among those rows the trusted active ones form a strict majority by mass. Their rank reports determine $k$ by majority.

Take each low row reporting activity and rank $k$ as a possible anchor. We detail a deterministic trial that succeeds on every trusted anchor, without testing which anchors those are. Write the ideal in the analysis as $P Q^{\mathsf T}$ with full column rank factors. Each active site block $P_i,Q_j$ has full column rank $k$.

For a trusted anchor $r$, the column space of its block $P_r$ is the column space of every correct active observed block on that row. Consequently this space is recovered by strict mass majority among rank-$k$ blocks there. Choose a basis matrix $Z$ for it. In the analysis change the factor frame to make $P_r=Z$. If a trial lacks a required majority, use arbitrary defaults of the specified dimensions.

Now consider a row $i$ with allowance $s$ satisfying $2s<e-Y$. For each column $j$ where $A_{rj}=Z H_j$ with $H_j$ of full row rank $k$, propose a value $P_i'$ from
$$
 A_{ij}=P_i' H_j
$$
when consistent. It is unique by full row rank. On a trusted anchor and trusted requested row, the true value occurs on mass at least $E-q-\alpha-s$, counting the trusted active columns with neither error. False values occur on mass at most $q+\alpha+s$, since a correct inactive anchor block yields no vote. The former exceeds the latter by $2s<e-2\alpha$. Thus take mass majority among votes. This works also when the requested row is inactive. The resolved row sites now miss mass at most $x_1$ and all their trusted coordinates are correct in this trial.

## 5. Extending and combining the trials

Suppose the resolved row domain misses mass at most $x_t$. Resolve every column of allowance $s$ with $2s<d-x_t$. At each resolved row of full coordinate rank solve the observed block equation there for the column coordinates if consistent, and take mass majority. On a trusted column the true answer receives mass at least $D-x_t-p-s$ and all wrong answers together at most $p+s$. Thus all trusted labels returned are correct. The resulting column domain misses at most $y_t=G(x_t)$. Apply the transposed rule with $2s<e-y_t$ to obtain the next row domain. At zero all remaining sites on the opposite side are recovered by condition 1 and the process finishes. Use zeros on failed votes in arbitrary trials.

Each trial gives a product. For every trusted block, a strict majority by anchor mass gives its exact ideal value. Form a matrix of these coordinatewise block majorities using zero on ties or absent majorities. This matrix is correct on every explanation's trusted rectangle by the argument applied separately to that explanation. It may have excessive rank off those rectangles.

Finally apply [Exact asymmetric simultaneous repair](../ExactAsymmetricHeight/ExactHeight63.md) with height one and **zero** ordinary errors to this matrix. Conditions 1 and 2 imply all its hypotheses, and every original explanation is a zero-error explanation of this new matrix on its trusted rectangle. The result therefore has the required rank and simultaneous agreements. All operations are polynomial because the last theorem is used at height one. This proves sufficiency.

## 6. Necessity

If $e\le0$, take $2q$ column mass split equally. Observe ones on one half and zeros on the other, with ordinary row mass at least $D$. A constant one ideal and a zero ideal can trust opposite halves. This conflicts in rank. If $0<e\le 2s$ for an available row allowance $s$, take ordinary columns of total mass $E$ partitioned into two private sets of mass $q$ each and a common set of mass $e$. Start with two constant one rank-one products, changing a single row in the second to all twos. Give that row positive mass at most $b$ within the indicated class, using its positive capacity if marked. Add ordinary rows to reach support at least $D$. On this row split the common columns equally between the two values. On the private sets take the corresponding product, with each explanation trusting the common columns and its own private set. Both local budgets hold but a common block conflicts. Transposition handles the other failures of condition 1.

If condition 2 fails, partition rows into three groups of mass $p$ and columns into three groups of mass $q$, all ordinary. Observe ones except for minus ones at group pairs $(1,3)$ and $(3,1)$. On any two matched groups this is a sign product extending to the full rectangle with supports $3p,3q$. Each such pair can be trusted with no errors. The three requirements together contradict rank one, since the all-one diagonal and adjacent entries force the corner entries to be one.

Finally let $(x,y)$ satisfy (1) in the stated box. Construct a common rectangle of row and column masses $d,e$. Divide its rows into parts of masses $x,d-x$ and columns into parts $y,e-y$. The first row part can be assigned allowances at least $(e-y)/2$ by (1). The second needs allowance at least $y/2$. This is the weaker requirement because $y\le e/2$. The available mass for this weaker requirement is at least $d$ since $y\le2\alpha$. Thus both assignments can be made together by drawing the first part from the higher tail and then using the remaining capacities. Similarly use column allowances at least $(d-x)/2$ on the first column part and $x/2$ on the second. All splits can be rational.

Take one ideal constant one and the other a product of signs, negative on the first part of each side and positive on the second. They disagree precisely on the crossed rectangles. Split every class portion in each part equally into two sites. On each crossed rectangle observe the first ideal on matched halves and the other on opposite halves. Each site has error mass half the opposite crossed part for either explanation, exactly within its allowance. Add two private sets on each side of masses $p,q$ respectively per set, using ordinary sites and extending the signs arbitrarily. Give each explanation one private set on each side together with the common rectangle. Use its values on blocks trusted by it alone and fill unused entries arbitrarily. Supports are $D,E$. Both explanations meet the profile and conflict on common entries. This proves necessity and completes the theorem. $\square$

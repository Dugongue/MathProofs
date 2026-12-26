# Exact and robust low-rank recovery by disjoint pivot trials

We consider symmetric matrices over any field using field operations and equality tests. The only spread condition is that every nonzero row combination of the hidden matrix have large support. The argument uses neither an inner product nor bounds on condition numbers. The basic step is to obtain a reliable coordinate system on a hidden large subset, certify it without knowing that subset, then reuse it to recover much more heavily damaged rows.

## Statements

Let $L$ have rank $k\le r$, with $r\ge1$, on $n$ indices. For the zero matrix the support condition is vacuous. Otherwise assume every nonzero element of its row space is nonzero in at least $\Delta$ positions. We are given the symmetric observation $A$, the bounds and an integer $1\le\Delta\le n$. Write $s=r+1$.

**Theorem 1 (exact recovery).** If every row has at most $a$ entries in error and $\Delta>(s^2+s)a$, then $L$ is uniquely determined and can be recovered deterministically in polynomially many operations. The output is equivariant under permutations.

For the next results allow arbitrary errors touching a hidden set of at most $p$ indices, together with at most $m$ further erroneous ordered entries on the remaining square. Diagonal errors count once. Suppose

$$
 h=\left\lfloor\frac{\Delta}{64s^2}\right\rfloor,\qquad
 \beta=p+\left\lfloor\frac{m}{h+1}\right\rfloor,\qquad
 p\le h,\qquad \beta\le\frac{\Delta}{64s}.
$$

**Theorem 2 (polynomial time).** A deterministic polynomial procedure returns a symmetric matrix of rank exactly $k$ agreeing with $L$ on a principal square missing at most $p+O(sm/\Delta)$ indices.

**Theorem 3 (rank-independent deletion).** A Las Vegas procedure using $2^{O(r)}n^{O(1)}$ expected operations on promised inputs returns a symmetric matrix of rank exactly $k$ agreeing with $L$ on a principal square missing at most $2p+16m/\Delta$ indices. For either theorem, each returned matrix works simultaneously for all explanations within the bounds, with possibly different exceptional sets. In particular all such explanations have the same rank. No equivariance of the approximate output is asserted.

These hypotheses are useful, for instance, with $\Delta$ proportional to $n$ and an error graph of degeneracy $d$, where $m\le 2dn+n$ allows arbitrary diagonal errors. For fixed $r,d,p$ and fixed positive spread proportion, the conditions hold for all sufficiently large orders. Theorem 3 then has deletion cost independent of rank at the expense of the order threshold and running time.

## 1. Linear fitting and exact recovery

To test a system of affine linear equations in $j$ unknowns with a tolerance of $u$ faulty equations, repeatedly remove a minimal inconsistent subsystem until consistent or until more than $u$ removals of subsystems have occurred. Each subsystem has size at most $j+1$ by linear elimination. Disjoint inconsistent subsystems require separate errors. Thus failure certifies that no fit with $u$ errors exists. A successful answer fits with at most $(j+1)u$ errors. A minimal subsystem can be found by successively testing deletion of equations. The success condition is one-sided.

Scan the rows of $A$, keeping pivots. With $j$ pivots, test the current row for membership in their observed span by linear fitting on all positions, with $u=(j+1)a$. Insert it on failure. A true dependence passes since only the current row and $j$ pivot rows can contribute errors. Conversely a returned combination differs from the corresponding ideal relation on at most

$$
 (j+1)^2 a+(j+1)a
$$

positions, counting the removed columns and the errors in the participating rows. This number is less than $\Delta$, so the ideal relation holds.

Under this condition induction gives exactly $k$ pivots and all the coefficients in the ideal pivot basis. Earlier rows use zero coefficients on later pivots. Let $C$ have these coefficients as rows. Its column space is the column space of $L$, by the factorization into coefficients and independent pivot rows. By symmetry this space has minimum nonzero support at least $\Delta$. Fit every observed column to $C$ with tolerance $a$. Each fit succeeds. Its difference from the true column has support at most $(k+1)a+a<\Delta$, proving equality. This proves Theorem 1 with the stated sufficient condition. Uniqueness follows by applying the same construction to any compatible ideal.

## 2. A rigidity certificate

Suppose $G$ is a set of at least $n-2\beta$ indices and $T$ is symmetric of rank at most $k$. If every row of $T[G,G]-L[G,G]$ has weight at most $e$ with

$$
 2\beta+se<\Delta,
$$

then these two principal matrices are equal and have rank $k$.

Indeed deleting fewer than $\Delta$ rows or columns preserves the rank of $L$. For the two-sided deletion, first retain the columns on $G$, which still span the original column space, then restrict those vectors to $G$ injectively. Every nonzero row combination of the restriction has support at least $\Delta-2\beta$. Choose $k$ basis rows indexed by $I\subseteq G$. The same rows of $T[G,G]$ are independent, since a relation would give a combination of the basis rows supported on at most $ke$ columns. Expressing every other row of $T[G,G]$ in that basis gives identical coefficients for $L[G,G]$, by the same argument using $se$. Denote the common coefficient matrix by $C$. Then the column spaces of both matrices equal the span of $C$. By symmetry every column difference is in that space and has weight at most $e$. Hence it is zero. The zero-rank case is immediate.

## 3. Finding a certificate without guessing the bad sites

Fix an explanation. Call a site light if it is outside the hidden set and has at most $h$ errors away from the hidden set. The light set $U$ has size at least $n-\beta$. Each light row has at most $a=2h$ errors overall.

Run $\beta+1$ pivot trials. Each scans all rows except those chosen as pivots in earlier trials. Always use all columns in the first scan tests of Section 1. Stop a trial on selecting its $r$th pivot or exhausting eligible rows. The resulting pivot sets are disjoint. Consequently at least one trial has only light pivots. No more than $r\beta<\Delta$ sites were excluded at its start, so the eligible ideal rows span. This alone does not guarantee that the light eligible rows span, but the total loss after restricting also to light rows is at most $(r+1)\beta<\Delta$. Every skipped light row is therefore truly dependent on the light pivots by Section 1, and the light pivots chosen are independent. If the cap was reached, independence gives rank $r$. In either case the all-light trial has exactly $k$ pivots.

For every trial with $j$ pivots indexed by $I$, refit all observed rows to the pivot rows with tolerance $(j+1)a$. Assign arbitrary zero coefficients on failure, and use the identity rows at the pivot indices. Call the resulting coefficient matrix $C$. In the all-light trial all light rows have their true coefficients. Fit each observed pivot column to $C$ with tolerance $a+\beta$. A successful answer supplies one column of a $j$ by $j$ matrix $B$. Skip the trial on failure or nonsymmetry. In the all-light trial the true coefficients for pivot column $i$ are $L[I,i]$, and they satisfy the tolerance. Any returned answer differs from them on at most $s(a+\beta)+a$ light positions after multiplication by $C$. Since

$$
 \beta+s(a+\beta)+a<\Delta,
$$

the difference is zero in ideal coordinates. Here the full ideal coefficient matrix has column space equal to the column space of $L$. We get $B=L[I,I]$, and the matrix $T=CBC^{\mathsf T}$ agrees with $L$ on $U\times U$ by symmetry.

In every trial form $H$ from sites whose row of $T-A$ has weight at most $a+\beta$. Keep the candidate if $|H|\ge n-\beta$. The all-light trial passes. Choose a passing candidate of smallest rank. Its rank is at most $k$. On $G=H\cap U$ the rigidity certificate applies with $e=2a+\beta$, since $2\beta+s(2a+\beta)<\Delta$. Thus $T[G,G]=L[G,G]$ and the chosen rank equals $k$. These inequalities follow from $a\le\Delta/(32s^2)$ and $\beta\le\Delta/(64s)$. No step in the selection used the hidden light set.

## 4. Refining the square

Take a full-column-rank basis matrix $P$ for the column space of the chosen $T$ and write $T=PJP^{\mathsf T}$ with $J$ invertible and symmetric. For a left inverse $D$ of $P$, one can use $J=DTD^{\mathsf T}$. With the same $J$ there is a hidden factorization $L=QJQ^{\mathsf T}$ agreeing in coordinates on $G$, meaning $Q_G=P_G$. Indeed $P_G$ has rank $k$ and $L[G,G]=P_GJP_G^{\mathsf T}$. Extend each row by writing its restriction to columns $G$ uniquely in the form $q_iJP_G^{\mathsf T}$. This gives $Q$ with the stated restriction. Since the columns on $G$ span, the factorization extends to the whole matrix. In detail $Q$ spans the column space of $L$ and restriction to rows $G$ is injective on it. Both matrices agree on those rows. Every nonzero vector in the column space of $Q$ has weight at least $\Delta$.

For each site fit the observed row on $H$ to $xJP_H^{\mathsf T}$. In the deterministic version use tolerance $\lfloor\Delta/(8s)\rfloor$. For every uncorrupted site with at most $\Delta/(16s)$ errors away from the hidden set, its true coefficient $q_i$ fits within that tolerance since $p+\beta\le\Delta/(16s)$. Any returned answer must be correct for that site. A different coefficient would give a nonzero vector of weight at least $\Delta-2\beta$ on $G$, while the two fits disagree there in at most $(s+1)\Delta/(8s)$ positions. Use zero for failed fits. The returned coefficient matrix $X$ thus agrees with $Q$ except at most $p+16sm/\Delta$ sites. It contains all light rows correctly and hence has rank $k$. Return $XJX^{\mathsf T}$. This proves Theorem 2.

For the randomized refinement use the stricter acceptance rule of at most $\Delta/8$ actual disagreements on $H$. At least $n-p-16m/\Delta$ sites have a fit with that property, since at most $16m/\Delta$ sites outside the hidden set have more than $\Delta/16$ uncorrupted-column errors. Every qualifying fit is unique by the same distance estimate on $G$.

To find a fit for an individual eligible site, sample a basis of rows of $P_H$ greedily, drawing uniformly from outside the current span. At every step before completion a nonzero linear functional annihilates the current span. On the rows of $P_G$ it is nonzero at least $\Delta-2\beta$ times. Thus the probability of avoiding every disagreement with a qualifying fit is at least $(1-(\Delta/8)/(\Delta-2\beta))^k\ge 2^{-k}$. Solve on that basis and check the actual discrepancy count. For $k=0$ the unique empty coefficient is tested directly.

Perform $\lceil 2^k\log(2n)\rceil$ independent attempts per site. With probability at least one half every site admitting a qualifying fit has been found. Require at least $n-p-16m/\Delta$ successes overall and otherwise repeat. Fill failures by zero. For every explanation, at most $p+16m/\Delta$ sites are outside the guaranteed class and at most as many were left unfilled. On the intersection, uniqueness gives the true coefficients. The number lost is less than $\Delta$, since $m<(\beta+1)(h+1)$ and, more directly, $16m/\Delta\le m/(h+1)$ when $\Delta\ge 32$. If $\Delta<32$, the assumptions force $m=p=0$. Therefore $X$ still has full column rank. Return $XJX^{\mathsf T}$, proving Theorem 3.

## 5. Lower bounds

The additive dependence in Theorem 3 is necessary up to constants. Over the rationals let $n=\Delta$, and let the observation be all ones. Compare the ideal all ones with $vv^{\mathsf T}$, where $v$ is one except on $z\le n$ coordinates where it equals two. Both have rank one and minimum support $n$. They differ on the diagonal at all $z$ chosen sites, forcing the sum of the two deletion costs to be at least $z$. This is compatible with $p=z,m=0$, or with $p=0,m=2zn$. Taking $z$ a sufficiently small fixed fraction of $n$ satisfies the stated hypotheses for large $n$ in either case. The lower bound concerns simultaneous recovery, so no computational assumption is involved.

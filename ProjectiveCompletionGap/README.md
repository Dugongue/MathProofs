# The sharp completion gap for nonspanning projective fibers

Fix a prime power $q$ and $d\ge2$. In each of $d$ parts use the point set of $\operatorname{PG}(s-1,q)$. Put
$$
 N=\frac{q^s-1}{q-1},\qquad
 H=\frac{q^{s-1}-1}{q-1},\qquad Q=q^{s-2}.
$$
Call a relation admissible when each one-coordinate fiber is contained in a hyperplane. A maximum relation has size $M=HN^{d-1}$, or equivalently every fiber is a hyperplane. This maximum is attained by the zero test of a nonzero linear functional on the product of representatives in $\mathbb F_{q^s}$, since each nonzero field multiplier is invertible. Call an admissible relation completable if it is contained in a maximum relation.

**Theorem 1.** For all sufficiently large $s$ in terms of $q,d$, the largest size of a noncompletable admissible relation is
$$
 \boxed{M-d q^{s-2}+1}.
$$
Above this size the maximum completion is unique.

**Theorem 2.** For $d\ge3$ and all sufficiently large $s$, every noncompletable relation at this size arises by the following operation.

1. Start with a maximum relation $R$ and a tuple $a$ outside it.
2. In each of the $d$ coordinate fibers through $a$, intersect the original hyperplane with any hyperplane containing the corresponding point of $a$.
3. Add $a$.

The original maximum relation is unique. For $d=2$ the same construction always attains the sharp bound, without a claim here that it exhausts the cases in that dimension.

Thus for three or more parts the second extremum has a local description even though the permitted maximum relations include zero tests of arbitrary nonsingular twisted multilinear forms. The proof uses the [global tensor stability theorem](../GlobalProjectiveTensor/README.md) only for the two-part base. A compatibility argument for large slices and a punctured projective extension lemma handle the remaining dimensions.

## 1. Defects and separation of maxima

The deficit $D=M-|W|$ of any admissible relation can be counted in any one direction as the sum over its fibers of $H$ minus the fiber size. Two distinct hyperplanes have intersection size $H-Q$ and symmetric difference size $2Q$.

**Lemma 3.** Two different maximum relations in any number $d\ge2$ of parts differ by at least $Q^2$ tuples in each direction.

*Proof.* Take a tuple of disagreement and keep two free coordinates, fixing all others there. The two resulting two-part relations have a pair of corresponding rows with different hyperplanes. At least $2Q$ column indices are affected. At each such column the two column hyperplanes differ by $Q$ entries in each direction. In fact this proves the stronger bound $2Q^2$. $\square$

In particular for all sufficiently large $s$, any admissible relation of deficit at most $dQ$ has at most one completion. The operation of Theorem 2 removes exactly $Q$ entries from each of $d$ fibers, whose old entries are disjoint because they meet only at the absent tuple. It adds just one point. Every fiber other than those through $a$ has only lost entries, so the result is admissible. Any maximum relation containing it would miss at most $dQ$ old tuples and hence be the old maximum by Lemma 3, contrary to the addition. This gives the lower example for all $d$ and also proves the claimed uniqueness of an original maximum at the stated distance.

## 2. The two-part base

Here $d=2$. Assume $D\le2Q-1$. We prove that noncompletability forces equality. The density deficit below $1/q$ is
$$
 1/q-|W|/N^2=1/(qN)+D/N^2=O_q(1/N).
$$
By [global tensor rigidity, Theorem 1](../GlobalProjectiveTensor/README.md), $W$ differs on $O_q(N)$ entries from the zero relation $Z$ of a nonzero twisted bilinear form. That theorem applies as the field is fixed and the displayed deficit tends to zero. The ingredients used there are the separate hyperplane containment, exact projective lifts on random bounded-dimensional restrictions and correction of approximate additivity. We need only the linear error bound.

Write $c$ for the number of singular rows of this form, i.e. rows where it vanishes identically. The number of singular columns is the same by rank-nullity after untwisting coordinates. Each singular row loses at least $N-H=qQ$ entries in $W$, so $c=O_q(1)$.

Choose a containing hyperplane for each row and each column of $W$. Call a nonsingular row exceptional if its chosen hyperplane differs from the hyperplane in $Z$, and write $u$ for their number. Use $v$ for the analogous column count. Each exceptional row loses at least $Q$ entries from $Z$, as does each exceptional column, hence $u,v=O_q(1)$.

The set $Z$ has size $M+cqQ$. Any new entry in $W\setminus Z$ lies at the intersection of an exceptional row and an exceptional column. Counting losses from the singular and exceptional rows and columns and subtracting a bound for double counting gives
$$
 \begin{aligned}
 |Z\setminus W|&\ge 2cqQ+(u+v)Q-(c+u)(c+v),\\
 |W\setminus Z|&\le uv,\\
 D&\ge(cq+u+v)Q-(c+u)(c+v)-uv .
 \end{aligned}
$$
The subtracted quantities are bounded in terms of $q$ only. For large $s$ this implies $cq+u+v\le2$.

If $c>0$, necessarily $q=2$, $c=1$, $u=v=0$, giving $D\ge 2Q-1$. Suppose $c=0$. The relation $Z$ is maximum, so noncompletability requires at least one new entry. Thus $u=v=1$ and the unique possible crossing is new. That crossing cannot double count a loss from $Z$. Hence the total lost is at least $2Q$, giving $D\ge2Q-1$. This finishes the two-part assertion.


## 3. A punctured two-part relation

Consider two point spaces $X,Y$ as above, with distinguished points $a,b$. Suppose a relation $P$ is specified at every entry except $(a,b)$. Each row at $x\ne a$ is a hyperplane and each column at $y\ne b$ is a hyperplane. We impose no hypothesis on the two punctured fibers.

**Lemma 4.** For all sufficiently large $s$ one of the following occurs.

- The two punctured fibers are traces of hyperplanes and can be filled consistently at $(a,b)$ to give a maximum relation.
- Both punctured fibers contain all $N-1$ of their specified entries.

*Proof.* Let $F:X\setminus\{a\}\to\mathbb P(Y_{\rm vec}^*)$ be the map giving the normals of the full rows, where $Y_{\rm vec}$ is the underlying vector space. For a line avoiding $a$, the $q+1$ corresponding row hyperplanes cover every column except possibly $b$, since each full column meets that line. By [the pencil cover lemma](../ExactProjectiveFibers/README.md), a family of $q+1$ hyperplanes missing fewer than $(q-1)N/q^3$ points must be the distinct members of a pencil. Thus $F$ maps every line avoiding $a$ bijectively onto a line. We give the extension argument, including the possibility that a projection collapses some lines through $a$.

Choose two distinct source hyperplanes $L_1,L_2$ avoiding $a$. On each $L_i$ the restriction is an injective projective line map, hence is induced by a semilinear injection on its vector space. This is the elementary one-variable projective geometry argument of [Section 1 of the fiber discrepancy proof](../ProjectiveFiberDiscrepancy/README.md). We take $s\ge4$. Each image is a hyperplane in the dual point space.

For each $x$ outside $L_1\cup L_2\cup\{a\}$ there are at least two distinct lines through $x$ avoiding $a$ and meeting $L_1,L_2$ in distinct points. Indeed choose a point of $L_1\setminus L_2$ and join it to $x$. At most one such choice gives a line through $a$, and distinct choices give distinct lines. Every such line has its image determined as a line by the two known image points.

If the image hyperplanes coincide, this shows that all values of $F$ lie in that common dual hyperplane. A point of $Y$ annihilated by the entire hyperplane therefore belongs to all $N-1$ specified full rows. It must be $b$, since all other columns have size $H<N-1$. Counting the total entries by rows and by columns shows that the punctured row and column have the same size, proving the second alternative.

Otherwise, the semilinear lifts on $L_1,L_2$ agree projectively on their intersection of vector dimension $s-2\ge2$. The twists are equal and the lifts can be rescaled to agree as vectors there, by comparing two independent vectors, their sums and their scalar-weighted sums. Glue them by addition on the sum of the two spaces. The resulting semilinear map is bijective because the distinct image hyperplanes span. It induces $F$ at all specified points. Indeed for every remaining $x$ the two lines found above have distinct image lines under this bijection. Their intersection forces the value at $x$.

The incidence relation defined by that bijection to the dual has all rows and columns hyperplanes. It agrees with the given full rows. Every full column agrees with its predicted hyperplane except possibly at $a$, so it agrees everywhere because distinct hyperplanes differ in $2Q$ points. This gives a consistent completion. $\square$

## 4. Gluing the large slices

Proceed by induction on $d$, with $d\ge3$. Suppose $D\le dQ-1$. A slice fixing a single point in one part has $d-1$ free variables. Call it good if its deficit from $HN^{d-2}$ is strictly less than $(d-1)Q-1$. By induction a good slice has a unique maximum completion. Summing the slice deficits over the fixed coordinate gives $D$ for each direction. Since $2((d-1)Q-1)>dQ-1$ for large $s$, at most one slice per direction is not good. Choose one exceptional point in each part, taking the index of that slice if present and an arbitrary point otherwise. Write $a$ for the tuple of those points. Use the completions only at nonexceptional indices.

We claim the chosen slice completions agree on every pairwise intersection. Fix two such slices $A,B$ in distinct directions $i,j$, a third direction $k$, and values of all remaining variables. On the resulting $k$-fiber both completions are hyperplanes. For each nonexceptional $k$-value $x$, compare at this point via the completion $C_x$ fixing $k=x$.

If $A$ and $C_x$ disagree at the point, their $j$-fibers there are distinct hyperplanes both containing the original $j$-fiber. That original fiber loses at least $Q$ entries from the maximum. Different $x$ give different $j$-fibers, so at most $D/Q$ choices of $x$ exhibit this disagreement. Comparing $B$ to $C_x$ uses $i$-fibers and gives the same bound. Thus the two $k$-hyperplanes differ on at most $1+2D/Q<2Q$ points for large $s$, including the exceptional $k$-value. They coincide, proving the claim.

The completions define a single relation $P$ on all tuples except $a$, containing every original entry there. Every fiber whose fixed coordinates include a nonexceptional point is a hyperplane. Only the $d$ punctured fibers through $a$ remain to be understood. Their specified sizes are all the same number $L$, since in each direction
$$
 |P|=M-H+L .
$$

## 5. The only small obstruction

Apply Lemma 4 in any pair of directions with the other coordinates fixed at the exceptional points. If $L=N-1$, then on each punctured fiber the original relation must omit at least $N-1-H=qQ-1$ specified entries. These losses are disjoint. Allowing the original relation also the tuple $a$ gives
$$
 D\ge d(qQ-1)-(qQ-1)-1=(d-1)(qQ-1)-1 .
$$
Since $(d-1)q>d$ for $d\ge3$ and $q\ge2$, this is impossible for large $s$.

Thus the first alternative of Lemma 4 holds for every pair. Each punctured fiber extends to a hyperplane, with membership at $a$ forced by whether $L=H-1$ or $L=H$. The choices therefore agree. We obtain a maximum relation $R$ containing $W$ off $a$.

If $W$ is noncompletable, necessarily $a\in W\setminus R$. Each coordinate fiber of $W$ there lies in a hyperplane through the corresponding point of $a$, different from the fiber hyperplane of $R$. Thus $W$ omits at least $Q$ of the old entries on each of these fibers, and the losses are disjoint. Its only possible gain is $a$. Hence
$$
 D\ge dQ-1 .
$$
Equality forces no other losses and the full intersection with the new hyperplane in each old fiber. This is precisely the construction of Theorem 2. The induction and both theorems follow. $\square$

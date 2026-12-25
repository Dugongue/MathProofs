# A frequent element when disjoint members generate two fifths of the family

**Theorem.** Let $\mathcal S$ be a finite union-closed family of sets containing $k\ge 1$ pairwise disjoint nonempty members $G_1,\ldots,G_k$. If

$$
|\mathcal S\cup\{\varnothing\}|\le \frac52\,2^k,
$$

then some element belongs to at least half the members of $\mathcal S$.

The conclusion concerns uniform frequencies. The argument allows arbitrary extra rows, including those cutting across several of the disjoint members or extending beyond their union.

## 1. Partition and completion

Adjoin the empty row throughout. Removing it at the end can only increase the frequency of any element. The $2^k$ unions of the $G_i$, called blocks below, form a cube. The remaining rows have total size $e\le3/2$ in units of $2^k$. Use these units for every class size.

Order the blocks. A row is partial in a block when it meets that block without containing it. Group the remaining rows by their part outside the blocks and, if there is any partial block, also by the first such block $i$ and the exact partial subset $P\subset G_i$ there. Call this a class assigned to $i$. A row with no partial block is in an unassigned class.

In each assigned class the $k-1$ other block entries determine the row. Replacing any of them by the full block preserves the class, by union with the corresponding $G_j$. The same holds for all $k$ entries of an unassigned class. In a uniform sample from any class of $M$ rows the expected number of nonfull entries among the varying blocks is at most $\frac12\log_2 M$. Indeed, conditional on all other entries the varying entry is uniform on $b$ options including the full block. The probability $1-1/b$ of a nonfull entry is at most $\frac12\log_2 b$ for integers $b\ge1$, by equality at one and two and derivative comparison thereafter. Summing the conditional entropies in bits gives at most $\log_2 M$ by the chain rule.

Choose one point $x_i$ per block. The generated cube averages $k/2$ chosen points per row. Unassigned classes also average at least $k/2$ since they have at most $2^k$ rows. An assigned class of size $z=M/2^k$ with fixed partial subset $P$ in block $i$ averages at least

$$
k/2-1-\tfrac12\log_2 z+\mathbf1_{\{x_i\in P\}},
$$

where $x_i$ is the chosen point there. For now choose in each block a point maximizing the total size of its assigned classes hit in this way. Thus, writing $z_j,P_j$ for the classes assigned to a given block and their partial subsets, it suffices that in every block

$$
\sum_j g(z_j)\le H,\qquad
g(z)=z(1+\tfrac12\log_2 z),\qquad
H=\max_{x\in G_i}\sum_{j:x\in P_j} z_j. \tag{1}
$$

Indeed multiplying the average bounds by class sizes then gives average at least $k/2$ on the whole family. A chosen point has frequency at least $1/2$ by averaging over the $k$ points.

Call a block bad if (1) fails. When it fails we will either reorder the blocks to make (1) hold everywhere, or recover its loss by recording partial entries of another block.

## 2. Bounds on the loss

Let $z_j$ be the assigned class sizes in one block. Write $t=\sum_j z_j$, $b=\max_j z_j$ and

$$
D=\sum_j g(z_j)-b.
$$

Use $b=0$ for no classes and $g(0)=0$. The actual loss in (1) is at most $D$, as $H\ge b$. Call a size active if it exceeds $1/4$, so precisely the positive terms in the sum are active. Write $s$ for the sum of active sizes.

**Packing bound.** If $D>0$, then $s>1$ and $D\le \frac12 s\log_2 s$. If also $b\le1/2$, then $s>9/8$.

Indeed, for fixed $s,b$ with $s>0$, the sum on active sizes is at most

$$
l g(b)+g(s-lb),\qquad l=\lfloor s/b\rfloor,
$$

by convexity, shifting mass between pairs towards zero and $b$ until at most one value lies strictly between the two. After subtracting $b$ this expression is convex in $b$ on each interval $[s/(l+1),s/l]$. At $b=s/j$ it is

$$
s\left(1+\tfrac12\log_2(s/j)-1/j\right)
\le \tfrac12 s\log_2 s,
$$

since $j\,2^{2/j-2}\ge1$ for every positive integer $j$ (equality at one and two, then increasing). This proves the first part. For $1<s\le9/8$ restrict the comparison to $b\le1/2$. Its endpoints $s/j$ have $j\ge3$ and $j\,2^{2/j-2}\ge3\,2^{-4/3}>9/8$. At $b=1/2$ the difference is $g(s-1)\le0$. This proves the second part.

**Loss bound with a second block.** Suppose $D>0$ and $0<M<1/2$ satisfy

$$
t\le3/2-M,\qquad \sum_j(z_j-M)_+\le1/2. \tag{2}
$$

Then $D\le 2M/3$.

To prove this, let $L=\ln 2>9/13$, for example by the first three terms of the series for $2\operatorname{arctanh}(1/3)$. For $z\ge1/4$ put $B(z)=g(z)/(z-1/4)$, extended continuously. It is increasing and concave since

$$
B(z)=\frac1{2L}\int_0^1\frac{4z}{1+u(4z-1)}\,du.
$$

In particular $B(1/4)=1/(2L)$, $B'(1/4)=1/L$, $B(1/2)=1$ and $B'(1/2)=2/L-2$. With $h$ the number of active sizes, we have

$$
D\le B(b)\sum_{\rm active}(z_j-1/4)-b
\le B(b)\big(1/2+h(M-1/4)\big)-b. \tag{3}
$$

The first inequality omits nonpositive terms, and the second uses (2).

* If $M\le1/6$, we have $h\ge2$ because $b\le M+1/2$ and $s>1$. Thus $D\le B(b)/3-b\le B(1/4)/3-1/4<0$, a contradiction, where the middle inequality follows from the derivative bound.
* If $1/6<M\le1/4$, then $D\le B(b)/2-b\le 1/(4L)-1/4<1/9$.
* If $M>1/4$, we have $s\le t<5/4$. At $s\le6/5$ the packing bound gives $D\le(3/5)\log_2(6/5)<1/6$, using $\ln(1+x)\le x-x^2/2+x^3/3$ at $x=1/5$. Otherwise $M<3/10$. When $b\le1/3$ we have $D\le s(1-\frac12\log_2 3)-b < (5/4)/4-1/4<1/6$. For $1/3<b\le1/2$ the packing bound with upper limit $1/2$ gives $D\le 1/2+g(s-1)-b<1/6$. Finally, if $b>1/2$ there are at most three active sizes since $s<5/4$. Then (3) gives $D\le(13/20)B(b)-b\le13/20-1/2<1/6$ by the derivative bound at $1/2$.

This proves the loss bound.

## 3. A last block cannot be bad

In the last block all assigned classes are specified by their outside part and fixed partial subset, with all other entries empty or full. Thus $z_j\le1/2$. Suppose this block is bad. We have $s>9/8$ and there must be at least three active sizes.

No two active subsets can meet. Indeed, a meeting pair would give $H$ at least their sum, greater than $1/2$. With three active sizes that sum exceeds the remaining size, so $\sum_j g(z_j)\le s/2\le H$. With four or more, $\sum_j g(z_j)\le1/2$ by convexity. For the latter bound, keep the active sizes in $[1/4,1/2]$ and move mass towards the endpoints with total at most $3/2$. Four sizes can reach at most two upper endpoints and two lower ones at full budget, and five can reach at most one upper endpoint and four lower ones. Six active sizes are impossible.

Select three pairwise disjoint active subsets. Each class gives an increasing collection of patterns on the other $k-1$ blocks of density $2z_j$ in the fair cube. Two such collections have intersection density at least $4z_j z_l$ by positive correlation of increasing events. This follows by induction on the number of bits, conditioning on the last bit and observing that the two conditional means increase together.

At each pattern in the intersection, unite the two corresponding rows. The outside part is fixed and the partial subset is $P_j\cup P_l$, still proper because it misses the third nonempty subset. This gives a class of size at least $2z_j z_l>1/8$. The three pairs give three different classes, each inactive since its subset intersects an active subset and is different from it. We therefore have $e>s+3/8>3/2$, impossible.

## 4. Recovering the loss from a second block

If at most one block has total partial size greater than one, put it last (or order arbitrarily if none). Section 3 and the packing bound give (1) everywhere. Otherwise put two blocks of total partial size greater than one first and second, in that order, and call them $i,j$. Only $i$ could be bad since its assigned classes have total size $t>1$, leaving at most $3/2-t<1/2$ assigned elsewhere. Assume it is bad.

For every class of $i$ of size $z_l$, write $u_l$ for the size of its rows partial in $j$. Put $M=\max_l u_l$. Completing $i$ in this class injects these rows into classes assigned to $j$, by the fixed partial subset at $i$. Therefore $M\le e-t\le3/2-t$. Further, $\sum_l(z_l-u_l)<1/2$ since the rows partial in $j$ have total size greater than one and are all outside the generated cube. Thus $M>0$ and the hypotheses (2) hold. The loss on $i$ is at most $2M/3$.

Fix a class of $i$ attaining $M$, of size $z$. Condition a uniform row from it first on its entry in block $j$. Write $f$ for the probability of a full entry there, $r=M/z$ for the probability of a partial entry, $q$ for the largest probability of one particular partial entry, and $\mathcal H$ for the entropy of this entry in bits, including the empty and full possibilities. The full entry is at least as likely as every other one by the completion injection.

We claim

$$
f-1+\tfrac12\mathcal H+q\ \ge\ \tfrac23 r. \tag{4}
$$

Order the outcomes by decreasing probability, starting with full, and fix this order. Each probability vector with that order is a convex combination of the uniform vectors on initial segments. Indeed a drop from $p_d$ to $p_{d+1}$ has coefficient $d(p_d-p_{d+1})$ with terminal probability followed by zero. In this order $q$ and $r$ are linear, using the first partial outcome for $q$. Thus by concavity it suffices to check the uniform vectors. If none of the first $d$ outcomes is partial we have equality at $d=1,2$. Otherwise $q=f=1/d$, $r\le1-1/d$, and the sufficient scalar bound is

$$
\tfrac12\log_2 d-\tfrac53+\frac{8}{3d}\ge0
\qquad (d\ge2\ \text{an integer}).
$$

It holds at two and three by direct substitution (use $\log_2 3>14/9$ from $3^9>2^{14}$), is equality at four, and increases thereafter by differentiation. This proves (4).

In this selected class, repeating the completion argument of Section 1 after recording the entry at $j$ improves the average lower bound by

$$
f-1+\tfrac12\mathcal H+\Pr(x_j\text{ lies in the partial entry at }j).
$$

Indeed there is one fewer varying block, the mean remaining log class size in bits drops by $\mathcal H$ by the chain rule, and the contribution of block $j$ is counted directly. All remaining varying blocks can still be completed at fixed entry in $j$.

It remains to choose $x_j$ compatibly with its own assigned classes. Put $v=zq$ and let $y$ be the largest size of a class assigned to $j$. The partial entry giving $q$ in the selected class maps by completion of $i$ to a single class of $j$ with that same partial subset and outside part. Its size is at least $v$. Thus the best point in block $j$ hits partial entries of total size at least $\max(y,2v)\ge y/2+v$ across the selected class and the classes assigned to $j$ together. Meanwhile the total $\sum g(z_l')$ over the sizes $z_l'$ assigned to $j$ is at most $y/2$, since their sum is less than $1/2$, at most one exceeds $1/4$, and $g(y)\le y/2$.

Consequently the net improvement from the selected class after also paying the entire cost of the classes assigned to $j$ is at least

$$
z(f-1+\tfrac12\mathcal H)+v\ge \tfrac23 M
$$

by (4). This cancels the loss on $i$. Points in $i$ and the remaining blocks are chosen as in Section 1. Thus the average number of chosen points is at least $k/2$ as required. $\square$


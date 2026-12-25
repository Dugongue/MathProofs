# Disjoint members generating at least half of a union-closed family

Let $\mathcal S$ be a finite union-closed family of sets on a finite ground set. Suppose $\mathcal S$ contains $k\ge1$ pairwise disjoint nonempty members $G_1,\ldots,G_k$ and

$$
|\mathcal S\cup\{\varnothing\}|\le 2^{k+1}.
$$

**Theorem.** Every probability law on $\mathcal S$ with maximum element frequency $p\le1/2$ satisfies

$$
H(X)\le (\log_2|\mathcal S|)\,h(p),
$$

where $H$ is entropy in nats and $h$ is binary entropy in nats. Thus some element occurs in at least half the family, by applying the bound to the uniform law if all frequencies were below half.

The $2^k$ unions of the indicated members, counting the empty union, form a cube. Extra rows may intersect the blocks arbitrarily and may use outside elements. The proof treats all extra rows simultaneously. It assigns weights according to fiber size, using union closure a second time to control competition for weight within a single block.

## 1. A completion inequality

Let $\mathcal A$ be a nonempty family of $M$ tuples with a designated full value in each coordinate. Assume that changing any coordinate to full preserves membership. Write $L$ for the number of coordinates different from full. For $y\ge1$,

$$
F(y)=\sum_{A\in\mathcal A}y^{L(A)}\le M^{\log_2(1+y)}. \tag{1}
$$

Indeed, sample proportionally to $y^{L(A)}$. Upon fixing all other coordinates, a nonempty fiber has one full choice and some number $b$ of alternatives. Its entropy is $\ln(1+by)-r\ln y$, where $r=by/(1+by)$. This is at least

$$
r\left(\frac{1+y}{y}\ln(1+y)-\ln y\right)
$$

because $(1+z)\ln(1+z)/z$ is increasing for $z>0$, and the zero-alternative case is immediate. Summing the coordinate entropies conditioned on all other coordinates gives a lower bound for joint entropy by the chain rule. Hence

$$
\ln F(y)-\mathbb E[L]\ln y\ge
\mathbb E[L]\left(\frac{1+y}{y}\ln(1+y)-\ln y\right).
$$

Since $\mathbb E[L]=yF'(y)/F(y)$, this says that $\ln F(y)/\ln(1+y)$ is nonincreasing. Evaluation at one gives (1).

## 2. The partition of the extra rows

First include the empty set, writing $\mathcal F=\mathcal S\cup\{\varnothing\}$, $m=|\mathcal F|$, $e=m/2^k-1$ and $\delta=\log_2(1+e)$. Thus $0\le e\le1$, $0\le\delta\le1$. Remove the generated cube temporarily. Partition the remaining rows as follows.

* If the part outside $\bigcup_i G_i$ is nonempty, fix that part exactly. Call this an outside class.
* Otherwise fix the first block $i$ in which the row is partial, meaning its intersection $P$ with $G_i$ is nonempty and proper. Fix $P$ exactly. Call this a partial class with label $(i,P)$.

Write $z_j$ for the size of class $j$ divided by $2^k$, so $\sum_j z_j=e$. Within each class we may complete any varying block by union with its whole $G_i$. In a partial class the fixed block is excluded from this operation. For each class let $P_j$ denote its fixed nonempty part, outside or partial as appropriate.

We need one constraint on the class sizes.

**Lemma.** Three partial classes on the same block whose fixed parts are pairwise disjoint have combined normalized size at most $9/10$.

**Proof.** Suppose the sum exceeds $9/10$. All other extra rows have normalized size $d<1/10$. Within each selected class call a row clean if all other blocks are empty or full. Completing the fixed block injects the nonclean rows of that class into the other extra rows, since there remains a partial block elsewhere. Thus the three normalized clean sizes $c_i$ sum to more than $9/10-3d>3/5$. Each is at most $1/2$.

The clean choices in each class form an increasing family of bit patterns on the other $k-1$ blocks, of density $2c_i$. Two such pattern families intersect in density at least $4c_i c_j$. Indeed increasing indicators on independent fair bits have nonnegative covariance, by induction conditioning on the last bit and observing that the two conditional means increase together. At every common pattern take the union of the corresponding two clean rows. Its fixed part is the union of the two labels, still proper since the third nonempty label is disjoint. The three pairs produce distinct labels outside the original three. Consequently

$$
d\ge2\sum_{i<j} c_i c_j>1/10.
$$

For the strict inequality, at fixed sum the pair sum is minimized by maximizing the sum of squares. Move mass from a smaller to a larger entry until one is zero or the other is $1/2$. At total $3/5$ the resulting extremal triple is $(1/2,1/10,0)$, and any larger total gives a strictly larger pair sum. This contradiction proves the lemma.

## 3. Weights for all classes at once

Fix $0<q<1$ and put

$$
r=\log_2(1+1/q),\qquad
\beta=\frac{(r-1)\ln2}{\ln(1/q)}.
$$

One has $1/2\le\beta\le1$ by $\sqrt{1/q}\le(1+1/q)/2\le1/q$. Write $[x]_+=\max(x,0)$. Give each partial class the demand

$$
D_j=[1+\beta\log_2(2z_j)]_+,
$$

and each outside class the demand $D_j=[\beta\log_2(2z_j)]_+$.

We claim there are nonnegative weights $w$ on the elements, of sum $k+\delta$, giving each block weight at least one and each $P_j$ weight at least $D_j$. No more than $\delta$ weight will be needed outside the mandatory unit per block.

To see this, consider one block, ignoring zero demands. If two fixed parts meet, they may be served by their larger demand placed on a common point. Keep that point and demand for this pair, and pay all remaining demands individually. Use such a pairing when there are exactly three positive demands with an intersecting pair. For any other number, treat each demand individually. Let $l$ be the resulting number of payments. The payments are demands from distinct classes with combined normalized size $s\le e$. For $l>0$, concavity of the logarithm bounds their total by

$$
l\left(1+\beta\log_2(2s/l)\right). \tag{2}
$$

The following bounds show that the cost on a block is at most $1+\log_2(1+s)$.

* For $l=1$, the demand is at most one if $s\le1/2$, and at most $1+\log_2(2s)$ otherwise.
* For $l=2$, (2) is at most $2+\log_2 s\le1+\log_2(1+s)$.
* For $l=3$, the lemma gives $s\le9/10$. The bound $3+(3/2)\log_2(2s/3)\le1+\log_2(1+s)$ follows by checking the right endpoint, since $s^{3/2}/(1+s)$ increases. At that endpoint $16(3/5)^3<(19/10)^2$.
* For $l\ge4$, the bound $l+(l/2)\log_2(2s/l)\le1+\log_2(1+s)$ follows by checking $s=1$, since $s^{l/2}/(1+s)$ increases. At one the left side equals two for $l=4$ and decreases thereafter by differentiation.

To pay across blocks, observe that **any block needing more than one unit uses more than half the normalized size**. Indeed at $s\le1/2$, (2) is at most $l-(l/2)\log_2 l\le1$ for every integer $l\ge1$ (check one and two, then use monotonicity for $l\ge2$). Hence at most one block needs extra weight. A positive outside demand also uses more than half the normalized size, so is unique and incompatible with such a block. It costs at most $\log_2(2e)\le\delta$. This proves the claim by filling any unused block allowances and assigning any remaining weight within a block.

## 4. The partition sum

Write $w(A)=\sum_{i\in A} w_i$. In a class with $b$ varying blocks ($b=k$ outside and $b=k-1$ for a partial class), each full varying block gives at least one unit of weight. Applying (1) with $y=1/q$ yields

$$
\sum_{A\text{ in class }j}q^{w(A)}
\le q^{D_j+b}(2^k z_j)^r
=(1+q)^k q^{D_j+b-k} z_j^r
\le (1+q)^k z_j\frac{2q}{1+q}.
$$

The last step uses $D_j+b-k\ge\beta\log_2(2z_j)$ and $2^{1-r}=2q/(1+q)$.

The generated cube contributes at most $(1+q)^{k-1}(1+q^{1+\delta})$ if all spare weight is on the blocks. This follows by convexity of $x\mapsto\ln(1+q^{1+x})$, maximizing the sum on the simplex of spare weights at a vertex.


For $a=1+\delta\in[1,2]$ one has

$$
(1+q)^a-1-q^a\ge (2^a-2)q=2eq, \tag{3}
$$

since the left side is concave in $q$ on $[0,1]$ and vanishes at zero. Thus if no outside class has normalized size greater than $1/2$, all spare weight may indeed go on the blocks. Adding the class bounds to the generated cube and using (3) gives

$$
\sum_{A\in\mathcal F}q^{w(A)}\le(1+q)^{k+\delta}. \tag{4}
$$

## 5. One large outside class

Suppose an outside class has normalized size $z>1/2$. The generated cube does not see weight on outside elements, so we adjust the allocation. Place all $\delta$ spare weight on one element of that outside part. Give each block exactly one unit. Put $t=e-z$. The large class contributes at most $(1+q)^k q^\delta z^r$ by (1). We can limit the other extra rows to a total of $(1+q)^k t^r$, trivially if $t=0$. Indeed, for $t>0$ give each remaining partial class demand $[1+\beta\log_2(z_j/t)]_+$. These demands together cost at most one because for $l$ positive payments their sum is at most $l-(l/2)\log_2 l\le1$. No further outside weights are needed. The class calculation now bounds each remaining contribution by $(1+q)^k z_j t^{r-1}$.

For fixed $e$ the function $q^\delta z^r+(e-z)^r$ is convex on $[1/2,e]$. At both endpoints it is at most $(1+q)^\delta-1$.

* At $z=e$, we have $q^\delta e^r\le qe$ since $\beta\log_2(1/e)\ge1-\delta$ by $(1+e)/2\ge\sqrt e$. Here $qe\le(1+q)^\delta-1$ by concavity.
* At $z=1/2$, use $(e-1/2)^r\le(e-1/2)2^{1-r}$. The resulting bound is $q(q^\delta+2e-1)/(1+q)$, at most $(1+q)^\delta-1$ by (3).

The generated cube contributes $(1+q)^k$, proving (4) also in this case.

## 6. Entropy and empty deletion

Set $d=\log_2 m=k+\delta$. For each $u>0$, use (4) at $q=\exp(-u/d)$ and put $v=w/d$, a probability vector. This gives

$$
\sum_{A\in\mathcal F}\exp(-u v(A))\le B(m),\qquad
B(x)=(1+\exp(-u/\log_2 x))^{\log_2 x}.
$$

If the empty row must be deleted, the sum decreases by one. For $x>1$ write $P=1/(1+\exp(u/\log_2 x))$. Then $B'(x)=(B(x)/x)h(P)/\ln2\le1$ by differentiation, with $B(1)=1$ by continuity. Thus $B(m)-1\le B(m-1)$.

For $|\mathcal S|>1$ relative entropy against the normalized summands now gives $H(X)\le\ln B(|\mathcal S|)+up$, since $\mathbb E v(X)\le p$. At $0<p<1/2$ take $u=(\log_2|\mathcal S|)\ln((1-p)/p)$ to get the claimed bound. The endpoints follow from determinism at zero and the support bound at half. A one-row family has zero entropy. This completes the proof.

## 7. Criteria in terms of individual classes

Drop the hypothesis $m\le2^{k+1}$, keeping the disjoint members and the partition in Section 2. Write $R=m/2^k\ge1$ and retain $z_j$ as the class size divided by $2^k$. The following criteria use no fixed bound on $R$.

**Frequent element.** If every outside class satisfies $z_j\le1$ and every partial class satisfies $z_j\le1/4$, then some element occurs in at least half the family.

Indeed by (1), differentiating at $y=1$ from the right, the average number of nonfull entries in a completion-closed family of size $M$ is at most $(\log_2 M)/2$. In a class $j$ there are $k-\eta_j$ varying entries with $\eta_j=1$ for a partial class and zero otherwise. The average number of full blocks there is at least

$$
k-\eta_j-(k+\log_2 z_j)/2\ge k/2.
$$

The generated cube averages exactly $k/2$ full blocks. Hence some block is full on at least half the rows, including the empty row in the denominator. Any of its points suffices.

**Sharp entropy.** Put $b=1+(\ln R)/2$. If every outside class satisfies $z_j\le 2^{-b}$ and every partial class satisfies $z_j\le 2^{-b-2}$, then the sharp entropy bound holds for every law.

Choose one point of each block and distribute probability mass $v$ uniformly over those $k$ points. In the notation of Section 6 let $q=\exp(-u/k)$, $r=\log_2(1+1/q)$ and $\tau=2q/(1+q)=2^{1-r}$. The generated cube contributes exactly $B(2^k)=(1+q)^k$. By the class calculation of Section 4 with no demand, the contribution from class $j$ divided by $B(2^k)$ is at most

$$
q^{-\eta_j}z_j^r\le z_j\tau^b,
$$

since $\tau^2\le q$. It therefore suffices to show $B(m)/B(2^k)\ge1+(R-1)\tau^b$.

By the derivative formula of Section 6, $d\ln B(x)/d\ln x$ increases for $x>1$ and equals $s=h(\tau/2)/\ln2$ at $x=2^k$. Thus the ratio is at least $R^s$. We have $s\ge\tau(2-\tau)\ge\tau$, since the power series

$$
\ln2-h((1-v)/2)=\sum_{j\ge1}\frac{v^{2j}}{2j(2j-1)}
$$

obtained by integrating the series for $\operatorname{arctanh}v$ is at most $v^2\ln2$ on $[0,1]$ by nonnegativity and evaluation at one. Also $1-s\le(1-\tau)^2\le-\tfrac12\ln\tau$, the last inequality following by differentiation and $4\tau(1-\tau)\le1$. Consequently

$$
R^s-1\ge(R-1)sR^{s-1}\ge (R-1)\tau^{1+(\ln R)/2}.
$$

This gives the required bound, and Section 6 applies unchanged. For example, taking a cube on $k$ singleton blocks and adjoining $l$ nested nonempty outside sets each together with all $k$ blocks gives outside classes of size one. Here $m=2^k+l$. Even $l=2^{2k}$ satisfies the sharp criterion for $k\ge3$, since $b\le1+(k+1)(\ln2)/2\le k$. Thus the class criterion can apply at unbounded ratios $m/2^k$.

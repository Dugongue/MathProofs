# A linear threshold for rational Shannon capacity

**Theorem.** Write a positive nonintegral rational $r$ in lowest terms with denominator $k\ge2$. Let $u\in\{1,\ldots,k-1\}$ be the residue of $kr$ modulo $k$. Put

$$
n=k+u,\qquad N=n(k+1),\qquad \tau=N/k,\qquad
d=\begin{cases}2&u\le k-2,\\3&u=k-1.\end{cases}
$$

Whenever $r\ge dk+\tau$, a graph of Shannon capacity exactly $r$ exists on at most $2dN+\lfloor r\rfloor$ vertices. In particular **every $r\ge5k+1$ suffices**. For $u\le k-2$, even $r\ge4k$ suffices.

There is also a pair of this order differing by one edge, with the same independence number, whose capacities are $r$ before adding the edge and strictly below $r$ afterwards. One extra vertex makes both graphs connected of diameter two. The construction of a graph of capacity $r$ is explicit. Selecting the last graph of capacity $r$ before a strict drop is existential.

Recall that $\alpha_j(G)$ counts the maximum number of length-$j$ words such that any two words differ somewhere by a pair of distinct nonadjacent symbols. The Shannon capacity is $\sup_{j\ge1}\alpha_j(G)^{1/j}$. No finite power can attain a reduced nonintegral rational capacity since its positive powers are nonintegral.

## A general pair from partitions

Consider a set $E$ of size $N$ carrying $d$ partitions into classes of size $k+1$. Assume classes from different partitions meet in at most one point. The vertices are $(a,e)$ for a partition $a$ and $e\in E$. Give that vertex the label consisting of its class in partition $a$ with $e$ removed. Let $P$ join disjoint labels and let $D$ be its complement. Set $A=dk$ and $M=dN=A\tau$.

We claim that $\alpha_1(P)=\Theta(P)=A$ and $\Theta(D)\le\tau$. We use the following form of the [Lovász bound](https://www.sfu.ca/~mdevos/notes/semidef/lovasz-theta.pdf). A real symmetric matrix $C$ with diagonal one and zeros at distinct nonneighbors certifies capacity at most $t>0$ if $tC\succeq J$, with $J$ the all-ones matrix. Indeed $C$ is positive semidefinite and the tensor product order gives $t^j C^{\otimes j}\succeq J^{\otimes j}$. Restrict to a code where the tensor product is the identity. Certificates add on disjoint unions by block sums and the weighted Cauchy–Schwarz inequality.

For $D$ take the Gram matrix of label indicators normalized to unit length. Their squared overlap with the normalized all-ones vector is $k/N$, giving the claimed bound by projection. In $P$ all labels containing one given ground point form an independent set of size $dk$. The matching upper bound is the key step.

## A certificate for disjointness

Let $R_a$ be the $N$ by $N$ same-class matrix of partition $a$, with diagonal included. Define

$$
H_a=R_a/k-I,\qquad Z=I+\left(k-1-\frac{k}{d}\right)J_N,
$$

and let $G$ have order $d$, diagonal one and all off-diagonal entries $-1/(d-1)$. Put

$$
C_{ab}=\frac{J_N}{dk}+G_{ab} H_a Z H_b.
$$

Both $Z$ and $G$ are positive semidefinite for $k,d\ge2$. Thus $C-J_M/(dk)$ is positive semidefinite by block-diagonal congruence of $G\otimes Z$. Since $H_a\mathbf1=\mathbf1/k$ and $R_a^2=(k+1)R_a$, the diagonal blocks are

$$
C_{aa}=I+\frac{k-1}{k^2}(J_N-R_a).
$$

They have the required diagonal and vanish on different vertices of the same class. For $a\ne b$ suppose the labels at $(a,e),(b,f)$ intersect. The original classes have exactly one common point, different from both omitted points. In particular $e\ne f$, and neither omitted point belongs to the other class. Thus $(H_a H_b)_{ef}=1/k^2$, giving

$$
(H_a Z H_b)_{ef}=\frac{d-1}{dk},\qquad C_{ab}(e,f)=0.
$$

This proves the certificate without any assumption of transitivity.

## Realizing the partitions

Take $E$ to be the $N$ triples

$$
(i,\ i+j,\ 2i+j)\pmod n,\qquad i\in\mathbb Z/n,\quad 0\le j\le k .
$$

The first two coordinates already distinguish the triples since $n\ge k+1$. Use the first $d$ coordinate partitions. Each of the first two has classes of size $k+1$. For the third, if $n$ is odd there is exactly one $i$ for each $j$ at a given target. If $n$ is even then coprimality of $k,u$ forces both odd. Exactly half the $k+1$ choices of $j$ have the required parity and each gives two solutions. Any two coordinates determine $i,j$, so the intersection condition holds.

## Exact capacity and a critical edge

In these parameters $\tau=k+u+1+u/k<dk=A$. Take one copy each of $P,D$. Their disjoint union has capacity at most $A+\tau$. For every length $m$ pattern with $j\le m/2$ occurrences of $D$, pair each such position with a different $P$ position. Repeating a common vertex on both positions gives $M$ choices per pair by complementarity. Unpaired positions each give $A$ choices. Distinct patterns distinguish automatically. Thus

$$
\alpha_m(P\sqcup D)\ge
\sum_{j\le m/2}\binom mj M^j A^{m-2j}
=(A+\tau)^m
\Pr\{\operatorname{Bin}(m,\tau/(A+\tau))\le m/2\}.
$$

The probability tends to one and is bounded below by a positive constant uniformly in $m$. The capacity is $A+\tau$. Since its fractional part is $u/k$, add $r-A-\tau$ isolated vertices. The certificates add, and expanding over choices of isolated-vertex positions in a word gives the matching lower bound up to the same positive constant. This proves the exact value and the order bound.

Fix a maximum independent set in $D$, of size $a\le\lfloor\tau\rfloor<\tau$. Partition the vertices of $D$ into $a$ parts, each containing exactly one chosen vertex. Add all missing edges within parts one at a time. The independent set remains, while at the end the blocks of ones on those parts give a certificate of value $a$. The capacity of the union has therefore fallen by at least $\tau-a$. Stop at the first strict decrease. The previous graph still had capacity $r$ by monotonicity, and the independence number is unchanged. Adding a universal vertex to both graphs preserves all code sizes because that letter can never distinguish a pair and may be replaced by any old symbol. The disconnected original components guarantee diameter exactly two after this addition.

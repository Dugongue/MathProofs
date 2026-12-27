# Undecidable transcendence-degree gaps at fixed Shannon capacity

For a graph $G$ consider any of the following real numbers $R(G)$:

* $\xi_f(\overline G)$, the complex projective rank of its complement,
* the fractional Haemers bound $\mathcal H_f(G;k)$ for any fixed field of characteristic different from two,
* $B(G)=\inf_k\mathcal H_f(G;k)$ over **all** fields.

**Theorem.** For each $n\ge1$ there are a fixed integer $T$, a fixed transcendental real $b$, and an effective family of tuples of $n+2$ connected graphs of diameter two, with the following properties. Every graph $G$ in any tuple satisfies

$$
\alpha(G^{\boxtimes j})=T^j\quad(j\ge1),\qquad
\Theta(G)=\vartheta(G)=T.
$$

There are two alternatives, the same for all choices of $R$:

1. Every entry has value $b$.
2. The $n+2$ values are pairwise distinct and generate a field of transcendence degree at least $n+1$ over $\mathbb Q$.

On this promise, the first alternative is not recursively enumerable. In fact the first graph is fixed across inputs, and in the second alternative the differences of the values from its value, up to a common positive scalar, are a fixed vector $(1,a_1,\ldots,a_n)$ with $a_1,\ldots,a_n$ algebraically independent. In particular no algorithm can approximate the transcendence degree of a tuple of such values to any fixed additive error on all tuple sizes.

## Inputs from earlier results

We give the reduction in detail. It uses the following earlier graph theorems, with links to the precise arguments on which the proof depends.

**Independent constants.** From [Algebraically independent projective ranks and fractional Haemers bounds, §§1, 2, 7 and the concluding packing construction](../TranscendentalGraphRanks/Proof.md), use the complements $A_0,\ldots,A_n$ of the graphs constructed for distinct integers $c\ge3$. Their values in the projective model and over each field of characteristic different from two are the same algebraically independent numbers $a_i=N_i-\theta_{c_i}$. In characteristic two their fractional Haemers bounds are at least $N_i$. To see this last detail, in the notation of that packing proof the parity contradiction gives $D\le K_2\delta$ in characteristic two. Choose the integer penalty $K\ge K_2$ as well as satisfying the other bounds there. Then the weighted objective $K(b'D-\delta)+r_e$ is at most $Kb'D$ since $r_e\le D$, where $b'$ counts the lists. The layer formula gives the lower bound $L+|V(H)|-Kb'=N_i$. Also $\theta_c>1/3$ since $\sum_{j\ge0} c^{-j}2^{-2^j}\le3/4$ and $\theta_c$ is the reciprocal of one plus twice this sum.

**A bounded word test.** There is an effective graph $W=W(w)$ for words in one fixed finitely presented group with undecidable word problem. Its Lovász number is three. In each individual field model and in the projective model write $R(W)=3+d$. Then $0\le d\le1$. For a nonidentity word $d=0$ in the projective model and every characteristic other than two. For an identity word $d$ has a positive lower bound uniform over the models for that word.

Indeed, take the complement $X$ of the graph in [Undecidable sharpness of all-field Haemers bounds at known Shannon capacity three](../KnownCapacityHaemersSharpness/README.md). Apply [the fixed Lovász number construction, §§1–4](../FixedThetaHaemersEquality/README.md) with $m=\max(2,|V(X)|)$ and $N=3m$. Its output $W$ has the required handle and Lovász number. With $r=R(\overline X)$ the [uniform comparison theorem, §1](../EveryRationalHaemersThreshold/README.md) gives

$$
c_{N,m}\min(1,(r-3)_+)\le d\le (r-3)_+/m
$$

for a positive constant uniform over fields. The right side is at most one by the representation using a separate coordinate for each vertex. The left constant may depend on the word through $m$.

## Graph operations

For now work in each individual field or projective model. We use equal-rank idempotents, required to be orthogonal projections in the projective model, with products zero in both orders on distinct nonadjacent vertices. The infimum of dimension divided by common rank is $R$. For the field model this follows by writing each idempotent as $U_i V_i$ with $V_i U_i=I$ and forming the fitting block matrix $(V_iU_j)_{ij}$. Conversely any such fitting matrix with identity diagonal blocks factors through its rank space to give the idempotents.

Disjoint union adds the values, join takes their maximum, and lexicographic product $P[Q]$ multiplies them. For the first assertion in the field case use the block diagonal fitting matrix, whose rank is the sum of the ranks. In the orthogonal case the spans of the images on opposite sides are orthogonal. Direct sums with repetitions to equalize ranks give the reverse bound. In the join the two sides can share an ambient space after equalizing ranks and padding the smaller dimension. Restriction supplies the lower bound.

For the lexicographic product replace every vertex of $P$ by a copy of $Q$, with complete cross edges for edges of $P$ and none otherwise. Tensoring gives the upper bound. In dimension $D$ at common rank $l$, each copy in the orthogonal model spans dimension at least $t=\lceil lR(Q)\rceil$, and these spans are orthogonal on nonedges of $P$. Choosing $t$ dimensions in each gives $D\ge tR(P)$. In the field model, each diagonal superblock of the fitting matrix has rank at least $t$. Choose $t$ rows and $t$ columns per superblock giving an invertible minor. Normalize each diagonal block to identity by row operations within its block. The nonedge blocks remain zero and the total rank cannot increase. This proves the same lower bound.

We also need $R(C_5)=5/2$. For the upper bound use a coordinate for each edge and assign its two incident edge coordinates to each vertex. For the lower bound order the five vertices cyclically by **nonadjacency**, and write $U_i$ for the images. The spaces $U_1,U_3$ are in the kernel at vertex 2, and $U_3,U_5$ are in the kernel at vertex 4. Each intersection has dimension at least $3l-D$. Both intersections lie in $U_3$ and have zero intersection with one another since $U_1\cap U_5=0$. Thus $2(3l-D)\le l$.

## The tuple

Let $E_j$ be the edgeless graph on $j$ vertices. Put $L=\max(1,|V(A_1)|,\ldots,|V(A_n)|)$ and $M=3L+1$. Start with the disjoint union

$$
D_0=M A_0\ \sqcup\ E_3\ \sqcup\ \bigsqcup_{i=1}^n E_3[A_i],
$$

where a coefficient denotes disjoint copies. In $D_*$ replace just the standalone $E_3$ by $W$. In $D_i$ replace just $E_3[A_i]$ by $W[A_i]$. In every nonexceptional model (projective or characteristic different from two), the resulting values are

$$
b_0,\qquad b_0+d,\qquad b_0+d a_i,\qquad
b_0=M a_0+3+3\sum_{i=1}^n a_i .
$$

In characteristic two every one of these graph values is at least $b_0+M/3>b_0+L$, since the contribution of $A_0$ increases by at least $M/3$ and no other contribution decreases. Thus the same formulas hold for $B$ with $d=\inf_{\operatorname{char} k\ne2} d_k$. This step avoids interchanging an infimum over fields with addition or multiplication of unrelated parameters.

To fix capacity let $U=|V(D_0)|$. Each $D$ above has Lovász number at most $U$. Indeed a handle of value three substitutes for the $E_3$ certificate, and tensoring it with separate unit coordinates for $A_i$ costs at most $3|V(A_i)|$ on the replaced block. For a disjoint union use orthogonal ambient spaces and weight the handles by square roots of their respective costs divided by the square root of the total cost. Here cost means an upper bound for the reciprocal squared overlap at every vertex.

Set $s=10U$, $T=24U$. Replace each $D$ by

$$
G=(D\sqcup s C_5)\vee E_T.
$$

The pentagon admits a handle of cost $\sqrt5$: use unit vectors at common first coordinate $5^{-1/4}$ with remaining components equally spaced on a circle in cyclic graph order. Nonneighbors have inner product $1/\sqrt5+(1-1/\sqrt5)\cos(4\pi/5)=0$. Thus the first side has cost at most $U+s\sqrt5\le T$. Both sides of the join can share a handle by placing their perpendicular parts in separate summands. The independent set of size $T$ and tensor powers of the handle now give all asserted capacity and independence identities by Bessel's inequality. The join has diameter two.

Since $5s/2>T$, the join leaves all individual rank values at $R(D)+5s/2$, hence also the all-field value. Write $b=b_0+5s/2$. For nonidentity words the tuple is constant at $b$. For identity words its field contains $b$ and every $a_i$ for $i\ge1$ by dividing the difference $d a_i$ by $d$. It thus contains $a_0$ as well. Independence of the $a_i$ proves the degree claim, transcendence of $b$, and pairwise distinction in the second case.

Nonidentity words are not recursively enumerable, since identity words are enumerable and the word problem is undecidable. This proves the promised obstruction. An additive approximation of error $C$ on all tuples would separate the alternatives for any fixed $n>2C$. $\square$

This is an informal reduction conditional on the cited input theorems. It makes no claim of a formal verification of those inputs.

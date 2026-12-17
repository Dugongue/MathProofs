# The exponential scale of the scalar period of a tensor cube

For a nonzero complex tensor $T$ of format $n\times n\times n$, let
$$
H=\mathrm{SL}_n^3,\qquad G=\mathrm{GL}_n^3,\qquad
B(T)=\{z\in\mathbb C^*:zT\in HT\}.
$$
This subgroup is either $\mathbb C^*$ or a finite cyclic group. In the finite case write $p(T)=|B(T)|$. Our conclusions concern the actual orbit, without a closedness hypothesis.

**Theorem.** Every finite scalar period satisfies
$$
n\mid p(T),\qquad p(T)\le n\,3^n.
$$
For each $L\ge2$ there is a binary tensor of side $n=6L$ and closed $H$-orbit with
$$
n\,2^{L-1}\mid p(T).
$$
It has just $18L$ nonzero entries. In particular the exponential order is necessary already on sparse binary polystable inputs.

The order of the determinant product on the $G$-stabilizer is $p(T)/n$. Indeed, factoring the three local maps into scalar and determinant-one parts shows that the determinant-product image is exactly the group of $n$th powers of elements of $B(T)$. The central scalar matrices supply $\mu_n\subset B(T)$. This relates the bound to the stabilizer period of [Bürgisser and Ikenmeyer, §4](https://arxiv.org/abs/1511.02927).

## 1. An exact description by supports

Choose three bases. Write $S$ for the support of $T$ and $M$ for its $3n$ by $|S|$ incidence matrix. Each column has a one at the three vertices of its triple. Define
$$
d(S)=\min\{d\ge1:d\mathbf1\in M\mathbb Z^{S}\}
$$
with value infinity when this set is empty. The integer coefficients here may have either sign.

For a given support the scalar group obtained using only diagonal determinant-one maps has order $n d(S)$, interpreted as the full multiplicative group for infinite $d(S)$. To prove this, consider the homomorphism of tori from triples of determinant-one diagonal matrices to $(\mathbb C^*)^S$ taking the products at the support triples. A constant vector $(z)_{s\in S}$ lies in the image precisely when every character trivial on that image takes value one on it. This is immediate by Smith normal form, since every nonzero complex number has all positive integer roots. A character with integer exponent vector $w$ is trivial on the image precisely when $Mw$ is constant in each of the three parts. The constants are equal, say $d$, since each part sums to $\sum_s w_s$. Thus the equations on $z$ are exactly $z^{nd}=1$ for all attainable $d$.

**Support formula.** The largest diagonal scalar group over all choices of bases equals $B(T)$. In particular
$$
p(T)/n=\max_{S}d(S)
$$
when finite, and some support has infinite $d(S)$ in the infinite case.

In fact $B(T)$ is a constructible subgroup by projection of the orbit condition, hence finite or all of $\mathbb C^*$. Choose a generator in the finite case and a scalar of infinite order otherwise. If $hT=zT$ for $h\in H$, write the three local factors in commuting semisimple and unipotent parts. Their tensor products are again semisimple and unipotent respectively. On the eigenspace decomposition of the semisimple part, multiplication by the unipotent part does not change any eigenvalue. Hence the semisimple part itself acts by $z$ on $T$. Its three local factors have determinant one. Diagonalizing them proves the assertion.

This gives a small description of the period once a maximizing support is available. It does not designate such bases canonically.

## 2. A uniform bound by bipartite minors

Assume $d(S)$ is finite and let $r=\operatorname{rank}M$. Pick independent columns spanning the column space and any $r$ rows making the resulting minor $Q$ nonsingular. As $\mathbf1$ lies in the rational column space, Cramer's rule gives $d(S)\mid |\det Q|$.

Of the three row parts of $Q$ take one of smallest size $s\le r/3$. Expand the determinant in these $s$ rows. Each column meets at most one selected row, so the number of possibly nonzero choices of columns is at most the product of the row counts of ones, and each selected minor is zero or a signed unit. The complementary minors are in two parts, hence totally unimodular. To see this, negate one part. Each column then has at most one positive and one negative entry. Expand along a column with at most one nonzero entry, or use the zero row sum relation when every column has both signs.

For $s>0$ the product of the row counts is at most $(r/s)^s$ since their sum is at most $r$. The function $u\log(r/u)$ increases on $0<u\le r/3$. Thus
$$
|\det Q|\le 3^{r/3}\le 3^{(3n-2)/3},
$$
using the two relations among the sums of the three row parts of $M$. For $s=0$ the determinant has absolute value one. The support formula proves the upper bound.

## 3. A sparse binary family

We describe a three-partite hypergraph. Its edges will be the support of the tensor with every nonzero entry one. Let the parties be indexed cyclically by $a\in\mathbb Z/3$. Use families $X,Y,Z$, labels $u\in\{0,1\}$, and levels $1\le i\le L$. For each $(i,F,u,a)$ make one edge of orientation $a$. Its vertex in party $a$ is called its incoming vertex, and its other two vertices are outgoing. The following identifications specify all vertices.

* At the start, in each party make two vertices indexed by $u$. The incoming vertex of a level-one edge is the start vertex $u$ in its party, independently of $F$.
* At every internal boundary $i=1,\ldots,L-1$, in each party make six vertices indexed by $(F,u)$. The two outgoing vertices of a level-$i$ edge use this index at boundary $i$. The incoming vertex of a level-$(i+1)$ edge uses the same index at boundary $i$ in its own party.
* At the end, in each party make two vertices $P_0,P_1$ and two vertices $Q_0,Q_1$. A level-$L$ edge of orientation $a$ has outgoing vertices in parties $a+1,a+2$, in that order. For $F=X,Y$, write $f(X)=0$, $f(Y)=1$ and use $(P_{f(F)},P_u)$. For $F=Z$ use $(Q_u,Q_u)$.

There are $2+6(L-1)+4=6L$ vertices per party and $18L$ edges. Any two distinct edges share at most one vertex. Adjacent levels can meet only at the single incoming vertex of the later edge, and more distant levels cannot meet. Within one level, different orientations have just one common outgoing party and cannot meet elsewhere. For identical orientations, distinct outgoing pairs distinguish the edges. At the last level the incoming vertices also distinguish them because $L\ge2$. Before the last level the outgoing vertices each distinguish them.

Give edges at level $i$ in families $X,Y$ weight $x_i$ and in $Z$ weight $z_i$, where
$$
x_L=1/4,\qquad z_L=1/2,\qquad
x_i=(1-x_{i+1})/2,\qquad z_i=(1-z_{i+1})/2.
$$
These numbers are positive and $2x_i+z_i=1$ at every level. The vertex sums are one. At the start this is the last identity. Internally each vertex has two outgoing incidences at its boundary and one incoming incidence from the next level. At the end each $P$ has four incident edges and each $Q$ has two.

More strongly, **the total weight in each level of $Z$ and each level of $X\cup Y$ is forced**, even for arbitrary signed solutions of the vertex equations. Write $Z_i$ and $P_i'$ for these two totals. Summing the final equations of each kind gives $2Z_L=6$, $2P_L'=6$. Summing at the internal boundaries gives
$$
2Z_i+Z_{i+1}=6,\qquad 2P_i'+P_{i+1}'=12.
$$
Hence $Z_i=6z_i$ and $P_i'=12x_i$. Since $z_L=1/2$ and each backward step doubles its reduced denominator while keeping its numerator odd, $Z_1$ has reduced denominator $2^{L-1}$. Dividing an integral solution of $Mw=d\mathbf1$ by $d$ shows $2^{L-1}\mid d$. The displayed positive weights also ensure that a finite $d$ exists.

It remains essential to show that the **binary** tensor has closed orbit. Denote the positive weight vector just constructed by $w$. Its entrywise logarithm is constant on each of the groups whose totals were forced. It is therefore orthogonal to $\ker_{\mathbb R}M$ by adding an arbitrary kernel vector to $w$. Write $\tfrac12\log w=M^t v$ with $v$ real. Positive diagonal changes of basis with entries $\exp v$ transform the binary tensor to the tensor of edge amplitudes $\sqrt{w_s}$. Its three one-party reduced matrices are identities, since the vertex sums are one and no two distinct edges share two vertices. It has closed special-linear orbit by [Kempf–Ness](https://doi.org/10.1007/BFb0066647). The diagonal changes are products of scalar and special-linear maps, so the binary tensor has closed orbit as well. A nonzero closed orbit excludes an infinite scalar group, since that would put zero in its closure. The support formula now gives the stated divisibility.

## 4. The scope of polynomial compression

For a homogeneous pair of degrees $a<b$ whose restrictions to $HT$ agree and are nonzero there, one necessarily has $p(T)\mid b-a$. Indeed an orbit point where the common value is nonzero remains in the orbit under every scalar in $B(T)$. Thus the bounded-degree description of the actual orbit in [*One scalar for the actual special-linear orbit*](../SpecialLinearOrbitLifts/OrbitLift.md) cannot have polynomial maximum degree in the tensor dimensions. This also applies to a nonzero homogeneous ratio of scalar weight $p(T)$ on a local chart, since its weight is the degree difference.

There is nevertheless a short multiplicative expression **on the chosen coordinate torus**. For support $S$ attaining the finite maximum, take $Mw=d(S)\mathbf1$. On tensors $x$ with that same support the Laurent monomial $\prod_{s\in S}x_s^{w_s}$ is invariant under the diagonal special-linear groups and has scalar weight $p(T)$. One can choose its exponents with polynomial bit length. For the basis minor $Q$ above, put $\Delta=|\det Q|$. Every nonbasis column multiplied by $\Delta$ is an integral combination of basis columns by Cramer's rule. In any solution reduce each nonbasis coefficient modulo $\Delta$ into $[0,\Delta)$, adjusting the basis coefficients accordingly. Solving the remaining square system bounds each basis coefficient in absolute value by $r(r-1)!(d(S)+|S|\Delta)$ by cofactor expansion. Thus repeated squaring suffices for a polynomial-size expression in the nonzero coordinates and their inverses. This expression concerns a fixed torus. It need not be invariant under the full group $H$.

[Derksen and Makam](https://arxiv.org/abs/1902.10773) prove exponential bounds from below for invariant generators in related tensor actions. [*The lattice of rainbow bases*](https://hexagonmath.org/pdf/2611.00941v1#page=2) discusses a related distinction between integral lattices and degree groups. Here the obstruction is the scalar subgroup of a single actual orbit. It gives a degree lower bound even with piecewise choices of the homogeneous pair. It gives no lower bound on general arithmetic circuit size. This is a written proof, and priority is unverified.

## 5. The output-size obstruction and a compressed test

For the binary family of §3 take the pair $T,2T$. Both have constant-bit entries. For any nonvanishing scalar coordinate of exact weight $p(T)$ on this ordinary orbit, the relative value is the integer $2^{p(T)}$, with $p(T)+1$ binary digits. Consequently the output specification of [the bounded-mode comparison algorithm](ScalarComparison.md), with $q$ written as an expanded Gaussian rational, cannot hold in polynomial bit time for unrestricted formats. Even outputting individual reduced Gaussian rational coordinates for both inputs would violate this bound, since division increases their total bit length by at most a constant factor. This argument does not apply to a power representation or a Boolean answer.

Here is a precise conditional comparison for all cube dimensions. Suppose the finite period case holds and one is given a maximizing support as in §1 and an ordinary transporter over a number field given in a power basis of degree $D$. The support can refer to other bases than those used to present the transporter. The maximum property is a promise. Compute $m=d(S)$ by integer Smith normal form, namely the order of the class of the all-ones vector modulo the column lattice. Compute the determinant product $d$ of the supplied transporter. Then $d^m$ is a compressed scalar ratio and the special-linear test is $d^m=1$.

This last test costs polynomial bit time in the supplied data even for exponentially large $m$. If $d$ has order $r$, then $\varphi(r)\le D$ by the cyclotomic degree formula, and $r\le 2D^2$. Indeed $r/\varphi(r)^2$ is the product over prime powers $p^a$ exactly dividing $r$ of $p^{2-a}/(p-1)^2$. Only the factor for two can exceed one, and it is at most two. Try all powers through $2D^2$ and check divisibility of $m$ by the first successful exponent. If none succeeds, reject. Field multiplication matrices and these polynomial powers have polynomial bit lengths after clearing denominators. For Gaussian rational maps the only candidates for $d$ are the four Gaussian units when equality holds. Nothing here guarantees either a maximizing support or a small-field transporter can be found efficiently.

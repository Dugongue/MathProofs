# The exact price of auxiliary primes for three-place generation

Let $K$ be a number field, $U=\mathcal O_K^\times$ of rank $r$, and $w=|\mu(K)|$. A place in a signed modulus means a finite prime to any positive power, or a real sign. Take $S$ to be the set of places in the target modulus, or the conductor support when the target is a cyclic extension. We allow the compositum of **all** ray fields on at most $b$ places in $S\cup P$, for a chosen set $P$ of auxiliary places disjoint from $S$. Exponents are unrestricted, even on $S$. The cost of a finite abelian extension is the least $|P|$ for which this compositum contains it. By [Howe, Huffman, Kohlmeyer and Kruer, *Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), Theorem 1, the same definition may use one marked value at each allowed modulus. The proofs of the cost bounds themselves use classical class field theory.

**Theorem 1.** For $b\ge3$ every cyclic extension with conductor supported on $t\ge b$ places has cost at most

$$
\left\lceil\frac{t-b}{b-2}\right\rceil.
$$

This is sharp for every $b\le t\le r+1$, even for cyclic extensions of odd prime degree with squarefree conductor. If $t<b$ the cost is zero.

**Theorem 2.** Fix $r\ge3$ and $t\ge r+1$. For all sufficiently large rational primes $\ell$ splitting completely in $K$, there are infinitely many squarefree moduli on $t$ finite primes away from $\ell$ for which the maximal $\ell$-primary ray field has cost exactly

$$
(r-2)(t-r)
$$

at width three. More generally one can choose the same examples to have cost exactly $\lceil (r+1-b)(t-r)/(b-2)\rceil$ for $3\le b\le r+1$. The width-three formula is the maximum for the class of moduli whose local $\ell$-character groups have order $\ell$ and whose combined restrictions to units have rank $r$.

The lower bounds count places, even if the same place participates in arbitrarily many smaller fields. In particular they allow wild auxiliaries and characters of higher order than those needed in the target. These freedoms are relevant to the proof.

## Realizing an arbitrary character of units at one prime

Every finite-order character $a:U\to\mathbf Q/\mathbf Z$ is the restriction of a residue character at infinitely many finite primes, avoiding any prescribed finite set. The order of the residue character may be larger than the order of $a$. A single prime suffices for all primary components together.

**Proof.** Choose an integer $m$ divisible by the order of $a$ and by $4$, with $K\cap\mathbf Q^{\rm ab}\subseteq\mathbf Q(\mu_m)$ by Kronecker–Weber. Set $F=K(\mu_m)$. For each $\ell$ dividing the order of $a$, put $s_\ell=v_\ell(m)$ and choose $t_\ell\ge s_\ell+v_\ell(\operatorname{ord}a)$. Enlarge the corresponding prime powers of $m$ to $\ell^{t_\ell}$, obtaining $n$, and put $E=K(\mu_n)$. Restriction identifies $\operatorname{Gal}(E/F)$ with the product of the groups of units congruent to one modulo $\ell^{s_\ell}$ in $(\mathbf Z/\ell^{t_\ell})^\times$. Indeed $K$ and $\mathbf Q(\mu_n)$ are linearly disjoint over their intersection. In particular $\mu_{\ell^\infty}(F)$ has order exactly $\ell^{s_\ell}$ for each selected prime, by the same argument with the next cyclotomic step.

Suppose $u=x^n\in U$ with $x\in E$. Fix a selected $\ell$ and abbreviate $s=s_\ell$, $t=t_\ell$. Then $u=z^{\ell^t}$ in $E$. The cocycle $\sigma\mapsto\sigma(z)/z$ takes values in $\mu_{\ell^t}$. On the other factors it is trivial because they act trivially there and have order prime to $\ell$. On the remaining factor take the generator $c=1+\ell^s$. Indeed $v_\ell(c^{\ell^j}-1)=s+j$ by binomial expansion, using $s\ge2$ when $\ell=2$. The norm exponent $(c^{\ell^{t-s}}-1)/(c-1)$ has valuation $t-s$. Its kernel on $\mu_{\ell^t}$ equals the image of the $(c-1)$st power map. The cocycle at the generator belongs to that kernel by telescoping. Dividing $z$ by a suitable root of unity therefore gives $y\in F$ with $y^{\ell^t}=u$. For every $\tau\in\operatorname{Gal}(F/K)$ the ratio $\tau(y)/y$ lies in $\mu_{\ell^t}(F)$, so $y^{\ell^s}$ belongs to $K$ and is a unit by valuations. Thus $u\in U^{\ell^{t-s}}$ and the $\ell$-part of $a$ kills $u$.

Consequently $a$ factors through the image of $U$ in $E^\times/E^{\times n}$. Identifying the $n$-torsion of $\mathbf Q/\mathbf Z$ with $\mu_n$, Kummer duality realizes it as the automorphism of $E(U^{1/n})/E$ given by its pairings with the units. Chebotarev over $K$ gives infinitely many primes splitting in $E$ with a choice of prime above them having this Frobenius. If the residue size is $q$, the residue character $z\mapsto z^{(q-1)/n}$, identifying roots by reduction at that chosen prime, restricts to $a$ by the Frobenius action on $n$th roots. $\square$

## Ray relations and the upper bounds

At each place let $X_v$ be the group of continuous finite characters of the local units to $\mathbf Q/\mathbf Z$, using the sign group at a real place and zero at a complex place. Write $\rho_v$ for restriction to $U$. Finite abelian characters modulo ordinary unramified characters identify with

$$
\ker\left(\bigoplus_v X_v\xrightarrow{\sum\rho_v}\operatorname{Hom}(U,\mathbf Q/\mathbf Z)\right).
$$

Indeed the principal subgroup at each ray level is the product of residue and sign groups modulo the image of $U$, by approximation. Its characters extend to the whole ray group by divisibility of $\mathbf Q/\mathbf Z$. Passing to the union proves the formula, including the same statement on any prescribed set of places. The ordinary Hilbert class field is always available. Character duality now identifies generation by the allowed fields with generation by sums of relations on at most $b$ places. For an infinite compositum each finite extension already occurs in a finite subcompositum. Projection to a primary component preserves support.

Given a relation with more than $b$ entries, take $b-1$ entries and realize the negative sum of their restrictions at a fresh prime by the preceding lemma. Subtract the resulting short relation. The length decreases by at least $b-2$ at cost one. This proves the upper bound of Theorem 1. All additional primes can occur to exponent one.

For the upper bound of Theorem 2 restrict to the $\ell$-part, identify each given character group with $\mathbf F_\ell$, and choose $r$ of the resulting columns that are independent on units. Every other column gives a relation against these $r$. The $t-r$ relations so obtained span the entire kernel, since one can cancel every nonbasis entry before using independence. Each costs at most $r-2$ fresh primes at width three by the preceding argument. This proves the stated upper bound.

## Configurations supplied by arithmetic

Take a sufficiently large odd $\ell$ splitting completely in $K$. Then $\ell\nmid w$ and every local $\ell$-character group is locally cyclic. At $v\mid\ell$ this follows from $K_v=\mathbf Q_\ell$ and the logarithm on principal units. At every other finite place the only contribution is from the cyclic residue units. In particular, at primes away from $\ell$ allowing deeper powers does not enlarge the $\ell$-part.

We can prescribe any finite list of nonzero columns in $\mathbf F_\ell^r$ as restrictions of generators at distinct primes whose residue unit groups have $\ell$-part of order exactly $\ell$. Here coordinates are evaluations on a free basis of units, and generators may be rescaled. To see this, put $E=K(\mu_\ell)$. The injection $U/U^\ell\to E^\times/E^{\times\ell}$ follows by valuations and the norm, since $[E:K]$ is prime to $\ell$. Moreover $E(U^{1/\ell})$ and $K(\mu_{\ell^2})$ are disjoint over $E$. The latter has degree $\ell$ over $E$ since $\ell$ splits in $K$. The Kummer group of the former has scalar cyclotomic conjugation by $\operatorname{Gal}(E/K)$, so it has no nonzero quotient with trivial conjugation action. The latter field is abelian over $K$. This proves disjointness. Prescribe the desired vector on the Kummer part and nonidentity on the cyclotomic step. Chebotarev and the residue pairing give a prime as required, with $v_\ell(q-1)=1$. This construction allows arbitrary finite exclusions.

## A sharp cyclic example

For $b\le t\le r+1$ prescribe the first $t-1$ coordinate vectors and their negative sum. There is exactly one relation up to a scalar, with all entries nonzero. Choose $\ell$ also prime to the class number. By the ray sequence the corresponding primary field is cyclic of degree $\ell$ and has conductor exactly the product of the $t$ chosen primes.

Suppose a representation of this relation uses the minimum $m$ auxiliary places. Project all summands to their $\ell$-parts. The finite subgroup generated by the short relations used has generator rank at most $m+1$. Indeed its projection to the auxiliary coordinates lies in a product of $m$ cyclic groups and its kernel is at most the one-dimensional original relation space. A subset of at most $m+1$ of the short relations therefore generates the subgroup, by taking a basis modulo $\ell$ and using finiteness. Express the given relation as a sum of multiples of these generators. Each original coordinate occurs at least once and each auxiliary coordinate must occur at least twice among the nonzero summands, since its total is zero and otherwise it could be omitted. Thus $t+2m\le b(m+1)$, proving sharpness in Theorem 1.

## Lifting arbitrary auxiliary orders

For Theorem 2 let $B\subseteq\mathbf F_\ell^t$ be the kernel of a rank-$r$ column configuration, and put $d=t-r$. Suppose short relations using $m$ auxiliary places generate all of $B$ on the original coordinates with zero auxiliary entries. Only finitely many relations are required. Write $R$ for the finite $\ell$-group they generate. Its projection to the auxiliary coordinates has generator rank $s\le m$, and the kernel is exactly $B$. Thus a subset of $h\le d+s$ short relations generates $R$.

Represent these rows by an $h\times t$ matrix $X$ over $\mathbf F_\ell$ and $m$ auxiliary columns in $(\mathbf Q_\ell/\mathbf Z_\ell)^h$. The latter columns generate a group $T$ of rank $s$, since they are coordinate characters generating the dual of the auxiliary projection. Choose $s$ columns generating $T$ and lift their entries to $\mathbf Q_\ell$, keeping zeros zero, to get a matrix $Y$. Its columns are linearly independent over $\mathbf Q_\ell$. Otherwise a dependence can be scaled to be integral with a unit coefficient, contradicting independence modulo $\ell T$.

Let $W$ be their rational span and $A=W\cap\mathbf Z_\ell^h$. The reduction of $A$ modulo $\ell$ has dimension $s$ since $A$ is saturated. It equals $T[\ell]$ under the identification $\ell^{-1}\mathbf Z_\ell^h/\mathbf Z_\ell^h\simeq\mathbf F_\ell^h$. Indeed every order-$\ell$ element is represented by an integral combination of columns of $Y$, and multiplying this representative by $\ell$ gives an element of $A$. Dimensions give equality.

Integral coefficient vectors annihilating the auxiliary columns modulo integers thus reduce into the annihilator of $A\bmod\ell$. Conversely every member of that annihilator lifts to an integral vector annihilating $W$ exactly, since the saturated lattice $A$ is a direct summand. Hence these reductions form a space of dimension $h-s$, mapping onto $B$ by row combination of $X$. In particular $h=d+s$. Lifting $X$ entrywise to $\mathbf Z_\ell$ with zeros preserved gives a matrix $[\widetilde X\ Y]$ of full row rank. Its row space intersects the original coordinate space in a $d$-plane reducing to $B$. Indeed a basis of the integral annihilator of $W$ gives $d$ combinations whose original coordinates are independent modulo $\ell$. Each row of the lifted matrix still has support at most $b$.

## Why generic configurations require many places

We prove the lower bounds by an algebraic dimension argument. Work in the affine chart of $d$-planes in $t$ coordinates with invertible first $d$ columns, represented by $[I_d\ Z]$ with $dr$ free entries. For fixed $s$ consider all characteristic-zero matrices with $d+s$ independent rows on $t+s$ columns, at most $b$ nonzero entries per row, auxiliary column rank $s$, and intersection with the original coordinates in this chart. There are finitely many support patterns. For each pattern the intersection coordinates are rational functions over $\mathbf Q$ of the nonzero entries by elimination.

Row scaling and auxiliary column scaling preserve the intersection. In the bipartite incidence graph of rows and columns each component meeting the original coordinates allows one to normalize one entry per row and per auxiliary column to one. Root a spanning tree at an original column, proceeding outwards and setting each edge to one when its child has an available scaling. Components containing no original column can be discarded. Indeed they have equal numbers of rows and auxiliary columns by row independence and full auxiliary column rank. Discarding them reduces $s$ to some $s'\le s$ without changing $d$ or the intersection.

Thus the coordinates depend on at most

$$
(b-1)(d+s')-s'\le (b-1)d+(b-2)s
$$

parameters. If this is less than $dr$, the coordinates satisfy a nonzero polynomial over $\mathbf Q$ by algebraic dependence. Multiply the finitely many such polynomials over patterns and all $s$ with $(b-2)s<(r+1-b)d$, clearing denominators to obtain a nonzero integral polynomial. Empty patterns impose no condition. The polynomial vanishes also on these intersections over $\mathbf Q_\ell$, because the rational function identities hold over any characteristic-zero field. When such an intersection lifts a plane $B$ in our chart, its coordinates are integral and reduce to those of $B$, by the independent reductions in the lifting argument.

For all sufficiently large $\ell$ choose $Z$ over $\mathbf F_\ell$ avoiding this polynomial, simultaneously for each relevant $b$, and with every entry nonzero. This is possible by multiplying by the coordinate variables and using the elementary fact that a nonzero polynomial of degree less than $\ell$ in each variable cannot vanish on the entire grid, by induction and the univariate root bound. The resulting plane is the kernel of the configuration $[-Z^{\mathsf T}\ I_r]$ with nonzero columns. Realize these columns at the original primes as above. A representation with $(b-2)m<(r+1-b)d$ would give a forbidden lift. This proves the lower bounds of Theorem 2.

## Attaining the ceiling at every width

It remains to attain the lower bounds on a common family of configurations. We may impose finitely many extra nonvanishing polynomial conditions over $\mathbf Q$ on $Z$, by the same grid argument after clearing denominators. Think of the last $r$ columns of $[-Z^{\mathsf T}\ I_r]$ as coordinate vectors. Scale the first $d$ columns to have first coordinate one, and call the resulting vectors $x_i$. Scaling only changes our choices of local generators. Their remaining coordinates are independent variables over $\mathbf Q$ before specialization.

Fix $b$ and write

$$
p=b-2,\qquad r-1=qp+k,\qquad 0\le k<p.
$$

Here $q\ge1$. We will realize the $d$ relations expressing the $x_i$ in coordinate vectors at total cost

$$
(q-1)d+\left\lceil\frac{kd}{p}\right\rceil
=\left\lceil\frac{(r+1-b)d}{b-2}\right\rceil .
$$

A relation on at most $qp+2$ places can be split at cost at most $q-1$ by Theorem 1, applied directly to the local tuple. If $k=0$ the original relations already have this length. Suppose $k>0$.

Form $\lceil kd/p\rceil$ consecutive groups of $p$ slots, leaving any unused slots at the end. Each group represents one shared auxiliary vector with first coordinate one, $p$ designated distinct positions among its last $r-1$ coordinates, and zero elsewhere. The slots are the values in these positions. Such a vector can be expressed in coordinate vectors by a single allowed relation, since the vector itself together with the $p+1$ coordinate vectors uses $b$ places. Allocate the first $kd$ slots in order to $x_1,\ldots,x_d$, giving each $k$ consecutive slots. Each allocation lies in one group or crosses to the next.

For an allocation within one group, fill its slots with the corresponding coordinates of $x_i$. Subtracting that shared vector cancels the first coordinate and these $k$ coordinates. Thus $x_i$ is a sum of one shared vector and at most $qp$ coordinate terms.

Consider an allocation crossing from group $P$ to group $Q$, with $u$ slots at the end of $P$ and $k-u$ at the start of $Q$, where $1\le u<k$. Use the same symbols for the corresponding vectors. Choose the designated positions of the groups from left to right, beginning with any $p$ positions. When the boundary is crossed, the last $u$ positions of $P$ form a set $J$. Take a position $h$ from its first $p-u$ slots, which have already been filled. Choose the first $k-u$ positions of $Q$ outside **all** designated positions of $P$, and choose its remaining positions avoiding $J$ and $h$ and the positions already chosen for $Q$. This is possible since $r-1\ge p+k$ and $u+1\le k$. At a boundary with no crossing choose any $p$ positions for the next group.

Put $c=(x_i)_h/P_h$. The earlier filled entries are nonzero, and $c\ne0,1$ for independent inputs, since $P_h$ uses only earlier vectors. Fill the last $u$ slots of $P$ with the corresponding entries of $x_i$ divided by $c$, and the initial $k-u$ slots of $Q$ with the corresponding entries divided by $1-c$. Then

$$
x_i-cP-(1-c)Q
$$

vanishes in the first coordinate, at $h$, and at all $k$ allocated positions, regardless of subsequent fillings. Thus $x_i$ is a sum of two scaled shared vectors and at most $qp-1$ coordinate terms. The construction inductively keeps every filled entry nonzero. Set unused slots to zero. All divisions and inequalities used here require only finitely many nonzero rational functions to stay defined and nonzero, giving the promised polynomial conditions.

After specialization realize the shared vectors as restrictions at distinct new primes by the arithmetic construction above. Each expression of $x_i$ gives a relation on at most $qp+2$ places, split at cost at most $q-1$ further primes. Adding multiples of the short defining relations of the shared vectors cancels their local characters exactly and recovers each original basis relation. The total cost is the displayed ceiling. Imposing the conditions for the finitely many widths simultaneously proves Theorem 2. $\square$

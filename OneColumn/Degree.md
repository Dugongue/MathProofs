# Exponential degree on a line of rank-one slices

Let $K$ be an algebraically closed field of arbitrary characteristic. The two border loci carry their reduced structures. Substitution into their vanishing ideals keeps all multiplicities.

## Theorem

For every integer $q\ge7502$ there is a binary tensor $P$ of format $q\times q\times q$ with all the following properties.

* Its slices are the identity and $q-1$ independent rank-one matrices, each with at most sixteen ones. The latter matrices lie in a common strictly upper rectangular corner and all their products vanish. Every flattening has rank $q$.
* Its border rank and border cactus rank are both $q+1$.
* Every polynomial separating $P$ from either threshold-$q$ locus has degree at least $2^{\Omega(\sqrt q)}$ in a single prescribed entry initially zero. Throughout the line varying this entry, all nonidentity slices stay independent of rank one and all their products remain zero.

Put

$$
m=2\cdot25^2,\qquad Q_k=2+m\binom{k+1}{2}.
$$

Take $k\ge3$ largest with $Q_k\le q$ and put $D=2^{k-1}$. The inverse-image ideal on the line with parameter $t$ is exactly $(t^D-1)$ for both loci, also after every positive grouped tensor power $a$ at threshold $q^a$. The one-copy ideal is the same for the principal component of commuting tuples, and in characteristic zero for the variety of reductions. In characteristic two the intersection at $t=1$ has length $D$ and only one point.

## The moving generator

Take a symmetric block $S$ indexed by $0,\ldots,k$ and append one row $*$ to it. Use these equations for the resulting rectangular matrix $M$.

$$
S_{11}=S_{01},\qquad
S_{ii}=S_{0,i+1}\quad(2\le i<k),\qquad
S_{kk}=c S_{01},
$$

$$
M_{*0}=t S_{00},\qquad M_{*1}=S_{02},\qquad
M_{*j}=S_{2j}\quad(2\le j\le k).
$$

The parameter $c$ is for the proof. The claimed line has $c=1$. A basis consists of

$$
B(t)=(e_0+t e_*)e_0^{\mathsf T}
$$

and the matrices obtained by setting one free off-diagonal pair equal to one and all other free coordinates to zero. Each of the latter matrices has at most four possible entries. The pair $01$ adds two diagonal entries, $02$ adds $*1$, and $03$ adds $22$ and $*2$. Other pairs beginning with zero add at most one diagonal entry. Pairs away from zero add at most one entry in the appended row.

The projective rank-one section has $S_{00}\ne0$ everywhere. Otherwise a nonzero symmetric block of rank one has zeroth row zero, hence all diagonal entries zero by the equations, an impossibility. A zero block forces the last row zero as well.

Normalize $S_{00}=1$. The minors give $S=xx^{\mathsf T}$ with $x_0=1$ and appended row $t x^{\mathsf T}$ over the full chart ring. The equations become

$$
x_1^2=x_1,\qquad x_2=t x_1,\qquad
x_{i+1}=x_i^2\ (2\le i<k),\qquad
x_k^2=c x_1,\qquad (t-x_2)x_j=0\ (2\le j\le k).
$$

The idempotent splits the scheme. The branch $x_1=0$ is $B(t)$ over the whole base. On $x_1=1$ every coordinate is determined and the sole remaining condition is $t^D=c$. This proves the splitting over arbitrary parameter rings.

## A binary basis and a moving equation

Apply the [bounded-support construction](Corner.md) with $H=4$, $\ell=25$ and the following choice of dual rows to all the off-diagonal generators. Leave $B(t)$ untouched. For each possible position use one column pair of coordinate vectors, multiplying the left vector by the entry and padding missing pairs by zeros. Even at $c=0$ keep the same positions. Thus every lifted generator depends polynomially on $c$ and is independent of $t$. At $c=1$ each factor has at most four ones by the disjoint row supports of the dual matrices.

Use triple indices modulo $25$. For $0\le h<4$, row $U_h$ uses $j=i+h$ on both signs. Row $V_h$ uses $j=i+h+5$ on the negative side and the same on the positive side except that for $i=5b$ it uses $j=i+h+5b$ on the positive side. All these maps and their sums with $i$ are permutations, first modulo five and then on each fiber, where the slopes are among $1,2,3$ modulo five. Thus every row is orthogonal to the private configuration in the signed pairing. Distinct rows on the same side are disjoint by reduction modulo five. Between $U_h$ and $V_j$ an intersection requires $h=j$ and then occurs only at positive $i=0$. This proves the required signed pairing and shows that an original zero entry cannot acquire a contribution from different column pairs in a lift.

There are $Q_k-1$ independent generators. Their projective section consists of that many copies of the base and one copy of $t^D=c$ by Lemma 3 of the corner proof. The sum of row and column dimensions is

$$
2k+3+6\ell\binom{k+1}{2}<Q_k .
$$

Embed in the corner of order $Q_k$ and adjoin the identity. When $c=t^D$ and $t\ne0$, the additional matrix from $x_1=1$ has every free coordinate nonzero. Its expansion uses $B(t)$ and, by the signed lift relations, every lifted generator with nonzero coefficient. These matrices form a circuit. Lemma 1 gives minimum border rank.

In particular every border equation vanishes identically on substitution $c=t^D$ by density. Its pullback in $K[t,c]$ is divisible by $c-t^D$. Restricting to $c=1$ gives divisibility by $t^D-1$ with full multiplicity in every characteristic.

## Filling individual dimensions

Write $q=Q_k+u$ with $0\le u<m(k+1)$. We will use $u$ distinct pairs of right vectors from different private blocks. A vector may occur in several pairs.

In each block at least $R=m-2H\ell=1050$ generators have purely private right vectors, by the support size of the right dual rows. These vectors are distinct binary triples independent of $c,t$. Use pairs from the first block and any one of the other blocks. There are at least $(\binom{k+1}{2}-1)R^2\ge m(k+1)$ such pairs. For each chosen pair take the sum $v_i$ of its right vectors. Append a fresh row and add the generator $e_{\rm new,i}v_i^{\mathsf T}$, extending previous generators by zero. Each new slice has six ones. The dimension sum and the desired order both increase by $u$.

The section acquires just these $u$ disjoint reduced sections. The new right directions are pairwise nonproportional. No old rank-one point has such a direction, since its right vector uses at most one private block. Locally at an old point a nonzero old row forces each new row coefficient to vanish by a two-column minor witnessing nonproportionality. At a new point its row fixes the right direction and kills the other new rows. The requirement that every old row have that direction is a linear system with zero kernel on the fiber. A maximal minor is a unit locally, so the old part vanishes scheme-theoretically.

For the border upper bound on $c=t^D$, start at $t\ne0$ with the old circuit and absorb its dependence coefficients into the left factors. Write its relation as $\sum_j a_j b_j^{\mathsf T}=0$, keeping the selected right vectors unscaled. For each new row subtract $\epsilon e_{\rm new,i}$ from the two selected left factors and include the new generator with coefficient $\epsilon$. The relation remains zero because the two right factors sum to $v_i$. The old basis after these changes together with the new generators stays independent near $\epsilon=0$ by a nonzero minor. Thus for general nonzero $\epsilon$ the enlarged list is a circuit. Apply Lemma 1, undo the constant basis scalings and specialize to zero. Density in $t$ gives the same divisibility as before padding.

## Consequences

At $c=1$ the [ideal argument of Lemma 2](Corner.md) applies with $h=1$. It gives the asserted exact ideals at every power. Off the roots the tensor differs from that at $t=1$ by one simple tensor, proving the upper bound $q+1$ on both ranks. The section obstruction gives the reverse inequality.

A separator at $t=0$ restricts to a nonzero multiple of $t^D-1$. This forces degree at least $D$ in the chosen entry. At power $a$ its total degree is at least $D/a$ since substitution has degree at most $a$. First-slice normalization gives the same one-entry conclusion on the commuting tuple. For the plane of nonidentity slices in characteristic zero use the local frame argument in the [companion proof](Column.md). A basis minor avoiding the changed entry is constant and nonzero by independence at zero where that coordinate row of the frame vanishes. The chart and Plücker coordinates are affine-linear in $t$ since just one frame vector moves. Thus any separating chart equation or homogeneous Plücker equation needs total degree at least $D$.

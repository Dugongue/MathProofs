# How many Hermitian markings are needed?

Work over $K=\mathbf F_4$ with the promise and notation of [Even one subspace requires an input-dependent choice](Subspaces.md). A matrix passes if some ordinary unitary comparison $gB=\bar B$ has $g_1N=\bar N g_1$. We ask for a list depending only on dimension with a passing entry on every positive promised cube. Let $n=9(2l+1)$, $l\ge3$.

* For Hermitian nilpotents with all chains of length three, the minimum list size is $2^{n^2/3+O(n)}$. One can require phase one as in [the original marking construction](ThreeStepOrientation.md).
* For Hermitian square-zero matrices of rank $b$, $1\le b\le\lfloor n/2\rfloor$, the minimum size lies between
$$
  2^{b(n-b)-b-(\log_2 3)n/9-O(\log n)}
  \quad\text{and}\quad 2^{b(n-b)+O(\log n)} .
$$

The lower bounds allow all ordinary comparisons. The upper bounds give lists hitting involutive descents. A passing square-zero marking still leaves a determinant problem. Neither bound concerns input-dependent choices.

## 1. Counting over the fixed space

Use the family $B_U$ in the subspace bound, with at most $Cl\,3^{n/9}$ possibilities for $h$ in $\kappa g_1=U(\kappa h)U^{-1}$. Write $d=\kappa h$. With uniform ordinary unitary $U$, the matrix $U^{-1}NU$ is uniform on the unitary orbit. Restricting to special $U$ costs at most a factor of three. A passing matrix must yield an orbit member commuting with $d$.

By Section 2 of the subspace bound extend $d$ to a finite field and choose a fixed basis there. Each commuting matrix becomes binary and is determined by its binary matrix. Its type is unchanged. Hermitian self-adjointness becomes self-adjointness for a nondegenerate binary bilinear pairing $B$, potentially nonsymmetric. Indeed the pairing $(x^{[2]})^{\mathsf T}y$ has binary entries in that basis and restricts to $B$. It suffices to count binary self-adjoint matrices $M$ of the indicated type. For a totally isotropic $a$-space the number of choices is at most
$$
                2^{na-a^2-a(a-1)/2+O(1)}
$$
by counting ordered bases subject to the pairings against earlier vectors.

In the square-zero case $I=\operatorname{im}M$ is totally isotropic of dimension $b$. The kernel is both perpendiculars of $I$ by self-adjointness. Once these spaces are fixed it remains to choose a map from the quotient by the kernel to $I$, compatible with adjointness. There are at most $2^{b(b+1)/2}$ possibilities. Indeed in chosen bases its matrix $X$ satisfies $PX=X^{\mathsf T}Q$ with both pairing matrices invertible. Writing $Y=PX$ gives $Y=Y^{\mathsf T}Z$ for fixed $Z$. Each column of $Y$ determines the corresponding row. Thus each successive column has at least the entries on previous rows already fixed. This gives a total bound of $2^{b(n-b)+b+O(1)}$.

For chains of length three put $m=n/3$. Now $I=\operatorname{im}M^2=\ker M$ is totally isotropic of dimension $m$, and $F=\ker M^2=I^\perp$ is fixed by $I$. Choose the map $F/I\to I$ in at most $2^{m^2}$ ways. Its adjoint determines the map $V/F\to F/I$ by the perfect pairings on $F/I$ and between $I$ and $V/F$. Differences of two remaining choices are self-adjoint maps from $V/F$ to $I$. By the same column argument there are at most $2^{m(m+1)/2}$ remaining choices. The total bound is $2^{3m^2+O(m)}$.

## 2. Unitary orbit sizes and lower bounds on lists

For square-zero Hermitian matrices there is one orbit at each rank $b$. First choose a totally isotropic image $I$ with a fixed basis matrix $F$. The possible operators are exactly $FCF^*$ for invertible Hermitian $b$ by $b$ matrices $C$, since the kernel is $I^\perp$. Every basis change of $I$ extends by using inverse adjoints on partners and identity on the complementary space. All nonsingular Hermitian forms are equivalent. By the isotropic count in the subspace bound and the ratio $|\mathrm{GL}_b(4)|/|\mathrm U_b(2)|$, the orbit size is
$$
          2^{2nb-3b^2+O(1)} 2^{b^2+O(1)}=2^{2b(n-b)+O(1)}.
$$

For chains of length three the unitary centralizer has order $2^{3m^2+O(1)}$. In the commuting algebra $M_m(K[t]/(t^3))$ the residue action is unitary for the form induced by $N^2$ on $V/\ker N^2$. The two successive congruence layers have adjoint-fixed spaces of binary dimension $m^2$ by conjugate-linear descent. All residue unitaries and all fixed leading corrections lift. Indeed, for an approximate isometry $z$ with $z^*z=1+D$ and $D$ of degree at least $i$ in $t$, multiply on the right by $1+\omega D$ with $\omega+\bar\omega=1$. The error now has degree at least $i+1$. For a fixed class in the $i$-th layer, start with one plus a lift of that class, already an isometry modulo the next layer. Iteration gives the asserted count. Consequently each such orbit has size $2^{6m^2+O(1)}$.

Divide the Section 1 counts by these orbit sizes and sum over $h$ and the list. This proves both lower bounds. For sufficiently large odd $n/9$, the refined example in [Arbitrary square-zero markings](Arbitrary.md) allows replacing $Cl\,3^{n/9}$ by an absolute constant.

## 3. Existence of lists of matching leading size

An antiunitary involution from a special binary presentation has the form $U\kappa U^{-1}$ with $U$ special unitary. To hit it, take a random unitary conjugate of the binary model. The fraction commuting with the involution equals the fraction of binary elements of this orbit, by conjugation. For chains of length three take the model $N_0$ of the original marking construction and sample its special unitary orbit. This ensures phase one.

For the binary identity form in dimension $j$, its orthogonal group has order at most $2^{j(j-1)/2+O(1)}$, with matching lower bound for odd $j$. All isometries fix the all-ones vector $u$ since $x^{\mathsf T}x=u^{\mathsf T}x$. In odd dimension one has exactly the symplectic group on its complement. In even dimension choose $v$ with $u^{\mathsf T}v=1$ and split off their nonsingular plane. The image of $v$ has at most $2^{j-1}$ choices, and its stabilizer restricts faithfully to the alternating complement of dimension $j-2$. In dimension $2h$ a symplectic group has order $\prod_{i=1}^h(2^{2i}-1)2^{2i-1}$ by choosing symplectic pairs successively.

For square-zero maps choose $I$ inside the binary alternating complement of $u$ in odd dimension $n$. The number of totally isotropic $b$-spaces there is
$$
            2^{(n-1)b-b^2-b(b-1)/2+O(1)}.
$$
After $j$ basis entries there are $2^j(2^{n-1-2j}-1)$ choices, and one divides by the binary general linear group order. For $C$ in Section 2 use all matrices congruent to the binary identity. There are at least $2^{b(b+1)/2-O(1)}$ of them by the orthogonal bound. Thus at least $2^{b(n-b)-O(1)}$ orbit members are binary.

For $N_0$ use its binary orthogonal orbit, contained in the chosen special unitary orbit. Its binary centralizer reduces modulo $t$ to a subgroup of the binary orthogonal group on $m$ coordinates with the identity form. Indeed the form obtained using $N_0^2$ on the head has that matrix by taking the first vector from each three-coordinate block. The two congruence layers each have at most $2^{m(m+1)/2}$ choices. Modulo the next power of $t$ the isometry equation requires a self-adjoint correction. Under the identification of the layer by the power of $t$, adjoint reduces to transpose since $t$ is self-adjoint and the head form is the identity. Consequently the binary orbit size is at least
$$
          2^{n(n-1)/2-m(m-1)/2-m(m+1)-O(1)}
           =2^{3m^2-O(m)} .
$$

There are at most $2^{n^2+O(1)}$ special unitary conjugates of $\kappa$. If a sample succeeds with probability at least $p$ for each, taking $\lceil 3n^2/p\rceil$ independent samples makes the sum of failure probabilities less than one by $(1-p)^s\le\exp(-ps)$. The orbit bounds now give both upper bounds simultaneously over all positive inputs of that dimension.

For small $b$ there is also a direct list of size at most $2^{b(n+1)+O(1)}$. Restrict images to a fixed nondegenerate $K$-space of dimension $(n+1)/2+b$. Its intersection with the fixed vectors of any such involution has binary dimension at least $2b+1$. The form on the fixed vectors is binary symmetric, so its norm has a kernel of dimension at least $2b$ on this intersection. There the pairing is alternating, hence contains a totally isotropic binary $b$-space by successively choosing mutually perpendicular vectors. These vectors are independent also over $K$. With their columns as $F$, the mark $FF^*$ is fixed by the involution and has rank $b$. Listing all Hermitian marks with image in the restricted space costs the stated bound by Section 2.

## 4. Sharp exponents using the bounded-projection family

For all sufficiently large odd multiples of nine the improved examples in [Arbitrary square-zero marks and the cost of fixing a subspace](Arbitrary.md) give $|H_1|=O(1)$. With this improvement, the minimum list sizes for the **Hermitian** problems satisfy
$$
 2^{e-O(1)}\ \le\ \text{minimum size}\ \le\ 2^{e+O(\log n)}
$$
with $e=b(n-b)$ for rank-$b$ square-zero markings and $e=n^2/3$ for chains of length three. We give the extra counting details.

**Binary isotropic spaces.** For any nonsingular binary bilinear pairing $B$ in odd dimension $n$, the number of totally isotropic $a$-spaces is at most
$$
                         2^{na-3a^2/2-a/2+O(1)} .
$$
Define $\sigma$ by $B(\sigma x,y)=B(y,x)$. It preserves $B$ by applying this identity twice. For an ordered isotropic prefix spanning $U$ of dimension $j$, write $r=\dim(U+\sigma U)-j$. Give the prefix weight four if $r=0$ and one otherwise. We bound the total weight of all one-vector extensions divided by $2^{n-j-1}$.

* If $r>0$, the next vector must annihilate $U+\sigma U$ on the right. The normalized number is at most one. To reach weight four the enlarged span must contain $U+\sigma U$, so $r=1$ and the new vector lies in this sum. The normalized extra weight is at most $3\cdot 2^{2j+2-n}$.
* If $r=0$, the left and right perpendiculars agree and the induced pairing on the perpendicular modulo $U$ is nonsingular of odd dimension $n-2j$. If symmetric, its diagonal is a nonzero linear functional since an alternating pairing of odd dimension is singular. At most half the possible vectors survive, giving normalized total weight at most four. If nonsymmetric, the normalized number before the diagonal constraint is two. For the new span to be $\sigma$-stable the new quotient vector must be fixed by $\sigma$, since the field is binary. This fixed space is the radical of the sum of the quotient pairing and its transpose. It has codimension at least two since the sum is nonzero alternating. Thus the normalized number receiving weight four is at most $1/2$, and the normalized total weight is at most $2+3/2<4$.

Multiplying these estimates costs only a bounded factor since $\sum_{j<a}2^{2j+2-n}$ is bounded for $a\le n/2$. Divide the ordered-basis bound by $|\mathrm{GL}_a(2)|$ to prove the assertion. This removes $a$ bits from the exponents in the first counting step of Section 1. With the bounded first projection, the square-zero lower bound follows by setting $a=b$, and the length-three lower bound by setting $a=m$.

**More binary members of the length-three orbit.** Take any binary totally isotropic $m$-space $I$ for the identity form. There are $2^{3m^2/2-m/2+O(1)}$ such choices by the count in Section 3 with $n=3m$. Inside the alternating complement of the all-ones vector choose a dual isotropic partner to $I$. The remaining nonsingular $m$-space has an orthonormal basis. Indeed split off norm-one lines until the remainder is alternating, then absorb each hyperbolic pair $u,v$ using a unit vector $e$ perpendicular to it, replacing the triple by $e+u,e+v,e+u+v$. At least one initial unit vector exists since $m$ is odd.

In the order $I$, remaining space, dual partner, take all operators
$$
                \begin{pmatrix}
                   0&L&S\\
                   0&0&L^{\mathsf T}\\
                   0&0&0
                 \end{pmatrix}
$$
with $L$ binary invertible and $S$ binary symmetric. They are self-adjoint, and their squares have image $I$ because $LL^{\mathsf T}$ is invertible. With bases fixed once per $I$ this gives $2^{3m^2+O(1)}$ distinct matrices.

They all belong to the special unitary orbit of $N_0$. Take a binary linear conjugator $A$ from $N_0$ to such a matrix by their Jordan type. Since both are self-adjoint, $A^*A$ belongs to the commuting algebra of $N_0$. Modulo its radical the induced invertible Hermitian matrix can be taken to the identity by congruence over $K$. Lift this congruence to a unit $z$ in the commuting algebra. Now $(Az)^*Az$ is one modulo the radical. The successive corrections of Section 2 turn $Az$ into a unitary conjugator. The binary $A$ has determinant one and so does every correcting unit by the three identical layers. This proves the assertion. Dividing by the unitary orbit size and using the same sampling bound as before gives the sharper upper bound.

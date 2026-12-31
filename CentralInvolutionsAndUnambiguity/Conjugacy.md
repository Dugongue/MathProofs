# Central multiplication on conjugacy classes

This calculation supplies a group invariant that reads the rank distribution of [Spectrum](Spectrum.md). We count actual conjugacy classes in a compactly presented group. The derivation uses only the explicit group law. For a related representation-theoretic setting see [Kaur and Kulshrestha](https://arxiv.org/abs/1510.06583).

## The central product

Use the groups in [Kernels](Kernels.md), $n=\dim V$, $z=\dim Z$, and $j\ge1$ copies of the vector coordinates with **one shared center** $Z$. Sum the $j$ cocycles. Denote this group by $G_j$ and the extension by the same diagonal action of order three by $W_j$. These presentations have size polynomial in $j$ and in the initial data by the same collection argument. The center is still $Z$ by the zero radical property.

For $0\ne h\in Z$ let $m_U(h)$ be the number of conjugacy classes of $U$ moved by $[x]\mapsto[xh]$. This is an involution of the class set. Put $a_r(h)=\#\{\lambda\in Z^*: \lambda(h)=1,\ \operatorname{rank}(\lambda B)=r\}$.

**Theorem 1.** One has

$$
 \frac{3m_{W_j}(h)-8\cdot2^z}{2}
 =\frac{m_{G_j}(h)}2
 =\sum_{r=1}^n a_r(h) 4^{j(n-r)}.
$$

If $2j\ge z$, every coefficient is a separate digit in base $4^j$.

**Proof.** For fixed vector coordinate $w\in(V^2)^j$ write $U_w=[x,G_j]\le Z$ for any lift $x$. This is the image of the linear commutator map. Classes with that vector coordinate are parametrized by $Z/U_w$. All move exactly when $h\notin U_w$, otherwise none move. The number of functionals annihilating $U_w$ and taking value one on $h$ is half the size of that quotient in the moving case, zero otherwise. Sum over $w$ and change summation order. For a fixed $\lambda$ of rank $r$, annihilation holds exactly when all $2j$ vector entries belong to the radical of $\lambda B$, giving $4^{j(n-r)}$ choices. The values of $B$ span $Z$, ruling out rank zero for these functionals.

The extension fuses classes with nonzero vector coordinates in triples, since $D$ has no nonzero fixed vector. Multiplication by $h$ does not change the vector coordinate, so moved classes among these remain moved. Each of the $2^z$ central classes moves. In each outer coset, conjugation by $G_j$ can reduce any element to $u t^i$, $u\in Z$, $i=1,2$, because $I-D^i$ is invertible on the vector coordinates. Conjugating between two such representatives forces zero vector coordinate in the conjugator, whose remaining parts centralize both. These are $2^z$ distinct classes per outer coset and all move. Thus

$$
 m_{W_j}(h)=(m_{G_j}(h)-2^z)/3+3\cdot 2^z.
$$

Finally $\sum_r a_r(h)=2^{z-1}<4^j$ under the digit bound. $\square$

## A central comparison with no linear term to subtract

At $h=z_*$, $a_1(h)=c$ is the accepting count. For a wire $i$, $a_1(z_i)$ is the number accepting with bit one, and $a_1(z_i+z_*)$ counts those with bit zero. A zero mark simply has zero odd counts. Thus on the balanced construction in [Bias](Bias.md), a specified digit of the number of moved class pairs is enough to recover the promised sign. In the higher moment construction, the odd digits indexed by ranks $r<L$ for $h=z_*$ are exactly $\binom cr$.

More strongly put $j=z+b$ for $b\ge2$. Directly from Theorem 1,

$$
 c\ \le\ \frac{m_{G_j}(z_*)}{2\cdot4^{j(n-1)}}\
 \le\ c+ 2^{z-1}4^{-j}.
$$

Only a scale factor is used. The underlying class count is always positive, since even the identity class moves. This gives the following consequences.

1. Computing this moved-class count is $\#\mathsf P$-hard by one polynomial-time metric reduction. On the explicit bilinear data the count itself is in $\#\mathsf P$. Guess the vector coordinate and a canonical coset representative in $Z/U_w$ by row reduction and test $h\notin U_w$. This is a total counting procedure on well-formed data, extended by zero on syntax errors.
2. With $b=3$ a factor-two estimate on either side of the true positive count separates $c=0$ from $c\ge1$ after scaling. This applies to the explicit deterministic circuit verifying graph or tensor maps, regardless of $M$. A total unambiguous estimate on those instances suffices for both polarities. For arbitrary circuits the same estimate would decide SAT, so a uniform unambiguous estimator there would imply $\mathsf{NP}=\mathsf{UP}=\mathsf{coUP}=\mathsf{coNP}$.
3. For a specified $0<\alpha<1$ one may demand much less precision. With $s$ the original explicit input length suppose the multiplicative error is at most $2^{j^\alpha (s+2)^d}$ for fixed $d\ge0$. Choose a polynomially bounded $j$ so large that $j\ge 2z+8$ and $j^\alpha(s+2)^d\le j/4$. Fixed integer exponents and ceilings suffice. After scaling, the zero case is at most $2^{z-1-2j+j/4}$ and the positive case at least $2^{-j/4}$. Comparison with $2^{-\lfloor j/2\rfloor}$ separates them. This bound is stated in the repetition parameter and original length.

## A shorter repetition bound for the top digit

For the ordinary wire pencil before any empty-instance replacement, every induced form $M$ satisfies $M(x,x)=M(a,x)$. For a normalized form $M(a,a)=1$ put $f=M(a,-)$. Then $M=f\otimes f+A$, with $A$ alternating and vanishing on $a$. Splitting off $a$ along $\ker f$ shows $\operatorname{rank} M=1+2u$, where $2u$ is the rank of the induced alternating form on $V/\langle a\rangle$. To see the even rank assertion, split off successive pairs having pairing one and pass to their orthogonal complements.

Put $d=n-1$. There are at most $2^d$ choices for $f$. Each alternating form of rank $2u$ is the pullback of a fixed nondegenerate alternating form on $2u$ coordinates by the same paired-basis argument. Hence there are at most $2^{2ud}$ possibilities for it. The error in the preceding scaled count is therefore at most

$$
 2^d\sum_{u\ge1}2^{u(2d-4j)} .
$$

Taking $j=\lceil3d/4\rceil+3$ makes this less than $1/100$. In dimension one there are no higher ranks. For the exceptional two-dimensional identity pencil there are zero rank-one forms and the scaled value is $4^{-j}$, also below $1/100$ with this choice. Thus the top count is recovered by rounding with only linearly many repetitions in $n$.

## A version on individual elements

An alternative observable is $p_j=\Pr_{x\in G_j}[x\text{ and }xz_*\text{ are not conjugate}]$ with $x$ uniform. The event is the union over $\lambda(z_*)=1$ of annihilation of $U_w$. Each rank-one event has probability $4^{-j}$. Two distinct rank-one events have intersection probability $4^{-2j}$, since their binary linear forms are independent. The other events have probability at most $4^{-2j}$ each. The union bound and pairwise inclusion-exclusion give

$$
 c-\binom c2 4^{-j}\le 4^j p_j\le c+2^{z-1}4^{-j}.
$$

Membership of one element in this event is a deterministic linear test. This estimate does not assert an efficient sampler for a rare event or a relative approximation to its probability.


# Irreducible groups with a large defining-characteristic part

Let $k=\mathbb F_q$ have characteristic $p$. Write $|J|_p$ for the $p$-part of the order of a finite group. For $J\le\mathrm{GL}_m(k)$ put

$$
 \partial(J)=\log_q(q^{\binom m2}/|J|_p),\qquad \eta=1/4096 .
$$

**Lemma.** If $J$ is irreducible over $k$ and $\partial(J)<\eta m^2$, then $J$ contains $\mathrm{SL}_m(k)$. The constant is chosen for convenience. The proof uses no classification of maximal subgroups.

## 1. A large space of transvections

Let $d=\partial(J)$. Put a Sylow $p$-subgroup $P$ of $J$ in the upper unitriangular group $U$. Its index there is $q^d$. Split the coordinates into three consecutive blocks $A,B,C$ of dimensions $a,b,c$. Intersect $P$ separately with the elementary rectangles $1+\operatorname{Hom}(B,A)$ and $1+\operatorname{Hom}(C,B)$. Their parameter spaces $L,R$ are additive, each of index at most $q^d$ in its rectangle. Commutators give $1+T\le P$ for $T=\operatorname{span}_{\mathbb F_p} LR$ in $\operatorname{Hom}(C,A)$.

Take $M=T^\perp\subseteq\operatorname{Hom}(A,C)$ using matrix trace followed by field trace to the prime field. This pairing is nondegenerate. For $X\in M$, we have $XL\subseteq R^\perp$. Left multiplication by $X$ on the whole first rectangle has image size $q^{b\,\mathrm{rank}(X)}$. Restricting to $L$ costs at most a factor $q^d$, and $|R^\perp|\le q^d$. Thus every rank in $M$ is at most $2d/b$.

We need a bound independent of $[k : \mathbb F_p]$. In any additive matrix space of maximum rank $r$, there are subspaces of the domain and range of codimension and dimension respectively at most $2r$ such that every matrix maps the first into the second. Indeed take a rank-$r$ member $X_0$ with identity leading block and zeros elsewhere. Project the space to maps from its kernel to its cokernel. If a projected matrix has rank $t>0$, choose a nonsingular $t$-minor there. Extend by the leading $r$ rows and columns of $X+\lambda X_0$, with $X$ a lift. The determinant has degree exactly $r$ and vanishes to multiplicity at least $t$ at each $\lambda\in\mathbb F_p$, by multilinearity and rank at most $r$ there. Thus $pt\le r$. Recurse on the projected space and lift the range subspace by taking the full inverse image. Both costs are bounded by $r+r/p+\cdots\le2r$, with zero space the terminal case.

For $m\ge12$ take $a=b=\lfloor m/6\rfloor\ge m/12$. Then $2r\le4d/b<48m/4096<a$, and $c-2r>m/2$. Choose a nonzero $v$ in the guaranteed domain subspace. Every functional on $C$ annihilating the guaranteed range subspace, extended by zero on $A+B$, satisfies $v\phi\in T$, even after arbitrary scalar multiplication. For $3\le m<12$ use $a=b=1$. Then $2d<1$, so $M=0$ and we have all $m-2$ such directions.

## 2. Propagating the transvections

For a nonzero vector $x$ define
$$
 C_x=\{\phi:1+t x\phi\in J\text{ for every }t\in k\},\qquad D_x=C_x^\perp .
$$
Invertibility forces $\phi(x)=0$, so $C_x$ is a $k$-space by multiplication, and $x\in D_x$. On the orbit $\mathcal O=Jv$ the dimension $h=\dim D_x$ is constant. Assume $h\le m/2$ and $m\ge3$, as obtained above except in dimension three. The orbit spans by irreducibility.

If $y\in\mathcal O$ lies outside $D_x$, choose $\phi\in C_x$ with $\phi(y)\ne0$. For $\psi\in C_y$ killing $x$, conjugate the transvection with direction $y$ by $1+x\phi$ and cancel the original. This gives $\psi\in C_x$, hence $D_x\subseteq D_y+kx$. If $x\in D_y$ this would give equality of the two spaces, impossible. Thus the outside relation is symmetric.

Choose such a pair $x,y$. Write $E=D_x\cap D_y$, of dimension $h-1$, and $W=E+kx+ky$. For any $z\in\mathcal O$ outside $W$,
$$
 D_z\subseteq(D_x+kz)\cap(D_y+kz)=E+kz
$$
with equality by dimension. Such a $z$ exists since $h+1<m$. For $w\in\mathcal O\cap(W\setminus E)$, it lies outside at least one of $D_x,D_y$, so $D_w\subseteq W$. It is outside $D_z$ as well, whence $D_w=E+kw$. Finally if $w\in\mathcal O\cap E$, symmetry forces all orbit vectors outside $E$ into $D_w$. They span dimension at least $m-h+1>h$, impossible. Consequently $E$ is the intersection of all $D_w$ on the orbit. It is invariant and hence zero. Taking a basis from the orbit gives every elementary transvection, proving the lemma in these cases.

In dimension three we have all $1+tE_{13}$. If $h=2$, then $D_{e_1}$ is the first coordinate plane. Choose $z$ in the orbit outside it. By symmetry $D_z$ misses $e_1$. Use the basis $e_1,w,z$ with $w$ spanning the intersection of the two planes. Now $J$ contains both full root groups in positions $13,31$, hence $\operatorname{diag}(t,1,t^{-1})$ for all $t\ne0$. The flag is unchanged and $q^d<q$, so $P$ meets the root group in position $12$ nontrivially. Torus conjugation fills that group, contradicting $h=2$.

## 3. Dimension two

Work with the projective image $G$ on the geometric projective line. A Sylow $p$-group consists of translations by an additive group of size $a=q^{1-d}$ fixing infinity. Its point stabilizer has order $ab$ with multiplier subgroup of size $b$ preserving that additive group. Here the translation kernel is precisely the Sylow group by maximality. The orbit of infinity has size $N>1$ by irreducibility. If $a=q$, the full translation group and a conjugate with another center give both opposite full root groups in suitable coordinates, already in $J$ since these come from its Sylow subgroups. Dimension one is trivial.

Suppose $a<q$. Then $q/a\ge2$, so $q>2^{1024}$ since $d<1/1024$. The translations form a vector space over the subfield generated by the multipliers, and are proper in $k$. Thus $b\le q/a-1$, in particular $2b<a-2$.

Exactly $N(a-1)$ nonidentity elements of $G$ fix a single geometric point. Indeed these are the nontrivial projective unipotents, each in a Sylow group with its unique fixed point. All other nonidentity elements fix two points. Counting pairs of a nonidentity element and a fixed point, and subtracting the orbit of infinity, gives
$$
 \sum_{\text{other exceptional orbits}} (1-1/c)
 =1-1/b+2/(ab)-2/(Nab),
$$
where $c>1$ is the stabilizer order in each orbit. The right side is strictly between zero and one. Each summand is at least $1/2$, so there is exactly one, with
$$
 c=b/(1-2/a+2/(Na))>b,\qquad c-b\le2b/(a-2)<1.
$$
This contradicts integrality and finishes the proof.


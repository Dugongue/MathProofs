# The height of an isomorphism between integral Heisenberg presentations

## Statement and scope

Write $\|P\|_{\max}=\max_{i,j}|P_{ij}|$. For unimodular alternating integral matrices $A,B$ of order $n$, define

$$
 h(A,B)=\min\{\|P\|_{\max}:P\in GL_n(\mathbb Z),\
 P^{\mathsf T}BP=\delta A,\quad\delta\in\{1,-1\}\}.
$$

Height measures the forward map. Both matrices are input in binary.

**Theorem.** For each fixed $0<\varepsilon<1$, it is NP-hard under deterministic polynomial-time many-one reductions to distinguish

$$
 h(A,B)=1\qquad\text{from}\qquad h(A,B)>2^{\,n^{1-\varepsilon}}.
$$

The same gap holds with $\delta=1$ required. In particular, deciding $h(A,B)\le N$ is NP-complete for every fixed $N\ge1$, and also for a variable unary or binary bound. A polynomial-time algorithm returning a feasible map within the displayed factor of the minimum would imply P = NP.

**Theorem for a standard source.** For each fixed $N\ge1$, it is NP-complete, given a single unimodular alternating integral matrix $B$, to decide whether $P^{\mathsf T}BP=J$ has an integral solution of height at most $N$, where $J$ is the standard symplectic matrix. The assertion also holds allowing either sign. Hardness persists for polynomially bounded input entries, with the minimum promised to be $N$ or $N+1$ and a height-$(N+1)$ solution supplied. Section 5 proves this separately by using nearly maximal pairings. A general integral change of basis on the source can alter the height, so the larger approximation gap above is stated only for two variable presentations.

These two results concern a single central generator and directly indecomposable groups.

For the group formulation use the presentation with generators $x_1,\ldots,x_n,z$, central $z$, and $[x_i,x_j]=z^{A_{ij}}$. Collecting words gives unique coordinates $x^u z^v$, as can also be seen by using the upper or lower triangular part of the alternating matrix as a bilinear cocycle with skew part $A$ on $\mathbb Z^n\times\mathbb Z$. Unimodularity makes the centre and derived subgroup both $\langle z\rangle$. Isomorphisms induce $P$ on the quotient by the centre and $\delta$ on the centre, with the displayed equation. Conversely these data lift by sending each $x_j$ to the ordered word of exponent vector $P e_j$ with zero central coordinate, and $z$ to $z^\delta$. The resulting homomorphism is an isomorphism on the centre and its quotient, hence on the group. Thus the minimum largest absolute Mal'cev coordinate on images of generators is $h(A,B)$.

Every unimodular alternating integral lattice splits off a hyperbolic plane by choosing a primitive vector and a partner pairing to one, then repeating on the unimodular orthogonal complement. All the groups at a given $n$ are therefore the same integral Heisenberg group, and a positive-sign map always exists. A nontrivial direct product decomposition is impossible because each nontrivial nilpotent factor has nontrivial centre, and the centre is infinite cyclic with no torsion. Membership in NP follows by guessing $P,\delta$ and verifying the equation and determinant.

## 1. Encoding multiple equations in one alternating form

Fix a lattice $Y$ with coordinate basis, a unimodular integral bilinear form $H$ on $Y$ of any symmetry type, and pairs of integral operators $L_s,L'_s$ on $Y$. We want a matrix $R\in GL(Y)$ satisfying

$$
 R^{\mathsf T}HR=\delta H,\qquad L'_s R=R L_s \quad\text{for all }s. \tag{1}
$$

For any positive integer threshold $T$ we construct unimodular alternating matrices $A,B$ of order $n=6\operatorname{rank}Y$ with the following properties.

* A solution of (1) gives a congruence of the same sign and height.
* Every congruence of height at most $T$ gives a solution of (1) of at most that height.

Let $U=Y_1\oplus Y_2\oplus Y_3$ consist of three copies, $K=\operatorname{diag}(H,H,H)$, and work on $U\oplus U'$ where $U'$ is another copy of $U$. The common lowest coefficient is

$$
 J_0=\begin{pmatrix}0&K\\-K^{\mathsf T}&0\end{pmatrix}.
$$

For $i<j$ write $F_{ij}(D)$ for the alternating matrix with block $D$ in position $i,j$ of $U$, block $-D^{\mathsf T}$ in position $j,i$, and zero elsewhere including $U'$. Use as successive higher coefficients in both matrices the three $F_{ij}(H)$. For each $s$ append one coefficient, $F_{12}(HL_s)$ in $A$ and $F_{12}(HL'_s)$ in $B$.

If $D_0\ge1$ bounds all absolute coefficient entries, evaluate the two matrix polynomials at

$$
 M=1+(n^2T^2+1)D_0.
$$

The resulting matrices have shape $\left(\begin{smallmatrix}*&K\\-K^{\mathsf T}&0\end{smallmatrix}\right)$ and are unimodular. For any $\|P\|_{\max}\le T$, each coefficient of each entry of $P^{\mathsf T}B P-\delta A$, before evaluation, has absolute value $<M$. If the evaluation vanishes then reduction modulo $M$ and successive division by $M$ show that every coefficient vanishes.

The three common higher forms have radicals $U'\oplus Y_\ell$ for the three omitted indices $\ell$. Their intersection is $U'$. Thus $P$ preserves $U'$, and its induced map on the quotient is block diagonal with integral invertible blocks $R_i$, all submatrices of $P$. The three equations $R_i^{\mathsf T}H R_j=\delta H$ for $i<j$ give $R_2=R_3$ and $R_1=R_2$. The remaining coefficients give (1) by cancellation. Conversely the direct sum of six copies of a solution $R$ works for every coefficient, including $J_0$. This proves the two assertions. The encoding length is polynomial in the list size, coefficient bit lengths, dimension and $\log(1+T)$.

## 2. Making a nonnegative integer visible in a two-dimensional quotient

Choose a positive multiple $k$ of eight and put $T=2^{k/8}$. Let

$$
 \mathcal R=\mathbb Z[t]/(t^{k+1}),\quad
 \sigma(t)=-t/(1+t),\qquad
 D=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
$$

The substitution is an involution since $1+\sigma(t)=(1+t)^{-1}$. On $\mathcal R^2$ set

$$
 H_0(u,v)=[t^k]\ \sigma(u)^{\mathsf T}v.
$$

In increasing degree order its block antidiagonal consists of $(-1)^i I_2$, with zero blocks for $i+j>k$, so $H_0$ is unimodular.

Use coordinates $y=S u$, where $S=\operatorname{diag}(I_2,D,\ldots,D^k)$. These are integral coordinates since $\det D=-1$. Call the resulting lattice $X$, with bilinear form $H_X=S^{-\mathsf T}H_0S^{-1}$. Let $A_0$ represent multiplication by $t$ in these coordinates. Its only nonzero blocks are $D$ from degree $i$ to $i+1$. Require a block $R_X$ to preserve $H_X$ with positive sign and to commute with $A_0$ and all four constant matrix units in the changed coordinates $S E_{ab} S^{-1}$, where each matrix unit acts on the two components at every degree.

**Lemma.** Under these conditions, if $\|R_X\|_{\max}\le T$ then in the original coordinates it acts by

$$
 u\longmapsto s(1+t)^x u,\qquad s=\pm1,\qquad x\in\mathbb Z_{\ge0}.
$$

Conversely $x=0,1$ with either sign gives such a block of height one.

**Proof.** Commuting with multiplication by $t$ gives $\mathcal R$-linearity. Commuting with the matrix units then gives multiplication by a scalar polynomial $p(t)=\sum_{j=0}^k p_j t^j$. Its constant term is $\pm1$. Preservation of the form gives

$$
 \sigma(p)p=1\pmod{t^{k+1}},
$$

since pairing the first unit vector with its multiples by $t^i$ reads every coefficient. In the changed coordinates the block from degree zero to $j$ is $p_jD^j$. The top left entry of $D^j$ is at least $2^{\lfloor j/2\rfloor}$ by $D^2=I+D$ and the Fibonacci recurrence. Thus $p_j=0$ whenever $j>k/2$.

Let $d=\deg p\le k/2$. The polynomial

$$
 (1+t)^d p(t)p(-t/(1+t))-(1+t)^d
$$

has degree at most $2d\le k$ and vanishes modulo $t^{k+1}$, hence is zero. It follows that $p(t)$ divides $(1+t)^d$ in $\mathbb Q[t]$, so $p(t)=\pm(1+t)^d$. The converse uses the two matrices $\pm I,\pm(I+A_0)$, all with entries of absolute value at most one. $\square$

Let $\pi:X\to\mathbb Z^2$ extract the degree-zero and degree-one coefficients of the first component after applying $S^{-1}$. It is onto. The induced action in the lemma is $s\,U(x)$ with

$$
 U(x)=\begin{pmatrix}1&0\\x&1\end{pmatrix}.
$$

## 3. Imposing equations on the integers

Use [Schaefer's positive one-in-three satisfiability problem](https://doi.org/10.1145/800133.804350). For $r\ge1$ Boolean variables use $m=2r$ unknowns, one per variable and one per complement. Form a list of rows $c$ specifying

$$
 \sum_{i=1}^m c_i x_i=1. \tag{2}
$$

Include one row for each complementary pair and one for each clause, with multiplicities if necessary. Over nonnegative integers the pair rows force Boolean values, and (2) is solvable precisely for satisfiable inputs.

For (1) let $Y$ be the orthogonal direct sum of the following blocks for $H$.

* For each $i$ take $X_i=X$ and a separate $U_i=\mathbb Z^2$ with standard alternating form.
* Take $W=\mathbb Z^{1+m}$ together with $W^*$, paired by the symmetric matrix $\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)$ on their sum.
* Take $Z=\mathbb Z^2$ with the identity form.

Include as common operators $L_s=L'_s$ all individual block projections, including separate projections onto $W,W^*$. This forces the map in (1) to be block diagonal. Further include all matrix units on $Z$, forcing $R_Z=s_Z I$, $s_Z=\pm1$, hence $\delta=1$. On each $X_i$ include the commuting operators from the lemma. Each listed operator or map is extended by zero on all other input blocks.

Include as common maps $\pi_i:X_i\to U_i$ as above and $q_i:W\to U_i$ given by $q_i(w)=(w_0,w_i)^{\mathsf T}$. Suppose a solution has height $\le T$. By the lemma and surjectivity of $\pi_i$, the action on $U_i$ must be $s_i U(x_i)$ with $x_i\ge0$. The equations $q_i R_W=R_{U_i}q_i$ force a common sign $s$ by comparing the zeroth coordinate and give

$$
 R_W(w)=s(w_0,w_1+x_1 w_0,\ldots,w_m+x_m w_0)^{\mathsf T}.
$$

For each row $c$ use a pair of maps $W\to Z$,

$$
 L_c(w)=(w_0,w_0+\textstyle\sum_i c_i w_i)^{\mathsf T},\qquad
 L'_c(w)=(w_0,\textstyle\sum_i c_i w_i)^{\mathsf T}.
$$

The equation $L'_c R_W=R_ZL_c$ forces $s=s_Z$ and exactly (2). Thus any solution of height at most $T$ gives a satisfying assignment.

Conversely, a satisfying assignment gives all $x_i\in\{0,1\}$. Choose positive signs and the maps just described on $X_i,U_i,W,Z$, and take $R_{W^*}=R_W^{-\mathsf T}$. The latter is also of height one because the off-diagonal part of $R_W$ squares to zero. Each block respects the indicated form, including $U_i$ since the shear has determinant one. All required operator equations hold. This is a height-one solution.

## 4. Dimension and bit lengths

Apply §1. The final matrix order is

$$
 n=6\big(2m(k+1)+2m+2(m+1)+2\big)=O(rk).
$$

The factors $D^{\pm j}$, coefficients of truncated powers of $-t/(1+t)$, and entries of all transformed operators and forms have $O(k+\log(1+r))$ bits, by the two-term recurrence and binomial expansion. The list has length polynomial in the formula size. Evaluating the matrix polynomials at $M$ therefore uses polynomial bit length and time whenever $k$ is polynomial in that size.

Choose $k$ a sufficiently large constant times $r^a$, rounded up to a multiple of eight, for a fixed integer $a>(1-\varepsilon)/\varepsilon$. Then $k/8\ge n^{1-\varepsilon}$ for every $r\ge1$, by increasing the constant if necessary. For a prescribed fixed bound $N$ also make $T\ge N$. The two implications in §1 and §3 prove the theorem. The exponent refers to the matrix order, not the input bit length.

## 5. A single given matrix and a short symplectic basis

Fix $N\ge1$. Use row vectors $(a,b)\in\mathbb Z^h\oplus\mathbb Z^h$, paired by

$$
 \langle(a,b),(c,d)\rangle=a d^{\mathsf T}-b c^{\mathsf T},
 \qquad J=\begin{pmatrix}0&I\\-I&0\end{pmatrix}.
$$

We construct a unimodular matrix $P_0$ by specifying its rows and set
$\Omega=P_0 J P_0^{\mathsf T}$, $B=-\Omega^{-1}$. For an invertible matrix $P$ the equations $P J P^{\mathsf T}=\Omega$ and $P^{\mathsf T} B P=J$ are equivalent by inversion. Either implies $\det P=\pm1$ for integral $P$. Changing the sign in the latter equation makes no difference to feasibility since negating the last $h$ columns changes that sign.

### 5.1 Rows encoding inequalities

Write ${\bf1}$ for the all-ones row and $e_i$ for the coordinate rows, numbered $1,\ldots,h$. Put $\eta=0$ for $N=1$ and $\eta=1$ for $N>1$. The first $h$ rows will be

$$
 v=(-N{\bf1},N{\bf1}-\eta e_h),\qquad
 u_i=(N{\bf1}-e_i,N{\bf1})\quad (1\le i<h). \tag{3}
$$

Call the remaining rows $r_j=(a_j,b_j)$ for $1\le j\le h$.

From a positive one-in-three instance with $r$ variables form inequalities $c x\ge t$ with coefficients in $\{0,\pm1\}$. Use $0\le x_i\le1$ and both sides of each clause equality. We may use distinct variables within a clause. For completeness, repeated variables can be replaced by fresh copies, enforcing equality of $x,y$ by two clauses $x+p+q=1,\ y+p+q=1$ with fresh $p,q$. This preserves Boolean satisfiability.

Reserve coordinate $1$, a set $I$ of $r$ variable coordinates, a disjoint set $I'$ of $r$ balancing coordinates, and a set $C$ with one coordinate for each inequality, in that order. All other indices are auxiliary and include $g=h-1,h$. A row $c$ is extended by zero off $I$. Put

$$
 b_j=e_j+c\quad(j\in C\text{ carrying }c x\ge t),\qquad
 b_j=e_j\quad(j\notin C).
$$

Their matrix $F$ is lower unitriangular. Define

$$
 a_1=N\sum_{j\in C}e_j,\quad
 a_j=(-N-t)e_1\ (j\in C),\quad
 a_j=0\ (j\in I\cup I'),\quad
 a_g=-\eta e_h,\quad a_h=\eta e_h.
$$

Every other auxiliary row will have $a_j$ supported on indices $<h$ with entries in $[-N,N]$. Put $d_j=\sum_{i<h}a_{ji}$, $z_j=a_{jh}$, regarded as columns $d,z$. We require

$$
 \sum_j d_j=-\eta h/(2N-1),\qquad
 d_\ell=N+4\text{ for one auxiliary }\ell\notin\{g,h\}. \tag{4}
$$

These prescriptions are possible. Take $h\ge20$ a sufficiently large multiple of $2N-1$, with room for the named coordinates and at least five additional auxiliary indices. The named rows other than $\ell$ contribute $-\sum_{C}t$ to $\sum d_j$. Make $h>|\sum_C t|+N+10$, fill $a_\ell$ with $N+4$ ones, and use at most three more auxiliary rows to realize the required remaining sum of absolute value at most $2h$ using entries $0,\pm1$ in the first $h-1$ columns. All unnamed entries are zero. The size is polynomial for fixed $N$.

### 5.2 Unimodularity

Modulo the rows $u_i-u_1$ for $2\le i<h$, the first $h-1$ coordinates in the first half are identified with a single generator $e$. These differences eliminate $h-2$ coordinates by integral operations. Write $f$ for the last generator in the first half, retaining all the second-half coordinates. The relation $u_1+v=0$ now eliminates $e$, identifying it with the second-half row $w=2N{\bf1}-\eta e_h$. The remaining rows $u_1,r_1,\ldots,r_h$ in coordinates $f$ and the second half give

$$
 \begin{pmatrix}
 N & (N(h-1)-1)w+N{\bf1}\\
 z & F+d w
 \end{pmatrix}.
$$

Here $F^{-1}d=d$ and $F^{-1}z=z$ since both $d$ and $z$ vanish on the variable indices. After applying $F^{-1}$ to the lower rows the lower right block is $I+dw$. For $N=1$ we have $z=0$, $wd=2{\bf1}d=0$, and the determinant is $1+wd=1$. For $N>1$ set $L={\bf1}d=-h/(2N-1)$. We have $wd=2NL$, $wz=-1$, ${\bf1}z=0$. Using $\operatorname{adj}(I+dw)=(1+wd)I-dw$, the determinant is

$$
 N(1+2NL)+(N(h-1)-1)-NL
 =Nh-1+N(2N-1)L=-1.
$$

This proves unimodularity.

### 5.3 Completeness

Given a satisfying assignment $x$, form a column $y$ supported on $I\cup I'$ with values $x$ on $I$ and their negatives in matching positions on $I'$. Then $y_1=y_h={\bf1}y=0$. Use the symmetric matrix

$$
 X=e_1^{\mathsf T}y^{\mathsf T}+y e_1-\operatorname{diag}(y).
$$

The map $(a,b)\mapsto(a+bX,b)$ preserves the alternating pairing. Since ${\bf1}X=e_h X=0$, it fixes (3). Row $r_1$ adds $y^{\mathsf T}$ to its first half, disjoint from the existing support. Variable and balancing rows add $y_j(e_1-e_j)$. Auxiliary rows are unchanged. In an inequality row the first coordinate becomes $-N-t+c x$, which belongs to $[-N,N]$ because the clause equalities hold and the variable inequalities have slack at most one. Its remaining first-half entries are $-c_i y_i$ on $I$ and zero elsewhere. Thus all entries have absolute value at most $N$, proving completeness.

### 5.4 Rigidity of the first rows

Suppose $P J P^{\mathsf T}=\Omega$ with $\|P\|_{\max}\le N$, and use primes to indicate its rows. We may permute coordinate pairs and rotate each pair by multiples of a quarter turn. These operations preserve all pairings and the bound.

By (3), $-\langle v',u'_i\rangle=2hN^2-(1+\eta)N$. This is a sum of $2h$ products of entries in $[-N,N]$ with the signs specified by $J$. For $N>1$ both rows are primitive, so each has at least one coordinate of magnitude less than $N$. In the paired positions, if the two deficits $N-|a|,N-|b|$ are positive at distinct positions, each already costs at least $N$ from the maximum sum. Equality forces one unit deficit per row at distinct positions, with all products of the required sign. Otherwise both rows have all their deficits at the same single position. With both deficits one the loss is $2N-1$, which cannot become $2N$ by reversing product signs since sign reversals add even losses. If either deficit is at least two the loss is at least $3N-2>2N$ for $N>2$, and for $N=2$ the row with its only deficit two is imprimitive. This proves the claimed distinct unit deficits.

For $N=1$, $v'$ has at most one zero. If it has one, every $u'_i$ is prescribed except at the position paired with that zero. They would span at most two dimensions, contradicting independence. Thus $v'$ has no zero, and each $u'_i$ has exactly one zero, with all nonzero products of the required sign.

Normalize each pair of $v'$ by a quarter-turn rotation so that the first entry is nonpositive and the second nonnegative, with the magnitudes just derived. Each $u'_i$ now has all entries $N$ except one entry $N-1$. The exceptional positions are distinct by independence. They all lie in the same half since $\langle u'_i,u'_j\rangle=0$, whereas positions in opposite halves give a pairing of magnitude $2N$ or $2N-1$. By a permutation of coordinate pairs, the exceptional position of $u'_i$ has index $i$ in its half.

For any remaining row $r=(a,b)$, write $r'=(a',b')$ and set

$$
 D_r=\sum_i(b'_i-a'_i-b_i+a_i),\qquad
 Z_r=\sum_i(a'_i+b'_i-a_i-b_i).
$$

The pairing with $v'$ gives $|Z_r|\le2$, since for $N>1$ the quantity $N Z_r$ is a difference of two entries, one being $a_h$, and for $N=1$ it is zero. Also $Z_r,D_r$ have the same parity.

If the exceptional positions are in the second half, the $u_i$ pairings give $a'_i=-b_i-ND_r$ for $i<h$. Apply this to row $\ell$ in (4). Then $|D_r|\le2$ and

$$
 a'_h=N+5+(Z_r-D_r)/2+(h-1)N D_r.
$$

For $D_r=0$ this exceeds $N$, and for $D_r\ne0$ its magnitude exceeds $N$ since $h\ge20$. Hence the exceptional positions are in the first half.

Now $b'_i=b_i+N D_r$ for $i<h$. Summing gives

$$
 (Z_r+D_r)/2=(h-1)N D_r+b'_h-b_h.
$$

Since $|D_r|\le2$, $|Z_r|\le2$ and $h\ge20$, we get $D_r=0$ for every row. Thus $Z_r$ is even, and $b'_h=b_h+Z_r/2$.

For $N=1$ we already have $Z_r=0$ and $v'=v$. For $N\ge2$, if the deficit in $v'$ lies in the second half, its index must be $h$ because the paired positions with indices $i<h$ were already used by the $u'_i$. If instead it is in the first half at $j$, the $v'$ pairing gives $N Z_r=b'_j-a_h$. If $j<h$ take row $h$ to get $N Z_r=-1$, impossible. If $j=h$ take row $g$ to get $(N-1/2)Z_r=1$, again impossible. So $v'=v$, and $N Z_r=a'_h-a_h$. As $|a_h|\le1$, for $N\ge2$ this forces $Z_r=0$ by parity. Thus for all $N$, $b'=b$ and the first $h$ rows are fixed.

### 5.5 Soundness once the second halves are fixed

Write $A_1,A'_1$ for the matrices of first halves of the $r_j,r'_j$. The pairing equations on these rows say $(A'_1-A_1)F^{\mathsf T}=F(A'_1-A_1)^{\mathsf T}$, so $X=F^{-1}(A'_1-A_1)$ is symmetric. Let $y=Xe_1^{\mathsf T}$. The first row has $b_1=e_1$. Its first-half coordinates in $C$ are $N+y_j$ by symmetry, forcing $y_j\le0$ there. Therefore every inequality row gives

$$
 -N\le -N-t+c\,y_I+y_j,\qquad c\,y_I\ge t.
$$

The integers $y_I$ satisfy all the original inequalities and give a Boolean solution.

### 5.6 Strength of the promise

The pairing $2hN^2-(1+\eta)N>2h(N-1)^2$ rules out height below $N$. The supplied $P_0$ itself has height $N+1$ because the upper and lower clause inequalities include $t=1$. We can assume a nonempty instance by adjoining a disjoint satisfiable clause. Hence the minimum is exactly $N$ or $N+1$. At $N=1$ this rules out any polynomial-time feasible-map approximation with ratio strictly below two unless P = NP.

For fixed $N$ the entries of $B$ are bounded by a polynomial in $h$. Indeed the first two eliminations in §5.2 use only differences of coordinate rows, sums of at most $h$ coordinates and substitution of $w$. In matrix terms each elimination clears an identity block, up to signs, by a block triangular operation with polynomially bounded entries. Also $F^{-1}=2I-F$. The remaining matrix after these operations is the identity plus a matrix of rank at most three, since all its lower rows differ from identity rows by combinations of $(1,0)$ and $(0,w)$, and the upper row may add one further direction. Every minor of order one less than full size has polynomial magnitude by expanding in the perturbed rows. Terms with four or more perturbation rows vanish and the other terms reduce along identity rows to minors of size at most three. Unimodularity now bounds the entries of the inverse, and reversing this fixed number of matrix operations gives the same polynomial bound for $P_0^{-1}$, hence for $B=P_0^{-\mathsf T}J P_0^{-1}$.

## Provenance

We use the forward height convention of *Stem Group Short Isomorphisms* and *Bounded Height Nilpotent Isomorphism*. The former uses two Heisenberg factors of different ranks. Here a bound on the forward map lets one alternating form encode several equations.

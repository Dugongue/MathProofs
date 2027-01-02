# Exact ranks and unique shortest schemes for powers in branched local algebras

Let $K$ be algebraically closed of characteristic zero. Let $A$ be a product of $r$ finite-dimensional commutative local $K$-algebras with unit, of total dimension $n$. Fix a linear functional $\lambda$ such that $B(a,b)=\lambda(ab)$ is nondegenerate. For $d\ge3$ consider

$$
T_d(a_1,\ldots,a_d)=\lambda(a_1\cdots a_d),\qquad
F_d(x)=\lambda(x^d).
$$

Write $R_d$ for ordinary tensor rank of $T_d$ and $W_d$ for Waring rank of $F_d$. Border ranks use Zariski closure.

## Theorem

1. Both $R_d-(d-1)(n-r)-r$ and $W_d-(d-1)(n-r)-r$ are nonnegative and nondecreasing with $d$.
2. The unique shortest finite scheme spanning $T_d$ on the Segre variety is the diagonal copy of $\operatorname{Spec} A$ embedded by all linear coordinates. Its length is $n$. In particular the analogous Veronese scheme is also unique. Ordinary border rank $n$, symmetric border rank $n$, and smoothability of the algebra $A$ are equivalent.
3. Suppose each local factor is either $K$ or has basis
   $1,s,x_i^j$ for $1\le i\le m$, $1\le j<h_i$, with arbitrary $m\ge0$, $h_i\ge2$, and relations

   $$
   s^2=sx_i=x_ix_k=0\quad(i\ne k\text{ for the last relation}),\qquad x_i^{h_i}=s.
   $$

   Then for every $d\ge3$,
   $$
   R_d=W_d=(d-1)(n-r)+r,
   \qquad
   \underline R_d=\underline W_d=n.
   $$
   Thus ordinary and symmetric ranks are additive across these factors, even though the branches of a single local factor share both the unit and the top coefficient.

Here smoothability means that the multiplication law on the fixed vector space belongs to the closure of the changes of basis of coordinatewise multiplication on $K^n$. A finite scheme spans a tensor when the tensor belongs to the vector span of its image, with scheme structure taken into account.

## The cost of eliminating one slot

Write $J$ for the product of the maximal ideals. It has dimension $n-r$ because all residue fields are $K$. Every element of $1+J$ is a unit. Each $T_d$ has full one-slot flattening rank $n$, since setting all but two arguments equal to $1$ gives $B$.

In a shortest decomposition into products of linear forms, the forms in the last slot span $A^*$. Choose $n-r$ summands whose last forms restrict to a basis of $J^*$. Their simultaneous vanishing determines a point $u$ in $1+J$ by a nonsingular linear system. Contracting there kills these summands and gives the tensor of degree $d-1$ for $a\mapsto\lambda(ua)$. Multiplying a single remaining argument by $u$ preserves rank. In a Waring decomposition the identical elimination works, and the twist is removed by multiplying every remaining argument by a $(d-1)$st root of $u$. Such a root exists because $u-1$ is nilpotent and the binomial series terminates. For nilpotence, powers of each maximal ideal stabilize by finite dimension, and a stable power $M=\mathfrak mM$ vanishes since a matrix expressing its generators in terms of themselves with coefficients in $\mathfrak m$ has identity minus that matrix invertible.

We obtain $R_d\ge R_{d-1}+n-r$ and $W_d\ge W_{d-1}+n-r$. Both initial ranks at degree two are $n$ by diagonalization. This proves part 1.

## Rigidity at length $n$

A length-$q$ scheme in $(\mathbb P(A^*))^d$ spanning the tensor yields a commutative algebra $C$ of dimension $q$, linear maps $f_i:A\to C$, and a linear functional $\psi$ such that

$$
T_d(a_1,\ldots,a_d)=\psi\left(\prod_i f_i(a_i)\right).
$$

Indeed, choose in each factor a hyperplane missing the finitely many support points. Divide linear coordinates by its defining equation on the scheme. In this trivialization the restrictions of multilinear forms are products of the resulting coordinates, extended by linearity. Spanning says exactly that $T_d$ vanishes on the kernel of restriction, so the induced functional extends to $C$.

All $f_i$ are injective by the flattening bound. Conversely $C=A$, $f_i=\mathrm{id}$, $\psi=\lambda$ gives length $n$, since the coordinates on the chart where the coordinate $1$ is nonzero generate $A$. Suppose $q=n$. Each $f_i$ is bijective. Each $f_i(1)$ is a unit, since fixing slot $i$ at $1$ and leaving two other slots free gives a nonsingular pairing factoring through multiplication by $f_i(1)$. Divide every map by its unit and absorb the product into $\psi$. This leaves the embedded scheme unchanged.

Now $\psi(bc)$ is perfect on $C$, by the two-slot identity and bijectivity. For distinct $i,j,k$,

$$
\psi((f_i(a)-f_j(a))f_k(b))=0
$$

for all $a,b$, so all maps agree with a single $f$. The three-slot and two-slot identities give

$$
\psi((f(a)f(b)-f(ab))f(c))=0.
$$

Thus $f$ is an algebra isomorphism, identifying the scheme with precisely the asserted diagonal embedding. The symmetric case follows by composing with the diagonal.

## Recovering multiplication through a degeneration

For any tensor $U$ put $H(a,b,c)=U(a,b,c,1,\ldots,1)$. Work on the open set where $H(a,1,c)$ and $H(1,b,c)$ are nonsingular pairings. Define $P$ and $m_U$ successively by

$$
H(1,Pb,c)=H(b,1,c),\qquad
H(m_U(a,b),1,c)=H(a,Pb,c).
$$

These maps are regular on this open set. At $T_d$, $P$ is the identity and $m_U$ is the original multiplication. If $U$ has rank $n$, write $H=\sum_{i=1}^n p_i\otimes q_i\otimes r_i$ by contracting the last slots. Nonsingularity forces each list to be a basis and $p_i(1),q_i(1)$ to be nonzero. Comparing coefficients of $r_i$ gives

$$
p_i(1)q_i(Pb)=p_i(b)q_i(1),\qquad
\frac{p_i(m_U(a,b))}{p_i(1)}
=\frac{p_i(a)}{p_i(1)}\frac{p_i(b)}{p_i(1)}.
$$

Thus $m_U$ is coordinatewise multiplication in the normalized $p_i$ coordinates. Continuity proves smoothability if ordinary border rank equals $n$. Conversely, iterating a multiplication law and applying $\lambda$ is polynomial in its structure constants. For split coordinatewise multiplication this gives a sum of at most $n$ weighted powers. Taking closures and using the flattening bound proves part 2.

## A sparse coefficient formula for unequal branches

On one branched factor let $\lambda_0$ extract the coefficient of $s$. Its product pairing is perfect, pairing $1$ with $s$ and each branch exponent $j$ with $h_i-j$. Every perfect functional is $\lambda_0(u\,\cdot)$ for a unit $u$, by nondegeneracy. A $d$th root of $u$ exists by taking a root of its nonzero residue and then using the finite binomial series. Hence a linear change reduces the problem to $\lambda_0$.

Write the input as $a+bs+\sum_i X_i(x_i)$ with $X_i(t)=\sum_{j=1}^{h_i-1}c_{ij}t^j$. The power has top coefficient

$$
d a^{d-1}b+\sum_i [t^{h_i}](a+X_i(t))^d.
$$

Fix one branch of height $h$ and put $L=(d-1)(h-1)$. Its polynomial has degree at most $d(h-1)=h+L-1$. Consequently

$$
\frac{1}{L}\sum_{\zeta^L=1}\zeta^{-h}(a+X_i(\zeta))^d
=[t^h](a+X_i(t))^d+\mathbf 1_{L=h}a^d.
$$

Indeed the sum selects exponents congruent to $h$ modulo $L$, and $L\ge h$. Every extra constant power can be absorbed into the common term by replacing $b$ with $b-ca/d$, where $c$ counts branches with $L=h$. For any linear form $b'$ that common term costs at most $d$ powers, since

$$
d a^{d-1}b'=\frac1d\sum_{\zeta^d=1}\zeta^{-1}(a+\zeta b')^d.
$$

The resulting count is $d+(d-1)\sum_i(h_i-1)=(d-1)(\dim A_{\rm loc}-1)+1$. A field factor costs one power. Summing and using part 1 proves both exact ranks.

## Splitting one point at a time

We prove smoothability by induction on dimension. With no branches the dual numbers deform by $s^2=ts$ to two points for $t\ne0$. Otherwise choose one branch $x$ of height $h$ and replace its last relation by

$$
x^h=s+t x^{h-1}.
$$

Keep the other relations. The original basis still spans by reduction. For $t\ne0$ map this algebra to $K$ by $x\mapsto t$ and all other nonunit generators to zero. A second quotient imposes $x^{h-1}=-s/t$. For $h=2$ this removes the branch, and for $h>2$ it shortens the branch by one after rescaling $x$ by an $(h-1)$st root of $-t$. In each case these substitutions satisfy the deformed relation and define a surjection to the asserted smaller algebra. The two quotient kernels are comaximal because $x$ is nilpotent in the second quotient and invertible in the first. The product quotient therefore has full original dimension, proving the basis assertion. At $t=0$ the given multiplication table already has that basis. Reduction gives polynomial structure constants throughout.

A direct product of smoothable laws is smoothable by taking the direct sum of their multiplication tables and passing to closures in each argument. Thus the nonzero fibers are smoothable by induction, and the closed condition passes to $t=0$. Part 2 completes the proof.

For example, three branches of heights $2,3,5$ give dimension $9$ and a cubic of ordinary and symmetric rank $17$, border rank $9$, and a unique length-$9$ spanning scheme supported at one point. Here the height-two branch contributes the extra constant power in the coefficient formula. Its absorption is essential to the count.

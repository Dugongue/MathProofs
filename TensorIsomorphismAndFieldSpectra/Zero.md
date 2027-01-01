# Sharp format thresholds over an ordered computable field

Over a single ordered computable field of characteristic zero, the smallest hard cube has side **three** for ordinary tensor isomorphism and **two** for special-linear tensor isomorphism. The distinction already occurs inside one ordinary orbit of rational tensors.

## Theorem

There exists a computable ordered field $F$ with effective univariate polynomial factorization and with $\mathbb Q$ relatively algebraically closed in $F$, for which every positive format $a\times b\times c$ satisfies the following table. The parameter $s$ is the minimum of the three dimensions. Completeness means computably enumerable completeness under computable many-one reductions.

| Comparison over $F$ | Decidable | Complete |
| --- | --- | --- |
| Three independent general linear groups | $s\le 2$ | $s\ge 3$ |
| Three independent special linear groups | $s=1$ | $s\ge 2$ |

The decision procedures are uniform over the indicated formats. Each completeness claim holds even with the format fixed.

* At $3\times3\times3$, one integer entry varies against a fixed target. The tensors are symmetric and concise. On these instances the answer is unchanged even if the three changes of basis must be **one and the same** determinant-one matrix.
* At $2\times2\times2$, the special-linear hard instances have rational entries and a fixed target. All are explicitly equivalent under the general linear groups. Clearing denominators on both sides also gives integer pairs.
* Every hard family displayed below becomes entirely positive over the same quadratic extension $F(i)$.

The field and the ordinary pencil algorithm come from [A sharp side-length threshold for ordinary tensor isomorphism](../TensorFieldDegrees/CharacteristicZero.md). We sharpen the previous $3\times3\times4$ construction and obtain a separate threshold for determinant-one changes. We also prove a field-independent decision equivalence for the smallest special-linear cube.

Regard tensors as trilinear forms, acted on by substitution in the three arguments. A tensor is concise when the radical in each argument is zero. Here a radical consists of all vectors in that argument giving the zero form on the other two arguments.

## The arithmetic input

For a computably enumerable set $A$ use the ordered field $F_A$ of the [field construction](../TensorFieldDegrees/CharacteristicZero.md). If $p_e$ lists the primes congruent to $3$ modulo $4$, the field is the union of the function fields of finite products of the conics $X_e^2+Y_e^2=p_e$ for $e\in A$, with the coordinates adjoined at enumeration. The result used below is

$$
m\in N_{F_A(i)/F_A}(F_A(i)^\times)
\quad\Longleftrightarrow\quad
\{e:v_{p_e}(m)\text{ is odd}\}\subseteq A
\qquad (m\in\mathbb Z_{>0}).
$$

Indeed the norm is the sum of two squares. The included primes are norms by construction, and the other factors allowed on the right are norms by the two-square theorem and multiplicativity. For an omitted $p_e$, all the adjoined conics have points over $\mathbb Q_{p_e}$ by reduction and Hensel lifting, hence are rational there. A sum-of-two-squares representation at a finite stage would specialize to one over $\mathbb Q_{p_e}$, where such a nonzero sum has even valuation since $-1$ is a nonsquare modulo $p_e$.

Take $A$ to be the halting set for the theorem. It suffices to realize these norm tests with $m=p_e$. All the orbit tests in the theorem are computably enumerable by enumerating matrices and checking the equations. For general $A$ the displayed tests on the domain of positive-integer parameters below have exactly the many-one degree of testing containment of a finite set in $A$ on the domain of finite sets, since one can take products of the corresponding primes.

## A symmetric ternary cubic

Work first over any characteristic-zero field $k$. Fix $d\in k^\times$, put $H=\operatorname{diag}(1,-d)$ and let $N_d$ be the subgroup of $k^\times$ represented by $x^2-dy^2$. This is the image of the norm on units of $k[t]/(t^2-d)$, including the split case.

For $m\in k^\times$ let $S_m$ be the symmetric tensor with entries

$$
(S_m)_{113}=1,\qquad (S_m)_{223}=-d,\qquad (S_m)_{333}=-3m^3
$$

and their permutations, all other entries zero. Its cubic on the diagonal is

$$
f_m(u,z)=3z(u^\top H u-m^3z^2),\qquad u=(x,y)^\top.
$$

**Claim.** For $m,r\ne0$ the following are equivalent.

1. $S_m$ and $S_r$ are equivalent under three independent invertible changes.
2. $m/r\in N_d$.
3. A single matrix in $\mathrm{SL}_3(k)$ applied in all three slots takes $S_m$ to $S_r$.

**Proof.** The slices of $S_m$ are $E_{13}+E_{31}$, $-d(E_{23}+E_{32})$ and $\operatorname{diag}(1,-d,-3m^3)$. They are independent, so the tensor is concise by symmetry. If a matrix $P$ satisfies

$$
S_m(Pv,w,t)=S_m(v,Pw,t)
$$

for every $v,w,t$, each slice times $P$ is symmetric. The first two slices give $P_{31}=P_{32}=P_{12}=P_{21}=0$ and all diagonal entries equal. The third then gives $P_{13}=P_{23}=0$. Thus $P$ is scalar.

Suppose $S_m(Bv,Cw,Dt)=S_r(v,w,t)$. Interchanging $v,w$ on the right and using symmetry on the left gives the preceding identity for $P=BC^{-1}$. Exchanging the other arguments shows that $B,C,D$ are proportional. Hence the two cubics agree under one invertible substitution up to a nonzero overall scalar.

The rank-three quadratic factor cannot split into two linear factors, even over an algebraic closure. The substitution must therefore preserve the unique linear factor up to scalar. It has the form $(u,z)\mapsto (Lu+vz,cz)$, where $L$ is invertible and $c\ne0$. Comparing mixed terms in the quadratics gives $L^\top H v=0$, so $v=0$. Comparing the remaining terms gives

$$
L^\top H L=(m/r)^3 c^2 H.
$$

Evaluation at the first coordinate vector shows that $(m/r)^3c^2$ is a norm. Every nonzero square is a norm, so $m/r$ is a norm.

Conversely put $h=m/r=a^2-db^2$. Multiplication by $a+bt$ has matrix

$$
L=\begin{pmatrix}a&db\\b&a\end{pmatrix},
\qquad L^\top H L=hH,\qquad \det L=h.
$$

Now $\operatorname{diag}(L,h^{-1})$ has determinant one and $f_m(Lu,h^{-1}z)=f_r(u,z)$. Polarization in characteristic zero gives equality of the trilinear forms after that same substitution. This proves the claim.

Take $d=-1$ and $r=1$ over $F_A$. The power $m^3$ in the single varying entry allows the exact determinant-one substitution with no extraction of roots. Over $F_A(i)$ the norm form splits and represents every nonzero element.

### Concise and absolutely indecomposable cubes in every larger dimension

For each $n\ge3$ put $w\in k^{n-3}$ and replace $f_m$ by the cubic

$$
3z\left(u^\top H u + m w^\top w - m^3 z^2\right).
$$

Again take its symmetric trilinear form. All three criteria of the claim still agree. This gives the same completeness for every fixed side $n\ge3$ **even on symmetric concise cubes that stay indecomposable over the algebraic closure**.

To check this, put $H_m=H\oplus mI_{n-3}$. The first $n-1$ slices are nonzero multiples of $E_{in}+E_{ni}$ and the last is $\operatorname{diag}(H_m,-3m^3)$. The slices are independent. Symmetry of each slice times $P$ forces row $n$ to vanish off the diagonal by taking an index $i<n$ distinct from the column in question. It also forces each row $i<n$ to be supported on columns $i,n$ with diagonal entry $P_{nn}$. The last slice kills the remaining off-diagonal entries. This scalar conclusion holds over any extension. In particular a direct sum into two nonzero tensors is impossible. The three projections onto the first summand would act identically on the form when applied in the respective slots. For projections $P,Q,R$ we would have

$$
T(Px,y,z)=T(x,Qy,z)=T(x,y,Rz).
$$

Interchanging $x,y$ and using symmetry in the last equality shows $T(Qx,y,z)=T(x,y,Rz)$ as well. Conciseness gives $P=Q$, so they are scalar projections, a contradiction.

The same proportionality and linear-factor argument as before now gives $L^\top H_m L=h^3 c^2 H_r$ for $h=m/r$. Removing the square $(hc)^2$ from the multiplier, this shows

$$
H\oplus mI_{n-3}\ \simeq\ hH\oplus mI_{n-3}
$$

by isometry. Cancel the common lines to get $H\simeq hH$, so $h\in N_d$. For the cancellation, carry one image vector to the matching vector of equal nonzero length by an orthogonal transformation and restrict to the orthogonal complements. For vectors $v,v'$ of equal nonzero length, reflection in $v-v'$ suffices when that difference has nonzero length. Otherwise $v+v'$ has nonzero length and reflection in the sum followed by negation suffices.

Conversely use the original two-dimensional norm matrix $L_0$ of determinant $h$, acting as $\operatorname{diag}(L_0,I_{n-3},h^{-1})$. This has determinant one and gives the claimed exact cubic substitution. For $d=-1$ and positive integer $m$ the resulting tensor entries are integers.

## Quadratic algebra multiplication and determinant constraints

Let $K$ be a two-dimensional commutative associative unital $k$-algebra with a fixed basis. Write $M_a$ for multiplication by $a\in K$ and $N(a)=\det M_a$. Consider

$$
T_K(x,y,z)=z^\top(xy)
$$

where the product is a coordinate column. This tensor is concise, since multiplication by the unit is the identity and products span $K$.

The stabilizer of $T_K$ under independent invertible substitutions is exactly the set of triples

$$
\big(M_a\sigma,\ M_b\sigma,\ (M_{ab}\sigma)^{-\top}\big),
\qquad a,b\in K^\times,\quad \sigma\in\operatorname{Aut}_k K.
$$

Indeed if $(g,h,l)$ stabilizes the tensor then $g(x)h(y)=f(xy)$ with $f=l^{-\top}$. Substitution of the unit gives $f=M_a h=M_b g$ for $a=g(1),b=h(1)$. Invertibility forces both $a,b$ to be units. Dividing $f$ by $ab$ now gives a unital multiplicative linear bijection $\sigma$, and the formula follows. The same argument between two such tensors yields an algebra isomorphism between their algebras. Conversely an algebra isomorphism gives such a tensor equivalence by taking the inverse transpose in the last slot.

Thus for $e=\det\sigma$, the possible determinant triples are precisely

$$
\left(eN(a),\ eN(b),\ \frac1{eN(a)N(b)}\right).
$$

Their product is $e$. For any triple of nonzero scalars $(D_1,D_2,D_3)$, set $e=D_1D_2D_3$. The triple occurs if and only if $e$ occurs as an automorphism determinant and $D_1/e,D_2/e$ are both norms.

For $K=k[t]/(t^2-d)$ with $d\ne0$, take the basis $1,t$ and put $U_m=\operatorname{diag}(1,m)$. Define

$$
B_m(x,y,z)=T_K(U_m x,U_{1/m} y,z)
=(x_1y_1+d x_2 y_2)z_1+(m x_2y_1+m^{-1}x_1y_2)z_2.
$$

All $B_m$ lie in a single ordinary orbit. A special-linear equivalence between $B_m$ and $B_r$ exists precisely when the stabilizer of $T_K$ realizes $(m/r,r/m,1)$, by composing the indicated substitutions with the equivalence and the inverse target substitutions. This forces $e=1$, and the exact criterion is again

$$
m/r\in N_d.
$$

With $d=-1$ and $r=1$, this proves the claimed hardness in the smallest special-linear cube. Only two rational entries vary. Multiplying both arrays by $m$ for positive integer $m$ gives an integer pair without changing the answer.

## Extending to every format

Adding unused coordinates to any slot introduces precisely those coordinates as its radical when the original tensor is concise. Any invertible equivalence descends to an invertible equivalence on the quotients by the three radicals. Every original special-linear equivalence extends by the identity. The ternary family therefore gives both completeness claims whenever $s\ge3$.

For $s=2$, arrange the dimensions as $2,b,c$. Pad $B_m$ and $B_1$ with zeros, keeping the first slot unchanged. In an ambient special-linear equivalence the first induced determinant is still one, though determinants in the other two quotient slots can change. Composing as above gives an automorphism triple of $T_K$ with first determinant $m$. For $k=F_A$, $d=-1$ and $m>0$, every unit norm is positive and $e$ is $1$ or $-1$. Thus $m=eN(a)$ forces $e=1$. Conversely a norm gives a true special-linear equivalence already on the small cube. This proves the special-linear lower bound regardless of padding in the last two slots.

If $s=1$, the special-linear problem is comparison of rectangular matrices under determinant-one row and column operations. Equal rank is sufficient except for square invertible matrices, where equality of determinants is necessary and sufficient. To see this, consider the rank normal form with leading block $I_r$. If both sides have slack, independent scalings on unused coordinates realize both stabilizer determinants freely. If only one side has slack, a basis change on the full side and the inverse transpose on the other active block preserve the matrix, and a scaling in the slack realizes the remaining determinant. Thus arbitrary invertible comparisons can be corrected in either case. In the square invertible case one determinant-one change suffices for equal determinants.

Finally the [ordinary pencil algorithm](../TensorFieldDegrees/CharacteristicZero.md) applies uniformly for $s\le2$. It compares the minimal indices and homogeneous invariant factors up to a common projective substitution, using effective factorization and descent from finite splitting fields. This completes the theorem.

## Exactly what the full two-dimensional cube decides

Here $k$ is **any computable field**, with no factorization hypothesis. Write

$$
K(p,d)=k[t]/(t^2-pt-d),\qquad Q_{p,d}(x,y)=x^2+pxy-dy^2.
$$

The latter is the determinant of multiplication by $x+yt$ in the basis $1,t$.

**Decision equivalences.** Ordinary $2\times2\times2$ isomorphism is computably many-one equivalent to isomorphism of the algebras $K(p,d)$. In characteristic different from two this is just the square test. Special-linear $2\times2\times2$ isomorphism is computably many-one equivalent to the following single joint test.

* In characteristic different from two, given $d,m,n\in k$, require that $m,n$ be nonzero and both represented by $Q_{0,d}$.
* In characteristic two, given $p,d,u,m,n\in k$, require that $m,n$ be nonzero and both represented by $Q_{p,d}$, and that $a^2-pa=u$ have a root in $k$.

Representations are independent, with a common quadratic algebra. Thus in odd characteristic or characteristic zero the special-linear problem has exactly the Turing degree of one uniform norm test. Allowing $d=0$ includes the square test. In the ordinary comparison the square test means membership in the set of **nonzero** squares, with zero a negative input.

**Proof.** Compare the three radical dimensions first. Apart from zero and rank-one tensors, the only nonconcise case up to permuting slots is a one-dimensional first quotient with a nonsingular $2\times2$ bilinear form on the remaining slots. The first quotient may be scaled arbitrarily even by ambient determinant-one substitutions, by compensating on its radical. The other two slots have no slack. Consequently ordinary comparison is automatic and special-linear comparison requires exactly that the ratio of the two matrix determinants be a square. This is sufficient by rescaling and the square invertible matrix case above. Rank-one tensors are equivalent even under determinant-one substitutions by the slack argument in all three slots. These special-linear cases fit the joint test with $d=0,n=1$ and, in characteristic two, $p=u=0$. Use the determinant ratio for $m$, or $m=1,0$ for known yes and no answers respectively.

For a concise tensor write $T(x,y,z)=z^\top(x_1M+x_2N)y$. Some slice combination is invertible. Otherwise the two independent slices have rank one and their sum has rank at most one, so their image lines or their kernel lines coincide. Either violates conciseness. Normalize by invertible substitutions to $M=I$ and $N$ nonscalar. There exists $v$ such that $v,Nv$ are independent since a linear map preserving every line is scalar. In this basis $N$ acts as multiplication by $t$ on $k[t]/(\chi_N(t))$ with $\chi_N$ its characteristic polynomial. This identifies the tensor with $T_K$ for an algebra $K=K(p,d)$ by known invertible substitutions.

The multiplication-tensor argument proves the ordinary equivalence, in both directions. Definite yes and no answers can use comparison of the dual numbers with themselves and with the split algebra respectively. When two is invertible, complete the square to set $p=0$ in each algebra. Two nonzero parameters $d,d'$ then give isomorphic algebras exactly when $d/d'$ is a square. Indeed the image of the second generator has form $a+et$ with $e\ne0$, and its square lying in the ground field forces $a=0$. This also separates $d=0$ from nonzero $d'$. Conversely comparing with $d'=1$ tests nonzero square membership.

For the special-linear comparison, write the two inputs as $T_K$ and $T_{K'}$ with known substitutions $A_i$ and $A'_i$ respectively, where $K'=K(p',d')$. Define

$$
D_i=\det A_i/\det A'_i,\qquad e=D_1D_2D_3.
$$

A special-linear equivalence exists exactly when a triple $(g,h,l)$ with these three determinants satisfies $T_K(gx,hy,lz)=T_{K'}(x,y,z)$. This follows by composing with $A_i$ on the left and $(A'_i)^{-1}$ on the right. The multiplication argument shows that the underlying algebra isomorphism $\sigma:K'\to K$ must have determinant $e$. Thus $\sigma(t')=a+et$. Substitution in the defining polynomial gives exactly

$$
2a+pe=p',\qquad a^2-p'a=d'-e^2d.
$$

The remaining conditions are that $m=D_1/e$ and $n=D_2/e$ be represented by $Q_{p,d}$. Indeed for such units the determinant of the inverse transpose in the third slot is then $D_3$, as required. No isomorphism or norm witnesses need be found.

When two is invertible, use the completed-square bases from the start, recording their effects on the $A_i,A'_i$. The isomorphism conditions reduce to $a=0$ and $d'=e^2d$. In characteristic two, check $p'=ep$ and divide the remaining equation by $e^2$. This gives the required root test with $u=d'/e^2-d$ and unknown $a/e$. A failed scalar equality gives a fixed negative instance of the joint test.

Conversely for nonzero $m,n$ take $K=K(p,d)$ and use substitutions of determinants $(m,n,1/(mn))$ on $T_K$, for example the diagonal matrices $U_s$ above with these three values of $s$. Compare against $T_{K'}$ without substitutions. When two is invertible use $p=0$ and $K'=K$. In characteristic two use $K'=K(p,d+u)$. Then $e=1$, so the required conditions are exactly the given joint test. If either prescribed norm is zero, return a fixed inequivalent pair such as zero and a rank-one tensor. This completes the reductions.

## The exact degree of the entire special-linear cube

For the fields $F_A$ one can classify the **unrestricted inputs** in format $2\times2\times2$. Write

$$
\mathcal F(A)=\{(1,S): S\text{ finite and }S\subseteq A\},
$$

with inputs $(b,S)$ for $b\in\{0,1\}$. The extra bit supplies a uniform negative instance even if $A$ contains every index.

**Theorem.** The following problems have exactly the same computable many-one degree.

1. Membership in $\mathcal F(A)$.
2. Existence of an $F_A$-point on a nonsingular projective plane conic over $F_A$.
3. Special-linear isomorphism of arbitrary $2\times2\times2$ tensors over $F_A$.

In particular the last problem realizes every computably enumerable Turing degree, while ordinary comparison on the same cube stays decidable. Moreover every special-linear instance on the cube can be computably reduced to the single-entry integer family of symmetric ternary tensors above, under ordinary isomorphism.

**Simultaneous version.** Suppose the input coefficients use only a fixed finite list $J$ of conic coordinates. From these data alone one can compute a bit $b$ and a finite set $S$ such that, simultaneously for every $B\supseteq J$, the conic or special-linear cube instance is positive over $F_B$ exactly when

$$
b=1\quad\text{and}\quad S\subseteq B.
$$

Here $B$ need not be enumerable for the algebraic assertion. Every such condition is realized by an integer conic, by a pair of rational two-dimensional cubes under special-linear comparison and by a pair of integer ternary cubes under ordinary comparison. Thus a single conversion works throughout this family of fields.

**Proof.** The lower reductions from the finite-set test use $m=\prod_{e\in S}p_e$, the conic $x^2+y^2=mz^2$ and the pair $B_m,B_1$ with $d=-1$. The ternary family $S_m,S_1$ with $d=-1$ also realizes the finite-set test. For bit zero use $m=-1$ throughout, which gives negative instances by orderedness.

In the other direction, the joint test for the cube reduces to two conic decisions, except when $d=0$ where effective factorization suffices. The square test in this case is unchanged by adjoining any additional conic coordinates. Indeed $F_J(i)$ is relatively algebraically closed in the purely transcendental extension $F_B(i)$, and intersection with the fixed field of conjugation gives $F_J$. The changes of bases in the joint test use only the input stage. For $dm\ne0$ the conic $x^2-dy^2=mz^2$ is nonsingular. A point at infinity implies that $d$ is a square, in which case every nonzero $m$ is represented. Two finite-set tests combine by taking the conjunction of the bits and the union of the sets. It remains to reduce **one arbitrary conic** to one finite-set test.

### Step 1. Pass to a rational function field

Put $L=F_A(i)$. Recall the concrete realization from the field construction,

$$
L=\mathbb Q(i)(z_j:j\in A),\qquad
\sigma(i)=-i,\quad \sigma(z_j)=p_j/z_j,\qquad
F_A=L^\sigma.
$$

Only finitely many variables, with known indices $J\subseteq A$, occur in the input coefficients. Write $L_J=\mathbb Q(i)(z_j:j\in J)$. A conic $C$ with a point over $L$ already has a point over $L_J$ by specializing any additional variables away from the denominators and a nonzero coordinate. This uses only that $L_J$ is infinite.

Solubility over $L_J$ is decidable. We give details of the rational function step following [van Hoeij and Cremona, *Solving conics over function fields*](https://numdam.org/articles/10.5802/jtnb.560/). Diagonalize and induct on the number of variables. At the base $\mathbb Q(i)$ use [Hasse–Minkowski, Voight, Theorem 14.6.9](https://link.springer.com/chapter/10.1007/978-3-030-56694-4_14). Search for a rational point while searching for a Gaussian prime and a positive power modulo which there is no primitive solution of an integral model. Here primitive means that at least one coordinate is a unit at that prime. A finite local obstruction is detected this way by compactness, and the complex place is automatic. The local-global theorem guarantees termination.

For the inductive step over $E(t)$, with $E$ the field in the remaining variables, write the equation as $aX^2+bY^2+cZ^2=0$ for pairwise coprime squarefree $a,b,c\in E[t]$. Clear denominators, remove square factors by scaling coordinates, and remove common factors. A prime dividing two coefficients can be moved to the third by multiplying the equation by that prime and removing squares.

For each prime $P$ dividing $a$, require $-c/b$ to be a square modulo $P$, and impose analogous tests cyclically. This is necessary by taking a primitive polynomial solution. If $Y,Z$ both vanished modulo $P$, squarefreeness would force $X$ to vanish too. These tests are effective. For $w\ne0$ in $E[t]/P$, the algebra obtained by adjoining a formal square root of $w$ is a field exactly when $w$ is a nonsquare. This finite separable $E$-algebra has a single generator, since one can choose an element separating all embeddings over an algebraic closure by avoiding finitely many proper linear subspaces over the infinite field $E$. Find one by enumeration and the power-basis test. Factorization over $E$ decides irreducibility of its minimal polynomial, using ordinary multivariate factorization after clearing denominators.

Write $A_1,A_2,A_3$ for the three degrees and $D$ for their sum. The chosen residue roots give linear congruences such as $Y\equiv \sqrt{-c/b}\,Z\bmod P$, imposing at most $D$ scalar conditions and ensuring divisibility of the left side by $abc$.

* If the degrees do not all have the same parity, take coordinate polynomials of degrees strictly less than $(D-A_i)/2$. There are $D+1$ coefficients in total, since two of the bounds are half-integral. A nonzero solution of the linear conditions gives a left side of degree below $D$, hence zero.
* Otherwise test the conic of the three leading coefficients over $E$ recursively. This is necessary by looking at the highest degree in a polynomial solution, with zero entries for the terms below that degree. If soluble, take coordinate degrees at most $(D-A_i)/2$, giving $D+3$ coefficients. Require the three coefficients at these upper bounds to lie on the line spanned by one solution of the leading conic. These two more linear conditions still leave a nonzero solution, now with the degree-$D$ coefficient zero. Again divisibility implies the equation.

This proves the required decision step. A negative result gives the bit-zero answer. Otherwise find a point over $L_J$ by enumeration.

### Step 2. Reduce descent to one norm

Parametrize $C$ from the point by lines, obtaining an isomorphism $\mathbb P^1\to C$ over $L_J$. Transferring conjugation to $\mathbb P^1$ gives $[v]\mapsto[M\sigma(v)]$ for some $M\in\mathrm{GL}_2(L_J)$. Indeed, composing the transferred map with coordinate conjugation gives an automorphism of the projective line, hence a fractional linear map. The matrix can be recovered from the images of three distinct points. Since conjugation squares to the identity,

$$
M\sigma(M)=b I,\qquad b\in L_J^\times.
$$

Conjugating this equality and comparing with $\sigma(M)M=bI$ gives $\sigma(b)=b$.

An $F_A$-point is equivalent to a fixed projective point over $L$, since dividing homogeneous coordinates by a nonzero coordinate makes any fixed point rational over the fixed field. A fixed line gives $M\sigma(v)=h v$ for some $h\in L^\times$, whence $b=h\sigma(h)$. Conversely if $b=h\sigma(h)$, the map $\tau(v)=h^{-1}M\sigma(v)$ is a semilinear involution. For any nonzero $v$, either $v+\tau(v)$ is a nonzero fixed vector or $iv$ is one. Thus the conic question is exactly membership of $b$ in the image of $h\mapsto h\sigma(h)$.

### Step 3. Remove all nonconstant factors

Use the Laurent polynomial ring $\mathbb Q(i)[z_j^{\pm1}:j\in J]$, a unique factorization domain preserved by $\sigma$. Factor $b$ in its fraction field. Conjugation permutes prime classes modulo units. The signed exponents are equal on exchanged pairs. On each fixed prime the exponent must be even for a norm. This is still necessary after adjoining any extra variables, because prime elements remain prime and distinct classes remain distinct in Laurent polynomial extensions.

If a parity test fails return bit zero. Otherwise choose $h_0$ using half each fixed exponent and the full common exponent on one prime of each exchanged pair. Then $r=b/(h_0\sigma(h_0))$ is a fixed Laurent unit. It lies in $\mathbb Q^\times$ since the exponent vector of a monomial is negated by $\sigma$ and its coefficient is then fixed by ordinary conjugation.

A rational $r$ is a norm precisely if $r>0$ and every $p_j$ with odd valuation in $r$ has $j\in A$. This follows by clearing the denominator with a rational square and applying the arithmetic input above. Equivalently, if $r=h\sigma(h)$ then the exponents of $h$ on each exchanged pair are opposite and the fixed exponents are zero. Dividing $h$ by factors of the form $g/\sigma(g)$ makes it a Laurent unit over a finite larger variable set, so $r$ is the product of a Gaussian rational norm and integral powers of the corresponding $p_j$.

Thus the reduction returns the positivity bit and the finite list of these indices. All calculations before the final test used only $J$. Every argument therefore holds with $A$ replaced by any $B\supseteq J$, proving the simultaneous version. The result on Turing degrees follows since $\mathcal F(A)$ and $A$ compute one another by singleton tests and finite conjunctions.

## Varying the field at fixed dimension

The [split argument for simultaneous comparisons](Positive.md) also works at fixed dimension in characteristic zero. Let $L_A$ denote the special-linear two-cube problem over $F_A$. Every $\Sigma^0_3$ preorder $R$ on natural numbers admits a uniformly computably enumerable family $(A_x)$ such that

$$
x\,R\,y\quad\Longleftrightarrow\quad
L_{A_x}\le_1 L_{A_y}\quad\Longleftrightarrow\quad
L_{A_x}\le_T L_{A_y}.
$$

Here $\le_1$ is injective computable many-one reducibility. The same equivalences hold with either side replaced by the corresponding conic problem or by the ordinary comparison of the integer family $S_m,S_1$ with $m\ne0$, $d=-1$.

Indeed take the sets of coded intersections $C_i$ and the comparison preorder $\preceq$ of the linked proof. Use its componentwise reduction of $R$ to $\preceq$ to choose the indices $i$ for $A_x=C_i$. When $i\preceq j$, that proof replaces each membership question to $C_i$ by a constant or one membership question to $C_j$. This replacement preserves finite conjunctions, so it carries $\mathcal F(C_i)$ to $\mathcal F(C_j)$. In the other direction a Turing comparison gives $C_i\le_T C_j$ by the degree result above, which forces $i\preceq j$ by the common lower bound property in the split argument.

To make the positive reduction injective, use the integer parameter $m$ from the finite-set test, including $m=-1$ for bit zero. This integer is odd. Encode the entire original input string by a natural number $v$ injectively and replace $m$ by $4^v m$. This preserves the norm answer and the exponent at two recovers $v$. The target conic, the pair $B_{4^v m},B_1$ and the ternary comparison each retain the new parameter injectively. Use the displayed coefficient arrays with no identification of different inputs up to changes of basis.

On the full family indexed by the standard enumeration $W_e$ of computably enumerable sets, the injective and many-one comparison preorders are consequently $\Sigma^0_3$-complete, since all these languages are uniformly computably enumerable and the upper bound is the [program-index test](Positive.md). The Turing comparison preorder is exactly $W_e\le_T W_f$ and hence $\Sigma^0_4$-complete by [Ianovski, Miller, Ng and Nies, Theorem 5.1](https://www.cs.auckland.ac.nz/~nies/papersnew/Ianovski_et_al_complexity_equrels.pdf#page=15).

## Context and scope

For the classical arithmetic of cubes see [Bhargava, *Higher composition laws I*](https://annals.math.princeton.edu/2004/159-1/p03) and [Gan and Savin, *Twisted Bhargava Cubes*](https://arxiv.org/abs/1306.0133). For related questions about congruence and equivalence of multilinear maps see [Belitskii, Futorny, Muzychuk and Sergeichuk, *Congruence of matrix spaces, matrix tuples, and multilinear maps*](https://arxiv.org/abs/2009.13894). The elementary stabilizer arguments above include degenerate quadratic algebras and distinguish the determinant conditions explicitly.

The undecidability examples use an infinite computable field. They give no undecidability result over $\mathbb Q$ or a finite field, and no finite-field time lower bound.

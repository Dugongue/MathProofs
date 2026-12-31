# Arbitrary Frobenius flock spectra with multilinear representations at every width above one

## Statement

For a finite matroid $M$, let $L(M)$ and $A(M)$ be its linear and algebraic characteristic sets, respectively, including zero when applicable. Write $F(M)$ for the primes at which it has a Frobenius flock representation, with the convention of [Li, Definition 2.1](https://hexagonmath.org/pdf/2612.12794v1#page=3). A width-$d$ representation over $K$ assigns a $d$-space to each point so that every subfamily spans dimension $d$ times its rank.

**Theorem.** Let $S$ be the flock characteristic set of *any* finite matroid and let $L\subseteq S$ be finite. There is a simple 3-connected matroid $M$ of rank three such that

$$
 L(M)=L,\qquad A(M)=A(M^*)=F(M)=F(M^*)=S.
$$

Both $M$ and $M^*$ have width-$d$ representations

* for every $d\ge 2$ over every infinite field,
* for every $d\ge 2$ over every sufficiently large finite field,
* for all sufficiently large $d$ over **every** field, with one threshold independent of the field.

Thus over algebraically closed fields the full width profile is $\{1,2,\dots\}$ in characteristics in $L$ and $\{2,3,\dots\}$ everywhere else, even in characteristic zero. The common algebraic and flock spectrum can still vary through its entire possible range as a flock spectrum, subject to containing $L$. In particular it can be empty when $L$ is empty.

Equivalently, $S$ can be specified by a finite system of integer difference polynomial equations with existentially chosen automorphisms over finite fields. The primes in $S$ are those admitting solutions in some finite field of that characteristic. This equivalence is [Li, Theorem 1.1](https://hexagonmath.org/pdf/2612.12794v1#page=1). Li's Corollary 1.2 gives the scalar, algebraic and flock prescriptions. [Ganz, Multilinear characteristic sets of matroids](https://hexagonmath.org/2612.03102v1) treats prescribing exact and approximate multilinear characteristics. Here the simultaneous prescription uses a different weight constraint. It leaves arbitrary invertible matrix values available, including at width two over every infinite field.

For example take $L=\varnothing$ and $S$ the primes congruent to $3$ modulo $4$. Use $i^2=-1$, $2u=1$, $\sigma(i)=-i$ over finite fields. In odd characteristic the two roots are interchanged by Frobenius exactly in the specified residue class, and roots in the prime field are fixed by every automorphism. More generally the order and number-field examples of Li's Theorem 11.2 all apply.

## 1. Gate geometry and one additional valuation rule

We use the following results of [Li, Sections 6–9](https://hexagonmath.org/pdf/2612.12794v1#page=14). We give the details of the extensions needed for matrices.

A gate system has finitely many labels with unit $u$, additions $x+y=z$ and ordered products $xy=z$. The output differs from both inputs, and neither factor of a product is $u$. A scalar solution assigns distinct nonzero field elements to the labels with $u=1$ and satisfies the gates. A separated matrix solution imposes the same equations with $u=I$, requiring every label and every difference of distinct labels to be invertible.

On a common line place $U,V$ and the labels. Each gate has its own private points numbered from 0. For an addition the pairs $01,02,12,03,13,23$ lie on lines through $x,z,V,V,U,y$ respectively. For a product the sets $012,034,13,23,14,24$ lie on lines through $U,V,u,x,y,z$ respectively. These and the common line specify all collinear triples. With at least one gate this gives the simple rank-three matroid of Li's Lemma 6.1.

By Li's Propositions 2.6 and 6.4, a flock in characteristic $p$ gives integer weights $w$, nonzero coefficients $c$ in a finite field of that characteristic, and an automorphism $\sigma$ of that field, with

$$
 w(u)=0,\quad c(u)=1,\qquad
 w(z)=w(x)+w(y),\quad c(z)=c(x)\sigma^{w(x)}(c(y))
$$

on products. At additions with all three weights equal one has $c(z)=c(x)+c(y)$. No separation of coefficients is assumed. We use the weights of the proof of Proposition 6.4(a), applied to the finite-field family obtained in (b).

**Additional rule.** At every addition, the maximum of $w(x),w(y),w(z)$ occurs at least twice.

Indeed write $\nu$ for the matroid valuation with the minimizing convention. Subtract point weights to normalize $\nu(iUV)=0$ at every private point $i$. Put

$$
 H_{ij}=\nu(ijU),\qquad J_{ij}=\nu(ijV),
$$

with nonbases valued $+\infty$. For a label $s$, put $d_s=\nu(isU)-\nu(isV)$ for a private point $i$. By the line identity of Li's Lemma 6.2(a) this is independent of $i$, and for $i,j,s$ on a gate line it equals $H_{ij}-J_{ij}$. The identity says that for three distinct points on one line the difference between the values on two pairs sharing a point, completed to bases by an outside point, is independent of that outside point. It follows by basis exchange in both directions. The flock weights are $w(s)=d_u-d_s$, unchanged by the normalization.

For the addition, the lines $03V,12V$ give $J_{02}=J_{32}=J_{01}$ and $13U$ gives $H_{03}=H_{01}$ by that identity and the normalization. The three-term tropical Plücker relation with common point $U$ and four other points $0,2,3,V$ says the minimum of $H_{02},H_{23},H_{03}$ occurs twice. These give $d_z,d_y,d_x$ upon subtracting the common $J$ value. This proves the rule.

**Matrix realization.** A separated solution over an infinite field in size $d$ yields a width-$d$ representation. Replace scalar points in the construction of Li's Lemma 6.1(ii) by block rows, taking their row spaces. On the common line use $(I,0),(0,I),(I,s)$ with the label value denoted by $s$. Add one block column per gate, with $I$ in its private rows and zeros elsewhere. The first two blocks of the private rows are

$$
\begin{array}{ll}
+ &(0,0),(I,x),(I,z),(0,x),\\
\times &(0,0),(I,0),(x^{-1},0),(0,-I),(0,-y).
\end{array}
$$

Each difference on a listed line is an invertible left multiple of its indicated direction. In particular the last minus the third row of the product gives $-x^{-1}(I,xy)$. Distinct directions stack to full rank by separation. Thus for three private rows of the same gate, subtracting one from the other two gives rank $3d$ in total unless the two directions coincide, when the rank is $2d$. The same test works for two private rows and a common point. A single private row of a gate in a triple contributes its own $d$ pivots. These checks and separation give the required ranks through triples. A generic linear projection to dimension $3d$ preserves all these ranks simultaneously, since there are finitely many spans of dimension at most $3d$, each individually admitting an injective restriction. Larger sets contain a basis or lie on a listed line. The latter are already spanned by two of their points.

## 2. Forcing scalar weights to vanish while leaving matrix labels free

We first recall Li's power extension (Lemma 9.1). For a label $r\ne u$ and integer $h>0$ attach fresh labels and products

$$
 tr=v,\qquad A_i v=A_{i+1},\qquad B_i t=B_{i+1}\quad(0\le i<h),
 \qquad A_h B_0=Z=B_h A_0.
$$

The weight identities give $h w(r)=0$, hence $w(r)=0$. By that lemma a scalar solution with $r^h=1$ extends over an infinite field. A monomial solution over an algebraically closed field of prime characteristic extends whenever $r$ has degree zero. Here a monomial solution assigns distinct nonzero terms $a\Phi^n$ with $n\ge0$ and $\Phi a=a^p\Phi$, taking $u=1$ and using only additions with all three degrees equal. By Li's Proposition 7.2(c) such a solution supplies algebraic representations of the matroid and its dual in characteristic $p$.

For matrices the power extension admits the following lift for **any** $h$. Suppose $r$ is split diagonalizable with determinant one and is separated from the other labels, including $I$. In an eigenbasis choose an invertible diagonal $T$ and a cyclic permutation matrix $P$ with

$$
 Tr=PTP^{-1}.
$$

The diagonal entries of $T$ are determined successively up to a common factor, consistently because their required ratios have product one. Return both matrices to the original basis. Take $t=\alpha T,\ v=tr,\ A_0=\beta I,\ B_0=\gamma P$ and use the recurrences. The last equality follows from $vP=Pt$. All new matrices are invertible. Their monomial degrees in the three nonzero scalar parameters distinguish them from the old matrices and one another except for $t,v$, whose difference is invertible. For distinct monomial degrees the determinant of a difference is nonzero as a polynomial by considering the extreme term in a monomial order. Thus over an infinite field the enlarged solution can be separated.

Here is the replacement for applying the power extension directly to a marked label $r$. All the following auxiliary labels are fresh for each mark.

1. Put $rJ=K$, $JJ'=u$, $KK'=u$.
2. For each $M$ among $J,K,J',K'$ introduce $A+B=D$, $D+C=M$.
3. For each of the three summands introduce a product of two new factors equal to it. Apply the power extension to each of these factors, with the same $h$.

Every factor in step 3 has weight zero, so the three summands have weight zero. The additional rule gives $w(D)\le0$, $w(M)\le0$. The inverse pairs force all four weights in step 1 to vanish, hence $w(r)=0$.

Before attaching the power extensions, every separated scalar solution over an infinite field extends. Choose $J$ generic and let $K=rJ$, then take inverses. Their Laurent monomials are separated since $r\ne 1$. For each $M$ choose $A,B$ freely, take $D=A+B,C=M-D$, then split each summand as a product using a free nonzero first factor. These choices avoid finitely many equalities. In characteristic two the possible coincidence $D=C$ is ruled out by $M\ne0$. This works equally for a degree-zero marked label in a monomial solution, avoiding the old degree-zero values.

**Matrix extension lemma.** Over every infinite field $k$, every separated matrix solution in size $d\ge2$ extends through all three steps, for every $h$.

All generic choices below are rational functions of independent parameters, restricted by finitely many nonvanishing conditions. Such choices specialize over $k$. We may test that an individual nonvanishing condition is possible over an algebraic closure, even when the simultaneous specialization is required over $k$.

Take $J$ a generic invertible matrix, and define $K=rJ$, $J'=J^{-1}$, $K'=K^{-1}$. Each is individually generic in the space of matrices. Separation from old labels and between entries with opposite exponents under $J\mapsto tJ$ follows by scaling. The two remaining differences are invertible because $r-I$ is.

For all four targets we need separated decompositions into three determinant-one matrices. We detail the generic-fibre issue since the targets depend on one another. For one generic target $M$, choose $C$ generic in $\mathrm{SL}_d$, put $D=M-C$, choose the first $d-1$ rows of $A$ freely, and use

$$
 \det A=1,\qquad \det(D-A)=1
$$

to solve for two entries of the last row, leaving its other entries free. The cofactor vectors are generically independent since the two top row arrays can be varied independently as $D$ varies. One may use their first two coordinates, taking top rows spanning the coordinate hyperplanes with respective normals $e_1,e_2$ to see the nonzero minor. Set $B=D-A$. With $M$ varying, this parametrizes a dense open of $\mathrm{SL}_d^3$ birationally, with inverse given by $M=A+B+C$ and the retained entries. Here $\mathrm{SL}_d$ is irreducible and rational by Gaussian elimination. Thus $A,B,C$ are jointly generic when $M$ varies. They have simple spectra, and differences among $A,B,C,D$ are invertible generically. For example $D-A=B$, and $D-C$ is invertible generically since the sum of two generic special linear matrices is generic by the same two-row-array argument.

For clarity, each of $A,B,C$ separately ranges densely in $\mathrm{SL}_d$ even with the generic $M$ fixed. Indeed the map from triples to $(M,A)$ is dominant because $B+C$ is generic, and likewise for the other two projections. In the rational parametrization this means dominance over the function field of $M$, preserved by any extension of that field since the parameter space is open in affine space. Thus we can treat the four targets successively with all earlier choices fixed, using new independent parameters. For any previously fixed matrix $Z$ the function $\det(X-Z)$ does not vanish identically on $\mathrm{SL}_d$. Reduce $Z$ by invertible left and right transformations to diagonal form, and choose a diagonal test matrix in the transformed space with the required nonzero determinant and all diagonal entries avoiding the corresponding entries of the transform of $Z$. This is possible since $d\ge2$. This test also gives separation for $D=M-C$ from any earlier $Z$. The internal conditions already checked at the generic $M$ persist after the field extensions.

Finally let $X$ be any one of these determinant-one summands. Choose a generic change of basis $P$ and write

$$
 P^{-1}XP=L_0 U_0,\qquad
 X=(P L_0 T P^{-1})(P T^{-1} U_0 P^{-1}),
$$

with $L_0$ unit lower triangular, $U_0$ upper triangular, and $T$ generic diagonal of determinant one. The pivots are available, for instance in an eigenbasis over the algebraic closure. Both displayed factors have determinant one and distinct diagonal entries in the chosen basis, hence split and diagonalizable. They have invertible difference generically by testing in that eigenbasis with $T$ generic. To separate the first factor from an earlier invertible $Z$, test

$$
 \det(T-L_0^{-1}P^{-1}ZP).
$$

The coefficient of the monomial omitting just the first diagonal entry of $T$ is $-(P^{-1}ZP)_{11}$, generically nonzero. That monomial remains unique on the determinant-one torus, since among squarefree monomials only the full and empty products coincide there. For the second factor test $\det(T^{-1}-P^{-1}ZP U_0^{-1})$ and omit the first entry of $T^{-1}$. Since the first column of the upper triangular inverse $U_0^{-1}$ is $e_1/(U_0)_{11}$, the coefficient is $-(P^{-1}ZP)_{11}/(U_0)_{11}$, again generically nonzero. A generic conjugate of an invertible matrix has a nonzero specified diagonal entry, as one sees by triangularizing over the algebraic closure. We can therefore choose each pair in succession. The matrix lift of the power extension applies to every factor, proving the lemma.

## 3. One system of equations for the different representations

Choose difference equations $f=0$ presenting $S$, with symbols $s_1,\ldots,s_k$. Take $N$ the product of primes in $L$, with empty product one. Use a fresh operator $s_0$, a fresh variable $x_0$ and ordinary variables $X,Y,Z$. Retain the order of the factors throughout the syntax. Form

$$
 Q=1-(XY-YX)Z,\qquad
 Q(s_0(x_0)-x_0-N)=0,\qquad Q(Nf)=0\quad\text{for all }f.
$$

In fields $Q=1$. With all operators the identity the possible characteristics are exactly $L$. With arbitrary automorphisms of finite fields the possible characteristics are exactly $S$. In fact when $p\nmid N$ the original equations must hold. Given a solution in characteristic $p$ extend the field finitely to adjoin a root of $x_0^p-x_0=N$ and extend the original operators using powers of Frobenius. Take $s_0$ to be Frobenius. When $p\mid N$ all variables may be zero with identity operators.

In size $d\ge2$ over an infinite field, take the operators to be identities, $X$ diagonal with distinct entries, $Y$ the matrix of a cycle of length $d$, and $Z=(XY-YX)^{-1}$. This inverse exists since the commutator acts by a cyclic shift with nonzero weights. Then $Q=0$ and the remaining variables may be zero.

We recall precisely the passage from these equations to gates. Use the split construction of [Li, Lemmas 8.1–8.3](https://hexagonmath.org/pdf/2612.12794v1#page=20), indexing subterms injectively and including the zero term. In this construction the word *scalar* designates a class of labels, regardless of the representation being tested.

* Each term (including inputs and constants) has two triples of scalar labels with the same sum. A product uses all nine ordered products of the first triple of the left input with the second triple of the right input. Signed sums enforce the term evaluations and the equations. In particular a constant is a signed sum of copies of the unit, an empty sum gives zero, and a vanishing equation requires the sum of a triple to be zero. An operator image of an entry $a$ of a first triple is represented in these sums by $b+b'$ with two fresh scalar labels.
* A signed relation $\sum_{i=0}^{m-1}\epsilon_i\lambda_i=0$ of positive length uses fresh scalar labels $I_i,H_i,P_i,T_i$. Impose $H_i=I_i+\epsilon_i\lambda_i$ (rearrange for a minus sign), $I_{i+1}=H_i+P_i$ and $T_i=T_{i+1}+P_i$, with $I_m=T_0,T_m=I_0$. Summing differences of $I_i+T_i$ recovers the relation.
* For operator $j$ introduce one shared label $J_j$. Use three fresh outputs for $J_j a,bJ_j,b'J_j$ and equate the first to the sum of the other two. These labels and $J_j$ are outside the scalar class.

Mark all scalar labels except $u$. Before applying the power extensions, attach steps 1–3 of Section 2 to the marks, up through the two factors of each summand.

Here are the three required lifts and the converse.

**Scalar and monomial lifts.** At each $p\in L$, the identity-operator solution lifts to a separated scalar solution over $\overline{\mathbb F}_p$ by Li's Lemmas 8.2(c), 8.1(c) and 8.3(d). At each $p\in S$, start with a finite-field solution. Write the operators as distinct positive powers of Frobenius by adding multiples of the extension degree over the prime field to their exponents. Keep these powers on $\overline{\mathbb F}_p$. The same splitting lemmas and Li's Lemma 8.3(c) give a monomial solution with all scalar labels of degree zero. These applications are to the ordered syntax as written, whose evaluation over fields is ordinary commutative evaluation. All new steps before the power extensions lift by the degree-zero construction in Section 2.

Choose one $h>0$ divisible by the multiplicative orders of all the factors to be pinned in the chosen scalar solutions for $p\in L$. There are finitely many and they lie in finite fields. Take $h=1$ if $L$ is empty. Attach the power extensions with this $h$. The scalar and monomial lifts extend by Li's Lemma 9.1(d),(e).

**Matrix lift.** We verify separation for the ordered matrix evaluation, which is additional to the field statements of Li. For each triple with prescribed sum $R$ use

$$
 a I,\quad b I,\quad R-(a+b)I
$$

with separate independent scalar parameters for every triple. The leading homogeneous parts of all entries are distinct nonzero scalar linear forms times $I$. Ordered product labels have leading parts given by products of these forms from disjoint left and right parameter sets. These products are distinct, since the linear forms within either class are pairwise nonproportional. Use one product label per ordered pair of entries. Any unused slots in the array of Li's Lemma 8.2 can simply be omitted. Consequently every label and every pairwise difference is invertible generically, by taking the top homogeneous part of its determinant. The operator images here are the entries $a$ themselves since the operators act identically. Split each image as $\zeta I+(a-\zeta I)$ with a fresh scalar $\zeta$. This preserves separation, even in characteristic two where the difference within the pair is $a$ up to sign.

For the signed relations take $I_0$ and each $P_i$ to be fresh scalar multiples of $I$. The recurrences determine $H_i,I_{i+1}$ forwards and $T_i$ backwards from $T_m=I_0$. The closing equality follows from the relation. Among these new expressions the sets of fresh parameters distinguish all labels except $H_i,I_i$, which differ by a signed invertible label. Thus every separation condition is again attainable. For each operator take $J_j$ a fresh scalar multiple of $I$. Its new labels are this multiple of the unit and of the entries $a,b,b'$ for its tests. Those entries are separated and distinct for a fixed operator, since each argument is tested only once per operator and the two summands are private. This proves separation. All relations evaluate in the intended order by distributivity. The matrix extension lemma now applies.

In particular the gates are admissible even if $S$ is empty. No product factor is the unit label by construction, and an output coinciding with an input would contradict the separated matrix solution, by cancellation for products or invertibility for additions.

**Converse.** In a flock the added gates force all marked weights to vanish. For each test the three product weights consequently equal $w(J_j)$, so the addition rule of Li's Proposition 6.4 applies to their coefficients. Canceling the nonzero $c(J_j)$ yields

$$
 \sigma^{w(J_j)}(c(a))=c(b)+c(b')
$$

for each test. Thus the scalar coefficients obey the signed relations and recover all difference equations with finite-field automorphisms $\sigma^{w(J_j)}$, by induction over the terms. Hence the prime belongs to $S$. For a linear representation use Li's Proposition 6.4(c), where $\sigma$ is the identity and one can take zero weights throughout (the ordinary linear realization with trivial valuation). The recovered field equations imply the characteristic belongs to $L$.

## 4. Conclusion and uniformity

Form the matroid of Section 1. The scalar lifts and Li's Lemma 6.1(ii) give precisely the stated linear characteristics. The monomial lifts give both algebraic lower inclusions. Algebraic representability in positive characteristic implies a flock, and the flock characteristic set is invariant under duality by [Li, Proposition 2.4 and Lemma 4.4(b)](https://hexagonmath.org/pdf/2612.12794v1#page=5). Algebraic representability in characteristic zero implies linear representability there by differentials. With the converse these facts give all four equalities.

The matroid is 3-connected. The common line contains at least three points, and the four private points of any addition lie outside it and are not collinear. Two lines cannot cover the ground set, since one would have to be the common line. Hence there is no coloop and no partition into two sets of size at least two with both ranks two. Simplicity and rank three now suffice.

Section 1 and the matrix lift give the asserted representations over infinite fields. Duality preserves the width over the same field. Indeed, concatenate column frames for the $d$-spaces into a full-row-rank matrix, and take a matrix whose rows are a basis for its kernel. On the column blocks indexed by $I$ the latter has rank $d(|I|-r(M)+r_M(E\setminus I))$ by subtracting the kernel dimension on the complement.

For fixed $d$ the representation conditions are a first-order sentence in the language of fields, using minors for the finitely many prescribed ranks. If arbitrarily large finite fields failed it, a nonprincipal ultraproduct along a sequence of increasing orders would be an infinite counterexample by Łoś's theorem. Apply this only at $d=2,3$ and let $q_0$ be a common size threshold. Direct sums of representations on the same ground set add widths, and $2,3$ generate all integers above one. This gives the second assertion uniformly in $d$.

Choose $m$ with $2^m\ge q_0$. For any finite field of size $q$, restriction of scalars from the extensions of degrees $m$ and $m+1$ supplies widths $2m$ and $3(m+1)$, and also $2(m+1)$ and $3m$. Their greatest common divisor is one. Their additive semigroup contains every sufficiently large integer, since its residues modulo $2m$ form the entire cyclic group. This proves the final uniform assertion.

In particular, over every finite field of size $q$, for every sufficiently large $d$ the matroid and its dual both admit finite random variables with joint entropy $d\,r(I)\log q$ on every subfamily $I$, using the rank function of the respective matroid. Apply a uniform random linear functional on the ambient space to the chosen bases of its point spaces. Every joint outcome is uniform on the image of the corresponding linear map. Thus even this uniform family of exact entropy realizations is compatible with every prescribed flock spectrum above.

## Sources and scope

* Yifeng Li, [Frobenius flock characteristic sets of matroids and existential difference equations](https://hexagonmath.org/2612.12794v1), especially Sections 6–9. The gate geometry, coefficient extraction, signed relation construction, power extension and monomial representation theorem used above come from this preprint.
* D. Ganz, [Multilinear characteristic sets of matroids](https://hexagonmath.org/2612.03102v1), especially Sections 4–5 on separating the inputs of ordered products.
* G. P. Bollen, J. Draisma and R. Pendavingh, [Algebraic matroids and Frobenius flocks](https://arxiv.org/abs/1701.06384), on the passage from algebraic representations to flocks.

This is an informal proof using the cited results. It makes no claim that all computably enumerable prime sets are flock spectra or that the displayed width statements hold at every small width over every small field.

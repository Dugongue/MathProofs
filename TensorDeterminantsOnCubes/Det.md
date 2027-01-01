# Determinant extraction from two alternating pencils and a quotient

Let $k=\mathbb F_q$ be explicitly presented, with no bound on its characteristic $p$. We give a deterministic polynomial-time **many-one** reduction to ordinary three-tensor isomorphism over $k$. The input can be an alternating trilinear form in three copies of one space, or such a form scrambled by three independent changes of basis. Independent determinant prescriptions include special-linear comparison. For alternating forms in simultaneous bases the reduction also handles a single substitution with prescribed determinant.

**Theorem.** The reduction works on the domain in Sections 1–3 below, tested by deterministic polynomial-time linear and finite algebra operations. On this domain we expose the determinant of every simultaneous similitude as a multiplier on one line. Neither a polynomial factorization oracle nor a tensor isomorphism decision oracle is needed to construct the output. The quotient dimension, the degrees of the residue fields of the algebra in Section 2, and the number of copies with equal dimensions may all grow.

**Corollary.** The reverse reduction in [Encoding two comparisons in one alternating form pair, Theorem 2](../OrdinaryAndSpecialLinearTensorComparison/Scalar.md) holds with **unbounded cycle length**. In particular it is polynomial in the actual dense input length, over varying fields of characteristic two, with no labels, roots of unity, lengths or bases supplied. The two inputs may have six independent changes of basis. This removes the bounded codimension used for symbolic Pfaffian interpolation there. It does not change the size cost in the forward construction of that family.

We address a restriction of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). All domains and statements below refer to formal trilinear forms, including in characteristics two and three.

## 1. Intrinsic spaces

Use a concise alternating trilinear form $F$ on a space $V$ of dimension $N$. Require the only $P$ satisfying $F(Px,y,z)=F(x,Py,z)$ to be scalars. These are linear tests. We work with a simultaneous similitude

$$
 F'(hx,hy,hz)=\lambda F(x,y,z),\qquad \lambda\ne0.
$$

Use a subspace $W$ computed on each input and carried to its counterpart under all these similitudes. For a specific intrinsic rule when $p\nmid N$ take

$$
 W=\sum_{P,\beta}\operatorname{im}(P-N^{-1}\operatorname{tr}(P)I),\qquad
 F(Px,y,z)+F(x,Py,z)+F(x,y,Pz)=\beta F(x,y,z).
$$

Indeed the solutions correspond by conjugation. This rule, used in the corollary, defines a domain without any further information. The same proof applies to any other given polynomial-time intrinsic rule.

Define
$$
 E=V/W,\quad R=\operatorname{rad}(F|_{W^3}),\quad
 J=\{x\in R:F(x,R,V)=0\},\quad D=R/J,\quad U=W/R .
$$
For $e\in E$ define
$$
 a(e)(d_1,d_2)=F(e,d_1,d_2),\qquad
 b(e)(j,u)=F(e,j,u).
$$
Here and below use arbitrary lifts when evaluating these two expressions. They are well defined by the definitions of $R,J$. Require $E\ne0$, $a:E\to\operatorname{Alt}(D)$ injective, and $b$ to have trivial joint kernels in $J$ and $U$. The alternating pencil $a$ has trivial common radical by definition. All these spaces and pairings are preserved by every $h$, with the pairings scaled by $\lambda$.

## 2. Large collections of equal types

Solve the linear equations for a tuple $(c_E,c_D,c_J,c_U)$ of endomorphisms such that
$$
\begin{aligned}
 a(c_E e)(x,y)&=a(e)(c_Dx,y)=a(e)(x,c_Dy),\\
 b(c_E e)(j,u)&=b(e)(c_J j,u)=b(e)(j,c_Uu).
\end{aligned}
$$
Use the resulting space $C$ with componentwise composition. Require it to be a commutative unital algebra, to be reduced and to have $\dim_k C=\dim_k E$. All tests are polynomial, with reducedness equivalent to injectivity of the $k$-linear $q$-th power map. The algebra is a product of finite separable fields. The projection to $E$ is faithful by the kernel conditions. Thus $E$ is a free rank-one module over $C$, since every field factor occurs and the dimensions agree. Every similitude induces an algebra isomorphism on $C$.

Over an algebraic closure use the primitive idempotents to split $E,D,J,U$. Write a subscript $i$ for the pieces. The equations imply that $a,b$ vanish between unlike components, and $E_i$ is a line. Consequently any nonzero element in it gives a nonsingular alternating pairing on $D_i$ and a perfect pairing of $J_i$ and $U_i$. Write the type as $(2d_i,n_i)=(\dim D_i,\dim J_i)$ with $d_i>0$. Call a type **single** if there is just one geometric index of that type, and **moving** otherwise. Use a subscript $t$ to denote the entire rational summand of a given type $t$.

There is no need to compute a splitting field. For $p\le N$ solve $x^p=x$ in $C$ by prime-field linear algebra. The solutions are arbitrary prime-field constants on the individual field factors. A basis separates these factors, so split by the eigenspaces of the basis elements over the $p$ constants. On each resulting field factor the dimensions of the corresponding $D,J$ parts divided by the field degree give its type. For $p>N$ use the nondegenerate regular trace pairing of $C$. Solve for $\delta_D,\delta_J$ via
$$
 \operatorname{Tr}_C(\delta_D c)=\operatorname{tr}(c_D),\qquad
 \operatorname{Tr}_C(\delta_J c)=\operatorname{tr}(c_J).
$$
Over the algebraic closure these functions have values $2d_i,n_i$. They distinguish exactly the required types. Take simultaneous eigenspaces using integers from zero to $N$. This computes all type summands, including the corresponding idempotents. These two procedures use polynomial bit time.

## 3. Calibrating the type summands

Choose a linear section $\psi:E\to V$ satisfying
$$
 F(\psi(x),\psi(y),R)=0\quad\text{for all }x,y\in E.
$$
Require that one exists. This is an affine linear system in the adjustments to an arbitrary starting section, because $F(W,W,R)=0$. Put $H(x,y,z)=F(\psi(x),\psi(y),\psi(z))$. A single type with $n_i=0$ will be called a null label. Require the values of $H$ with at least one argument on a null label to be independent of the section just chosen. This can be tested as a formal polynomial identity in the affine solution parameters. The degree is at most three, so the coefficients cost polynomial time. In particular, these values transform by the similitude multiplier.

Choose a basis vector $f$ in each null label line. On each single type $t$ choose a nonzero $s_t\in E_t$, using the selected $f$ for a null label. For each moving type $t$ require a pair of distinct null labels $f,g$ for which
$$
 \ell_t(x)=H(x,f,g),\qquad x\in E_t
$$
makes the map $x\mapsto(c\mapsto\ell_t(c x))$ from $E_t$ to $C_t^*$ invertible. Here $C_t$ is the type factor of $C$. Equivalently $\ell_t$ is nonzero on every geometric line in this summand, as seen by splitting $C_t$. Use the first qualifying pair in type order. Its suitability is independent of the chosen bases. Define $s_t$ by
$$
 \ell_t(c s_t)=\operatorname{Tr}_{C_t}(c)\qquad(c\in C_t).
$$
This is the sum of the normalized geometric axes, obtained without finding any of them. Each geometric component of $s_t$ is nonzero.

In odd characteristic only, let $E_m$ be the sum of the moving types of dimension $\dim E_t>\lceil\log_2 N\rceil$. If it is nonzero, require a null label $f$ such that the alternating form $H(-,-,f)$ is nonsingular on $E_m$. Again choose the first in type order. This last condition may instead be applied separately on any prescribed partition of the moving types into groups preserved by all comparisons. Characteristic two requires no such condition.

These are all the domain tests. When two inputs pass but types disagree, there is no comparison. For equal types write $B:E\to E'$ for the quotient map induced by $h$. On a single type define $c_t$ by $B s_t=c_t s'_t$, writing $c_f$ when $s_t=f$. For moving types we have
$$
 B s_t=c_t s'_t,\qquad c_t=\lambda/(c_f c_g),
$$
using that type's selected pair. Indeed $\ell'_t(B x)=\lambda\ell_t(x)/(c_f c_g)$ and regular trace is preserved by the induced algebra isomorphism. The defining system for $s'_t$ proves the formula. Write $\mu_t=\lambda/c_t$.

## 4. Reading the determinant

Use arbitrary rational bases of the type summands, with the specified single vectors on $E$, and order the types compatibly. The following calculations give determinants between the chosen bases. By pairing congruence the determinants on $J_t,U_t$ multiply to
$$
 \mu_t^{\dim J_t}\frac{\det b(s_t)|_{J_t,U_t}}{\det b'(s'_t)|_{J'_t,U'_t}}.
$$
The notation means the determinant of the restricted pairing matrix. The determinant on $D_t$ equals
$$
 \mu_t^{\dim D_t/2}\frac{\operatorname{Pf}(a(s_t)|_{D_t})}
 {\operatorname{Pf}(a'(s'_t)|_{D'_t})}.
$$
These pairings are nonsingular since every geometric component of $s_t$ is nonzero. Pfaffian congruence holds in every characteristic by its integral polynomial identity.

On $E$ each single line gives $c_t$. In odd characteristic read the determinant on every moving type of dimension at most $\lceil\log_2 N\rceil$ directly. Include the corresponding quotient subspace and its exterior powers with the successive exterior multiplications in the comparison. These force the induced maps since pure wedges span. The sum of the exterior ranks for such a type is at most $2N$, and the top line gives its determinant. For nonzero $E_m$ use the Pfaffian ratio of $H(-,-,f)$ on $E_m$ in exactly the last formula, replacing $\mu_t$ by $\lambda/c_f$ and $D_t$ by $E_m$. For characteristic two equip $E_t$ of each moving type with the trace pairing
$$
 Q_t(a s_t,b s_t)=\operatorname{Tr}_{C_t}(ab).
$$
The vector $s_t$ generates $E_t$ as a module, so $Q_t$ is well defined and nonsingular. Since $B$ intertwines the algebra actions and carries $s_t$ to $c_t s'_t$, the determinant on this summand is
$$
 c_t^{\dim E_t}\left(\frac{\det Q_t}{\det Q'_t}\right)^{1/2}.
$$
The square root is unique and computed by inverse Frobenius. This accounts even for a nonsplit permutation of the axes.

Multiply the factors along the flag $J\subseteq R\subseteq W\subseteq V$, and multiply by the determinant of the target adapted frame divided by that of the source. The result is $\det h$ in the original bases, as a monomial in $\lambda$ and the single-line and exterior multipliers with known coefficient. All Pfaffians used here are ordinary numerical alternating-matrix Pfaffians, computed by successive symplectic elimination. No formal Pfaffian in a growing number of variables is expanded.

## 5. One ordinary comparison

Use a named system with $F$ taking values on a line with multiplier $\lambda$. Include $W$, the quotient $E$ and the single lines with their chosen frames as inclusions from based copies of $k$. Mark no nonzero vector on a line whose multiplier is free. Every similitude already preserves the indicated data and extends uniquely on these spaces. Nonzero bilinear maps between lines impose products. Binary powering, a fixed product equal to one, and constant arrows implement exponents, inversions and known scalar factors. Thus Section 4 gives one line carrying $\det h$ without guessing any value. Simultaneous comparison uses $\lambda=1$.

Any independent substitutions carrying $F'$ to $F$ have the form $h,\alpha h,\beta h$. Indeed swapping the first two slots and using alternation makes their relative map movable between these slots of $F'$ and thus scalar. The same applies to the third. Impose $\lambda\alpha\beta=1$ using free lines for $\alpha,\beta$. The determinants are $\det h,\alpha^N\det h,\beta^N\det h$. Arbitrary monomial equations on these determinants with signed binary exponents can therefore be imposed.

For independent scrambles write the input as $T(x,y,z)$ on three spaces of dimension $N$. Find maps $P,Q$ from the first space to the second and third respectively so that $T(x,Py,z)$ is alternating in $x,y$ and $T(x,y,Qz)$ in $x,z$. These are separate linear systems including diagonal vanishing. On the promised inputs each solution space is a line with invertible nonzero maps. Indeed in hidden alternating coordinates the identity is one solution, and by polarization any solution is movable, hence scalar. Test the dimensions and invertibility and take any nonzero choices. Then $F(x,y,z)=T(x,Py,Qz)$ is alternating and in simultaneous coordinates up to an overall scalar, which preserves the domain tests. To pass from original maps $h,g,l$ to normalized maps use
$$
 h,\quad (P')^{-1}gP,\quad (Q')^{-1}lQ.
$$
Adjust the second and third determinant prescriptions by the corresponding known ratios. This covers six independently scrambled modes.

Finally use the [named-system packing, Theorem 1(2)](../DeterminantCharacterReductions/Markers-v2.md) with zero weights, producing one ordinary three-tensor comparison over the same field. The number of spaces and maps and their total explicit dimensions are polynomial. This proves the theorem.

## 6. The alternating family with no cycle bound

We check the domain on the [alternating construction](../OrdinaryAndSpecialLinearTensorComparison/Scalar.md), using its notation. That proof gives conciseness, scalar movable operators, $N$ invertible, and recovery of $W$. Write $e_i$ for the class of the label vector $a_i$ in $E$. In those coordinates
$$
 R=\bigoplus_i(U_i^*\oplus D_i),\quad J=\bigoplus_i U_i^*,\quad
 D=\bigoplus_i D_i,\quad U=\bigoplus_i U_i .
$$
The pencil at $e_i$ selects the symplectic block on $D_i$ and the evaluation pairing on $U_i^*\times U_i$ up to sign. Each symplectic block is nonzero. Thus $C=k^{\dim E}$ acting diagonally. Indeed testing the first pencil on $D_j$ twice forces the coefficient of $e_j$ in $c_E e_i$ to vanish for $i\ne j$. The actions on the other spaces are then forced, and all diagonal choices work. The type is $(2h_i-2\dim U_i,\dim U_i)$, so the only moving types are the three cyclic lists.

The original label lifts satisfy the section equations. In any other solution write the lifts as $a_i+w_i$ with $w_i\in W$. For $j\ne i$ evaluate the equation on the two lifts indexed by $i,j$ and on $U_j^*\oplus D_j$. It kills the $U_j$ and $D_j$ parts of $w_i$. Hence $w_i\in U_i+D_i+J$. On three distinct indices with one null label, the all-shift term vanishes since that shift lies in $R$. A term with one label and two shifts also vanishes because both shifts project into the dual part of that label's block, which is isotropic. A term with two labels and a shift vanishes by construction. These are formal identities, proving the independence requirement.

The null labels include the distinguished $f_i,d$. On both the $A$ and $B$ lists use $(f_1,d)$ to calibrate the axes, and on the $C$ list use $(f_1,f_2)$. In odd characteristic the family has cycle length two, so the small moving types are handled by their exterior powers. In characteristic two the trace formula works for every length. This proves the corollary.

## 7. Removing the label conditions by ordinary decision queries

Suppose $p$ is polynomially bounded in the input length. Keep Section 1 and the definition of $C$. Require $C$ commutative unital and $E$ free of rank one over it. Drop all of Section 3. Permit any of these cases.

* $C$ is reduced.
* $C$ is Frobenius and $p=2$.
* $C$ is Frobenius and satisfies the geometric small-corner bound of [the Frobenius calculation, Section 2](../OrdinaryAndSpecialLinearTensorComparison/Determinant.md).

Independent prescribed determinants or simultaneous prescribed determinant then reduce deterministically in polynomial time to ordinary TI **decisions**. In particular for reduced $C$ neither fixed labels nor information from triples of labels is needed in either characteristic.

Compute the radical $I$ of $C$ and the field factors $K_i$ of $C/I$ by the finite algebra procedure of [Section 1 there](../OrdinaryAndSpecialLinearTensorComparison/Determinant.md). To find a generator $s$ of $E$, check $\dim E=\dim C$ and that $E/IE$ has dimension one on each residue field. Any lift of a generator of this quotient generates $E$, since the remaining quotient equals its own product by the nilpotent ideal $I$. Thus $c\mapsto cs$ gives coordinates. The forms $a(s),b(s)$ are nonsingular. For instance a vector killed in the first argument of $a(s)$ would be killed in that argument of every $a(cs)$ by moving $c$ to the second argument.

For $M=E,D,J$ let $m_{Mi}$ sum over $j$ the dimensions over $K_i$ of the $i$-components of $I^j M/I^{j+1}M$. For $z\in C$ with residues $z_i$ the determinant of multiplication on $M$ is
$$
 \prod_i \operatorname{Norm}_{K_i/k}(z_i)^{m_{Mi}} .
$$
This is a polynomial identity by passage to the layers. Each $m_{Di}$ is even. Indeed over the algebraic closure the local blocks indexed by embeddings of $K_i$ have that dimension and are mutually orthogonal for $a(s)$ by balance. Hence
$$
 \operatorname{Pf}(a(zs))=\operatorname{Pf}(a(s))
 \prod_i\operatorname{Norm}_{K_i/k}(z_i)^{m_{Di}/2}.
$$
The squares agree by the determinant identity, and the sign is fixed by evaluating at one. This works over small fields because the equality of squares holds in the polynomial ring on the coordinates of $z$. Similarly $\det b(zs)$ gains the norm powers $m_{Ji}$.

A similitude induces $\varphi:C\to C'$ with $B(cs)=\varphi(c)z s'$ for one target unit $z$. Include the algebra, its action on $E$ and the quotient maps in the ordinary system. These determine $\varphi$ uniquely by faithfulness. On the geometric points of the residue fields a prescribed partial matching is just a prescription of the corresponding residue field maps. One embedding image fixes the entire field map, and inconsistent pins are rejected. The field models, identifications and pins are available with the polynomial costs of [Section 2 of the Frobenius calculation](../OrdinaryAndSpecialLinearTensorComparison/Determinant.md).

For a fixed full matching, the map on $E/IE$ exposes each $z_i$ as a semilinear multiplier in the target residue field, using frames from $s,s'$. Multiplying and powering field lines and restricting to $k$ gives all the norms, as in that section. For reduced $C$ the map $\varphi$ itself is specified and hence so is its determinant. In the Frobenius cases use the fixed-correspondence determinant line of that section for $\varphi$. This applies to the **actual** algebra map already tied to the comparison, since the algebra is commutative and no inner adjustment is needed. In characteristic two the squared determinant line suffices, by inverse Frobenius.

Now the determinant of $B$ in the generator coordinates equals $\det\varphi$ times the target norm product for $E'$. The determinant on $D$ comes from the Pfaffian ratio of $a(s)$ to $a'(z s')$ times $\lambda^{\dim D/2}$. The product on $J,U$ comes from the determinant ratio of $b(s)$ to $b'(z s')$ times $\lambda^{\dim J}$. All are exposed by the preceding formulas. Adapted basis corrections and Section 5 therefore give the three determinant lines for every fixed matching.

Finally apply [the three-character permutation test, Sections 3 and 5](../OrdinaryAndSpecialLinearTensorComparison/Determinant.md) to the ordinary comparisons before determinant prescriptions, using the geometric points of the residue fields. Feasibility of partial matchings gives one feasible matching and projected generators by successive stabilizers. The determinant image modulo the pointwise kernel is a subquotient of three cyclic groups and has exponent dividing the least common multiple of the integers through the number of points. The cited test uses products of at most three generator lifts per primary part and checks kernel membership by independent copies of the fixed-matching diagrams. Thus it handles all couplings imposed by the original tensor, without requiring that any separate algebra automorphism extend to it.

The result concerns alternating forms with recoverable structure, including a family encoding arbitrary ordinary comparisons inside a single ordinary orbit. It leaves the unrestricted polynomial-time reduction open.

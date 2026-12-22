# Cubic secant sections with arbitrary scheme structure

Work over the complex numbers with reduced secant cones. We give affine-linear sections of cubic Veronese secants realizing every finite-type affine scheme, including arbitrary finite sequences of its infinitesimal neighborhoods. The forms are concise. Their ordinary and symmetric border ranks agree everywhere. From degree four the ordinary Segre sections have the same scheme structure, and minimal spanning schemes are rigid even in independent slots.

The matrix size and threshold may vary with the equations. The results concern **sections** and do not establish hardness of recognizing the border rank of a single fixed-degree form.

## 1. A rank formula for cubics

**Theorem 1.** For every symmetric matrix $Q$ of size $m$ there is a concise cubic $G(Q)$ in $3n$ letters, $n=m+2$, depending injectively and affine-linearly on $Q$, with ordinary and symmetric border rank both equal to

$$
3n+2+\operatorname{rank}Q.
$$

For every $j\ge1$, the pullback of the ideal of the symmetric secant of threshold $3n+2+j-1$ contains $I_j(Q)$, the ideal of size-$j$ minors. The rank and ideal statements also hold in every degree $d>3$, with the same number of letters.

**Proof.** Use a space $U$ of linear forms with letters $z,c,x_1,\ldots,x_m$. In the symmetric tensor $T$ of degree $d$ specify the only possibly nonzero entries by their slot labels, in all permutations,

$$
T_{z^{d-1}c}=1,\qquad T_{z^{d-2}x_i x_j}=Q_{ij}.
$$

These are tensor entries, before collecting monomials. Take a basis $e_j$ of $U$ consisting of $z,z+c$ and all $z+x_i$. For each basis element add two fresh letters $y_j,w_j$. Let $P$ consist of the $3n$ forms
$$
 y_j,\quad w_j,\quad e_j+y_j+w_j.
$$
They form a basis of the full space $V$. Put
$$
 G=T+\sum_{p\in P}\alpha_p p^{\otimes d}
$$
for arbitrary fixed nonzero weights. Terms containing both $y_j,w_j$ recover the third weight of each group, and then pure powers recover the others, so even with varying weights the family is injective. The tensors $p^{\otimes(d-1)}$ are independent modulo the pure $U$ space by the same inspection. Thus the first derivative map is injective.

For the upper bound take the algebra $A$ with unit, vector space $E=\mathbb C^m/\ker Q$ and socle line $\mathbb C s$. Products of vectors are given by the induced pairing times $s$, and $s$ kills the radical. Reading the coefficient of $s$ in
$$
 (z1_A+cs+\sum_i x_i\bar e_i)^d
$$
gives the form of $T$, with $\bar e_i$ the standard coordinate classes of $E$. This algebra smooths. In an orthonormal basis $u_1,\dots,u_a$ of $E$ deform $u_a^2=s$ to $u_a^2=s+t u_a$, keeping all other products fixed. Associativity follows on basis triples. For $t\ne0$, $u_a^2/t^2$ is an idempotent generating a one-dimensional summand, and the complementary factor has the same description with one fewer vector (use its own unit). The base case is the dual numbers. Induction and closedness of the closure of split multiplication tables give smoothability. Keeping the unit fixed in these deformations by choosing bases starting with it, or solving for it locally by its multiplication equations, the functional expression is a limit of sums of $\dim A$ powers. This proves the upper bound after adding the $3n$ points.

For the lower bound first contract any $d-3$ slots with the covector taking value one on $z,y_j,w_j$ and zero on $c,x_i$. This recovers the cubic construction with new nonzero weights. For the cubic project its first slot by $\pi$ to a three-space with ordered basis $a,b,f$, killing $c,x_i$ and sending $z,y_j,w_j$ to $a,b,f$ respectively. Identify the three-space with the alternating three-by-three matrices via the volume form, writing $[u]$ for the matrix of contraction by $u$. Its image for $u\ne0$ is the plane annihilating $u$. Apply the linear map

$$
 u\otimes v\otimes w\longmapsto [\pi u]\otimes(vw^t).
$$

This Koszul flattening has rank at most two on ordinary pure tensors, and is alternating on symmetric tensors. The core contributes $[a]\otimes M$, where $M$ on $U$ is
$$
\begin{pmatrix}0&1\\1&0\end{pmatrix}\oplus Q
$$
with zero padding. Each added power contributes a weighted $[\pi p]\otimes(pp^t)$.

The spaces $\operatorname{im}[\pi p]\otimes p$ are independent even modulo the entire three-space of covectors tensored with $U$. Indeed, in a combination landing there, the two extra coordinates in group $j$ force the three coefficient covectors to be equal up to sign. Such a covector annihilates $b,f,a+b+f$ and hence vanishes. This applies to both sides of the alternating matrix. Choosing bases of the indicated planes and of $\operatorname{im}[a]\otimes U$, then extending to a basis, gives a constant congruence splitting off $3n$ invertible alternating blocks of size two, the block
$$
 \begin{pmatrix}0&M\\-M^t&0\end{pmatrix},
$$
and zeros. In particular the rank is twice the proposed number, proving both rank assertions.

On the symmetric secant of threshold $s$ every Pfaffian of size $2(s+1)$ vanishes. In the congruent matrix include all the constant pairs and the two sides of any size-$j$ minor of $Q$. The Pfaffian is that minor times a nonzero constant. This proves the containment. The Pfaffian argument here concerns the symmetric secant only. $\square$

For background on exterior flattenings see Landsberg and Ottaviani, [Equations for secant varieties of Veronese and other varieties](https://arxiv.org/abs/1111.4567).

## 2. Simultaneous equations on affine sections

**Theorem 2.** Let $J_1,\ldots,J_h$ be ideals of $\mathbb C[t_1,\ldots,t_q]$ and $k_i$ positive even integers. For every fixed $d\ge3$ there is an affine-linear embedding by concise forms and a threshold $R$ such that for every $l\ge1$ the pullback of the degree-$d$ Veronese secant ideal at rank $R+l-1$ equals

$$
 K_l=\sum_{\substack{0\le b_i\le k_i\\\sum b_i=l}}\prod_i J_i^{b_i}.
$$

At every point both border ranks equal $R+\sum_{i:t\notin V(J_i)} k_i$. For $d\ge4$ the pullbacks of the ordinary Segre secant ideal and of the size-$(R+l)$ minors of every flattening with at least two slots on each side are also $K_l$. In every degree in this statement the forms can be chosen smooth at any prescribed finite collection of parameters.

**Proof.** Make a block diagonal matrix of rows, each row a generating list of one ideal, using $k_i/2$ rows for $J_i$. For a zero ideal use a zero entry. There is an injective affine-linear pencil $L(t)$ equivalent over the polynomial ring to this matrix plus $c_0$ unit pivots. Indeed replace a product term $uv$ in an entry by a Schur complement with a unit pivot and new entries $u,-v$, iterating on monomial terms. Add triangular two-by-two unit blocks with upper entry $t_j$ to ensure injectivity. See also [the linearization in Theorem 2](../QuadraticFibresAndSecantSections/Geometry.md). Use Theorem 1 with

$$
 Q=\begin{pmatrix}0&L\\L^t&0\end{pmatrix},\qquad R=3n+2+2c_0 .
$$

The rank assertion is immediate. After clearing the pivots the size-$(2c_0+l)$ minors of $Q$ generate $K_l$, since each remaining row block and its transpose supply one independent choice of entry, and larger products belong to the same ideal. This proves one inclusion.

Here is a direct proof of the other inclusion avoiding a generic determinantal product formula. **Before linearization**, give every row its own independent variables, including independent variables in place of zeros. To handle the linearization precisely, first pull an arbitrary symmetric secant equation back to the space of all matrices $L$ of the final size. At any matrix of rank $a$, the pullback vanishes to order at least

$$
 l+2c_0-2a
$$

when positive. Indeed all derivatives of the ambient equation of order at most $l+2c_0-2a-1$ vanish there on the corresponding form. Adding that many arbitrary weighted powers keeps the form on the secant, and powers span. Affine linearity transfers the vanishing to the matrix.

Now insert the independent rows with $c_0$ unit pivots, multiplied on the left and right by the invertible polynomial matrices undoing the equivalence of $L(t)$. Keep $t$ as auxiliary parameters. For any set $S$ of rows, setting all other rows to zero gives rank at most $c_0+|S|$. Consequently every monomial in the independent rows with nonzero polynomial coefficient in $t$ has row degrees $a_j$ satisfying
$$
 \sum_{j\notin S}a_j\ge l-2|S|.
$$
Indeed the coefficients of every lower transverse degree vanish for all remaining variables and all $t$. Choosing $S$ to consist of the rows of degree at least two gives $\sum_j\min(a_j,2)\ge l$. Thus one can select $l$ entries from that monomial using each row at most twice. On substitution this puts it in $K_l$.

For $d\ge4$ group the slots into parts of sizes $b,d-b\ge2$. On the core, the map from products of $b$ dual letters to formal coordinates $1,\bar e_i,s$ before quotient by the radical has a constant right inverse using $z^b,z^{b-1}x_i,z^{b-1}c$ as dual slot labels. The multiplication rule on these formal coordinates uses $Q$ and still defines an associative algebra before removing its radical pairing kernel. The complementary side has the same property. Pairing via socle coefficient gives $M$. Thus on the core the flattening is equivalent over the parameter ring to $M$ padded by zeros. The added powers are independent modulo pure core tensors on each side, so constant basis changes split off all $3n$ weighted pivots. This proves the minor formula. Ordinary secant equations lie between these minors and the symmetric pullback, giving equality.

Finally the added powers constitute a diagonal form in a basis, smooth for nonzero weights. The pencil with this form as limiting member gives a nonempty open set of good weights for any one parameter, hence also for finitely many. $\square$

## 3. Quadrics recover the entire spanning incidence

**Theorem 3.** For $d\ge4$ every form of Theorem 1 has a unique shortest finite spanning scheme in the Veronese and even in the independent-slot Segre model. The latter is diagonal. Its length is the common border rank and it is nonreduced. Both actual ranks are therefore strictly larger. In Theorem 2 the functor of embedded finite locally free spanning schemes of length $R$ is represented, in either model, by $V(K_1)$ itself over parameter space.

**Proof.** The functional in Theorem 1 puts the core in the span of $\operatorname{Spec} A$ embedded at $[z]$ by the vector $z1_A+cs+\sum x_i\bar e_i$. Its coordinates generate $A$. Adjoin the $3n$ distinct points $[p]$ to form $S$. A spanning scheme here means a scheme through whose restriction of sections the form factors as a functional, locally on the test base. Any such finite scheme bounds the flattening rank by its length, because the pairing on the two groups of slots factors through multiplication of restricted sections. Equality implies both restriction maps are surjective and the pairing perfect, so the two-slot kernel consists exactly of the equations of that bidegree vanishing on the scheme. In independent slots this holds for every pair. All antisymmetries vanish, forcing the small diagonal scheme-theoretically.

We verify directly that quadrics cut out $S$. On $\mathbb P(U)$ the local component is defined using coordinates $Z,C,X_i$ dual to $z,c,x_i$ by
$$
 C^2=CX_i=0,\qquad X_i X_j=Q_{ij} ZC,\qquad
 Z\sum_i v_i X_i=0\quad(v\in\ker Q).
$$
Indeed no point remains at $Z=0$ and in the unit chart these present exactly $A$.

Now use coordinates $E_j$ relative to the basis $e_j$ and $Y_j,W_j$ for the extra letters. Products between extra coordinates of different groups vanish on $S$, as do
$$
 E_iY_j,\ E_iW_j\ (i\ne j),\qquad
 E_jY_j-Y_jW_j,\quad E_jW_j-Y_jW_j.
$$
On $Y_j=1$ these force all other groups to vanish, $E_j=W_j$ and $W_j^2=W_j$, giving two reduced points. The chart $W_j=1$ is symmetric. At a point of $\mathbb P(U)$ with $E_j$ a unit, the equations kill all transverse variables locally, since $E_j-W_j$ is also a unit there. Each core quadric $q$ above extends to a vanishing quadric on $S$ by subtracting $\sum_j q(e_j)Y_jW_j$. This proves the assertion. Thus every shortest spanning scheme is contained in $S$ and has its length, giving equality.

For the functor assertion, size-$(R+1)$ minors vanish on any such family by the same factorization, forcing the base map through $V(K_1)$. There the matrix equivalence splits $Q$ with constant rank $2c_0$ even over nonreduced bases. Hence its quotient by the kernel is locally free and commutes with base change. The construction gives a finite flat spanning family $S$ over the entire closed subscheme. The same quadric proof works relatively with local generators of the kernel. In detail, the unit chart presents the direct sum of the unit, the vector quotient and the free socle line, with multiplication specified above. The transverse chart arguments use only units and idempotents. On every test base the flattening has a unit minor of size $R$ locally. Thus in any restriction factorization of this size the corresponding square factors are invertible, giving equality of the two-slot kernels as before. Containment in $S$ follows, and a surjection between finite locally free algebras of equal rank is an isomorphism. This proves representability. $\square$

Taking a single ideal with arbitrarily large even multiplicity gives any finite list of successive ordinary powers. For finite support the entire resulting incidence may be placed on smooth hypersurfaces by Theorem 2. The use of quadrics contrasts with the higher-order recovery in [the degree-eight construction](../UniformRealizationTheorems/Forms.md). The cubic result above makes no assertion of rigidity or equality of ordinary secant ideals.

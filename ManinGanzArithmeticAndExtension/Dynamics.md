# Arithmetic from a single group orbit

## Commuting actions, simultaneous observations and the two-dimensional classification

Let $K$ be a number field, $V=K^d$, and $H\leq\mathrm{GL}(V)$ a fixed finitely generated group. Its **one orbit relation** is
$$
R_H(x,y)\quad\Longleftrightarrow\quad (\exists g\in H)\ y=gx .
$$
We allow affine equations over $K$, constants, and this relation on tuples of affine terms. There is no multiplication of variables in the given language. Group elements, words and generator labels are absent. Different atoms may use different elements. For $k\ge1$, the relation $R_H^{[k]}$ asks that $k$ input-output pairs be realized by the same element of $H$. This is itself one binary orbit relation, for the diagonal action on $V^k$.

Positive existential (PE) means that only conjunction, disjunction and existential quantification are added to the given atoms. Completeness for computably enumerable sets is under computable many-one reductions. True arithmetic means the first-order theory of the standard integer ring. Matrix groups are fixed throughout. A decision or interpretation for a fixed group need not supply a uniform algorithm to analyze a group presentation.

### Principal results

**Theorem A.** Suppose $H$ is abelian.

1. If every element is semisimple, the first-order theory for $R_H$ is Turing equivalent to its existential fragment and to listing the nondegenerate solutions of the eigenvalue-group equations of Section 5. It is reducible to the halting problem. Every definable additive subgroup of $K^n$, with parameters allowed, is a $K$-linear subspace. The theory is decidable when the eigenvalues generate a group of multiplicative rank at most one.
2. If some element is not semisimple, first-order theory is many-one equivalent to true arithmetic. With $R_H^{[2]}$, already the PE theory is computably enumerable complete.

Semisimple means diagonalizable over an algebraic closure. In particular the same upper and lower first-order degrees hold for commuting tuples whose individual generator orbits cannot be queried. The semisimple upper bound also holds for every fixed number of simultaneous observations.

**Theorem B.** In dimension two, suppose $H$ is abelian and contains a nonsemisimple element. In suitable $K$-coordinates its elements have the form
$$
g(a,b)=\lambda_g(a+u_g b,b).
$$
Let $\Gamma=\{\lambda_g:g\in H\}$ and $\Lambda=\{u_g:g\in H\}$. Then PE feasibility for $R_H$ is computably enumerable complete except precisely when all three conditions hold.

* $K$ is $\mathbb Q$ or an imaginary quadratic field.
* $\mathbb Q\Lambda=K$, where the left side denotes the rational linear span.
* $\Gamma$ is finite.

In the exceptional cases PE feasibility is decidable. No independence between the translation and scaling parameters is required. For example, over $\mathbb Q(i)$ the group of shears by all Gaussian integers has decidable PE theory. Restricting it to shears by ordinary integers makes that theory complete for the computably enumerable sets. Enlarging the Gaussian shear group by scalar dilation by 2 also makes it complete.

**Theorem C.** Let $H$ be any finitely generated subgroup of $\mathrm{GL}_d(K)$ containing a nonsemisimple element. No commutativity is needed. The PE theory for $R_H^{[2]}$ is computably enumerable complete, and its full theory is many-one equivalent to true arithmetic. Two simultaneous observations are optimal in general by Theorem B. Consequently among virtually solvable groups the first-order boundary for this single diagonal action is exactly semisimplicity of every element. When all elements are semisimple the theory is reducible to the halting problem.

These statements are unconditional. In the semisimple cases of Theorems A and C, decidability in all ranks follows **conditionally** from the effective Subspace assertion stated in Section 6. The proofs make no claim about PE completeness for every unsynchronized action in dimensions above two, or about all groups with semisimple elements outside the virtually solvable case.

## 1. An integer definition with witnesses inside a thin set

We need a feature of integer definitions that ordinary reductions between rings need not supply.

**Lemma 1.** Let $F$ be a number field, $S$ a finite set of finite primes, and $A=\mathcal O_{F,S}$. There is a finite system $P(X,Y)=0$ with rational integer coefficients such that

* every solution in $A$ has $X\in\mathbb Z$,
* each $X\in\mathbb Z$ has a solution with every entry of $Y$ in $\mathbb Z$.

Consequently if $\mathbb Z\subseteq T\subseteq A$, with no closure property required of $T$, it suffices to have PE tests for $x\in T$ and $x\in T,\ z=xy$ with $y\in F$, together with affine equations on $F$. They give a PE interpretation of integer arithmetic on the actual integers.

**Proof.** We use [Koymans–Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768#page=2), giving a Diophantine definition of $\mathbb Z$ over $\mathcal O_F$, and the classical Diophantine definition of integrality at a specified finite prime over $F$, as in [Shlapentokh, Chapter 4, §4.2](https://core.ecu.edu/shlapentokha/book/1-2.pdf#page=63). Use a system over $\mathcal O_F$ from the first result. For its input and every original witness add the field tests for integrality at every prime of $S$. Interpret all variables in $A$. If the tests hold, the original variables now belong to $\mathcal O_F$, since integrality at every other finite prime is automatic. We still have to supply witnesses for the field tests.

Choose distinct primes $p,q\equiv1\bmod8$ with $q\equiv1\bmod p$ such that none of $p,q,pq$ is a square in $F$. This is possible by Dirichlet’s theorem and finiteness of the quadratic subfields. Then
$$
C(t)=(t^2-p)(t^2-q)(t^2-pq)
$$
has no root in $F$ but has a root modulo every positive integer. At odd primes away from $pq$ at least one of $p,q,pq$ is a nonzero square modulo the prime. At $p,q$ use the other prime and quadratic reciprocity. At 2 use $p\equiv1\bmod8$. Lift roots and use the Chinese remainder theorem.

In the field tests replace all extra witnesses by $W_j/C(t)$ and clear denominators, also clearing the fixed field coefficients. Each genuine field witness tuple has a positive rational integer denominator taking it into $\mathcal O_F$. Choose an integer $t$ making $C(t)$ a multiple of that denominator. The new witnesses are integral. Conversely the cleared tests imply the original field tests since $C(t)\ne0$. Thus every true integer input has witnesses in $\mathcal O_F$ for the combined system.

Finally expand **all existential variables**, but not the input $X$, in one integral basis of $\mathcal O_F$. Require each formal coordinate polynomial to vanish. These polynomials have integer coefficients. Integral witnesses give rational integer coordinates at integer inputs. Conversely a solution of the coordinate system in $A$ recombines into a solution of the preceding system in $A$. This direction uses no linear independence over $A$.

To implement the system on $T$, give every polynomial circuit gate a variable and require all these variables and the original variables to belong to $T$. Completeness uses the integer witnesses and integer intermediate results. Soundness takes place in $A$. This proves the consequence without supposing that $T$ is a ring. $\square$

## 2. Extracting a shear from the entire group

**Lemma 2.** If $H$ is abelian and some element is not semisimple, there is a number field $F$ containing $K$ and a subquotient of $V$ which in fixed $K$-coordinates is $F^2$, with action
$$
g(a,b)=\lambda_g(a+u_g b,b).
\tag{1}
$$
Here $\lambda:H\to F^\times$ and $u:H\to(F,+)$ are homomorphisms, and $u$ is nonzero. The orbit relation on this subquotient, also on any fixed number of simultaneous copies, is PE definable from the corresponding orbit relation on $V$.

**Proof.** The commutative finite-dimensional algebra $K[H]\subseteq\operatorname{End}_K(V)$ is a product of local Artin algebras. At least one local factor has nonzero radical acting nontrivially, since a product of fields would act semisimply. Restrict to its idempotent summand $W$ and write $\mathfrak m$ for its maximal ideal, $F$ for the residue field. Lift $F$ into the algebra by lifting a primitive element with separable minimal polynomial. Newton iteration is valid since the derivative is a unit and the error squares in a nilpotent ideal.

In $W/\mathfrak m^2 W$ the radical acts with square zero and nontrivially, as $\mathfrak m W=\mathfrak m^2 W$ would force $\mathfrak m W=0$ by nilpotence. Choose a vector $v$ with $\mathfrak m v\ne0$. The space $Fv+\mathfrak m v$ is stable, and $\mathfrak m v$ is killed by $\mathfrak m$. Quotient the latter space by an $F$-hyperplane, retaining $v$ and one radical direction. On this two-dimensional subquotient the matrices have the form (1), with nonzero off-diagonal entry for some $g$, since $H$ spans the algebra. The homomorphism laws follow by multiplication.

For any invariant subquotient choose a fixed linear section into its numerator subspace. Apply the given orbit relation to the lifted inputs and unknown outputs in that subspace, imposing the quotient projections of the outputs by linear equations. This is exact, with the same group element on simultaneous copies. Every use of elements of $F$ here and below is via a $K$-basis. Multiplication by a fixed element of $F$ is $K$-linear. $\square$

Put $\Lambda=u(H)$ and $\Gamma=\lambda(H)$. The group $\Lambda$ is finitely generated and nonzero. The single orbit gives the following PE tests, with $x,z\in F$:
$$
z\in\Lambda x\ \Longleftrightarrow\
\exists w\ R_H((-z,x),(0,w)),\qquad
z\in\Gamma x\ \Longleftrightarrow\ R_H((x,0),(z,0)).
\tag{2}
$$
Here and in the rest of this section the subquotient interpretation is understood. Each equivalence holds at zero. Neither test couples the two projections of $H$.

Let $W_0=\mathbb Q\Lambda$ and define
$$
F_0=\{c\in F:cW_0\subseteq W_0\},\qquad
O=\{c\in F:c\Lambda\subseteq\Lambda\}.
$$
The first is a subfield, by finite dimensionality and injectivity of multiplication by a nonzero scalar. The second is an order in $F_0$. Indeed its elements act by integral matrices on the lattice $\Lambda$ and are algebraic integers. Every element of $F_0$ has a positive integer multiple preserving $\Lambda$, so $O$ has full rank in $\mathcal O_{F_0}$. For fixed generators $a_j$ of $\Lambda$ we can test
$$
z\in O x \quad\Longleftrightarrow\quad
\bigwedge_j a_j z\in\Lambda x .
$$
This includes $x=0$ since some $a_j$ is nonzero. By a finite disjunction over coset representatives of $O$ in $\mathcal O_{F_0}$ we can equally test $z\in\mathcal O_{F_0}x$, by subtracting a fixed multiple of $x$. Taking $x=1$ defines the domain.

**Two simultaneous copies.** On (1) the observations from $(-t,1)$ and $(-z,x)$ with first output coordinates zero say exactly $t\in\Lambda$ and $z=tx$. Fix $0\ne a\in\Lambda$ and replace $t,z$ by $at,az$ to implement multiplication on a scalar set containing $O$. Alternatively, to multiply $t\in\mathcal O_{F_0}$ by arbitrary $x$, fix a nonzero integer $m$ with $m\mathcal O_{F_0}\subseteq O$ and use $mat,maz$. This realizes the ring of integers. Lemma 1 gives PE integer arithmetic.

## 3. When one copy suffices

The following cases use (2) alone.

**A proper multiplier field.** Suppose $F_0\ne F$. Choose $\theta\in F\setminus F_0$. For $n,x,z\in\mathcal O_{F_0}$ the test
$$
n+\theta z\ \in\ \mathcal O_{F_0}(1+\theta x)
$$
is equivalent to $z=nx$, by independence of $1,\theta$ over $F_0$. Hence PE integer arithmetic follows by Lemma 1.

**A full lattice.** Now $F_0=F$, equivalently $W_0=F$. Let $S$ be the finite set of primes where some element of $\Gamma$ has nonzero valuation. With $A=\mathcal O_{F,S}$, we have the exact identity
$$
z\in Ax\quad\Longleftrightarrow\quad
\exists w_1,w_2,y_1,y_2\
\bigwedge_{i=1,2}(w_i\in\mathcal O_F x\ \wedge\ y_i\in\Gamma w_i)
\ \wedge\ z=y_1+y_2 .
\tag{3}
$$
For the nontrivial direction choose $g\in\Gamma$ with nonzero valuation at every prime of $S$. In exponent coordinates this avoids a finite union of proper rational hyperplanes. For $S$ empty take $g=1$. The fractional ideal $g^n\mathcal O_F+g^{-n}\mathcal O_F$ has valuation $-n|v(g)|$ at each finite prime. As $n$ grows these ideals exhaust $A$. This proves the identity even for arbitrary $x\in F$, with zero checked directly. Its right side allows two independent group elements and never asks for a prescribed translation and dilation simultaneously.

If $A^\times$ is infinite, [Martínez-Ranero, Theorem 1.1](https://arxiv.org/pdf/2611.05687#page=2) gives PE multiplication in $(A,0,1,+,\mid)$. Equation (3) implements that language including the domain, and Lemma 1 finishes the reduction. By the unit theorem the only remaining case is $F=\mathbb Q$ or imaginary quadratic and $S$ empty. In this case $\Gamma$ is finite. Conversely for such $F$ a finite $\Gamma$ gives $S$ empty.

**The finite-unit case still interprets arithmetic in first order.** Work on $\mathcal O_F$ with its divisibility. Define $L(a,b,t)$ by $a\mid t,\ b\mid t$, and
$$
\forall u\quad
(a\mid u\ \wedge\ b\mid u\ \wedge\ u\mid t)\ \Longrightarrow\ t\mid u.
$$
For consecutive arguments $a,a+1$ this means that $t$ is their product times a unit. Indeed the two principal ideals are comaximal and their intersection is their product. The statement includes product zero. Put $q=|\mathcal O_F^\times|$. Then $y=x^2$ iff for every integer $j$ from 0 through $2q$,
$$
L(x+j,x+j+1,\ y+(2j+1)x+j(j+1))
$$
holds. If $y-x^2\ne0$, each test requires $y-x^2=(\epsilon-1)(x+j)(x+j+1)$ for some unit $\epsilon\ne1$. Each such unit permits at most two choices of $j$, a contradiction. Polarization gives multiplication. Lemma 1 therefore gives a first-order interpretation of the integer ring in every nonsemisimple abelian case. The reverse reduction to true arithmetic holds because the group words enumerate the orbit relation effectively over a computable field presentation.

**Completing Theorem B.** In dimension two a nonsemisimple matrix must have its repeated eigenvalue in $K$. Its centralizer consists of the matrices in (1) over $K$, as is seen by commuting with the elementary nilpotent Jordan matrix. So the preceding cases apply with $F=K$ and the actual group.

Suppose all three exceptional conditions hold. For each $\lambda\in\Gamma$ the permitted $u$ lie in one coset $u_\lambda+\Lambda_0$, where $\Lambda_0=u(\ker\lambda_H)$ and $\lambda_H:H\to\Gamma$ is the scale homomorphism. This is a full lattice because the kernel has finite index. Take $m>0$ with $m\mathcal O_K\subseteq\Lambda_0$. The coset is a finite union of $c+m\mathcal O_K$. Thus a relation from $(a,b)$ to $(a',b')$ is a finite disjunction of
$$
b'=\lambda b,\qquad
a'/\lambda-a-cb\in m\mathcal O_K b.
$$
For a whole system introduce one common denominator $D\in\mathcal O_K\setminus\{0\}$ for every variable and replace constants by their multiples by $D$. Clear fixed coefficient denominators in each test, scaling both sides of a multiple test equally. The resulting conditions are affine equalities and divisibilities over $\mathcal O_K$ with coefficients there. Conversely divide by any such $D$ to recover field variables.

Even $D\ne0$ is PE in this language. Choose a rational prime $\ell>2$ sufficiently large that no unit is congruent to 2 modulo $\ell\mathcal O_K$. There are finitely many units and each nonzero difference from 2 has finite prime support. Use
$$
\exists t,w\qquad D\mid w,\qquad \ell t+2\mid w-1 .
$$
For $D=0$ the second divisor would have to be a unit. Otherwise choose $t$ by the Chinese remainder theorem to keep $\ell t+2$ outside each prime dividing $D$, then choose $w$ by comaximality. This proves the reduction to the decidable positive divisibility problems of [Lipshitz, *The Diophantine problem for addition and divisibility*, in particular §3](https://doi.org/10.1090/S0002-9947-1978-0469886-1). Over $\mathbb Z$, signed variables may be written as differences of naturals and linear expressions split into signs by addition with nonnegative slack. This settles the exceptional side. In all hard cases PE membership is computably enumerable by enumeration of variables and words, giving completeness by the Davis–Putnam–Robinson–Matiyasevich theorem.

## 4. Simultaneous observations for arbitrary matrix groups

Suppose $h\in H$ is not semisimple. There is an $h$-invariant $K$-subspace isomorphic to $F^2$ for a finite extension $F/K$, on which $h$ acts by
$$
h(a,b)=\alpha(a+b,b),\qquad 0\ne\alpha\in F.
$$
Indeed, for an irreducible polynomial $f$ occurring with exponent $e\ge2$ in a primary cyclic block, take the cyclic submodule generated by $f^{e-2}$ inside $K[X]/(f^e)$. It has annihilator $f^2$. Take $F=K(\alpha)$ for a root of $f$. The vector $(0,1)$ for the displayed operator also has annihilator $f^2$ since the upper-right entry of $f(h)$ there is $\alpha f'(\alpha)\ne0$. The dimensions give the claimed rational form.

In this fixed copy of $F^2$, and with $t,x,z\in K$, use two atoms of $R_H^{[2]}$. Their independently chosen group elements are denoted by $g$ and $g'$. The two rows share the output variables $\lambda,w\in F$.
$$
\begin{array}{ll}
g(1,0)=(\lambda,0), & g(x,0)=(w,0),\\
g'(-t,1)=(0,\lambda), & g'(-z,x)=(0,w).
\end{array}
$$
There is no assumption that either element preserves the entire subspace or is $F$-linear. Each output lies in the indicated copy by explicit constraints. The first row forces $w=x\lambda$ by $K$-linearity. In the second row the outputs are therefore in ratio $x$. Injectivity and $K$-linearity of $g'$ give $(-z,x)=x(-t,1)$, hence $z=tx$. Conversely if $z=tx$, any realization of the first column extends to the second by taking $w=x\lambda$.

Let $T$ consist of the possible $t$ in the first column. Every integer $n$ occurs by taking $g=g'=h^n$. Choose a $K$-basis adapted to the two copies of $F$, with the same basis beginning at 1 in each. All words and their inverses have entries integral outside the finite prime support $S$ of a generating set and its inverses in this basis. Thus the first output gives $\lambda$ with every $K$-coordinate in $\mathcal O_{K,S}$. Now $(g')^{-1}(0,\lambda)=(-t,1)$ gives $t\in\mathcal O_{K,S}$ without dividing by any variable scalar.

The two atoms impose exactly $t\in T$ and $z=tx$. Lemma 1 applies over $K$ with no closure assumption on $T$. This proves the hard part of Theorem C.

For the other part suppose $H$ is virtually solvable and all its elements are semisimple. Pass to a finite-index solvable subgroup and then to the preimage of the identity component of its Zariski closure. The resulting subgroup is still of finite index, and is triangularizable over an algebraic closure by Lie–Kolchin. All commutators are unipotent, hence trivial by semisimplicity. We have obtained a finitely generated abelian subgroup. Each simultaneous observation for $H$ is a finite disjunction over coset representatives of observations for this subgroup with a fixed linear transformation of the outputs. The upper bounds of Sections 5–6 apply to the diagonal representation.

## 5. The exact oracle for semisimple abelian actions

Let $L$ be a finite splitting field over $K$ for a finite set of generators. Simultaneous diagonalization gives eigencharacters $\chi_j:H\to L^\times$. Define
$$
G=\langle\chi_j(H):j\rangle\subseteq L^\times.
$$
The list problem accepts arbitrary nonzero $a_1,\ldots,a_s\in L$ and returns all tuples in $G^s$ with
$$
\sum_{i=1}^s a_i v_i=1
$$
and no nonempty vanishing subsum of the left side. The list is finite by [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604), abbreviated ESS. Use any fixed computable ordering on each finite answer.

### A finite test for a common scalar

We first recover the action of a *specified* scalar from unlabeled observations. The following lemma applies to every finite-rank group $\Delta\subset F^\times$ over any field of characteristic zero. Write $P(a,b)$ for $b\in\Delta a$. There is a finite set $C\subseteq\mathbb Z$ such that
$$
P(1,t)\ \wedge\ \bigwedge_{c\in C} P(x+c,y+ct)
\quad\Longleftrightarrow\quad t\in\Delta,\quad y=tx .
\tag{4}
$$
In fact $C$ can be an initial interval of nonnegative integers with an endpoint computable from an upper bound on the rank alone. This uses a bound for the **number** of solutions and requires no effective height estimate.

Start with $c=0,1,2,3$. In a false positive put $z=y/t\ne x$. All denominators $x+c$ are nonzero and
$$
v_c=(z+c)/(x+c)\in\Delta,\qquad
f_c=1/(v_c-1)=(x+c)/(z-x).
$$
The four $v_c$ are distinct and none equals 1. We claim that there are only finitely many such four-tuples.

Clear denominators in the two second-difference equations for the $f_c$. In each resulting Laurent polynomial partition the terms into minimal vanishing blocks. Dividing each block by one term and applying ESS to the monomial ratios gives finitely many choices for all these ratios. We may work over an algebraic closure. For any tuple under consideration the integer exponent differences in its block ratio equations must have rank four. If they did not, choose a nonzero integral vector $(n_0,n_1,n_2,n_3)$ in their kernel. Starting from that tuple $(a_c)$, the substitutions $v_c=a_c T^{n_c}$ preserve the vanishing blocks identically. Thus $1/(a_c T^{n_c}-1)$ form an arithmetic progression in the rational function field.

At most one of the four functions is constant, since two constants force the whole progression constant. At $T=0$ the nonconstant functions have limits 0 or $-1$. At least two limits agree, so the four limits agree. A constant function of the indicated form cannot have either value. All exponents therefore have the same strict sign. Replacing $T$ by its inverse if needed, take all positive and let $m$ be their minimum. The coefficient of $T^m$ at zero is $-a_c$ for $n_c=m$ and zero otherwise. The coefficient of $T^{-m}$ at infinity is $1/a_c$ for $n_c=m$ and zero otherwise. Both coefficient lists are arithmetic progressions. The first has at most one zero, so the two affine functions of $c$ given by these lists have product $-1$ at three or more indices. Their product is identically $-1$, and both functions must be constant. All $n_c=m$ and all $a_c$ coincide, contradicting distinctness.

For a rank-four pattern choose four independent rows of exponent differences with determinant $d$. The adjugate fixes the $|d|$th powers of all four coordinates once the ratios are given, allowing at most $|d|^4$ tuples. A computable bound $N$ for the number of exceptional tuples therefore follows by summing over the finitely many pairs of partitions of these two fixed polynomials. For each full-rank pattern multiply $|d|^4$ by the product over blocks of the integer upper bounds of ESS for $s$ variables of group rank at most $s\operatorname{rank}(\Delta)$, where $s$ is the block size minus one. For $s=1$ take the bound one. Singleton blocks are impossible.

Now take $C=\{0,\ldots,N+3\}$. A false positive would give $N+1$ distinct exceptional tuples by taking four consecutive shifts beginning at $0,\ldots,N$. Their first entries $1+(z-x)/(x+c)$ are distinct. This proves (4) with the stated uniformity. The equivalence also holds for $x=0$, directly from the shift zero.

### From existential queries to the lists

The commutative algebra $K[H]$ in the semisimple case is a product of finite separable fields. For a chosen character $\chi_j$, its image algebra is the field $F_j=K(\chi_j(H))$ inside $L$. A corresponding simple submodule is a copy of $F_j$, with $g$ acting by multiplication by $\chi_j(g)$. Each conjugate embedding can be used by choosing its identification with this abstract simple module. The orbit on it gives $P$ for $\Delta=\chi_j(H)$. By (4) a specified scalar in this image can act simultaneously on all entries of a tuple. Using an $F_j$-basis of $L$ gives its action on $L$ as well. All fixed operations used here are $K$-linear in field coordinates.

Act successively on $1\in L$ by each of these character images. This defines membership in $G$ by a PE formula, since each is a group and their product is $G$. Now ask existentially for $k$ distinct solutions of a list problem, using affine disequalities for nondegeneracy and distinctness. By ESS the first negative answer determines the cardinality. Enumerate until all solutions have been found. This direction uses existential formulas with disequalities.

### Eliminating arbitrary alternating field quantifiers

Represent a group element by integer exponents of the generators. Replace every orbit atom by an existential quantifier over its own exponent tuple. In fixed coordinates all equations become affine in the field variables, with coefficients finite sums
$$
\sum_i c_i\prod_j\gamma_j^{\ell_{ij}(\mathbf n)}
\tag{5}
$$
where $\gamma_j$ generate $G$, the $\ell_{ij}$ are integer affine forms, and $c_i\in L$. The coefficients take values in $K$ for every integer specialization since we expand entries of the original group matrices. This property persists under sums and products.

Consider an innermost field quantifier $\exists x$, possibly with integer quantifiers inside it. For each equality $a x+b=0$ the coefficient $a$ has form (5) and $b$ is affine in the remaining field variables. Include a branch choosing this equality and fresh integer values for the internal exponent variables making $a\ne0$. Substitute $-b/a$ from these fresh witnesses throughout the original scope and clear denominators. Keep the original internal quantifiers independent. This handles every exceptional value of $x$. The other branch replaces all equalities $a x+b=0$ by $a=0\wedge b=0$.

To justify that last branch, fix the external parameters and a rational prime $p$ outside the finite support of $G$. For $x=p^m$ any equality with $a\ne0$ would give a vanishing sum of terms having fixed coefficients and factors in $p^m G$ or $G$. In a minimal-block partition some block must contain both kinds, since the first kind alone sums to $p^m a\ne0$. By ESS for $\langle p,G\rangle$, the possible ratios of two such opposite terms lie in a finite set, taking all possible blocks and coefficient positions into account. This puts $p^m$ into finitely many cosets of $G$. Each contains at most one such power by the choice of $p$. Hence all exceptional equalities are avoided simultaneously for large $m$, even over all internal integer assignments. No explicit bound is needed to perform this syntactic step. Negation treats universal field quantifiers.

Finally each equality between sums (5) is Presburger definable using the list oracle. Partition the terms of the difference into minimal vanishing blocks, normalize by one term per block, and use the lists to specify all allowed ratios of group elements. For the fixed group choose generators and a finite basis of their integer relation lattice. An element known to lie in $G$ can be written in the generators by enumeration. Each ratio test therefore becomes a linear condition modulo that lattice. Presburger arithmetic decides the remaining formula. This proves the Turing equivalence. A halting oracle can answer the cardinality queries directly by enumeration.

**Rigidity.** For any unary definable set the same proof, leaving one field variable free, gives a single eventual truth value on every sequence $c+h p^m$, $h\ne0$. Indeed in the avoidance argument replace $a,b$ by $ah,ac+b$. The threshold can depend on $c,h$ but the surviving tests $a=0\wedge b=0$ do not. An additive subgroup containing $h\ne0$ contains all $hp^m$, hence eventually $c+hp^m$ for every $c$. Subtraction gives all of $K$. Pulling back along lines with fixed vector coefficients proves the subgroup statement in every dimension.

## 6. Decision in rank one and the conditional extension

For finite $G$ use enumeration. For rank one absorb the finite torsion choices into the coefficients and write the listed equation as a minimal vanishing sum $\sum_j c_j\alpha^{m_j}=0$ with one exponent zero for the constant term. Use product-formula absolute values, with complex embeddings counted twice. For $k$ terms put
$$
E=\prod_{|\alpha|_v>1}|\alpha|_v>1,\qquad
C=k^{[L: \mathbb Q]}\prod_v\max(1,\max_j|c_j|_v).
$$
The strict inequality follows from Kronecker’s theorem. At a consecutive gap from $t$ to $t+g$ bound the lower subsum at $|\alpha|_v\ge1$ by the largest coefficient modulus times $|\alpha|_v^t$, with an additional factor $k$ at infinity. At the other places use the negative upper subsum and $|\alpha|_v^{t+g}$. The subsum is nonzero by minimality, so the product formula gives $1\le CE^{-g}$. An integer upper bound on every gap is computable, and the distinguished zero exponent bounds all exponents. This proves unconditional decidability in rank at most one.

For completeness the following is the exact higher-rank input used conditionally. Take the [announced Alpöge and collaborator archive](https://alpo.ge/statements_only.tar.gz), file EffectiveSubspace.lean, statement exists_hyperplane_of_singleBound with precision parameter zero. See also the [description of its statements-only status](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). For a finite set $T$ of places of $L$ containing the infinite places, use the coordinate forms and their sum in dimension $r\ge2$. At each $v\in T$ select $r$ independent forms $L_{iv}$ from that list. Write $H(x)=\prod_v\max_j|x_j|_v$ for the relative projective height. The specialization required says that if
$$
\prod_{v\in T}\prod_{i=1}^r \frac{|L_{iv}(x)|_v}{\max_j|x_j|_v}
\le H(x)^{-(r+1)}
$$
for $x\ne0$, then $x$ has effectively bounded projective height or lies on a homogeneous hyperplane of effectively bounded projective height, with computable bounds in the displayed data.

Enlarge $T$ to contain the prime supports of all generators and coefficients. Absorb coefficients into the variables, solving $\sum x_i=1$ in $T$-units. Replace a coordinate of largest modulus at each place by the sum form there. By the product formula on units the displayed left side is $H(x)^{-r}H(x)^{-1}$. Enumerate the bounded projective points and hyperplanes by normalizing one coordinate and bounding integer minimal polynomials. For points the sum fixes the scale. On a hyperplane $\sum b_i x_i=0$ choose a minimal vanishing subset $J$ of its nonzero terms, trying every possibility. Divide by one term to recover all possible ratios on $J$ by induction with $|J|-1$ terms, enlarging the finite prime support as needed. In the original sum the block contributes a nonzero multiple of one term by nondegeneracy. Collapse it to that single term and apply induction with $r-|J|+1$ terms. A vanishing subsum after collapse would expand to one before collapse. The one-term case is immediate. Finally filter by the prescribed coefficients and membership in $G$. The latter test uses the coordinates of the fixed generators in the finitely generated $T$-unit group, by standard unit-group computation and integer linear algebra. This proves the conditional claim.

## 7. Examples and limits

* **Joint recurrence observations.** Starting vectors and endpoints may be quantified and linked by arbitrary affine equations. A joint orbit of commuting diagonalizable recurrence matrices whose eigenvalues are powers of a fixed algebraic number times roots of unity falls under the unconditional decision algorithm. No separate counters for the individual recurrences are required in the input.
* **Tori.** Every algebraic representation of a torus in characteristic zero splits over a finite extension into characters. Hence the semisimple assertions apply to each finitely generated subgroup in that representation. This permits several multiplicatively independent parameters and arbitrary relations among the characters.
* **Lattices.** Let $\Lambda\subset K$ be any nonzero finitely generated additive group. Acting by $(a,b)\mapsto(a+ub,b)$ for $u\in\Lambda$ gives decidable PE feasibility exactly when $\Lambda$ has full rational span and $\mathcal O_K$ has finite unit group. For the two-dimensional version obtained from a nontrivial Jordan constituent in a larger module, hardness passes upward by the subquotient construction. Decidability of the constituent does not imply decidability of the entire module.
* **An arbitrary ambient group.** Any finitely generated matrix group containing a transvection satisfies Theorem C, even if the observer has no means of addressing that transvection directly. The extra coordinates may have many choices, so this construction alone does not give unique witnesses or a counting theorem.

The decidability claims concern fixed linear data. The proofs neither classify independent arbitrary words in a nonsolvable semisimple-element group nor provide a uniform algorithm for deciding which side an arbitrary finite presentation occupies.

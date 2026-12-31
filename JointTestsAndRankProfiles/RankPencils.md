# Universal agreement of rank pencils over field extensions

Fix integers $d\ge3$ and $n\ge12$. Write $D$ for the set of signed squarefree integers other than $0,1$, and $K_a=\mathbb Q(\sqrt a)$ for $a\in D$. We compare ranks over **all** extensions of a specified field. Ranks of individual forms over a single number field are a different problem.

## Theorem

There exist a rational vector space $V$ of finite dimension, a form $P\in\operatorname{Sym}^d V$, two independent vectors $v,w\in V$, and a positive integer $N$ with the following properties. Consider the two pencils
$$
 F_s=P+s v^d,\qquad G_s=P+s v^d+w^d,\qquad s\in\mathbb N=\{0,1,\ldots\}.
$$
Write $r_H(L)$ for weighted Waring rank over $L$ (summands $c u^d$ with $c\in L$). Every assertion about these ranks also holds for ordinary tensor ranks of the polarizations, with exactly the same values.

1. The forms are concise and absolutely irreducible. For every field $L/\mathbb Q$,
   $$
   N\le r_{F_s}(L)\le r_{G_s}(L)\le N+1.
   $$
   The two ranks coincide for every $L$ of transcendence degree below $n$ and every extension of every completion of $\mathbb Q$.
2. Put $S_s=\{a\in D \mid r_{F_s}(L)=r_{G_s}(L)\text{ for every }L/K_a\}$. These sets are uniformly computably enumerable. For **every** computably enumerable relation $R\subseteq\mathbb N\times D$ there exist integers $b>0,c\ge0$ such that
   $$
   a\in S_{bi+c}\quad\Longleftrightarrow\quad(i,a)\in R .
   $$
   If $a\notin S_s$, the first separating transcendence degree over $K_a$ is exactly $n$. A witness is the function field of a smooth projective geometrically integral $n$-fold of general type over $K_a$.
3. Let $U_H$ denote the entire unordered scheme of decompositions of $H$ into $N$ nonzero weighted powers. These are the geometric shortest decompositions. The schemes $U_{F_s},U_{G_s}$ are smooth and geometrically integral, with the same dimension. They are birational over one fixed number field independent of $s$. Over **every** $K_a$, there is a dominant rational map from $U_{G_s}$ to $U_{F_s}$ and none in the other direction, even after taking the product of the proposed source $U_{F_s}$ with any projective space. This holds even when $S_s=D$.

In particular the equality and inclusion problems for the sets $S_s$ are each $\Pi^0_2$-complete under computable many-one reductions. This complexity concerns the sets of quadratic base fields defined in (2). The statement makes no claim about the complexity of calculating a single rational tensor rank.

The main geometric step strengthens the comparison in Li [B, Theorem 2.2]. A single smooth geometrically integral comparison variety suffices, simultaneously in a family, with a separate obstruction to dominant maps even in the case of equality. We use published preprint statements as mathematical inputs, in particular [B, Theorem 1.1] and [W, Theorem 1.3]. The proof below is informal.

## 1. A smooth integral comparison in families

Let $Y\to U$ be smooth and projective with geometrically integral $n$-dimensional fibres over a nonempty open of the rational affine line, $n\ge1$. Assume the generic fibre has a point over $E_0(s)$ for some number field $E_0$. Assume that the fibres $Y_s$ at rational parameters are of general type. Write $\mathbb Q^{(2)}$ for the compositum of all quadratic fields.

After shrinking $U$ there is a smooth projective family $A\to U$ with geometrically integral fibres, equipped with a projective morphism $p:A\to Y$ dominant on each fibre, such that the following hold at every rational $s\in U$.

* Every $Y_s(L)$-point lifts to $A_s(L)$ if $\operatorname{trdeg}_{\mathbb Q}L<n$.
* For $\mathbb Q\subseteq K\subseteq\mathbb Q^{(2)}$, the generic point of $(Y_s)_K$ does not lift over $K(Y_s)$. In fact there is no dominant rational map $(Y_s)_K\times\mathbb P^m\dashrightarrow (A_s)_K$ for any $m$.
* Write $P_X(L)$ for the assertion $X(L)\ne\varnothing$. Over such $K$, equality $P_{A_s}=P_{Y_s}$ on all extensions of $K$ holds exactly when $(Y_s)_K$ admits a rational self-map of image dimension less than $n$. Otherwise $A_s(K(Y_s))=\varnothing$.
* Over a single finite extension of $\mathbb Q$, $A_s$ is birational over $Y_s$ to $Y_s\times\mathbb P^h$ for a fixed $h$.

### The parameter functions

Fix an odd prime $p_0$. Under an embedding into an algebraic closure of $\mathbb Q_{p_0}$ the image of $\mathbb Q^{(2)}$ lies in the finite compositum of the local quadratic extensions, since the local square class group is finite. Choose a number field $E$ containing $E_0$ and $\sqrt{-1}$ whose completion $E_\nu$ in this embedding contains that compositum. For example, adjoin square roots of rational representatives of the local square classes. Choose $u,\pi\in E$ respectively a unit of nonsquare residue and a uniformizer at $\nu$. Put
$$
 q=\langle1,-u\rangle\otimes\langle1,-\pi\rangle .
$$
It is anisotropic over $E_\nu$, since nonzero values of the first binary form have even valuation.

On the generic fibre over $\mathbb Q(s)$ the chosen $E(s)$-point lies over a finite separable closed point $z$. Choose rational functions $t_1,\ldots,t_n$ **over $\mathbb Q(s)$** that are a regular system of parameters at $z$, whose zero and pole divisors are smooth and together have simple normal crossings. Indeed take ratios of pairs of sections of a sufficiently high very ample power. Choose the numerator sections through $z$ with independent first derivatives there, and the denominator sections avoiding $z$. High powers separate the required jets at all the geometric points above $z$. Off those points the systems separate first jets, so successive general choices are transverse on all earlier intersection strata by Bertini. At the imposed points transversality follows from the chosen derivatives. These open conditions admit rational choices over the infinite ground field. Spread these data and the $E$-section over a smaller open of the line. Smoothness and transversality persist there by properness, as does the parameter condition at the section.

### A single comparison variety

Off the divisors, over the extension of constants to $E$, form the projective quadric of
$$
 \Phi=q\otimes\bigotimes_{j=1}^n\langle1,-t_j\rangle .
$$
Take the relative Weil restriction back along the constant extension on this open. It is smooth and projective there, since after finite Galois base change it is a product of smooth quadrics with the invariant exterior product polarization. Its geometric fibres are integral. Take a projective closure over $Y$ and resolve in characteristic zero, preserving the indicated open. This can first be done over $\mathbb Q(s)$ and then spread over a smaller $U$. The generic total variety over $\mathbb Q(s)$ is geometrically integral by the smooth fibration on the dense open with geometrically integral base and fibres. Shrink so that the resolved fibres $A_s$ are smooth and geometrically integral, with the stated open still dense. All these shrinkings discard only finitely many parameters. A finite normal extension containing $E$ and all conjugates of $\sqrt u$ splits the restriction into factors with isotropic generic quadrics. Projection from a point makes each rational, proving the last assertion with $h=[E : \mathbb Q](2^{n+2}-2)$.

For a point of $Y_s(L)$ off the divisors with $\operatorname{trdeg} L<n$, in each field factor of $E\otimes L$ the specialized form descends to a finitely generated extension of $E$ of transcendence degree $r\le n-1$. Poonen [P, Proposition A.3] gives isotropy, since $n+1\ge r+2$ binary Pfister factors remain on separating off one binary factor. This proves lifting on the open.

At a boundary point defined over **any** $L$, choose the local equations of the divisors through that point as part of a regular system of parameters after base change to $L$. Each divisor is smooth and defined over the ground field, and the differentials are independent. In the completed local ring, which is a power series ring over $L$, send each of these equations to a nonzero constant times $T^2$ and the other parameters to zero. The generic point of this arc avoids every divisor. Pick an index $j$ with numerator or denominator vanishing. Locally $t_j$ is a unit times the ratio of the corresponding vanishing equations, omitting absent equations. By choosing one leading constant, make its leading coefficient equal to one. Its valuation is even and hence it is a square in $L((T))$. The same square works in every factor after adjoining $E$, since the functions were chosen over the ground field. Thus $\Phi$ splits along this generic arc. Properness of $p$ lifts the special point. This is the reason no extra comparison components on the boundary are needed.

### Two different obstructions

Over $K(Y_s)$ the tensor product with $E$ has a field factor embedding into $E_\nu(Y_s)$ by the chosen embedding of $K$ and geometric integrality. The latter field embeds into
$$
 E_\nu((t_1))\cdots((t_n))
$$
by completion at the specified point. Each successive binary Pfister factor preserves anisotropy by the even valuation argument, starting with $q$. Hence the generic point cannot lift.

A dominant rational self-map of a smooth projective general type variety in characteristic zero is birational. Indeed pullback on a sufficiently high pluricanonical system is injective, hence bijective, and this system gives a birational model. Here and below pullbacks of regular covariant tensors extend across indeterminacy by properness in codimension one and smoothness of the source.

More generally any dominant rational map $Y_s\times\mathbb P^m\dashrightarrow Y_s$ over $K$ factors through the first projection. Pull back a nonzero section of a positive power of the canonical bundle as a tensor power of an $n$-form. The result is nonzero by generic separability. Only the summand of horizontal forms contributes global sections, since tensor products with any positive exterior degree from $\mathbb P^m$ have no sections on the projective-space fibre by the Euler sequence. At the generic point the pulled-back $n$-form thus annihilates every vertical tangent vector. Surjectivity of the differential forces the differential itself to kill vertical directions. In characteristic zero rational functions in the projective variables with all partial derivatives zero belong to $K(Y_s)$, proving factorization.

A dominant rational map to $A_s$ would therefore project to a birational self-map after this factorization. Undoing that self-map gives a point on the generic comparison fibre over a purely transcendental extension of $K(Y_s)$. Specialization over the infinite field $K(Y_s)$ contradicts the generic obstruction.

If $Y_s$ is incompressible over $K$, any $K(Y_s)$-point on $A_s$ would project to a dominant self-map, already excluded by birationality and the generic obstruction. Conversely a compression supplies a $Y_s$-point in a subfield of $K(Y_s)$ of transcendence degree below $n$, by taking the generic point of the image. It lifts by the first assertion. The resulting rational map $Y_s\dashrightarrow A_s$ gives $P_{Y_s}\Rightarrow P_{A_s}$ on all extensions by Lang–Nishimura. Projection gives the converse. This proves the comparison result.

## 2. Choosing the family

Take a uniform enumeration $R_e$ of computably enumerable relations on $\mathbb N\times D$ with each program repeated at arbitrarily large indices. Use [B, Theorem 1.1] with the single root test $Z^2-A$. At the positive even index
$$
 j=2^{e+1}(2i+1)
$$
take the list to enumerate $\{a\in D:(i,a)\in R_e\}$. These are admissible lists. Reserve odd indices for the ordinary universal enumeration of admissible lists with repetitions and use the empty list at zero. This is a choice of the universal enumeration before invoking [B], whose construction uses the computably enumerable relation of index and row.

By [B] we obtain $Y_j$ over an open of the line. Since $K_a$ has degree two, and a signed squarefree integer in $D$ becomes a square in $K_a$ exactly when it is $a$, at the coding indices
$$
 \operatorname{cdim}((Y_j)_{K_a})=
 \begin{cases}
 1 &(i,a)\in R_e,\\
 n &(i,a)\notin R_e .
 \end{cases}
$$
Here canonical dimension is the least image dimension of a rational self-map. We use two further properties of the construction. By [B, Proposition 7.1(i) and §7.3] a fixed smooth curve $C$ times a fixed Severi–Brauer surface $P_*$ maps rationally to the generic family member over $\mathbb Q(j)$, and to each member after shrinking. A common number field $E_0$ with points on both factors therefore gives the required generic point over $E_0(j)$ by Lang–Nishimura. For any extension $L$ of a completion, a $Y_j(L)$-point gives a $C(L)$-point by projection and hence a $P_*(L)$-point by [B, Lemma 4.1 and the proof of Theorem 1.1]. The latter pair descends to a subfield of transcendence degree at most three over $\mathbb Q$. Applying Lang–Nishimura to the indicated rational map gives a $Y_j$-point over that subfield. Since $3<n$, the comparison lifts it, proving equality also over $L$.

Apply Section 1. Replace $j$ by $s+M$ for a fixed positive integer $M$ larger than every discarded integer. Then all nonnegative integers are allowed. For any $R$ choose a padded index $e$ for it with $2^{e+1}>M$. The coding pencil indices are $s=2^{e+2}i+2^{e+1}-M$. Uniform enumerability at every $s$ follows from [B] by testing whether some listed row has a square root in $K_a$, a decidable test for each individual row. Thus the geometric predicates have the required agreement profiles.

## 3. A pure-power increment

For the reindexed family, embed $Y$ and $A$ projectively over the common affine parameter open. If the projective ambient dimension is $m$, replace each embedded variety by its incidence space of a point and a hyperplane avoiding it. This is affine over the open by the Segre embedding and the complement of a hyperplane. The map to the original variety is a Zariski locally trivial affine-space bundle of rank $m$ and preserves points over every field. Pad either side with affine factors to obtain equal fibre dimensions. Thus we have affine schemes $X_0,X_1$ over the rational line (an affine open immersion of the parameter line causes no difficulty) with fibres birational to
$$
 Y_{s+M}\times\mathbb A^{h+\ell},\qquad A_{s+M}\times\mathbb A^\ell
$$
for one fixed $\ell\ge0$. They have the respective point predicates and smooth geometrically integral fibres at every allowed parameter.

Use the affine scheme $X_0\amalg X_1$ over the affine plane with coordinates $(s,t)$, assigning $t=0,1$ to the two summands respectively. Apply [W, Theorem 1.3] to this **single** affine morphism. It gives the pencil $P+s v^d+t w^d$ with rank $N$ for both notions precisely on field-valued nonempty fibres and $N+1$ otherwise. Its entire unordered length-$N$ scheme is the corresponding fibre times one common smooth geometrically integral rational factor with a rational point. In particular its geometric rank is $N$ at both selected levels of $t$. The comparison morphism gives the stated rank order.

The vectors are independent. Vanishing of $v$ is excluded by variation of the agreement sets. If $w=\lambda v$, take any allowed rational $s$ and vary $t$ so that $s+\lambda^d t$ stays fixed by adjusting $s$. In particular the form over $(s,0)$ occurs again off the two levels, contradicting the geometric rank there. This argument also excludes $w=0$.

The birational assertions now follow from Section 1. For dominance in the reverse direction, choose a transcendence basis of $K_a(A_{s+M})$ over $K_a(Y_{s+M})$. It gives a dominant rational map to $Y_{s+M}\times\mathbb A^h$. The remaining common rational factors cause no change. In the forward direction even a stabilized dominant map would project to a forbidden dominant map to $A_{s+M}$.

Finally inclusion between uniformly enumerable sets is $\Pi^0_2$, as every positive enumeration event must eventually be matched. The same holds for equality. Given any predicate $\forall i\,\exists j\,T(e,i,j)$ with decidable $T$, choose a computable bijection $i\mapsto a_i$ onto $D$. Realize the relation $(e,a_i)$ iff $\exists j\,T(e,i,j)$ by the affine indexing above. Fix $t$ with $S_t=D$. Test $S_t=S_{be+c}$ or $S_t\subseteq S_{be+c}$. This proves both hardness assertions. The indexing constants need only exist as fixed integers.

## 4. Failure of bounded-arity testing

For every $r\ge3$ there are two indices in these **same** pencils whose agreement profiles on intermediate fields of an elementary abelian extension coincide on the fixed fields of every proper subgroup and differ on the fixed field of the whole group.

Indeed let $B=\mathbb Q(\sqrt2)$ and let $M$ be obtained from $B$ by adjoining the square roots of $r$ distinct odd primes. Write $\Gamma=\operatorname{Gal}(M/B)$. For $H\le\Gamma$, the proof of Section 2 applies over $M^H$ itself, since its degree is a power of two and it lies in $\mathbb Q^{(2)}$. Thus equality of ranks over all extensions of $M^H$ is equivalent to some listed radicand becoming a square there. Use a first list consisting of all nonempty squarefree products of the chosen odd primes and a second list consisting only of $2$. Every nontrivial character of $\Gamma$ occurs on the square root of one of the first products. Hence the first test succeeds exactly when $H$ is proper. The second always succeeds. The difference at $B$ first occurs at transcendence degree $n$.

In the fixed-point terminology of [M], the first truth table is that of the disjoint union of $\Gamma/J$ over the hyperplanes $J$, the second that of the trivial action on as many points. The first action has $2(2^r-1)$ points, attaining the sharp threshold of [M, Theorem 1.1] for tests with $r-1$ generators. This sharp cardinality refers to the actions representing the tables, without any assertion about minimal tensor format.

## Sources

* [B] Yangcheng Li, [Canonical Dimension and Recovery Depth of a Fixed Variety over Number Fields](https://hexagonmath.org/pdf/2612.13206v1), especially Theorems 1.1 and 2.2, Proposition 7.1 and Sections 7–8.
* [W] David Ganz, [Entire schemes of shortest Waring decompositions](https://hexagonmath.org/pdf/2612.12653v1#page=4), Theorem 1.3.
* [P] Bjorn Poonen, [Uniform first-order definitions in finitely generated fields](https://math.mit.edu/~poonen/papers/uniform.pdf#page=14), Duke Math. J. 138 (2007), Proposition A.3.
* For the problem of low-degree parameter substitutions for canonical dimension, see Yangcheng Li, [Undecidable Canonical Dimension in a Fixed Smooth Projective Family](https://hexagonmath.org/pdf/2612.13201v1#page=2), Theorem 1.1. Its input ranges over all rational numbers. Here the affine indexing is on nonnegative integers and the objects compared are sets of quadratic base fields.
* [M] Yangcheng Li, [Sharp Thresholds for Recovering Implications from Fixed-Point Data](https://hexagonmath.org/pdf/2612.12962v1#page=2), Theorem 1.1.

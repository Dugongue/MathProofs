# The exact unipotent threshold for power-free pairing spectra on one cubic

For a rational subobject with a one-dimensional bottom weight, an integral covector takes the intersection lattice of that line onto $m\mathbb Z$ for some $m\ge0$. Instead of asking whether $m=1$ occurs, consider **the whole set of values**. What profiles can these sets trace as the covector follows one integral unipotent orbit?

For every $k\ge2$ the sharp nilpotency index for arbitrary enumerable profiles on the positive $k$-free integers is $k+1$. One ordinary Jordan block of that size suffices. Below this threshold the times at which a $k$-free value occurs are either empty or have positive lower density. Yet even a single elementary transvection can prescribe every prime independently at every time, while making every composite permanently available.

All these tests take place on one smooth rational affine cubic for any prescribed finite range of $k$. The scheme of admissible subobjects is a smooth projective space, defined by stability under the rational Hodge tensor group with the prescribed graded dimensions. Every nontrivial localization of the integer lattice gives **every ideal at every time**. The same classification holds with the orbit fixed across an infinite family of cubics whose local representations agree by isomorphisms fixing the entire tested weight.

## 1. Definitions and statements

Write $\mathbb N=\{0,1,\ldots\}$. A set is computably enumerable if its elements can be listed, with repetitions allowed. Write $\mathscr F_k$ for the positive integers divisible by no $p^k$ with $p$ prime. In particular $1\in\mathscr F_k$.

Use the setting of [One cubic, one unipotent orbit and an undecidable primitive pairing](../EverywhereLocal/OneCubic.md). For the first positive rational Betti homology $V$ of the cubic use the Tate twist with weights $-2,0$. Write $B_{\mathbb Z}$ for the bottom intersection lattice. Let $P$ run through rational mixed Hodge substructures with dimensions $1,h$ on those two grades. Both dimensions are fixed. For a primitive covector $\varphi$ on $B_{\mathbb Z}$ and a lattice automorphism $U$ put

$$
S_t=\{m\ge0:\ \varphi U^t(P\cap B_{\mathbb Z})=m\mathbb Z
                 \text{ for some }P\},\qquad t\in\mathbb N .
$$

Here the automorphism changes the test. We impose no extension of it to a Hodge automorphism.

**Theorem 1.** Fix $K\ge2$. There is a single smooth geometrically integral, geometrically factorial, rational affine cubic over $\mathbb Q$, with first positive homology degree as large as desired, with the following properties.

1. For each $1\le j\le K$ and $2\le k\le K$, as the test varies with $(U-I)^{j+1}=0$, the possible profiles on $\mathscr F_k$ are exactly

$$
S_t\cap\mathscr F_k
=
\mathscr F_k\cap
\left\{\left|\sum_{i=0}^j a_i\binom ti\right|:
(a_0,\ldots,a_j)\in T\right\}
\tag{1}
$$

for computably enumerable $T\subseteq\mathbb Z^{j+1}$. Each such profile is realizable with $0$ and **every positive integer outside $\mathscr F_k$** present at every time. One can use $U$ integrally conjugate to one unitriangular Jordan block of size $j+1$ and an identity block.

2. For every $2\le k\le K$ and every computably enumerable $E\subseteq\mathbb N\times\mathscr F_k$, one can attain precisely

$$
S_t=\{0\}\ \cup\ (\mathbb Z_{>0}\setminus\mathscr F_k)
       \ \cup\ \{m:(t,m)\in E\}
\tag{2}
$$

with one Jordan block of size $k+1$ and identity elsewhere. If $(U-I)^k=0$, some profiles (2) are impossible, even allowing arbitrary collections of fixed input lines in any lattice.

3. The subobject scheme in the indicated graded dimensions is a projective space. One gets the same $S_t$ by testing whether the rational Betti subspace transported to étale homology is stable at any one coefficient prime, or all of them, under the absolute Galois group of any number field. Throughout this comparison the Betti subspaces are **rational**.

In all the realizations with the stated permanent values, replacing $\mathbb Z$ by **any** strictly larger localization in $\mathbb Q$ makes the spectrum of image ideals constant and exhaustive. In fact a target $m\mathbb Z$ can be matched after inverting any chosen prime $p$ by the global value $mp^K$. At any finite list of coefficient primes, one global witness matches the local ideals of that same $m$ simultaneously by taking $p$ outside the list. These are assertions about rational subobjects with their localized lattices.

**Theorem 2.** The tests giving (1) can instead be held fixed while varying the cubic. For each $j$ a fixed covector and one fixed unitriangular Jordan block suffice. The cubics can all be taken in the same format, with the same marked bottom lattice. The rational cohomology representations at every coefficient prime are isomorphic over every completion of $\mathbb Q$, and the corresponding real mixed Hodge structures with conjugation are isomorphic. In the tested homology these local isomorphisms can be taken to induce the identity on the marked bottom weight. The local Galois comparison holds integrally outside a common finite set of coefficient primes. Nevertheless between the first positive groups of distinct members every rational Hodge morphism and every rational étale Galois morphism is zero, the latter even after arbitrary finite extension of the number field. Their respective global endomorphism algebras are scalar.

## 2. Which polynomials can give a power-free value?

If $N=U-I$ satisfies $N^{j+1}=0$, a primitive generator $v$ of any input line gives, up to absolute value,

$$
\varphi U^t v=\sum_{i=0}^j\binom ti \varphi N^i v .
\tag{3}
$$

We need a consequence that does not require any effectiveness assumption on the input lines.

**Lemma.** If an integer-valued polynomial $f$ of degree less than $k$ takes a value of absolute value in $\mathscr F_k$ at one nonnegative integer, it does so on a set of positive lower density.

**Proof.** Constants are immediate. Clear denominators, writing $g=Df\in\mathbb Z[T]$ with $D>0$. Remove a finite set of primes including those dividing $D$, the content and leading coefficient of $g$, the discriminants of its distinct primitive irreducible factors and their pairwise resultants. At each removed prime $p$, restrict the input to the residue class of the given point modulo $p^{k+v_p(D)}$. This preserves $k$-freeness there and gives one progression of positive density.

For any remaining prime, if $p^k\mid g(t)$, a single irreducible factor accounts for the divisibility. Its multiplicity is at most $k-1$, so the factor must vanish modulo $p^2$. Each of its roots modulo $p$ is simple and has exactly one lift modulo $p^2$. Thus at most $\deg g$ classes modulo $p^2$ suffice to cover the bad inputs. Enlarge the removed set at the outset to have $p^2>\deg g$ for the remaining primes. Excluding the covering classes for primes up to a cutoff leaves positive densities bounded away from zero as the cutoff grows, by the Chinese remainder theorem and convergence of $\sum_p p^{-2}$.

For $0\le t\le X$, excluding the finitely many roots of $g$, a bad prime is at most $C X^{\deg g/k}$. Above a cutoff $Y$ the number of bad inputs is therefore at most

$$
O_g\left(X\sum_{p>Y}p^{-2}+X^{\deg g/k}\right).
$$

As $\deg g<k$, choose $Y$ large enough to make the tail density smaller than half the uniform positive lower bound, then let $X$ tend to infinity. $\square$

If any one line succeeds at one time it therefore succeeds with a power-free value on a set of positive lower density. This proves the lower bound in Theorem 1 by taking, for example, $E=\{(0,1)\}$.

## 3. One projective space and integral Jordan blocks

Take a universal computably enumerable family $T_e\subseteq\mathbb Z^{K+1}$ indexed by $e\in\mathbb N$. Such a family is obtained by letting each index list the outputs of its enumeration procedure. Consider the following single computably enumerable set of integer tuples $(b,c,a_0,\ldots,a_K)$.

* For each $x\in\mathbb N$ and $a\in T_x$ include $(1-3x,3,a)$.
* For each positive $m$ divisible by a prime $K$th power include $(1,0,m,0,\ldots,0)$.

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.mathnet.ru/eng/im1910) this is the projection of the integral zero set of one integral polynomial $P(b,c,a,y)$. For the integer-variable version use differences of nonnegative integers and Lagrange's four-square theorem to impose nonnegativity on auxiliary variables.

Introduce a fresh variable $w$ and homogenizing coordinate $z_0$. Let $z=(z_0,b,c,a,y,w)$ be the full coordinate list. Take $d\ge1$ at least the degree of $P$, and let $P^h$ denote homogenization to that degree. Define

$$
A=z_0^{2d}+(P^h)^2+w^{2d},\qquad G=z_0^K A^K,\qquad
F_{e,j,t}=G(b+ec)^K\sum_{i=0}^j\binom ti a_i.
\tag{4}
$$

These are homogeneous forms, with the last of degree $D=K+2dK+K+1$. For integral $z$ a positive $K$-free absolute value of $F_{e,j,t}$ forces

$$
|z_0|=A=|b+ec|=1.
$$

Indeed a nonunit in any of those factors would contribute a prime $K$th power. Negate the entire representative if necessary to take $z_0=1$. Then $P=w=0$. For the first kind of tuple the last unit condition is $|1+3(e-x)|=1$, equivalent to $x=e$. The second kind never gives a $K$-free value. Conversely every tuple of either kind has an integral lift with $z_0=1$ and $A=1$, and the second kind gives its prescribed $m$ for **all** $e,j,t$. Setting $z_0=0$ supplies zero.

Let $B_0$ be the coordinate space of all degree-$D$ monomials in $z$, with one copy each, and let $v_D(z)$ be their value vector. For primitive $z$ it is primitive since it contains every pure power. Our projective variety $X\subset\mathbb P(B_0)$ is the full Veronese image of the projective space of $z$. Its rational points and their primitive line generators are exactly these vectors up to sign.

The following covectors on the monomial lattice extend to an integral basis of the dual lattice.

$$
f_{i,s}=G b^{K-s}c^s a_i,\qquad 0\le i,s\le K.
$$

In fact $G$ is nonzero modulo every prime, by the term involving $w^{2dK}z_0^K$. Multiplication by $G$ is injective in the polynomial ring over each residue field, and the remaining monomials are distinct. Full rank modulo every prime proves the basis assertion by Smith normal form.

Use right actions on rows, taking $\varphi=f_{0,0}$. Define $U_j$ by

$$
f_{i,0}U_j=f_{i,0}+f_{i+1,0}\quad(0\le i<j),
$$

fixing all other basis rows. Define $R$ on the displayed array by the substitution $b\mapsto b+c$ **only in** $b^{K-s}c^s$, leaving $G$ formally fixed, and fix the complementary rows. Explicitly

$$
f_{i,s}R=\sum_{u=0}^{K-s}\binom{K-s}{u} f_{i,s+u}.
$$

Then $R$ is integral unipotent and

$$
\varphi U_j^t R^e v_D(z)=F_{e,j,t}(z).
\tag{5}
$$

For every fixed $e$ the covector is the orbit starting at $\varphi R^e$ under $R^{-e}U_j R^e$. In particular the changing test is integrally conjugate to just one Jordan block and the identity on the complement. The fixed selector $R^e$ permits all the profiles to use the very same embedded projective space. To use a set of shorter tuples in (1), pad by zeros to length $K+1$. For $k<K$ simply intersect the resulting profile with $\mathscr F_k\subseteq\mathscr F_K$ and include in the tuple set all constant polynomials of positive value outside $\mathscr F_k$ to give the promised permanent values.

## 4. Independent choices at every time

For (2), put into a tuple set the Newton coefficients of the polynomials

$$
m\big(1+3(T-x)\big)^k,\qquad (x,m)\in E.
$$

The coefficients in the basis $\binom Ti$ are integers by finite differences. At time $x$ the value is $m$. At every other integer time the absolute value is divisible by a prime $k$th power. Include also the constant polynomials with positive values outside $\mathscr F_k$. This is a computably enumerable tuple set of degree at most $k$. Apply (1) with $j=k$. Since $\mathscr F_k\subseteq\mathscr F_K$, the extra permanent values outside $\mathscr F_K$ cause no change to (2).

There is a useful distinction at degree one. For any enumerable relation $E$ between times and primes, take all constant composite values together with the linear polynomials

$$
p\big(1+3(T-x)\big),\qquad (x,p)\in E.
$$

At times other than $x$ the absolute value is composite. Consequently one elementary transvection, with $\operatorname{rank}(U-I)=1$ and primitive image, realizes

$$
S_t=\{0\}\cup\{\text{positive composite integers}\}
             \cup\{p\text{ prime}:(t,p)\in E\}.
\tag{6}
$$

For an independent primitive bit, use only probe primes $p\equiv3\bmod 8$, replace $3$ by $8$ in the linear polynomials, and include every nonprobe prime permanently. For any additional enumerable set $A$ include $1+8(T-x)$ for all $x\in A$. Their absolute values can never be probe primes, and they attain one exactly at the designated times. In this variant $1\in S_t$ exactly for $t\in A$, independently of the chosen probe-prime profile. In all cases the constant composite values have witnesses independent of time.

## 5. Passing to the cubic

We specify the geometric inputs. [The cubic construction, Sections 2–8](../EverywhereLocal/Cubics.md) realizes a projective scheme in its given embedding as the scheme of subobjects in prescribed graded dimensions. In the normalized homology extension in Section 3 there, $B(1)$ is the bottom grade, and $h$ is the dimension of the augmentation representation $W$. Section 8 identifies the stratum of dimensions $1,h$ with the prescribed scheme. The lower line is exactly the original column line in a coordinate summand $B_0$ of $B$. By [the integral comparison and primitive-line argument in Section 3 of the pairing construction](../EverywhereLocal/OneCubic.md), this coordinate summand carries its actual coordinate lattice inside the saturated torus loop lattice. In particular there is no unknown integer factor multiplying (5).

Apply this construction to $X$ in Section 3 above. Extend all the displayed lattice transformations by the identity and the covector by zero on the added coordinates. The resulting cubic is fixed for the whole family of tests. The primitive lower lines are generated by $v_D(z)$ in the specified summand, as required. Conversely these representatives can all be enumerated by listing primitive integral tuples $z$. For any fixed integral test with $(U-I)^{j+1}=0$, the coefficients of (3) on those generators form an enumerable set of integer tuples. This proves the necessity in (1), completing the classification.

For clarity, the Galois assertions here use fixed dimensions on the weight grades. In the path coordinates of the cited cubic construction the comparison transports the coordinate loops and the chosen lifts to the simultaneous Kummer coordinates by exponentiating their logarithmic paths, as in the last paragraph of its Section 7. Section 8 identifies the graded subspaces after restriction to **any** finite extension of the ground number field, because inertia still spans the same rational arrows. The condition on a rational subspace in these coordinates is stability under a fixed rational list of projectors and arrows. On the Hodge side the same list follows from the period argument of Section 8. Checking these linear containments after scalar extension to one coefficient field is equivalent to checking them over $\mathbb Q$. This proves the claimed agreement for the rational subspaces used in the test, independently of the additional density hypothesis in Section 7 of the cubic construction.

## 6. Fixed orbit, varying global geometry

For Theorem 2 enlarge the input coordinate summand to $B_0\oplus B_0$ and use the embeddings

$$
X_e\colon\quad [z]\longmapsto
\big[R^e v_D(z),\ e R^e v_D(z)\big].
$$

The first block is primitive whenever $z$ is primitive. The graph condition on the second block distinguishes the embedded schemes for every two different $e$. They are all projective spaces with the same polarization, even with coordinate models related by integral linear changes. They fit a common equation format since they are all linear transforms of the same Veronese image in a coordinate subspace.

Use $\varphi U_j^t$ on the first block, extended by zero for the covector and identity for the automorphism elsewhere. The values are again exactly (5). The fixed-format conclusion of [the cubic construction](../EverywhereLocal/Cubics.md) supplies all the geometric statements of Theorem 2. In particular the local comparison in its Section 5 changes the source of the extension classes and keeps $B(1)$ fixed. At the real place the finite group action splits rationally, and the real Hodge comparison in Section 6 again changes the upper grade with identity on the bottom. Thus these isomorphisms preserve the actual covectors on the common tested grade. The same source-only argument works integrally at the coefficient primes allowed there. The global Hom and endomorphism conclusions follow from the absolute separation of Section 6 since the $X_e$ are distinct embedded schemes.

## 7. Equality and inclusion of entire spectra

One fixed cubic with **one fixed elementary transvection and one fixed initial covector** suffices for the following. Number the positive primes increasingly as $p_0,p_1,\ldots$ and let $(W_t)$ be a standard enumeration of the computably enumerable subsets of $\mathbb N$. Take $(t,p_i)\in E$ in (6) exactly when $i\in W_t$. Then

$$
S_t\subseteq S_u\ \Longleftrightarrow\ W_t\subseteq W_u,\qquad
S_t=S_u\ \Longleftrightarrow\ W_t=W_u .
$$

In particular both inclusion and equality are $\Pi^0_2$-complete under computable many-one reductions, even with one side fixed to the row containing all primes when testing equality or containment of that row. For the upper bound, inclusion requires that for every item enumerated by a given stage on the first side there is a stage at which it appears on the second. For hardness, take any predicate $\forall x\,\exists y\,R(n,x,y)$ with decidable $R$. Uniformly in $n$, enumerate the $x$ for which a witness $y$ is found. Its index is effective by inserting $n$ into this enumeration. Its row contains every prime precisely when the predicate holds.

Every one of these spectra has natural density one, since only primes and one can be missing among the positive integers. Indeed the upper density of the primes is at most $\prod_{p\le Y}(1-1/p)$ for each $Y$ by removing multiples of small primes. The reciprocal product dominates $\sum_{n\le Y}1/n$. All spectra contain exactly the same composite values and give every ideal after any one prime is inverted. Thus the equality problem persists even with the full collection of localized image ideals fixed.

There is also an order-theoretic consequence on this same orbit. For every computably enumerable preorder $\preceq$ on $\mathbb N$, choose uniformly an index $f(x)$ listing $\{z:z\preceq x\}$. Reflexivity and transitivity give

$$
x\preceq y\quad\Longleftrightarrow\quad S_{f(x)}\subseteq S_{f(y)}.
$$

Even every abstract countable partial order embeds into the spectra ordered by inclusion. To see this, build an increasing sequence of finite partial orders. At each stage realize every possible extension of every induced suborder of that stage by one new element. Such an extension to the whole current order is always possible. Give the new element as predecessors the downward closure of its prescribed strict predecessors and as successors the upward closure of its prescribed strict successors. Each predecessor is below each successor, and on the selected suborder these closures create no new comparisons. Add these elements one at a time. Label elements consecutively, taking all finite choices in a fixed effective order. The resulting countable order is computable because old relations never change. It contains every countable partial order by embedding its elements one at a time. Applying the displayed reduction to this single computable order proves the assertion.

The difference between finite and exact tests is particularly strong. Every neighborhood in the finite congruence topology contains a value of a **permanent** witness. For a prescribed residue class modulo $M$, choose a prime $p\nmid M$ and take a positive multiple of $p^K$ in that class. The second kind of tuple in Section 3 realizes it simultaneously at all times. Thus all these spectra have the whole profinite completion of $\mathbb Z$ as their closure. Moreover for any finite list of fixed times the corresponding tuples of values have closures containing the entire diagonal copy of that completion.

Even finiteness of the complement of $S_t$ is $\Sigma^0_3$-complete. Membership is expressed by an existential cutoff, a universal integer beyond it and an existential enumeration stage. For hardness take any predicate $\exists i\,\forall x\,\exists y\,R(n,i,x,y)$ with decidable $R$. At stage $s$ let $l_i(s)$ be the largest $k\le s$ such that every $x<k$ has a witness $y\le s$. This nondecreasing length tends to infinity exactly for successful $i$.

Build an enumerable set with one reserved number for each label $j$ introduced up to the current stage, introducing one label per stage. When $l_i$ increases for some $i\le s$, release into the set every current reservation with label $j\ge i$. Fill missing reservations with fresh numbers larger than the stage and all previous reservations, and enumerate all unreserved numbers up to the stage. If some $i$ succeeds, no reservation of label at least $i$ lasts forever, leaving at most $i$ omissions. If none succeeds, each label is moved only finitely often and keeps a distinct permanent omission. The enumeration is uniform in $n$. Taking its index as the time in (6) transfers cofiniteness exactly, proving the claim.

## 8. Lines on a smooth hypersurface

The same profile also has an ordinary projective interpretation. Apply [the line realization in Section 4 of the pairing construction](../EverywhereLocal/OneCubic.md) to the embedded Veronese $X$. Its hyperplane bundle is a $D$th power with $D>1$, so it contains no geometric line. In the Segre model with $\mathbb P^1$, each line has plane lattice $v_D(z)\otimes\mathbb Z^2$. The corresponding test on the first factor gives image $m\mathbb Z^2$ with exactly the same spectrum, now on the lines of one smooth projective hypersurface.

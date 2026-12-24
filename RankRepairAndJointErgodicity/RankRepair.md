# Stability of commuting pairs in normalized rank over arbitrary fields

For a field $F$ and $S,T\in M_n(F)$ write

$$
d_n(S,T)=\frac{\operatorname{rank}(S-T)}{n}.
$$

**Theorem 1.** For every $\varepsilon>0$ there is a $\delta>0$ such that for every field $F$, every $n\ge 1$ and every pair $A,B\in M_n(F)$ satisfying $d_n(AB,BA)<\delta$, there are $A',B'\in M_n(F)$ with

$$
A'B'=B'A',\qquad
\max\{d_n(A,A'),d_n(B,B')\}<\varepsilon.
$$

If $A$ is invertible we can require $A'$ to be invertible. The same holds for $B$, and the two requirements can be imposed together.

In particular the relation defining $\mathbb Z^2$ is stable in the general linear groups with the normalized rank metric, with no change in dimension or field. This gives the two-matrix case of the question of G. Arzhantseva in [the Oberwolfach problem session, Question 2, p. 1035](https://ems.press/content/serial-article-files/49475#page=31). For invertible inputs, $d_n(AB,BA)=d_n(ABA^{-1}B^{-1},I)$.

[Elek and Grabowski](https://ems.press/journals/ggd/articles/2152717) treated tuples of complex matrices each of which is unitary or self-adjoint. [Bauer, Blachar and Greenfeld](https://arxiv.org/abs/2401.04676) developed a theory of rank stability for polynomial equations, including a stability theorem for finite-dimensional associative algebras. We give the finite-dimensional argument needed here. The proof for pairs uses the structure of the polynomial ring in two variables.

The modulus obtained below is uniform and nonquantitative. Section 7 gives examples over every field where the necessary change is at least one eighth of the square root of the defect, even allowing the replacement matrices to be singular.

## 1. The proof in outline

A sequence with defects tending to zero gives a commuting pair in a quotient by errors of vanishing normalized rank. We split this pair into parts according to which polynomials in it have nontrivial kernels.

* On the part where every nonzero polynomial acts injectively, we can fill almost all the space with independent rectangular arrays of vectors $A^iB^b v$. We close up their boundaries by cyclic shifts.
* Where both coordinates satisfy univariate equations up to bounded powers, we can recover a representation of a finite-dimensional algebra on a large subspace.
* On the part associated with a single irreducible curve $p=0$, we must also account for vectors killed only by higher powers of $P=p(A,B)$. For generators with $P^jv=0$, the arrays have entries $A^iB^bP^a v$ with $0\le a<j$. We select the arrays in decreasing order of $j$, keeping a single independent family of bottom vectors at $a=j-1$ across **all** heights. This forces the lifted arrays to be independent. A finite quotient of the ring of the thickened curve then supplies the two commuting operators on each array.

The decompositions take place in the limit. All replacements are made over the original fields on the original finite-dimensional spaces.

## 2. Rank limits and decompositions

Suppose the theorem fails for a fixed $\varepsilon>0$. Choose counterexamples $A_i,B_i$ on $V_i=F_i^{n_i}$ with defects tending to zero. Pass to a subsequence on which the invertibility status of each operator is constant. We have $n_i\to\infty$, since a nonzero defect is at least $1/n_i$ and a commuting pair is already a valid replacement.

Fix a nonprincipal ultrafilter $\mathcal U$ on the positive integers. Call a set of indices large if it belongs to $\mathcal U$. Write $o(n_i)$ for a quantity whose ratio to $n_i$ tends to zero along $\mathcal U$. Every bounded real sequence has a unique ultralimit, characterized by the preimage of every neighborhood of the limit being large.

Let $K$ be the field of scalar sequences in $\prod_i F_i$ modulo equality on a large set. A nonzero element has a coordinatewise reciprocal on a large set. Let $\mathcal R$ be the ring of sequences of endomorphisms of $V_i$ modulo sequences of rank $o(n_i)$. Subadditivity of rank and the bound on the rank of a product make this a ring, with central scalars $K$. The classes $A,B$ commute, so we have a homomorphism

$$
K[x,y]\longrightarrow\mathcal R,\qquad p\longmapsto p(A,B).
$$

At finite indices, polynomials will always be evaluated in the order $A_i^aB_i^b$ unless an order is specified separately. Any two fixed expressions equal in $\mathcal R$ agree on a subspace of codimension $o(n_i)$. Finitely many such agreements can be imposed at once by intersecting the corresponding kernels. In particular this works for any fixed finite set of word reorderings.

### Subspaces in the limit

Use the space of sequences of subspaces modulo distance zero for the metric

$$
\operatorname{dist}(U,W)=
\lim_{\mathcal U}\frac{\dim(U_i+W_i)-\dim(U_i\cap W_i)}{n_i}.
$$

Write $|U|=\lim_{\mathcal U}\dim U_i/n_i$. The finite-dimensional numerator is the sum of the two codimensions of the intersection. It satisfies the triangle inequality since the codimension lost in passing from $U_i$ to $U_i\cap W_i\cap Z_i$ is at most the loss from $U_i$ to $U_i\cap W_i$ plus that from $W_i$ to $W_i\cap Z_i$.

Sum and intersection are 1-Lipschitz in each argument. Indeed, enlarging one argument by $a$ dimensions enlarges either result by at most $a$ dimensions, and two subspaces can be compared through their intersection. Define $U\subseteq W$ by $U\cap W=U$. In this order distance between nested subspaces equals the difference of their dimensions. The usual dimension formula holds. Images under a fixed matrix are also 1-Lipschitz in the subspace. Changing a matrix by rank $a$ changes its image of a given subspace, or its kernel, by distance at most $2a/n_i$ at that index, by restriction to the kernel of the difference. Thus matrix images, kernels and the assertion of invariance all make sense in the quotient.

The space of subspaces is complete. From a Cauchy sequence take a subsequence $U^j$ with successive distances below $2^{-j}$. For $k\ge1$ let $I_k$ consist of indices $i\ge k$ where the first $k-1$ successive distances of representatives are each below $2^{1-j}$ for the corresponding $j$. These sets are large and decreasing. At $i$ choose the representative of $U^k$ for the largest applicable $k$. For $i\in I_m$ its distance to $U^m_i$ is at most $\sum_{j\ge m}2^{1-j}$. This proves convergence. In particular every increasing or decreasing sequence converges, by monotonicity of its dimensions.

If $U,W$ are complementary in the quotient, their finite representatives overlap in $o(n_i)$ dimensions and miss $o(n_i)$ dimensions. Trim the overlap from one subspace and extend the sum to the full space. The projections onto $U$ along $W$ so obtained define a unique element of $\mathcal R$. Indeed any two choices agree on the intersections of their respective ranges and of their respective kernels, which together span all but $o(n_i)$ dimensions. A matrix preserving both $U$ and $W$ commutes with the projection. Its two off-diagonal blocks have rank $o(n_i)$ since, for example, the projection of $TU_i$ modulo $U_i$ has dimension $\dim(TU_i+U_i)-\dim U_i$.

The same trimming argument works for any fixed finite direct sum. One may trim each summand against the preceding sum and then complete the last summand. For invariant summands, retaining only the diagonal blocks of a matrix costs rank $o(n_i)$. All polynomial relations restrict to these blocks. A block coming from an invertible operator has nullity $o(n_i)$, by the rank bound for the change. Throughout the proof the denominator for all block dimensions and errors is the original $n_i$.

### A limiting primary decomposition

For $p\in K[x,y]$ and $P=p(A,B)$ put

$$
E_p=\lim_{j\to\infty}\ker P^j,\qquad
F_p=\lim_{j\to\infty}\operatorname{im}P^j .
$$

These subspaces are complementary. Their dimensions add to one by rank-nullity. For fixed $a,b\ge1$, writing $d_j=|\ker P^j|$, we have

$$
|\ker P^a\cap\operatorname{im}P^b|=d_{a+b}-d_b .
$$

Indeed $P^b$ maps $\ker P^{a+b}$ onto this intersection with kernel $\ker P^b$ at every index. Letting $b$ tend to infinity first and then $a$ proves $|E_p\cap F_p|=0$.

Every $T$ commuting with $P$ in $\mathcal R$ preserves $\ker P^j$ and $\operatorname{im}P^j$ for fixed $j$. For the kernel, $P^j T$ vanishes on it up to a rank $o(n_i)$ error, and for the image use $TP^j=P^jT$. Continuity gives invariance of both limits. Thus the projection $e_p$ onto $E_p$ along $F_p$ commutes with every such $T$. In particular it commutes with $A,B$ and every $q(A,B)$. Applying the same observation to $q$ shows that all the $e_p$ commute with each other.

We record how to use these projections. A projection here and below is represented by actual projections after changes of rank $o(n_i)$. More generally any idempotent in $\mathcal R$ has such representatives, since a representative $Q_i$ acts idempotently on the invariant subspace $\ker(Q_i^2-Q_i)$ of codimension $o(n_i)$, and can be given value zero on a complement. The product of commuting projections is a projection onto the intersection of their ranges. Its image lies in both ranges, and it acts as the identity on their intersection. These assertions follow by restricting the identities to the relevant subspaces, with errors of rank $o(n_i)$.

In a family of commuting projections annihilating one another in pairs, every finite sum is a projection onto the direct sum of the corresponding ranges. Directness follows by applying each projection to separate its summand from the others. Hence at most countably many ranges have positive dimension, since the dimensions of any finite selection sum to at most one. Enumerate the nonzero ranges. The increasing finite sums of ranges and the decreasing intersections of the corresponding kernels converge to complementary subspaces by continuity of sum and intersection. A matrix commuting with all the projections preserves both limits. We can therefore remove the entire family and continue on the common complement. Truncating the family later leaves a complementary tail whose dimension is the sum of the omitted dimensions.

## 3. The three types of summands

First take the products $e_u e_v$ for all monic irreducibles $u\in K[x]$, $v\in K[y]$. For distinct pairs these projections annihilate one another. Indeed powers of distinct monic univariate irreducibles are relatively prime, and a Bézout identity shows their evaluated kernels have zero intersection. Passing to the limits proves the assertion. Call the ranges $E_u\cap E_v$ the **point summands**. Let $R$ be their common complement, the intersection of the kernels of the product projections.

We claim that on $R$, for distinct nonassociate irreducibles $p,q\in K[x,y]$, the projections $e_p,e_q$ have disjoint ranges. For every $a,b\ge1$, the ideal $(p^a,q^b)$ contains both a nonzero polynomial in $x$ alone and a nonzero polynomial in $y$ alone. In $K(x)[y]$ the two generators are coprime by Gauss's lemma, with factors in $K[x]$ becoming units. Clear denominators in a Bézout identity, and interchange $x,y$ for the other assertion.

For clarity, let $W$ be killed both by $f(A)$ and by $g(B)$ for nonzero univariate $f,g$. A nonzero constant among them forces $W=0$. Otherwise factor $f$ and $g$ into powers of distinct irreducibles. By Bézout there are identities

$$
1=\sum_{u} a_u(x)\frac{f(x)}{u(x)^{m_u}},\qquad
1=\sum_{v} b_v(y)\frac{g(y)}{v(y)^{n_v}},
$$

where $m_u,n_v$ are the respective multiplicities. Evaluating the product of these identities at $A,B$ expresses the identity operator as a sum. The $(u,v)$ term maps $W$ into $\ker u(A)^{m_u}\cap\ker v(B)^{n_v}$, since multiplying it by either indicated power brings in $f(A)$ or $g(B)$ and the factors commute in $\mathcal R$. Hence $W$ is contained in a finite sum of point summands. Apply this argument to $\ker p(A,B)^a\cap\ker q(A,B)^b$ using the two univariate polynomials in the ideal above. Its intersection with $R$ is zero for every $a,b$. Taking limits proves the claim.

All $e_p$ preserve $R$ and commute with its projection, by the construction of the common complement. On $R$ split off the nonzero ranges of the $e_p$, one per associate class. Call the spaces $R\cap E_p$ the **curve summands**. Write $U$ for the final common complement inside $R$.

The decomposition has the following properties.

1. Each point summand is exhausted in dimension by $\ker u(A)^J\cap\ker v(B)^J$ as $J$ increases.
2. On a curve summand $R\cap E_p$, the kernels of $p(A,B)^J$ restricted to that summand exhaust it in dimension. Every polynomial coprime to $p$ acts there with kernel of dimension zero.
3. On $U$ every nonzero polynomial acts with kernel of dimension zero.

The exhaustion statements follow by continuity of intersection. For the injectivity statements, the kernel of an irreducible factor lies in its primary space. A product of finitely many operators with kernel of dimension zero on an invariant summand also has kernel of dimension zero there, by the subadditivity of nullity for products of square matrices. This proves the assertions by factorization over $K$.

For a fixed tolerance we retain finitely many point and curve summands and $U$, and put all other summands into a tail of arbitrarily small dimension. As in Section 2, we now take exact finite direct sums and diagonal blocks. On each retained block we again write $A_i,B_i$ for the compressed matrices. Any kernel dimension asserted for a restriction agrees with the ultralimit for these blocks because replacing a matrix by its block diagonal part costs rank $o(n_i)$.

## 4. Point summands

On a point summand fix $J\ge2$ and take the subspace

$$
W=\ker u(A)^J\cap\ker v(B)^J
$$

inside it. This is invariant in the limit. Compress to representatives $W_i$ using arbitrary complements. The off-diagonal blocks **from** $W_i$ have rank $o(n_i)$, which ensures all polynomial identities on $W$ hold for the compressed matrices modulo rank $o(n_i)$. Indeed each fixed product applied to $W_i$ changes by rank $o(n_i)$ on inserting these projections after each factor. The columns on the complement will be charged in full.

Choose monic lifts $u_i,v_i$ of the same degrees. The algebra

$$
\mathcal A_i=F_i[x,y]/(u_i(x)^J,v_i(y)^J)
$$

has the fixed rectangular basis of monomials with exponents below $J\deg u,J\deg v$, respectively. Sending these monomials to their ordered evaluations on the compressed matrices defines a unital linear map $\rho_i$ to $\operatorname{End}(W_i)$. It takes $x,y$ to the compressed matrices. For every pair of basis monomials $a,b$, the map

$$
\rho_i(a)\rho_i(b)-\rho_i(ab)
$$

has rank $o(n_i)$. In fact reordering the product and reducing by the two monic equations gives this identity in the rank quotient. Reduction uses only finitely many field operations for these fixed degrees.

The common kernel $W_i^0$ of all these errors has codimension $o(n_i)$ in $W_i$. By bilinearity the agreements hold there for every $a,b\in\mathcal A_i$. This kernel is invariant because for $w\in W_i^0$ and $a,b,c\in\mathcal A_i$,

$$
\rho_i(a)\rho_i(b)\rho_i(c)w
=\rho_i(a)\rho_i(bc)w
=\rho_i(abc)w
=\rho_i(ab)\rho_i(c)w .
$$

We thus have an exact representation on $W_i^0$. If the original $A_i$ are invertible, the case $u=x$ has zero summand, and otherwise $u_i(0)\ne0$ on a large set. Then $x$ is a unit in $\mathcal A_i$. The corresponding statement holds for $B_i$ and $y$. Retain the representation on $W_i^0$ and use identity maps on a complement. The cost for each operator is at most the dimension omitted by truncating at $J$, plus $o(n_i)$.

## 5. Independent arrays

The following is the local linear dependence bound of [Meshulam and Šemrl, Corollary 2.3](https://msp.org/pjm/2002/203-2/pjm-v203-n2-p10-p.pdf#page=7) in the form needed here.

**Lemma 2.** Let $T_1,\ldots,T_m\colon V\to Z$ be linear maps between finite-dimensional spaces over any field. If every nonzero coefficient vector gives a combination of rank at least $m$, then some $v\in V$ has $T_1v,\ldots,T_mv$ independent.

**Proof.** Over a field of order $q$, the fraction of $V$ in the union of the kernels of the combinations is at most

$$
\frac{q^m-1}{q-1}q^{-m}<1,
$$

by counting coefficient vectors up to a common nonzero factor. Over an infinite field choose $v$ maximizing the dimension $r$ of the span of its images. If $r<m$, renumber to make the first $r$ images independent and take a nontrivial combination $T$ with $Tv=0$. For any $w$ the polynomial

$$
T_1(v+tw)\wedge\cdots\wedge T_r(v+tw)\wedge T(v+tw)
$$

vanishes for all $t$. Its linear coefficient forces $Tw$ into the span of the first $r$ images at $v$. This contradicts the rank hypothesis. The same argument for $r=0$ says $Tw=0$. $\square$

We will use two consequences of the limit construction. First, for a fixed finite list of monomials on a summand where every nontrivial $K$-linear combination is injective in the limit, the maximum nullity among all nontrivial combinations over $F_i$ is $o(n_i)$. Otherwise select maximizing coefficients at the finite indices and normalize the first nonzero entry to one. On a large set the position of that entry is fixed, giving a nonzero coefficient vector over $K$ contradicting injectivity. Second, requiring any fixed finite list of identities valid in the rank quotient on a generator $v$ costs only $o(n_i)$ dimensions of possible generators. This restriction is made once per block, independently of how many arrays we select.

### The summand $U$

Fix $L\ge1$ and $\eta>0$. Use the $L^2$ monomials $A_i^a B_i^b$ with $0\le a,b<L$. Restrict the generators to the common kernel of the errors in the identities

$$
B_i A_i^a B_i^b v=A_i^a B_i^{b+1}v
$$

for these indices. If $H$ is the span of the arrays already selected and at least $\eta n_i$ dimensions of the block remain outside $H$, each nontrivial combination, restricted to the allowed generators and projected modulo $H$, has rank at least $\eta n_i-o(n_i)$. The error term is uniform in $H$ by the preceding two observations. For a large set of indices this exceeds $L^2$. By Lemma 2 we may add an entire array independent modulo $H$. Continuing until fewer than $\eta n_i$ dimensions remain proves the desired packing at every such index.

On each selected array let the replacements shift the two indices cyclically. They commute and are invertible. Each agrees with the original on all but one boundary line, so its rank cost on the array is at most $L$ out of $L^2$. Use identities on a complement.

## 6. Curve summands

Fix a curve summand associated to $p$. Interchange the two variables and the corresponding operators if necessary so that $d=\deg_y p>0$. Write

$$
p(x,y)=\sum_{b=0}^d p_b(x)y^b,\qquad h=p_d,\qquad c=p_0,\qquad
D_p=1+\max_{p_b\ne0}\deg p_b .
$$

If $c=0$, irreducibility makes $p$ an associate of $y$, which is impossible on a nonzero summand when the second input is required to be invertible. We allow $c=0$ in all other cases.

Use lifts $p_i$ with the same monomials on a large set of indices and set $P_i=p_i(A_i,B_i)$. Fix $J\ge1$ and define actual finite-dimensional spaces

$$
M_j=\ker P_i^j,\qquad C_j=P_i^{j-1} M_j,\qquad 1\le j\le J,\qquad M_0=0 .
$$

Then $C_{j+1}\subseteq C_j$ and $\dim C_j=\dim M_j-\dim M_{j-1}$. Choose $J$ large enough that the normalized dimension of the summand outside $M_J$ has arbitrarily small ultralimit.

### Packing the bottoms of the chains

Fix $\eta>0$ and an integer $L>\max\{D_p,2D_p-2\}$. Temporarily suppress the index $i$ on the field, operators and polynomials. At stage $j$, from $J$ down to 1, we seek generators $v\in M_j$ giving arrays of bottom vectors

$$
A^aB^bP^{j-1}v,\qquad 0\le a<L,\quad 0\le b<d.
$$

For all stages impose the following bounded word agreements on the generators. Every word in $A,B$ of length at most

$$
T=2J\deg p+L+2D_p+2d+2
$$

must have the same value on $v$ as its ordered version with all $A$'s first. Here $\deg p$ is total degree. Each adjacent interchange changes a word by a map of rank at most $\operatorname{rank}(AB-BA)$. Thus for the subspace $W$ of all allowed generators,

$$
\operatorname{codim} W\le 2^{T+1}T^2 \operatorname{rank}(AB-BA)=o(n_i).
$$

In particular for $v\in W\cap M_j$ the displayed bottom vectors lie in $C_j$. Indeed $P^{j-1}$ can be moved to the front and $P^j A^aB^b v=A^aB^b P^jv=0$. This is an exact assertion at each index.

Maintain the span $H$ of **all** bottom vectors chosen so far. At stage $j$ it is contained in $C_j$ by the decreasing chain. The image $P^{j-1}(W\cap M_j)$ has codimension at most $\operatorname{codim}W$ in $C_j$. Each nonzero combination of the $Ld$ monomials $x^a y^b$ has $y$-degree less than $d$ and is coprime to $p$ over $K$. By Section 3 and the uniform nullity argument of Section 5, at the finite indices the maximum nullity $\nu_i$ of these combinations on the summand is $o(n_i)$. Irreducibility of the coordinate lifts is unnecessary.

Consequently every nontrivial combination of the bottom maps on $W\cap M_j$, followed by the projection modulo $H$, has rank at least

$$
\dim C_j-\dim H-\operatorname{codim}W-\nu_i .
$$

On a large set of indices, whenever $\dim C_j-\dim H\ge\eta n_i$ this bound is at least $Ld$. Lemma 2 adds one more array independent modulo $H$. At the end of stage $j$ the cumulative bottom span $H_j$ therefore satisfies

$$
\dim H_j\ge\dim C_j-\eta n_i .
$$

Only the fixed parameters $J,L,\eta,p$ enter the bounds on the large set of indices. In particular the same estimates justify every addition in the packing.

Lift every array selected at stage $j$ to the full family

$$
A^aB^bP^e v,\qquad 0\le a<L,\quad 0\le b<d,\quad 0\le e<j .
$$

These vectors are independent across the entire packing. In a nonzero dependence take the greatest height $m=j-e$ of a term with nonzero coefficient. Apply $P^{m-1}$ to the relation. The word agreements let us commute this power through the monomials. Terms of smaller height vanish and each term at height $m$ gives its own bottom vector, with no two of these terms giving the same indexed bottom. This contradicts joint independence. The same agreements show the lifted vectors lie in $M_J$.

An array selected at stage $j$ contributes $Ld$ to each of $\dim H_j,\dim H_{j-1},\ldots,\dim H_1$. Hence the total lifted dimension is exactly

$$
\sum_{j=1}^J\dim H_j\ \ge\ \dim M_J-J\eta n_i .
$$

### Closing each array

Let $q=hc$ if $c\ne0$ and $q=h$ otherwise, in the actual coordinate field $F$. Choose the monic degree $L$ polynomial

$$
g(x)=1+x^{L-\deg q}\,q(x)/\operatorname{lc}(q).
$$

Since $L>\deg q$, the classes of $x,h$ and, if nonzero, $c$ are units modulo $g$. On the array of height $j$ identify the selected vectors with the residue classes of $x^a y^b p^e$ in

$$
F[x,y]/(g(x),p(x,y)^j).
$$

These classes form a basis. Over $F[x]/(g)$ the divisor $p^j$ has invertible leading coefficient in $y$, so division gives a free module with basis $1,y,\ldots,y^{dj-1}$. Replacing these powers by $y^b p^e$ in order of increasing $b+de$ gives a triangular change of basis whose diagonal entries $h^e$ are invertible. Finally $1,x,\ldots,x^{L-1}$ give a basis of the coefficient ring over $F$.

Use multiplication by $x,y$ for the replacements. They commute. Multiplication by $x$ is invertible, as is multiplication by $y$ when required, since then the constant coefficient $c^j$ of $p^j$ is invertible modulo $g$.

Multiplication by $x$ agrees with the original operator on the basis vectors with $a<L-1$. Multiplication by $y$ agrees for $b<d-1$, by the word agreements on the generator. At $b=d-1$ it also agrees on the vectors corresponding to

$$
h(x)x^a y^{d-1}p^e,\qquad 0\le a<L-D_p,\quad 0\le e<j .
$$

To see this, apply

$$
h(x)y^d=p(x,y)-\sum_{b<d}p_b(x)y^b.
$$

Neither the input nor the resulting expression needs reduction modulo $g$, since all $x$-degrees in the coefficients of the basis terms are less than $L$. When $e=j-1$ the term with $p^j$ vanishes both in the quotient and on the generator. All word reorderings in these equalities have length at most $T$, including after expansion of the powers of $P$. The displayed vectors are independent in their last rows since multiplication by $h$ is a unit modulo $g$.

The respective rank costs on this $Ldj$-dimensional array are thus at most $dj$ and $jD_p$. This argument compares the two maps on a subspace of the actual ambient space, so it also accounts for any part of an original image outside the array. Put identities on the unfilled complement.

### Combining the estimates

Use a fixed finite truncation as in Section 3. Let $\tau$ be the normalized dimension of the aggregate tail in the limit. Let $\alpha$ be the sum of the limiting normalized dimensions missed by the chosen $J$'s in the point and curve summands. Write $J_p,L_p,\eta_p$ for the respective curve parameters, and $L_0,\eta_0$ for the parameters on $U$. The rank of the difference on a direct sum of domains is at most the sum of the ranks of the restrictions. Consequently the ultralimit of the maximum of the two normalized changes is at most

$$
\tau+\alpha+\eta_0+\sum_p J_p\eta_p+
\max\left\{\frac{1}{L_0},\,
\max_p\frac{\max\{1,D_p/d_p\}}{L_p}\right\},
\qquad d_p=\deg_y p .
$$

The sums and maxima over $p$ use only the retained curves and an empty maximum contributes zero. The boundary fractions enter by a maximum because the total dimension of the arrays is at most $n_i$. All terms arising from finitely many limiting identities and off-diagonal errors have zero ultralimit.

First arrange $\tau<\varepsilon/5$, then $\alpha<\varepsilon/5$, then choose lengths making the maximum less than $\varepsilon/5$, and finally choose tolerances with $\eta_0+\sum_p J_p\eta_p<\varepsilon/5$. All these choices are finite before returning to the indices. On a large set the constructions give actual commuting pairs with the required invertibilities. Elsewhere one can take two identity matrices. The bound is strictly below $\varepsilon$, contradicting the counterexamples. This proves Theorem 1, including its independence of the field. $\square$

## 7. A lower bound on the necessary change

For every field and every positive integer $m$ there are permutation matrices of size $n=8m^2$ with defect $\delta_m=1/(4m^2)$ for which every commuting pair of matrices satisfies

$$
\max\{d_n(A,A'),d_n(B,B')\}\ge\frac{1}{16m}
=\frac18\sqrt{\delta_m}.
$$

Use a basis indexed by $(a,b,s)$ with $a,b$ taken modulo $2m$ and $s$ modulo two. Let $B$ increase $b$ by one. Let $A$ increase $a$ by one and additionally flip $s$ when $a=2m-1$ and $0\le b<m$. The maps $AB$ and $BA$ disagree precisely on the two pairs of basis vectors at $a=2m-1$ and $b\in\{m-1,2m-1\}$. On each pair the difference of the two maps has rank one, also in characteristic two. The images for different pairs are supported on disjoint pairs, giving rank two in total.

For $A^mB^m$ and $B^mA^m$ the disagreement occurs precisely at $m\le a<2m$ and every $b$. The interval of $m$ horizontal steps then crosses the wrap once, and the two possible vertical coordinates differ by $m$. The rank of the difference is $2m^2$, giving normalized distance $1/4$. If the two changes of the original matrices have normalized rank at most $\rho$, telescoping powers and using the rank inequality for products gives

$$
\tfrac14=d_n(A^mB^m,B^mA^m)
\le d_n(A^mB^m,A'^mB'^m)+d_n(B'^mA'^m,B^mA^m)
\le 4m\rho
$$

whenever $A'B'=B'A'$. This proves the claim. For the separate question of stability rates for permutations in Hamming distance, see [Becker and Mosheiff](https://arxiv.org/abs/1811.00578).

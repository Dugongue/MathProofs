# Hall subgroups, normal cores and compatible complements by signed selection

Let $G$ be a finite solvable group with an ordered generating list, unique element encodings padded to $b$ bits, recognized domain and efficient group operations. Charge the bound $b$ and the list length. The statements hold also relative to the operations. Specify a prime set $\pi$ by a list or by a test on the prime divisors of $|G|$. Write $\pi'$ for its complement among those divisors. A Hall $\pi$-subgroup has order $|G|_\pi$, the product of the full prime powers of $|G|$ belonging to $\pi$.

Call a polynomial-length output available when each bit is a sum of polynomial-time signs over polynomial-length witnesses and is exactly zero or one on all promised inputs. We use the signed coordinate and coset procedures of [Group-structured witnesses and canonical coset representatives, Sections 1–3](groupy.md). In particular available outputs can be fed into a polynomial-time calculation with adaptive calls to a fixed collection of available tests. Guess the transcript and multiply independent factors for correct bit answers, using one minus the signed sum for a claimed zero. For the first wrong bit all contributions cancel, independently of the later computation. All data and loops are capped by polynomial bounds, with fixed padding and private witnesses.

**Theorem.** The following outputs are available, with no bound on derived length or on the prime divisors.

1. Generators for a Hall $\pi$-subgroup and for the largest normal $\pi$-subgroup $O_\pi(G)$.
2. A Hall $\pi$-subgroup projecting onto a prescribed Hall $\pi$-subgroup of a quotient by a supplied normal subgroup. One can also obtain lifts in the chosen subgroup of prescribed elements of the quotient Hall subgroup. If the kernel has $\pi'$-order, these lifts give a homomorphic section over the prescribed subgroup.
3. Generators of normalizers, centralizers, and a simultaneous conjugator between prescribed tuples of generated subgroups or elements when one exists, together with an existence bit.

In particular let $N=O_\pi(G)$ and suppose $G/N$ has a normal Hall $\pi'$-subgroup. One may find a Hall $\pi'$-subgroup $L$ of $G$, its normalizer $E$, a Hall $\pi$-subgroup $U_0$ of $E$, and a Hall $\pi$-subgroup $U$ of $G$ with
$$
 R=NL\trianglelefteq G,\qquad
 E=L\rtimes U_0,\qquad
 G=NE,\qquad U=NU_0,\qquad U\cap E=U_0.
$$
Moreover
$$
 N\cap E=C_N(L)\le U_0,\qquad
 U_0/C_N(L)\simeq G/R,\qquad
 U/N\simeq G/R .
$$
The existence hypothesis on $G/N$ can itself be tested. Any isomorphism between groups equipped with these choices for the same prime partition can be adjusted by conjugation in the target $R$ to carry all the choices to their counterparts. This adjustment fixes the induced comparison on $G/R$.

## 1. Uniform coordinates for successive sections

For a generated solvable group the coordinate procedure supplies a prime-index subnormal series with unique product words, the derived boundaries, the order, and tests for membership in generated subgroups. Write power and conjugation relations by expressing powers at the relative prime orders and conjugates of later generators in the appropriate tails. This is a presentation. From the bottom up each tail in the presented group has at most the advertised order, since conjugation into a finite tail normalizes it and the power relation bounds the next index. The original group attains the bound. The presentation has polynomial length with binary powers.

Whenever $A\trianglelefteq B\le G$ are given by generators in $G$, use the same procedure on $B$ and clear subgroup pivots for $A$ to represent $B/A$. Products there are products of representatives followed by clearing. This gives a recognized quotient model and preferred lifts, including for subgroups in this quotient. For abelian sections, abelianize the resulting presentation and use Smith reduction with transformations to get cyclic coordinates in both directions. See [Kannan and Bachem](https://doi.org/10.1137/0208040). All abelian equations below use these coordinates. A system $Mx=c$ with diagonal output moduli $D$ is solved as the integer system $Mx-Dy=c$ and a fixed solution is reduced modulo the input orders. A solution can alternatively be selected by the coset procedure in the additive group of unknowns.

For subgroups of a section one can always return to the original group by adjoining the lower subgroup generators to lifts. Every list may be shortened by retaining only generators enlarging the generated subgroup, at most $b+1$ times. Thus each subsequent call about a section takes as input explicit lists in $G$ and a fixed model for section arithmetic. In particular no operation table in this construction depends on a chain of previous quotient implementations.

## 2. Lifting a Hall subgroup

Take a normal series from $G$ down to $1$ by refining each successive derived factor into its $\pi$ and $\pi'$ parts. These parts are characteristic in their abelian factor. Lift generators in the coordinates of Section 1 and omit repetitions. There are at most $b+1$ strict inclusions and every layer is abelian.

Start in the trivial quotient. At a step let $A$ denote the new abelian kernel and $J$ the Hall $\pi$-subgroup already selected in the preceding quotient. Write $Y$ for its full inverse image in the new quotient. If $A$ has $\pi$-order, take $Y$. Otherwise choose a complement to $A$ in $Y$. In both cases the order is the full $\pi$-part of the new quotient order, and the subgroup projects onto $J$.

Here are existence, conjugacy and selection details for the complement step. The action of $J$ on $A$ is well-defined by conjugation. In a section of $Y\to J$ let $f(g,h)\in A$ be the additive factor set, with the kernel factor placed on the left. Associativity gives
$$
 f(g,h)+f(gh,t)=g f(h,t)+f(g,ht).
$$
Multiplication by $|J|$ on $A$ is invertible. Averaging over $t$ therefore gives $f(g,h)=z(g)+g z(h)-z(gh)$ for $z(g)$ the average of $f(g,t)$. Subtracting $z$ from the section gives a complement. Two such sections differ by a crossed homomorphism $u(gh)=u(g)+g u(h)$. Averaging over $h$ gives $u(g)=w-gw$, so the complements are conjugate by an element of $A$.

The averages prove existence only. For selection use the short presentation of $J$ and arbitrary preferred lifts $y_i$ of its presentation generators. Look for replacements $a_i y_i$ with $a_i\in A$. For any word in the generators the value has the form $L(a)y$ where $y$ is the original value and $L$ is additive. Products of words with constants $y,y'$ and corrections $L,L'$ have correction $L+y\cdot L'$, and inversion gives $-y^{-1}\cdot L$. This proves the assertion for straight-line words as well. Relator constants lie in $A$, so imposing every relation gives a consistent affine additive system. Evaluate on zero and the cyclic generators of the input module to obtain its coefficients. The selected solution gives a homomorphism right inverse to the projection, whose image is the desired complement. Its generator images can be evaluated on any prescribed quotient words.

This construction also proves conjugacy of Hall subgroups in a solvable group. Under any quotient a Hall subgroup projects to a Hall subgroup, since its projected index divides the original index. Align the images in the preceding quotient by induction and lift the conjugator. In a layer of $\pi$-order the Hall subgroups are then identical by order. In a layer of $\pi'$-order the complement conjugacy just proved finishes the step.

For a prescribed Hall subgroup in $G/A$ with $A$ now any supplied normal subgroup, take a Hall $\pi$-subgroup of its full preimage. This is Hall in $G$ and its image is the prescribed subgroup by order. A lift of any given image element in this Hall subgroup is selected by clearing the intersection with $A$, or by testing the specified fibre as a coset. For $\pi'$-kernel the projection on the chosen Hall subgroup is an isomorphism. Preassigned lifts need not be mutually compatible. For a $\pi'$-kernel the existence of a complement realizing a prescribed list of lifts is also decidable by the simultaneous test below.

## 3. The normal core and conjugators

For generated subgroups $A_i,B_i$ of $G$, testing $gA_i g^{-1}=B_i$ uses membership on conjugated generators and equality of orders. If there is a common conjugator, the set of all of them is one translate of the intersection of the source normalizers. Conditions $g x_j g^{-1}=y_j$ work identically with centralizers. The signed coset selector consequently gives the claimed comparison and existence bit. Normalizers and centralizers themselves have membership tests of this form. Requiring the conjugator to lie in a specified generated subgroup, or even in a specified coset, preserves the empty-or-coset property. Similarly an intersection of listed generated subgroups has an element test and hence available generators.

In particular, for a prescribed quotient Hall subgroup and $\pi'$-kernel $A$, let $P$ be one chosen complement in the preimage and let $x_i$ be its unique lifts of the prescribed quotient elements. Check the proposed replacements $y_i$ have the required projections. All complements are conjugate by elements of $A$, since a conjugator in the preimage factors as $a x$ with $a\in A$ and $x\in P$ by Hall conjugacy and the complement property. Thus it suffices to find a simultaneous conjugator from $(x_i)$ to $(y_i)$ in $A$. Its conjugate of $P$ realizes the requested lifts.

For $P$ a selected Hall $\pi$-subgroup put $P_0=P$ and iterate
$$
 P_{i+1}=P_i\cap\bigcap_{s\in S}sP_i s^{-1}
$$
for the supplied generators $S$ of $G$. Use the intersection operation and store the new generating list. Equality gives normality since each containment between a group and its conjugate is then equality by order. Each strict step at least halves the order. Every normal $\pi$-subgroup lies in $P$ because its product with $P$ is a $\pi$-subgroup, and it remains in every intersection. Thus the terminal result is $O_\pi(G)$.

Two consequences cost polynomially many further calls of fixed depth. The product of $O_{\{r\}}(G)$ over the prime divisors $r$ is the Fitting subgroup. Distinct factors commute since their commutators lie in their intersection, and every nilpotent normal subgroup has characteristic Sylow factors. Also the smallest normal subgroup with $\pi$-group quotient is the normal closure of any Hall $\pi'$-subgroup. Every such quotient kills the chosen subgroup, and the index of its normal closure divides the index of the subgroup. Obtain this closure by adjoining conjugates of the current generators by the original generators and compressing until the order stabilizes. Both operations apply to any section $B/A$ in the coordinates of Section 1. Thus even successive normal series built by these operations can be returned one layer at a time when a strict change occurs, always retaining the preimages as actual generator lists in $G$.

## 4. The compatible configuration

Compute $N$ as above and choose a Hall $\pi'$-subgroup $L$ of $G$. Its image in $G/N$ is Hall and hence coincides with the normal Hall subgroup when that exists. Conversely $R=NL$ is normal exactly when its image is normal, so normality of $R$ tests the hypothesis. The map $L\to R/N$ is an isomorphism.

For $g\in G$, the subgroup $gLg^{-1}$ is a Hall $\pi'$-subgroup of $R$. It is conjugate to $L$ by an element of $R$ by Section 2. Because $R=NL$, conjugation of $L$ by an element of $R$ can be realized by an element of $N$. Thus $G=NE$ for $E=N_G(L)$. Also $N\cap E=C_N(L)$ because for $x\in N\cap E$ the commutators with $L$ lie in $N\cap L=1$.

Find a Hall $\pi$-subgroup $U_0$ of $E$. The normal Hall $\pi'$-subgroup $L$ of $E$ gives $E=L\rtimes U_0$. The normal $\pi$-subgroup $N\cap E$ is contained in $U_0$. Therefore $U=NU_0$ is a $\pi$-subgroup, $U\cap E=(N\cap E)U_0=U_0$, and $G=UL$ with $U\cap L=1$. The two quotient isomorphisms in the theorem follow immediately. In particular one may lift a prescribed list of elements of $G/R$ into $U_0$ by the fibre test of Section 2, and lift an element of $G/N$ into $E$ by the analogous test. The former quotient need not split inside $U_0$.

For an isomorphism to a second such group, use primes on the letters for its target data. It carries $N$ to $N'$ and $R$ to $R'$ by uniqueness. First conjugate its image of $L$ to $L'$ by an element of $N'$. The adjusted isomorphism now carries $E$ to $E'$. Its image of $U_0$ is conjugate to $U'_0$ in $E'$ and the conjugation can be performed by an element of $L'$ since $E'=L'U'_0$. It then also carries $U$ to $U'$. Both adjustments act trivially modulo $R'$. The conjugators are available by Section 3 when the comparison is supplied on generators. Their images on other elements use the shared construction words and product coordinates. The choices are canonical for the fixed encodings and ordered input data only. Their compatibility under isomorphisms is up to these inner adjustments.

## 5. Depth of the signed construction

There are polynomially many Hall lifts, normal core intersections and normalizer calculations. Each is a call to a fixed signed procedure on explicit subgroup lists in the original group. The Hall procedure uses the coordinate procedure on individual sections and ordinary additive operations. It does not invoke a Hall procedure as a subroutine on the preceding quotient. Similarly a core intersection tests membership using the current stored lists. It does not test membership by recursively calling all earlier intersections. All section data can be flattened as in Section 1, and each complete call has a fixed signed nesting depth independent of the derived length.

In a deterministic outer execution guess the successive output bits of these calls with a fresh signed correctness factor per bit, using the transcript rule in the opening paragraph. Thus the lengths add over the polynomially many stages. All explicit group orders have at most $b+1$ bits, abelian arrays and presentations have polynomial length and powering uses binary exponents. No step enumerates the elements of the quotient being lifted. This proves the uniform bound.

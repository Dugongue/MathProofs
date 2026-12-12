# Square-root search for cubic and alternating forms at fixed field size

**Research draft.** Put $V=k^n$ over a fixed field $k=\mathbb F_q$ and $N=(q^n-1)/(q-1)$. Consider equivalence under one invertible change of variables. The source is uniform on homogeneous cubic polynomials, alternating trilinear forms or symmetric trilinear forms. Equality of polynomials means equality of coefficients.

**Theorem.** Except on an invariant set of source probability $q^{-\Omega(n)}$, against any target all changes of variables can be listed in randomized time
$$
                             \sqrt N\,\operatorname{poly}_q(n)
$$
with failure probability at most $q^{-n}$. Every reported map is verified. The same source guarantee admits a deterministic algorithm in $q^{n/2+O_q(n^{2/3})}$ time, proved in §6 by generating the samples from restrictions of the input itself. Both bounds allow adversarial presentations of the uniform source.

We give deterministic polynomial-time records at projective points. On typical sources a positive fraction have successful records. The constants depend on $q$ and can be very small. [Narayanan, Qiao and Tang, §1](https://csrc.nist.gov/csrc/media/Events/2024/fifth-pqc-standardization-conference/documents/papers/finding-isomorphisms-between-trilinear-forms.pdf#page=5) proposed kernel restrictions as invariants for birthday search on alternating forms. Here we prove a square-root bound at a particular constant kernel dimension and construct the necessary records. The proof does not certify heuristic estimates at other ranks or any practical security level. The exponent is still linear in $n$, leaving [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) open.

## 1. Anchors

For a cubic $f$ take the coefficient of $uvw$ in $f(ux+vy+wz)$ as trilinear polarization $A(x,y,z)$. As in [the cycle construction, §1](../CubicAlternatingAndRectangular/FormOrbits.md), the three multiplicity types of monomials acquire factors $1,2,6$. We need just these invariant laws on $A$.

1. Uniform alternating, including polarization in characteristic two.
2. Uniform symmetric.
3. Uniform symmetric with all-equal entries zero in characteristic three.

In the last law $A(v,v,v)=0$ identically. For cubics the final records and checks always use the original polynomial.

Write $M_x=A(x,-,-)$ and $K_x=\ker M_x$. In law 1 choose $d\in\{20,21\}$ with $d\equiv n-1\bmod 2$. Otherwise take $d=20$. At distinct projective lines with representatives $x,z$ impose
$$
                            A(x,z,-)=0.
                            \tag{1}
$$
Use the following additional requirements.

* In law 1 require $\dim K_x=d+1$. Both matrices descend to alternating forms on $V/\langle x,z\rangle$. Require $M_z$ there to have minimum possible nullity, zero or one according to parity.
* In laws 2 and 3 require $\dim K_x=d$ and $M_z$ nonsingular on $V/kx$. In law 2 require $A(x,x,x)\ne0$. In law 3 require $M_x(x,-)\ne0$.

These properties are projective. In all cases the image of $K_x$ in $W=V/kx$ has dimension $d$, and $M_z$ on $W$ has nullity at most two.

## 2. Many anchors on a single input

A uniform symmetric matrix of size $t$ has nullity $j$ with probability
$$
            {t\brack j}_q q^{-j(2t-j+1)/2}g_{t-j},
       \qquad g_b=\prod_{1\le i\le b,\ i\ \mathrm{odd}}(1-q^{-i}).
$$
Choose the kernel and then a nonsingular form on the quotient. The nonsingularity probability itself satisfies $g_b=(1-q^{-1})g_{b-1}+(q^{-1}-q^{-b})g_{b-2}$ with $g_0=1,g_1=1-q^{-1}$. Indeed split off a nonzero first diagonal pivot or, if zero with nonzero remaining first row, an invertible two-dimensional pivot. The remaining Schur complement is uniform. This proves the product formula. For alternating matrices the same two-dimensional pivot gives
$$
       {t\brack j}_q q^{-j(2t-j-1)/2}h_{t-j},
       \qquad h_{2b}=\prod_{i=1}^b(1-q^{-(2i-1)}),\qquad h_{2b+1}=0 .
$$
For fixed nullity in the allowed parity these probabilities converge to positive limits with error $q^{-\Omega(t)}$ by the product formula for Gaussian coefficients. In the symmetric case there is no parity dependence.

Suppose a bounded number $b$ of initial rows and columns are exposed, and the remaining square block is uniform of the appropriate type. Assume the rectangular block of the initial rows on the remaining coordinates has full row rank. If the initial square block has rank $r$, the nullity has the law in size $t-2b+r$. Indeed split off its nondegenerate $r$-space. The remaining $b-r$ initial coordinates pair independently with the unexposed part. Reduce their cross block to $[I\ 0]$ and split off the invertible doubled block, leaving a uniform trailing submatrix. In the alternating case $r$ is even so parity is unchanged.

For one pair the cost of (1) is $c=n-2$ equations in law 1 and $c=n$ in laws 2 and 3. Given incidence, begin a basis with $x,z$. In law 1 the matrices on $V/\langle x,z\rangle$ are independent uniform alternating with required nullities $d-1$ and the minimum. In laws 2 and 3 the matrices on $V/kz$ and $V/kx$ respectively have required nullities $d-1,0$. They are independent uniform symmetric with just the own-label diagonal prescribed zero in law 3. Expose the row of each matrix at its own label. Its remaining off-diagonal row fails to be nonzero with probability $q^{-n+O(1)}$. In law 2 the additional diagonal test succeeds with probability $1-1/q$. Applying the conditional rank calculation shows that the probability of all rank requirements given (1) is $\pi+O(q^{-\Omega(n)})$ for a positive constant $\pi$ depending on $q$, the law and possibly the parity of $n$.

For two pairs with four independent lines the two incidences kill disjoint unordered triples. Conditional on them, begin a basis with the four labels and expose every entry having at least two indices among them. The four trailing blocks for the four slice matrices are independent uniform. In the respective quotients take all remaining marked positions as the initial rows. Each rectangular block against the unmarked positions has full row rank except at cost $q^{-n+O(1)}$, since for that matrix the entries are independent uniform after its paired label and, in law 1, its own label are removed. Sharing entries between matrices does not affect this union bound. The two nonzero diagonal tests in law 2 are independent of one another and of those blocks. The conditional rank calculation therefore gives joint rank-test probability $\pi^2+O(q^{-\Omega(n)})$.

For the number $Z$ of ordered projective pairs passing the tests,
$$
          \mathbb EZ=N(N-1)q^{-c}(\pi+O(q^{-\Omega(n)}))=\Theta_q(N).
$$
Four independent lines contribute at most $(\mathbb EZ)^2(1+O(q^{-\Omega(n)}))$ to the second moment. For joint span dimension three the two edge products are independent in the symmetric or exterior square. The exterior products have different support planes. Proportional symmetric products would have the same factors up to scaling and exchange by unique factorization. Testing on a complement costs at least $2(n-3)$ equations. For dimension two a single product costs $n-2$ equations. At rank $r$ there are at most $q^{rn+O(1)}$ choices of lines, so these cases contribute at most $q^{n+O(1)}$. Chebyshev's inequality gives $Z=\Omega_q(N)$ except with probability $q^{-\Omega(n)}$. Only a bounded number of pairs per $[x]$ occur since $\dim K_x\le d+1$.

## 3. A stable family of quotient matrices

Fix $x$ and condition on its whole slice. When the conditions on $x$ hold, take any $d$-dimensional space $S_0\subset K_x$ projecting isomorphically to its image $S$ in $W$. All matrices at labels in $S_0$ descend to $W$ by (1). Choose an ordered basis of $S_0$ and write $B_1,\ldots,B_d : W\to W^*$ for the induced matrices. With conditional probability $1-q^{-\Omega(n)}$ the following strict expansion holds simultaneously for every such choice:
$$
                 \dim\sum_i B_i U>\dim U
                 \qquad (0\ne U\subsetneq W).
                 \tag{2}
$$
In fact we prove that for nonzero $U,T\subset W$ with $\dim U+\dim T\ge n-1$, the restriction of the quotient slices to $U\times T$ cannot vanish identically. This also implies joint spanning for $U=W$.

Choose a complement of $kx$ containing $S_0$ to model $W$. The form restricted to this complement still has its original uniform law because its entries are disjoint from the fixed slice entries. Put $b=n-1$, $l=\dim U$, $j=\dim T$, arranging $l\ge j$ by symmetry, so $l\ge b/2$. The number of pairs is at most $16q^{l(b-l)+j(b-j)}\le16q^{2lj}$ by the Gaussian coefficient bound.

Take a basis starting at $S$. Write $t=\dim(T\cap S)$, and let $l'\ge l-d$ be the dimension of the external projection of $U$, meaning its projection outside $S$. In each marked slice the two-external block gives at least $(l'-1)(j-t)/2$ equations. Indeed products of two subspaces of dimensions $a_1,a_2$ in the exterior or symmetric square span dimension at least $(a_1-1)a_2/2$. If their intersection has dimension $h$, bases extending that intersection show that at most $h(h+1)/2$ products are lost. The blocks on different marked labels are disjoint. Restricting the last argument to $T\cap S$ gives further tests without two-external entries. By that same product count the products of $S$ with $T\cap S$ span at least $(d-1)t/2$ dimensions. Testing against the external projection of $U$ adds at least $(d-1)t l'/2$ equations in the one-external blocks. None of these counts uses a forbidden all-equal entry in law 3.

The cost is at least $(d-1)(l-d-1)j/2$, exceeding $2lj$ by $\Omega(n)$ uniformly for large $n$. Sum over dimensions and the bounded number of choices of $S_0$. This proves (2). We did not condition on the rank of the extra slice $M_z$. Thus the expected number of first points failing this expansion estimate is at most $N q^{-\Omega(n)}$, and by Markov and §2 a positive fraction of all points still support pairs passing both requirements except with probability $q^{-\Omega(n)}$.

## 4. Pointed records by linear elimination

Try all actual representatives $x,z$ passing §1, all choices of $S_0$ as above containing $z$, and all ordered bases of it starting with $z$. There are boundedly many per projective first point since $q,d$ are fixed. Thus $B_1$ has kernel $J$ of dimension at most two. Begin with $U_0=S+J$ and try all ordered bases of it extending the given ordered basis of $S$. This is another bounded list.

### Two filtrations

Put $H_{-1}=0$ and recursively set
$$
              H_i=\sum_j B_j U_i,\qquad
              U_{i+1}=B_1^{-1}(H_i),
$$
where the latter is the full preimage. Both sequences increase by inclusion. Moreover $\dim U_{i+1}\ge\dim H_i$ since the kernel dimension of $B_1$ equals the codimension of its image. Under (2) the domain reaches $W$ and the range reaches $W^*$. Require this outcome by explicit testing.

Starting at the ordered basis of $U_0$, there are canonical ordered bases of all successive quotients. Given that of $U_i/U_{i-1}$, with $U_{-1}=0$, apply the ordered matrices to its lifts in fixed order and retain the first independent images modulo $H_{i-1}$. This gives a basis of $H_i/H_{i-1}$ independent of the lifts. For $i\ge1$ the map $B_1$ embeds $U_{i+1}/U_i$ into $H_i/H_{i-1}$ by $B_1^{-1}(H_{i-1})=U_i$.

At the initial step use instead the isomorphism
$$
       U_1/U_0\ \longrightarrow\
                  (H_0\cap\operatorname{im} B_1)/B_1 U_0,
$$
since $J\subseteq U_0$. In all cases choose the basis of the indicated subspace or subquotient by row reduction in the already ordered coordinates. For a quotient first take a row-reduced basis of the denominator and then append the first independent members of a row-reduced basis of the numerator. Pull back the resulting quotient basis by the indicated isomorphism. This gives all the promised ordered graded bases.

### Removing the remaining ambiguity

Choose arbitrary adapted bases lifting the graded bases in domain and range. Write $C_j$ for the matrices in those coordinates. Changes of lifts correspond to
$$
                            R_j=P C_j Q^{-1},
$$
where $P,Q$ are upper block unitriangular relative to the two filtrations, with identity diagonal blocks. In particular $Q$ fixes $U_0$ pointwise in these coordinates. Select the lexicographically least tuple $(R_j)$ in these orbits by scanning each row from left to right, in fixed matrix and row order. Indeed, for the next entry the equation
$$
            (P C_j)_{ab}=(R_j)_{ab}+
                       \sum_{h<b}(R_j)_{ah} Q_{hb}
$$
is linear in the unknowns $P,Q$ and the new entry, since all earlier entries in that row are fixed. Keep each previous equation. A consistent prefix always gives a completion, since any solution $P,Q$ is invertible and defines the entire tuple. Try field elements in fixed order at each step.

Require that at completion the solution $P,Q$ be unique. This is guaranteed by (2). Indeed two solutions give by composition a simultaneous automorphism of all $C_j$ fixing $U_0$ in the domain. Subtracting the identity gives endomorphisms $P',Q'$ satisfying $P'C_j=C_jQ'$ with $Q'$ killing $U_0$. If $Q'\ne0$ its nonzero proper kernel and image have dimensions summing to $b$. Their joint images under the $C_j$ lie in $\ker P'$ and $\operatorname{im} P'$ respectively, impossible by the two strict inequalities (2). If $Q'=0$, joint spanning gives $P'=0$.

The original adapted domain basis multiplied on the right by $Q^{-1}$ is now independent of the lifts and transports exactly with the marked data. Indeed a new pair of adapted bases differs by upper block unitriangular factors, which just reparametrize the minimization. Uniqueness forces the adjusted basis to be the same.

### Lifting back from $W$

In law 2 lift each quotient basis vector uniquely by $M_x$-orthogonality to $x$. In law 3 let $\alpha=M_x(x,-)$, a nonzero functional on $W$. Take the first quotient basis vector on which $\alpha$ is nonzero. Its unique lift $v$ with $M_x(v,v)=0$ is obtained by adding a scalar multiple of $x$, since $M_x(x,x)=0$ and $2\alpha(v)\ne0$. Lift every other basis vector uniquely to be $M_x$-orthogonal to $v$.

In law 1 choose arbitrary lifts and put $\omega=M_x$ on $W$. Changing the section by $\lambda x$, with $\lambda\in W^*$, changes the alternating form on the lifted quotient by $\lambda\wedge\omega$. This map in $\lambda$ is injective since $\omega$ has rank $n-d-1\ge4$ for large $n$. Otherwise the hyperplane $\ker\lambda$ for a nonzero solution would be totally isotropic, forcing rank at most two. Select the lexicographically least lifted coefficient array by successive linear equations as above. It determines unique lifts independently of the initial section.

Prepend $x$ to the lifted basis. Use the coefficient array of the **original** input in this basis as the key, and keep the basis for recovery. All choices were tried or were intrinsic to the marked data. The explicit tests of spanning and uniqueness replace any need to test the subspace inequalities (2). Each point takes $\operatorname{poly}_q(n)$ time even on arbitrary targets. Two equal keys give a verified transporter by matching their bases. Conversely a transporter sends each successful source occurrence to a target occurrence giving that very transporter.

## 5. Search and output

Except with probability $q^{-\Omega(n^2)}$ the stabilizer consists just of scalars whose cubes are one. Here is a count. For each nonscalar $g$ choose a subspace $U$ with $U\cap gU=0$ by successively adjoining pairs $v,gv$ independent modulo $U+gU$. Stop when stuck or when the dimension $j$ of $U$ reaches $\lfloor n/4\rfloor$. Necessarily $j\ge1$. If stuck earlier, $g$ acts as a scalar modulo $U+gU$. Indeed each outside vector has proportional images under the quotient map and its composition with $g$. Adding elements of $U+gU$ to that vector shows that $g(U+gU)$ maps into every line in the quotient and hence to zero, since the quotient has dimension at least two. The induced map preserves every line and so is scalar. Consequently $g$ differs from a scalar by rank at most $2j$, giving at most $q^{1+4nj}$ possibilities by factoring the difference. At the cutoff use the trivial count $q^{n^2}$.

For a fixed $g$ extend bases of $U,gU$ by a complementary list of size $n-2j$. Preservation of the form imposes at least
$$
                           j\binom{n-2j}{2}
$$
independent equations. Evaluate on a basis vector of $U$ and two distinct complementary vectors. The transformed entries all involve a $gU$ coordinate and the original entries are distinct free coordinates without such an index. This proves the claim after summing over $j$. For cubics use preservation of the polarization as necessary and exclude the zero form, already exceptional.

Now take a typical source with this stabilizer and at least $\eta N$ successful points, for some $\eta>0$ depending only on $q$. If a transporter exists, every transporter differs from any one by one of these scalars. On a match report the recovered map and all its multiples by cube roots of one, with direct verification. If no match is seen report the empty set. Empty outputs on missed matches account for the randomized error. An exhaustive baseline scans the entire projective list on each side and compares sorted keys. Section 6 gives the faster deterministic algorithm.

For the randomized version draw $\lceil\sqrt N\rceil$ independent uniform projective points on each side in one trial, process all their records and compare sorted lists. One may sample uniform indices from a power-of-two padded list of length below $2N$, counting unused positions as failures. Before the trial is complete each source draw has probability at least $\eta/4$ of a fresh successful point for sufficiently large $n$. Thus with probability bounded below the source list includes at least $\eta\sqrt N/8$ distinct successful points by a binomial tail bound. Under any one transporter their images are distinct target points. The independent target draws hit at least one of those images with probability bounded below by a positive constant depending on $\eta$. By §4 this gives a match. Repeating $O_q(n)$ independent trials makes the total error at most $q^{-n}$. On nonisomorphic inputs direct verification prevents spurious maps. This proves the randomized bound. $\square$

The same proof gives a time and storage tradeoff. For $1\le S\le\sqrt N$ store $O_q(S)$ sampled source points, enough to give $S$ distinct successful points with probability at least $1/2$, and stream $O(N/S)$ independent target draws. Binary search in the sorted record list suffices. Repetition as before costs $(N/S)\operatorname{poly}_q(n)$ time with $S\operatorname{poly}_q(n)$ working bits in the classical random access model.

## 6. Deterministic square-root exponent from restrictions of the input

**Theorem.** For every fixed $q$, all three problems in §1 have deterministic listing algorithms in
$$
                      q^{n/2+O_q(n^{2/3})}
$$
bit operations, complete against every target on an invariant class of uniform source probability $1-q^{-\Omega(n)}$. The bound is enforced on all inputs. No random bits, advice or oracle are supplied.

The proof uses uniformity of the input to make the collision search deterministic. Each side uses coefficients of its **own** form to specify lists of vectors. For a given pair of presentations of one uniform form, suitable coefficient blocks on the two sides provide independent seeds even after conditioning on many usable anchors. The algorithm tries all the specified blocks. We prove simultaneous success over all presentation pairs, so the argument makes no distributional assumption on the target.

First strengthen §3 slightly. The surplus there is at least
$$
              ((d-1)(l-d-1)/2-2l)j\ge 3n
$$
for all sufficiently large $n$, since $l\ge(n-1)/2$ and $d\ge20$. Summing over dimensions, boundedly many choices of $S_0$ for each point, and at most $N$ points shows that except with probability $q^{-\Omega(n)}$, **every** pair passing §1 can be used for successful records. This conclusion is basis-invariant. For the rest of the probabilistic argument, eligibility will mean just the tests of §1. No conditioning on successful record construction or generic stabilizers is needed.

### Covering planes

Let
$$
           h=20\lceil n^{2/3}\rceil,\qquad
           t=\lceil n/2\rceil+4h,\qquad
           R=\lceil 10n^2/h\rceil .
$$
We work for sufficiently large $n$ that $t<n$. There is a family of at most $n^2q^{4h}$ codimension-$2h$ subspaces $F$ containing every two-dimensional space in some member. Choose any two pivot coordinate positions and fix the first $2h$ other positions. Prescribe these $2h$ coordinates as arbitrary linear combinations of the two pivot coordinates. Every plane admits two pivot positions whose restrictions form a basis of its dual, so is covered.

For each such $F$ let $G_F$ be the set of nonzero vectors $x\in F$ for which some $z\in F$ gives an eligible pair in the sense of §1. This set depends only on the contractions at vectors in $F$. By §2, except on an invariant exceptional event of probability $q^{-\Omega(n)}$, in every presentation a member of this family has
$$
                                  |G_F|\ge q^{n-5h}.
                                  \tag{3}
$$
Indeed at least a positive fraction of all first lines are eligible and each can be put in a covered plane with a partner. Assign each line to one covering member and use the family size. The family need only be used in the proof.

### A two-list calculation

A seed of at most $3n$ field elements specifies an affine map $k^t\to k^n$ with a Toeplitz linear part and a translation. Its matrix entries are $T_{ij}=u_{i-j}$ with $n+t-1$ parameters. For a uniform seed the values at any two distinct arguments are independent uniform vectors. In fact for a nonzero difference vector with first nonzero coordinate $j_0$, the product with the Toeplitz matrix is uniform, since row $i$ has a fresh parameter $u_{i-j_0}$ with nonzero coefficient when rows are exposed in order. The translation is independently uniform.

Fix a set $G$ of size at least $q^{n-5h}$ and an invertible linear map $g$. Use two independent uniform seeds, producing vectors $X_i,Y_j$ at all $M=q^t$ arguments on the two sides. Count indexed hits $X_i\in G$, $Y_j=gX_i$. With $Q=q^n$ their number $C$ satisfies
$$
       \mu=\mathbb E C=M^2 |G|/Q^2,\qquad
       \operatorname{Var} C\le \mu+2M^3 |G|/Q^3 .
$$
Indeed indicators with disjoint index pairs are independent, and two distinct pairs sharing one index have joint probability $|G|/Q^3$. Thus $\mu\ge q^{3h}$ and
$$
                    \Pr(C=0)\le (1+2M/Q)/\mu\le q^{-2h}
$$
for large $n$. This calculation allows repetitions and zero vectors. There is no need to enforce injectivity of either list. 

### Amplification with a short seed

Use a fixed representation of $E=\mathbb F_{q^h}$, constructible in $q^{O(h)}$ operations by enumerating monic polynomials and trial factors. Write $\operatorname{Tr}$ for the trace $E\to k$. Starting at a uniform seed of length $3n$ in each list, take $R-1$ independent increments on each side, each of the form
$$
              (\operatorname{Tr}(\beta\alpha^i))_{0\le i<3n},
                     \qquad \alpha,\beta\text{ independent uniform in }E,
$$
adding componentwise in $k$. Each side thus uses only $B=3n+2h(R-1)$ independent ground symbols. For a nonzero coefficient vector $a\in k^{3n}$ the expectation of a fixed nontrivial additive character of $k$ applied to the dot product with the increment has magnitude at most $3n/q^h$. Indeed the polynomial $\sum_i a_i\alpha^i$ vanishes at fewer than $3n$ field elements. Otherwise uniform $\beta$ makes the trace uniform, since the trace polynomial is nonzero of degree less than $|E|$ and is $k$-linear.

For clarity let $T$ be the transition operator on pairs of seeds, with independent increments on the two sides. Additive characters indexed by the two coefficient vectors form an orthonormal basis under uniform measure, by character orthogonality. They are eigenfunctions of translation averages. The preceding bound on either nontrivial factor proves $\|T-J\|\le3n/q^h$ in this norm, where $J$ averages to a constant. For the indicator multiplication operator $D$ of the bad set of seed pairs missing $G$ we have $\|DJD\|\le q^{-2h}$ by its measure. Thus $\|DTD\|\le q^{-2h}+3n/q^h\le q^{-h/2}$. The probability of staying in the bad set for all trials is
$$
                \langle D1,(DTD)^{R-1} D1\rangle
                   \le q^{-h(R-1)/2}\le q^{-4n^2}
$$
for sufficiently large $n$. This fixed-set estimate is all that will be needed.

### A short list of test subspaces

One can enumerate $q^{O(h)}$ ordered independent $h$-tuples in $V$ so that under **any** rank-$h$ quotient map $\pi:V\to k^h$ at least one tuple projects to a basis. To do so use an auxiliary field of degree $e=h+\lceil 2\log_q n\rceil$ over $k$. For every element $\alpha$ in that field take the vectors
$$
                  (\operatorname{Tr}(t\alpha^i))_{0\le i<n}
$$
with $t$ running over its fixed basis over $k$, using the trace of this auxiliary field. Include all ordered-by-position independent $h$-sublists of these $e$ vectors. For a nonzero functional on the quotient, the pullback is a nonzero vector of $n$ coefficients. As above, all $e$ evaluations vanish only at roots of the corresponding polynomial of degree at most $n-1$, by nondegeneracy of the trace pairing. There are fewer than $nq^h$ excluded values across all functionals. Some $\alpha$ therefore gives full projected span, and a basis occurs among the tested sublists. The factor $2^e$ for subsets fits the cost.

### Providing the seeds from the tensor itself

For each listed ordered tuple in a given presentation, read the values of the trilinear form on all triples of its vectors at distinct increasing positions, in fixed order. For cubics use the polarization. Use the first $B$ entries for the starting seed and increments above, ignoring unused positions. There are enough since
$$
                \binom h3\ge h^3/7\ge B
$$
for large $n$. These operations are deterministic.

Fix two presentations of the same random input related by a fixed $g$ from source coordinates to target coordinates. In the first presentation fix $F$ from the covering family. There are listed $h$-spaces $U$ in the first presentation and $U'$ in the second such that
$$
                         V=F\oplus U\oplus g^{-1}U' .
                         \tag{4}
$$
First choose a listed tuple whose images are independent under any fixed rank-$h$ quotient of $V/F$. Then in the second presentation choose a tuple projecting to a basis modulo $g(F+U)$, by the same property of the list. Make these choices independently of the random form.

In a basis adapted to (4), condition on all entries having at least one argument from $F$, so in particular $G_F$ is fixed. The entries on the distinct triples of the chosen basis of $U$ and separately those of the chosen basis of $g^{-1}U'$ are still independent uniform, jointly over both lists. Use exactly the listed vectors and pulled-back listed vectors with their specified orders as those bases. This independence holds for each law in §1, including the characteristic-three diagonal restriction. By equivariance these entries are precisely the two sets of seeds read by the algorithm in the corresponding presentations. Consequently the probability that (3) holds yet these $R$ paired trials all miss $G_F$ is at most $q^{-4n^2}$, by the preceding conditional calculation.

Take a union bound over at most $q^{2n^2}$ ordered pairs of changes of basis from the initially uniform form, and all at most $n^2q^{4h}$ choices of $F$. There is no requirement of independence between these events. With failure probability at most $q^{-\Omega(n^2)}$ every such presentation pair with (3) has a successful trial in the indicated blocks. This is a simultaneous statement and the resulting property is invariant under changing the initial basis.

### Running the algorithm

For the given two inputs use every ordered pair of listed tuples, aligning the $R$ trial indices. In each trial generate the lists above, discard zeros, and compute the §4 records on the projective lines of the remaining vectors. Compare sorted keys. On the first match recover a verified transporter, list its cube-root scalar multiples with verification and stop. Report the empty set if no match occurs.

On the simultaneous good event, any isomorphic target is one of the presentations just considered. For an $F$ satisfying (3) some trial includes both a rank-eligible vector $x$ and its image $gx$. The uniform expansion event ensures records at this point, so the search finds a match. The stabilizer estimate of §5 ensures completeness of the output. A nonisomorphic target cannot yield a verified transporter. The total number of trial pairs is at most $q^{O(h)}R=q^{O(h)}$. Processing each trial costs $q^t\operatorname{poly}_q(n)$. This proves the deterministic theorem. $\square$

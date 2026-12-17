# Random tensor isomorphism, canonical bases and transporter recovery

Raw deductions starting from [Ganz, Invariants versus Canonical Forms, §10.4, Theorem II.4](https://hexagonmath.org/pdf/2612.00981v1#page=76). That theorem states deterministic almost-all source decision, search and filtered counting in even orders at least four. We use its reciprocal and kernel contractions, giving separate proofs for our estimates. No priority claim or formal verification is intended.

Fix $k=\mathbb F_q$ of characteristic $p$, $V=k^n$ and ordered modes with $G=\mathrm{GL}(V)^d$. Fix $d$ throughout.

* For even $d\ge8$ two contractions per mode give deterministic polynomial-time canonization with bases on a recognizable invariant class of uniform mass $1-q^{-\Omega((\log n)^2)}$. Conditional on an invertible balanced cut the failure bound is $q^{-\Omega(n)}$.
* For $d\ge3$, on a uniform tensor and a uniform isomorphic copy, shallow mod-$p$ circuits have exponentially small exact transporter success in a power of $n$. Even the expected fraction of correct entries of one factor, allowing the best scalar, is at most $1/q+n^{-\Omega(1)}$.
* For special-linear orbits we bound even bare complete labels, for every prime gate modulus. The corresponding bare ordinary label question remains open here.

## 1. Joint mixing on an invertible cut

Use a balanced flattening $F$ of size $N=nm$, $m=n^{d/2-1}$. For each mode $i$ choose two distinct modes $j,h$ across the cut. Transpose $F$ to exchange sides as needed. For invertible $F$ define $C_{ij}$ in $M_n\otimes M_n$ by its trace pairing with $A\otimes B$,

$$\mathrm{tr}(A_i F (B^t)_j F^{-1}),$$

with identities inserted elsewhere. The transpose accounts for the right action. Thus $C$ transforms by local conjugations and each partial trace is $mI$. Form $E_{ij}=\mathrm{Tr}_j(C_{ij}^2)$ and likewise $E_{ih}$. Both transform by the same conjugation in mode $i$.

For uniform invertible $F$, the pair $(C_{ij},C_{ih})$ is within $q^{-\Omega(m^2/n)}$ in total variation of independent uniform draws with the stated partial traces when $m\ge n^3$.

Indeed differences in either affine space run over $\mathfrak s\otimes\mathfrak s$, $\mathfrak s=\ker\mathrm{tr}$, by splitting off any trace-one matrix. With a fixed nontrivial additive character, a Fourier argument has the form

$$\sum_\nu\mathrm{tr}((A_\nu\otimes I_m) F B_\nu F^{-1}),$$

where the $B_\nu$ act on $j$ or $h$ and absorb transposes. The two physical spaces on the right are independent modulo scalars, as seen by inspecting off-diagonal blocks and diagonal differences. A nonconstant label on the affine product gives a nonzero tensor in $(M_n/kI)\otimes(M_N/kI)$. Choose $P$ so some entry of $\sum_\nu [A_\nu,P]\otimes B_\nu$ is nonscalar on the right. Indeed applying a linear functional killing right scalars first yields a nonscalar left matrix which fails to commute with some $P$. Every nonscalar sum on the right has rank at least $m$ after any scalar shift. In a suitable basis of one nonscalar mode it has an off-diagonal block proportional to $I_m$ with nonzero coefficient.

Take disjoint bundle index sets $U,W$ of sizes $t=\lfloor m/(16n)\rfloor$ and $s=\lfloor m/2\rfloor$. Replace $F$ by $(I+P\otimes X)F$ with uniform independent entries of $X$ on $U\times W$ and zero elsewhere. The product is uniform. The quadratic term vanishes by $X^2=0$ and commutation of $I\otimes X$ with $A_\nu\otimes I$. Averaging kills the character unless every linear coefficient vanishes.

Write $v_{a,u}=F^{-1}e_{a,u}$ with dual rows $f_{a,u}$. The coefficient at $(u,w)$ is

$$\sum_b f_{b,w}(z_{b,u}),\qquad z_{b,u}=\sum_a D_{ba}v_{a,u},\qquad D_{ba}=\sum_\nu [A_\nu,P]_{ab}B_\nu.$$

Fix $b$ with some $D_{ba}$ nonscalar. Expose the $nt$ columns for $u\in U$ and let $H$ be their span. Except with probability $q^{-\Omega(mt)}$, the $z_{b,u}$ have rank at least $t/2$ modulo $H$. First draw unrestricted independent columns, paying a bounded conditioning factor for independence. Lower rank gives $l=\lceil t/2\rceil$ independent relations with values in $H$. There are at most $q^{lt+lnt}$ choices of coefficients and representations in those columns. Change the $u$ basis so the relations use the first $l$ indices. For each relation its own distinguished column with nonscalar coefficient has coefficient $D_{ba}$ up to a scalar shift, and cross coefficients on other distinguished columns are scalar. In the same off-diagonal physical block as above this system contains an invertible $lm$ square submatrix. Probability at most $q^{-lm}$ proves the estimate.

Conditionally the $ns$ dual rows over $W$ are a uniform independent frame in the annihilator of $H$. Using unrestricted independent draws there costs a bounded factor. For each $w$ the coefficient equations have rank at least $t/2$ just from the fixed row $b$, independently across $w$. Hence the bias is $q^{-\Omega(mt)}$. Summing over at most $q^{2n^4}$ characters proves the assertion. Here the dimension restriction matters.


## 2. Singular cuts and the common matrix test

For corank $c>0$ enumerate nonzero pairs $\ell\in\ker F^t$, $r\in\ker F$ when $c\le\lfloor\log_q n\rfloor$. Reject larger corank. By counting $a$-subspaces in the kernel, $\Pr[c\ge a]\le O_q(q^{a(N-a)-aN})$. Regard $\ell$ as a covector and define $\pi_i(x)$ by $\mathrm{tr}(A\pi_i(x))=\ell(A_i x)$. Use $r$ analogously on the right. Put $C_{ij}=(\pi_i\otimes\pi_j)F$. This is equivariant with the pair carried along contragrediently. Both partial traces vanish.

First draw independent uniform nonzero covectors, then uniform $F$ in $\ell^\perp\otimes r^\perp$. This reference law dominates up to a constant the law of a uniform singular matrix with uniformly chosen nonzero kernel pair. The respective point masses are $(q^N-1)^{-2}q^{-(N-1)^2}$ and $q^{-N^2}/((q^c-1)^2\Pr[\mathrm{singular}])$, with singular probability at least $1/q$.

Under the reference law $\pi_i$ on $\ell^\perp$ surjects onto $\mathfrak s$, and $(\pi_j,\pi_h)$ on $r^\perp$ surjects onto $\mathfrak s^2$, except with probability $q^{-\Omega(m)}$. Dual failure would make a covector a left eigenvector of a nonscalar local operator or sum of two. The off-diagonal block argument bounds this by $O(q^{2n^2+1-m})$. Conditional on such good covectors the contractions are independent uniform on $(\mathfrak s\otimes\mathfrak s)^2$ by surjectivity of the tensor product. Use the same kernel pair for all modes and a union bound.

**Squaring.** For either uniform affine law of $C$, write it in blocks $X_{ab}$ indexed by the opposite mode. The off-diagonal blocks are independent uniform on $\mathfrak s$, independent of the diagonals. Their contribution to $\mathrm{Tr}_2(C^2)$ is the sum over unordered pairs of $XY+YX$. For a nonscalar trace label $P$ the bilinear form $\mathrm{tr}((PX+XP)Y)$ has rank at least $n-2$ on $\mathfrak s^2$. Choose $v,Pv$ independent and take $Xv=0$ so $(PX+XP)v$ ranges freely. Restricting each argument costs at most one rank. Each pair thus gives bias at most $q^{-(n-2)}$. Multiplication over the pairs and summation over Fourier labels shows distance $q^{-\Omega(n^3)}$ to the law obtained by adding uniform trace-zero noise. This last law is uniform conditionally on trace. The argument includes characteristic two.

**Generation.** Two independent matrices uniform on any prescribed trace slices generate $M_n$ as a unital algebra except with probability $q^{-\Omega(n)}$. Removing both trace conditions costs at most $q^2$. For unrestricted matrices the union bound over common invariant proper nonzero subspaces is $O_q(\sum_{a=1}^{n-1}q^{-a(n-a)})$. In the irreducible case the commutant is a finite division ring, hence a field. By the double centralizer theorem for simple modules the algebra is full if this field is $k$. Otherwise it contains in its commutant a field of prime degree $e\mid n$. All embeddings are conjugate by choice of field basis on the module. There are at most $|\mathrm{GL}_n(q)|/|\mathrm{GL}_{n/e}(q^e)|=O_q(q^{n^2-n^2/e})$ embeddings, and the two matrices must both lie in a space of dimension $n^2/e$. Summing proves the claim.

Test generation in each mode by closing the word span. For singular cuts, failure for every enumerated pair implies failure for a random pair, with the large-corank tail added separately. This proves the announced density, including the distinction between invertible and general cuts.

## 3. From a full algebra to a canonical tensor

We give the basis step explicitly because solving a simultaneous conjugacy problem on two inputs alone does not canonize one input. Build a word basis of the full matrix algebra in fixed breadth-first generator order, expanding only retained words by right multiplication. Perform all selections in the resulting abstract multiplication table, using fixed field order and deterministic elimination. We need an intrinsically chosen rank-one image.

Start with the identity corner. In any corner of matrix size $a>1$ find a nonzero singular element as follows. Its image gives a smaller idempotent corner by solving $xyx=x$ and taking $xy$. All ranks can be read from dimensions of ideals.

* Grow a commutative subfield $K$ starting with the scalars of the corner. Its centralizer is $M_{a/[K:k]}(K)$ by viewing the module over $K$. If larger than $K$, choose an element outside $K$ there and factor its minimal polynomial over $K$. A reducible polynomial gives a nonzero singular element by evaluating a proper nonconstant divisor, since its complementary factor also evaluates nontrivially. An irreducible polynomial extends the field. Polynomial factoring here is deterministic in polynomial time for fixed characteristic by splitting the square-free quotient with the prime-field Frobenius fixed algebra and trying all prime-field values, treating inseparable powers by inverse Frobenius.
* At degree $a$, solve $Wx=x^qW$ for all $x\in K$ and take a nonzero solution. On the one-dimensional $K$-module it is $z\mapsto b z^q$, so $W^a=N(b)I$. Find $u\in K$ with norm $N(b)^{-1}$. Then $uW-I$ is nonzero singular. Indeed a norm-one multiplier is a $(q-1)$st power by cyclicity, so the semilinear operator fixes a nonzero vector.
* For the norm step and each prime $l\mid q-1$, start with a generator of the $l$-part of $k^\times$ and repeatedly extract an $l$th root in $K$ until impossible. Each success increases the order by $l$, so this takes polynomially many fixed-degree factorizations. The final element generates the full $l$-part and its norm generates the base $l$-part. Try the bounded base exponents and multiply the results. For $q=2$ use one.

On obtaining a rank-one idempotent choose any nonzero vector on its image, apply the ordered words and greedily take a basis. Conjugating the input pair transports the basis up to one common scalar, since the whole abstract calculation is identical. This gives an ordered projective basis in each mode.

Express the tensor in those bases and normalize its first nonzero entry to one, absorbing the change into one mode. Keep the least resulting array over successful kernel pairs, with any realizing basis change. The set of candidates is invariant and every candidate lies in the orbit. Equality therefore decides isomorphism. Rejecting a target outside this class is sound for any accepted source. The cost is polynomial since at most $n^2$ kernel pairs are tried.

There is also an exact stabilizer description. For an invertible cut only central tuples of scalar product one survive, since each factor commutes with a full matrix algebra. For a singular cut fix a good pair on the source and run over good pairs on the target. Whenever normalized arrays match, composing the changes of basis gives one transporter. Every transporter carries the fixed pair to one enumerated pair, so this covers the full set modulo central scalars. Deduplicate projective tuples, then expand scalar choices of product one. This yields filtered counts and witnesses. Minimizing additionally over determinant cosets after ordinary normalization canonizes the special-linear orbit by taking the least **reachable** coset representative applied to the normalized tensor, using the determinant images of all normalizing transporters. Concretely if $gX=C$, use the fixed diagonal representative of $\det(g)^{-1}$ applied to $C$ for every such $g$. This set is unchanged under the special-linear action, and each result is special-linearly equivalent to $X$.

The proof gives no two-anchor mixing estimate at orders four or six. In particular the exponent in Section 1 cannot absorb the stated Fourier sum there.


## 4. From signed paths to the genuine planted distribution

Use nonuniform fixed-depth $\mathrm{AC}^0[p]$ with size $S$, $\log(2S)=n^{o(1)}$. All field-linear maps, matrix products of bounded length and equality tests cost constant depth and polynomial size by fixed prime-field coordinates. Fixed trial data are advice. The prime in the circuit basis matters for the dense sums.

A tensor is rigid here if its stabilizer is the kernel $Z$ of the action, scalar tuples with product one. Uniform tensors for fixed $d\ge3$ fail rigidity with probability $q^{-\Omega(n^{d-1})}$. For any tuple set $r$ to the maximum over modes of the minimum rank of the factor minus a scalar over the algebraic closure. Triangularize all other factors, giving fixed-space codimension at least $rn^{d-1}$ by the block triangular diagonal ranks. For $d\ge4$ sum over at most $q^{dn^2}$ tuples with $r\ge1$. For $d=3$ this works for $r\ge4$. If $1\le r\le3$ and $n>6$, each exceptional eigenvalue with eigenspace dimension at least $n-3$ is unique and Frobenius fixed. Each factor is scalar plus a rank-at-most-three product, giving at most $q^{18n+3}$ tuples. Scalar tuples outside $Z$ fix only zero.

Let $T$ be uniform, or uniform on any nonempty invariant subset of rigid tensors. Fix any invertible $A$ and put $D=(A,I,\ldots,I)$. For independent uniform $B,C\in G$ present

$$X=BDT,\qquad Y=CT,\qquad H=CD^{-1}B^{-1}.$$

For every fixed $A$, $X$ has the original law and $H$ is independent uniform with $Y=HX$. This is exact. In particular an invariant source filter need not be implemented by the reduction. The law also works for any invariant distribution supported on rigid tensors.

If a list contains even the first factor $J$ of a correct transporter, then on rigid inputs $K=C_1^{-1}JB_1$ is a nonzero scalar times $A^{-1}$. Test $KA=\lambda I$ with $\lambda\ne0$ and normalize. No incorrect inverse passes. If this succeeds with probability $\gamma$ for each fixed input, $O((b+1)/\gamma)$ independent trials suffice by a union bound to fix advice covering every input of $b$ bits. Combine verified answers in parallel. Subtract nonrigid mass from success when needed.

This gives worst-case inversion from inverse-polynomial average success. For the quantitative bound use $A=I-N$ with consecutive subdiagonal blocks of $N$ permutation matrices, one per bit, and pad by identity. The inverse is the finite geometric series. Its first block column gives every prefix product. Take a cycle of prime length in $\{2,3\}$ different from $p$, switched on by each one bit. The final return tests divisibility of the weight. The [Razborov–Smolensky size bound, Theorem 51](https://www.scottaaronson.com/papers/pnp.pdf#page=53) at resulting fixed depth $D_0$ requires size $2^{\Omega(b^{1/(2D_0)})}$. With $b=\Theta(n)$ this proves

$$\Pr[\text{list contains a correct first factor}]\le\exp(-n^{\Omega(1)}).$$

The list counts toward size. The same bound holds for outputting a change of basis to any fixed ordinary canonical representative. Use $X=DT$ and hardwire a true map from $T$ to its representative for each trial. Composing its inverse with the proposed normalizer gives the tested map from $X$ to $T$. No variable matrix inversion is required.

Growing block widths allow arbitrary layered algebraic branching programs over $k$ by using their transition matrices in place of permutations. The inverse block is exactly the sum of path products, by matrix multiplication. In particular a polynomial-size threshold circuit search algorithm with inverse-polynomial success would place all polynomial-length polynomial-width Boolean deterministic branching programs in nonuniform constant-depth threshold circuits, by using one outgoing edge per state and summing accepting coordinates. This includes deterministic logarithmic space with polynomial advice by time unrolling. The gain over the signed path and two-completion settings is that there is no half-success term. A solution was never supplied.

## 5. Entry errors and scalar ambiguity

For a proposed first factor $J$ define the score

$$\max_{\lambda\in k^\times} n^{-2}|\{(i,j):J_{ij}=\lambda H_{1,ij}\}|.$$

The expectation is at most $1/q+n^{-\Omega(1)}$ in the same circuit model. On rigid tensors the maximization covers every valid scalar choice. One may allow the best actual transporter on nonrigid inputs at the cost of their negligible mass. Uniform guessing attains at least $1/q$ in expectation.

Suppose excess $\delta=n^{-\epsilon}$ along a subsequence for a small fixed $\epsilon>0$. Put $M=A^{-1}$. Use $\chi(x)=\exp(2\pi i\,\mathrm{Tr}_{k/\mathbb F_p}(x)/p)$. Character expansion of equality and Cauchy–Schwarz give some fixed $a,\lambda\ne0$ with

$$\mathbb E\left|\mathbb E_{ij}\chi(a(J_{ij}-\lambda H_{1,ij}))\right|^2\ge c_q\delta^2.$$

Indeed the excess is bounded above by the sum of the absolute character averages over all $a,\lambda$, divided by $q$. The planted law is identical for all $A$. Expanding the square and insisting on distinct rows and distinct columns loses $O(1/n)$. The two entries of $H_1$ are $b^tMc,b'^tMc'$ for the corresponding rows of $C_1$ and columns of $B_1^{-1}$, written as vectors. These pairs are uniform independent frames on each side. Replacing them by unrestricted uniform vectors costs $O_q(q^{-n})$ with arbitrary answers on dependence.

Consequently for at least $\rho=\Omega_q(\delta^2)$ of the pairs $(b,b')$, the random response $f(z)=\chi(a(J_{ij}-J_{i'j'}))$, $z=(c,c')$, satisfies

$$\mathrm{Re}\ \mathbb E_z f(z)\exp(-2\pi i L(z)/p)\ge\eta=\Omega_q(\delta^2),\qquad L(z)=\mathrm{Tr}_{k/\mathbb F_p}(a\lambda(b^tMc-b'^tMc')).$$

The expectation includes fresh conditional randomness, including row and column indices. For each fixed query with independent pairs, fill out the masks uniformly by choosing a basis extension and multiplying by a uniform element fixing the prescribed standard vectors before applying that extension. Transpose for rows. The queries below depend only on trial randomness, never on $A$. Hence representatives, masks and their inverses can all be advice.

**Recovering a linear functional.** Draw $k_0=O(\log n)$ independent shifts $r_j$ over the prime-field query space and enumerate guesses for all $L(r_j)$. For coefficient vectors $t$ with $t_1=1$, the shifts $R_t=\sum t_jr_j$ are pairwise independent uniform. With true guesses the empirical averages of

$$f(R_t+x)\exp(-2\pi i L(R_t)/p)$$

over $t$ have means $\exp(2\pi i L(x)/p)\mu$, where $\mathrm{Re}\,\mu\ge\eta$. Use independent responses per occurrence. For $x=0$ and all prime-field basis vectors simultaneously, Chebyshev and a union bound give error at most a sufficiently small field-dependent multiple of $\eta$ with probability at least $0.9$ if $p^{k_0-1}\gg_q n/\eta^2$. Subsample with replacement $O_q(\eta^{-2}\log n)$ terms per average. Bounded real and imaginary tails preserve the precision with probability at least $0.9$ conditionally on a good pool. Comparing each average with the rotations of the zero average determines $L(x)$. A truth table on these sampled symbols implements each comparison with constant depth and size $\exp(O_q(\eta^{-2}\log n))$. Complex numbers occur only in the proof of the finite table.

By nondegeneracy of the trace pairing this gives a list containing $v=M^tb$ with probability $\Omega(\rho)$ overall. Test $A^tv=b$ exactly. Denote a uniform lower bound for certified recovery by $\rho_0=\Omega_q(\delta^2)$.

**Recovering the inverse.** Use $K=O(\log n)$ copies of the same path matrix $A_0$ down the diagonal of $A$, with $q^{-K}<\rho_0/2$ and identity padding. For a coordinate $e$ of one copy, try every shift of uniform $b$ by $(t_1 e,\ldots,t_K e,0)$ for $t\in k^K$, keeping $b'$ uniform. Expected certified count is at least $q^K\rho_0$. Thus with probability at least $\rho_0-q^{-K}$ two distinct shifts succeed. Subtract their certified answers on a differing block and divide by the coefficient difference to recover $A_0^{-t}e$. Independent repetitions and a union bound over coordinates and all path inputs fix polynomially many trials. All successful differences give the same answer.

The resulting modular circuit for $\Theta(n/\log n)$ bits has fixed depth independent of $\epsilon$ and log size $O_q(n^{4\epsilon}\log n)+n^{o(1)}$. Choose $4\epsilon<1/(2D_0)$ for the final depth, contradicting the size bound above. This argument permits advice and does not require recognizing the trials with high correlation.


## 6. Special-linear labels without a change of basis

Assume $q>2$ and write $Q=(k^\times)^d/\det Z$. Its order is

$$u=(q-1)\gcd(n,q-1)^{d-1}.$$

Indeed the first $d-1$ scalar factors vary freely before taking $n$th powers. On any rigid ordinary orbit the special-linear suborbits are a torsor for $Q$. For any fixed complete special-linear label (including a canonical representative), the probability of outputting it on a uniform tensor is at most

$$1/u+n^{-1/3+o(1)}$$

for fixed-depth size $\exp(n^{o(1)})$ circuits with gates modulo **any fixed prime**. Even polynomial-length ordinary orbit advice, constant throughout each ordinary orbit, is allowed. With arbitrary such advice the leading term is attainable by storing one suborbit label.

Use odd $b$ fair bits and width $w=\lceil4\sqrt{b\log b}\rceil$. A cyclic shift controlled by each bit records weight modulo $w$. Mark final residues whose unique representative within the half-open interval of width $w$ centered at $b/2$ exceeds $b/2$. The return test $z$ for this marked set agrees with majority except with probability at most $2b^{-8}$ by Hoeffding. Take the path matrix $A$ of Section 4 and let $e$ be its start vector and $v$ the indicator of the marked terminal positions. The determinant lemma gives

$$\det(A-\lambda ev^t)=1-\lambda v^t A^{-1}e=1-\lambda z.$$

Choose an ordered uniform distinct pair of cosets $a_0,a_1$ in $Q$ and fixed representative determinant tuples $d_0,d_1$. In mode $i$ use $\lambda=1-d_{1,i}/d_{0,i}$ and then scale one row by $d_{0,i}$. This gives an invertible tuple $g$ with determinant tuple $d_z$. Each row depends on at most one input bit, even the row with fixed feedback. For fixed advised $T$, each entry of $X=gT$ therefore depends on at most $d$ bits. Ordinary orbit advice is fixed as well.

Advise the two true labels of the suborbits obtained by acting on $T$ by the two representatives. Predict the index of a matching output, breaking ambiguity or no match fairly. For each word $X$ is uniform independent of the pair. Given rigid $X$ the alternative suborbit is uniform among the other $u-1$ suborbits, since the relative coset is uniform nonidentity. Thus conditional label success $\alpha$ on rigid tensors gives prediction probability at least

$$1/2+\tfrac12(\alpha-(1-\alpha)/(u-1))$$

there. Nonrigidity and the majority tail contribute negligible additive errors. Fix advice by averaging. [Smolensky's majority correlation bound, Filmus §6](https://www.cs.toronto.edu/tss/files/papers/Smolensky.pdf#page=8) gives advantage at most $O((\log(bS'))^{O(1)}/\sqrt b)$ for resulting size $S'$. Taking the largest odd $b$ with $(b+1)w\le n$ gives the claim.

For the determinant filter in Section 3 there is also a decision consequence. Use feedback with first determinant either one or a fixed nonidentity element and other determinants one. In $X=BDT,Y=CT$ take independent uniform special-linear masks. Conditional on the feedback bit, the planted transporter is uniform with the corresponding inverse determinant tuple, independent of $X$. The all-ones determinant filter is feasible exactly in the identity case on rigid inputs, since $\det Z$ has coordinate product one. Thus on the equally weighted mixture of these two laws, deciding nonzero filtered count has success at most $1/2+n^{-1/3+o(1)}$ for the characteristic gate modulus. The dense masks here need field sums. The two feedback probabilities differ from half by at most the majority tail. Ordinary isomorphism holds in both cases.

## 7. Bilinear maps and unrestricted group isomorphisms

At order three the independent-mode action on a uniform bilinear map $V\times V\to V$ is exactly the tensor action after dualizing the two inputs. The output factor needs no dualization. Thus Sections 4 and 5 apply to it directly. This varies the map and differs from solving equations for [a fixed integral bilinear map](https://hexagonmath.org/pdf/2612.00484v2#page=1).

There is a stronger transfer allowing the same change of variables in both inputs. Take an odd prime field, $W=k^n$, and uniform $\beta\colon \bigwedge^2 V\to W$. On $V\oplus W$ put

$$(x,z)(y,t)=(x+y,z+t+\tfrac12\beta(x\wedge y)).$$

Bilinearity gives associativity, inversion is negation and the commutator is $(0,\beta(x\wedge y))$. Use the structure constants as the input, and images of standard generators as the output. Plant the target via independent uniform changes of basis in $V,W$. Then the exact and approximate bounds of Sections 4 and 5 hold for the central factor of any isomorphism, with no requirement that the isomorphism preserve a chosen complement.

**Rigidity check.** Except with probability $p^{-\Omega(n^2)}$ the map is onto and has zero radical. Union over nonzero annihilating functionals costs at most $p^{n-\binom n2}$ and over nonzero radical vectors at most $p^{n-n(n-1)}$. We claim also that all stabilizing pairs $(g,h)$ satisfying $h\beta=\beta\bigwedge^2g$ are $(aI,a^2I)$ with the same exceptional estimate.

Write $r(L)=\min_\lambda\mathrm{rank}(L-\lambda I)$ over the algebraic closure. Triangularizing one side of the intertwining equation bounds its codimension below by both $n r(\bigwedge^2 g)$ and $\binom n2 r(h)$. The union over at most $p^{2n^2}$ pairs therefore handles $r(\bigwedge^2g)\ge 3n$ or $r(h)\ge6$ for large $n$.

Otherwise choose a maximal family $v_i,gv_i$ jointly independent over the closure, of $s$ pairs. If $s\ge4$, take four pairs and a complement of their eight-dimensional span. On wedges of each of these four $v_i$ with that complement, project the image under $\bigwedge^2g-\lambda I$ onto wedges of the four $gv_i$ with the complement along the remaining basis wedges. This gives four copies of the projection of $g$ on the complement, each of rank at least $n-16$. This contradicts $r(\bigwedge^2g)<3n$ for large $n$. Thus $s\le3$. Modulo the span $U$ of the pairs, every $x\notin U$ has $gx$ proportional to $x$. Comparing independent quotient classes and their sums makes the scalar common, and comparing $x$ and $x+u$ for $u\in U$ shows $gU\subset U$. Hence $r(g)\le6$. The large eigenspaces for $g,h$ descend to the prime field by uniqueness. There are only $p^{O(n)}$ pairs of these bounded defects by rank factorization. For nonscalar $g$ the same projection with one independent pair gives $r(\bigwedge^2g)\ge n-4$. For scalar $g$ and nonscalar $h$ use the other codimension bound. Mismatched scalars force $\beta=0$. This proves the claim.

On the good event the center and derived group both equal $W$. Every group isomorphism induces invertible prime-field linear maps on the central quotient and center, necessarily intertwining the commutator. Its central map is therefore the planted one up to a square scalar. Allowing every nonzero scalar only increases the score. Insert the hard matrix in the $W$ factor of the planting, keeping the other masks fixed as trial advice. The action on structure constants is linear in that matrix, and the planted central factor has exactly the masked inverse law used above. No dual inverse of a variable input has to be computed. Thus even allowing arbitrary central shears does not evade the bounds.

These arguments concern search, filtered decision and specified label tasks. They give no lower bound for ordinary planted yes/no decision, which on the planted law is constant, or for general polynomial-time algorithms.


## 8. Lower orders on a singular cut

**Order six.** The entire canonical-basis conclusion holds conditionally on a singular balanced cut at order six. This has probability bounded away from zero. Here $m=n^2$. Replace the surjectivity union bound in Section 2 as follows. A dual obstruction has the covector in the kernel of a nonzero operator

$$(A\otimes I+I\otimes B)\otimes I_n,$$

absorbing scalar shifts in $A$. Its rank is at least $n^2\max(r(A),r(B))$ by triangularizing the opposite factor. At maximum at least three the union over $q^{2n^2}$ choices costs $O(q^{-n^2})$. For maximum at most two there are $q^{O(n)}$ choices by bounded rank factorization and Frobenius uniqueness. Each nonzero operator has rank at least $n^2$ by the off-diagonal block argument or by being scalar. This includes single-mode failures. All subsequent singular-cut estimates now apply unchanged.

**Order four.** Kernel forms can have defective rank with nonvanishing probability. The following estimate instead strengthens the repeated-primary enumeration step of the Hexagon algorithm. It does not require full-rank kernel forms or assert a canonical basis at order four.

For $E$ define

$$B(E)=\sum_{f\colon\,|\lambda_f|\ge2} b_f,\qquad b_f=(\deg f)\sum_j(\lambda'_{f,j})^2,$$

where $\lambda_f$ lists the primary block lengths for the monic irreducible $f$ and prime means conjugate partition. This is the dimension of the commuting algebra on the repeated primaries, since homomorphisms between lengths $a,b$ have dimension $\deg(f)\min(a,b)$ and different primaries have no maps. Thus $q^{B(E)}$ trials suffice by enumerating the linear space and testing invertibility.

For a uniform square matrix $M$ of any size and $0<\theta<1/2$,

$$\mathbb E q^{\theta B(M)}=O_{q,\theta}(1).$$

To prove this, the probability of any prescribed set of exact primary types is at most the reciprocal of the product of their module automorphism orders. Count injections of their direct sum of dimension $r$ into ambient dimension $a$, divide by the automorphism order, and use probability $q^{-ar}$ that the prescribed restriction holds. For a primary partition of size $s$ the automorphism order is at least $q^{b_f}c_q^{\sqrt{2s}}$, where $c_q=\prod_{j\ge1}(1-q^{-j})$. Indeed reduction modulo $f$ is block triangular by lengths and the diagonal blocks are independent uniform matrices over the residue field. Invertibility there suffices by successive lifting through powers of $f$. There are at most $\sqrt{2s}$ distinct lengths. Expand the product defining the moment using increments $q^{\theta b_f}-1$ for repeated types. The resulting bound is a product of one plus the summed weighted reciprocal automorphism orders at each $f$. Its logarithm is bounded by

$$\sum_{e\ge1}q^e\sum_{s\ge2}\exp(O_q(\sqrt{s}))q^{-(1-\theta)es}<\infty,$$

using the elementary partition bound obtained by evaluating $\prod_{j\ge1}(1-x^j)^{-1}$ at $x=\exp(-1/\sqrt{s})$ and expanding its logarithm. Conditioning on trace costs at most $q$.

For a singular order-four cut use any one fixed pairing of the two left modes with the two right modes. In the reference law of Section 2 let the reshaped covectors have ranks $h=n-a$ and $k'=n-b$. Each defect has tail $O_q(q^{-a^2})$ at level $a$ by kernel counting, even conditioning the form to be nonzero. In adapted bases $\pi_i$ on the perpendicular space has image exactly the trace-zero matrices with last $a$ columns zero. Indeed the defining map multiplies an arbitrary matrix on the right by the reshaped form in suitable transpose convention, and perpendicularity imposes trace zero. The analogous right image kills the last $b$ coordinates. The contraction is uniform on their tensor product. Project both factors to their active upper left corners. This gives uniform $\mathfrak{sl}_h\otimes\mathfrak{sl}_{k'}$. Projection preserves multiplication on the spaces killing the discarded coordinates and preserves trace. Hence the active corner $E_0$ of the squared partial trace has the law in Section 2 with bias at most $q^{-(h-2)\binom{k'}2}$ on nonscalar labels. When both ranks exceed $n/2$ this gives exponentially small total variation error to a mixture of uniform trace slices.

The matrix $E$ kills the discarded $a$-space and induces $E_0$ on the quotient. Its nonzero primaries are unchanged. In the zero primary the conjugate partition grows componentwise by total $a$, by surjectivity on successive power quotients. Including a possible previously simple zero block gives

$$B(E)\le 2B(E_0)+2a^2+2.$$

It follows for every fixed $L>0$ that except with conditional probability $O_{q,L}(n^{-L})$ there exists an enumerated kernel pair with $\sum_i B(E_i)\le C_{q,L}\log_q n$. Apply the moment tail to the active corners, add the variation and defect tails, then use reference domination and the corank cutoff. No independence across modes is required. The repeated-primary search therefore costs polynomial time with an adjustable polynomial failure bound. The same moment argument alone controls that search on any invertible branch satisfying the marginal mixing assertion in the Hexagon sketch. This last implication is conditional on that assertion in the lower orders.

# Repeated challenges, descent and the cost of shared observations

For a nonzero matrix space $A\subseteq\operatorname{Hom}_F(U,W)$ in finite dimensions put
$$
 w_F(A)=\min\{k: \operatorname{span}_F\{a\in A: \operatorname{rank}a\le k\}=A\}.
$$
Its operational meaning is the uniform probe threshold for the family $A^\perp$ under the trace pairing. Products here are tensor products of **obstruction spaces**. In particular, the joint family of admissible responses is $(C\otimes A)^\perp$. We allow probes on arbitrary vectors of the joint domain. Restricting to decomposable vectors would be a different test.

## 1. A product law with an arbitrary second factor

The inequalities
$$
 \max(w_F(C),w_F(A))\le w_F(C\otimes A)\le w_F(C)w_F(A)
$$
hold for nonzero matrix spaces. For the upper bound, tensor spanning families and use multiplicativity of matrix rank. For the first lower bound, contract the second factor by a matrix entry nonzero on $A$. This surjects onto $C$ and cannot increase rank, since the contraction is a submatrix. Reverse the factors for the other bound.

Suppose now $C\subseteq\operatorname{End}_F(V)$ contains the identity and is closed under multiplication. Decompose $I=\sum e_i$ into orthogonal primitive idempotents. We recall the corner argument to keep track of field hypotheses. In $D_i=e_iCe_i$ every element acting on $e_iV$ is either invertible or nilpotent. Indeed the projection onto the stable image along the stable kernel is a polynomial with zero constant term in that element, by inverting a sufficiently high power on its stable image. Primitivity forces the projection to be zero or the identity there. Singular elements thus form an ideal $J_i$. Products stay singular, and if two singular elements had invertible sum, dividing on the left by the sum would express the identity as the sum of a nilpotent and a singular element. The ideal is nilpotent since its powers stabilize at a module $P=J_iP$, and a nonempty minimal generating list for $P$ could then be shortened by solving for its last member using the invertibility of $1-j$ for $j\in J_i$.

It follows that $w_F(C)=\max_i\dim e_iV$. The maps $ce_i$ span and have these rank bounds. Compressing a decomposition of the identity into spanning elements, with coefficients absorbed, forces some term to have invertible compression on each given corner since the singular elements there form an ideal.

**Mixed product theorem.** If one corner attaining $h=w_F(C)$ has $D_i/J_i=F$, then for every nonzero matrix space $A$ over $F$,
$$
 w_F(C\otimes A)=h\,w_F(A).
$$
The hypothesis holds over an algebraically closed field, since an element of a finite-dimensional division algebra over that field satisfies a split polynomial and the algebra has no zero divisors.

*Proof.* Write $e=e_i$, $D=eCe$, $J=J_i$ and $\lambda(c)$ for the residue of $ece$ in $F$. Filter $eV$ by $J^j eV$. Every $ece$ acts on each successive quotient by multiplication by $\lambda(c)$. In an adapted basis the compression of $Z\in C\otimes A$ to this corner is block triangular with $h$ identical rectangular diagonal blocks $(\lambda\otimes 1)Z$. If their rank is $s$, taking the same nonsingular minor of order $s$ in each diagonal block gives a nonsingular minor of order $hs$. Thus
$$
 \operatorname{rank} Z\ge h\operatorname{rank}((\lambda\otimes 1)Z).
$$
This contraction maps onto $A$ because $\lambda(e)=1$. Contracting a spanning family proves the missing inequality. $\square$

Splitting matters. Over the reals take both factors to be the regular representation of the complex field. Each has width two. Their tensor product acts regularly on the product of two complex fields via $z\otimes w\mapsto(zw,\bar z w)$ and still has width two.

## 2. The asymptotic law over any field

Write $A_L$ for extension of scalars. If $[L:F]=d$ is finite then
$$
 w_L(A_L)\le w_F(A)\le d\,w_L(A_L).
$$
The first inequality extends a spanning family. For the second choose an $F$-linear map $\ell:L\to F$ with $\ell(1)=1$. Express each original matrix as a linear combination of a small-rank spanning family over $L$, absorb the coefficients, and apply $\ell$ entrywise. Each summand belongs to $A$ and a factorization through $L^k$ yields one through an $F$-space of dimension $dk$ by restricting the domain to $F$ and applying $\ell$ to output coordinates.

Define
$$
 \rho_F(A)=\lim_{r\to\infty}w_F(A^{\otimes r})^{1/r}.
$$
This exists and equals the infimum by submultiplicativity. Indeed, write $r=qm+s$ with $0\le s<m$ and bound the width by $w_F(A^{\otimes m})^q$ times a bounded factor for the remainder. First take the upper limit, then the infimum over $m$.

**Scalar invariance.** For every field extension $L/F$ one has $\rho_L(A_L)=\rho_F(A)$.

*Proof.* The finite case follows by taking roots in the two inequalities. For any given $m$, a basis of $A_L^{\otimes m}$ of ranks at most $k$ exists if and only if a finite system of polynomial equations over $F$ has a solution in $L$. In fixed coordinates impose vanishing of all minors of order $k+1$ and require that the basis-coordinate determinant times an additional variable equal one. If solvable in $L$, the quotient polynomial algebra is nonzero. Passing to a maximal ideal gives a field finitely generated as an $F$-algebra, hence a finite extension $F'/F$ by Zariski's lemma. Therefore
$$
 \rho_F(A)=\rho_{F'}(A_{F'})\le k^{1/m}.
$$
Take $k=w_L(A_L^{\otimes m})$ and then the infimum over $m$. Extension of spanning families gives the reverse inequality. $\square$

**Corollary.** If $C$ is any unital matrix algebra, $A$ arbitrary and $h=w_{\bar F}(C_{\bar F})$, then
$$
 \rho_F(C)=h,\qquad \rho_F(C\otimes A)=h\,\rho_F(A).
$$
Moreover some finite $d$ independent of $r$ satisfies
$$
 h^r\le w_F(C^{\otimes r})\le d h^r.
$$
Indeed the mixed theorem over $\bar F$ applies once for each copy of $C$. A spanning family realizing $h$ uses only finitely many algebraic coefficients. Extend to the field they generate, of degree $d$, use tensor powers of that family and descend just once.

## 3. Exact stabilization for finite separable algebras

Let $K/F$ be finite Galois, and $C=\prod_j K_j$ a finite nonempty product of intermediate fields. Give the regular action of $K_j$ multiplicity $m_j\ge1$ on the summand $K_j^{m_j}$. Write $\Omega$ for the disjoint union of the sets of $F$-embeddings $K_j\hookrightarrow K$ and $m(\omega)=m_j$ on the corresponding part. For $L/F$ inside a fixed algebraic closure write $H=\operatorname{Gal}(KL/L)$ acting on $\Omega$ by restriction. Put $M=\max m_j$.

**Orbit law.** For $r\ge1$,
$$
 w_L(C_L^{\otimes r})=
 \max_{\omega\in\Omega^r}|H\omega|\prod_{i=1}^r m(\omega_i).
$$
The ratio $w_L(C_L^{\otimes r})/M^r$ is nondecreasing and is constant from $r=\max(1,\lfloor\log_2|H|\rfloor)$ onward.

*Proof.* Over $KL$, each separable field factor splits by evaluation at its embeddings, giving a copy of $KL$ at each coordinate of $\Omega$. For the tensor power the coordinates are indexed by $\Omega^r$, and the coordinate projection has rank $\prod m(\omega_i)$. Idempotents are indicators of subsets. They descend exactly when constant on $H$-orbits, as can also be seen by writing the idempotent in an $L$-basis and requiring coefficients fixed by $H$. Primitive idempotents therefore pick out the individual orbits. Ranks add on these disjoint summands and do not change under scalar extension. The primitive formula proves the equality.

Appending a letter of multiplicity $M$ cannot shrink the orbit or the normalized product. Conversely scan any word from left to right, retaining a letter only if its stabilizer strictly decreases the current pointwise stabilizer. The surviving subword has the same stabilizer and orbit size and at least as large a normalized product. Each strict decrease has index at least two, so at most $\lfloor\log_2|H|\rfloor$ letters survive. Pad with maximal multiplicity letters to the desired length. This proves stabilization, allowing the empty subword with orbit size one. $\square$

The bound is sharp. For $n$ independent quadratic extensions of $\mathbb Q$, take one copy of each, and $L=\mathbb Q$. A word using $s$ distinct factors has orbit size $2^s$. Hence the width is $2^{\min(r,n)}$ and first stabilizes at $n$.

## 4. Shared information in repeated coverage

Let $\mathcal E$ be a finite nonempty family of nonempty subsets of $[n]$ and $N=\max_{e\in\mathcal E}|e|$. Use distinct primes $p_i$ and the multiquadratic fields
$$
 K=\mathbb Q(\sqrt{p_i}:i\in[n]),\qquad K_e=\mathbb Q(\sqrt{p_i}:i\in e).
$$
Take $C=\prod_e K_e$ with multiplicities $m_e=2^{N-|e|}$. The sign changes form $\mathbb F_2^n$ by independence of prime square classes. For a number field $L$ let $H\le\mathbb F_2^n$ be as above, and let $\pi_U$ denote projection to coordinates $U$. For a word $\mathbf e=(e_1,\ldots,e_r)$ define
$$
 U(\mathbf e)=\bigcup_i e_i,\qquad
 q(\mathbf e)=\sum_i |e_i|-|U(\mathbf e)|.
$$
The action on the sign choices of the word has kernel $\ker(\pi_{U(\mathbf e)}|_H)$. Thus the orbit law gives
$$
 \log_2 w_L(C_L^{\otimes r})
 =rN-\min_{\mathbf e\in\mathcal E^r}
 \left(q(\mathbf e)+|U(\mathbf e)|-\dim\pi_{U(\mathbf e)}H\right).
$$

**Repeated coverage theorem.** For $0\le t\le r\min_e|e|$ let $\tau_{r,t}$ be the least size of a subset $S\subseteq[n]$ satisfying
$$
 |S\cap U(\mathbf e)|\ \ge\ t-q(\mathbf e)
 \qquad(\mathbf e\in\mathcal E^r).
$$
Then
$$
 \min\{[L: \mathbb Q]: w_L(C_L^{\otimes r})\le 2^{rN-t}\}=2^{\tau_{r,t}}.
$$

*Proof.* Choose $\dim H$ coordinates $I$ on which $H$ projects bijectively. Then $\dim\pi_U H\ge|U\cap I|$ for every $U$ simultaneously. The threshold condition implies that $S=I^c$ satisfies all the displayed demands. Since $K^H=K\cap L\subseteq L$, the degree is at least $2^{|S|}$. Conversely adjoin the square roots indexed by a minimizing $S$. Then $H$ is the coordinate subspace supported on $S^c$ and the inequalities on dimensions hold with equality. $\square$

For $r=1$ this is the ordinary multiple-cover threshold. For $t=1$ only words of pairwise disjoint edges impose a condition. Thus
$$
 \tau_{r,1}=\min\{|S|: \nu(\mathcal E[[n]\setminus S])<r\},
$$
where the induced family retains edges wholly contained in the remaining vertices and $\nu$ is its maximum number of disjoint edges. In particular, over $\mathbb Q$ itself,
$$
 w_{\mathbb Q}(C^{\otimes r})=w_{\mathbb Q}(C)^r
 \quad\Longleftrightarrow\quad r\le\nu(\mathcal E).
$$
So equality in the product bound detects a matching, and the least field degree forcing a strict inequality detects the least vertex deletion destroying all such matchings.

Finally, if all edges have size $N$, the orbit law over $\mathbb Q$ reduces to
$$
 \log_2 w_{\mathbb Q}(C^{\otimes r})
 =\max_{\mathbf e\in\mathcal E^r}|U(\mathbf e)|.
$$
This is maximum coverage by at most $r$ edges. The first power reaching $2^{|\cup\mathcal E|}$ is exactly the minimum number of edges covering every nonisolated vertex. In this one representation the initial multiplicative range measures packing, the final plateau measures covering, and the intervening powers measure the full coverage profile.

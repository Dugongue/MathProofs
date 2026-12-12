# Computing norms by descending products on partial assignments

## 1. A family without a short tower of normal closures

Let $K$ be a number field and $E/K$ a separable field extension of degree $r$. Write $\Omega$ for the $r$ embeddings of $E$ into an algebraic closure of $K$. For $0<t<r$ let $F_t$ be the finite étale $K$-algebra whose geometric coordinates are the $t$-subsets of $\Omega$, with the induced Galois action. Section 2 constructs this algebra from $E$ directly.

**Theorem.** One can construct a system of linear and bilinear maps over $K$ which takes multiplication by any $y\in F_t^\times$ on the input space to multiplication by $N_{F_t/K}(y)$ on a distinguished $K$-line. Every such input map extends to a system automorphism. Every extension has the stated multiplier. The construction is deterministic and polynomial in $2^r$ and the bit length of the field data. In particular it is polynomial in the explicit input for $\epsilon r\le t\le (1-\epsilon)r$, for any fixed $\epsilon>0$.

The system gives a single ordinary tensor isomorphism (TI) comparison over $K$ for prescribed determinants on raw isotopes of multiplication of such algebras, given their descriptions by $E,t$. The actual isomorphisms to the described algebra need not be supplied.

For Galois group $S_r$ on $\Omega$ and $t=\lfloor r/3\rfloor$, $F_t$ is a field of degree $\binom rt$ with **no proper intermediate field** and normal closure of degree $r!$. The latter is superpolynomial in $\binom rt$. Thus the construction applies to primitive extensions beyond towers of polynomial relative normal closures. The proof uses no local-global norm principle and no analytic number-theoretic hypothesis.

## 2. Algebras of assignments

We prove a more general form allowing a finite alphabet depending on each embedding. Let $f\in E[X]$ be monic separable of degree $b\ge2$ and choose $a\in K$ with $f(a)\ne0$ by testing $b+1$ distinct integers. The extra letter $a$ will mean an unassigned position. Use a $K$-basis $e_1,\ldots,e_r$ of $E$ and $v=\sum_i e_i x_i$. For a polynomial $g\in E[X]$ write
$$
 R(g)=K[x_1,\ldots,x_r]/(\text{the }r\text{ coefficients of }g(v)\text{ in the basis of }E).
$$
Set $A=R(f)$ and $B=R((X-a)f)$. Over the algebraic closure the invertible linear change $w_\sigma=\sum_i\sigma(e_i)x_i$ separates the equations into $g^\sigma(w_\sigma)=0$ for $\sigma\in\Omega$. Consequently both algebras are étale. The coordinates of $A$ are the $b^r$ complete assignments, and those of $B$ are the $(b+1)^r$ partial assignments. Restriction to full assignments is the quotient $\pi:B\to A$. Evaluation at the completely unassigned tuple is $\eta:B\to K$.

Here are bit-size details for constructing multiplication tables. Put $d=\deg g$ and $D=r(d-1)$. In each degree $j\le D+1$ form the span of multiples of the degree-$d$ leading forms of the equations by monomials of degree $j-d$. Take a monomial complement by row reduction. The complement sizes are the coefficients of $(1+z+\cdots+z^{d-1})^r$, since after the linear change the leading forms span the pure powers $w_\sigma^d$. In particular the complement in degree $D+1$ is empty. Replacing the leading forms by the full equations reduces all monomials through $D+1$ to the chosen complements by decreasing degree. The complement monomials span the quotient because higher degrees reduce by first factoring out a degree-$D+1$ monomial. Their number is $d^r$, already the dimension by splitting, so they are a basis. For uniform bit bounds solve the reduction in one linear system of all monomial multiples through degree $D+1$ and the complementary columns. This yields multiplication by each $x_i$, then all basis products by at most $D$ matrix multiplications. The common denominators of the generator matrices grow at most by taking the $D$-th power, and numerators have polynomial bit size by the matrix product bound. The number of monomials through $D+1$ is $\binom{rd+1}{r}\le (e(d+1))^r$, polynomial in $b^r$. All these computations use exact number-field arithmetic.

For the theorem take $f=X(X-1)$, $a=2$. The element $u=\sum_i\operatorname{Tr}_{E/K}(e_i)x_i$ of $A$ counts ones on every assignment. Thus
$$
 e_t=\prod_{0\le j\le r,\ j\ne t}\frac{u-j}{t-j}
$$
is the required indicator idempotent, and $F_t=e_t A$. If $s=\min(t,r-t)\ge\epsilon r$, then $\binom rs\ge (r/s)^s\ge2^{\epsilon r}$, proving the asserted conversion of size bounds.

## 3. Descent using one distinguished coordinate at a time

More generally take any specified idempotent $e\in A$. We construct the norm line for $F=eA$. Assume a splitting field $M/E$ for $f$ with roots $\alpha_1,\ldots,\alpha_b$ is given or computed, of degree polynomial in $b^r$ and the input size. For the two-letter case $M=E$. This is a splitting field for **one letter equation over $E$**, not for the $r$ embeddings of $E$ over $K$.

Use a moving regular module for $B$, with its algebra copy fixed by a basis. Thus its invertible maps are multiplication by $z\in B^\times$. Require
$$
                         \pi(z)=y+(1-e).
$$
This can be imposed by the two linear projections of the moving $B$ onto $eA$ and $(1-e)A$ through $\pi$, with the input multiplier $y$ on the first and the identity on the second. Since the projections are surjective, compatibility is exactly the displayed condition. A zero complementary space can be omitted.

We now express in polynomial size the requirement that at **every** free coordinate the value of $z$ equals the product of its values after filling that coordinate in all $b$ ways.

In $B\otimes_K M$ let $\tilde v$ be the image of $v\in E\otimes_K B$ by the specified embedding of $E$ in $M$. The element $P=f(\tilde v)/f(a)$ is the idempotent indicating that this distinguished coordinate is free. Put $C=P(B\otimes_K M)$, with identity $P$. The parent map $\pi_0:B\to C$ is scalar extension followed by projection. For the child maps use the idempotent $\varepsilon$ in $E\otimes_K M$ selecting the given embedding $E\hookrightarrow M$. Concretely, in a primitive-element presentation with minimal polynomial $h$ and chosen root $\theta$ in $M$, it is represented by $h(X)/((X-\theta)h'(\theta))$. In $E\otimes_K C$ substitute
$$
                  v_j=(1-\varepsilon)(1\otimes\pi_0)v+\varepsilon\alpha_j .
$$
Here $M$ acts on $C$ through its identity $P$. The coefficient tuple of $v_j$ defines a homomorphism $\pi_j:B\to C$. Indeed after splitting, it replaces exactly the selected free position by the root $\alpha_j$ and leaves the others unchanged. Therefore the defining equations remain satisfied. Substitution in the computed monomial bases gives the actual matrices of the maps.

Impose in $C$ the single product identity
$$
                         \pi_0(z)=\prod_{j=1}^b\pi_j(z).
$$
For each $\pi_j$, including $\pi_0$, use a copy of $C$ and the arrow $C_{\rm fixed}\times B_{\rm moving}\to C_j$ defined by $(c,w)\mapsto c\pi_j(w)$. Its image spans since $\pi_j(1)=1_C$. It forces multiplication by $\pi_j(z)$ on the copy. Ordinary multiplication of copies of $C$ along a chain ending at $C_0$ enforces the identity exactly, with every solution extending. In particular this argument does not require the child maps themselves to be surjective.

Over an algebraic closure the factors of $C$ range over embeddings of $M$ and assignments with the corresponding distinguished position free. Every embedding of $E$ extends to $M$. Thus the identity covers every possible free position. The ordered roots may be permuted under a different extension, which leaves their product unchanged. By induction on the number of free positions each value of $z$ must be the product of the prescribed full values over all completions of that partial assignment. Conversely these values satisfy every identity, since filling any one position partitions the completions. They are nonzero and Galois compatible, so they give a unit of $B$ over $K$. This proves existence and uniqueness of the required multiplier. The output map $\eta:B\to K$ forces the product over all completions, precisely $N_{F/K}(y)$.

The dimension of $C$ is at most $(b+1)^r[M:K]$, and all arrows above are computed by polynomially many field operations on the described tables. For $b=2$ the splitting data are trivial. The construction in that case needs no factorization beyond the field presentations.

## 4. From the norm line to a tensor comparison

To impose $c\in N_{F/K}(F^\times)$ allow arbitrary multiplication by $y$ on the moving regular module over the fixed algebra $F$. Mark $1$ and $c$ on the respective output lines of the two systems. The preceding proof gives equivalence in both directions.

For raw multiplication tensors, find invertible slices $\alpha=T(-,v_0)$ and $\beta=T(u_0,-)$ and put $z\star w=T(\alpha^{-1}z,\beta^{-1}w)$ on the output. If $T$ is an isotope of étale multiplication, this is componentwise multiplication divided by a unit in split coordinates, hence an isomorphic algebra. Search for each slice on the basis moment curve $(1,t,\ldots,t^{n-1})$ at $n(n-1)+1$ integers in dimension $n$. Each of the $n$ required split coordinates is a nonzero polynomial of degree at most $n-1$. Check the recovered algebra against $F$ on both inputs by taking a primitive element separating the embedding coordinates by the same moment-curve argument and matching field factors by [number-field factorization](https://ir.cwi.nl/pub/2541/2541D.pdf). One can verify all the recovered multiplication and isomorphism tables directly. Failure on the target excludes ordinary equivalence to a promised source.

Between unital commutative algebras a multiplication comparison has the form $(a\sigma,b\sigma,ab\sigma)$ with units $a,b$ and an algebra isomorphism $\sigma$. Indeed setting each input equal to one in $h(xy)=f(x)g(y)$ shows that $a=f(1),b=g(1)$ are units and $(ab)^{-1}h$ is multiplicative. Thus we obtain an ordinary base comparison by choosing an algebra isomorphism. Divide the prescribed determinants by the corresponding base determinants, obtaining $(d_1,d_2,d_3)$ for a self-comparison. An algebra automorphism has determinant a sign since it permutes geometric coordinates. The necessary sign is $s=d_1d_2/d_3$. Check whether it is attained using all within-field automorphisms and transpositions of identified isomorphic factors, which generate the automorphism group. Then impose $d_1/s$ and $d_2/s$ as norms in two independent copies of the system of Section 3. The displayed form proves sufficiency.

Pack all named spaces and occurrence copies by a direct sum with slots distinguished by projections from a coordinate algebra pinned by a shift and first vector. Link occurrences by the maps adding copies into their original slots. Bundle all linear maps and all bilinear maps separately, with mixed terms zero. Vector marks use maps from a fixed line. This gives constantly many tensors of order at most three, so [Chen et al., Theorem 4.1](https://arxiv.org/abs/2306.03135) gives a single ordinary TI pair over $K$ of polynomial size.

## 5. The primitive symmetric example

Take $K=\mathbb Q$, $r\ge6$, $t=\lfloor r/3\rfloor$. A monic degree-$r$ polynomial with group $S_r$ is obtained by specifying squarefree reductions of types $(r)$, $(r-1,1)$ and $(2,1,\ldots,1)$ at three distinct primes greater than $r$, then using the Chinese remainder theorem. One may take primes at most $8r$ by Bertrand's postulate and use monic irreducibles of the required degrees over the residue fields, so the polynomial has coefficients of polynomial bit size. The first reduction gives irreducibility. By [Dedekind's cycle theorem](https://kconrad.math.uconn.edu/blurbs/gradnumthy/galois-Q-factor-mod-p.pdf) the transitive Galois group contains an $(r-1)$-cycle and a transposition. It is doubly transitive by the first of these elements, hence contains every transposition. Use this polynomial for $E$.

The action of $S_r$ on $t$-subsets is transitive, so $F_t$ is a field. Its stabilizer $S_t\times S_{r-t}$ is maximal. An element outside it carries the partition to a different one, as the part sizes differ. A transposition in one part of the new partition crosses the old partition. Together with the old stabilizer this generates every transposition. Thus $F_t$ has no proper intermediate field. The action is faithful since the collection of $t$-subsets containing a given point distinguishes that point. Its normal closure therefore has degree $r!$, whereas all data in Sections 2–4 for this example have size $2^{O(r)}$.

This removes the tower requirement for this family of primitive actions. For the natural action on singletons the general construction is exponential in the field degree. It gives no unrestricted polynomial-size mechanism for that case or for arbitrary tensor transporters.

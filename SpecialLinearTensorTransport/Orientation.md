# Determinant constraints from a square Koszul map

Fix $k=\mathbb F_q$. We use natural action on $T\in X\otimes Z\otimes Y$ with dimensions $n,a,m$, in that order. An ordinary comparison is an invertible triple $(f,g,h)$ carrying $T$ to $T'$. Its determinants are $(p,b,c)$. Dualizing a mode inverts that coordinate and leaves the all-one test unchanged. The result below concerns [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 1. Main result

Let $n\ge2$, $a\ge3$, and take either of the two formats
$$
              m=a(n-1)/2,\qquad m=a(n+1)/2
              \tag{1}
$$
whenever integral. Assume $\gcd(a,q-1)=1$. The source entries can be independent uniform field elements. The target can be arbitrary, even chosen after seeing the source.

**Theorem.** There is a deterministic, always correct reduction of special-linear TI to **one ordinary TI decision over the same field**. Its expected time and expected output size are polynomial in the dense input length on the uniform source distribution. For every constant $C>0$, one can instead impose a polynomial worst-case cutoff, with probability of declining at most $N^{-C}$ for input length $N$ sufficiently large. The reduction applies to every input with logarithmic corank in the explicit test below, without probabilistic assumptions. A constant number of such decisions gives the entire joint determinant set.

For $q=2$ the determinant restriction itself is vacuous. The word “expected” concerns the work of constructing the ordinary TI instance. No running time for solving the resulting ordinary TI instance is assumed. The theorem leaves a worst-case gap. For an arbitrary input the one-query construction has cost $2^{O(t)}\operatorname{poly}(N)$ for an explicitly computed corank $t$, which can be large. It does not give a polynomial-time reduction for all cubical formats.

Here is the test. Take $B_j X=\bigwedge^j X$ for the minus sign in (1), and $B_j X=S^j X$ for the plus sign. Write $\mu$ for multiplication. Form the square map
$$
 \Phi_T:X\otimes Y^*\longrightarrow B_2 X\otimes Z,
 \qquad
 \Phi_{x\otimes z\otimes y}(v\otimes\lambda)
       =\mu(x,v)\otimes z\,\lambda(y)
 \tag{2}
$$
extended linearly in $T$. Take $t=\dim\ker\Phi_T$. Only two determinant lines, on its kernel and cokernel, are needed. At $t=0$ a scalar computation followed by plain comparison of the input tensors suffices.

Sections 2–4 treat more general symmetric and exterior powers of any fixed degree. For those, too, there are inverse-polynomial failure bounds on uniform entries and a polynomial expected-time **adaptive** reduction. Section 5 gives the higher moment estimate behind the stronger one-query assertion for (1).

The flattenings themselves are classical. Compare the Koszul–Young approach in [Kothari, Moitra and Wein, Section 2](https://arxiv.org/pdf/2411.14344#page=11). We use the relative determinant on an exact sequence, including when the map is singular, and estimate the distribution of its corank. For context, [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8) discuss average-case questions under independent general linear actions. Here we study the cost of imposing determinant constraints relative to ordinary TI on rectangular formats. There are no planted eigenvectors or hidden low-rank slice promises.

## 2. The exact character, including the singular case

Fix $r\ge1$ and take all $B_j$ to be the same kind of powers throughout. In the exterior case require $n>r$. Write
$$
 d=\dim B_r X,\quad e=\dim B_{r+1}X,\qquad md=ae .
$$
Use (2) with $B_r X$ in place of $X$ in the domain and $B_{r+1}X$ in the codomain. Write $D=B_r X\otimes Y^*$, $F=B_{r+1}X\otimes Z$, $K_T=\ker\Phi_T$, $C_T=\operatorname{coker}\Phi_T$. A comparison transports the whole diagram by
$$
       D(f,h)=B_r(f)\otimes h^{-t},\qquad
       F(f,g)=B_{r+1}(f)\otimes g .
$$
Indeed $\Phi_{T'}D(f,h)=F(f,g)\Phi_T$. Its relative determinant is
$$
 \frac{\det F(f,g)}{\det D(f,h)}
        =\chi(p,b,c):=p^u b^e c^d,\qquad u=\frac{md}{n}.
        \tag{3}
$$
For this calculation $\det B_j(f)=(\det f)^{j\dim B_j/n}$, by triangularizing over an algebraic closure and counting the exponents of the diagonal entries. These exponents are integers. Their difference after multiplying by the other mode dimensions is $u$ by $md=ae$, so $u$ too is integral.

Choose bases for $K_T,C_T$, extend the kernel basis by a list $L$ to a basis for $D$, and use the images of $L$ followed by lifts of the cokernel basis as a basis for $F$. Write $\tau_T$ for the determinant of the latter basis in standard coordinates divided by the determinant of the former. Do the same at the target. A difference of coranks excludes comparisons. For matching coranks let $\kappa,\gamma$ denote the determinants induced on the kernel and cokernel in the chosen bases. Block triangularity gives
$$
               \chi(p,b,c)=\frac{\tau_{T'}}{\tau_T}\frac{\gamma}{\kappa}.
               \tag{4}
$$
Indeed the map on the image and the map on the quotient by the kernel have identical matrices in these coordinates and cancel. At corank zero take both small determinants to be one, with $\tau_T=\det\Phi_T$.

### When a single character is enough

Let $v=q-1$. Central changes preserving any tensor have determinant image
$$
     H=\{(\alpha^n,\beta^a,(\alpha\beta)^{-m}):
                              \alpha,\beta\in k^\times\}.
$$
By (3), $H\subseteq\ker\chi$. The exact sufficient test for this construction is $H=\ker\chi$, a finite calculation at fixed $q$. This holds in particular if
$$
                 \gcd(a,v)=1,\qquad \gcd(u,d,v)=1,\qquad \gcd(n,m,v)=1.
                 \tag{5}
$$
Indeed multiply any tuple of character one by an element of $H$ to set $b=1$. The remaining character on two entries is surjective by the second gcd, so has kernel of size $v$. The central map $\alpha\mapsto(\alpha^n,\alpha^{-m})$ has image size $v$ provided $\gcd(n,m,v)=1$. For (1) it follows automatically from $\gcd(a,v)=1$, since $2m=a(n\pm1)$, and there $u=m,d=n$.

If a comparison with prescribed character $\xi$ exists, multiplying it by central changes realizes every determinant triple of that character whenever $H=\ker\chi$. This is why the algebraic test for $\xi=1$ is already a test for a special-linear comparison. If $H$ is smaller, (4) still tests the character, without implying the full special-linear decision.

## 3. Compiling the ordinary comparison

Use the original tensor, its kernel and cokernel spaces with inclusion and quotient maps as above, and the indicated tensor products and symmetric or exterior powers. Each power through $r+1$ can be forced by its product map from $X$ and the preceding power. Images span, so the induced map is unique. Use a fixed scalar line in degree zero, marked by a nonzero vector, and the ordinary dual pairing to implement $Y^*$. Tensor products are forced by their bilinear maps on the two factors. One can also include $\Phi_T$ as an arrow. Up to here every ordinary comparison extends uniquely.

For positive corank $t$ build $\bigwedge^j K_T$ and $\bigwedge^j C_T$ for $0\le j\le t$, forcing their actions by exterior multiplication from degree one. Their total dimension is $2^{t+1}$. In the volume coordinates of the chosen bases, add an arrow
$$
                   \bigwedge^t K_T\longrightarrow\bigwedge^t C_T
$$
of scalar one on the source and scalar $\xi\tau_T/\tau_{T'}$ on the target. Its equation is exactly $\gamma/\kappa=\xi\tau_T/\tau_{T'}$. Thus (4) tests the desired character. For zero corank first compare the known ratio with $\xi$, producing a fixed negative ordinary instance on failure.

These diagrams are ordinary TI instances after polynomial-size compilation. In detail, to package the growing list of exterior degrees take a graded direct sum with the degree projectors in an ordered list, a marked degree-zero vector, the inclusion of the given space into degree one, and the single bilinear map for exterior multiplication by degree one on all degrees. The projectors are one trilinear tensor with an extra coordinate for the list. Pin that coordinate by its first basis vector and a forward shift. The top arrow extends by zero on all other degrees. As $r$ is fixed there are now a constant number of tensors of order at most three on named spaces. Apply [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). This is one ordinary three-tensor decision of size and construction time $2^{O(t)}\operatorname{poly}(N)$.

### An adaptive alternative

A second compilation has at most $q^t\operatorname{poly}(N)$ construction time and query count, with each ordinary TI query of polynomial size even for large $t$. Omit the exterior powers of $K_T,C_T$. Instead determine their maps by successive basis images using ordinary TI decisions on the same diagram with vector marks. For the source self problem, at each step fix the preceding basis members to themselves. The possible images of the next one index the cosets of the next stabilizer in the current one. Each feasible image can be completed greedily to a feasible pair of full basis maps. The character (4) on the terminal stabilizer is one. Hence the self characters of such coset representatives generate the entire self image. One greedy cross completion, if feasible, translates that image to the desired set.

For the stated linear dependence on $q^t$, greedily completing separately for all candidate images must be avoided. Instead, at each step maintain the orbit of the next vector under the subgroup already generated by the **recorded pairs of maps** at that step. Test candidates outside this orbit only. Complete a new representative only on a positive answer, and recompute the orbit by breadth-first search with the current list of matrices. Each such completion strictly increases the generated subgroup of $\mathrm{GL}_t(k)^2$, so at most $2t^2\log_2 q$ completions are made at a step. A greedy completion uses at most $2tq^t$ tests, and a breadth-first search has at most $q^t$ vertices. A rejected candidate is never tested again. At termination the generated subgroup acts transitively on the full feasible orbit, so together with the next stabilizer its representatives still generate the current group. This proves the claimed bound.

## 4. Corank on uniform entries

Let $T$ have independent uniform entries. For a subspace $U\subseteq B_r X$ write
$$
              XU=\operatorname{span}\{\mu(x,v):x\in X,\ v\in U\}.
$$
For a fixed $S\in D$ view $S$ as a linear map $Y\to B_r X$ and put $U=\operatorname{im}S$. The equation $\Phi_T(S)=0$ has probability exactly $q^{-a\dim XU}$. Indeed on each of the $a$ independent slices its left side is uniform on $XU$, by linearity and the spanning definition. Summing over $S$ and bounding the number with a specified image by $q^{m\dim U}$ gives
$$
       \mathbb E q^t
       \le \sum_{U\le B_r X} q^{-a\delta(U)},\qquad
       \delta(U)=\dim XU-\frac ed\dim U .
       \tag{6}
$$
Here and below the number of $s$-spaces in dimension $d$ is at most $C_q q^{s(d-s)}$ by the Gaussian binomial formula, with $C_q=\prod_{i\ge1}(1-q^{-i})^{-1}$.

For $r=1$, $s=\dim U$, extending a basis of $U$ to one of $X$ gives
$$
   \dim XU=sn-\begin{cases}s(s+1)/2&\text{for exterior powers},\\s(s-1)/2&\text{for symmetric powers},\end{cases}\qquad
   \delta(U)=\tfrac12 s(n-s).
$$
Hence for all $a\ge3$
$$
  \mathbb E(q^t-1)\ \le\
   1+C_q\sum_{s=1}^{n-1} q^{-(a/2-1)s(n-s)}
   \ \le\ 1+C_q(n-1)q^{-(a/2-1)(n-1)}.
   \tag{7}
$$
In particular $\Pr(t\ge h)$ is at most the right side divided by $q^h-1$ for positive $h$. At $h=1$ this already gives a plain scalar check and unmodified TI query on a fraction at least $1-1/(q-1)-o(1)$ of all tensors. For growing $h$ of order $\log_q N$ it gives the claimed cutoff result. Also the adaptive construction has polynomial expected total cost by (7).

### Higher degrees

For fixed $r$, there is a constant $\eta_r>0$ for either kind of power such that
$$
               \delta(U)\ \ge\ \eta_r\frac e{d^2}s(d-s).
               \tag{8}
$$
Choose a monomial order and a row-reduced basis of $U$. Let $\mathcal A$ be its $s$ leading monomials. Each monomial obtained by multiplying one of these by one variable, omitting zero products, occurs as a leading term in $XU$. In the exterior algebra the same assertion holds with the increasing-index basis, since multiplying by a missing index preserves lexicographic comparisons among the surviving monomials and discarded terms vanish. It suffices to bound the size of this upper shadow $\partial\mathcal A$.

From a uniform degree-$r$ monomial $I$, take a random extension $J$ by one variable. In the exterior case add a uniform missing index. In the symmetric case add index $i$ with probability $(I_i+1)/(n+r)$, with $I_i$ the multiplicity. In either case $J$ is uniform on the $e$ monomials of degree $r+1$, as seen by summing predecessor probabilities. Delete a uniform occurrence from $J$ to get another degree-$r$ monomial $I'$. This is the reverse conditional rule, so $I'$ is uniform. The transition $I\mapsto I'$ has uniform stationary distribution.

In $r$ transitions every state can reach every prescribed state with probability at least $c_r/d$ for some $c_r>0$. Replace unwanted occurrences by needed ones, using one addition and one deletion per step and staying put when done. Each step has probability at least $1/((n+r)(r+1))$. For fixed $r$, $d/(n+r)^r$ has a positive lower bound on the indicated dimensions. This proves the assertion.

In stationarity,
$$
  \frac{|\partial\mathcal A|}{e}-\frac{s}{d}
      =\Pr(J\in\partial\mathcal A,\ I'\notin\mathcal A)
      \ \ge\ \Pr(I\in\mathcal A,\ I'\notin\mathcal A).
$$
The probability of starting in $\mathcal A$ and ending outside in $r$ steps is at least $c_r s(d-s)/d^2$, and at most $r$ times the one-step exit probability by a union bound. This proves (8) with $\eta_r=c_r/r$.

Consequently if $a\eta_r e/d^2\ge2$, the right side of (7) for $\mathbb E(q^t-1)$ can be replaced by $1+C_q(d-1)q^{-(d-1)}$. This hypothesis follows from $a\ge C_r n^{r-1}$ for a sufficiently large constant $C_r$. It proves polynomial expected cost of the adaptive reduction and the inverse-polynomial cutoff guarantee for one ordinary decision, provided $H=\ker\chi$. For instance take $n\equiv1\bmod (r+1)!v$ in the symmetric case or $n\equiv-1\bmod (r+1)!v$ in the exterior case, with $a$ coprime to $v$. Then $m=a(n\pm r)/(r+1)$ is integral, $d$ is congruent to $1$ or $(-1)^r$ modulo $v$ by the binomial formula, and (5) holds. These examples give infinitely many formats for each fixed degree.

## 5. Higher moments for (1)

We finish the one-query expected-size proof. The exponent constant implicit in $2^{O(t)}$ can exceed $\log_2 q$, so the first moment alone would not suffice.

Fix a positive integer $l$. An ordered list of $l$ kernel vectors is equivalent to a map $S:Y\to X\otimes k^l$ all of whose coordinate projections solve the kernel equations. For $U\le X\otimes k^l$ let $XU\subseteq B_2 X\otimes k^l$ denote its products under simultaneous multiplication by $X$. The same proof as (6) gives
$$
    \mathbb E q^{lt}\ \le\ \sum_{U\le X\otimes k^l}q^{-a\delta(U)},
        \qquad \delta(U)=\dim XU-\frac en\dim U .
        \tag{9}
$$
We prove that (9) is bounded by a constant depending only on $q,l$ when $a\ge 200 l^3$. This handles any fixed polynomial blowup in the ordinary TI compilation.

### 5.1. Near equality forces proximity to a product

Use the subspace distance
$$
      \rho(U,V)=\dim U+\dim V-2\dim(U\cap V).
$$
It satisfies the triangle inequality by taking the intersection of the two common parts inside the intermediate space. There exists $W\le k^l$ with
$$
            \rho(U,X\otimes W)\le 76l^2\,\delta(U)/n .
            \tag{10}
$$

To prove this, order the $l$ coordinates. At step $j$ take the projection to coordinate $j$ of the subspace of $U$ with all preceding entries zero, and let $s_j$ be its dimension. These dimensions sum to $\dim U$. The corresponding dimensions for $XU$ are at least the product dimensions of the individual projections. By the degree-one calculation,
$$
        \delta(U)\ge \tfrac12\sum_j s_j(n-s_j),\qquad
        h=\sum_j\min(s_j,n-s_j)\le 4\delta(U)/n .
$$
Let $I$ consist of the coordinates with $s_j>n/2$ and $J$ of the rest. The projection of $U$ to $X^I$ has rank at least $\sum_{i\in I}s_i$ by the triangular choice of the coordinates. Split off its kernel and extend the resulting graph linearly to a graph $G$ of a map $X^I\to X^J$ on the full domain. Then $\rho(U,G)\le h$, by adding the kernel dimension and the codimension of the projection. A new vector contributes at most $n$ dimensions to products with $X$, and $e/n\le n$. Thus
$$
                 \delta(G)\le\delta(U)+2nh\le9\delta(U).
$$

For each matrix block $A:X\to X$ of the graph map define
$$
 \Delta(A)=\dim\mu\big((1\otimes A)\ker\mu\big),
       \qquad \mu:X\otimes X\to B_2 X.
$$
The projection of $XG$ onto $(B_2 X)^I$ is surjective, so its kernel has dimension $\delta(G)$. Inputs supported in the chosen source coordinate with zero product on that coordinate give the space in $\Delta(A)$ upon projecting this kernel onto the chosen target coordinate. Hence $\Delta(A)\le\delta(G)$.

We need the estimate
$$
                \min_{\lambda\in k}\operatorname{rank}(A-\lambda I_X)
                    \le 4\Delta(A)/n.
                \tag{11}
$$
Work first over the algebraic closure. Let $m_0$ be $n$ minus the maximum eigenspace dimension and let $z$ be the dimension of the centralizer of $A$. If $d_{\lambda j}$ is the number of Jordan blocks at $\lambda$ of size at least $j$, then
$$
              z=\sum_{\lambda,j}d_{\lambda j}^2\le n(n-m_0).
$$
Indeed the intertwiner space for two blocks of the same eigenvalue has dimension the smaller size, by choosing the image of a cyclic generator. Blocks of different eigenvalues give no maps.

For symmetric powers the annihilator of the image defining $\Delta(A)$ consists of symmetric bilinear forms $B$ for which $B(x,Ay)=B(Ax,y)$. Its dimension is at most $(z+n)/2$. In a Jordan basis the pairing between distinct blocks has the intertwiner bound just given, and determines the opposite pairing. On each individual block the bound is its size. Summing gives the assertion.

For exterior powers the annihilator consists of alternating forms $B$ for which $B(x,Ay)$ is also alternating as a form of $x,y$. In particular $B(x,Ay)=B(Ax,y)$. The distinct-block bound again holds, and the restriction to any one cyclic block is zero. Indeed on a cyclic generator $v$ every pairing reduces to $B(v,A^j v)$, which vanishes by moving half the powers to the first side and applying alternation of $B$ for even $j$ or of $B(-,A-)$ for odd $j$. Thus the dimension is at most $(z-n)/2$. This use of both alternating conditions covers characteristic two.

Subtracting from $e$ gives $\Delta(A)\ge(n^2-z)/2\ge nm_0/2$ in either case. If $m_0<n/2$, the eigenvalue giving the maximum eigenspace is unique, hence rational by Frobenius. Otherwise the rank bound $n\le2m_0$ suffices with any rational scalar. This proves (11).

Replace each block by the scalar from (11). The new graph is $X\otimes W$ for an ordinary scalar graph $W$ on the coordinates. The distance between graphs is twice the rank of the difference of their maps. There are at most $l^2$ blocks, each differing in rank by at most $36\delta(U)/n$. Combining with the bound on $h$ proves (10).

### 5.2. Summing the moment

There are at most $q^{l^2}$ choices for $W$, by taking the column space of an $l$-by-$l$ matrix. In dimension $D=nl$ the number of spaces at distance at most $b$ from a given space is at most
$$
                  (b+1)^2 q^{Db}.
$$
Indeed take a common subspace of codimension $i$ in the given one by choosing $i$ linear equations, then adjoin $j$ vectors with $i+j\le b$. Thus at a fixed defect value $\delta$ the number of possible $U$ in (9) is at most
$$
     q^{l^2+(nl+2)\lfloor 76l^2\delta/n\rfloor}
         \le q^{l^2+152l^3\delta}.
$$
We used $(b+1)^2\le q^{2b}$ and $n\ge2$. Defects are nonnegative half-integers. Therefore (9) is bounded by
$$
             q^{l^2}\sum_{j\ge0} q^{-(a-152l^3)j/2},
$$
which proves the desired uniform bound for $a\ge200l^3$.

Choose $l$ large enough that $q^{lt}$ dominates the single-query exponential cost of Section 3, including its polynomial compilation overhead. The bound just proved gives polynomial expected time and size for $a\ge200l^3$. For smaller $a$ the mode $Z$ has bounded dimension. Enumerate its maps over the fixed field. For each map, simultaneous ordered matrix comparison on the other two modes, including determinants, is polynomial by [Constructive](Constructive.md) and [Even](Even.md) with the entire small mode prescribed as quotient and the two other quotients zero. One can return a fixed ordinary yes or no instance. This completes the one-query proof.

## 6. Limits and interpretation

The maps are computed from the tensor entries before formulating the ordinary comparison. In particular the two marked small spaces in (4) move with those entries. The construction does not impose a determinant condition on isomorphisms of a free ambient space alone. When these spaces are large, their exterior powers can again be expensive. When the scalar determinant subgroup has index larger than the size of the character image, the single relative determinant does not control all cosets.

Finally, the square dimension condition $md=ae$ for the basic exterior family gives $m/a=(n-r)/(r+1)$. Getting ratio one in growing cubes this way would require $r=(n-1)/2$ and hence exponentially large exterior powers. The high-probability theorem for independent uniform entries in (1) leaves the balanced cubic problem and the unrestricted reduction open.

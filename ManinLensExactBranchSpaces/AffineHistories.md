# Which integral affine recurrences admit an infinite history?

Fix any square integer matrix $A$ of size $d$ and any $b\in G=\mathbb Z^d$. A backward history is a sequence with $x_i=Ax_{i+1}+b$. Factor the characteristic polynomial of $A$ over $\mathbb Q$. Form $p_u$ as the product, with their full multiplicities, of the monic irreducible factors having constant term $1$ or $-1$. Use $p_u=1$ for the empty product. Define
$$
 U=G\cap\ker p_u(A),\qquad
 D_A=G/\bigl((I-A)G+U\bigr).
$$
The kernel in this formula can equivalently be taken on the rational vector space and intersected with $G$.

**Theorem.** The group $D_A$ is finite. An infinite integral backward history exists exactly when the class of $b$ vanishes in $D_A$. If $b=(I-A)a+u$ with $u\in U$, the possible starting states are precisely $a+U$. Every such state has exactly one infinite backward history. The matrix may be singular. Integer kernels, rational polynomial factorization and Smith normal form compute the test and the group.

## The stable image

For $f(x)=Ax+b$, the sets $f^n(G)$ are nonempty nested cosets of $A^nG$. Let $C$ be their intersection. The ascending chain $\ker A^n$ stabilizes since $G$ is Noetherian. Choose $N$ after stabilization. Then $A$ is injective on $A^NG$: if $A^{N+1}y=0$ then $A^Ny=0$. Consequently $f$ is injective on $f^N(G)$. If $x\in C$, for each $k\ge N$ there is a predecessor of $x$ in $f^k(G)$. These predecessors all lie in $f^N(G)$ so they are the same. That predecessor belongs to $C$. Hence $f$ restricts to a bijection on $C$, and $C$ is precisely the set of states with an infinite backward history. In particular arbitrary finite past lengths for the *same* state suffice here, and its full past is unique.

Apply this argument with $b=0$. The subgroup $U'=\bigcap_n A^nG$ is finitely generated, and $A$ restricts to an automorphism on it. Its characteristic polynomial on the rational span has integral coefficients and constant term a unit. This polynomial divides the characteristic polynomial on $G\otimes\mathbb Q$, so it divides $p_u$. Cayley–Hamilton yields $U'\subseteq U$. Conversely $U$ is $A$-stable and $p_u(A)=0$ there. Since the constant coefficient of $p_u$ is a unit, this identity expresses an inverse to $A$ on $U$ as an integer polynomial in $A$ (the zero subgroup case is immediate). Thus $U\subseteq A^nG$ for every $n$. This proves $U'=U$.

## The translation obstruction

If $C$ contains $a$, subtract $a$ from all of its nested cosets to get $C=a+U$. Since $f(a)\in C$, we have $b-(I-A)a\in U$. Conversely, if $b=(I-A)a+u$ with $u\in U$, the restriction of $f$ to $a+U$ has the form $v\mapsto Av+u$ in those coordinates and is bijective. Every point of $a+U$ therefore has a backward history. Subtracting $a$ from the intersection gives equality as before.

The lattice $U$ is saturated, being the integral kernel of an integer matrix. Rational primary decomposition identifies its span with exactly the generalized primary subspaces for the unit factors. Hence $1$ is not an eigenvalue on $(G/U)\otimes\mathbb Q$. The induced $I-A$ has full rank there and finite cokernel, which is $D_A$. A basis for $U$ and the columns of $I-A$ thus give a single Smith computation. If $b$ is obstructed, no initial state has an infinite past, yet for every $k$ the state $f^k(0)$ has a history of length $k$ ending at zero. These starting states are pairwise distinct, since a repeated value on the orbit of zero would give a cycle and hence an infinite history. With the ending state and length fixed the whole finite history is forced, even when $A$ is singular.

For $A=4$ the obstruction group is $\mathbb Z/3$, giving the clock in the [exact branch construction](ExactBranchSpaces.md). For $A=2$ the obstruction group is trivial and no integer translation can provide such a clock. For $A=\operatorname{diag}(1,4)$ and $b=(1,0)$ histories exist with drift in the first coordinate although there is no integral fixed point. This is why the higher-dimensional criterion passes to the quotient by $U$.

## A pinned integral state has an exact local-global test

Fix an integral initial state $x$. It has an infinite integral past if and only if, for **each** modulus $m\ge2$ and **each** finite depth $n$, it has a depth-$n$ past modulo $m$. If $A$ has nonzero determinant, it suffices to use powers of the primes dividing $|\det A|$. For unimodular $A$ the test list is empty and every state has a past.

Indeed, put $s_n=\sum_{i<n}A^i b$. A depth-$n$ test asks whether $x-s_n$ lies in $A^nG+mG$. The finitely generated abelian quotient $G/A^nG$ is residually finite by its Smith decomposition, even if it has a free summand. Thus success at every modulus is equivalent to $x-s_n\in A^nG$. When the determinant is nonzero the quotient is finite of order $|\det A|^n$, so only the stated prime powers are needed. Applying this for every $n$ puts $x$ in $C$, where the unique infinite history was proved above. Every excluded full state consequently has one finite-depth, finite-modulus witness of exclusion.

## The exact price of hiding the initial state

Fix a subgroup $K\subseteq\mathbb Z^k$ of finite index. Consider all stationary systems of the form
$
 x_i=A x_{i+1}+B p,\qquad x_i\in\mathbb Z^h,\quad p\in\mathbb Z^k,
$
with fixed integer matrices, visible parameter $p$ and unobserved initial clock vector $x_0$. Among systems whose integral solvability set is exactly $K$, the minimum hidden dimension $h$ is the minimum number of generators of the finite abelian group $\mathbb Z^k/K$. The optimum can be achieved with **one and only one integral history on each feasible parameter**, and with rational histories, coherent profinite histories and integral finite segments on **all** parameters.

For the lower bound, viability from an unspecified start is precisely $[Bp]=0$ in $D_A$. Thus $\mathbb Z^k/K$ embeds in $D_A$. This finite group is a quotient of $\mathbb Z^h$, and each of its subgroups has at most $h$ generators. For example take the inverse image of that subgroup in $\mathbb Z^h$ and project a free basis. For the upper bound write the quotient in nontrivial invariant factors as $\bigoplus_{j=1}^h\mathbb Z/m_j$ with $m_j\mid m_{j+1}$. The number of these factors is minimal: reduction modulo a prime dividing $m_1$ needs $h$ independent generators. Choose integer row lifts $B_j$ of the quotient coordinate maps and take $A_{jj}=m_j+1$, with all off-diagonals zero. The scalar criterion gives exactly $m_j\mid B_jp$, and whenever feasible the only history has constant coordinate $-B_jp/m_j$. The zero quotient needs zero hidden coordinates.

At any finite depth, start from the terminal vector zero and iterate forward to compute an integral segment. The displayed constant vector always gives a rational history. For a joint profinite history impose the successive affine equations in the compact product $(\widehat{\mathbb Z}^{\,h})^{\mathbb N}$. The integral finite segments give the finite intersection property, hence one compatible history across all times and moduli. Thus the change from a pinned to a hidden starting state can create **any prescribed finite abelian congruence obstruction**, and the formula above counts exactly how many hidden coordinates it costs in this model. Already $x_i=4x_{i+1}+p$ realizes divisibility by three with one hidden coordinate.

The scalar criterion, its terminating codes and the absence of an infinite history for $x\mapsto4x+1$ have independent [Lean checks](LeanCompanion.md). The general matrix criterion has the written proof above.

# Finite separation of powers of commuting twists

Suppose a finite sum of powers of twists is known to be a sparse sum of independent functions at selected exponents. We prove that sufficiently many such observations force a decomposition into fixed finite sums transported by the twists. The exponents can be **any distinct nonnegative integers**. The number needed is polynomial in the sparsity for a fixed number of twists. With observations at infinitely many exponents, even sublinear support along a subsequence suffices.

The motivating definitions are from the anonymous project *gln*, [Power sums and Vandermonde](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EisensteinSums/PowerSumsVandermonde.lean), particularly the action on an independent family, separation of powers and the limit of twisted multisets. In [the separation argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/RecurrencesAndSeparation/Separation/ParameterFiniteness.lean) one distinguished twist is analyzed using an ultrafilter. Here we recover all the transported multisets at once, and also handle polynomial coefficients. Only the algebraic setup is used.

## 1. Setup and theorem

Let $(\phi_x)_{x\in X}$ be linearly independent functions $P\to\mathbb C$. Let $T_i$ be permutations of $X$ and $\xi_i:P\to\mathbb C$ for $1\le i\le r$ with
$$
 \phi_{T_i x}=\xi_i\phi_x,\qquad
 T_i^n x\ne T_j^n x\quad(i\ne j,\ n\ge1,\ x\in X).
 \tag{1}
$$
The permutations commute by independence. Write $M=\mathbb C^{(X)}$ for the finitely supported coefficient vectors and $\Phi:M\to\mathbb C^P$ for the injection sending $[x]$ to $\phi_x$. We also use $T_i$ for the induced permutation on $M$.

Fix positive integers $m_i$, write $m=\sum_i m_i$ and take arbitrary functions $\psi_{ia}:P\to\mathbb C$ for $0\le a<m_i$. For a set $J$ of observed exponents in $\mathbb Z_{\ge0}$ suppose
$$
 \Phi(v_j)=\sum_{i=1}^r \xi_i^j\sum_{a=0}^{m_i-1} j^a\psi_{ia},
 \qquad j\in J,\qquad v_j\in M.
 \tag{2}
$$
Zeroth powers are one. No individual $\psi_{ia}$ is required to lie in the span of the independent family.

**Theorem.** A unique collection $u_{ia}\in M$ satisfies
$$
 v_j=\sum_i T_i^j \sum_{a=0}^{m_i-1}j^a u_{ia}\qquad(j\in J)
 \tag{3}
$$
under either hypothesis below.

* For some integer $s\ge1$, $|\operatorname{supp}v_j|\le s$ on $J$ and
$$
 |J|\ge m+\binom r2 (m\cdot m!\cdot s)^2(2s+1)^{m!}.
 \tag{4}
$$
* There are unbounded $j\in J$ along which $|\operatorname{supp}v_j|/j\to0$.

If every $m_i=1$, the $u_{i0}$ can be obtained by restricting a **single** $v_j$ to disjoint portions of its support and transporting those portions by $T_i^{-j}$. In particular if the inputs are finite multisets the outputs are finite multisets as well.

At a point $p\in P$, the only ambiguity in the amplitudes is the kernel of the matrix with rows
$$
 \left(j^a \xi_i(p)^j\right)_{i,a},\qquad j\in J.
 \tag{5}
$$
More precisely the difference between $(\psi_{ia}(p))$ and $(\Phi(u_{ia})(p))$ belongs to that kernel, and every such change preserves the observations. For simple powers when $J$ contains $0,\ldots,r-1$ this means equality of the sums within each group of equal $\xi_i(p)$. No individual amplitude at a collision is presumed identifiable.

In the infinite case this gives a dichotomy. Either the support sizes are uniformly bounded by (3), or they are bounded below by a positive multiple of $j$ for all sufficiently large $j\in J$. In particular no asymptotic regularity of the set of observed exponents is necessary.

## 2. The determinant is injective

Choose any $m$ distinct times $b_1<\cdots<b_m$ from $J$. Use the operator matrix
$$
 \mathcal V=\left(b_l^a T_i^{b_l}\right)_{l,(i,a)},\qquad D=\det\mathcal V .
$$
The determinant is a linear combination of at most $m!$ products of permutations.

On each orbit of the finitely generated abelian group $\Gamma=\langle T_i\rangle$, choose a base point. The orbit identifies with the quotient group $G$ by its stabilizer, and each $T_i$ acts by translation by some $g_i\in G$. From (1), $g_i-g_h$ has infinite order for $i\ne h$. Thus there is a homomorphism $\ell:G\to\mathbb Z$ with all $\ell(g_i)$ distinct. Indeed project away the torsion and choose an integral functional avoiding the finitely many annihilating hyperplanes. For one group of columns we can use any homomorphism.

The largest value under $\ell$ among the translations in the determinant is achieved by assigning the largest $m_i$ times to the largest $\ell(g_i)$ group, then the next largest times to the next group, and so forth. Exchanging a misplaced pair strictly increases the value. Within a group all permutations of the assigned times produce the very same translation. Their signed sum contributes a Vandermonde determinant in those distinct times, nonzero also when the first time is zero. The coefficient of the single maximizing translation is therefore a signed product of nonzero determinants. Applied to a nonzero finite vector on this orbit, this term alone contributes at maximum height and translates its highest part injectively. Thus $D$ is injective on every orbit and on $M$.

In particular any representation (3) is unique, by multiplication by the adjugate at the chosen times. Define
$$
 (w_{ia})=\operatorname{adj}(\mathcal V)(v_{b_l})_l,\qquad
 w_i(j)=\sum_{a=0}^{m_i-1} j^a w_{ia}.
$$
Applying $\Phi$ converts products of permutations to multiplication by the corresponding products of the $\xi_i$. By (2) and the adjugate identity,
$$
 Dv_j=\sum_i T_i^j w_i(j) \qquad(j\in J).
 \tag{6}
$$
Indeed both sides after applying $\Phi$ are the right side of (2) multiplied pointwise by the determinant of (5) restricted to the chosen rows. This does not divide by any function on $P$.

## 3. Isolating the contributions

Put $S_i=\bigcup_a\operatorname{supp}w_{ia}$. These sets are fixed after choosing the first $m$ observations, and under the finite hypothesis
$$
 |S_i|\le m_i\,m!\,s .
$$
Write $F\subset\Gamma$ for the set of translations appearing in $D$ and $f=|F|\le m!$.

For a given $j$ join two indices $x,y$ in $\operatorname{supp}v_j$ when $Fx$ and $Fy$ meet. The supports of the images under $D$ of different connected components are disjoint. Each component has nonzero image by injectivity. Call the time good if the sets $T_i^j S_i$ are pairwise disjoint and each component's union of sets $Fx$ meets at most one of the sets $T_i^j S_i$.

At a good time, group the components according to the unique such set they meet, which exists by (6). Let $v_{j,i}$ be the corresponding restrictions of $v_j$. Equation (6) then gives
$$
 D v_{j,i}=T_i^j w_i(j).
 \tag{7}
$$
In fact an overlap or any component meeting different groups yields
$$
 T_i^j x = \left(\prod_{\gamma\in F}\gamma^{a_\gamma}\right) T_h^j y,\qquad
 x\in S_i,\quad y\in S_h,\quad i\ne h,
 \quad |a_\gamma|\le|\operatorname{supp}v_j|.
 \tag{8}
$$
For an overlap take zero exponents. Otherwise follow a simple path in the component, using the common points of consecutive sets. Inside each set we move by the ratio of two elements of $F$. At most $|\operatorname{supp}v_j|$ such moves suffice. This proves (8).

Under (4) each choice of $i<h,x,y$ and exponents in $[-s,s]$ accounts for at most one time by (1), since two different times would give equal positive powers at $x$. There are at most $\binom r2(m\cdot m!\cdot s)^2(2s+1)^{m!}$ choices. At least $m$ good times remain.

Under the second hypothesis there are only finitely many candidate pairs of points $x,y$ from the $S_i$. When they are in different orbits (8) is impossible. In the same orbit, apply a homomorphism $\ell$ as in Section 2. The difference between the heights of $T_i^j x$ and $T_h^j y$ grows linearly in $j$ in absolute value. The right hand translation in (8) changes height by at most a fixed constant times $|\operatorname{supp}v_j|$. Hence all sufficiently large times on the sublinear subsequence are good.

At every good time, (7) and commutativity give
$$
 w_i(j)=D T_i^{-j}v_{j,i}.
$$
Interpolation at $m_i$ good times yields $w_{ia}=D u_{ia}$ for some $u_{ia}\in M$. Substitution in (6) and injectivity of $D$ prove (3). For $m_i=1$ we can take $u_{i0}=T_i^{-j}v_{j,i}$ at the same good time for every $i$. The assertion about (5) follows by applying $\Phi$ to (3) and comparing to (2). For consecutive rows starting with zero and simple powers use ordinary Vandermonde independence on the distinct values at $p$.

## 4. A sharp obstruction at linear growth

Use $X=\mathbb Z$, $\phi_n(z)=z^n$ on $P=\mathbb C^\times\setminus\{1\}$, with twists $1,z$ acting by identity and translation by one. At exponent $j$ take the sum
$$
 \frac{1-z^j}{1-z}=1+z+\cdots+z^{j-1}.
$$
The empty sum is allowed. These are finite multisets at every exponent but their supports have size $j$, so (3) cannot hold for these two twists on any unbounded set of times.

The theorem is algebraic. It does not establish independence or existence of a particular family of automorphic terms. Those are separate hypotheses in the source project.

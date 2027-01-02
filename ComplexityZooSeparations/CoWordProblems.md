# Which group co-word problems admit finite quantum or stochastic recognition?

Let $\pi\colon\Sigma^*\twoheadrightarrow G$ present a group by a finite monoid generating alphabet. Set $L_G=\{w\mid\pi(w)\ne 1\}$. All vector spaces have finite dimension. Matrices act on row vectors on the right in reading order.

**Theorem 1.** With unrestricted complex amplitudes and real stochastic probabilities,

$$
\begin{aligned}
L_G\in\mathrm{QRL}
&\iff G\hookrightarrow\mathrm U(d)\text{ for some }d,\\
L_G\in\mathrm S^{\ne}=\mathrm{NQL}
&\iff G\hookrightarrow\mathrm{GL}_d(\mathbb C)\text{ for some }d .
\end{aligned}
$$

The first class is strictly smaller even among co-word problems of finitely generated torsion-free nilpotent groups. In the first equivalence a single rejecting direction suffices when dimension is unrestricted. At fixed dimension this last assertion fails, with an [exact quadratic gap](SingleDirection.md).

The [QRL convention](https://complexityzoo.net/Complexity_Zoo%3AQ) uses unitary transitions and one final projection, with positive acceptance probability exactly on members. The [exclusive stochastic convention](https://complexityzoo.net/Complexity_Zoo%3AS) tests whether acceptance probability differs from a fixed cutpoint. Here NQL denotes the nondeterministic quantum language class for the Kondacs–Watrous model. Its equality with exclusive stochastic languages and the general distinction from the measure-once model are prior results [1]. Remscrim [2, Theorem 13] gives a sufficient condition using projective unitary groups, and [3, Section 4] studies fixed dimensions. We prove necessity by extracting a faithful action from the states reached by all words of a given group value.

## The unitary case

Suppose the state space has dimension $d$, the initial state is $\psi$, the transition product is $U_w$, and $R$ is the rejecting subspace. For each $g\in G$ define

$$
E_g=\operatorname{span}\{\psi U_w\mid \pi(w)=g\}.
$$

For any word $x$ of value $h$, one has $E_gU_x\subseteq E_{gh}$. Since the maps are invertible, a word of inverse value gives the opposite dimension inequality, and equality follows. Also $E_1\subseteq R$ and $E_g\not\subseteq R$ for $g\ne1$. Translating by an inverse separates any two different $E_g$.

Let $P_g$ denote the orthogonal projector onto $E_g$. On their complex span, the map $P\mapsto U_x^*PU_x$ permutes the spanning set by $P_g\mapsto P_{gh}$. It depends only on $h$, is unitary for the trace inner product and defines a faithful right action. In row coordinates its matrices give an embedding into a unitary group of degree at most $d^2$.

The same action on matrices gives a new automaton. Start at $P_1/\|P_1\|_{\rm HS}$ and reject on its line. A nonzero projection proportional to $P_1$ must equal $P_1$. Thus the line test is exact.

Conversely, given a faithful unitary representation $\rho$ of degree $d$, use the space $\mathbb C\oplus M_d(\mathbb C)$ with action $(z,A)\mapsto(z,A\rho(g))$. Start at the normalized vector $(1,I)$ and reject on its line. The fixed first coordinate forces the proportionality constant to be one, so rejection with certainty means $g=1$.

## Exclusive stochastic tests as matrix products

A language is exclusive stochastic exactly when it has a test $f(w)=uM_wv$ over the reals that is nonzero precisely on members. Indeed, absorb the initial distribution and left endmarker into $u$ and the right endmarker and final acceptance rule into $v$. Subtract the cutpoint times the all-ones column from $v$, using that the state probabilities sum to one.

For the converse let the dimension be $d$. Track states $(i,\sigma)$ with $\sigma\in\{1,-1\}$. Choose positive constants $\alpha,\beta,\gamma$ small enough to keep all the following probabilities in $[0,1]$. The left endmarker prepares $(i,\sigma)$ with probability $(1/d+\sigma\alpha u_i)/2$. On letter $a$, move from $(i,\sigma)$ to $(j,\tau)$ with probability

$$
\frac{1/d+\sigma\tau\beta M_a(i,j)}{2}.
$$

On the right endmarker accept with probability $(1+\sigma\gamma v_i)/2$. The initial and transition laws sum to one by cancellation of the signs. The vector of signed differences starts at $\alpha u$ and evolves by $\beta M_a$. The final probability is $1/2+\alpha\gamma\beta^{|w|}f(w)/2$, as required even on the empty word.

A faithful complex representation gives such a test. Regard it as a real representation by separating real and imaginary parts. The sum of the squares of the entries of $\rho(\pi(w))-I$ is zero exactly at the identity. Each entry is a scalar matrix product, constants use dimension one, and sums and products are realized by direct sums and tensor products respectively.

## Extracting a linear representation from the zero set

Assume now that the scalar test vanishes exactly on identity words. The trivial group is immediate. For nontrivial $G$, no product $M_w$ is zero, since any prefix can be extended to a nonidentity word. Choose a word of minimum matrix rank $r$ and append a word of inverse group value. Rank cannot increase and cannot drop below the minimum. We obtain a word $t$ with $\pi(t)=1$ and $\operatorname{rank}M_t=r>0$.

Let $V$ be the row image of $M_t$ over $\mathbb C$. Replace the initial row by $uM_t$ and each transition by $T_a=M_aM_t$ acting on $V$. Restrict the terminal functional to $V$. Each $T_a$ is invertible on $V$, because $M_tM_aM_t$ has rank $r$. The new product simply inserts copies of $t$ and therefore has the same zero set. The new initial row is nonzero by the same continuation argument.

Define $E_g$ as before with these new rows and transitions. Again $E_gT_x=E_{g\pi(x)}$, and the kernel of the terminal functional contains $E_1$ but no other $E_g$ in its entirety. Thus all $E_g$ are distinct and of one positive dimension $k$. In $\bigwedge^k V$ they determine distinct lines $\ell_g=\bigwedge^k E_g$. Indeed, wedging a generator of this line with a vector gives zero precisely for vectors of $E_g$. The induced transitions permute these lines by right translation.

We need an ordinary linear action of the group. A product fixing each line might scale different lines differently. The following construction removes exactly that freedom.

Let $W$ be the span of the lines, and choose a basis $e_i$ from their union. Join indices $i,j$ when some one line has nonzero coordinates at both. Write $W_C$ for the coordinate subspace of a connected component $C$. The algebra $\mathcal A$ of endomorphisms sending every $\ell_g$ into itself is exactly the algebra of independent scalars on the $W_C$. In fact a preserving map is diagonal in the chosen basis and equal on adjacent coordinates, and every line is supported in a single component.

Its commutant is $\mathcal B=\bigoplus_C\operatorname{End}(W_C)$, since a commuting map must respect the component projections. In turn the commutant of $\mathcal B$ is $\mathcal A$, by commuting with all matrix units within each component. Every induced word map $T$ on $W$ normalizes both algebras, since it permutes the lines bijectively. Consequently conjugation $B\mapsto T^{-1}BT$ acts on $\mathcal B$. Two words of the same group value have quotient preserving each line, hence belonging to $\mathcal A^\times$, so they induce the same conjugation. This gives a right action of $G$ by invertible linear maps. A word acting trivially commutes with $\mathcal B$ and therefore fixes $\ell_1$, forcing its value to be the identity. This proves the second equivalence.

## A separating group

Take the integral Heisenberg group of upper unitriangular matrices of size three. It is generated by $x=I+E_{12}$ and $y=I+E_{23}$ with central commutator $z=I+E_{13}$ of infinite order. Every element is $x^a y^b z^c$ for integers $a,b,c$. The first superdiagonal detects infinite order unless $a=b=0$, in which case powers of $z$ do so. Thus this is a torsion-free group of nilpotence class two and is already linear.

In any finite-dimensional unitary representation, the eigenspaces of $z$ are invariant under $x,y$. On an eigenspace of dimension $m$ with eigenvalue $\lambda$, the restricted commutator has determinant $1=\lambda^m$. Since a unitary is diagonalizable, the image of $z$ has finite order. No such representation is faithful. Theorem 1 gives $L_G\in\mathrm{NQL}\setminus\mathrm{QRL}$.

## Sources

1. A. Yakaryılmaz and A. C. C. Say, [Languages recognized by nondeterministic quantum finite automata](https://arxiv.org/pdf/0902.2081), especially Section 3.1, Theorem 1.
2. Z. Remscrim, [The Power of a Single Qubit](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2020.139), ICALP 2020.
3. Z. Remscrim, [The Limitations of Few Qubits](https://eccc.weizmann.ac.il/report/2019/182/download/#page=33), original 2019 report, Section 4.4.2.

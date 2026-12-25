# Thin rectangular matrix multiplication has rank $N^2\,\mathrm{polylog}\,N$ below inner exponent $1/2$

**Status:** written derivation, not independently audited. It is conditional on the correctness of Theorem 3.1 of the AI-generated manuscript *Number-on-the-Forehead Lower Bounds in $\mathsf{E}^{\mathsf{NP}}$ for Polynomially Many Players* (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026; [repository](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players), Hexagon 2612.07901), which its authors describe as checked only by AI agents. Below, "P3" means that manuscript.

Notation. $\langle a,b,c\rangle$ is the matrix multiplication tensor ($a\times b$ times $b\times c$). $R_F(T)$ is tensor rank over a field $F$. $\log$ is binary.

---

## 1. Statement

**Theorem A.** For every fixed real $0<\theta<1/2$ there is a constant $C_\theta$ such that for every field $F$ of characteristic $0$, every $N\ge 2$ and every integer $1\le m\le N^\theta$,
$$
N^2\;\le\;R_F(\langle N,m,N\rangle)\;\le\;N^2(\log N)^{C_\theta}.
$$
The same bounds hold for $\langle m,N,N\rangle$ and $\langle N,N,m\rangle$ (cyclic permutations of a matrix multiplication tensor have equal rank).

So multiplying an $N\times N$ matrix by $N^{0.49}$ vectors has bilinear complexity $N^{2}$ up to a polylogarithmic factor, over $\mathbb{Q}$, with exact (not border) rank. Coppersmith (1982) gave $O(N^2\log^2 N)$ for $\theta<0.172$; Uznański (arXiv 2610.10494) gave $\omega(1,\theta,1)=2$ for $\theta\le 1/2$, which is the weaker statement $R=N^{2+o(1)}$.

**Corollary A.2 (total arithmetic complexity).** Over $\mathbb{Q}$ the product of an $N\times m$ and an $m\times N$ matrix ($m\le N^\theta$) is computed by an arithmetic circuit with rational constants of size $N^2(\log N)^{O_\theta(1)}$.

**Corollary A.3 (all-inputs evaluation of $\mathsf{SYM}\circ\mathsf{AND}$).** Fix $0<\varepsilon<1/4$. A circuit $C(x)=g\big(\sum_{j=1}^s A_j(x)\big)$ on $n$ variables, with $g$ an arbitrary function $\{0,\dots,s\}\to\{0,1\}$ given as a table and each $A_j$ an AND of literals of arbitrary fan-in, with $s\le 2^{(1/4-\varepsilon)n}$, can be evaluated on all $2^n$ inputs (hence $\#\mathrm{SAT}(C)$ computed) by a deterministic RAM in time $2^n\,\mathrm{poly}_\varepsilon(n)$.

---

## 2. Two elementary tensor lemmas

Let $A$ be a finite-dimensional commutative $\mathbb{Q}$-algebra with a $\mathbb{Q}$-basis $1=\alpha_0,\alpha_1,\dots,\alpha_{r-1}$ (so $\dim_\mathbb{Q}A=r$). Let $U,V,W$ be finite-dimensional $\mathbb{Q}$-spaces and $T\in U\otimes V\otimes W$.

**Lemma 1 (descent from an algebra).** If $T=\sum_{t=1}^{\rho}a_t\otimes b_t\otimes c_t$ in $(U\otimes A)\otimes_A(V\otimes A)\otimes_A(W\otimes A)$, then $R_\mathbb{Q}(T)\le r^2\rho$.

*Proof.* Write $a_t=\sum_i a_t^{(i)}\alpha_i$, $b_t=\sum_j b_t^{(j)}\alpha_j$ with $a_t^{(i)}\in U$, $b_t^{(j)}\in V$. Let $\pi:W\otimes A\to W$ be the $\mathbb{Q}$-linear projection onto the $\alpha_0$-coordinate; it is the identity on $W=W\otimes 1$. Since $T$ has rational coefficients, $T=(\mathrm{id}\otimes\mathrm{id}\otimes\pi)(T)$, and
$$
(\mathrm{id}\otimes\mathrm{id}\otimes\pi)(a_t\otimes b_t\otimes c_t)=\sum_{i,j}a_t^{(i)}\otimes b_t^{(j)}\otimes\pi(\alpha_i\alpha_jc_t),
$$
which has at most $r^2$ rational rank-one terms. $\square$

**Lemma 2 (coefficient extraction).** Let $e_1,\dots,e_s$ be indeterminates and let $T'\in U'\otimes V'\otimes W'$ (over $A$). Suppose there are $A[e_1^{\pm1},\dots,e_s^{\pm1}]$-linear maps $\phi,\psi,\chi$ on the three legs, all of whose matrix entries have every exponent in $[-D,D]$, such that the coefficient of $e^{0}$ in $(\phi\otimes\psi\otimes\chi)(T')$ equals $T$. Then $R_A(T)\le(6D+1)^s R_A(T')$, where $R_A$ counts rank-one terms over $A$ as in Lemma 1.

*Proof.* Multiply each of the three maps by $e_1^{D}\cdots e_s^{D}$; now all entries are polynomials of degree $\le 2D$ in each variable, the image is a polynomial of degree $\le 6D$ in each variable, and $T$ is its coefficient of $e^{(3D,\dots,3D)}$. For a single variable, a coefficient of a polynomial of degree $\le 6D$ is a fixed rational combination of its values at $6D+1$ distinct rationals (Lagrange interpolation); iterating over the $s$ variables, $T=\sum_{\mathbf{q}}\lambda_{\mathbf{q}}(\phi(\mathbf q)\otimes\psi(\mathbf q)\otimes\chi(\mathbf q))(T')$ with $(6D+1)^s$ rational points $\mathbf q$ (all coordinates nonzero, so the Laurent maps are defined). Each summand is a restriction of $T'$, of rank $\le R_A(T')$. $\square$

Restriction (applying $A$-linear maps on the legs), direct sums and taking sub-blocks never increase rank, and $R_A(\langle 1\rangle^{\oplus\rho})=\rho$.

---

## 3. What the construction of P3, Theorem 3.1, supplies

P3 proves Theorem 3.1 (single rectangular products, time $N^2\,\mathrm{poly}_\theta(1+\log N,w)$) by an explicit chain of tensor conversions. Reading Sections 3.1–3.4 of P3, the chain has the following shape. All quantities depend on $N$ through $h=\Theta_\theta(\log N)$; $q,R$ are constants depending only on $\theta$.

1. **Start.** A unit tensor $\langle 1\rangle^{\oplus\rho_0}$ ("scalar products"). P3 states that every stage, *including the initial scalar multiplications*, has total volume at most $N^2\,\mathrm{poly}_\theta(h)$, so $\rho_0\le N^2\,\mathrm{poly}_\theta(h)$.
2. **Steps.** A constant number (depending on $\theta$) of steps, each one of: a supply rule (evaluation/interpolation with fixed rational coefficients; a restriction); a split rule (Laurent substitution in a fresh variable $e$, then extraction of $[e^0]$); the sector separation of Lemma 3.3 (vector test realised in the cyclotomic ring $\mathbb{Q}[\omega]/(\omega^{Q/2}+1)$ by summing $I$ twisted copies, plus a scalar Laurent degree test); disposal (restriction); pool reindexing and truncation (restriction).
3. **Degrees and rings.** P3 states: "Since there are constantly many steps, each with $\mathrm{poly}_\theta(h)$ degree ranges and root-ring dimension, coefficient extraction at an earlier step commutes with later linear maps", and the work keeps "full Laurent coefficient arrays so negative powers never truncate". Fresh variables and fresh root symbols are used per step.
4. **End.** The result contains $M=\lceil N/a\rceil\lceil N/d\rceil$ disjoint copies of $\langle a,b,d\rangle$ with $b\ge m$, which tile (with zero padding) one $\langle N,m,N\rangle$.

Since the extractions commute with later linear maps, the whole chain is equivalent to: one restriction over $A[e_1^{\pm1},\dots,e_s^{\pm1}]$ of $\langle 1\rangle^{\oplus\rho_0}$, followed by one multi-variable coefficient extraction, where

* $A$ is the tensor product over $\mathbb{Q}$ of the constantly many root rings $\mathbb{Q}[\omega_t]/(\omega_t^{Q_t/2}+1)$, so $r=\dim_\mathbb{Q}A=\prod_t Q_t/2=\mathrm{poly}_\theta(h)$ (each $Q_t=2^{2f+8Rf}$ with $f=\lceil\log h\rceil$);
* $s=O_\theta(1)$ (one split variable and one scalar-degree variable per step);
* $D=\mathrm{poly}_\theta(h)$ (P3: scalar degrees $O(DQ^2)=\mathrm{poly}_R(h)$ and split degrees $O(l)=O(h)$).

The sum over the $I$ twisted copies of the vector test, and the final division by $I$, are linear maps with coefficients in $A$, i.e. restrictions. The ring $\mathbb{Q}[\omega]/(\omega^{Q/2}+1)$ is the $Q$-th cyclotomic field for $Q$ a power of $2$, but Lemma 1 needs only a commutative algebra, which covers their tensor product.

**Hypothesis (H).** The bookkeeping above is exact, i.e. the proof of P3 Theorem 3.1 is correct and the algorithm is the tensor chain described (no step uses data-dependent branching or bit-packing outside this algebraic model). P3 states that the RAM work consists of "additions, signed shifts, permutations, and fixed rational scalings or Fourier divisions", with "the single bilinear multiplication layer", which is consistent with (H).

---

## 4. Proof of Theorem A

*Upper bound.* Take $F=\mathbb{Q}$ first. By Section 3 and Lemma 2 (applied over $A$), the tensor $\bigoplus_{\mu\le M}\langle a,b,d\rangle$ has $R_A\le(6D+1)^s\rho_0$. Restricting to the tiles that meet the requested product and to the first $m$ inner indices gives $\langle N,m,N\rangle$ as a restriction of it, so $R_A(\langle N,m,N\rangle)\le(6D+1)^s\rho_0$. By Lemma 1,
$$
R_\mathbb{Q}(\langle N,m,N\rangle)\le r^2(6D+1)^s\rho_0\le \mathrm{poly}_\theta(h)^2\cdot\mathrm{poly}_\theta(h)^{O_\theta(1)}\cdot N^2\,\mathrm{poly}_\theta(h)=N^2(\log N)^{O_\theta(1)},
$$
using $h=\Theta_\theta(\log N)$. A rational decomposition is valid over every field of characteristic $0$, so $R_F\le R_\mathbb{Q}$. For bounded $N$ use the trivial decomposition of size $N^2m$ and enlarge $C_\theta$.

*Lower bound.* The flattening $W^*\to U\otimes V$ of $\langle N,m,N\rangle$ (output leg) is injective: the $N^2$ output entries $z_{ik}$ correspond to the linearly independent bilinear forms $\sum_jx_{ij}y_{jk}$. A rank-$\rho$ decomposition makes this flattening have rank $\le\rho$, hence $\rho\ge N^2$. $\square$

*Proof of Corollary A.2.* This is Theorem 3.1 of P3 read in the algebraic model, with the count of rational operations P3 gives ("total volume at most $N^2\,\mathrm{poly}_\theta(h)$ rational operations", and the per-step operation counts of P3 Lemma 3.3(3)), with ring elements represented on the basis of $A$ and Laurent coefficient arrays of length $\mathrm{poly}_\theta(h)$. Each product in $A$ costs $r^2$ rational operations. $\square$

---

## 5. Proof of Corollary A.3 (Williams-type evaluation lemma)

Split the variables as $x=(y,z)$ with $|y|=\lceil n/2\rceil$, $|z|=\lfloor n/2\rfloor$, and $N=2^{\lceil n/2\rceil}$. Each AND of literals factors as $A_j(y,z)=A_j^{(1)}(y)\,A_j^{(2)}(z)$, both ANDs of literals. Form the $0/1$ matrices $P\in\{0,1\}^{2^{|y|}\times s}$, $P_{y,j}=A_j^{(1)}(y)$, and $Q\in\{0,1\}^{s\times 2^{|z|}}$, $Q_{j,z}=A_j^{(2)}(z)$. Then $(PQ)_{y,z}=\sum_jA_j(y,z)$ is the number of satisfied ANDs, and $C(y,z)=g((PQ)_{y,z})$.

Set $\theta=1/2-\varepsilon$ (fixed, in $(0,1/2)$). Then $s\le 2^{(1/4-\varepsilon)n}\le 2^{\theta\lceil n/2\rceil}=N^{\theta}$ (because $(1/4-\varepsilon)n\le(1/2-\varepsilon)\cdot n/2$). The entries are $1$-bit integers and the products are at most $s$, so $w=O(n)$ bits suffice. Padding $Q$ with zero columns to $N$ columns, P3 Theorem 3.1 computes $PQ$ in time $N^2\,\mathrm{poly}_\theta(1+\log N,w)=2^{n}\,\mathrm{poly}_\varepsilon(n)$ (up to the constant factor from $2^{2\lceil n/2\rceil}\le 2^{n+1}$). Building $P$ and $Q$ costs $O(2^{n/2}\,s\,n)\le 2^{(3/4)n}\,\mathrm{poly}(n)$, and the $2^n$ table lookups of $g$ cost $2^n\,\mathrm{poly}(n)$. Summing $C$ over all inputs gives $\#\mathrm{SAT}(C)$. $\square$

*Remark (ACC counting).* In Williams' ACC satisfiability framework, a depth-$d$ $\mathsf{ACC}^0[M]$ circuit, after an OR over $2^{n-n'}$ partial assignments, becomes a $\mathsf{SYM}\circ\mathsf{AND}$ circuit on $n'$ variables of size $2^{(n-n'+\log s)^{c_{d,M}}}$ (Beigel–Tarui with the Allender–Gore construction). The admissible size in the evaluation lemma is $2^{\beta n'}$, with $\beta\approx 0.086$ along the route through Coppersmith's $\theta<0.172$, and $\beta=1/4-\varepsilon$ with Corollary A.3. This improves only the constant in the savings $n-n'=\Theta_{d,M}((\beta n')^{1/c_{d,M}})$, not its form.

---

## 6. Open questions

1. Does Theorem A hold at $\theta=1/2$ exactly, or over fields of positive characteristic? The interpolation and the Fourier division by $I$ need $|F|$ large and $\mathrm{char}\,F\nmid 2$. Over $\mathbb{F}_p$ with $p>(6D+1)$ and $p$ odd, the same proof seems to work after passing to a field extension containing the needed roots of unity, but we have not checked P3's denominators.
2. Is the polylog exponent $C_\theta$ bounded as $\theta\to 0$? Coppersmith's bound has exponent $2$.
3. What is the true polylog factor? Is $R(\langle N,m,N\rangle)\le C_\theta N^2$ for $m\le N^\theta$, or can a lower bound $R\ge N^2\cdot\omega(1)$ (or a border-rank lower bound above $N^2$) be proved in this thin regime?

## Credits

Theorem 3.1 and the tensor construction are from the P3 manuscript (JetBrains Research, Algorithms and Complexity Theory Lab), which adapts Uznański (arXiv 2610.10494). The evaluation lemma template is Williams' ($\mathsf{ACC}$ lower bounds, 2011/2014). The descent and interpolation lemmas are standard (Bini, Strassen).

# Extension, energy and spectrum

## Four new applications of the Manin–Ganz program

The common mathematical object is an integer solution vector. Its coordinates occur as degrees of maps on two-spheres, slopes of maps between elliptic curves, first Chern classes of projections and occupations of oscillators. The theorem below keeps the full solution vector through all four constructions. In particular it compares multiplicities even when one input has infinitely many witnesses.

| Manuscript | Result to scrutinize first |
| --- | --- |
| [Sobolev traces and the Dirichlet problem](Sobolev.md) | Theorems A and B put the first undecidable dimension at five for $W^{1,4}$ extension to $S^2$. The proof gives a sharp integrability test using the entire gradient distribution. |
| [Projective embeddings](Complex.md) | The global extension locus in one complete elliptic family of disjoint rational curves is any prescribed computably enumerable subset of a cyclic orbit. Every curve extends smoothly and Zariski locally. |
| [Ordered K-theory and operator algebras](Operators.md) | One continuous sentence recognizes each simply connected closed smooth four-manifold up to homeomorphism within this class. Already for $C(\mathbb{CP}^2)$ the parameter-free theory has exactly the complexity of true integer arithmetic. |
| [Finite-mode bosonic spectra](Quantum.md) | Degree six suffices for constant-error ground energy undecidability with a unique product ground state and a positive gap at each input. A different family realizes prescribed low spectra. |
| [Companion on the interval and square](Disk.md) | For existential values with semialgebraic parameters on finite polyhedra the cutoff is dimension two. Even a contractible square has the negative result. |

### Two different sources of difficulty

The graph and square paper uses a fundamental group with a hard word problem. It gives a low-dimensional threshold for **existential** formulas with parameters. In the four-manifold theorem, simply connected spaces already carry integer arithmetic via their intersection form. There the unrestricted quantifiers permit selection of a generator without naming a parameter. These two results have different hypotheses even though they both concern commutative C*-algebras.

## 1. A simultaneous realization theorem

Fix any integer polynomial $R(n,w)$, where $n\in\mathbb N$ and $w\in\mathbb Z^s$. Write
$$
B_n=\{(\epsilon,w):\ \epsilon\in\{-1,1\},\ R(n,w)=0\}.
$$
We may assume that the polynomial has no solutions at negative $n$, as in the definition of the input in [Complex](Complex.md). For the version with an arbitrary polynomial, take only parameters $[n]P$ with $n\ge0$ when comparing spaces. Negative slopes cannot give the same parameter by infinite order. The Hamiltonian always uses a nonnegative input register.

**Theorem.** There are fixed objects with the following descriptions, constructed from $R$. The object in each column is independent of the input integer. Only the indicated boundary map, parameter point, line or energy changes.

| Object | What realizes $B_n$ |
| --- | --- |
| Smooth compact oriented five-manifold with two boundary components | Distinct tuples of specified sphere degrees of smooth extensions of $f_n$ to $S^2$ |
| Smooth projective surface and smooth projective target over $\mathbb Q$ | Connected components of the complex scheme of algebraic extensions at $[n]P$ |
| A fixed existential norm test in $C(\mathbb{CP}^2)$ | Distinct tuples of designated line classes among exact solutions at the tautological line and its $n$th power |
| One nonnegative degree-six bosonic Hamiltonian with simple vacuum level zero | Joint number-sector labels with an eigenvector at $\lambda_n=1/(1+(n+1)^2)$ |

In the last row the number operators used for the labels are the arithmetic registers. Each such sector contributes a one-dimensional eigenspace at that level. In the second row each component is an affine space of the same dimension. In the first and third rows we count the displayed tuples, leaving all ways to realize a given tuple identified.

**Proof.** For the first row add one independent signed integer with square one to the polynomial system in [Sobolev, §3](Sobolev.md). Choose one first-sphere readout at a variable interface for each witness and the sign, using the orientation on the variable side. Ensure every variable occurs by cancelling terms. The two-class calculation forces exactly the rows, and the Whitehead product construction fills every solution. Thus the degree tuples are precisely $B_n$.

In the second row take the extension scheme of [Complex, §5](Complex.md). The input and gate coordinates can be divided by the sign $x_0$. The slope of that coordinate is precisely $\epsilon$, and the normalized witness coordinates are $w$. The identity $[x_0]t=[x_u]P$ and the infinite order of $P$ force $x_u/x_0=n$. The remaining gates have unique values. Thus its components are indexed by the same signed witnesses.

For the third row assign to each witness integer $a$ the line class $p(a)$ with Chern class $a$ times that of the tautological line. Use [Operators, §§2 and 4](Operators.md) to impose the same polynomial and sign equation with line variables and norm equalities. In taking the tuples use exact projection and partial-isometry solutions of the underlying equations, or round the near solutions as in the proof there. On the projective plane there is exactly one isomorphism class of lines for each integer, and the tests realize precisely ring addition and multiplication.

For the fourth row use [Quantum, §6](Quantum.md). In particular take the unique representation of each signed witness coordinate by a pair of naturals with product zero, one sign bit for $\epsilon$, and deterministic arithmetic gates. The scaled penalty separates every invalid sector from the low band. The readout oscillator places the ground level of every valid sector with output $n$ at $\lambda_n$. There is only one such eigenline per sector. Adding the distinguished sector costs one new ground state at zero. This proves the theorem. $\square$

Consequently the low band gives the exact identity
$$
\dim\ker(H-\lambda_n I)=|B_n|
=\#\pi_0(\mathcal H_{[n]P}).
$$
No assumption of finite-fold Diophantine representation is needed. We use Hilbert dimension, allowing countable infinity. The zero eigenvalue is isolated exactly when the set of nonempty input fibres is finite. Each positive $\lambda_n$ is separated from all the other listed energies. The formula counts distinct witnesses even when the set of admissible inputs is a singleton.

## 2. Four costs with the same computational strength

Choose $R$ so that $\{n:B_n\ne\varnothing\}$ is many-one complete among computably enumerable sets, by the Davis–Putnam–Robinson–Matiyasevich theorem and four squares. In the simultaneous theorem consider these costs on positive instances.

1. The infimum of the fourth Dirichlet energy of Sobolev extensions.
2. The least degree of a graph of an algebraic extension with fixed projective polarizations.
3. The least level of iterated barycentric subdivision of a fixed triangulated projective line $\mathbb{CP}^1\subset\mathbb{CP}^2$ at which all designated witness projections of some exact solution oscillate by at most $1/8$ in operator norm on every simplex.
4. The least total occupation of the arithmetic registers in a sector contributing to $\lambda_n$.

For each cost individually, **every total integer upper bound on its positive instances computes the halting problem**. Conversely an upper bound exists computable from the halting problem. Values of the bounding function on negative instances are immaterial.

**Proof.** Given any bound as oracle we obtain a finite search box for the witnesses at $n$, guaranteed to contain a solution if there is one. For the first cost use the scale argument of [Sobolev, §5](Sobolev.md) on the designated variable interfaces. For the second, [Complex, §7](Complex.md) bounds every slope squared by a fixed multiple of graph degree. The fourth bound controls both parts of every signed coordinate.

For the third, interpolate the projection matrices linearly from their vertex values on each triangle of the indicated subdivision. This gives Hermitian matrices within $1/8$ of the original projection. The entire straight-line homotopy stays within that distance, so spectral projection above $1/2$ preserves the line class. The Chern number on the projective line of the resulting projection is bounded by a constant times the number of triangles. Indeed on a standard reference triangle the interpolants have bounded derivatives independently of the physical triangle's shape. The spectral cut has bounded derivative by the resolvent integral on $|\zeta-1|=1/2$, with resolvent norm at most $8/3$. Integrating a fixed smooth representative of the first Chern class on the rank-one Grassmannian over each triangle therefore gives a uniform bound. Each subdivision multiplies the number of triangles by six. This bounds each witness in absolute value by $C6^j$ at depth $j$. The finite search argument works with fixed integer majorants of all geometric constants.

For the converse first ask a halting oracle whether the input is positive. If so find an integer witness by enumeration. The fourth bound follows directly and the second follows by enumerating the graph construction or bounding its intersection numbers from the slopes. In detail, on $S$ the pullback of each relative quotient line in (2) of [Complex](Complex.md) is $\mathcal O_S(1)$ by the ruling lemma. A very ample bundle can be chosen by tensoring their product with a sufficiently ample fixed external power on the base. Its pullback has numerical class given by this fixed relative contribution and a multiple of $\sum x_i^2$ times the fibre class. Intersect with the fixed source polarization as in §7 there.

For the first bound search for a simplicial extension with a boundary homotopy on the fixed triangulations. Put the homotopy in a collar. The resulting Lipschitz bound is computable from finitely many affine matrices up to fixed metric comparisons. One may work with the polygonal suspension markings throughout, or use the explicit homotopy to smooth degree maps in angular coordinates. In the latter case interpolate the colatitude between the identity and $2\arctan(\tan^n(\theta/2))$, keeping the same longitude multiplication for $n>0$. This has an elementary Lipschitz majorant in $n$, as do the fixed identifications of the polygonal suspensions with the round sphere. Zero uses a constant. The fourth power of a Lipschitz bound times a fixed geometric constant bounds the Dirichlet cost.

For the third bound enumerate piecewise linear approximations to all matrix entries, requiring the strict small defects of [Operators, §4](Operators.md). Use the semialgebraic rank-one projection model or a fixed semialgebraic triangulation. Exact witnesses exist, so the search terminates by density and real closed field decision. Round the line variables. Their classes satisfy the exact tests, so the partial isometries can be chosen anew for these very projections. The rounded entries are continuous semialgebraic functions. Search for the required subdivision depth using real closed field decision. This proves the converse. $\square$

## 3. Scope and review priorities

The simultaneous realization uses the direct sphere construction of [Sobolev, §3](Sobolev.md), the projective scheme calculation of [Complex, §5](Complex.md), the positive line tests of [Operators, §§2 and 4](Operators.md), and the sector separation and domain proofs of [Quantum, §§1–3 and 6](Quantum.md). All four use standard background theorems cited there. The broader statement for arbitrary simply connected smooth targets in [Sobolev, §6](Sobolev.md) additionally uses two results from the earlier project manuscript on cyclic covers. No unshared Alpöge assertion enters these arguments.

The degree comparisons in [Quantum](Quantum.md) are with [Chabaud, Joseph, Mehraban and Motamedi, Theorem 5.6 and Corollary 5.2](https://arxiv.org/pdf/2410.04274#page=79). The comparison concerns total oscillator degree with unbounded occupation. The uniqueness and positive gap of Theorem A there are individual promises. The single Hamiltonian counting components in this synthesis is a different construction, and has zero as an accumulation point whenever infinitely many input fibres are nonempty.

For independent review the most sensitive steps are the uniform tail lower bound at a critical exponent, rigidification of line bundles in nonreduced families, the parameter-free lattice test under arbitrary quantifier alternation, and self-adjointness and uniform energy separation on the oscillator sectors. The proofs were cross-read internally. Mathematical priority and independent validation remain open.

# A unique shortest scheme with a hard-to-count infinitesimal neighborhood

There are fully specified rational cubics for which the border rank and the unique shortest scheme can both be given with the input, yet computing the length of the **space of shortest schemes** is #P-hard. The length being counted is the multiplicity of a single point in a parameter scheme. It differs from the length of the spanning scheme itself, which is the supplied border rank.

We work over $\mathbb C$. All maps in the constructions can be defined over the rationals for rational input. We use [the common-plane argument](../CubicRankAndShortestSchemes/Transfer.md), [the three-slot classification](../CubicRankAndShortestSchemes/Incidence.md) and [the diagonal rank formula](../CubicBorderGap/CubicExact.md). The first two notes treat finite **reduced** completion loci. The point here is to retain infinitesimal structure.

## 1. A six-coordinate double point

For a symmetric matrix the cost of a diagonal completion is its rank. One may also discard coordinates at cost one apiece before completing the retained principal submatrix. At a fixed rank bound the ordinary completion scheme uses all minors one size larger than the bound, on diagonal variables only.

**Theorem 1.** There is a fixed rational matrix on six indices whose rank-three diagonal completion scheme is a single double point. No deletion attains cost three. Each diagonal entry generates the local algebra, and the leading five indices already cost three.

**Proof.** Take the six rows $u_i=(1,i,i^2)$ of $U$ for $1\le i\le 6$. Choose $M=\operatorname{diag}(1,2,1)$ and prescribe the off-diagonal entries of $P=UMU^t$. Any three rows are independent. The matrices $u_i^t u_i$ span the five-dimensional space of symmetric Hankel matrices by Vandermonde, and any five are independent. In particular $M^{-1}$ is outside their span.

After $j\le3$ deletions suppose a diagonal change gives rank at most $3-j$. If at least three diagonals were unchanged, their positive definite principal triple forces $j=0$ and the other entries are forced by Schur complementation. Otherwise eliminate the $q<3$ unchanged entries using their positive principal block. The two Schur complements differ by an invertible diagonal of size $6-j-q$, and have ranks at most $3-q$ and $3-j-q$. Thus $q=0$. With invertible diagonal change $D$ on retained indices $S$, nullity at least three implies

$$
 M^{-1}+U_S^t D^{-1} U_S=0
$$

by solving the kernel equation. This contradicts the Hankel test. Deleting the sixth coordinate shows that the leading five cannot cost less than three, and their original matrix attains three.

The tangent test is vanishing of the perturbed bilinear form on the kernel, by differentiating a Schur complement. A kernel basis has rows $u_i/g'(i)$ for $g(t)=\prod_{i=1}^6(t-i)$, by interpolation through degree four. The tangent space is one-dimensional and each coordinate of a nonzero tangent is nonzero by independence of any five squares.

No such tangent lifts modulo $t^3$. Otherwise write the deformed matrix as $P+tD'$ with $D'$ diagonal invertible, and take a kernel basis $V$ over $\mathbb C[t]/(t^3)$, possible by the rank-three pivot. Modulo $t^2$ we have $D'V=UL$ for an invertible three by three matrix $L$, by projecting the kernel equation modulo the column space of $U$ and cancelling $t$. Invertibility follows by reduction at zero. The kernel equation now gives

$$
 U^t(D')^{-1}U=-tM^{-1}\pmod {t^2},
$$

again impossible. A finite local complex algebra of embedding dimension one is a truncated polynomial ring, by Nakayama and nilpotence. The tangent and obstruction therefore give length exactly two and every diagonal displacement is a generator. $\square$

## 2. Linear sections of products of double points

**Theorem 2.** Given any rational homogeneous linear system $L\tau=0$ on $k$ variables, one can construct a rational symmetric zero-diagonal $Q$ with deletion cost $b$ such that its ordinary diagonal completion scheme at rank $b$ is

$$
 \operatorname{Spec}\mathbb C[\tau_1,\ldots,\tau_k]/
 (\tau_1^2,\ldots,\tau_k^2,L\tau).
$$

No minimizer deletes a coordinate. At the sole geometric completion any two distinct coordinate functionals restrict independently to the kernel. Every row of $Q$ has at least two nonzero off-diagonal entries. The sizes and bit lengths are polynomial. We take $k>0$ and omit zero equations.

**Proof.** Use disjoint five-index blocks from Theorem 1 with zero entries between blocks. Put $v=P_{[5],6}$ and $\lambda=P_{66}$. Each block $i$ has a nonzero vector $a_i$ of coefficients indexed by additional probes. Its columns against those probes form the matrix $v a_i^t$. Prescribe between distinct probes $j,l$ the entries $\lambda\sum_i a_{ij}a_{il}$. All diagonals of the input are zero. With $p$ blocks set $b=3p$.

The block floors force all probes to remain, and the retained part of each $v$ to be in the corresponding column space. Appending that column and its forced Schur diagonal gives the six-index test, so no old coordinate was deleted either. On the entire completion scheme each block has an invertible principal triple. Eliminating those triples forces all remaining entries by the minors. In particular for each block, dividing a nonzero probe coefficient gives the column $v$ and the corresponding forced sixth diagonal is $\lambda+\tau_i$ with $\tau_i^2=0$, by Theorem 1. Conversely this parametrization identifies the five-index choices with the double point subject to the column condition, since the sixth diagonal is recovered regularly from the triple. The probe diagonals are forced freely, while the remaining off-diagonal equations are precisely

$$
 \sum_i a_{ij}a_{il}\tau_i=0\qquad(j<l).
$$

These Schur operations are identities in the localized coordinate rings and work over arbitrary test bases.

First arrange that distinct rows of $L$ share at most one variable. Replace every occurrence by its own variable and link copies of each variable by consecutive equality equations. Each original row uses any variable only once, so any two resulting rows share at most one copy. Retain isolated variables. This replacement is an isomorphism on the displayed algebras.

Use one common probe and a probe per equation. The variable blocks have coefficient vectors $(1,L_{\cdot i})$. For a pair of row probes $j,l$, an unwanted equation with a nonzero coefficient has the form $c_i\tau_i=0$ with $c_i=L_{ji}L_{li}$. Create an extra block with coefficients $1,-c_i$ on these two probes and zero elsewhere. The extra block variable is forced to equal the common variable, and its square relation is redundant. There are polynomially many blocks and all coefficients have polynomial bit length.

At the residue point the kernel projects onto all probe coordinates simultaneously. It contains the two-dimensional kernel supported on each five-index block. That kernel projects onto any two of its five coordinates since the other three rows are independent. These facts prove the pair assertion. All entries within an old block off the diagonal are positive and each probe sees an entire block. $\square$

## 3. Recovering the nilpotents from a single cubic

**Theorem 3.** Let a symmetric zero-diagonal $m$ by $m$ matrix $Q$ have minimum cost $b$ with no minimizing deletion and finite, possibly nonreduced, diagonal completion scheme $C$. Suppose every row has at least two off-diagonal neighbors and every pair of coordinate functionals is independent on the kernel at each minimum. For the single cubic

$$
 F=\sum_i x_i^3+3z x^tQx+3z^2w
$$

the functors of length $m+2+b$ spanning schemes in the Veronese and Segre models are both represented by $C$. The rank threshold is the exact symmetric and ordinary border rank. The spanning schemes are diagonal even in independent slots.

**Proof.** We give the extension of [the earlier incidence proof](../CubicRankAndShortestSchemes/Incidence.md) and use its notation. A spanning family is finite locally free with the tensor functional factoring locally through restriction of sections. The canonical family for $D=\operatorname{diag}(d)\in C$ has the $m$ points $[x_i+d_i z]$ and the component at $z$ with vector quotient by $\ker(Q-D)$, pairing $Q-D$ into a socle line and coordinates as in the earlier proof. It exists over the full base by [Transfer, Theorem 1](../CubicRankAndShortestSchemes/Transfer.md). Over fields the earlier classification needs only finiteness of the set of completions. The torus is covered by finitely many closed sets, so one completion gives the common-plane identities for every value of the torus parameter. The rest of that field proof applies unchanged. The problem over nonreduced bases is that the recovered diagonal might vary with the torus parameter.

For each ordered pair of slots use unprimed and primed coordinates respectively and put $X_y=\sum y_iX_i$. For every numerical $u$ with all entries nonzero we have a completion $D(u)$ and the equations

$$
 (X_y+hW)(Z'-X'_q)=X_u X'_\rho,\qquad
 q_i=(Qu)_i/u_i,\quad \rho_i=(d_i-q_i)y_i/u_i,\quad
 h=\sum_i(2d_iq_i-q_i^2)y_i
 \tag{1}
$$

for every $y\in\ker(Q-D(u))$. Indeed the local-base argument in Transfer, Theorem 2 up to the use of reducedness gives precisely this assertion. The kernel there has its full expected rank by reducing on the canonical component at $z$ modulo the square of its maximal ideal. The pairing identities extend by perturbing the first section and cancelling a polynomial with unit leading coefficient. Thus the recovered completion is compatible with reduction of the base, but constancy in $u$ is not yet known.

First work over a local Artin base, inducting across an ideal $I$ killed by the maximal ideal, with $I^2=0$. Assume the family canonical modulo $I$. At the isolated point indexed by $j$, normalize the $j$th coordinate to one in every slot. This section exists since the finite flat family splits over the Artin base and the factor has rank one. Write its two lists of $X$ coordinates as $e_j+\alpha,e_j+\beta$, and its first $W$ coordinate as $\omega$. All corrections belong to $I$ and $\alpha_j=\beta_j=0$.

Fix $i\ne j$. Choose a residue kernel vector $y$ with $y_j=0,y_i=1$. For each $u$ lift it to the recovered kernel with those two entries unchanged, possible by the independent-pair assumption and the split rank of the matrix. Evaluate (1) on the section. Since $y_j=0$ exactly, all remaining terms involve a correction in $I$, so every other factor can be read in the residue field. In particular $d,y$ in the following equation are independent of $u$.
$$
 (\alpha^t y+h\omega)(d_j-q_j)=u_j\sum_l\beta_l(d_l-q_l)y_l/u_l .
$$

Take the coefficient of $u_i^{-2}$ and cancel the nonzero polynomial $(Qu)_i$. With $u_i=0$ this yields
$$
 \omega (d_j u_j-(Qu)_j)(Qu)_i=u_j^2\beta_i .
$$

Neither linear factor on the left is proportional to $u_j$, since both rows have a neighbor outside $\{i,j\}$. Thus $\omega=\beta_i=0$, as seen by applying arbitrary linear functionals on $I$. Repeat for all pairs and all slots. The isolated sections have no motion except their $Z$ coordinates. Substituting into (1) with $y_j$ a unit gives $d_j(u)=Z'_j$, where $Z'_j$ denotes the second-slot coordinate at the $j$th section. This proves independence from $u$.

Consequently the Laurent coefficient identities of Transfer hold over the base. To detail the last rigidity step, denote by $D_j$ the completion read in slot $j$, now indexing slots by $1,2,3$. On the remaining local component normalize $Z=1$ in each slot. The mixed identities give a common $W$ killed by all $X$ and with square zero. Between two distinct slots $a,k$ the matrix of products of their $X$ coordinates is $(Q-D_j)W$ with $j$ the third slot. Indeed off-diagonal entries follow directly, and multiplying the constant identity $X_a(y)=\sum_l d_{jl}y_l X_{al}X_{jl}$ by $X_{ki}$ for $y_i=1$ in $\ker(Q-D_j)$ gives the diagonal after cancelling $1-d_{ji}X_{ji}$, a unit fixing $W$.

The functional takes $W$ to one by the $WZZ$ tensor entry. For $y$ in the indicated kernel the constant identity places $X_a(y)$ in the span of $W$, so multiplying by slot $j$ puts $y$ in the kernel for slot $k$. All kernels agree, hence all diagonals agree by full support. Isolated weights are one by the pure entries. The unit, $W$ and a residue complement of the kernel lifted in any slot form a basis by flatness and Nakayama. Differences between corresponding $X$ coordinates in two slots kill $W$ and all $X$ in the third slot, so are multiples of $W$ by the product matrix. These multiples vanish by comparing the $XZZ$ tensor entries. The canonical description follows as in the earlier proof. This completes the induction.

For clarity about arbitrary bases, the incidence is a finite-type scheme here. On the Hilbert scheme of length $m+2+b$ subschemes take the open where restriction of trilinear sections is onto. It contains all spanning geometric fibres: each is canonical, and the sections $X_{1i}X_{2i}X_{3i}$ isolate the simple points while unit, vector and socle coordinates span on the remaining part. On the open, factoring the tensor through restriction is closed, by vanishing on the kernel. Fibrewise surjectivity implies surjectivity in families, so this represents the stated functor. Its support is finite by the field classification. It is thus Artinian. The Artin-base proof applied to its own local factors identifies it with $C$, with inverse reading the isolated coordinates. Diagonal containment gives the same result in the symmetric model. $\square$

## 4. Exact realization and hardness

**Theorem 4.** For every finite graph $G$ there is a single concise rational cubic with a unique shortest complex spanning scheme such that the Hilbert series of the local ring of its spanning incidence, graded by maximal-ideal powers, is the independence polynomial of $G$. In fact this local ring in either model is

$$
 \mathbb C[x_v:v\in V(G)]/(x_v^2,\ x_vx_w\mid \{v,w\}\in E(G)).
$$

The same construction realizes the squarefree face algebra of the barycentric subdivision of any nonempty finite simplicial complex.

**Proof.** For each edge introduce a square-zero variable equal to $x_v+x_w$, besides the square-zero vertex variables. Eliminating the edge variables imposes precisely the indicated products in characteristic zero. Apply Theorems 2 and 3. Squarefree independent monomials form a basis, and the natural grading agrees with the associated graded of the maximal ideal. Barycentric subdivisions are flag, so the complement of their edge graph works. For an empty graph on no vertices use one variable forced to zero. Conciseness follows by inspecting the $zw,x_i^2,z^2$ terms of the directional derivative. $\square$

**Theorem 5.** Computing the length of this incidence is #P-hard under polynomial-time Turing reductions, and deciding whether the $j$th maximal-ideal power is nonzero is NP-hard. These hold even with the exact border rank and the unique shortest scheme given. The cubic coefficients can be restricted to one finite rational alphabet, and all its shortest geometric schemes are smoothable.

**Proof.** By Theorem 4 the largest nonzero power is indexed by the independence number (allowing power zero). For counting, make a clique of possible consistent local truth assignments for each gate of a Boolean circuit, including a singleton test requiring the output true and a two-choice input test per input. Join assignments in different cliques whenever they disagree on any shared wire. Independent sets with size the number of tests correspond bijectively to accepting inputs. This gives the decision statement and hardness of extracting the corresponding coefficient. Replacing each vertex by $t$ mutually adjacent copies and each original edge by all cross edges evaluates the independence polynomial at $t$ when counting all independent sets. Interpolate at the first $|V|+1$ positive integers. The values have polynomial bit length. This proves the length assertion by the standard circuit characterization of #P.

The equation rows in Theorem 4 have bounded support with coefficients of magnitude one, and after occurrence splitting so do all equality rows. Each row pair shares at most one copy. The common-probe off-diagonal entries are therefore bounded sums from a fixed alphabet, as are all other entries. No input diagonal is prescribed beyond zero. The pivot ranks and the canonical scheme at the zero response displacements are explicit by the preceding proofs. The solution diagonals and quotient multiplication tables have polynomial bit length by the Schur formulas and rational elimination. Smoothability follows from the canonical socle algebra deformation. $\square$

The scheme being counted has one geometric point regardless of the independent sets. All of the counting information lives in its local ring. The prior reduced counting theorem instead encodes accepting inputs by distinct geometric points.

## 5. Recovering the graph without markings

**Theorem 6.** For the cubics of Theorem 4 the abstract local ring of the shortest-scheme incidence determines $G$ up to graph isomorphism. Thus isomorphism of these local rings is graph-isomorphism hard, even with all the supplied data of Theorem 5. This uses only the multiplication through order two in the local ring.

**Proof.** Let $\mathfrak m$ be the maximal ideal. In $\mathfrak m/\mathfrak m^2$ consider the cone of vectors squaring to zero in $\mathfrak m^2/\mathfrak m^3$. In the vertex basis the square has independent coordinates twice the products of coefficients on nonedges. Thus the cone is the union of the coordinate subspaces on cliques. Its irreducible components are exactly the subspaces on maximal cliques, including singleton maximal cliques. Their intersection dimensions give the size of every nonempty-index intersection of maximal cliques. By inclusion-exclusion these determine how many vertices have each exact list of containing maximal cliques. There are no vertices with empty list. Two distinct vertices are adjacent precisely when their lists meet. The zero-dimensional tangent space gives the empty graph. Conversely every graph isomorphism acts by permuting the generators. All operations defining the cone are intrinsic, so the argument applies to arbitrary local algebra isomorphisms. $\square$

**Theorem 7.** Fix a finite ordered vertex set and an increasing diagram of finite complexes $K_S$ on it indexed by subsets $S\subseteq[n]$. There is one cubic as in Theorem 4 and one fixed rational quadratic vector field as in [Flows, Theorem 2](Flows.md) with the following property. Its rational constant forcing depends effectively on $n$ program indices. For $B$ the nonhalting subset, a **fixed** affine section of the reduced complex Zariski closure of a fixed linear observation of its global attractor is isomorphic to the closed subscheme of the cubic incidence obtained by killing the coordinates of faces absent from $K_B$. All these sections are supported at one point. Their abstract local rings recover the barycentric subdivisions as abstract complexes, and their lengths equal the numbers of chains of nonempty faces, counting the empty chain.

**Proof.** Use the incomparability graph of the nonempty faces of $K_{[n]}$. Theorem 4 realizes its algebra in the incidence of one cubic. The indicated quotient kills a subset of the generators, leaving exactly the same algebra for the induced incomparability graph of $K_B$. These are nested closed subschemes in a single rational affine space with the fixed face coordinates. Apply the scheme selection theorem of Flows to this diagram. Theorem 6 recovers the incomparability graph, so its independent sets recover the subdivision. The length follows from the basis. For an everywhere empty face list use the ground field. This gives algebraic sections of observations, without asserting that a real point set alone records nilpotents. $\square$

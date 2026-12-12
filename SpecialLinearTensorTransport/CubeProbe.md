# Deterministic birthday search on independent cubes, uniformly over both input bases

Work over any fixed finite field $k=\mathbb F_q$. Write an $n$-cube as a trilinear form $T:X\times Y\times Z\to k$, in given coordinates. Comparisons satisfy $T'(gx,hy,jz)=T(x,y,z)$. Taking inverse transposes converts to the natural three-tensor action.

**Theorem.** There is a deterministic algorithm taking
$$
                     q^{n/2+O_q(\sqrt n)}
$$
time and space on every input, without an oracle, having the following guarantee. Draw one cube $T$ with independent uniform entries. With probability $1-O_q(q^{-n})$ the algorithm works **simultaneously** for every source in the GL orbit of $T$ and every target, even if both are chosen after seeing $T$. It lists the full transporter, hence witnesses and counts for every simultaneous determinant triple and the answer to special-linear TI. Every returned comparison is always valid. On exceptional orbits the list can be incomplete.

With external coins the time and space drop to $q^{n/2}n^{O_q(1)}$ with the same source guarantee and an additional failure probability at most $q^{-n^2}$. Outside this additional failure event a common choice of coins works simultaneously in the same sense.

The proof uses a complete local frame at corank two, then a way of reading the two random tapes from the cubes themselves. The second step has to handle identical inputs and every possible linear relation between the two inputs. Reading disjoint sets of entries in their displayed bases alone would give no independence guarantee.

## 1. The complete frame

Take $n\ge3$, treating smaller cases exhaustively. For $x\ne0$ write $M_x:Y\to Z^*$ for $T(x,-,-)$. Require rank $n-2$ and write $K_x=\ker M_x$. An ordered basis $y_1,y_2$ of $K_x$ gives two maps
$$
             A_i:X/kx\longrightarrow Z^*,\qquad
             A_i\bar u=T(u,y_i,-).
$$
Call $x$ good when this pencil is equivalent by common row and column operations to
$$
                 E=(e_1,\ldots,e_{n-1}),\qquad F=(e_2,\ldots,e_n)
$$
where the two displayed column lists specify the two respective maps.

The choice of kernel basis is immaterial. Model $E,F$ by multiplication by the two variables from binary forms of degree $n-2$ to binary forms of degree $n-1$. Every invertible change of the variables gives equivalent maps. The endomorphism equations $DE=EC$, $DF=FC$ give just simultaneous scalars. Indeed the overlapping columns imply $EC_{\bullet,i+1}=FC_{\bullet,i}$, so the next column is the preceding column shifted down with zero on top, and the preceding column has zero at its bottom. Thus the first column has only its first entry and $C,D$ are scalar. To recognize an equivalent pencil, solve the linear intertwining equations from $(E,F)$, requiring a one-dimensional space with invertible components at a nonzero solution. This also lists all its standardizing bases, $q-1$ choices.

Assume $Y\to X^*\otimes Z^*$ is injective, tested separately. For every good $x$ take all the kernel bases and all these standardizations. This gives ordered bases of $X/kx$ and $Z^*$ and hence of $Z$. In these coordinates take the lexicographically first nonzero vector in $\operatorname{im} M_x$ using a fixed alphabet order. List its $q^2$ preimages $y$. For each preimage, take the first basis vector $z$ of $Z$ with $T(x,y,z)\ne0$. Lift every basis member of $X/kx$ uniquely by the equation $T(u,y,z)=0$, and prepend $x$. In the resulting $X,Z$ coordinates take the reduced echelon basis of the image of $Y$ and pull it back to obtain the last missing basis.

Thus a good vector gives $O_q(1)$ frames in polynomial time. The set moves exactly under every comparison, including the actual basis vectors. Store the whole array of the form in each frame as its key. Equal keys recover a comparison by sending one frame to the other, and **each** comparison matching a sampled good vector to a sampled good vector occurs among these collisions.

## 2. Random cubes have many good vectors

For one fixed nonzero vector, $M_x$ is uniform. Rank $n-2$ has probability bounded below by a positive constant depending only on $q$, for example by requiring the first $n-2$ columns independent and the last two in their span. Given $M_x$ and a kernel basis chosen from it, the two maps $A_i$ are independent uniform matrices. By the endomorphism computation the probability of the required orbit is
$$
 p_n=\frac{|\mathrm{GL}_n(k)|\,|\mathrm{GL}_{n-1}(k)|}
                {(q-1)q^{2n(n-1)}}
 \ \ge\ \frac{q}{q-1}\left(\prod_{i\ge1}(1-q^{-i})\right)^2.
$$

For distinct projective directions $x,x'$ the two slices are independent. Given both ranks, their independent uniform kernel planes are disjoint except with probability $O_q(q^{-n})$, by counting lines. Condition on both slices with disjoint planes. In the pencil for $x$ the column pair at $\bar x'$ is fixed and linearly independent, since $M_{x'}$ is injective on $K_x$. The same holds with primes exchanged. The remaining columns, taken on a common complement of $kx+kx'$, are independent uniform in **both** pencils together, by restriction to $K_x\oplus K_{x'}$.

For a uniform pencil conditioned on any one prescribed independent column pair the orbit probability is
$$
            p_n/\big((1-q^{-n})(1-q^{1-n})\big).
$$
Indeed the desired orbit forces independence there, as seen by multiplying any nonzero binary form by the two variables. Row operations act transitively on independent pairs. Hence the covariance of the two goodness indicators is $O_q(q^{-n})$. Averaging over projective points also gives a diagonal contribution $O_q(q^{-n})$. By Chebyshev, outside probability $O_q(q^{-n})$ the good **vectors** have cardinality at least $\delta q^n$ for some fixed $\delta>0$.

We also use that with probability $1-q^{-n^2+O_q(n)}$ the $Y$ flattening is injective and the only stabilizer elements are scalar triples of product one. The first follows by testing each nonzero vector. For the second, for each mode matrix take the codimension of its largest eigenspace over the algebraic closure, and let $s$ be the largest of these three codimensions. For $s\ge1$ the fixed tensors have codimension at least $sn^2$. Triangularize the action on the other two modes together and solve successively for the $n^2$ vector blocks, each with at most $n-s$ free entries. For $s<n/2$ the large eigenvalue in each mode lies in $k$ by Frobenius, giving at most $q^{3+6ns}$ triples by rank factorization after scalar subtraction. For $s\ge n/2$ even the total $q^{3n^2}$ bound suffices. Summing proves the claim since zero is exceptional and only product-one scalar triples fix a nonzero form.

In any sample search deduplicate identical frames, sort keys, and test collisions. A key occurring on both sides has at most $(q-1)^2$ frames on either side under this stabilizer guarantee, by comparison against a single opposite frame. Skip common keys violating this cap. This gives the stated unconditional time control.

## 3. A short tape for a pair of lists

Fix a linear bijection $g:X\to X'$ and an arbitrary set $E\subseteq X$ of size at least $q^{n-b}$, where $b=O_q(\sqrt n)$. Put
$$
            \ell=\lceil(n+b)/2\rceil+2,\qquad L=q^\ell .
$$
For sufficiently large $n$, $\ell<n$. A single trial on each side generates $L$ pairwise independent uniform vectors by taking all values $Ru+v$ for $u\in k^\ell$, where $R$ is a uniform Toeplitz $n\times\ell$ matrix and $v$ is an independent uniform offset. For a nonzero difference of arguments the image under $R$ is uniform by using the first nonzero coefficient as pivot in successive rows. This uses at most $3n$ field symbols. Use independent tapes on opposite sides.

The count $N$ of index pairs with values $x\in E$ and $gx$ has mean $\mu=L^2 |E|/q^{2n}\ge q^4$. Pairs of tests with both indices distinct are independent. Tests sharing one index have joint probability $|E|/q^{3n}$, so
$$
                   \operatorname{Var}N\le\mu(1+2L/q^n).
$$
In particular the probability of no hit is at most $1/2$.

There is a constant $C_q$ so that two independent uniform tapes of length $C_q n^2$ symbols suffice for a miss probability at most $q^{-10n^2}$ with $O_q(n^2)$ trials. Here are details to keep the tape length quadratic. Use the eight-neighbor torus walk on $(\mathbb Z/q^{2n}\mathbb Z)^2$ of [Hoory, Linial and Wigderson, Construction 8.1 and Theorem 8.2](https://webusers.imj-prg.fr/~julien.marche/Ref_GL_GT/LinialHooryWigderson_expander_survey.pdf#page=65). Its normalized second eigenvalue is at most $5\sqrt2/8$. Use the $4n$ digits of a uniform starting vertex and of successive vertices as trial seeds by a fixed bijection of digits with field elements. At each step use a fixed number $r$ of fresh symbols with $q^r\ge32$, allocating $\lfloor q^r/16\rfloor$ outcomes to each edge and the rest to staying. This makes the spectrum nonnegative and the nonconstant norm at most $\rho=1-(1-5\sqrt2/8)/4<1$.

The product walk on the two tapes has the same bound. Compress its transition operator to the bad set of vertex pairs that miss. Its norm is at most $(1+\rho)/2$ by splitting each supported unit function into constant and orthogonal parts, since the squared constant projection is at most $1/2$. Thus the probability of staying bad for $t$ transitions is at most $((1+\rho)/2)^t$. Taking a sufficiently large constant times $n^2$ transitions proves the tape bound.

This already proves the randomized claim. Take $b=\lceil\log_q(1/\delta)\rceil$, and for each pair of basis changes of the original cube take as $E$ the good vectors on the first copy, and as $g$ the induced comparison in the first mode. There are at most $q^{6n^2}$ such pairs. Every possible comparison between two copies arises from one such pair. Nonisomorphic targets give no equal keys.

**Polynomial advice.** There is even a fixed pair of tapes per dimension giving $q^{n/2}n^{O_q(1)}$ time for every cube satisfying the density, injectivity and stabilizer conditions. Use $O_q(n^3)$ steps instead, to get miss probability $q^{-10n^3}$, and include all $q^{n^3}$ possible original cubes in the union bound. The next step avoids any advice.

## 4. Reading both tapes from the inputs

Set $d=\lceil\sqrt{C_q n}\rceil$. We specify two deterministic procedures, one per side. They use only their own displayed cube. In a mode dual, a block of coordinate dimension $a$ means the span of the first $a$ coordinate covectors. Within such blocks enumerate subspaces in fixed echelon bases.

On the source side enumerate the following choices.

* $A\subset X^*$ a hyperplane in the block of dimension $d+1$.
* $B\subset Y^*$ of codimension two in the block of dimension $d+2$.

On the target side use $A'\subset X^{\prime *}$ a hyperplane in the block of dimension $2d+1$, and $B'\subset Y^{\prime *}$ of codimension two in the block of dimension $d+2$. In addition choose any $d$ of the $2d$ basis indices in $A'$.

For each choice extend the ordered bases to full dual bases by a fixed procedure, and read the coefficients of the input tensor in these bases. Use the $d\times d\times n$ array on the selected first-mode indices, all indices in the chosen second-mode space and all third-mode indices, using all of $A$ on the source side. Truncate to the needed tape length. Feed this to the sampler and combine all sampled vectors per side for the frame search.

For a fixed pair of basis changes giving cubes $T_1,T_2$ from the random $T$, let $(g,h,j)$ be the comparison from the first copy to the second. Write $G_X=(g^{-1})^*$ and likewise for $G_Y,G_Z$, so $T_2=(G_X\otimes G_Y\otimes G_Z)T_1$. For each choice of the four spaces define
$$
 E=\{x\text{ good for }T_1:
     x\in A^\perp,\ K_x\subseteq B^\perp,\quad
     gx\in(A')^\perp,\ hK_x\subseteq(B')^\perp\}.
$$
Every good vector belongs to some such set. A single vector cuts out at most one linear equation on the first block, and a two-plane cuts out at most two on the second. The total number of choices, even including the extra target indices, is bounded by $q^{12d+12}$ by counting annihilator bases and using $\binom{2d}d\le 2^{2d}$. Thus on the density event at least one choice has $|E|\ge q^{n-b}$ with
$$
                b=12d+12+\lceil\log_q(1/\delta)\rceil.
$$
Use this $b$ in the deterministic sampler.

**Independence claim.** For every fixed pair of changes and four spaces, there is a choice of the target indices for which the two displayed tapes are independent uniform even conditionally on $E$.

To see this, allow arbitrary source perturbations in
$$
                      S=A\otimes B\otimes Z^* .
$$
Write $P:X^*\to k^d$ for the source coefficient projection onto $A$ in the extended basis. Inside $A'$ choose a $d$-plane $U$ in the kernel of $P G_X^{-1}$, possible because $\dim A'=2d$. Choose the target indices to be a nonsingular row minor on $U$ in the basis of $A'$. Allow arbitrary target perturbations in
$$
                       S'=U\otimes B'\otimes Z^{\prime *} .
$$
Only the proof chooses $U$. The algorithm enumerates just the index sets.

Pull these target perturbations back to the source. They do not affect the source array because of $P G_X^{-1}U=0$. Source perturbations in $S$ vary the entire source array bijectively, and perturbations in $S'$ vary the entire target array bijectively by the chosen minor. The resulting map to the pair of arrays is block triangular with invertible diagonal blocks. Hence these perturbation spaces form a direct sum in common coordinates.

Moreover $E$ is constant on every coset of this sum. For a member $x$ the entire slice at $x$ is unchanged by both perturbations, by the first-mode annihilations. Its kernel stays fixed, and the restriction to $X\times K_x\times Z$ stays fixed by the second-mode annihilations. These data alone certify goodness. Applying the same reasoning to the negative perturbation proves equality of sets. This is why the other entries used later to lift frames need not be independent of the tapes.

Since $T_1$ is uniform, conditioning on any such coset gives a uniform pair of arrays, proving the claim. The choice of minor used for this argument is fixed before the random tensor is drawn.

For each fixed pair of changes and four spaces, the chance that $E$ is large enough but there is no hit using the specified minor is consequently at most $q^{-10n^2}$. Union over at most $q^{6n^2+12d+12}$ choices. Together with Section 2 this proves simultaneous success, since the density event ensures at least one large eligible set per comparison. The polylogarithmic factors in sorting and the polynomial number of walk steps are absorbed in the claimed bound. Finitely many dimensions where the blocks or sampler do not fit can use exhaustive comparison.

## 5. Relation to earlier approaches

The birthday exponent in the cubic format is familiar. [Narayanan, Qiao and Tang, Sections 3–4](https://csrc.nist.gov/csrc/media/Events/2024/fifth-pqc-standardization-conference/documents/papers/finding-isomorphisms-between-trilinear-forms.pdf#page=9) use a corank-one invariant and discuss heuristic assumptions. [Couvreur and Levrat](https://opencryptology.org/2025/596) use matrix-code conjugacy and the hull. Here the rank choice makes the **entire** frame recoverable by a rectangular pencil with scalar endomorphisms. The additional deterministic argument pays a subexponential loss for two independent tapes conditional on precisely the data that make the matching probes useful. In particular there is no independence hypothesis for different keys or for a target generated from the source.

For the independent-entry question compare [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8). The shared-index viewpoint of OpenAI's [Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) motivates separating the common comparison index from the two sources of variation. The proof here is finite linear algebra and sampling, with no use of an approximation theorem.

[CubeEscape](CubeEscape.md) and [Words](Words.md) concern equivariant maps before any vector is chosen. Here the nonsquare pencil is available only after choosing a vector. The sampled lists themselves need not transform equivariantly, as would be required in the simultaneous lift model of [Aligned](Aligned.md) and [MaximalWeight](MaximalWeight.md). Both the exponential cost and exceptional orbits remain obstacles to the unrestricted polynomial reduction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

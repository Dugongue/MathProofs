# One extra term over multivariate polynomial rings

Let $T$ be the [pencil with prescribed minimum height](Rank.md). Put $R=\mathbb Z[t_1,\ldots,t_k]$ and $N=r^k$. In a grouped product the row indices combine, the column indices combine, and the slice indices combine. Then

$$
 \operatorname{rank}_R\left(\bigotimes_{\nu=1}^k T(t_\nu)\right)=N+1 .
$$

This equality persists upon substituting nonzero integer polynomials in any finite number of variables for the $t_\nu$, provided at least one is nonconstant. By contrast every integral specialization has rank $N$, as does the polynomial tensor after inverting **any** prime. In particular for the single indeterminate $t$ the ranks at successive grouped powers are exactly $r^k+1$. Their $k$-th roots tend to $r$.

The upper bound below extends the triangular denominator method of [Undecidable integral tensor rank with one variable entry, Section 8](https://hexagonmath.org/pdf/2612.02756v1). Over a polynomial ring a nonzero polynomial modulo a prime need not be a unit. We therefore change bases separately in each block to make the relevant coefficients **constant units** modulo selected primes.

## Data from a single slot

Here are the precise properties of the cited construction used below. Its slices are an integral split basis $(D_\nu,\mathcal F)$, where $D_\nu$ is the exceptional slice with pivot 1 and $\mathcal F$ is a list of simple matrices of pivot zero. By Sections 4–5, for $p=5$ and for primes $p\ge7$ with $p\equiv1\bmod3$, there is a simple matrix

$$
 A_{\nu,p}=D_\nu+\sum_{f\in\mathcal F} a_{\nu,p,f} f
$$

with factors and coefficients over $\mathbb Z[1/p][t_\nu]$. Use the switch $H=2$, with the other stored data constant. The equation involving the external input vanishes identically. The terminal free coordinate $o=E_{ij'}$ in the cited notation has coefficient $Y_p^{2K-1}$ with $Y_5=2/5$ and $Y_p=(p-1)/p$ for the other primes, by its terminal copy construction. In particular this coordinate is **constant**, reducing to 1 at 5's choice and 0 at every other choice modulo 3. Only this coordinate needs such control. The switch solutions and the factorization over the indicated polynomial rings are as in [the localization proof](Rank.md).

## Trees of simple matrices

A rooted tree on $\mathcal F$ with root $o$ can be arranged so each parent shares a common left factor with all its children or a common right factor with all of them. Moreover either side can be requested at the root.

For completeness, $\mathcal F$ consists of free cells and horizontal or vertical adjacent cell sums. The shared row or column of an edge is nonzero. There is a reserved row and a reserved column free at every nonzero opposite index, with no paths using either. For the left choice attach all other free cells and horizontal edges of the root row to the root. From the free cell in the reserved column attach the other free cells of that column. From each such cell cover the remaining free cells and horizontal edges of its row. Then from the cells of the reserved row cover the vertical edges of their columns and any free cells in row zero. Each attachment has the claimed common factor and covers only previously unattached vertices. Transposition gives the right choice, using the same root.

For an ordered product of such lists take a tree on the first factors with the last factor at its root. At each vertex attach the remaining copy of the last tree, choosing its root side to match the existing children of that vertex, either side if there are none. Old and new children share that same grouped factor with the parent. Induction gives a tree on the product list rooted at the word of all $o$'s. The empty product has one vertex.

Suppose a vector in this basis has root coefficient a nonzero rational constant. Choose finitely many primes avoiding its numerator and all coefficient denominators. In the product of the residue polynomial rings the root coefficient is a unit. Process parents before children. Replace the parent vector $P$ by

$$
 P+\sum_{Q\text{ child}} n_Q Q.
$$

If the current coefficients are $c_P,c_Q$, choose $n_Q$ reducing to $(c_Q-1)/c_P$ at all selected primes by coefficientwise Chinese remaindering. Every child coefficient becomes 1 modulo these primes. Previously secured coefficients persist. The shear is integral polynomial and unimodular, and the new parent is simple because parent and children are still unchanged when used. Only the root vector has a nonzero original root coordinate, and that coordinate is 1. These statements also hold for the one-vertex case.

## Triangular blocks

Index the original product basis by the subset $S$ of slots using $D_\nu$ and a word on $\mathcal F$ in its complement. Order blocks by decreasing $|S|$. Write $B_*=\bigotimes_\nu A_{\nu,5}$. We construct a rational polynomial basis in which to expand $B_*$. At each block first subtract the already determined contributions of earlier blocks. Read the residual on that block in its original coordinates.

For each nonempty $S$ we will shear the complementary product basis by the tree procedure and assign one **distinct fresh** prime $p_\alpha\ge7$, congruent to 1 modulo 3, to each word $\alpha$ in this block. Replace the $D_\nu$ slots of that column by $A_{\nu,p_\alpha}$. Keep its sheared complementary vector. The result $V_\alpha$ is simple, and terms off its block go only to proper subsets. The diagonal block is the unimodular shear. In the empty block use the original simple basis with no denominator prime.

Here is the induction making the choices possible. The residual coefficient at the all-root word of any block is a rational constant with denominator prime to 3 and residue 1 modulo 3. For $B_*$ this follows from $Y_5$. A previous block indexed by $S'\supsetneq S$ contributes to this coordinate only through its own root column, because the other sheared columns have zero original root coordinate. Its expansion coefficient is the previous residual root coefficient, unchanged by the shear. It is multiplied by the product of terminal coordinates for the newly dropped slots in $S'\setminus S$, all constants zero modulo 3. This proves the induction. In particular the current root is nonzero independently of the parameters.

Choose the fresh primes avoiding this root numerator and the finitely many current denominators, possible by Dirichlet's theorem. Shear as above. In the resulting expansion $B_*=\sum b_\alpha V_\alpha$, each $b_\alpha$ of a nonempty block is a polynomial with denominators prime to its own $p_\alpha$ and reduction a nonzero **constant** there. Later choices cannot affect it. The full change of basis has determinant one.

## Generating the integral lattice

Clear each $V_\alpha$ by a power of its assigned prime sufficient to clear its two factors separately, keeping it simple. Clear $B_*$ similarly by a power of 5. Denote the resulting $N+1$ simple integral polynomial matrices by the enlarged list. The determinant of the first $N$ in the original basis is the product of the clearing powers. Replacing column $\alpha$ by the cleared $B_*$ gives, up to sign, its clearing power of 5 times $b_\alpha$ times **all the other** column clearing powers. Thus this minor reduces to a nonzero constant modulo $p_\alpha$.

No maximal ideal of $R$ contains all these minors. Any such ideal would contain a prime factor of the first determinant, contradicted by the corresponding replacement minor. The minors generate the unit ideal, so the columns span $R^N$ by the adjugate identity. Expressing each original slice in these generators and collecting its coefficients into third factors proves the upper bound. It remains valid under arbitrary polynomial substitutions.

## Lower bound and distinctions

For substituted polynomials as in the theorem, restrict to an integer line where every nonzero polynomial retains its degree. Choose a direction avoiding the zeros of the product of their leading forms by integer density. For large positive integers on the line every input is nonzero and at least one grows at least linearly in absolute value. The grouped recovery statement in [the pencil proof](Rank.md) then forces exponentially growing factor height at length $N$. Polynomial factors cannot achieve that. The split flattening excludes shorter decompositions. This proves equality, including the diagonal substitution.

At constant integer inputs tensoring the known minimum decompositions proves rank $N$, even if some inputs are zero. Over each prime inversion tensor the polynomial bases from the one-slot proof. Neither operation supplies a length-$N$ decomposition over the original polynomial ring.
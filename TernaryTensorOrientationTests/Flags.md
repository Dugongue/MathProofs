# Recovering determinants with no supplied target flag

Write $F=\mathbb F_3$ and use ordinary tensor systems as in [linear feasibility](Labels.md). Let $V,V'$ be two based roles of dimension $n$. We ask for a comparison whose map $g$ on them has a specified determinant. All point tests below are ordinary comparisons with extra marked vectors or labels. The sets of possible images are **not** queried by the reduction. They enable variables inside a single ordinary tensor instance.

## Linear operations with forced outputs

A set of homogeneous linear equations with permitted variables realizes a matrix $A$ if, for every input $x$, the system has a solution and all solutions return $Ax$. We use this on the branch where the original comparison exists, always conjoining that comparison. Outputs of separate copies can be added or composed. To sum alternatives for a scalar input, split the input into scalars adding to it. Enable one summand per affirmative test, with independent variables. If all enabled alternatives realize the same scalar multiplier and at least one is enabled, their sum realizes that multiplier. For a conditional subsystem gate **all** its variables including its input, so a disabled copy contributes exactly zero. Multiple permissions use conjunction on their comparison instances.

Here and below even a polynomial-degree field extension is allowed by expansion into base coordinates. Given such realizations for the entries of a square matrix one obtains a polynomial-size realization for multiplication by its determinant. To see this, evaluate an acyclic weighted path sum in topological order, copying the entry systems once per edge. For the determinant, write a trailing principal matrix as
$$
 M=\begin{pmatrix}a&r\\ c&B\end{pmatrix}.
$$
Then modulo $z^{n+1}$,
$$
 \det(I-zM)=\det(I-zB)
 (1-za-z^2 r\sum_{i=0}^{n}(zB)^i c).
$$
This follows by block elimination over formal series. Each parenthesis has a polynomial layered path graph, since each $rB^ic$ is a sum over walks. Concatenate these graphs for the trailing matrices, tracking degree from zero to $n$. The coefficient of $z^n$ is $(-1)^n\det M$ for the original matrix. This avoids any division by characteristic-dependent integers or selection of a witness inside a linear system.

Use a field extension $K$ with an element $t$ of degree greater than $n^3$. One may take a root of $X^{2^{k-1}}+1$ with $k\ge3$ minimal such that $2^{k-2}>n^3$. Its order is $2^k$ and the degree is $2^{k-2}$ by $v_2(3^{2^s}-1)=s+2$ for $s\ge1$. Factorization over the fixed base is deterministic polynomial time by Berlekamp's algorithm. For $0\le r\le n$ put
$$
 B_r=(t^{ij})_{1\le i\le r,\ 1\le j\le n}.
$$
This is a form of the [Gabizon–Raz rank-preserving map](https://eccc.weizmann.ac.il/report/2005/108/). It is invertible on the scalar extension of every $r$-space defined over $F$. Indeed choose basis vectors with distinct increasing last nonzero positions $d_j$. In the determinant after applying $B_r$, the greatest exponent $\sum_j j d_j$ occurs uniquely by strict rearrangement, with nonzero coefficient. The degree bound suffices. Crucially the matrices are nested by rows.

## One-sided flags of arbitrary depth

**Theorem 1.** Given an ordered source basis $v_1,\ldots,v_n$, suppose every projected source automorphism sends $v_i$ to $v_i$ plus a combination of preceding basis vectors. For each $i$ assume a polynomial-size list containing all possible $gv_i$, possibly with false candidates. Then a specified determinant reduces to one ordinary TI. No target flag, orbit sizes or generators are needed. The conclusion is a promise reduction if these hypotheses are promised.

Use the point tests $gv_i=y$ for list entries $y$. For $r=i-1$ the span $W$ of all enabled images for the first $r$ positions equals $g\langle v_1,\ldots,v_r\rangle$ for every comparison. Every two enabled images at position $i$ differ by an element of $W$. Realize a column on input $\alpha\in K$ by the following equations:
$$
 u=\sum_y a_y y,\quad \sum_y a_y=\alpha,\quad
 w\in W_K,\quad B_r w=B_r u,\quad z=u-w.
$$
The $a_y$ use their respective permissions. Membership in $W_K$ uses an independent linear combination of the earlier permitted vectors. The correction $w$ is unique for each $u$, and $z$ is independent of all choices. Thus each column is forced for input one and is congruent to $gv_i$ modulo earlier columns. Their determinant is $\det(g)\det[v_i]$. Use the determinant system with input one and pin its output to the required value. None of these constructions recurses through the earlier columns. They use the earlier lists directly.

For instance take a known source unitriangular action in an ordinary comparison problem with transported polynomial-size point sets covering the chosen vectors. The target points can be arbitrarily reordered. The projected group may have exponential order. The hypotheses also apply after additional pins, with the AND over source markings and OR over images in [Theorem 1 on labels](Labels.md), provided the lists cover genuine images for all branches and at least one marking has the stated property. Here is why an imperfect branch cannot exclude a genuine witness.

For each selected source flag use the same correction equations but allow $w$ only in the actual span of the enabled earlier images as above. Even on an imperfect branch this span contains the earlier images of any one true comparison. The restriction of $B_r$ to **those** images is invertible. Choose that comparison for the columns, and all corrections from its earlier images. These choices extend to a solution on every copy used by the determinant path computation. Uniqueness is needed only on the good marking.

## Hidden flags of bounded radical length

Let $H$ be the source projection. Write $I$ for the augmentation ideal of its group algebra and $R_j=I^j V$. Suppose $R_d=0$ for a fixed $d$. Assume polynomial lists covering the possible self-images and comparison images of each source basis vector. No flag is given. Either of the following suffices for a many-one reduction.

1. The dimensions $r_j=\dim R_j$ are given correctly.
2. There are also lists of self-images for a dual basis, and $R_j^\perp=I^{d-j}V^*$ for all $j$, using the contragredient action.

For each $j$ generate the space by vectors
$$
 u=(h_j-1)\cdots(h_1-1)v_i.
$$
A generator is a signed sum of at most $2^j$ orbit points. Enumerate its possible construction histories from the lists. At a step demand one simultaneous self-comparison realizing all images of the current points, retaining old and new points for the difference. Each step has its own comparison. Test the image of a finished generator by simultaneous pins on all its points in one source-target comparison. All counts are polynomial at fixed $d$. These permissions give linear membership in $R_j$, $W_j=gR_j$ and the span $\Gamma_j$ of the pairs $(u,gu)$ for all enabled generators and maps. For every $(x,y)\in\Gamma_j$ and every fixed comparison $g_0$,
$$
 y-g_0x\in W_{j+1}.
$$
Indeed all source differences on $R_j$ land in $R_{j+1}$. Conversely the graph of $g_0$ on $R_j$ lies in $\Gamma_j$.

For $r_{j+1}< k\le r_j$ realize an input column $x\in(R_j)_K$ by $B_{r_j}x=\alpha e_k$. At input one these columns give a basis modulo $R_{j+1}$ since their first $r_{j+1}$ rows vanish after applying the nested matrix, which is invertible on that smaller space. Take $(x,y)\in(\Gamma_j)_K$ and correct $y$ by the unique $w\in(W_{j+1})_K$ satisfying $B_{r_{j+1}} w=B_{r_{j+1}}y$. The two outputs $x,y-w$ are forced. Across all layers the resulting bases have determinant ratio $\det g_0$ by triangularity. Compare their two determinants with the required multiplier.

In case 2 generate the dual spaces by the same histories. A permitted span has dimension at least $r$ exactly when its image under $B_r$ contains all $r$ coordinate vectors. This is linear feasibility by the rank property, also for a space of dimension greater than $r$. Test the proposed complementary lower bounds $r_j,n-r_j$ on the two spans. They force equality. Take OR over the polynomial number of possible dimension lists. This proves both cases.

For example on a sum of independent regular cyclic modules of order three, with the product group acting through one coordinate on each summand, the filtration on each summand is the powers of $(X-1)$ in $F[X]/(X-1)^3$. The complementary dual equality follows from these lengths and the adjoint of $h-1$ being $h^{-1}-1$ on the dual. Each regular basis vector has only three possible self-images, even for an exponential group.

## Hidden regular orbits and arbitrary subquotients

**Theorem 2.** Let $M=F[X]$ be a transported permutation module on polynomially many labels, with a tested role identified with $A/B$ for transported subspaces $B\subseteq A\subseteq M$. The subspaces, maps and bases are given or recovered in polynomial time. Suppose the source automorphism action induced on **each of its orbits** is regular of order a power of three. Different orbits may be arbitrarily coupled. Suppose all orbit sizes are the same known $m$, or more generally that only the total $\sum_{x\in X}|Hx|$ is given correctly. Then the determinant test on the subquotient reduces to one ordinary TI. There is no bound on radical length, number of orbits or subquotient dimension. Neither the orbit partition nor a flag is needed.

### Reading finite tables by positive comparisons

Here are implementation details to distinguish a many-one construction from adaptive queries. If among a list of ordinary tests exactly $s$ are positive, a particular test is negative exactly when the remaining enabled coordinate vectors span dimension at least $s$. The preceding rank test implements this by one comparison. Thus both values of each bit have positive comparisons. Apply this to all ordered pair self-image tests on $X$, of which exactly $\sum_x |Hx|$ are true. Equal orbit size supplies this total as $m|X|$.

With both values available, any deterministic logarithmic-space decision on such a table, and its negation, have positive comparisons of polynomial size. Indeed form the polynomial configuration graph with edges enabled by the required bit values, split multi-bit reads, and include a polynomial clock. Accepting reachability is undirected connectivity to a unique accepting sink because every enabled configuration has at most one successor and all runs terminate. Connectivity is membership of the endpoint difference in the span of enabled edge differences. Run with the opposite decision for negation. This observation can be applied a constant number of times. Conditional applications on an enabled branch just use that branch as guard. A test value also realizes multiplication by its bit by splitting scalar input between the two permissions.

Within an orbit rooted at $x$ every image $y$ specifies a unique induced permutation, by regularity. Its value on $z$ is determined by a simultaneous self-test $x\mapsto y,z\mapsto u$ with $z$ in that orbit. Exactly one $u$ works, so OR over the others gives the negative value. Thus the local multiplication table is available in both polarities, with points identified with the elements sending the root to them. Choose the least root per orbit. Nonmembers can be handled by fixed dummy entries using the orbit tests.

### A triangular basis on a regular orbit

For a finite 3-group $P$ with its table, order elements by increasing size of their normal closures, breaking ties by labels. For $g\ne1$ and $D=\langle g^P\rangle$, the subgroup $D^3[D,P]$ is proper in $D$. Indeed the nonzero elementary abelian Frattini quotient of $D$ has nonzero coinvariants for $P$, since its dual has a nonzero fixed point by orbit counting. Thus $g^3$ and every commutator with $g$ lie in a proper normal subgroup of $D$ normal in $P$, hence if nonidentity occur earlier. Retain each element outside the subgroup generated by its predecessors. The resulting $a_1,\ldots,a_s$ give a chain with central successive factors of order three. Every element has unique normal form $a_1^{e_1}\cdots a_s^{e_s}$, $0\le e_i<3$.

These choices are available by boundedly many stages of the previous construction. Membership in normal closures or generated subgroups uses undirected Cayley connectivity with the indicated generators and inverses. Disconnection also has a positive linear test by assigning distinct prescribed potentials at the endpoints and equal potentials across every enabled edge. When building equations conditionally, require the edge potential difference to have permission from the **absent** edge test. The generator predicates have both values available. Sizes and order comparisons use logarithmic-space counters on the resulting membership tables.

In $F[P]$ use the basis
$$
 (a_1-1)^{e_1}\cdots(a_s-1)^{e_s}
$$
in decreasing lexicographic order of the exponents. It is a basis by expansion in the group normal forms. Left translations act unitriangularly. Indeed $a_1$ is central and the successive layers by powers of $a_1-1$ are regular modules of $P/\langle a_1\rangle$, by the displayed basis. Induction proves the assertion, starting with the trivial group. Each entry is computable with logarithmic workspace on the tables by enumerating at most $3^s=|P|$ normal forms and using the binomial coefficients of exponents at most two. Concatenate these bases in orbit-root order. Denote their initial spans by $F_i$ for $0\le i\le |X|$.

### Passing to the subquotient

Use $R_i=((F_i\cap A)+B)/B$ and $W_i=gR_i$. Each successive dimension jump is zero or one. For each ambient basis vector among the first $i$, enumerate images of its orbit root under comparisons. Conditional on such an image being attainable, the whole transported orbit map is unique, since the difference of two comparisons fixes the root. Its table uses simultaneous two-point tests exactly as before. Thus one can generate the span of pairs of this basis vector and its possible images by linear systems. In detail, enumerate possible orbit roots as well and guard by the tests that the vector belongs to the indicated orbit and the specified root image is attained. Use a free scalar per branch, multiplying by the forced entries of the source vector and its target image. Gate every variable by that branch, including work variables, so inactive candidates contribute zero. Here table operations are on polynomially many entries, with a fixed number of successive comparison constructions.

Take this ambient pair span, intersect with $A\oplus A'$ and project to the quotients. The resulting relation contains the graph of each actual $g$ on $R_i$. Every pair $(u,v)$ in it satisfies $v-gu\in W_{i-1}$ for $i>0$, by unitriangularity on the ambient basis and the intersection with $A'$. In particular the projections are exactly $R_i,W_i$.

The dimensions of the $R_i$ can be tested with both polarities, without testing negative source-target comparisons. Indeed
$$
 \dim R_i=\dim(F_i\cap A)-\dim(F_i\cap B).
$$
Use the concatenated bases to compute intersection dimensions by ranks. For clarity, the rank of any base matrix $M$ is at least $r$ exactly when $\det(B_r M C_r^t)\ne0$ with independent indeterminates in the two condenser matrices of appropriate widths. Over the first rational function field the left product has full row rank if the rank of $M$ is at least $r$, and then the same pivot proof works for the right product over the second variable. Realize the two variables as $t,t^{L+1}$ with $L$ bounding each separate degree (the cube of the larger dimension suffices), using an extension degree above $(L+1)^2$. No monomials collide. The determinant system gives both zero and nonzero tests, the latter by demanding output one with free scalar input. Thus rank equalities have positive tests. No branching on actual oracle answers is required.

For each column $k=1,\ldots,\dim V$ exactly one $i$ satisfies $\dim R_i=k$ and $\dim R_{i-1}=k-1$. On that branch force the source column by $B_k u=\alpha e_k$ on $R_i$, take its image in the relation, and correct modulo $W_{i-1}$ by $B_{k-1}$ as before. Split the input among the candidate branches, guarding every variable. Compare the two resulting determinants. This proves Theorem 2.

For a direct application, suppose the transported point labels are vectors spanning the tested role. The equivariant surjection from their permutation module exhibits that role as a quotient. The theorem handles linear dependencies among the labels and does not require permuting a basis.

## Application to projective data on a raw tensor

A nonzero role of an unmarked trilinear tensor always admits the scalar $-I$ in its projected stabilizer. Thus applying a unitriangular hypothesis directly to that role would be vacuous. The following removes this scalar.

Suppose the tested role $V$ has even dimension $n$ and a polynomial list of distinct projective lines spanning it, supplied as transported data or recovered intrinsically in polynomial time. Suppose that the only linear maps preserving every line individually are scalars. This last condition is checkable when imposed on the full space of line-preserving endomorphisms by linear equations. Let $P$ be the permutation image of the actual source stabilizer on the lines. Assume its action induced on each orbit is a regular 3-group. Write $m_{ij}=|P(i,j)|$ for ordered pairs of distinct labels. It suffices to know only the number
$$
                 2\sum_{i\ne j}m_{ij}.
$$
In particular if the action is free on the line list and the common orbit size $m$ is known, every $m_{ij}=m$. If there are $b$ orbits of known common size $m$ with independent full local actions, the sum before doubling is $bm(m-1)m+b(b-1)m^4$. The partition need not be known.

Make labels $(i,j,w)$ with $i\ne j$ and $w$ one of the two nonzero vectors on the wedge line $L_i\wedge L_j$. These are transported by $\Lambda^2 g$, and their permutation module surjects onto $\Lambda^2 V$ by the spanning hypothesis. All data including the exterior map and the label-to-vector map have polynomial size. Since scalars act trivially on the wedge, the new action factors through $P$. Each point stabilizer on the original labels is normal in $P$ by local regularity. Hence a pair stabilizer is normal too. It acts trivially on the two choices of $w$ since $P$ embeds in a product of 3-groups. Thus each new orbit is regular for its induced group and the required total is exactly the displayed number. By Theorem 2 the determinant on $\Lambda^2 V$ is enforceable in one comparison. It equals $(\det g)^{n-1}=\det g$, as is seen by triangularization over an algebraic closure.

For odd $n$ a single determinant condition on a raw tensor already follows from ordinary comparison by a simultaneous scalar flip on two axes. The projective criterion addresses the remaining parity. In the even case one may replace the size hypothesis by a known unitriangular source basis on $\Lambda^2 V$ consisting of linear combinations of boundedly many labeled wedge vectors each. Polynomial lists for their images follow by enumerating the corresponding bounded tuples, and Theorem 1 applies directly.

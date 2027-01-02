# Isolating an orbit by reciprocal point stabilizers

A possible extra image in a group action must bring along an entire block of images. Moreover the stabilizer at that image contains a known subgroup whose **index** is prescribed by two orbit sizes. The same constraint applies in the opposite direction. We use these facts to certify orbit lists without requiring a sharp upper bound on their sizes.

## 1. The comparison theorem

Consider two graphs, optionally colored, or two dense three-tensors of the same format in ordered spaces of positive dimensions over an explicitly presented finite field. Allow the characteristic to be specified in binary, and choose either general linear maps or determinant one in each slot. Use the action on trilinear forms. Mismatching formats can be treated directly.

Let $H$ be the group of maps on the two tagged objects allowing either orientation. In a fixed orientation there is one independent comparison from each object to its specified target. The group acts on tagged graph vertices or on tagged rational projective lines in the three slots. Use as successive pins every vertex, or every coordinate line in all three slots, on **both** sides in a fixed polynomial-time order. The order may depend on the inputs. A single fixed tagged pin prevents exchange. This differs from retaining exchange on every pair of lines as in [Paired projective lines](../NegativeIsomorphismCertificates/Lines.md).

Write $H_i$ for the subgroup fixing the first $i-1$ pins and $\Omega_i=H_i v_i$ for the orbit of the next pin. Fix a polynomial list cap $B$ and constant degree $D$. Use the following domain.

* Every $\Omega_i$ has size at most $B$.
* At each step, with the true orbit table, the finite test of §3 or the polynomial identity test of §4 excludes all omissions. Fix the covers and invariant colors for the finite test by deterministic polynomial-time rules as specified there. One may disable that test at any step.

**Theorem.** Membership in this domain has a single polynomial-time verifiable certificate and the same certificate gives the actual number of comparisons, including zero. Thus the domain and either answer conjoined with the domain are in $\mathsf{UP}$. On the promise of membership comparison belongs to $\mathsf{UP}\cap\mathsf{coUP}$. The result requires neither the order of a hidden group nor a list of its generators. The polynomial cap is on individual pin orbits, with no bound on their product.

For the domain definition the true table records each attainable image and its least suffix lift as specified in §5. On that table the group $K$ in the tests below is $H_i$. During verification it may be smaller, which is why the soundness argument needs both an index calculation and backward induction.

## 2. A missing orbit has a prescribed index

Let $G$ be any finite group acting on a set, $v$ a point and $K$ a subgroup with $G_v\le K$. Write
$$
 O=Kv,\quad r=|O|,\quad \Omega=Gv,\quad s_a=|Ka|.
$$
Then $O$ is a block in $\Omega$. Indeed $gO\cap O\ne\varnothing$ gives $k_2^{-1}gk_1\in G_v$ for some $k_1,k_2\in K$, whence $g\in K$. Thus the translates of $O$ partition $\Omega$, with exactly $[G:K]$ parts.

If $w=gv$ and $z=g^{-1}v$, then
$$
 g^{-1}K_w g\le K_v,\qquad
 [K_v:g^{-1}K_w g]=s_w/r,
 \qquad |K_v w|=|K_v z|.
$$
The index follows from $G_v=K_v$ and orbit-stabilizer in $K$. For the last equality, the intersections $G_v\cap G_w$ and $G_z\cap G_v$ are conjugate, and the orbits under $G_v$ and $K_v$ are identical. All the statements also apply to the inverse. In particular every $K$-orbit inside $\Omega$ has size a **multiple** of $r$. Extra orbits smaller than $O$ cannot fill a missing block even when their combined size is very large.

For $a\in\Omega$ and $b=ga$ the following relations hold, writing $d_u=s_u/r$:
$$
 |K_z a|\le |K_v b|,\qquad |K_z a|\mid d_z |K_v b|,
 \qquad
 |K_w b|\le |K_v a|,\qquad |K_w b|\mid d_w |K_v a|.
$$
Indeed $gK_zg^{-1}$ is a subgroup of index $d_z$ in $K_v$. In general if $J\le L$ has index $d$, then $|Jb|\le |Lb|$ and $d|Lb|/|Jb|=[L_b:J_b]$. Apply this also in reverse. For equal-size orbits the corresponding inequalities become equalities.

## 3. A finite test in both directions

Here the verifier has the proposed $O=Kv$, generators or generating families of $K$, and the guarantee $G_v\le K$ from the next step. Use a polynomial-size cover $E$ of $\Omega$. For graphs take all tagged vertices, optionally filtering by color and distances to the earlier pins, with infinity for disconnected vertices. For tensors one can take all tagged lines in the slot if within a polynomial cap, or use any specified polynomial-size list containing $O$ if the omission identity in §4 certifies that $Gv$ lies in that list. The latter list may be a deterministic function of the proposed table. A separate proved cover rule is also allowed, for instance the diagonal form rule in §6. A failed cover check disables only this finite test.

Replace $E$ by its largest $K$-invariant subset by deleting points some generator sends outside, iterating to stability. In a finite set forward invariance under permutations implies invariance also under their inverses. The orbit $\Omega$ survives. Compute the $K$-orbits on this set and on its ordered pairs. The latter determine every $|K_a b|$ as the number of pairs with first entry $a$ in the orbit of $(a,b)$. Section 5 explains how to perform these operations even with large scalar fibres. Discard whole orbits whose size is not divisible by $r$.

For every remaining pair $w,z$ outside $O$, allowing $w=z$, test the equalities of §2 and try every integer $2\le m\le |E|/r$ as the proposed index. In particular require $|K_v w|=|K_v z|$. Use rational variables $u_a,P_{ab}$ in $[0,1]$ on the remaining set. They describe a potential orbit and the graph of a potential permutation on it. Impose

$$
\begin{aligned}
 &u_a=1\quad(a\in O\cup\{w,z\}),\qquad
 u_a=u_b\quad(b\in Ka),\qquad \sum_a u_a=mr,\\
 &\sum_b P_{ab}=u_a,\qquad \sum_a P_{ab}=u_b,\qquad
 P_{vw}=P_{zv}=1 .
\end{aligned}
$$

Set $P_{ab}=0$ for $a,b\in O$, and whenever either direction of the suborbit inequalities or divisibilities of §2 fails. These tests only use the known $K$-orbits.

We can include any fixed polynomial-time invariant colors $c(a,b)$ on ordered pairs, preserved by $G$. Examples are equality, same side, adjacency and graph distance. For tensors one can include the ranks of the slices at the lines, which are independent of scaling and preserved by the other two invertible maps. The following constraints can be imposed together.

* Set $P_{ab}=0$ unless $c(v,a)=c(w,b)$ and $c(z,a)=c(v,b)$. If $c(a,a')\ne c(b,b')$, impose $P_{ab}+P_{a'b'}\le1$.
* For each color $e$ write $n_e(a)=\sum_{b:c(a,b)=e}u_b$. Require
$$
 -|E|(1-u_a)\le n_e(a)-n_e(v)\le |E|(1-u_a).
$$

These are polynomial-size rational linear feasibility tests, decidable in polynomial time by [Khachiyan's theorem](https://doi.org/10.1016/0041-5553%2880%2990061-0). No choice of a feasible solution is recorded.

If $G\ne K$, take $g\in G\setminus K$, $w=gv$, $z=g^{-1}v$ and $m=[G:K]$. The indicators of $\Omega$ and the graph of $g$ on $\Omega$ meet every constraint by §2 and transitivity of $G$ on $\Omega$. Thus when every trial is impossible the list is complete. The first divisibility check alone suffices if no extra orbit remains.

## 4. An alternative without a finite cover

Write equations for $g\in G=H_i$ with inverse variables. For graphs take Boolean permutation matrices with one entry per row and column, preserving colors, adjacency and the relation of being on the same side. One may impose the permutation conditions over a field by Boolean equations, pairwise exclusion within every row and column and sums equal to one. For tensors use the inverse, orientation, comparison and pin equations of [Lines, §2](../NegativeIsomorphismCertificates/Lines.md) with tagged pins. In particular determinant one may be imposed by introducing gates of a fixed division-free determinant circuit. All earlier pins must be fixed. Use fixed prime field coefficients for graph equations and the given field for tensor equations.

For a proposed list $O$, start with the equations
$$
 g a\ne b,\qquad g^{-1}a\ne b \qquad (a,b\in O).
$$
For graph points these set matrix entries to zero. For lines with the correct orientation require the image of a representative modulo the destination line to be nonzero, by pairing this residue with a new independent dual vector to obtain one. Mismatched tags already give inequality. The two orientations may be tested separately, requiring exclusion in each. Every actual missing map satisfies the simultaneous conditions by the block property. For the cover check in §3 use just $gv\ne b$ for each $b$ of the proposed cover.

For an optional strengthening take all $a,a'\in O$ and any fixed finite list of explicitly available elements $k\in K$. The maps $g^{-1}kg$ must either carry all of $O$ into $O$ or carry all of $O$ outside $O$. Impose one Boolean choice per $k$ with the indicated alternatives, using selectors for destination points in the first case. For example give each $a$ Boolean selectors for $a'\in O$ with sum one and pairwise products zero, and impose equality of the image to the selected point. Gate the equations by the corresponding alternative. One may do the same for $gkg^{-1}$. These conditions follow from §2 for every possible $g$. They need no advance knowledge of which alternative holds.

Require that 1 lie in the span of monomial multiples of the equations of total degree at most $D$, writing all equations with right side zero. This is deterministic linear algebra for fixed $D$. Its success rules out the missing map. The simultaneous equations include the forward exclusion for the one point $v$, so adding the block constraints retains any certificate using that exclusion alone. No bound on the size of the ambient set of pins is involved.

## 5. Realization and uniqueness of the transcript

Assume there is at least one pin. Empty graphs are handled directly. Guess a sorted list $O_i$ containing $v_i$ for each step. Enforce the cap. For each $a\in O_i$ guess a record specifying the images of **all** pins under a member of $H_i$ taking $v_i$ to $a$. Require feasibility, and call the family of all its realizations $\mathcal F_{i,a}$. For graphs just check the permutation. At the end $H_{t+1}$, with $t$ the number of pins, fixes all pins. This is the identity for graphs. For tensors this is one family described by the identity pin images.

For clarity we give the operations on tensor families. Use the [terminal monomial equations](../NegativeIsomorphismCertificates/Lines.md) and [projected ratio calculation](../NegativeIsomorphismCertificates/Ratios.md). The tagged images determine the orientation. In each slot on each side the matrix is $C\operatorname{diag}(z)$ with $C$ the matrix of normalized column lines. Require $C$ invertible. On evaluating the target form on the columns the support must agree with the source, and on every occupied triple the product of the corresponding three scalars equals the ratio of the source entry to the evaluated entry. For determinant one prescribe the product of column scalars on the slot to equal $(\det C)^{-1}$. These are monomial equations.

Smith operations reduce the equations to independent $x_j^{d_j}=c_j$ over the unit group of order $N=q-1$, with zero rows checked and free variables allowed. Each has $h_j=\gcd(d_j,N)$ solutions precisely when $c_j^{N/h_j}=1$ and otherwise none. Use deterministic [polynomial-bit integer normal forms](https://doi.org/10.1137/0208040). For a monomial $\prod x_j^{f_j}$ on a nonempty fibre the projected image has size
$$
 \delta=\operatorname{lcm}_j\bigl(h_j/\gcd(h_j,f_j)\bigr),
$$
where the least common multiple is taken over the indicated quotients. Indeed the homogeneous images are subgroups of these orders in a cyclic group. For $e_jd_j\equiv h_j\pmod N$, the possible values are exactly the roots of
$$
 Y^\delta=\prod_j c_j^{e_j f_j\delta/h_j}.
$$
Every value satisfies this equation and the number of values already reaches its degree. Below a polynomial cap the sorted list of distinct roots is unique and certified by substitution and cardinality.

To project a line, apply $C^{-1}$ to the desired output and compare with the support of the input representative. With one reference index in that support, the needed ratios of scalars to the reference are monomials, and they determine the output line uniquely. List attainable ratios successively, adding constraints on earlier values each time. To project two lines by the **same** family member, continue with the second line keeping the first restrictions. Every partial tuple extends to a final image. Hence if the cap is exceeded at any step there are more final images than the cap. Use the original equations plus accumulated ratio constraints at each Smith calculation. This avoids a growth in the input exponents. There is no bound on individual Smith factors.

**Backward verification.** Suppose all later lists have been proved exact. Then $H_{i+1}$ is generated by their record families and $H_{t+1}$. Indeed one may remove any first pin image by one of its representatives and continue in the next stabilizer. Define
$$
 K=\left\langle H_{i+1},\ \bigcup_{a\in O_i}\mathcal F_{i,a}\right\rangle
 \le H_i .
$$
Require each generating family to send $O_i$ into itself. Thus $O_i=Kv_i$ by feasibility and $K_{v_i}=H_{i+1}=(H_i)_{v_i}$. This justifies precisely the hypothesis of §2. Apply §§3–4 with $G=H_i$ and accept this step if either test excludes omissions. The induction begins at $H_{t+1}$, whose entire family is specified independently of any guesses.

A projection to test preservation of a set uses its size as cap. Too many images prove failure of preservation. In the deletion step of §3 too many images likewise force deletion. On a surviving set all pair images have the square of its size as a cap. Compute orbits by reachability with an edge for each possible image under a family. This gives the full group orbits since each generator acts by a permutation of a finite set. For an optional list in §4 use a fixed deterministic rule, for example the graph representatives, or use no additional elements. Perform all requested checks in a fixed order, with deterministic short-circuit rules, so there is no witness choice between tests.

**Removing arbitrary representatives.** It remains to require each guessed record to be least in the sequence of subsequent pin images. We recall the argument of [Ratios, §3](../NegativeIsomorphismCertificates/Ratios.md) to make explicit why scalar choices introduce no ambiguity. For the record at $(i,a)$ keep a product of independent nonempty families, initially that record family itself. At stage $j>i$ all products $f$ realize the chosen prefix through $j-1$. The set of possible next images over all group elements with that prefix equals $fO_j$, independent of the product. Compute it by propagating $O_j$ through the factors from right to left. Every intermediate set embeds into the final set by fixing arbitrary values of the remaining factors, so it has size at most $B$.

Select the least output and the first path to it in the resulting finite layered graph by a fixed order. Restrict each family to the single line or point transition on that path. These independent restrictions preserve nonemptiness. If the path started at $u\in O_j$, append the family $\mathcal F_{j,u}$ on the right. The resulting products still realize the old prefix and attain the chosen next image. This proves the greedy step. After the final pin the orientation is determined, and the record consists only of the pin images. Compare them to the submitted ones. On failed guesses impose all size caps as well.

Soundness of the orbit checks used only feasibility, so these minimizations are performed on exact lists. All minima exist, and their values depend only on actual cosets. Thus at most one table can pass, including the uniquely checked ratio lists. Conversely the true least table passes on the stated domain. A malformed auxiliary certificate, including an incomplete list of roots, rejects the entire transcript. It cannot serve as evidence that a test failed. No choices of scalar lifts or of linear infeasibility proofs enter the transcript.

Finally
$$
 |H|=|H_{t+1}|\prod_i |O_i|.
$$
The terminal size is available from the equations above. Exchange occurs exactly when the first list includes a pin of the opposite side. Without exchange the comparison count is zero. With exchange the two self-groups and both comparison sets have the same size $h$ by composition with any comparison, so $|H|=2h^2$. This gives the count in polynomial-bit arithmetic and proves the theorem.

## 6. Examples and consequences

**Arbitrarily loose covers.** Take two graphs that are disjoint unions of simple cycles, with lengths distinct within each graph. Use tagged vertex pins. First pin a vertex of a longest cycle in the union of both inputs, breaking ties by the input ordering. Continue with an adjacent vertex and then all remaining vertices of that cycle. Repeat on untouched cycles, processing longest first. This is an explicit polynomial-time rule which can use the ordinary input order off this family.

At the first step let $E$ consist of all tagged vertices. An equal length on the opposite side in a nonisomorphic pair could give an extra equal-size orbit, so consider identical cycle-length lists or lists with a strictly larger maximum on one side. In the first case $O$ contains both longest cycles, by exchange. In the second it contains the unique longest cycle. Every other orbit is smaller, so divisibility alone proves completeness. For instance lists $3,4,\ldots,n$ on both sides give a ratio $|E|/|O|$ tending to infinity. The self-groups have order $\prod_{j=3}^n 2j$.

After a tagged pin, restrict to its known side and use all distances to preceding pins. At the next vertex both neighbors are attainable by reflection. After the adjacent pair is pinned every location on that cycle is distinguished by its two distances. At a new cycle the untouched cycles of the chosen side form the cover, with the longest again having strictly largest orbit. Thus the finite test certifies the entire table. This example exhibits the difference from a size bound on the whole cover. It makes no hardness assertion for cycle unions.

**Large scalar fibres.** Consider two copies of the diagonal form $\sum_{j=1}^d x_j y_j z_j$. Use ordinary comparison, or determinant-one comparison in characteristic two. In all slots a coordinate line has a rank-one slice, and those lines are precisely the rank-one loci by the diagonal matrices. The three line permutations must agree by the support equations, and all simultaneous permutations occur. This gives a further explicit sound cover rule for §3 on this syntactically recognized family. Use all coordinate lines in the slot on either side before the first pin. Thereafter keep the original side and require compatibility with the permutation entries already fixed on that side. Elsewhere use the general tests unchanged. The same conclusion as in the theorem holds with this cover because the finite proof uses only soundness of the cover. Each such list is exact. For example, on a single object the ordinary terminal scalar group has size $(q-1)^{2d}$, yet only $2d$ lines are needed for the largest pin list, also for fields in binary. The determinant-one version illustrates that the terminal calculation need not rank the scalar tuples.

By [reciprocal map witnesses, §§1–2](../IsomorphismClassMap/Witnesses.md), on the encodings treated there these counts also give the degrees in the reciprocal witness relations. The verifier isolates the table that proves the degree. It need not designate a particular incident edge. Neither the divisibility rules nor the block exclusions are proved complete for arbitrary inputs, so the unrestricted $\mathsf{UP}$ questions remain open.

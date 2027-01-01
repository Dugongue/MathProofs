# Canonizing binary affine fibers by sums over six pairs

We remove the affine generation condition from the quadratic family in [Canonical forms from sparse changes, Theorem 2](../GraphCanonicalAffineFibers/README.md). Axis recovery is elementary. The final polynomial-time labeling uses the string theorem of [X. Ye, Chapter 1, “A choice on strings”](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/13b412df6b15bd50392f821cad99ae72e9f80a0a/Paper/chapters/01-introduction.tex), a preprint input. These are informal proofs.

The binary construction is from [Dbouk, Germany, Mouawad and Najem, Section 10](https://arxiv.org/pdf/2612.24914#page=57). They already prove polynomial-time comparison for their examples. Here neither a seed condition nor a cubic hypergraph for the coordinate axes is needed. There is no claim about Weisfeiler–Leman dimension or all strongly regular graphs.

## 1. Statements

Let $V=\mathbb F_2^m$, $N=2^m>64$. On $V\times V$ use adjacency
$$
 A((i,x),(j,y))=a_i(j)\cdot x+a_j(i)\cdot y+c_{ij},
$$
with bijections $a_i:V\to V$ satisfying $a_i(i)=0$, and symmetric $c$ with zero diagonal. These graphs are strongly regular with parameters $(N^2,N(N-1)/2,N(N-2)/4,N(N-2)/4)$ by [the fiber calculation](../SpectralBandsAndTensorFrames/Fibers.md). Put
$$
 C(x,y)=\sum_{r<s} x_r x_s y_r y_s.
$$

**Theorem 1.** Suppose in each row and column there are at most $t\le N/512$ discrepancies in $a_i(j)$ from $i+j$, and separately at most $t$ discrepancies in $c_{ij}$ from $C(i,j)$, including diagonal discrepancies. From the graph alone the unordered coordinate axes on the affine index space are recoverable in deterministic polynomial time. With the cited string theorem these graphs have deterministic polynomial-time canonical labeling and full automorphism group recovery.

**Theorem 2.** Fix a positive integer $K$. Replace the phase baseline by
$$
 C(x,y)+Q(x)\cdot y+Q(y)\cdot x+u(x)+u(y)+b(x,y),
$$
where $Q:V\to V$ has binary polynomial degree at most two, $u$ degree at most three and $b$ is symmetric bilinear. Use reduced multilinear polynomials. Suppose the cubic monomials of $x\mapsto Q(x)\cdot x+u(x)$ are supported within parts of a partition of the axes into sets of size at most $K\sqrt m$. Then the same labeling and group conclusions hold. No partition or coefficients are supplied.

## 2. An observed matrix

Use the four tests in [the intrinsic construction, Section 1](../GraphCanonicalAffineFibers/README.md). Take products of distinct sign rows, counting unordered pairs. A pair is internal when its product has absolute correlation above $7/8$ with more than $N$ products. The proof in Section 4 there gives precisely the fibers. For the extra terms in Theorem 2, consider distinct unordered index pairs of equal sum. Their four indices form an affine plane with independent directions $v,w$. Summing the four baseline phase rows as functions of $y$ still gives quadratic coefficient vector $v\wedge w\ne0$. The $Q(y)$ terms cancel since the indices sum to zero, the $u(y)$ terms cancel, and all remaining new terms have degree at most one in $y$. The absolute bias remains at most $1/2$ before errors and $1/2+24t/N$ afterwards. Other checks cancel phases or use slopes alone.

On fiber $i$ the columns from fiber $j$ give classes $d_i(j)$ modulo constants, running over the linear functionals. For three indices take the majority over rows of the index whose class equals the sum of the three classes. This gives the affine ternary operation on the indices $I$, since at most $4t$ rows are bad in the four columns. Denote the intrinsic difference space by $V$. Recover the direction map
$$
 b_i(v)=\operatorname{maj}_{x\in I}\{d_i(x)+d_i(x+v)\}
$$
since at most $2t$ terms fail. It identifies $V$ with the space of these classes.

Choose one vertex in each fiber and write $B(x,y)$ for adjacency between chosen vertices. In hidden coordinates denote their positions by $z_x$. Except at a fraction at most $3t/N$ of the ordered pairs,
$$
 B(x,y)=C_*(x,y)+(z_x+z_y)\cdot(x+y),
$$
where $C_*$ is the appropriate baseline. This holds for every choice, accounting for both direction errors and phase changes.

## 3. Two observations

Write $\Delta_v f(x)=f(x+v)+f(x)$. Sums of bits are binary. All majorities are deterministic counts.

**The exterior square.** Take the majority of $\Delta_a^x\Delta_b^x\Delta_c^y\Delta_d^y B(x,y)$ over $x,y$. Each summand involving chosen vertices is affine in one variable when the other is fixed. All these terms and the additions in Theorem 2 vanish on the baseline. Each of the sixteen evaluated pairs is uniform when $x,y$ are uniform, so at most $48t/N<1/2$ of trials touch discrepancies. Taking two differences of each quadratic monomial gives
$$
 W(a,b;c,d)=g(a,c)g(b,d)+g(a,d)g(b,c)
$$
with $g$ the hidden dot product. For $a\ne0$ choose $b,e$ with $a,b,e$ independent. The row space of $W(a,b;-,-)$ is spanned by $g(a,-),g(b,-)$. Intersect it with that for $a,e$. The unique nonzero vector on the resulting line is $g(a,-)$. Set $g(0,-)=0$.

**The six pairs.** Put
$$
 S_B(x;a,b)=\sum_{r<s} B(P_r,P_s),\qquad
 (P_1,P_2,P_3,P_4)=(x,x+a,x+b,x+a+b).
$$
Use six formal pairs even when points coincide. The terms involving $z$ cancel, since at each formal point the three differences to the others sum to zero. For fixed $v,w,h$ take the majority over independent uniform $x,a,b$ of
$$
        \Delta_v^a\Delta_w^b\Delta_h^x S_B(x;a,b).
$$
Each of the 48 ordered pairs is uniform on $I^2$, since its two coefficient rows in $x,a,b$ are distinct and both start with one. Fixed shifts preserve this fact. Thus at most $144t/N<1/2$ of trials encounter a discrepancy. No independence between evaluations is required.

## 4. What the six pairs measure

Write $\ell(x)=g(x,x)$ and $T_0(v,w,h)=\sum_i v_i w_i h_i$. On the unperturbed quadratic phase the second observation is the constant
$$
 T_0(v,w,h)+g(v,w)\ell(h)+g(v,h)\ell(w)+g(w,h)\ell(v).                 \tag{1}
$$

Indeed assign each coordinate $i$ its type $(a_i,b_i)$. The contribution of $x_i x_j y_i y_j$ to $S_C$ is the parity of the number of pairs of formal points at which both selected coordinates are one. If the types are independent exactly one point has both coordinates one, giving zero pairs. If both types vanish the contribution is also zero. For one zero and one nonzero type it equals the bit at the zero type. For two identical nonzero types it is $1+x_i+x_j$, by counting whether there are two ones or none.

Hence $S_C$ is affine in $x$. The coefficient of $x_i$ for type zero is the parity of the number of nonzero types counted with multiplicity. For a nonzero type it is one plus the parity of the size of that type. Substituting the four types gives
$$
 r_i(a,b)=\ell(a)+\ell(b)+g(a,b)
          +(1+\ell(b))a_i+(1+\ell(a))b_i+a_i b_i .
$$
Thus $\Delta_h^x S_C=\sum_i h_i r_i(a,b)$. Differencing in $a,b$ gives (1).

The extra terms involving $Q$ contribute $\sum_r Q(P_r)\cdot P_r$ to the six-pair sum, since the three other points sum to $P_r$. The unary terms contribute $\sum_r u(P_r)$. Jointly this gives $\Delta_a\Delta_b f(x)$ for $f(x)=Q(x)\cdot x+u(x)$. After the three differences we get $\Delta_v\Delta_w\Delta_h f$ at a translated base, independent of the base since $\deg f\le3$. This is an alternating trilinear form $T_f$ supported on the triples of cubic monomials. The bilinear addition contributes zero after the three differences by total degree.

Remove the three metric terms in (1) from the second majority. The resulting intrinsic form is $T=T_0+T_f$. In Theorem 1 the rank of $T(v,-,-)$ is the number of nonzero coordinates of $v$. The rank-one vectors are exactly the axes. Test all $N-1$ nonzero vectors.

## 5. Canonical pieces and a test on arbitrary graphs

Define a commutative bilinear product by $g(v*w,h)=T(v,w,h)$. It need not be associative. Since $T_f$ is alternating, $v*v=v$. Under Theorem 2 the coordinate blocks are mutually annihilating ideals with direct sum the entire algebra.

Compute by linear equations the centroid
$$
 E=\{e\in\operatorname{End}(V):e(v*w)=(ev)*w=v*(ew)\}.
$$
It contains the identity and is closed under sums and compositions. Each element satisfies $e^2v=e^2(v*v)=(ev)*(ev)=ev$. Expanding $(e+f)^2=e+f$ shows commutativity. Split by kernel and image for each member of a vector space basis of $E$, refining the current decomposition. The final nonzero spaces are intrinsic as the common eigenspaces for all of $E$. They are ideals, and distinct ones annihilate each other by using a separating idempotent. Every block projection of Theorem 2 lies in $E$, so the intrinsic decomposition refines the promised one.

To make the test invariant even outside the model, impose all four intrinsic tests cited in Section 2, including bijective evaluation and the ternary checks. Use the following extra precautions.

* Mark an ordered pair as unreliable if $d_i(j)\ne b_i(j-i)$ or $d_j(i)\ne b_j(i-j)$. In each majority in Section 3 discard trials touching any unreliable pair. Require a nonempty strict majority among retained trials. On the stated families more than half the original trials avoid every discrepancy and give the correct answer, so this is harmless.
* On retained pairs a change of chosen vertices adds a term $(z_x+z_y)(x+y)$ in affine coordinates, with $z_x$ now a covector and $x+y$ denoting the difference. This follows from the classes in the two fibers. Both observations annihilate the change exactly even outside the family. Hence passage, failure and observed values are independent of these choices.
* Require symmetric bilinear nonsingular $g$ reproducing the entire table $W$. Run the intersection test for all independent triples, requiring consistency. Require $T$ symmetric trilinear with $T(v,v,h)=g(v,h)$. Require every centroid piece to have dimension at most $K\sqrt m$. All tests are polynomial by explicit table sizes.

## 6. Final action

Order pieces by dimension with arbitrary ties and choose bases. Pick an origin on $I$. Identify points in fiber $i$ with $V^*$ by evaluating $b_i(v)$ relative to a chosen point there as $v$ varies. Bijectivity is checked. Every isomorphism acts on indices by $i\mapsto Li+s$, where $L$ permutes equal-sized pieces with invertible maps within the pieces, since it preserves the recovered product. On each fiber it acts by $L^{-\mathsf T}$ followed by an independent translation, by the definition of $b_i$.

Use all permutations of this form as the allowed group on the common coordinate set. Generate it by translations, elementary matrices and swaps. Write $r$ for the maximum piece dimension. Every composition factor embeds in $S_D$ for $D=\max(5,m,2^r)$. Indeed the translation group has a normal series with elementary abelian factors, first translating within fibers and then on indices. The quotient is a product of wreath products of $\mathrm{GL}_j(2)$ with symmetric groups on at most $m$ letters. For $j\ge3$, $\mathrm{GL}_j(2)=\mathrm{PSL}_j(2)$ is simple and acts faithfully on the $2^j-1$ nonzero vectors. The smaller cases and the factors of symmetric groups satisfy the same bound.

Apply the cited string choice theorem to adjacency on ordered pairs in the common coordinates. Its bit cost is $(2^{\lceil\log_2(D+2)\rceil^2}L_0)^{O(1)}$ for explicit description size $L_0$, polynomial since $\log^2(D+2)=O_K(m)$ and $N=2^m$. Isomorphic graphs have identical ordered dimension lists and their tables belong to the same allowed orbit. The canonical string is an actual relabeling, so equality implies isomorphism. The witness and full stabilizer returned by the theorem give a labeling and, by conjugation back, the entire automorphism group.

For Theorem 1 without this preprint input, axis recovery leaves at most $Nm!$ affine index candidates. For each, translations are determined by linear equations. One can minimize over them by elimination as in [the earlier argument](../GraphCanonicalAffineFibers/README.md). The elementary recovery therefore does not by itself replace the final polynomial-time string step.

## 7. Large pieces generated by a bounded number of elements

**Theorem 3.** In the intrinsic test one can permit every piece of dimension above $K\sqrt m$ generated as a binary algebra by at most $d$ elements for fixed $d$. The labeling and group conclusions still hold with the cited string theorem.

For each such piece of dimension $j$ try every ordered $d$-tuple. Keep the independent entries greedily in order, then append the first product of two current basis entries outside their span, in lexicographic order of positions. Repeat to closure. By bilinearity this produces a basis of the generated algebra. Require a nonempty list of the full-dimensional bases so obtained. This list commutes with algebra isomorphisms. Across all large pieces there are at most $2^{dm}$ simultaneous choices.

For each choice use Section 6 with the same permutations among equal-sized pieces but no internal basis changes on large pieces. Keep arbitrary linear groups on small pieces. Use the maximum small dimension or one for the composition factor bound. Take the least resulting canonical adjacency table. Every isomorphism carries a choice of large bases to a listed choice and all remaining freedom belongs to the allowed group. This proves invariance, and every table comes from an actual labeling. Fix one set of large bases and compare to every set on the same graph with this restricted action. Transporters follow from the two canonical strings, their maps and stabilizers. Every automorphism belongs to one returned coset. The representatives and subgroup generators together generate the answer.

For example take $m\ge 9$, $Q=0$, $b=0$ and
$$
                  u(x)=\sum_{i=1}^{m-2}x_i x_{i+1} x_{i+2}.
$$
Use the stated phase off the diagonal and zero on the diagonal. In the hidden coordinates the product of different axes is the sum of the third axes in consecutive triples containing the pair. Thus $e_1,e_2$ generate since $e_i*e_{i+1}=e_{i-1}+e_{i+2}$ for $1\le i\le m-2$, taking $e_0=0$.

In fact there is just one centroid piece. For a centroid endomorphism $z$, $(ze_1)*e_j=0$ for all $j\ge4$. The $j$-th coefficient of this product is that of $ze_1$ by idempotence and the distinct-index rule. Thus $ze_1$ is supported on the first three axes. Taking $j=4$ now excludes coefficients at $2,3$ since $e_2*e_4=e_3$ and $e_3*e_4=e_2+e_5$. Thus $ze_1=a e_1$. The centroid identities give $ze_3=a e_3$ and $ze_2=a e_2$ using $e_1*e_2=e_3$ and $e_1*e_3=e_2$. Generation implies $z=aI$. This escapes every fixed square-root bound on the intrinsic pieces.

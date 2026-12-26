# General slices preserve entire multiplier ideal resolutions and their jumps

Let $X=\prod_{i=1}^n\mathbf P^{m_i}$ over an algebraically closed field of characteristic zero, with multigraded polynomial ring $R$ (one degree per block). Let $\mathfrak a\ne0$ have $\mathfrak a(b)$ globally generated, $b_i\ge0$. Fix integers $0\le k_i\le m_i$. For rational $c\ge0$ consider the range
$$
 c b_i < k_i+1\quad\text{for all }i .
$$
Write $J_c$ for the saturated multihomogeneous ideal of $\mathcal J(X,\mathfrak a^c)$, defined by taking all global sections in nonnegative multidegrees. Use one variable also for a block of dimension zero.

**Resolution theorem.** Cut to $Y=\prod_i\mathbf P^{k_i}$ by general linear equations within the blocks, writing $S$ for the resulting polynomial ring. Simultaneously for the whole range, tensoring with $S$ takes
$$
 J_c,\qquad R/J_c,\qquad J_c/J_d\quad(c\le d)
$$
to exactly the corresponding objects on $Y$ for $\mathfrak a|_Y$, with no saturation step. Minimal multigraded free resolutions specialize to minimal free resolutions. Thus all Betti numbers, all strict changes and all projective dimensions of nonzero modules are preserved.

Conversely all such sequences of Betti tables in the smaller dimensions occur in the larger dimensions, for the same degree bounds. The number of distinct jumps in this range is at most
$$
 \prod_i\binom{2k_i}{k_i}-1 .
$$
For $k_i=1$ this recovers the sharp count in the [squarefree initial ideal theorem](../MultiprojectiveMultiplierIdeals/README.md). We make no sharpness assertion for the count in general.

## A saturated hyperplane section

At an intermediate stage denote the dimensions by $r_i\ge k_i$. Cut by a general form $L$ in block $i$ where $r_i>k_i$. Write $\mathcal J_c$ for the current multiplier ideal. By general restriction its restriction to the hyperplane is the multiplier ideal of the restricted system. Indeed Bertini on a log resolution gives a resolution transverse to the boundary, adjunction gives the corresponding relative canonical divisor and local vanishing gives the restriction of the pushforward by the hyperplane sequence.

There are only finitely many ideals and changes to track. This follows from the round-down formula on one resolution over a bounded range, and if all $b_i=0$ the ideal is the unit ideal. In particular the same choice works throughout by choosing general cuts transverse to that resolution and its induced strata. Choose $L$ also to avoid the associated points of all the quotient sheaves, so it acts injectively there after twisting. On the quotient rings this gives injectivity as well, since the saturated quotient in each degree embeds into the corresponding sections of the quotient sheaf.

For every $a\ge0$ we have
$$
 H^1(\mathcal J_c(a-e_i))=0.
$$
Indeed the relevant entry of $a-e_i-K_X-cb$ in the current dimensions is $a_i+r_i-cb_i>0$, and every other entry is positive too. This gives [Nadel vanishing](https://arxiv.org/abs/0901.0651), since the moving part on a log resolution is globally generated. Consequently the restriction sequence gives exactly $J_c/LJ_c$ as the saturated ideal of the cut. When $a_i=0$ the kernel term has no sections since the current block has positive dimension. Thus no negative degrees need be added to the modules.

The same cut is regular on each ideal and on each successive or nonsuccessive difference $J_c/J_d$, the latter being a submodule of $R/J_d$ in current notation. Tensoring the defining short exact sequences identifies all three specialized modules. The two-term resolution of the hyperplane ring shows that the positive Tor groups vanish for all three modules. Hence their free resolutions remain exact after specialization, and minimality persists because entries of the differentials remain in the homogeneous maximal ideal. Iteration proves the assertion. A nonzero finitely generated graded module cannot disappear under these cuts, also by graded Nakayama.

## Counting changes

On $Y$, every multiplier ideal sheaf in the range is generated after twisting by $k=(k_i)$. Here is a direct verification. For any $0\le v_i\le k_i$ we have
$$
 H^j(Y,\mathcal J_c(k-v))=0\qquad(j>0)
$$
by the same positivity. To obtain generation at a point, use the Koszul complex of the $k_i$ linear forms per block cutting out that point, tensored with $\mathcal J_c(k)$.

The displayed vanishings compute hypercohomology by the complex of sections. All homology sheaves have finite support at the point since the complex is split exact away from it. Thus hypercohomology in degree zero is also the space of sections of the degree-zero homology sheaf, the desired fiber. This proves surjectivity of evaluation without any local freeness assumption.

Every strict change therefore strictly decreases the space of sections in degree $k$. Its initial dimension is $\prod_i\binom{2k_i}{k_i}$ and it remains at least one by generation and generic nonvanishing. This gives the claimed bound.

## Lifting

For the converse take generating sections of degree $b$ on the smaller product and substitute $k_i+1$ independent linear forms from the larger block $i$ for its variables. Let the resulting system generate the new twisted ideal. On a general slice of the prescribed dimensions the substituted forms restrict to a basis in every block. Thus the restricted system agrees with the original one up to coordinate changes. Applying the resolution theorem to this larger system proves the converse simultaneously, including all difference modules.

The strict endpoint in the slicing statement cannot generally be included. On $\mathbf P^{k+1}$ take the ideal of a point with degree bound one. At $c=k+1$ its multiplier ideal is the point ideal by the blowup formula, whereas a general hyperplane misses the point. In particular the jump is lost there. $\square$

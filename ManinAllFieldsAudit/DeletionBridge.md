# Splitting depth and exact puncture costs on the same Manin ray fibre

On one connected locally finite four-dimensional simplicial pair, a boundary map read from a compact observed ray fibre \(K\subseteq2^{\mathbb N}\) extends continuously to \(S^2\) exactly when \(K\) is uncountable. It extends globally Lipschitzly exactly when \(K\) has nonempty interior. Every single open four-simplex deletion still admits a globally Lipschitz extension. The optimal degree height of each puncture is an exact finite splitting test on that same \(K\). The construction also gives exact spectra for finitely many specified sphere degrees and an exact failure stage for every proposed infinite envelope.

## 1. Finite splitting and the readouts

Use the occupied-cylinder bits \(\mathbf1_{K\cap[w]\ne\varnothing}\) of the nonempty compact set \(K\). These are finite queries in the pruned breadth-first mask presentation. A rooted binary splitting system of height \(r\) labels each \(\sigma\in2^{\le r}\) with a binary word \(w_\sigma\). Use \(w_\varnothing=\varnothing\), require every labelled cylinder to meet \(K\), and require the two children of each internal node to be incompatible proper extensions of its label.

For \(s=(s_0,\ldots,s_{r-1})\in\mathbb N^r\), let \(P_K(s)\) say that there is such a system with \(|w_\sigma|\le|\sigma|+s_{|\sigma|-1}\) for \(1\le|\sigma|\le r\). Set \(P_K(\varnothing)\) true. This is a finite clopen test from the occupied bits, using binary words of lengths at most \(\max_{1\le j\le r}(j+s_{j-1})\). It passes to prefixes and is increasing in every cap. The input bits to the boundary will be

\[
\beta_i(K)=1-\mathbf1_{P_K(s_i)},
\]

where \((s_i)_{i\ge0}\) enumerates the nonempty finite natural words in increasing weight \(\sum_j(s_j+1)\), with a fixed order within each finite weight. In particular \(|s_i|\le i+1\). One may obtain these bits directly from the actual observed ray cylinders by applying the finite queries above.

Use named sphere degrees \(H_j\). There is one stage for each \(i\), consisting of finitely many four-dimensional row blocks. On deleting the open interior of any four-simplex at stage \(k\), the exact set of named degree sequences is

\[
\mathcal E_k(K)=
\{H\in\mathbb N^{\mathbb N}: \text{there is no }i<k\text{ with }\beta_i(K)=1
\text{ and }s_i\preceq H\}.
\tag{1}
\]

On the intact pair the same formula uses all \(i\). If a named sequence \(H\) is feasible in either formula, its auxiliaries can be chosen with absolute degrees at most \(\max(1,\sup_j H_j)\) when this supremum is finite. Thus this bound is the exact minimum *whole* degree height for that named sequence. The height includes the fixed degree-one sphere of each row. Without a bound, the construction still gives a cellwise finite PL extension.

Here are three consequences of (1).

- A specified finite prefix \(h\) extends across the puncture precisely if it has no checked forbidden prefix. When it passes, choose the next coordinate larger than every next coordinate of the finitely many checked forbidden words strictly extending \(h\), and set all later coordinates to zero. Thus every puncture has a bounded extension, including after prescribing any passing finite prefix.
- Suppose the prescribed \(h\) passes. Put \(c_k(h)=\#\{v:h^\frown v=s_i,\ i<k\}\). Among words of the form \(h^\frown v\), the checked ones are exactly those with \(0\le v<c_k(h)\). Let \(\tau_K(h)=\min\{v:P_K(h^\frown v)\}\), with \(\infty\) if the set is empty. The set of possible degrees on the very next sphere is exactly
  \[
  [\min(c_k(h),\tau_K(h)),\infty)\cap\mathbb Z.
  \tag{2}
  \]
  Indeed only checked forbidden words of length \(|h|+1\) add an obstruction after specifying that next coordinate. Longer words can be avoided by the same escape choice. Monotonicity in \(v\) proves the formula.
- For any proposed envelope \(h\in\mathbb N^{\mathbb N}\), there is a puncture extension with \(H_j\le h_j\) for every \(j\) exactly when \(h\in\mathcal E_k(K)\). If a tested word \(h{\upharpoonright}r\) fails, then every length-\(r\) word coordinatewise below it fails and has already been tested. Indeed a strictly smaller vector has strictly smaller weight. Conversely the sequence \(h\) itself is available when it passes (1). The first failure is consequently at \(k=1+i\), where \(s_i\) is the shortest deficient prefix of \(h\). From that stage onward, every puncture witness must exceed the proposed envelope at one of those first \(r\) named spheres. If there is no deficient prefix, the same cap works on the intact pair.

To state the global puncture cost, put \(\gamma_r(K)=\min\{B\ge0:P_K(B,\ldots,B)\}\), using \(r\) copies of \(B\) and allowing \(\infty\). Let \(d_{k,r}\) be the number of constant length-\(r\) words checked before \(k\). Such words are tested in order of their constant values, so the exact optimal degree height is

\[
L_k(K)=\max\bigl(1,\ \max_{r\ge1}\min\{\gamma_r(K),d_{k,r}\}\bigr).
\tag{3}
\]

Only finitely many \(d_{k,r}\) are positive. The cap criterion above applied to the constant sequence \(B\) proves (3). At unit scale the optimum global Lipschitz constant on every puncture of stage \(k\) is between \(c\sqrt{L_k(K)}\) and \(C\sqrt{L_k(K)}\) for absolute positive constants. Once all tested caps and their answers are read, (2) and (3) are finite computations.

## 2. The same intact pair

An adequate infinite envelope \(H\) gives at every height a finite splitting system under its first caps. Form the tree of those systems, extending the labels when increasing the height. It is finitely branching because every cap is finite. It has nodes at every height, so an infinite branch gives a coherent splitting system. Each infinite binary input therefore has an increasing union of labels in \(K\), by closedness, and incompatibility makes this an embedded copy of Cantor space. Conversely a perfect subset of \(K\) gives such a splitting system by repeated subdivision into two disjoint occupied cylinders. Taking the maximum excess of label length over level gives an adequate cap at each level. The Cantor–Bendixson theorem for compact metrizable spaces identifies existence of such a perfect subset with uncountability.

If one common cap \(B\) works, take the coherent system with \(|w_\sigma|-|\sigma|\le B\). The excess is nonnegative and nondecreasing along ancestry, since every child properly extends its parent. Choose a node realizing the largest integer excess anywhere in the system. All descendants of that node have the same excess. Its labelled successors and all subsequent labelled descendants must therefore use both immediate binary children, with no further skipped levels. Occupancy and closedness imply that the entire cylinder of the selected label lies in \(K\). Conversely, inside a cylinder \([w]\subset K\), use \(w_\sigma=w^\frown\sigma\) for nonempty \(\sigma\) and the empty root label. This has common cap \(|w|\). Thus bounded named degrees on the full pair are possible exactly when \(K\) has nonempty interior.

In particular \(L_k(K)\) is nondecreasing. It stabilizes at the exact intact degree-height minimum when \(K\) has interior: each smaller integer cap fails at a finite stage. When \(K\) has empty interior, \(L_k(K)\) tends to infinity whether or not a continuous full extension exists. The preceding nonconstant-envelope criterion distinguishes the continuous case using only named degrees, with a finite failure stage for any given insufficient envelope.

## 3. Bounded quadratic tests

Use integer signals \(c_i\), pin \(c_0=1\), and put the residual \(c_{i+1}-c_i\) into stage \(i\). Let \(H_j^{(i)}\) be the separate incidence copy of \(H_j=H_j^{(j)}\) at stage \(i\ge j\). Require \(H_j^{(i+1)}=H_j^{(i)}\) unconditionally in both stages \(i\) and \(i+1\). Require \(H_j\) to be a sum of four integer squares unconditionally in both stages \(j\) and \(j+1\), with the same witnesses in the two copies. Hence an arbitrary single hole preserves the signs and all the copy identifications. Every stage has finitely many such residuals. The test of \(s_i\) uses the appropriate stage \(i\) copies because \(|s_i|\le i+1\).

For the test, make Boolean selectors \(t_{ij}\) for the finitely many coordinates of \(s_i\), and require their sum to be \(c_{i+1}\beta_i(K)\) using a binary sum chain. Thus an active forbidden test requests precisely one coordinate where \(H_j\ne s_{ij}\). Multiply the input \(H_j^{(i)}\) by \(t_{ij}\), and divide that product successively by two with Boolean remainders for the bit length of the fixed numeral \(s_{ij}\). Use length at least one. The rows for division are \(q_\ell=2q_{\ell+1}+r_\ell\), \(r_\ell(r_\ell-1)=0\). On a nonnegative starting value, the remainders and quotients are unique and nonnegative, by Euclidean division. Compare the low bits to the fixed numeral, and test whether the remaining quotient \(q\) is nonzero by a Boolean \(\epsilon\) with

\[
q=\epsilon+\sum_{\ell=1}^4 v_\ell^2,\qquad (1-\epsilon)q=0.
\]

Take the Boolean OR of the mismatch bits and \(\epsilon\), using integer OR gates \(u+v-uv\). At a selected coordinate require that OR to be one. This gives the exact disequality test. Inactive tests use all \(t_{ij}=0\). They still compute their Boolean outputs and all such rows are satisfiable. In any satisfying assignment with the named degrees bounded by \(B\), every one of these arithmetic auxiliaries can be chosen with magnitude at most \(\max(1,B)\): quotients only decrease, every selected sum is at most one, and the four-square witnesses have magnitude at most \(\sqrt B\). The fixed numeral appears only through its bits and the length of a division chain, so large target numerals do not add a magnitude penalty.

Criticalize the whole finite residual list at each stage independently. For residuals \(Q_j\), use private equations

\[
w_j=1+2Q_j,\qquad 2s_j=w_j(w_j-1),\qquad
p_j=\prod_{\ell\le j}w_\ell,\qquad S_j=\sum_{\ell\le j}s_\ell,\qquad p_{\rm last}S_{\rm last}=0 ,
\]

where the products and sums are computed by running chains of binary rows. On an intact stage the odd \(w_j\)'s have nonzero product and the triangular values \(w_j(w_j-1)/2\) are nonnegative. They vanish together exactly when all \(Q_j=0\). On deleting a \(w_j\) row put its output at zero. On deleting an \(s_j\) row make that \(s_j\) the negative sum of the other terms. On deleting a product row put its output at zero. On deleting a sum row choose its output to cancel all subsequent summands. On deleting the final row just evaluate the chains. Each prescription retains every other row. In the particular case of a single residual \(-1\) and all others zero, all auxiliary magnitudes in these deletion assignments are at most one: the ordinary \(w_j\)'s are \(1\) except for one \(-1\), and just that term contributes a triangular value of one.

In a puncture of stage \(k\), every earlier stage is intact, so \(c_{i+1}=1\) for \(i<k\). Thus those tests force (1). Conversely take any \(H\) satisfying (1). Put all its copies equal to it, use the indicated square witnesses and division certificates, and use \(c_i=1\) for \(i\le k\), zero thereafter. At stage \(k\) the outgoing signal is already zero, so its finite test is inactive. Its only nonzero residual is \(c_{k+1}-c_k=-1\), exactly the case with a height-one repair for arbitrary deletion. All other stages satisfy every residual. On the intact pair all signals are one, which gives (1) with all tests and the same magnitude bound. This proves the degree claims without treating auxiliary multiplicities as distinct splitting systems.

## 4. Geometry and Lipschitz constants

Place an oriented two-sphere for each degree variable on a locally finite connected spine. Each quadratic row uses a private basepoint with edges to its variable sites and one prescribed unit sphere. Put the graph, the unit spheres and the visible bit spheres in \(A\), mapping the graph constantly and each pinned sphere by its chosen degree map. All row arities and coefficient sizes are bounded. A homogenized row \(\sum_{a\le b}\alpha_{ab}d_a d_b=0\) is implemented by attaching a collared four-ball along a PL representative of \(\sum\alpha_{ab}[\iota_a,\iota_b]\), using the private edges for basing. Its composite with a map of the wedge represents \((\sum\alpha_{ab}d_a d_b)[\iota,\iota]\), by naturality and bilinearity. The Whitehead square is twice a generator of \(\pi_3(S^2)\), so the attaching constraint is exactly that row. [Čadek, Krčál, Matoušek, Vokřínek and Wagner, §§4–5](https://arxiv.org/abs/1302.2370)

Use PL mapping cylinders, a separate product collar and a PL four-ball cap, with compatible finite template triangulations. Row type is determined by bounded integer coefficients and which variable names repeat. Each variable meets only finitely many row blocks, including the duplicated equalities and local divider gates, so the source is locally finite. In each block the ball interior embeds, and an open four-simplex lies in just one such interior. From a point inside the removed simplex, radial projection in the ball gives a continuous retraction of the surviving block together with its attaching base to that base. A fixed relative PL approximation fixing the base gives an extension on the punctured block by composition. Thus any actual top-simplex deletion removes exactly that block's row constraint. [Whitehead, §10](https://doi.org/10.1112/plms/s2-45.1.243) · [Cohen, §4](https://annals.math.princeton.edu/1967/85-2/p03)

Give every simplex the regular Euclidean metric with unit edges and use the induced length metrics, including after deletion. The degree of a map from any fixed named sphere is bounded by a constant times the square of its Lipschitz constant, by the area inequality. The intrinsic metric on the sphere dominates the ambient metric, so a globally Lipschitz extension bounds every degree uniformly. This gives the lower estimate and the necessity of a uniform cap for a full Lipschitz extension.

For the converse, based degree-\(d\) maps of spheres have Lipschitz cost \(O(\sqrt{1+|d|})\), by packing \(|d|\) scaled copies of a fixed degree-one disk map into a square grid. Take the based maps and their reflection for negative degree. On each intact mapping cylinder use the wedge map composed with its fixed PL projection to the base (take a relative PL approximation to the continuous retraction fixing the top attaching map and the bottom). The top map has Lipschitz constant \(O(\sqrt B)\) at degree height \(B\ge1\); fill its nullhomotopy by Berdnikov's linear theorem on the product collar, and use a constant map on the cap. At the puncture use the fixed PL retraction above. Each estimate uses finitely many template constants. Their common bound holds globally in the length metric by gluing along simplex paths. Without a uniform degree bound, independent finite relative PL fillings still give a continuous extension by local finiteness. [Berdnikov, Theorem 1.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/topo.12239)

The comparison point is Ganz's fixed-pair finite extension theorem. Here the deletion spectra, finite cap deadlines and separation of continuous from globally Lipschitz extension use the same occupied-cylinder input on a countable pair. The exact outputs are named degree caps and finite feasibility, with coherent splitting systems obtained from adequate envelopes by finite branching. [Ganz, Theorem 4.19](https://hexagonmath.org/pdf/2612.00484v2#page=45) · [Manin/Lens ray data](https://hexagonmath.org/2612.00539v1)

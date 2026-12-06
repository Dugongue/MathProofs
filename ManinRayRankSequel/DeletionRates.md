# Exact degree and Lipschitz rates for single-simplex deletion

One fixed locally finite four-dimensional sphere-extension pair can measure where an open four-simplex was deleted. Its boundary maps use only degrees zero and one. Two named spheres read the cut. One has an exact minimum degree prescribed by an additive rate, and the other has an exact mixed-radix residue class. The whole degree-vector height minimum is the maximum of the two named minima and one. The optimum global Lipschitz constant is comparable to its square root with absolute constants.

The pair is fixed once the bit widths at its stages are chosen. The boundary bits, the rates, and the deleted simplex can then vary independently subject to the stated digit rules.

## 1. The programmable rates

Fix computable finite bit widths at each stage \(i\ge0\), sufficient to supply nonnegative integers \(b_i,a_i\) and \(m_i-1\). Require \(m_i\ge2\) and \(2a_i\le m_i-1\). Write

\[
R_k=\sum_{i<k}b_i,\qquad
M_0=1,\quad M_k=\prod_{i<k}m_i,\qquad
A_k=\sum_{i<k}M_i a_i .
\]

The telescoping identity \(M_{i+1}-M_i=M_i(m_i-1)\) gives \(0\le 2A_k\le M_k-1\). In particular \(A_k\) is the unique residue of least absolute value in \(A_k+M_k\mathbb Z\).

**Theorem.** There is a connected locally finite simplicial pair \((X,A)\) of dimension four, with all open four-simplices assigned to stages \(k\), and a boundary map \(f:A\to S^2\) obtained from these supplied bits. Let \(U,V\) be two fixed, unmarked two-spheres in \(X\). For every four-simplex \(\sigma\) of stage \(k\), put \(X_\sigma=X\setminus\operatorname{int}\sigma\). The following assertions hold.

1. The pairs of possible degrees \((d_U,d_V)\) for extensions on \(X_\sigma\) are exactly
   \[
   \{N\in\mathbb Z:N\ge R_k\}\ \times\ (A_k+M_k\mathbb Z).
   \]
2. The exact minimum, over those extensions, of the supremum of absolute degrees over all named spheres is
   \[
   H_k=\max\{1,R_k,A_k\}.
   \]
   The minimum is attained by a cellwise finite PL extension. With \((N,z)\) individually prescribed in the displayed spectrum, that minimum is between \(\max\{1,N,|z|\}\) and twice this number. For the additive track alone, the minimum with its degree fixed at \(N\) is exactly \(\max\{1,N\}\).
3. In the unit Euclidean length metrics, the infimum \(\Lambda_\sigma\) of global extension Lipschitz constants satisfies
   \[
   c\sqrt{H_k}\le \Lambda_\sigma\le C\sqrt{H_k},
   \]
   with \(c,C>0\) independent of the bit widths, the supplied bits, \(k\), and the simplex within the stage.

For example, fix any computable increment envelope \(B_i\) and use enough bits to encode every \(0\le b_i\le B_i\). Setting all \(a_i=0\) realizes, on one pair, every nondecreasing integer sequence \(R_0=0,R_1,\ldots\) obeying that envelope, exactly as the minimum degree on \(U\). There is no change of the cut index. Setting \(b_i=0\) and allowing the bases to vary measures a different invariant: the gap between consecutive possible degrees on \(V\) is precisely the product \(M_k\). Thus arbitrary products of supplied factors \(m_i\), including powers of a chosen base, are read from the full degree spectrum even on inputs whose preferred degree \(A_k\) vanishes.

## 2. An integral gate with a height-one puncture

For a finite nonempty list of quadratic residuals \(Q_j(x)\), \(1\le j\le q\), introduce private variables and impose

\[
\begin{aligned}
w_j&=1+2Q_j(x), & 2s_j&=w_j(w_j-1),\\
p_1&=w_1, & p_j&=p_{j-1}w_j &&(j\ge2),\\
S_1&=s_1, & S_j&=S_{j-1}+s_j &&(j\ge2),\\
0&=p_q S_q.&&
\end{aligned}
\]

Each equality is one row. On an intact block every \(w_j\) is odd, so \(p_q\ne0\). For any integer \(w\), \(w(w-1)/2\) is a nonnegative integer, and it vanishes precisely at \(0,1\). Thus \(S_q=0\) forces every odd \(w_j=1\), so all \(Q_j=0\). For \(Q_j=0\) the auxiliary values are uniquely \(w_j=p_j=1\), \(s_j=S_j=0\).

For a deleted \(w_j\) row take its \(w_j=0\) and evaluate the other defining rows, killing the product. For a deleted \(s_j\) row choose \(s_j=-\sum_{\ell\ne j}s_\ell\). For a deleted product row put its output equal to zero and propagate that zero. For a deleted sum row put its output equal to the negative sum of the later terms and propagate that sum. For a deleted last row evaluate all defining rows. In each case the displayed prescriptions solve the remaining rows for **every** choice of exposed \(x\).

If exactly one residual is \(-1\) and the others are zero, then the undisturbed \(w\)'s have one \(-1\) and the rest \(1\). Their triangular values have one \(1\) and the rest zero. Deleting a \(w\) row can only remove that \(1\). All the stated choices for the \(s\)'s, products, and sums then lie in \(\{-1,0,1\}\). This is the constant-height feature used below. Because products and sums have separate chain nodes, the row coefficients and arities stay bounded even when the number of residuals per stage grows.

## 3. Reserve stages and the exact spectrum

Use an incoming signal \(c_i\) and pin \(c_0=1\). Create reserves \(x_i,z_i\), whose zeroth entries will be the degrees on \(U,V\). At stage \(i\) include the residual \(c_{i+1}-c_i\). Use the **outgoing** signal \(c_{i+1}\) for all the arithmetic below.

For the additive reserve evaluate \(B_i=c_{i+1}b_i\) by a binary Horner chain. It starts at zero and, at each supplied bit \(\beta\) of \(b_i\) from most to least significant, has the row \(B^{\rm new}=2B^{\rm old}+\beta c_{i+1}\). Require

\[
x_i=x_{i+1}+B_i,\qquad x_{i+1}=\sum_{\ell=1}^4 u_{i,\ell}^2 .
\]

Also impose \(x_0\) as a sum of four squares in both stage \(0\) and stage \(1\), using separate variables. These two copies ensure \(x_0\ge0\) even if the deletion is in the first stage.

For the radix reserve set \(t_i=c_{i+1}z_{i+1}\). Use one Horner chain for \(J_i=(m_i-1)t_i\) from the supplied bits of \(m_i-1\), and another for \(D_i=c_{i+1}a_i\) from those of \(a_i\). Require

\[
z_i=z_{i+1}+J_i+D_i .
\]

These are integer quadratics of bounded arity and coefficients, independent of the bit widths. Apply §2 separately to the entire list of residuals at each stage, treating the reserves, signals, Horner variables and the square witnesses as exposed.

If a row is deleted in stage \(k\), intact earlier stages give \(c_i=1\) for \(i\le k\). Their recurrences telescope to

\[
x_0=x_k+R_k,\qquad z_0=M_k z_k+A_k .
\]

For \(k>0\) the intact stage \(k-1\) enforces \(x_k\ge0\). At \(k=0\) the intact second copy of the root test enforces this. It follows that every puncture witness has root degrees in the claimed spectrum. This reasoning uses only the intact prefix and applies to every extension, regardless of what it does close to the hole.

Conversely prescribe \(x_0=N\ge R_k\) and \(z_0=z\equiv A_k\bmod M_k\). For \(i\le k\) use

\[
x_i=N-R_i,\qquad z_i=(z-A_i)/M_i.
\]

The fractions are integral since \(M_i\mid M_k\) and \(A_k\equiv A_i\bmod M_i\). After stage \(k\), hold both reserves constant at their \(k\)-th values. Put \(c_i=1\) through \(k\) and zero thereafter. Compute each Horner chain and choose four-square witnesses for the nonnegative additive reserves. At stage \(k\), all arithmetic checks still hold: the outgoing signal is zero, so the reserves remain constant and the gated Horner values vanish. Its **only** nonzero original residual is \(c_{k+1}-c_k=-1\). The height-one puncture of §2 therefore supplies every remaining row of that stage, whichever row was deleted. All other stages are intact with uniquely forced wrapper variables.

Every additive reserve and its squares have absolute value at most \(N\) when \(N>0\), and vanish when \(N=0\). The same bound controls the additive Horner chain since each binary prefix of \(b_i\) is at most \(b_i\) and an active increment is at most \(N\). For \(i\le k\), \(|z_i|\le |z|\) if \(|z|\ge1\), from \(A_i\le(M_i-1)/2\) and integrality of the formula. When \(z=0\) the formulas give every \(z_i=0\). In an active radix stage, both \(a_i\) and \((m_i-1)|z_{i+1}|\) are at most \(2|z_i|\): for \(z_{i+1}<0\), use \(m_i|z_{i+1}|-a_i\ge(m_i+1)|z_{i+1}|/2\), and for \(z_{i+1}\ge0\) the terms are nonnegative. All intermediate Horner values obey these bounds because their unsigned binary prefixes are at most their final unsigned integers. In inactive stages those Horner values are zero. This proves the stated height comparison when both root degrees are prescribed.

Now take \(N=R_k,z=A_k\). Every \(z_i\) is nonnegative, and \(z_i=m_i z_{i+1}+a_i\) on the active prefix. All radix Horner values are then at most \(A_k\). Thus all degree variables, including the unit and all stage auxiliaries, have absolute value at most \(H_k\). The unavoidable root degrees and the unit give the reverse bound. This proves exactness and also gives the exact additive-only cost with \(N\) fixed.

On the undisturbed pair with just these stages, an integral solution exists exactly when both \(b_i\) and \(a_i\) are eventually zero. For any intact solution, the same telescoping equalities hold for all \(k\). The additive partial sums must be bounded by \(x_0\). The radix residue inequality forces \(|z_0|\ge A_k\) for each \(k\), so its digits must also be eventually zero as \(M_k\ge2^k\). Conversely use the remaining additive sum as the reserve and the remaining finite radix expansion as the other reserve. The intact radix solution is unique because all its values are fixed by residues modulo products tending to infinity. The root additive values are exactly the integers at least the total additive sum, with the additive excess constant thereafter.

## 4. The fixed simplicial family and its metric

Put the variables and row sites on a countable spine with a private edge from each row site to each of its variable-sphere sites. Use a separate prescribed degree-one sphere at each row to homogenize its equation. The spine, private edges, input and unit spheres belong to \(A\), with the edges mapped constantly. Each variable occurs in finitely many rows. Horner edges connect consecutive variables within a finite stage, signals and reserves are reused only within adjacent stages, and the two \(x_0\) tests are the only extra long-range uses. Thus the spine with the attached two-spheres is locally finite. There are finitely many row templates: the coefficient and arity bounds are absolute, and only finitely many patterns of repeated variable names can occur at fixed arity.

For a homogenized row \(\sum_{a\le b}c_{ab}d_a d_b=0\), attach a four-cell along a finite PL representative of \(\sum c_{ab}[\iota_a,\iota_b]\), using the private edges for the based sphere inclusions. For maps of sphere degrees \(d_a\), the image of the attaching sphere is \((\sum c_{ab}d_a d_b)[\iota,\iota]\). The Whitehead square is twice a generator of \(\pi_3(S^2)\cong\mathbb Z\) up to sign. Thus precisely the stated row governs filling. Conversely maps of the prescribed degrees on spheres, constant on the edges, fill independently over the row cells whenever their rows vanish. [Čadek, Krčál, Matoušek, Vokřínek and Wagner, §§4–5](https://arxiv.org/abs/1302.2370)

Use PL mapping cylinders, product collars and PL four-ball caps, triangulated with compatible interfaces from a finite template list. Each block is the quotient of a collared ball with only its outer boundary identified along the attaching map. Its interior embeds in the source. Every four-simplex belongs to one row block and its open interior lies inside that embedded ball. Upon deleting an open simplex, a radial retraction of the ball from a point in that open simplex gives a continuous retraction of the surviving block together with the attaching base onto the base. Approximate the retraction by a fixed relative PL map that agrees with the identity on the base. Thus deleting any one open four-simplex imposes exactly the constraints of all the untouched row blocks. In particular all the degree-spectrum statements transfer to these actual simplicial deletions. [Whitehead, §10](https://doi.org/10.1112/plms/s2-45.1.243) · [Cohen, §4](https://annals.math.princeton.edu/1967/85-2/p03)

Use the regular Euclidean metric with unit edges on each simplex and the resulting length metric. For the punctured \(X_\sigma\) take the length metric on that subcomplex. The target is the round unit sphere. A restriction to any named two-sphere of a globally \(L\)-Lipschitz extension is \(L\)-Lipschitz in the sphere's intrinsic metric because that metric dominates the ambient distance. Each of the fixed-metric spheres has degree bounded in absolute value by \(C_0 L^2\), by the area inequality. This gives \(\Lambda_\sigma\ge c\sqrt{H_k}\).

In the other direction, construct a based degree-\(d\) map at cost \(O(\sqrt{1+|d|})\) by fitting \(|d|\) scaled copies of one degree-one disk map in a square grid and mapping the complement to the basepoint. Reflect for negative \(d\). On each block first compose the wedge map with a fixed PL map of its mapping cylinder to the attaching base, identity on the base and equal to the attaching map on its top. The top map has Lipschitz constant \(O(\sqrt{H_k})\), with fixed template constants. For an intact row it is nullhomotopic, so Berdnikov’s linear nullhomotopy theorem for \(S^3\to S^2\) supplies a nullhomotopy of the same order on the product collar. Use a constant map on the cap. On the punctured row compose with its fixed relative PL retraction. Each local upper bound is uniform, since all templates and puncture positions come from finite lists. Finite or countable gluing with that bound gives a global bound in the length metric: a finite piecewise linear path can be divided into its simplex pieces, and the length metric is the infimum of lengths of such paths. This proves \(\Lambda_\sigma\le C\sqrt{H_k}\). A computable cellwise PL witness can also be produced from the degree selector by enumerating finite relative PL fillings of each nullhomotopic attaching map; the search for each cell terminates. [Berdnikov, Theorem 1.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/topo.12239)

## 5. Adding a ray constraint without weakening the readout

The same row argument permits a further fixed, locally finite, enumerated quadratic system \(Q_i(Y)=0\), provided each finite initial set of its rows has an integral solution with the prescribed boundary input. At stage \(i\) add a private \(q_i\) and the two residuals

\[
q_i-Q_i(Y),\qquad c_{i+1}q_i
\]

before applying §2. The arity and coefficient bounds may be any fixed ones. Use equality-copy chains if an original variable occurs infinitely often, so that each named sphere has finite incidence. The copies are part of \(Q_i\), including the corresponding requirements in finite initial sets. In the intact pair, all the old rows must vanish and the reserves obey the intact dynamics of §3. In a puncture of stage \(k\) choose a solution of the first \(k\) old rows and take \(q_i=Q_i(Y)\) everywhere. With the switch at \(k\), all the new residuals vanish, including the one at the punctured stage. Thus the **exact root spectrum stays the same**, since the earlier stages still force its necessary congruences and bounds and every pair in it extends across all the constraints.

If the initial \(k\) old rows admit a uniformly computably chosen assignment of height at most \(D_k\) to all variables, the new \(q_i\) values have height at most \(C_1(1+D_k)^2\). The raw degree upper bound therefore becomes \(\max\{H_k,C_1(1+D_k)^2\}\), and the root lower bound remains \(H_k\). When \(H_k\) dominates that finite-prefix resource, this again gives matching Lipschitz order. For instance, given computable \(D_k\), choose an increasing additive reserve with \(R_k\ge C_1(1+D_k)^2\) for \(k\ge1\), and choose the stage widths to fit its increments. This gives a calibrated quantitative construction even with the old ray conditions included. The distinction matters when the extra row system needs arbitrarily large finite-prefix witnesses and the chosen additive reserve grows more slowly.

The universal ray test has such a finitely satisfiable code. For a Baire tree \(T\), adjoin a disjoint tag followed by a strictly decreasing list of natural numbers. It supplies prefixes of every finite length and no infinite branch. For each hidden digit take a row of flags \(b_j\) and clocks \(d_j\) satisfying
\[
b_j(b_j-1)=0,\qquad (1-b_j)d_j=(1-b_j)d_{j+1}=0,\qquad
b_j(d_j-4d_{j+1}-1)=0.
\]
Once a flag is zero, the clock at the next flag is zero and \(4d_{j+2}=-1\) would obstruct any new tick. Infinitely many ticks would make the nonzero integer \(3d_0+1\) divisible by every power of four. A finite run of \(a\) ticks determines all clocks, starting with \((4^a-1)/3\). Digit-equality indicators are \(1-b_0\) at zero and \(b_{j-1}(1-b_j)\) for \(j>0\). Put the forbidden-prefix bits on the boundary and impose the vanishing of each product of a forbidden bit and the indicators for that prefix, splitting products into binary gates. For any finite set of rows choose a decreasing segment longer than all prefixes tested there, then pad by zeros and evaluate all wires and copies. Its clocks have a uniform computable height from the finite list of rows. A full solution supplies a branch of the original \(T\). For a compact set of binary rays, let \(T\) comprise the natural digit words whose concatenated blocks \(0^j1\) have occupied cylinders. Its infinite branches correspond precisely to rays with infinitely many ones, by compactness for the forward correspondence. Thus the observed cylinders give the boundary bits and the finite-prefix resource just used. [Manin/Lens ray encoding](https://hexagonmath.org/2612.00539v1)

## 6. Localized extensions

The reserve theorem can additionally have a full extension after every strict rational localization. Add a switch \(u_0\) with \(u_0(u_0-1)=0\) and require

\[
u_0\left((1+u_0+\textstyle\sum_{\ell=1}^4 v_\ell^2)v-1\right)=0
\]

in stage \(0\), using two auxiliary rows \(s=1+u_0+\sum v_\ell^2\), \(p=sv\) and the final row \(u_0(p-1)=0\). Add equality residuals \(u_{i+1}-u_i\) at each stage, and use \(g_i=c_{i+1}(1-u_i)\) instead of \(c_{i+1}\) in all reserve arithmetic. If combining with §5, replace \(c_{i+1}q_i\) by \(g_iq_i\) there as well. For an integral solution in an intact stage \(0\), \(u_0=1\) is impossible. Thus for every cut \(k>0\) the intact prefix still has \(u_i=0\), and all degree lower bounds and residue requirements remain. At \(k=0\) there is no such prefix to check. The explicit integral witnesses choose all \(u_i=0\) and the \(v\)'s zero. The new defining variables have absolute values at most one, and the same single residual \(-1\) occurs at the cut. Accordingly the localization switch preserves the exact height and root spectra for the plain reserve pair, and preserves the statements of §5 when that further system is included.

If a prime \(\ell\) is inverted, take \(u_i=1\), \(c_i=1\), \(v=1/\ell\), and a four-square representation of \(\ell-2\) for the \(v_\ell\) slots. Both reserves can then be constantly zero. In §5 arbitrary values of the old variables respecting their pins can be used, with \(q_i=Q_i(Y)\), because \(g_i=0\). All wrapped residuals vanish. This supplies a full degree witness over every ring \(\mathbb Z[S^{-1}]\) with \(S\ne\varnothing\). The localized \(\pi_2,\pi_3\) of the sphere are the localized integers and the Whitehead square continues to give twice a generator, so those witnesses produce actual extensions into the localized targets. [Hilton, Mislin and Roitberg](https://doi.org/10.1112/plms/s3-26.4.693)

Ganz’s fixed-pair construction provides the prior finite feasibility and localization baseline. The results here concern the exact spectrum and size of witnesses for every actual cut of a countable pair. The proofs of the stage arithmetic and of its simplicial implementation are written proofs. [Ganz, Theorem 4.19](https://hexagonmath.org/pdf/2612.00484v2#page=45)

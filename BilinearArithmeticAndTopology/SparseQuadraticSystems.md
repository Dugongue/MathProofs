# An exact term threshold for sparse integer bilinear systems

Let the variables of a system be partitioned into two sorts. Each term is a signed product of one variable from each sort. The primal graph joins distinct variables whenever they appear in a common equation. Count a variable's occurrences with multiplicity across terms, even when two terms are in the same equation.

**Theorem 1.** The following complexity threshold holds.

1. Integer solvability with at most one product per row is decidable in deterministic polynomial time, with binary-encoded integer right-hand sides and arbitrary occurrences.
2. For scalar multiplication, integer solvability is c.e.-complete with at most two products per row, coefficients in `{−1,1}`, right-hand sides in `{0,1}`, at most **three term occurrences** per variable, and bounded primal pathwidth. Each left-right pair occurs in at most one term in the entire system. For any c.e. set, the reduction on input `n` produces `O(1 + log(n+1))` rows and unknowns.

Ganz established two-term undecidability under bounded occurrences and pathwidth, and decidability for one-term multiplication rows. The explicit occurrence bound, unique product pairs, and polynomial algorithm below give a threshold in this more restrictive class. The bound of three concerns occurrences, and the exact threshold proved here concerns the number of products per row. [David Ganz, *Manin's bilinear conjecture and the decidability of map extension*, Theorem 2.7 and Remark 2.26](https://hexagonmath.org/2612.00484v2)

## One product per row

Absorb the sign of each term into its right-hand side. Check any empty row directly. Mark as forced nonzero each variable on an edge labeled with a nonzero product. Reject a zero edge whose endpoints are both marked. Every other zero edge will be satisfied by setting all unmarked variables to zero.

In each connected component of the nonzero edge graph, choose a left root. Temporarily set its value to 1 and propagate rational values along a spanning tree by dividing the edge label by the already assigned value. Write the resulting nonzero values as `a_i` on the left and `b_j` on the right. Test the products on every edge. If any fails, reject. In any solution, the root has a nonzero integer value `t`. The tree edges force left values `t a_i` and right values `b_j/t`. On every edge the product is independent of `t`, which proves the consistency test.

For integrality, let `L` be the least common multiple of the reduced denominators of the `a_i`. Then `L | t`. Since `t` is an integer, the right values can be integral only if all `b_j` are integers. In that case they are integral exactly when `t` divides every `b_j`. This holds for some nonzero allowed `t` exactly when `L` divides every `b_j`, in which case take `t=L`. The rationals formed on a tree path have bit length at most the sum of the bit lengths of the edge labels on that path. The least common multiple has bit length at most the sum of the bit lengths of the denominators. Rational propagation, each consistency check and the tests of divisibility therefore take polynomial bit complexity.

## Two products per row

The Davis–Putnam–Robinson–Matiyasevich theorem gives a fixed integer polynomial whose solvability with a parameter `n` expresses membership in a chosen c.e. set. If the witness variables are initially constrained to be natural, replace them by sums of four integer squares. Evaluate the resulting polynomial by a fixed arithmetic circuit with addition, multiplication, equality, successor and zero. Negative constants are supplied by predecessors, which use successor gates with inputs and outputs interchanged. A binary numeral for `n` uses a chain of doublings and optional successors, starting at zero.

For an exact addition gate it suffices to use multiplication, successor and equality. Define

$$T(x,y,z)\quad\Longleftrightarrow\quad (zx+1)(zy+1)=z^2(xy+1)+1.$$

Expansion makes this equivalent to `z(x+y−z)=0`. Applying the test to `(x+1,y,z+1)` makes the same error vanish after multiplication by `z+1`. Taking the difference gives

$$x+y=z\quad\Longleftrightarrow\quad T(x,y,z)\ \wedge\ T(x+1,y,z+1).$$

This equivalence holds in every commutative ring, including when either multiplier is a zero divisor. Introduce a variable for each intermediate operation in each test. Every original addition gate takes a fixed number of new gates.

Take anchor variables `a,b`, of opposite sorts, with `ab=1`. For each arithmetic variable `v` introduce `X_v,Y_v` of opposite sorts, and one row `X_v b−aY_v=0`. Its value is `X_v b=aY_v`. The product, successor, equality and zero rows are respectively

$$X_uY_v-X_wb=0,\qquad X_wb-X_ub=1,\qquad
X_ub-X_vb=0,\qquad X_vb=0.$$

The product of the represented inputs equals `X_uY_v` because `ab=1`. Conversely, any arithmetic solution extends by taking `a=b=1` and copying each value into both sorts. Every row has the required alphabet. Before reducing occurrences, a path decomposition can keep the two anchors in every bag. It then uses one bag per constant-size binary digit block, with the two representatives of the outgoing numeral register shared with the next block. A final bag contains the fixed polynomial circuit and the terminal numeral register. This gives constant width and logarithmic size.

Now give every **endpoint of every individual term** a fresh variable, in its original sort. For each old variable link its copies in order of the rows where they occur. Adjacent left copies `x,x'` have the two constraints

$$ab=1,\qquad xb-x'b=0,$$

with a fresh left anchor `a` and a fresh right anchor `b` for that link. For adjacent right copies use `ab=1` and `ay-ay'=0` with fresh anchors. The two constraints imply equality of the copies by multiplying by the other anchor. Equal copies satisfy the constraints with both anchors 1. Every copy is used once in an old term and at most twice as an endpoint of a link. The anchor shared by the two products in a link occurs exactly three times, and the other anchor occurs once. All old terms have private pairs, and every link has private anchors, so no pair repeats.

For a quantitative pathwidth check, assign each old row to one bag that contains its variables. Such a bag exists because the row is a clique and the bag-index intervals of its vertices intersect pairwise. Order rows by their assigned bag and order copies within a row arbitrarily. Sweep the old bags, retaining the latest copy for each live old variable with another occurrence. While handling a row, introduce each of its at most four copied endpoints, and for every predecessor link introduce its two new anchors, process both link equations and forget the anchors. Keep the copied row endpoints through the original row and discard a representative once superseded and no longer needed in the current row. Each bag needs at most `w+1` old representatives, four row endpoints and two fresh anchors for one link. All variables have contiguous bag sets, and each row appears in a bag. Thus a preexisting width bound `w` becomes at most `w+6`. Each old term generates at most two endpoint copies and each new link contributes two rows, so the size bound remains logarithmic. Enumerating integer assignments gives the c.e. upper bound.

The width can be bounded in terms of the number `m` of integer witnesses in the chosen polynomial representation. Keep those witnesses and the input throughout a sequential evaluation of the fixed polynomial, one monomial at a time. Outside these `m+1` persistent scalars, the evaluation uses at most eight live scalars. Multiplication builds the current monomial while keeping the running sum. During addition, keep the three inputs of the current test and, in the shifted test, the original output for the next monomial. To evaluate the product test, first compute its left side from `zx+1` and `zy+1`. Keeping that left side, compute `xy+1`, `z²` and their product, then use one successor relation for the equality. This uses at most four temporaries in addition to the test inputs and retained output. The binary numeral blocks fit within the same bound. Two representatives for each live scalar and two anchors give bags of size at most `2m+20`. After cloning, the pathwidth is at most **`2m+25`**. In particular one may take **47** using Sun's published eleven-witness result, or **43** using his nine-witness preprint. [Sun, published eleven-unknown theorem](https://arxiv.org/abs/1704.03504) · [Sun, nine-unknown preprint, v3](https://arxiv.org/abs/2609.01594v3)

## Fixed counts when binary numerical inputs are allowed

**Theorem 2.** Integer solvability is c.e.-complete in a fixed system of at most **68 quadratic equations in 116 unknowns** in which one right-hand side carries the input number and all left-hand sides are fixed. Using Sun's November 2026 preprint, the bounds are **55 equations and 105 unknowns**. The equations may have arbitrary integer coefficients and may include linear terms.

For both counts, impose positivity on a witness `u` with one quadratic equation

$$2u=2+s_1(s_1+1)+s_2(s_2+1)+s_3(s_3+1),$$

where each positivity constraint has three fresh integer variables. Every term after the 2 is nonnegative for all integer arguments, and Gauss's three-triangular-number theorem supplies witnesses for every positive integer `u`.

For the published count, use the quadratic presentation of Jones's universal system constructed by Mishchenko and Treier. Their equations (8)–(57) number 50. The construction starts with at most 53 witness variables, eliminates 17 and adds 26, for at most 62 witnesses. Fix the index parameters for a c.e.-complete set of positive integers. The positive input appears only in (57), so write that row as `Γ₂₆−ε=n+1` for inputs `n≥0` and choose the index for the shifted set.

The other equations and the retained positivity conditions first force positivity of the following 36 variables, in the displayed order:

| Variables whose positivity follows | Source equations and sign check |
| --- | --- |
| `Γ₂₆, Γ₁, B` | (57), (8), (27). The positive index parameter in (27) gives `B>3 z̄`. |
| `Γ₉, Γ₂₄, Γ₈, Γ₂₀, Γ₂₁` | (15), (55), (14), (24), (25). In (55), `Γ₂₄=1+λ(B−1)`. |
| `N, Γ₁₅, U, Y, M, Γ₂, Γ₂₃` | (37), (21), (44), (45), (43), (9), (54). Each is a sum, a square of a positive integer, or a product of positive integers. |
| `C₁, Γ₂₅, Γ₄, Γ₁₃, Γ₁₄, E, Γ₁₂, H` | (30), (56), (11), (19), (20), (49), (18), (52). In (30), `Γ₂₃−1≥0`. |
| `P, K, Γ₁₆, Γ₁₈` | (39), (42), (22), (23). In (42), `P−1≥0`. |
| `c, Γ₅, Γ₆, Γ₂₂, Γ₁₁, Γ₁₀, I, e, l` | (31), (12), (13), (26), (17), (16), (47), (34), (33). Use `Γ₂₆−ε=n+1>0` and `B−2 z̄>0`. |

The table is also valid as a first pass with the positivity of `R,D,G` temporarily deferred. In that pass postpone `M,Γ₂,Γ₂₃,C₁,Γ₂₅,Γ₄,Γ₁₃,Γ₁₄,E,Γ₁₂,H,P,K,Γ₁₆,Γ₁₈,Γ₁₀,I` until their prerequisites have been proved positive. Equation (34) gives `e>z̄`. From (32), with `Γ₇>0`, obtain `Γ₂₆l<Γ₂₄` and `BΓ₆<Γ₂₄`. The first summand `Γ₂₄−1−(Γ₂₆−1)l` of (36) is therefore at least `l`, and the other summands are positive because `Γ₉=λB` and `B>3 z̄`. In (35) the terms with `−4 z̄²Γ₂₂` and `4 z̄ eΓ₂₂` add to a positive quantity. Its last parenthesis is positive because `Γ₂₂=Γ₆Γ₂₀`, `Γ₂₁=Γ₂₄Γ₂₀`, and `2 z̄Γ₆<BΓ₆<Γ₂₄`. This gives `S,T>0`. Equation (38) gives `R>0` since `Γ₁₅=N²>N>1`.

Resume the deferred variables using `R>0`. From `Γ₂₄≥B` and (37) we have `N>B`, so `Y=Γ₁₅s>B` and `Γ₂₃>B`. Equations (10) and (28) now give `Γ₃>0` and `D₁>0`. Equation (46) reads `D=Γ₂₅(Γ₂₃−2)+γ(4Γ₂₃−5)+Γ₂₆w>0`. Equations (18) and (50) give `Γ₁₁=(Γ₂₃²−1)E²+1≥Γ₂₃`, so (51) gives `G>0`. These signs supply the remaining prerequisites in the table. Finally `P≥2` and `Γ₁₈=PK` give `Γ₁₉²=1+Γ₁₈²−K²>0` in (40). The variable `Γ₁₉` only occurs squared, so take its positive absolute value.

In total, 44 of the positivity conditions follow from the remaining conditions and, for `Γ₁₉`, the permitted sign choice. At most 18 positivity constraints remain, yielding `50+18=68` rows and `62+3·18=116` unknowns. [Jones, *Universal Diophantine Equation*](https://doi.org/10.2307/2273588) · [Mishchenko–Treier, *Universal Input of Knapsack Problem for Groups*, §4](https://doi.org/10.1088/1742-6596/1050/1/012054)

For the preprint count, Sun's equations (8.10)–(8.25) have 35 quadratic rows and 47 positive witnesses. Fix the index data and use the additional row `x=n` for `n≥0`. In Sun's notation it suffices to impose positivity on the following 19 variables:

$$c,D_0,\ell,\mu,\alpha,\Delta,\lambda,\varepsilon,\quad
\phi,F,i,j,o,\quad k,w,r,\quad L,\eta,s.$$

Here are the sign implications for the other witnesses.

1. Equations (8.10) and (8.14) give `B>4b`, `Q≥B>q+1`, and positivity of `L_B,c₂,Q₂,N,H_c,H_ℓ`, using `c₂=c²` from (8.12). The right side of (8.13), written as `K₀+W_*(B−q−1)+μ(B−q)`, is positive. Hence `Bℓ<Q`. In (8.15), `g≥−xB>−Q²` and `Q₂e≥Q²`, giving `S>0`. In (8.16), `(b−1)ℓ<Q/4`, while `Q−1+(1−q)λ=(B−q)λ>0`. All three terms of that row for `T` are positive.
2. Equations (8.17) and (8.22) give `N₂,R,V,A,J′>0` and `A>B`. They give `(D′)²>0`, so take the positive absolute value of `D′`, which occurs only squared.
3. Equations (8.10)–(8.12) give `C₁,Γ,J₁,D₁>0`. For `D₁`, use `D₁=Q+C₁(A−B)+αΓ`. Now `C=2R+1+C₁+φ>1` and `J_AC=AC>0`. Equation (8.23) gives `D=bw+(A−2)C+r(4A−5)>0`. Consequently `X_c,Y₀>0` in (8.19). The identities (8.18)–(8.19) give `F²=(A²−1)C²X_c²+1≥A²`. With the retained positivity of `F` this gives `F≥A`, so (8.20)–(8.21) give `G,H_J,J_GH,I>0). Finally, (8.18) gives `D²=J_AC²−C²+1<J_AC²` and hence `K_p=A(J_AC−D)>0`.

Every solution with the 19 sign constraints therefore yields a fully positive solution, after the harmless choice of sign of `D′`. This gives `35+1+19=55` rows and `47+1+3·19=105` integer unknowns. Both complexity claims follow from universality and enumeration. [Sun, *On Hilbert's Tenth Problem over the Integers with Few Unknowns*, v3, §8](https://arxiv.org/html/2609.01594v3#S8)

**Theorem 3.** If `S ⊆ ℕ` has a Diophantine representation with `m` integer witnesses, then `S` reduces to the image of a single integral bilinear map with **`m+1` left variables**. Consequently, there is a fixed such map with 12 left variables and c.e.-complete image. The count becomes 10 using the nine-integer-witness representation in Sun's November 2026 preprint.

Write the fixed polynomial as `P(n,z)=Σ_{k,μ} c_{k,μ} n^k z^μ`, with `m` scalar witness coordinates `z`. Use left variables `x_0,x_1,…,x_m`. For each relevant `k` give the right side variables `w_{k,μ}` for the monomials and their prefixes. Use rows `x_0w_{k,0}=n^k`, including `x_0w_{0,0}=1`. If `μ=e_i+ν`, use `x_0w_{k,μ}=x_iw_{k,ν}`. The readout is the single row `Σ_{k,μ} c_{k,μ}x_0w_{k,μ}=0`. The unit row forces `x_0=±1`. By induction `x_0w_{k,μ}=n^k z^μ` where `z_i=x_i/x_0` is integral. Conversely, set `x_0=1` and use the displayed monomial values for all right variables. The coefficient arrays are fixed and only the prescribed target vector depends on `n`. The witness count uses the Diophantine representations of a c.e.-complete set in Sun's proofs. [Sun, published eleven-unknown theorem](https://arxiv.org/abs/1704.03504) · [Sun, nine-unknown preprint, v3](https://arxiv.org/abs/2609.01594v3)

Lean verifies the addition, local equality and normalization identities, with only `propext` and `Quot.sound` in their axiom dependencies. The decision algorithm, complexity reductions and numerical bounds are written proofs.

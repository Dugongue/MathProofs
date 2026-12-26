# Canonical minimum tree realizations via matrix spaces over finite fields

Let $R$ be a finite commutative local ring with maximal ideal $J$, $J^2=0$, and residue field $k$ of characteristic $p$. The inputs include additive cyclic coordinates, multiplication by structure constants, the residue map, a $k$-basis of $J$ and ordinary finite-field coordinates. The characteristic may be $p^2$. There is no bound on the dimension of $J$.

**Theorem.** Given a free multilinear recursive system with prescribed tree layouts for the transitions, there is a deterministic polynomial bit time algorithm that produces a canonical free realization of its scalar behavior simultaneously attaining all minimum state ranks and internal transition bond ranks. For a generator-given $p$-group acting by common substitutions on free external arguments, the algorithm also canonizes modulo that action and supplies a transporter and generators of the full external stabilizer.

All bases, generator matrices and local arrays count toward the input size. Signatures, layouts, observation lists and their orders, and group data are fixed for comparison. The bound is polynomial in their explicit size and in the given ring encoding, including $\log p$. There is no enumeration of field elements or subspaces required by our reduction.

We use the [square-zero Hankel realization theorem](../SquareZeroHankelRealizations/README.md) and the matrix-space algorithm of Ivanyos, Qiao and Subrahmanyam, [Constructive noncommutative rank computation is in deterministic polynomial time](https://arxiv.org/abs/1512.03531), Theorem 1.5 and Corollary 1.7. The construction below identifies finite intrinsic data on which to run the optimization, then synthesizes transitions by finite linear equations. Equal behaviors may start with entirely different, possibly redundant, internal realizations.

## 1. Finite lists determined by the behavior

Expand prescribed networks into binary operations as in Section 5 of the Hankel theorem, retaining original and auxiliary sorts. A state module at a new sort is the corresponding bond space. Make each external occurrence a basis input at a leaf, with a constant label for each basis vector. More explicitly, treat the leaf array on that external slot as the list of constant vectors on its outgoing bond. For external slots attached directly to a vertex one may put a fixed identity leaf there and contract its artificial edge back after synthesis. Constants added this way are exclusive to that location in the expanded signature. Tree observations are fixed scalar linear functionals on individual sorts. An observed term is evaluated using that functional at its root. Ordered basis terms determine all external answers by multilinearity.

Write $B_s$ for the row module of the Hankel matrix of a sort, $C_s$ for its column module. A row is the list of answers on every observed one-hole context. A column is the list on all terms of the given sort. Both modules are finite. The length of a finite $R$-module $M$ is $\log_{|k|}|M|$, since its successive radical layers are $k$-spaces. Put $e=1+\dim_k J$. All submodule chains inside $R^n$ have at most $en$ strict steps.

Linear systems and submodule membership over $R$ are polynomial bit operations. Indeed $p^2R=0$, so scalar equations reduce in additive coordinates to linear congruences modulo $p$ and $p^2$. Multiply equations modulo $p$ by $p$ and use elimination modulo $p^2$, taking least-valuation pivots to clear rows and columns. Unknowns modulo $p$ may be represented by arbitrary lifts modulo $p^2$ because all additive maps respect their orders. This also gives kernels and sizes by diagonalization and projection, or by counting solution lifts and dividing by the uniform number of representations. Use deterministic pivot and residue choices.

Compute the reachable state submodules by forward closure, and the context functionals on the original free state modules by backward closure from observations with reachable siblings. Each round forms all local products on generating lists. Retain only elements strictly increasing the current submodule. The length bounds give polynomial time. Pairing these two generating lists gives an explicit matrix whose row and column modules are isomorphic to $B_s,C_s$, respectively. Agreement on a generating list is agreement on the full opposite side.

Let
$$
h=\sum_s\ell(B_s),\qquad d=\sum_s\ell(C_s).
$$
Terms of height at most $h$ span the row modules. Indeed their spans grow by applying the induced operations on rows, which are well defined because fixing all other arguments gives a context. A stationary round is permanent. Start at height zero with no terms and give constants height one. Likewise contexts of hole depth at most $d$ with siblings of height at most $h$ span the columns, starting with bare observations. Backward extensions depend only on sibling rows and the parent column, by substitution. Both caps are intrinsic.

On each sort select the first terms through this height cap whose rows strictly increase the previous span. Order terms by root label then recursively by argument tuple with one lower cap. Select contexts similarly starting with observations, then using the operation and hole position immediately above the hole, parent context at one lower depth cap and sibling term at cap $h$. Fix all orders once.

These lists are computable without expanding the term sets. At each cap and sort retain on the input free states just the first values strictly enlarging the span, and proceed in the same manner on the input duals for contexts. A discarded value is an $R$-linear combination of earlier values. Replacing a discarded argument at a parent uses only earlier tuples, so every prefix span is preserved, including after pairing with the opposite generating list. At the final cap select on the actual row or column images. Thus the answer is identical to selection in the full ordered sets. Lists have polynomial size by length, and terms and contexts use pointers to earlier selections. Comparisons use stored comparisons of subexpressions. In particular the selected terms and contexts, in their specified order, depend only on the behavior.

## 2. The optimization on finite matrices

Write $H$ for the matrix of answers on one pair of selected lists. Its rows and columns generate all responses in the respective senses above. Use free coordinates $X,Y$ on the lists. For the reduced pairing over $k$ take left and right kernels $K_X,K_Y$ and rank $r$. On these kernels the values on lifts give a $J$-valued bilinear pairing $d$ because $J^2=0$. Write $D_i:K_X\to K_Y^*$ for its scalar components. We need the smallest maximizer $U$ of
$$
\dim U-\dim L(U),\qquad L(U)=\sum_i D_i U.
$$
The objective is supermodular, so the smallest maximizer is unique by intersection.

Here are details reducing this choice to ordinary maximum shrinkage. Put $m=\dim K_X+2$ and replace each map by all tensor products with elementary matrices $k^{m-1}\to k^m$. For a subspace in the enlarged domain let $S$ be the span of all its coordinate projections into $K_X$. The enlarged image span is exactly $L(S)\otimes k^m$. Consequently every optimizer is $S\otimes k^{m-1}$ and maximizes
$$
m(\dim S-\dim L(S))-\dim S.
$$
This chooses precisely the smallest original maximizer. Pad to square matrices by zero rows or columns. Added domain directions belong to every optimal shrinkage space and contribute a fixed surplus. Added codomain directions have no effect. The cited finite-field matrix-space algorithm finds a maximum-shrinkage subspace in deterministic polynomial time, including for small fields. Projection recovers $U$. Zero-sized cases use the objective directly.

Return to the original finite pairing. Put $W=L(U)^\perp$ inside $K_Y$ and $A=U^\perp$ in the full reduced dual of $X$. The required free rank is $\dim A+\dim L(U)$ by the Hankel theorem. These choices transfer exactly to the infinite term and context spaces. In detail, express all rows and columns in the selected lists using the identity expressions on the lists themselves. The resulting split surjections on free spans pull back the finite pairing to the full pairing. The reduced kernels of these surjections pair trivially in the lifted radical pairing against the opposite reduced Hankel kernel. Hence every optimal pair contains them, since adjoining them would otherwise strictly improve the cost. Taking inverse images therefore preserves the entire optimization and its smallest choice.


The optimization is also present in the reverse direction. Given square matrices $D_i$ of size $n$ over $k$, take $R=k\oplus J$ with $J^2=0$ and basis $\epsilon_i$ of $J$. Realize the matrix $\sum_i\epsilon_i D_i$ by taking its columns as constants of one free sort and coordinate projections as observations. There are no other operations. Its minimum free state rank is
$$
n-\max_S\bigl(\dim S-\dim\sum_i D_i S\bigr),
$$
the noncommutative rank of the matrix space. Here the term side is indexed by columns. Thus even the one-sort constant problem contains the full matrix-space rank problem.

## 3. Canonical synthesis on the finite data

At each sort use the three coordinate classes of Section 4 of the Hankel theorem. Choose context combinations reducing to a basis of $K_X^\perp$, additional **auxiliary** functions prescribed only by their reductions completing that basis to $A$, and radical-valued contexts lifting a basis of $K_Y/W$. Use deterministic elimination in the finite matrices for all choices. Every term now has specified response values and specified auxiliary reductions. On the selected terms choose arbitrary deterministic lifts of the latter. For an operation applied to a tuple of selected terms, its output prescriptions are determined by evaluating that term on selected contexts and expressing its row in the selected list. Ambiguities in the expression do not change the auxiliary reductions, by the pullback property of Section 2.

For each response coordinate of a binary transition solve for a bilinear form $F$ on the chosen free child spaces. On each pair $x,y$ of selected child value vectors impose
$$
F(x,y)=\text{prescribed response},\qquad
F(\delta,y)=F(x,\eta)=0
$$
for $\delta,\eta$ ranging over generators of the radical parts of the respective auxiliary coordinate spaces. These are linear equations in the coefficients. The omitted mixed term vanishes by $J^2=0$. For auxiliary output rows solve just the value constraints modulo $J$. Unary transitions, constants and scalar observations use the corresponding constraints with fewer arguments. The uniform lift construction in the Hankel theorem proves consistency. In particular it works for independent variations at identical child sorts, since the response identities there are sums of products valid for arbitrary lifts separately in the two factors.

For sufficiency, any actual term row is a combination of selected rows. Its prescribed child vector is the same combination of the chosen vectors up to a radical error in auxiliary positions. This follows for exact coordinates by the row identity and for auxiliary coordinates by Section 2. The imposed equations therefore give correct prescribed outputs on arbitrary terms by multilinearity and the descent of operations to row modules. Induction proves equality of behavior. Deterministic solves on the ordered intrinsic data produce identical local arrays for equal behaviors. The Hankel lower bounds give simultaneous minimality. This proves the fixed-basis assertion.

## 4. External groups

Suppose a $p$-group $G$ is given by generators acting on the free external spaces, using inverse substitutions in observed answers and the contragredient convention for dual spaces. On a basis list of any external slot this is a common linear recombination of the corresponding constant labels. Row and column spans are unchanged up to isomorphism by these invertible substitutions, at auxiliary sorts as well. Thus $h$ and all minimum ranks are invariant.

Order the scalar answers through height $2h$. This list separates the orbit. For two transforms take paired row modules at each sort and close under simultaneous terms. A stationary round is permanent and the total length is at most $2h$. Vanishing of the difference observations through the cap is therefore sufficient.

Use bases in which substitutions are upper unitriangular modulo $J$. Such residue bases are found by solving for a common fixed vector, passing to the quotient and repeating. A nonzero finite vector space has a nonzero fixed vector under a $p$-group in characteristic $p$ by counting orbits. Lift the bases to $R$. In the recursive term order keep the basis labels at each external slot consecutive and increasing. Expansion of a substituted term then gives a lower unitriangular action on the answer list modulo $J$.

Read first all residue answers and then all radical parts, subtracting a fixed section of the residue for the latter. Within each entry use ordered prime-field coordinates. A transformed residue coordinate equals itself plus a function of preceding coordinates. The same holds at the radical stage. Indeed, writing the full list as section values plus a vector in $J$, the action on the latter uses only the reduced matrix, and the section contribution depends only on already read residues. This argument does not need an additive section.

At the earliest coordinate moved by a current generator, the preceding coordinates are fixed by the whole current subgroup. The displacement is an additive homomorphism to $\mathbb F_p$. Use a power of a moving generator to set the coordinate to zero, and retain the full kernel. This preserves exactly all ways to attain the chosen prefix. Iteration gives the least list, a transporter and the full stabilizer, since the list separates the orbit. Each step costs index $p$.

For the first discrepancy, compare paired systems on ordered term lists as in Section 1, retaining evaluations strictly enlarging the previous $R$-span. First test the difference observation modulo $J$ and, only when that vanishes throughout, test the full difference. The first nonzero value in each test is retained by prefix span preservation. Inspect its prime-field coordinates directly. Reapply accumulated substitutions to the starting system to avoid growth of its description.

For completeness the group calculations require only successive additive tests. Test the strict upper residue entries by increasing superdiagonal distance, splitting into prime-field coordinates. Once the residue is the identity, test entries of $g-I$ in $J$ the same way. These tests are additive on preceding kernels by multiplication and $J^2=0$. Prepend a displacement test when computing its kernel. Sift by storing at most one pivot normalized to one at each test and clearing incoming elements by powers. If a nonzero test lacks a pivot, install the normalized residue and restart. Power normalization preserves its cyclic subgroup. Require the original generators, pivot $p$-th powers, and conjugates of later pivots by earlier ones all to sift to identity. At termination the pivots generate the group, and each later suffix is normal inside the preceding suffix by the conjugate checks and finiteness. Its quotient has order $p$ at every occupied test by normalization and the power check. Thus dropping the first pivot at an occupied displacement test generates exactly the kernel. There are polynomially many tests and installations, and powers use binary powering.

Finally apply Sections 1–3 to the resulting behavior in the original fixed bases. The number of displacement steps is polynomial by the order bound from the explicit matrix dimensions. All list, linear-system and matrix-space sizes are polynomial in the input. This completes the proof. $\square$

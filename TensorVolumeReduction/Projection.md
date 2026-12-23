# A single ordinary comparison from partial determinant information

Work over a fixed finite field $k=\mathbb F_q$. Use three invertible mode maps in the covariant tensor convention. TI asks for any transporter. TI_SL prescribes determinant one on each mode. We allow any prescribed simultaneous triple.

**Theorem.** A deterministic polynomial-time test on a raw pair and a requested triple may certify impossibility, give a single equivalent ordinary TI instance, or report that the test does not apply. The applicability criterion is (1) below, computed without a TI oracle. It allows arbitrarily large simple modules. It suffices for the uncertainty left by the small modules and determinant equations to be correctable by known self-comparisons. One can repeat the test with all previous necessary constraints in force, still giving one ordinary instance.

We use determinant calculations on truncated word spaces. Instead of recovering a profile by adaptive queries, we keep actual maps on small constituents and introduce **existential scalars** for the other determinants. The scalars need not be realized by any genuine comparison. A difference calculation accounts for this loss.

## 1. An algebra on the two inputs

Use a system of named vector spaces, vectors, linear and bilinear maps. Encode the tensor as a bilinear map on two duals with output in the third space. Use evaluation pairings into a fixed scalar line. We use the [packing argument](Branch.md#packing-the-named-data) to turn such systems into ordinary TI.

Include roles for words through any fixed length in the original modes and duals. Force tensor products by canonical bilinear maps and duals by pairings. The original comparison extends uniquely on these roles. Choose the same list and dimensions on both sides.

Call the systems $A,B$. Write equations for the entries of all maps and their inverses. Use both inverse identities and the equations expressing commutation with the named data. For the maps used here these have degree at most two. Include also the reverse equations with inverse variables. One may include field equations if within the chosen fixed degree bound $d\ge2$. In polynomials of degree at most $d$ close the span under variable multiplication of all elements of degree below $d$, taking the intersection with the lower-degree space anew after every enlargement. Stop at stability. This takes polynomial time. Every actual comparison satisfies all resulting affine linear equations. This truncation is related to [Derksen's approximate categories](https://arxiv.org/abs/1012.2081).

Let $U_A,U_B$ be direct sums of the roles. For each of the four ordered pairs take the span of the block diagonal forward tuples solving the affine linear constraints, projecting out all other variables. An empty affine space gives the zero span. Generate a matrix algebra $R$ on $U_A\oplus U_B$ by these four spaces in their respective corners and by the two whole-side projections $e,f$. Compute by linear span and multiplication. Its elements preserve the role indexing. The cross corners contain every genuine comparison and its inverse in the appropriate directions. This use of generation avoids any requirement that truncated solutions compose.

Find $P\in fRe$ and $Q\in eRf$ with $QP=e,PQ=f$, or reject if none exist. Indeed these conditions hold for an actual comparison and its inverse. This computation is isomorphism of the right $R$-modules $eR,fR$. A module map is left multiplication by the image of the generating idempotent. The two inverse identities are precisely the stated ones. Use [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) on right multiplication by a basis of $R$. The resulting $P$ is a rolewise linear isomorphism. It need not carry any of the tensors.

Put $E=eRe$. For any genuine system comparison $g$ write $g=P r$, with $r=Qg\in E^\times$. No search for $g$ takes place in this construction.

## 2. A determinant calculation

Use the radical $J$ and a decomposition $E/J=\prod_j M_{t_j}(K_j)$ over finite extensions of $k$. The explicit algebra algorithms over fixed finite fields are polynomial time, as in [Rónyai](https://doi.org/10.1016/S0747-7171%2808%2980017-X) and [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14). For an $E$-module $W$ use the row $v_W$ of multiplicities of the simple modules. Compute it on successive layers of the radical filtration by taking the dimensions over $K_j$ of the images of the first matrix idempotents.

Let $m=q-1$ and take logarithms in $k^\times$ using a constant table. The case $q=2$ is immediate. The unknown $z_j$ for an actual comparison is the logarithm of $N_{K_j/k}(\det_{K_j} r_j)$, with $r_j$ the component of $r$. On a simple module the determinant over $k$ is this norm, as seen by extending scalars to split the field. Multiplying along a composition series shows that for each role $W$ the actual log determinant is

$$
 y_W=c_W+v_W z,\qquad c_W=\log\det P_W .
$$

Write $c+Dz$ for the three original output coordinates. Form a linear congruence system $Az=b$ modulo $m$ by enforcing the following identities on the expressions $y_W$ wherever the indicated maps are part of the construction.

* A rigid coordinate space has log determinant zero. Dualization negates log determinant.
* A tensor product of $V,W$ has log determinant $(\dim W)y_V+(\dim V)y_W$ in product bases.
* For a named exact sequence the middle log determinant is the sum of the other two in compatible bases. For an exterior power of positive order $i\le\dim W$ the log determinant is $\binom{\dim W-1}{i-1}y_W$ in wedge bases. This follows by triangularization over the algebraic closure.

Use only structural identifications actually imposed, computing constants in the specified bases. For example wedge powers can be included successively by exterior multiplication if the sizes are polynomial. Every actual comparison gives a solution.

## 3. The computable test

Let $I=\{j:t_j\le C\log_2(N+2)\}$ for fixed $C$ and original dense input length $N$. No bound on $[K_j:k]$ is needed. Let $L$ be a subgroup of **realized** log determinant triples of self-comparisons of the original source. Here is a deterministic choice. Hold one mode fixed, regarding the tensor as an ordered list of maps $T_i:X\to Y$ after dualizing one of the other roles. Solve $bT_i=T_i a$ for the algebra of pairs $(a,b)$. Its units give exactly these self-comparisons. The two rows of simple multiplicities on $X,Y$ give the determinant image by taking their joint column span modulo $m$, negating the dualized coordinate and inserting zero on the fixed mode. Indeed all simple-factor determinants are available by diagonal matrices, finite-field norms are surjective and units lift across a nilpotent ideal. Sum the subgroups for the three choices. Additional directly verified self-comparisons may be included.

The sufficient test is

$$
 D\{u:Au=0,\ u_I=0\}\ \subseteq\ L. \tag{1}
$$

Use Smith normal form or compute separately modulo each prime power dividing the fixed $m$. If $Az=b$ with $c+Dz=\tau$ is inconsistent for the requested log triple $\tau$, reject outright.

## 4. Compiling the existential variables

Build the following system whether or not (1) holds. Retain the ordinary system comparison. For $j\in I$ force the actual scalar corresponding to $z_j$ as follows.

In a direct sum of copies of $U_A$, embed $E$ by the columns of its matrices in the source bases. Use the columns of $PE$ on the target, parametrized by that same $E$. The repeated comparison takes the first embedding to the second by left multiplication by $r$. Force this by marking the embeddings and direct sum inclusions. Project $E$ on both sides onto $K_j^{t_j}$ by taking the first column of the indicated simple component. Its surjectivity forces the action $r_j$ on that quotient. Fix $K_j$ pointwise by a basis. Mark successive exterior multiplications over $K_j$ as bilinear maps over $k$ from degree zero to the top, with degree zero fixed. These force the top multiplier $\delta_j=\det_{K_j}r_j$ at total dimension $[K_j:k]2^{t_j}$. Repeated squaring and multiplication on separate field lines force the multiplier $\delta_j^{(q^{[K_j:k]}-1)/(q-1)}$. The exponent has polynomial bit length. Tie a $k$-line into this last field line by $1\mapsto1$. Its action is the desired norm. Every actual comparison extends to these marks.

For each other $j$ give a new free $k$-line, whose invertible scalar represents a putative $z_j$. Use bilinear multiplication between lines to force products of multipliers and use powers modulo $m$ for exponents. Marking a nonzero vector against a specified multiple fixes a final multiplier. Impose simultaneously

$$
 Az=b,\qquad c+Dz=\tau .
$$

Pack the augmented system into one ordinary TI pair. A comparison with the requested determinants extends by the genuine scalars. Conversely suppose the augmented system matches and write $z^*$ for the actual coordinates of its underlying comparison. Its assigned vector $z$ agrees with $z^*$ on $I$ and both satisfy $Az=b$. Under (1) the discrepancy $\tau-(c+Dz^*)=D(z-z^*)$ belongs to $L$. Precompose the original comparison with a source self-comparison realizing this discrepancy. The result has precisely the required three determinants. This correction is only needed on the original tensor. It need not preserve the auxiliary choices.

## 5. Repetition and application to alternating tensors

If (1) fails, retain the augmented system before packing and repeat Sections 1–4 on the enlarged list of roles. Keep the original three coordinates as output and use $L$ for the original tensor. At each round every original comparison attaining $\tau$ still extends, by induction with its true determinant data. If (1) succeeds in any round, the last correction proves soundness on the original tensor. Use any fixed number of rounds, or stop before a prescribed polynomial size or time budget is exceeded. Every operation including the applicability test is deterministic. If the test never succeeds and no impossibility is proved, the method gives no answer.

One sufficient case is $D_{\cdot,j}\in L$ for every $j$ outside $I$. No determinant relations are then needed. For example a simple module of arbitrary dimension occurring with multiplicities divisible by $q-1$ on the three original roles contributes zero. The general test permits cancellation between large components.

For a single requested character replace $c,D,L,\tau$ by their images under that character in logarithmic coordinates. In particular apply the one-coordinate test to the labels of the [alternating comparisons](Label.md) with target one in multiplicative notation. If it succeeds or decides impossibility for each of the $(q-1)^3$ tests, one ordinary TI comparison suffices for the original input pair. To conjoin successful tests use disjoint named systems with ordered roles and pack once. This is a polynomial-time recognizable sufficient condition over each fixed field. We have no proof that it always succeeds.

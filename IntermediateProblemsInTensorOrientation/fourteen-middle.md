# Problems between ordinary and special-linear tensor isomorphism

All comparisons below are over $\mathbb F_3$. Write TI for ordinary three-tensor isomorphism and STI for the restriction to determinant one on all three modes. Use deterministic polynomial-time Turing reductions. An intermediate candidate means that both weak inequalities are proved. No strict separation or novelty is asserted.

Use named linear and bilinear diagrams as in [the single-product theorem](fourteen-signs.md). They permit arbitrary tensor comparisons by using a bilinear output and duality. For ordinary queries the bounded signature reduction of [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) applies after packing lists. Put named spaces in a direct sum, mark the summand projections by a fixed index space with shift and first vector, and encode lists of linear maps similarly. Bilinear maps use distinct input and output copies tied to originals by linear arrows and one direct sum map. This keeps the number of tensors constant.

Let $D$ ask for the positive determinant on one designated vertex $X$ of such a diagram comparison. A negative request is encoded by reflecting a target frame, with zero-dimensional cases handled directly. Then
$$
\mathrm{TI}\ \leq\ D\ \equiv\ \mathrm{STI}.
$$
For the first reduction designate a fixed line. For the upper bound use the single-product theorem. Conversely a positive ordinary transporter set has sign vectors forming an affine subspace of $\mathbb F_2^3$, identifying minus with one. A nonempty affine subspace excludes zero precisely when some linear functional is constantly one on it, by extending a basis of its direction subspace. So test all seven nonempty products for positive sign using a designated direct sum with marked inclusions. An empty comparison fails every test. This explains why merely asking for one freely chosen determinant loses no power.

## 1. Special orthogonal comparison and a radical bound

Let $O_0$ be $D$ with a named nonsingular symmetric form on $X$, preserved exactly. The form takes values in a fixed scalar space. More generally $O_r$ permits radical dimension at most $r(N)$ for input length $N$. Let $L_r$ denote $D$ with $\dim X\le r(N)$. Use explicit table encodings and nondecreasing bounds. For the growth rates below one may enlarge encodings by polynomially many pinned dummy vertices.
$$
\mathrm{TI}\le O_0\le O_r\le\mathrm{STI},
\qquad
\mathrm{TI}\le L_r\le O_r .
$$
A pinned line gives the lower bounds for $r\ge1$, and the zero form on the designated small space gives the last inclusion. A **single tensor** version with maps in $\mathrm{SO}(B)\times\mathrm{GL}\times\mathrm{GL}$ is also between TI and STI. For its lower bound place the first mode $U$ inside $U\oplus U^*$ with the symmetric hyperbolic form. Every $g$ extends by $g\oplus g^{-t}$. Conversely a comparison takes the minimal first supports onto each other, and its restriction extends to an arbitrary linear isomorphism between the original equal-dimensional first modes. The upper bound follows by naming the form. We do not assume the single tensor and diagram versions are equivalent.

**What collapses.** For $r=O(\log N)$, $L_r$ reduces to TI and $O_r$ reduces to $O_0$. Indeed mark the radical $R$ by inclusion and the quotient $X/R$ by projection. Use bases of the radical followed by lifts of quotient bases, retaining their changes of frame. Force the determinant on $R$ by successive exterior products, of total dimension $2^{\dim R}$. Try the two possible radical signs by pinning the induced top line. For each, ask for the complementary quotient sign on the nonsingular symmetric quotient, including the frame correction. Both signs concern the same witness. When the quotient is zero only an ordinary comparison is needed.

At $r=\lceil(\log_2(N+2))^2\rceil$ this argument gives quasipolynomial overhead, leaving a concrete candidate above logarithmic size. At $r=\lceil N^\epsilon\rceil$ for fixed $\epsilon>0$ polynomial padding already gives the whole of STI through $L_r$. The polylogarithmic restriction is essential to this motivation. Also, on an odd-dimensional orthogonal mode of a single tensor with another unrestricted positive-dimensional mode, simultaneous negation of both maps preserves the tensor and flips the designated sign. Even dimension is the interesting single-tensor case.

**Why the orthogonal direction is interesting.** Hyperbolic extension has determinant one for either input sign. More generally an orthogonal map preserving a totally isotropic subspace has mutually inverse determinant contributions on that subspace and the opposite quotient, leaving only the nonsingular middle quotient. This follows by the perfect pairing on the two outer layers. Encoding the original sign entirely in a preserved maximal half of a split form therefore fails. This obstruction says nothing about arbitrary reductions.

## 2. Separate orientation of a comparison from reversal by a symmetry

Define two problems.

* $A$ takes a **single diagram** and asks if an automorphism reverses the designated orientation.
* $C$ takes a pair under the promise that every source automorphism has positive designated sign. It asks whether a positive comparison exists. An empty comparison is allowed. Automorphisms themselves can be numerous.

Then
$$
\mathrm{TI}\le A\le\mathrm{STI},\qquad
\mathrm{TI}\le C\le\mathrm{STI},\qquad
\mathrm{STI}\equiv A\oplus C ,
$$
where the right side permits queries of either kind. All queries to $C$ in the proof satisfy its promise. The upper bounds are direct from $D$, using a reflected target for $A$. A fixed designated line gives the TI lower bound for $C$.

For the TI lower bound for $A$, put two input bilinear tensors side by side over the algebra $E=k\times k$. Use $E$ as the designated vertex with multiplication. Take direct sums of the two first spaces, the two second spaces and the two output spaces. Mark the $E$-actions by the coordinate projections and use the componentwise bilinear tensor. An automorphism of $E$ either fixes or swaps the primitive idempotents. Only the swap is negative. A lift of the swap restricts to an isomorphism between the inputs, and any such isomorphism together with its inverse lifts the swap. This proves the lower bound even with a two-dimensional designated vertex for these instances.

To recover $D$, first test ordinary equivalence. If positive, ask $A$ on the source. A reversal makes both comparison signs attainable. Otherwise the query to $C$ is legal and answers $D$. Thus **both** problems reducing to TI would settle the full reduction. Conversely either one alone being STI-hard would suffice to identify a complete subproblem. The swap argument discards the sign of the isomorphism because it uses that map and its inverse. The promise on $C$ prevents simply asking it about arbitrary comparisons.

There is a useful refinement. For a pair of three-tensors first use $A$ on the seven direct sums to find the annihilator of the source sign subgroup. Only a basis of that annihilator needs queries to $C$. If its dimension is $j$, exactly $j$ binary values describe the location of a nonempty transporter coset. The number of values is a description length, without any oracle lower bound. The same split works internally for $O_0$ by using the two versions with an isometric designated map. The swap algebra in the lower bound preserves the ordinary dot product on its two idempotents.

## 3. A promise-free problem on pairs

Let $F$ ask whether the pair admits **both** signs. TI reduces to $F$ by adjoining a free line. In fact $F$ is equivalent to $A$ because one ordinary test and one reversal test suffice, and self-comparison tests reversal. Similarly asking if **all** comparison signs are positive, after requiring nonemptiness, is already STI-complete under Turing reductions. A positive sign exists exactly when the comparison is nonempty and it is false that all signs are negative. Reflection exchanges the two universal questions. This illustrates why the promise in $C$ matters.

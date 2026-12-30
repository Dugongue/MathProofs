# A determinant test from compressed alternating forms in characteristic two

Let $K=\mathbf F_4$. A balanced cube $B$ has three unitary mode actions in standard coordinates, and its three flattenings $A$ satisfy $A\bar A^t=I$. In the [single-cube problem](../SpecialUnitaryTensorDescent/OneCube.md) an ordinary unitary comparison to $\bar B$ is guaranteed. Its last two determinants are always one. We must test for a comparison with first determinant one. We give a sufficient condition involving **formal polynomials**, allowing large ordinary degree and an unbounded number of variables. It is a promise on the source, independent of knowing any comparison.

## 1. The test

Write $M_B(x)$ for the matrix in modes one and three obtained by contraction against $x$ in the dual of mode two. For a positive integer $t$ polynomial in the input length and prime to three, introduce $t^2$ independent vector variables. Set
$$
 f_B((x_{ij}))=\det\bigl[M_B(x_{ij})\bigr]_{1\le i,j\le t}.
$$
At $t=1$ this is the ordinary slice determinant. The block version also allows matrix spaces with no invertible individual slice. For a comparison $g$ from $B$ to $C$ we have
$$
 f_C(Lx)=(\det g_1\det g_3)^t f_B(x),
 \qquad L=\bigoplus_{i,j}g_2^{-\mathsf T} ,
 \tag{1}
$$
where $-\mathsf T$ denotes inverse transpose. Indeed each block transforms by left multiplication by $g_1$ and right multiplication by the transpose of $g_3$. For $C=\bar B$ the scalar equals one exactly when the required determinant does.

More generally the proof works for any nonzero polynomial $f_B$ of polynomial degree in polynomially many variables evaluable in deterministic polynomial time over extensions of polynomial cardinality, provided (1) holds as a formal identity with a character detecting the desired condition. The action $L$ on its variables must be realizable by polynomial-size ordinary marks. We require a specified bound $D$ on the degree and use $N$ for the explicit input length. For the slice test take $D=nt$ on cubes of side $n$.

Give a monomial $x^\alpha$ weight $\sum_i\operatorname{popcount}(\alpha_i)$, counting ones in binary expansions. Let $w$ be the largest weight of any nonzero term. Write $V$ for the variable space of dimension $m$ and set
$$
 W=\bigoplus_{b=0}^{\lfloor\log_2 D\rfloor} V^{[2^b]},
 \qquad \Psi(x)=(x^{[2^b]})_b ,
$$
with entrywise powers. The summand matrices are $L^{[2^b]}$. There is an alternating $w$-form $T$ on $W$ characterized by
$$
 T(\Psi(x_1),\ldots,\Psi(x_w))=
 \sum_{I\subseteq\{1,\ldots,w\}} f_B\left(\sum_{i\in I} x_i\right)
 \tag{2}
$$
as a polynomial identity. We prove this below. Use exterior powers of duals for alternating forms, with the wedge basis giving determinant evaluation.

**Theorem.** Suppose $f_B$ is nonzero of positive degree and for some subspace $R\subset W^*$ of dimension at most $a\log_2(N+2)$ we have
$$
 T\in \sum_{0\le j\le\min(c,w)}
      (\Lambda^{w-j}R)\wedge(\Lambda^j W^*),
 \tag{3}
$$
where $a,c$ are fixed nonnegative integers. Neither $R$ nor $w$ need be given. The determinant test reduces deterministically in polynomial time to one ordinary three-tensor comparison over $K$. In the stated slice application the target has the same structural bounds by the promised ordinary comparison.

Condition (3) permits full support in $W$ at unbounded $w$. For instance one may wedge many independent linear forms with an arbitrary perfect alternating two-form on an even-dimensional complementary space. We need no factorization of $f_B$ or description of the low-weight terms.

## 2. Top polarization

Replace each binary digit of the exponent on $x_i$ at position $b$ by the variable $z_{ib}$. This turns each monomial into a squarefree product of distinct coordinate functions on $W$, giving the original monomial under $z=\Psi(x)$. Since $\Psi$ is additive, the subset sum in (2) discards every expansion term for which at least one of the $w$ arguments was unused. A product of weight below $w$ disappears. At weight $w$ exactly the bijections survive. Each such sum is the determinant giving the corresponding wedge of $w$ coordinate functions, since the characteristic is two. Distinct monomials give distinct wedge basis elements, so $T$ is nonzero.

The coordinate functions of $\Psi$ are distinct monomials, hence independent as polynomials. This proves uniqueness in (2), including on extending scalars. Every higher polarization vanishes. Thus the weight is intrinsic under invertible linear substitutions, and $T$ transforms under $\bigoplus_b L^{[2^b]}$ with the same scalar as in (1). Condition (3) implies $w\le \dim R+c$.

## 3. A deterministic list of contractions

Set $h=\lceil a\log_2(N+2)\rceil$ and $D_0=(2m-1)D$. Use an extension $E$ of $K$ of polynomial size greater than $(h+2)(D_0+1)$. We can take the least adequate degree, find an irreducible polynomial by trial division and find a generator $\gamma$ of $E^\times$ by enumeration, all in polynomial time. This field is used only for representing constants. Define
$$
 v(t)=(t,t^3,\ldots,t^{2m-1}),\qquad y(t)=\Psi(v(t)).
$$
The entries of $y(t)$ are powers with distinct exponents at most $D_0$. Hence the list of $y(t)$ for $t\in E$ spans $W_E=W\otimes_K E$ by univariate interpolation.

For any $R$ as in (3), for some $t\in E$ the $h$ vectors
$$
 y(t), y(\gamma t),\ldots,y(\gamma^{h-1}t)
 \tag{4}
$$
span modulo the common kernel $U=R_E^\perp\subset W_E$. Indeed for a basis of $R_E$ the evaluations on $y(t)$ are independent univariate polynomials. Change that basis to give distinct leading degrees $d_i$. On the first $\dim R$ vectors in (4) the leading coefficient of the evaluation determinant is the product of the leading coefficients times a Vandermonde determinant in the distinct $\gamma^{d_i}$. This is nonzero. The degree bound $h D_0$ proves the claim, also with the empty list for $R=0$.

For every $0\le i\le h+c$ make a list $\mathcal L_i$ of $i$-tuples. Use any subset of (4) for a common $t$, with up to $c$ further vectors chosen from the entire spanning list. Use fixed orders since permutations do not affect alternating evaluations in characteristic two. Include the empty tuple for $i=0$. All lists have polynomial size because $2^h$ is polynomial.

For the true $w$ and every $i\le w$, contracting the first $i$ arguments of $T$ at $\mathcal L_i$ spans the space of **all** such contractions. To prove this choose $t$ as above. Expand each vector as a combination of the $h$ vectors plus a member of $U$. Terms using more than $c$ members of $U$ vanish by (3), since every wedge summand then has to pair a functional in $R_E$ with one of those members. Expand the remaining at most $c$ members in the full spanning list. Repeated vectors vanish and the other terms are listed. The same proof applies to any suffix.

Find $w$ by descending from $h+c$ until (2) gives a nonzero value at a listed tuple of the tested length. At greater lengths it vanishes and at the true length some listed value is nonzero by the spanning assertion. Every evaluation costs at most $2^{h+c}$ evaluations of $f_B$. This argument uses the promise, and does not certify the upper bound on arbitrary inputs.

## 4. Encoding the form without listing its entries

For each $i$ let $Q_i$ be the space of contractions in the remaining $w-i$ slots, over $E$. Thus $Q_0$ has distinguished vector $T$ and $Q_w=E$. For consecutive spaces retain the bilinear evaluation
$$
 Q_i\times W_E\longrightarrow Q_{i+1}.
$$
To compute bases use the matrix with rows indexed by $\mathcal L_i$, columns by $\mathcal L_{w-i}$, and entry the evaluation of $T$ at their concatenation. Independent rows give a basis by the two spanning assertions. To compute the consecutive maps, append each vector of a basis chosen from the full spanning list to a basis row tuple and evaluate on the next suffix list. Solve for its row coordinates in the next basis. Use the standard basis $1$ for $Q_w$ and the designated basis $T$ for $Q_0$. These are polynomial-size operations. This use of contraction spaces is the path case of the tree construction in *Programming a tree from one site*, with the bases obtained here from evaluations.

Record the consecutive maps as ordinary tensors, pin both end vectors, and require the map on $W_E$ to be $\bigoplus_b L^{[2^b]}$ extended to $E$. This is an ordinary construction over $K$. Use the fixed $K$-basis of $E$ and mark multiplication by a generator on each auxiliary space to force $E$-linearity. Use repeated copies of each underlying role for extension of scalars and fix their coordinate inclusions. In the twists only $L$ and its entrywise square are needed for $K$-matrices. The latter is the induced matrix on the span of basis squares in the symmetric square, forced by its quotient tensor. No unknown base comparison is allowed to change the extension field.

The marks extend an ordinary comparison precisely when it preserves $T$ between endpoints. Indeed iterating the maps on the first distinguished vector reads the form on all arguments. Conversely equality of the forms under the prescribed change of variables identifies their contraction spaces by transporting the remaining arguments. Hence the scalar in (1) is exactly one by nonvanishing. Keep the original unitary comparison using the same square construction for the Hermitian forms and pack this bounded-order system by [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) with trivial characters. This concludes the proof.

## 5. A weaker rank hypothesis with advice

Here is a separate nonuniform result for the slice construction. Suppose $f_B$ is nonzero of positive degree and the sum of the dimensions of $Q_i$ is at most a fixed polynomial $p(N)$, without (3). Then polynomial advice depending only on input length suffices for a polynomial-time many-one reduction. The advice consists only of evaluation points.

Indeed $2^w\le\sum_i\dim Q_i$. Choose $w$ vectors on which $T$ is nonzero. The $i$-subsets of that frame give independent contractions by testing against the complementary subsets. Hence $w\le \log_2 p(N)$.

Fix the format and proposed $w$. Use a polynomial-size extension $E$ with $|E|>2(w+1)(D+1)$. For each $i$ from one through $w$ form a list of tuples of $i$ vectors $\Psi(x)$ with independent uniform $x$ in $E^m$. Until the contractions span $Q_i$, a linear functional on $Q_i$ vanishing on those already obtained can be chosen nonzero. Applied to the next contraction it gives a nonzero polynomial in the tuple variables, by the formal spanning property of $\Psi$. Its degree is at most $iD$. Its vanishing probability is at most $iD/|E|<1/2$ by the polynomial zero bound, obtained by induction on the variables using the leading coefficient in the last variable and the univariate root bound.

Use $p(N)$ batches of $L$ tuples for each list. The probability of a batch making no progress before spanning is at most $2^{-L}$. There are at most $2^{N+1}$ endpoints described by at most $N$ bits, up to a polynomial factor for formats, block sizes and proposed weights. Thus $L$ polynomial in $N$ makes the union bound over all endpoints, lists and batches less than one. Fix lists simultaneously good for the true weights of all promised inputs. The list for $i=0$ is the empty tuple. The choice uses only polynomial advice since there are polynomially many formats for the slice construction.

Now find the top weight by descending as before and use the lists for that weight in Section 4. This proves the advice assertion. The argument gives no uniform method for choosing the lists under the rank hypothesis alone.

## 6. A family inside the balanced promise

Let $r=2l+1\ge5$ be odd. Take a binary $r$-cube $A$ with mode-two slices the identity and $2l$ elementary matrices. For their positions use the edges of a simple bipartite cycle on the first $l$ rows and last $l$ columns. Each edge gives a separate slice. The supports are disjoint, of odd sizes. In modes one and three the identity gives the identity Gram matrix and the cycle contributes zero since each used row and each used column occurs twice. Thus $A$ is balanced and its pencil is triangular with constant diagonal $x_0$.

Use the grouped product $A\otimes C_3$, where $C_3$ is the three by three matrix multiplication tensor in the cyclic convention of [A common degeneration and a determinant test on balanced cubes](Networks.md). Its Section 4 proves that all three automorphism determinants are trivial and gives both answers on the single-cube promise by varying a unitary first-mode change of basis of the binary product. We check that the present test also applies, with $t=1$.

In the grouped basis the pencil is block triangular with identical diagonal blocks given by a contraction of $C_3$ on its second mode with a variable $3$ by $3$ matrix $Z$. Each is permutation-equivalent to three copies of $Z$ by keeping the common first and third index together. Thus the slice polynomial before the unitary change is
$$
 (\det Z)^{3r}.
$$
Its degree is $9r$, but it uses nine coordinates, so all twisted coordinates needed for it span a space of dimension $O(\log r)$. Condition (3) holds with $c=0$ and survives arbitrary basis changes. The weight is $3\operatorname{popcount}(3r)$ because for each bit of $3r$ the determinant contributes three distinct entries raised to that bit power. Distinct choices of permutation at the bits give distinct monomials. For $3r=2^{2u}-1$ this weight is unbounded, so a fixed-order listing of the polarized coefficients would not suffice as a general method.

## 7. Limitations

If the slices have a common rectangular zero block leaving $b$ independent rows supported in only $a<b$ columns in suitable bases, the block determinant vanishes for **every** $t$, by restricting to those $tb$ rows and $ta$ columns. For instance, in the [balanced embedding](../SpecialUnitaryTensorDescent/Balanced.md) with the third mode as the slice label, the nine copy spaces of the first doubled space in the second mode pair only with that doubled space in the first mode. This gives precisely the transposed defect for a nonzero first input dimension. The cyclic version works for the second label as well. Neither conjugation-compatible sheets nor fixed basis changes remove such a defect.

Thus the Gram identities do not imply the hypotheses of the test. On subfamilies the construction reads a character from a nonlinear polynomial by its top additive layer. A general method is still needed when all such polynomials vanish or their alternating forms are too large.

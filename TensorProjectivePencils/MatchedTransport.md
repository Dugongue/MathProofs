# Deterministic transporter recovery for a hidden diagonal with slice errors

Fix a finite field $k=\mathbf F_q$. Let $T\in X\otimes Y\otimes Z$ have maximum dimension $n$, with
$$
 T=\sum_{i=1}^h x_i\otimes y_i\otimes z_i+A+B+C,\qquad n-h\le a,
$$
where the three families are independent. Assume
$$
 A\in X_E\otimes Y\otimes Z,\qquad B\in X\otimes Y_E\otimes Z,\qquad C\in X\otimes Y\otimes Z_E,
 \qquad \max(\dim X_E,\dim Y_E,\dim Z_E)\le a.
$$
In particular this allows arbitrary perturbations of slice rank at most $a$.

**Theorem.** Given only $T,a$ and a target tensor of the same format, there is a deterministic Turing reduction to ordinary three-tensor isomorphism decision finding an ordinary transporter or proving none exists. The work, query count and query lengths are bounded by
$$
                      q^{O_q((a+1)^2)}(n+1)^{O_q(1)} .
$$
The promise is required only on the source. This result concerns search for one transporter. The argument does not give generators of the automorphism group or prescribe determinants.

The usual search with vector marks requires a short target list for a fixed source vector. Here we allow the source vector to vary with the transporter. We construct two short lists such that every transporter matches some nonzero pair in them. Ordinary marked queries can then choose a feasible pair and extend the comparison. All subsequent lists are constructed in matched quotients.

## A deterministic list modulo the first error support

Write $U=X/P$ for any quotient and $E=(X_E+P)/P$. Consider the projections of the $x_i$ to $U/E$, keeping all distinct nonzero lines they span. There is a deterministic list $\mathcal L\subseteq U$ of size and construction time $q^{O_q(a)}(n+1)^{O_q(1)}$ whose projection to $U/E$ meets all but at most $32q^2a^2$ of these lines in nonzero vectors. We need neither the presentation nor $E$.

**Proof.** Let $N=\dim U$, assuming $N\ge1$. Identify a vector $u$ in visible coordinates with a polynomial $u(Z)=\sum_{j<N}u_j Z^j$. Use a finite extension $K/k$ of cardinality $M$ to be chosen. For each $\beta\in K$ restrict the contraction labels to
$$
  s_\beta(\alpha)=
        \big(\operatorname{Tr}_{K/k}(\alpha\beta^j)\big)_{j<N},
   \qquad \alpha\in K .
$$
Write $r_\beta(\alpha)$ for the resulting contraction rank. Its normalized Fourier transform on the additive group of $K$ has frequencies $v\in K$ with character $\alpha\mapsto\chi(\operatorname{Tr}_{K/k}(\alpha v))$ for a fixed nontrivial additive character $\chi$ of $k$. Compute these tables directly. With
$$
    \tau=\frac{1}{4q^{a+1}},\qquad H=\lceil4n^2/\tau^2\rceil
$$
keep frequencies whose estimated magnitudes are at least $\tau$ using precision $\tau/2$. There are at most $H$ at each $\beta$ by Parseval.

Call $\beta$ good if $u\mapsto u(\beta)$ is injective on the union of $E$ and the spaces $E+k(x_i+P)$. This union has size at most $B=(n+1)q^{a+1}$. At most $NB^2$ choices are bad by the univariate root bound on differences. Assume $M>4NB^2$.

Fix a good choice. On the subspace of $\alpha$ where $s_\beta(\alpha)$ annihilates $E$, the rank differs by at most $2a$ from the number of nonzero diagonal evaluations. Indeed the first error vanishes and each other error contributes rank at most $a$. The annihilator in the frequency space of this subspace of $\alpha$ is exactly $E(\beta)=\{u(\beta):u\in E\}$ by trace duality. Choose one nonzero representative per hidden line in $U/E$ and one lift $u$ to $U$ for each. At its frequency $u(\beta)$ modulo $E(\beta)$ the Fourier coefficient of the diagonal count is $-c/q$, where $c$ is the multiplicity of the line among the projected axes. Indeed each corresponding term is one minus the indicator of the kernel of that evaluation. Goodness ensures that the projected frequencies on different lines are nonzero and nonproportional.

By Parseval applied to the pointwise error, at most $16q^2a^2$ of the chosen lines fail to have restricted rank coefficient of magnitude at least $1/(2q)$. Such a coefficient is a sum of at most $q^a$ coefficients of the original table on the coset $u(\beta)+E(\beta)$, by orthogonality. At least one member of this coset therefore survives the threshold on every successful line.

Count a line as failed at a good choice if the coset misses the list. At most $32q^2a^2$ lines fail on more than half the good choices. For every other line, some one lift $u+e$ with $e\in E$ agrees with a listed value on at least a fraction
$$
                    \rho=1/(4q^a)
$$
of all $\beta$, by pigeonholing the at most $q^a$ lifts.

### Recovering the polynomials

Choose $K$ of smallest size with
$$
       M>\max(4NB^2,\, 32 N H/\rho^2).
$$
Use exhaustive irreducible polynomial search and trial division. Interpolate a nonzero polynomial $Q(Z,W)$ of degrees at most $\lfloor \rho M/3\rfloor$ in $Z$ and $\lceil 4H/\rho\rceil$ in $W$ vanishing on every pair consisting of $\beta$ and a listed value there. There are more coefficients than the at most $MH$ linear conditions. Every degree less than $N$ candidate $u$ with the required agreement satisfies $Q(Z,u(Z))=0$, by the univariate degree bound.

To enumerate candidates divide out the largest common power of $Z$ first. For each root $c\in k$ of $Q(0,W)$ set the first coefficient to $c$ and recurse on $Q(Z,c+ZW)$ after dividing out the largest power of $Z$. Stop at depth $N$ and check actual agreement. Each branch of root multiplicity $l$ has next specialized polynomial of degree at most $l$. Indeed the coefficient of $W^l$ has order exactly $l$ in $Z$ before division and all larger powers have strictly greater order. Consequently the number of nodes at every positive depth is at most the original degree in $W$. The degrees in $Z$ grow by at most that degree per step. This procedure finds all the required coefficient vectors within the stated time and list size. Include all their scalar multiples and the zero vector. $\square$

### Lists for quotients with few distinct lines

Write $L_0=32q^2 a^2$ and $s=q^a+2L_0$. We give a second construction. When at most $s$ distinct nonzero projected lines occur in $U/E$, it guarantees the following.

* If the greatest multiplicity exceeds $4qa$, it covers every line of greatest multiplicity.
* Otherwise it covers all but at most $L_0$ lines.

A line is covered if some vector in the list projects to a nonzero vector in that line. In all cases, including when the hypothesis on $s$ fails, the second list has size $q^{O_q(a+1)}(1+\log(n+1))$ and costs $q^{O_q(a+1)}(n+1)^{O_q(1)}$ time. The smaller size will allow several successive choices from such lists.

Use the same procedure, repeating for every power of two $M_0$ from one through the first power at least $n+2a+1$. Replace the rank by
$$
                   \min(r_\beta(\alpha), M_0).
$$
Let $b_0$ be the number of axes with nonzero projection to $U/E$, counted with multiplicity. One of the choices satisfies
$$
         b_0+2a+1\le M_0\le 2(b_0+2a+1).
$$
For this choice the truncation changes nothing on the subspace annihilating $E$. If the maximum multiplicity is $c>4qa$, the coefficient for each line with that multiplicity has magnitude at least $c/q-2a\ge c/(2q)$ there for every good $\beta$. We have $b_0\le sc$. If all multiplicities are at most $4qa$, then $b_0\le4qas$ and the earlier argument applies with restricted coefficient threshold $1/(2q)$.

In both cases use threshold $\tau'=M_0/(16 q^{a+1}(4qa+1)(s+2a+1))$ in place of $\tau$, and precision $\tau'/2$. The guaranteed ambient coefficients above have magnitude at least $2\tau'$ by the displayed bounds. Now $H=\lceil4M_0^2/(\tau')^2\rceil=q^{O_q(a+1)}$. The degree in $W$ of the interpolation polynomial is at most $\lceil4H/\rho\rceil$, independent of $n$. This proves the smaller list bound after taking all scalar multiples and the union over the possible truncations.

## Matching a pair in a quotient

Assume given two tensors with matched first-mode quotients $U,U'$ and at least one transporter respecting the match. The desired lists are effective even without being given a transporter. Use
$$
                       m_0=2a+ (a+1) + 2L_0 .
$$
If $0<\dim U\le m_0$, take all nonzero vectors on both sides. If $\dim U>m_0$, first compute the original lists and take their pairwise differences, omitting zero. In addition use the following branching procedure in each quotient independently.

Start with $D_0=0$. At step $j$, for each current subspace $D_j\le U$ take the second list in $U/D_j$, interpreting this as a further quotient of $X$. For every nonzero member choose a lift in $U$ and extend $D_j$ by its span to obtain a child $D_{j+1}$. After $a+1$ steps add all nonzero vectors from every resulting subspace to the output list. Use the analogous construction on the target. No correspondence is imposed on intermediate subspaces in the two trees.

The number of nodes and the output list sizes are bounded by $q^{O_q((a+1)^2)}(n+1)^{O_q(1)}$. Indeed the branching factor is $q^{O_q(a+1)}(1+\log(n+1))$. The logarithmic term raised to $a+1$ is at most $(n+1)\exp(O((a+1)\log(a+2)))$ by maximizing $(1+x)^{a+1}e^{-x}$ on $x\ge0$.

**Claim.** Every such transporter matches a nonzero pair in the two output lists.

Fix a transporter, use it to identify the target quotient with $U$, and use the transported presentation at the target. There is now a common $E\le U$ of dimension at most $a$. If more than $s$ distinct nonzero lines occur in $U/E$, the original lists cover more than $q^a$ of them in common. Normalize the two representatives of each such line to agree modulo $E$. Their differences lie in $E$. Two distinct lines have the same difference, so subtracting the two source representatives gives exactly the same nonzero vector as subtracting the corresponding target representatives. This vector occurs in the pairwise differences on each side.

Otherwise at most $s$ distinct nonzero lines occur. This property persists under every further quotient. We exhibit a pair of paths with
$$
                        D_j+E=D'_j+E ,
$$
starting at zero. At any step $j\le a$, the axes in the common quotient $U/(D_j+E)$ span a space of dimension at least $\dim U-j-2a>2L_0$. Indeed the original $x_i$ had codimension at most $a$ in $X$. Thus there are more than $2L_0$ nonzero lines in this common quotient. Both second lists cover a common line, by choosing a maximum-multiplicity line when its multiplicity is large and using the bound on missed lines otherwise. Each corresponding child extends the same projected subspace by one dimension and keeps trivial intersection with $E$. This proves the induction.

At depth $a+1$ the two spaces have dimension $a+1$ inside the common sum of dimension at most $2a+1$. Their intersection is nonzero. Both output lists contain every nonzero vector of this intersection. The paths used in the argument may depend on the transporter. This proves the claim.

## Completing the search

Use [ordinary queries with vector and quotient marks](../TensorSliceImages/LowRankSlices.md) on the original tensors. First test ordinary isomorphism. On success start with the map on the zero subspace of $X$. Once a map on $P\le X$ has been prescribed and still admits an extension, compare the matched quotients by $P$ and its image using the claim. When the quotient is nonzero, try all pairs in the two output lists until some pair admits an extension with its prescribed image. Such a pair exists. Choose a lift of the selected source vector and refine its target image down a complete descending flag in the already matched target subspace. This takes at most $q$ trials per step since the map on the previous subspace is known. The resulting match adds one dimension to $P$.

Continue until all of $X$ is determined. Then repeat separately for $Y$ and $Z$, keeping all previous marks and always using the original tensor in the remaining positions for the contraction rank. The claim concerns every remaining transporter, so earlier marks do not affect its validity. All three maps are now determined. The search follows one path of polynomial length with list costs as stated, proving the theorem. $\square$

The stabilizer question requires additional control. The matched pair furnished for one automorphism can differ from that furnished for another. Trying all images of a single vector on the output list need not include every attainable image of that vector, so this proof does not give a stabilizer chain.

## A hypothesis using contraction ranks alone

The deterministic transporter argument uses one feature of the decomposition in the first position. There is a subspace $X_E\le X$ of dimension at most $a$ and a list $x_1,\ldots,x_h$ spanning codimension at most $a$ in $X$ such that for every $\lambda\in X_E^\perp$ one has
$$
 \left|\operatorname{rank}T_\lambda-
             |\{i: \lambda(x_i)\ne0\}|\right|\le 2a.
$$
The list may have repetitions. Under this hypothesis the same method recovers the first matrix of a transporter at cost $q^{O_q((a+1)^2)}(n+h+1)^{O_q(1)}$, given an upper bound on $h$ in place of $h$ in the cost. Indeed in every quotient by $P$ one restricts $\lambda$ to $P^\perp$. The displayed inequality continues to hold on the annihilator of $(X_E+P)/P$ and the images of the $x_i$ still span codimension at most $a$. The two list constructions and the two ways of matching a pair therefore hold with $n+h$ in place of $n$ in their numerical bounds. If the hypothesis holds in all three positions one obtains the full transporter directly, even with unrelated lists and error subspaces.

Even with the hypothesis only on the first position, use [the fixed-matrix completion algorithm](../TensorQuotientSearch/HiddenBlock.md) to recover the last two matrices. The first map is already known to admit a completion. The remaining slices are two isomorphic lists of linear maps between the other two positions. An invertible intertwiner is found by conjugating the two list idempotents in the endomorphism algebra of the direct sum and lifting modulo the radical, as proved there.

For example allow the $x_i$ to be arbitrary spanning codimension at most $a$ and assume only that each of the other two lists has rank at least $h-a$. There is no bound required on the latter two ambient dimensions relative to $h$. Allow the same three error supports of dimension at most $a$ each. At $\lambda\in X_E^\perp$ the leading matrix has rank between $w-2a$ and $w$ for $w=|\{i: \lambda(x_i)\ne0\}|$. Indeed it factors through the $w$ selected positions with kernel and cokernel losses at the middle space at most $a$ each. The two remaining errors change rank by at most $2a$. Thus the displayed hypothesis holds with parameter $2a$ and gives the same asymptotic complexity. This statement concerns a transporter, with no claim about generating the full stabilizer.

## Randomized determinant witnesses from one rank function

Under the same rank-only hypothesis in just the first position, the [lower-tail algorithm](../TensorRankStatistics/RankTail.md) recovers every attainable determinant triple with a witness in randomized time $q^{O_q(a)}(n+h+1)^{O_q(1)}$ with probability at least $2/3$. Any reported witness is verified. This is again a reduction to ordinary decision.

Indeed the proof of its signal lemma in an arbitrary quotient uses only the codimension of the span, the bound on the hidden subspace and the displayed inequality. Repetitions cause no change in the covariance argument. Use $n+h+1$ for the denominator in the signal threshold and try thresholds through $n+h$ to cover the hidden mean. The same argument gives one first-mode map and generators of the projected source stabilizer, with the identical error analysis. For each projected generator and the attained first-mode comparison apply fixed-matrix completion. As in [the special linear block algorithm](../TensorQuotientSearch/HiddenBlock.md), include generators for the determinant image of the kernel fixing the first matrix. These triples generate the full determinant subgroup. Translate by the completed comparison and retain the corresponding witnesses. For covariant tensors one can equivalently use the form on the three dual spaces, converting by inverse transpose.

This conclusion applies to the example above with arbitrary first vectors and nearly independent second and third families. It requires no supplied presentation or code.

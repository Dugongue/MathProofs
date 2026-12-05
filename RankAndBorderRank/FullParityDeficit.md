# Maximal parity deficit at near-Boolean length

Let $P_n^{\otimes k}$ denote the external permanent power with every row factor separate. Work over an algebraically closed field $K$, let $n\ge2$, and put $D=k(n-1)\ge2$. Index the non-anchor labels by $h=1,\ldots,D$, one for each non-anchor label in each copy. The permanent weight is $\beta=(1,\ldots,1)$.

**Theorem.** There is an inclusion-minimal punctual standard-graded Gorenstein apolar scheme of length $2^D+2D-2$ for $P_n^{\otimes k}$ such that every evaluating functional in every normalized affine anchor chart retaining the non-anchor covectors has all degree-$D$ label weights in its support. In particular, the degree-$D$ relation space becomes parity-homogeneous only after quotienting by a subspace of dimension at least $D-1$ in $(\mathbb Z/2)^D$. This deficit is the largest possible in degree $D$.

**Proof.** Choose $c_1,\ldots,c_D\in K$ such that

$$
\sum_h(\alpha_h-1)c_h\ne 0
\quad\text{for every } \alpha\in\mathbb N^D,\ |\alpha|=D,\ \alpha\ne\beta .
$$

Each forbidden equation is a proper hyperplane. In characteristic $p>0$, the only way all its coefficients can vanish modulo $p$ is if all $\alpha_h$ are congruent to one. Each is then at least one and their sum is $D$, giving $\alpha=\beta$. The equations are also nonzero in characteristic zero. Avoid their finite union.

Use the graded algebra $K[s,v]/(v^2,s^{D+1},s^D v)$ with both variables of degree one. Define a functional supported in degree $D$ by

$$
\theta(s^D)=-\sum_h c_h,\qquad \theta(s^{D-1}v)=1 .
$$

After quotienting by its associative pairing radical, the resulting algebra $G$ is graded Gorenstein with length $2D$ and one-dimensional degree-$D$ part. Indeed, the intermediate degree pairings have two-square matrix $\left(\begin{smallmatrix}-\sum c_h&1\\1&0\end{smallmatrix}\right)$, and the two end pairings have rank one. Write $u_h=s+c_hv$ in this algebra. Then

$$
\theta\!\left(\prod_h u_h^{\alpha_h}\right)=\sum_h(\alpha_h-1)c_h
\qquad(|\alpha|=D).
$$

Take the fiber product of $G$ and the Boolean algebra on $D$ square-zero variables $z_h$ over the common residue field. Identify their socle generators, each normalized to have functional value one. Call the common generator $y$ and the resulting algebra $A$. Its length is $2^D+2D-2$, and its socle is $Ky$. Positive-degree elements from the two factors multiply to zero.

In the row charts use $z_h$ for label $h$ in every row of its copy except the last row, where it is $z_h+u_h$. These coordinates generate $A$, since the nonreserved rows give all $z_h$, and the differences give the $u_h$, which span $s,v$. Take the coefficient of $y$ as the evaluating functional. A row word of degree $D$ can get at most $k$ factors from the $u_h$ branch. For $n\ge3$, $k<D$, so this branch contributes zero. For $n=2$, the only degree-$D$ row word that can use just that branch uses the reserved row of every copy. Its weight is $\beta$ and its hidden contribution is zero by construction. Thus the actual row-word coefficients are exactly the Boolean ones, giving $P_n^{\otimes k}$.

For any weight $\alpha\ne\beta$ of degree $D$, make a monomial using only reserved-row coordinates and having that weight. Its Boolean part has zero evaluation, and its other part is a nonzero multiple of $y$. At $\beta$ a visible permutation word evaluates to $y$. Every evaluating functional must give $y$ value one, so every weight is supported. Changing a unit chart at the anchor divides each normalized coordinate by a unit congruent to one modulo the maximal ideal. Since degree $D+1$ vanishes, the degree-$D$ products are unchanged. Finally, any proper quotient of the local Gorenstein algebra kills its socle, so no proper subscheme remains apolar.

The degree-$D$ parities form exactly the affine hyperplane of parity vectors whose coordinate sum is $D\bmod2$. Any such vector lifts to a nonnegative weight of degree $D$ by adding an even number to one coordinate. Since the top degree of $A$ is one-dimensional and every weight maps there nontrivially, a quotient parity grading must identify all these vectors. Their differences span the even hyperplane, of dimension $D-1$. Conversely the even hyperplane always identifies the parity of every degree-$D$ monomial, so this deficit is maximal. $\square$

## The cost of scalar label filters

A label-only auxiliary filter chooses commuting elements $b_h$ in a finite algebra $B$ and a linear functional $\eta:B\to K$. It multiplies every degree-$D$ coefficient of weight $\alpha$ by $\eta(\prod_h b_h^{\alpha_h})$. On the example above such a filter produces the permanent weight component only if it is one at $\beta$ and zero at every other degree-$D$ weight, since each occurs with a nonzero coefficient.

For subsets $S,U\subseteq [D]$ of size $\lfloor D/2\rfloor$, use the pairing between $\prod_{h\in S}b_h$ and $\prod_{h\notin U}b_h$. Its matrix under $\eta$ is the identity. It follows that

$$
\dim_K B\ \ge\ \binom D{\lfloor D/2\rfloor}.
$$

The exact minimum is $2^{D-1}$ in characteristics zero and two. For the upper bound use the group algebra of $(\mathbb Z/2)^{D-1}$, tagging all but one label and reading the coefficient of the all-ones tag. Total degree $D$ forces the last parity too, and an all-odd weight of that degree is $\beta$.

For the lower bound, the values of $\eta$ on products of $D$ tags are precisely the symmetric permutation word tensor $P_D$. Take the linear flag flattening whose rank on $P_D$ divided by its pure-power rank cap is $2^{D-1}$ in characteristics zero and two. Over $B$, evaluate this matrix on the pure-power list $\sum_h b_he_h$. Perturb that list by $t$ times a generic constant vector, so that in each residue field it reaches maximal pure-power rank over $K(t)$. All larger minors vanish identically on pure powers. A unit maximal minor in every local factor then gives a factorization through free rank equal to the pure-power cap. Applying $\eta$ bounds the scalar matrix rank by that cap times $\dim_K B$. Specialization preserves the bound, proving the claim. This argument also covers local factors on which every original tag vanishes. [Liu, Theorem 2 and Lemma 3](https://hexagonmath.org/pdf/2611.01115v1) · [Han, Theorem A and Proposition 4.3](https://arxiv.org/html/2609.09141v1)

The theorem concerns filters acting only through the label weight of a fixed evaluating functional. For the constructed algebra one can instead use the $z_h$ coordinates in all rows and the Boolean subalgebra. This gives the canonical invariant scheme of length $2^D$.

# A torus reduction from a small weight face

Work over an algebraically closed field with the external power $P_n^{\otimes k}$, keeping the $nk$ row slots separate. Let $R$ be the polynomial ring in the non-anchor affine coordinates $x_{bij}$, where $b$ runs over the copies, $i$ runs over the rows, and $2\le j\le n$. Give each such generator weight $e_{bj}\in\mathbb Z^{k(n-1)}$. The anchor coordinate in each row is one. Write $D=k(n-1)$ and $w_0=\sum_{b,j}e_{bj}$.

Let an apolar scheme of length $r$ in this chart have a homogeneous coordinate ideal $I$, with a tensor evaluation functional concentrated in degree $D$ on $R/I$. Compose it with $R_D\to (R/I)_D$ to obtain $\Lambda\in R_D^*$. The set $W$ of weights of its nonzero coefficients includes $w_0$, as every permutation tuple has weight $w_0$ and coefficient one. Let $F$ be the smallest face of $\operatorname{conv}(W)$ containing $w_0$, and let $s$ be its affine dimension.

**Theorem.** There is a fully torus-invariant apolar scheme for the same tensor of length at most

$$
\binom{D+s}{s}\,r.
$$

More precisely the multiplier may be replaced by the number of weights in $W\cap F$. Hence this is a subexponential replacement at fixed $n$ whenever $s=o(k)$.

**Proof.** For any functional $\Theta$ on $R_D$, use its extension by zero in other degrees. Its apolar ideal in $R$ consists of all $f$ with $\Theta(fg)=0$ for every $g\in R$. In degree $d$ its quotient has dimension equal to the rank of the pairing

$$
R_d\times R_{D-d}\longrightarrow K,\qquad (f,g)\longmapsto\Theta(fg).
$$

Adding these ranks gives the length of its finite punctual inverse-system algebra. In particular the length for $\Lambda$ is at most $r$, since its apolar ideal contains $I$.

Choose an integral linear functional $\ell$ on weights that is minimized on $F$. Multiply every coefficient of $\Lambda$ at weight $w$ by $t^{\ell(w)-\ell(w_0)}$. At nonzero $t$ this is diagonal coordinate scaling and a common scalar, which preserve every pairing rank. At $t=0$ precisely the coefficients at weights in $F$ remain. Therefore the resulting functional $\Lambda_F$ has apolar length at most $r$ by matrix rank semicontinuity. It still evaluates the desired tensor: its coefficients at permutation tuples remain one and all the other visible word coefficients remain zero.

Choose an integral linear functional $u$ taking distinct values on $W\cap F$. Take $a\in K^\times$ such that the numbers $a^{u(w)}$ for those weights are pairwise distinct. Such an $a$ exists since there are only finitely many forbidden roots of unity, including in positive characteristic. Applying the corresponding diagonal coordinate scaling to $\Lambda_F$ at parameters $1,a,\ldots,a^{|W\cap F|-1}$ gives a Vandermonde system. Its inverse expresses the projection $\Lambda_{w_0}$ onto the single permanent weight as a linear combination of at most $|W\cap F|$ scaled functionals. Each of their apolar lengths is at most $r$. The ranks of every pairing are subadditive, so the length of the apolar algebra of $\Lambda_{w_0}$ is at most $|W\cap F|r$. This last algebra has a torus-invariant defining ideal because its functional is a torus eigenvector. It represents the desired tensor by the same argument on visible coefficients.

Select $s$ coordinates on weight space whose projection is injective on the affine span of $F$. This is possible by selecting independent rows of any matrix for its direction space. Every projected weight has nonnegative integer entries with total at most $D$. There are at most $\binom{D+s}{s}$ possibilities, by adding a slack coordinate. This proves the claimed estimate. $\square$

The key hypothesis concerns weights of the full degree-$D$ functional, including repeated-row products that do not occur in the tensor. The visible coefficients determine the permanent weight and force the other visible coefficients to vanish. They do not generally bound the affine dimension of its face. The argument gives the length reduction whenever that additional geometric condition holds.

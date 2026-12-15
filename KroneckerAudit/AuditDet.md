# A positive reduction for Kronecker coefficients using the intersection of two diagrams

Let $\lambda,\mu,\nu$ be partitions of $n>0$, with missing parts zero. Write $\bar\pi$ for a partition with its first row deleted. Define

$$
 \alpha=\bar\lambda,\qquad k=|\alpha|,\qquad
 \omega=\mu\cap\nu,\qquad R=\lambda_1-|\bar\omega|.
$$

Intersection takes the smaller part in each row. We give a positive rule for $g_{\lambda,\mu,\nu}$ under **one separation condition** and a bound using the width of $\alpha$ or the size of a row difference. Only one of $\mu,\nu$ needs to be separated.

**Theorem.** If $R>\omega_1$ the answer is zero. Otherwise suppose $R\ge\mu_2$ and write

$$
 b=\min(\lambda_2,\mu_1-R)-(R-\omega_2).
$$

The rule below is positive if either

* $b\le 1$, or
* $b=2$ and $\mu_2>\mu_3$.

Each object uses ordinary Littlewood–Richardson tableaux and at most one smaller Kronecker object, of size at most $\min(k,|\bar\mu|)$. At $b=2$ the rule for deleting some of the positive objects involves only a test on the shape data and a tableau. In particular there is no bound on the number of rows of $\nu$ longer than $R$.

The result is a reduction. It gives polynomially verifiable counts in several classes described below, leaving the unrestricted $\#\mathrm P$ question open. The inputs can be permuted, or any two transposed, before applying the theorem. Use one deterministic choice if several work.

For example take $(\lambda,\mu,\nu)=((11,3,3),(11,3,3),(7,7,3))$. Then $R=5$, $\omega_2=3$, $b=1$ and the answer is two. The width bound applies although $\mu_1-R=6$ and $\nu_2=7$. If the three tails are ordered by decreasing size, those sizes are $10,6,6$. The gap between the first two rows of the partition with the largest tail is zero, two below the difference $6+6-10$.

## 1. From the first row to a single minor

Use ordinary multiplication for induction products of symmetric group characters in Frobenius notation, and $*$ for their internal product. Write $s_\theta$ for a straight or skew Schur function and $\langle\, ,\,\rangle$ for the Hall inner product. Set an invalid skew function to zero. The elementary and complete functions of degree $i$ are $e_i,h_i$, with $h_0=e_0=1$ and negative indices zero. We use the standard Jacobi–Trudi, Littlewood–Richardson and restriction formulas, as in Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter I.

Expansion in the first row of Jacobi–Trudi for $\lambda$ gives

$$
 s_\lambda=\sum_{i=0}^k (-1)^i h_{\lambda_1+i}\,e_i^\perp s_\alpha .
$$

Indeed the minor at column $i+1$ gives the skew function with a column of height $i$ removed from $\alpha$. The superscript $\perp$ denotes adjoint multiplication. Restrict the characters of $\mu,\nu$ to the two sizes $\lambda_1+i,k-i$. Taking the trivial component on the first factor pairs equal irreducibles there, by self-duality. Hence

$$
 g_{\lambda,\mu,\nu}=
 \sum_{i=0}^k (-1)^i
 \left\langle s_\alpha,\, e_i
 \sum_{\substack{\tau\subseteq\omega\\|\tau|=\lambda_1+i}}
 s_{\mu/\tau}*s_{\nu/\tau}\right\rangle . \tag{1}
$$

This gives zero for $\lambda_1>|\omega|$, proving the first assertion.

From now on $R\le\omega_1$ and $R\ge\mu_2$. Choose $\rho\subseteq\bar\omega$. Put

$$
 r=\lambda_1-|\rho|,\qquad D=\bar\mu/\rho,\qquad
 q=|D|,\qquad p=\mu_1-r=k-q .
$$

We have $r\ge R\ge\mu_2\ge\rho_1$. Skip $r>\omega_1$. Each $\tau$ in (1) with tail $\rho$ is $(r+i,\rho)$. Therefore $s_{\mu/\tau}=h_{p-i}s_D$ since the remaining top row shares no column with the lower diagram.

Choose $\zeta$ of size $n-q$ with $(r,\rho)\subseteq\zeta\subseteq\nu$, and put $F=\nu/\zeta$. For each fixed $\rho,\zeta$ the contribution becomes

$$
 \left\langle s_\alpha,\,
 \left(\sum_{i\ge0}(-1)^i e_i s_{\zeta/(r+i,\rho)}\right)(s_D*s_F)
 \right\rangle . \tag{2}
$$

To see this, tensoring an induced character by another character amounts to tensoring before induction by the restriction of the latter. Restricting $s_{\nu/\tau}$ to sizes $p-i,q$ gives the sum of $s_{\zeta/\tau}\otimes s_{\nu/\zeta}$ over intermediate shapes. The first tensor factor is multiplied internally by a trivial character. All extra terms in (2) are zero by containment or size.

In the Jacobi–Trudi determinant of $s_{\zeta/(r+i,\rho)}$ only the first column depends on $i$. At row $j$ that column sums to

$$
 \sum_{i\ge0}(-1)^ie_i h_{\zeta_j-r-j+1-i}
 ={\bf1}_{\zeta_j=r+j-1}.
$$

This is the inverse relation for the generating series of $h_i$ and $(-1)^ie_i$. If $r+i>\zeta_1$ the first column was zero already. There is at most one matching row $j$. Skip the pair if there is none. For a match let $B$ be $\zeta$ with row $j$ deleted and one cell added to every earlier row. The remaining minor is $s_{B/\rho}$, by the row and column shifts in Jacobi–Trudi. Thus (2) is

$$
 (-1)^{j-1}\langle s_\alpha, s_{B/\rho}(s_D*s_F)\rangle . \tag{3}
$$

For $j\ge2$ the first skew row has length at least $r+j-\rho_1\ge R+j-\omega_2$. That length cannot exceed $p$ since the whole skew shape has size $p$. It cannot exceed $\alpha_1$ in a contributing term, since the first row of a ballot filling consists of ones. Here and below we realize products by detached diagrams as explained next. Thus $j\le b$ whenever $j\ge2$ contributes.

## 2. The rule without a negative term

For $b\le1$ use just the pairs with $\zeta_1=r$, which are exactly the cases $j=1$. Use the same pairs as a starting list for $b=2$.

Expand $s_D*s_F$ by choosing three partitions $U,V,H$ of $q$, tableaux for $[s_U]s_D$ and $[s_V]s_F$, and one object for $g_{U,V,H}$. The brackets denote a Schur coefficient. Use a single empty marker at size zero. Take a ballot semistandard tableau of content $\alpha$ on $B/\rho$ with $H$ detached below it and strictly to its left. Detached pieces are placed by translation with no common rows or columns, giving a skew diagram with factored Schur function. Only the entries are choices. This gives (3) without the sign, by the Littlewood–Richardson rule.

Rows of a tableau increase weakly and columns strictly. The word reads rows from right to left, from top to bottom. Ballot means that in every prefix the number of each letter is at least that of the next letter.

## 3. Replacing the negative term when the bound increases by one

Assume $b=2$ and $\mu_2>\mu_3$. For a nonzero negative term every width inequality of Section 1 must be tight where needed, giving

$$
 j=2,\qquad r=R,\qquad \rho=\bar\omega,\qquad
 \zeta_1=\zeta_2=R+1,\qquad \omega_2=\mu_2=u .
$$

Indeed $r=R$ forces full containment with equal size for $\rho$, and the last equality follows from $\nu_2\ge R+1>\mu_2$. In particular $u\ge1$. Set $a=R+2-u$. The first row of the negative skew shape has length $a=\min(\alpha_1,p)$. Write $t\ge2$ for the number of initial parts of $\zeta$ equal to $R+1$.

To each such candidate assign a positive pair

$$
 \rho'=(u-1,\rho_2,\ldots),\qquad
 \zeta'=\zeta\text{ with the last cell of row }t\text{ deleted}.
$$

Omit trailing zeros. We have $r'=R+1$, $q'=q+1$, $\zeta'_1=r'$ and $(r',\rho')\subseteq\zeta'$. These are valid partitions because $\rho_2\le\mu_3<u$ and row $t$ ends the equal parts. The assignment is injective since $\zeta'$ has $t-1$ initial parts equal to $R+1$. One can recognize the assigned pairs and reconstruct the candidates by reversing these steps and checking the displayed conditions.

On the assigned positive pair the shape $D'=\bar\mu/\rho'$ has an isolated extra cell in column $u$. With $F'=\nu/\zeta'$ we have

$$
 s_{D'}*s_{F'}=(h_1 s_D)*s_{F'}
 = h_1\!\!\sum_{\substack{\zeta'\subseteq\xi\subseteq\nu\\|\xi|=|\zeta'|+1}}
 (s_D*s_{\nu/\xi}). \tag{4}
$$

This uses the same induction and restriction argument as (2). **Replace** the positive list for this pair by the expansion (4). Choose $\xi$ and the Section 2 data for $s_D*s_{\nu/\xi}$. Include the extra singleton for $h_1$ detached above and to the right of the whole diagram if $t=2$, or below and to the left if $t\ge3$. Use the positive skew piece $\bar\zeta'/\rho'$ followed by $H$. The negative skew piece for comparison is

$$
 (R+2,\zeta_3,\zeta_4,\ldots)/\rho .
$$

Keep everything with $\xi\ne\zeta$. For $\xi=\zeta$ the choices for $s_D*s_F$ agree exactly with those in the negative term. We now delete a recognizable subset of the remaining positive tableaux for each fixed choice of those data. The following injections specify precisely what to delete.

**Two equal parts.** If $t=2$ the positive skew piece has first row of length $a-1$ and the singleton precedes it. Copy the word of the negative tableau unchanged. The first $a$ letters are ones, and the lower rows and $H$ are unchanged. If $\alpha_1=a$ all lower letters exceed one, so the new top row contacts cause no column failure. If $\alpha_1>a$ then $p=a$, and the skew piece has no lower cells at all. Thus the result is valid. The word determines the tableau, so testing whether the same word gives a valid negative tableau recognizes the image.

**At least three equal parts.** If $t\ge3$ then $\zeta_3=R+1>\rho_2$. The negative skew piece has lower cells, so $p>a$ and $\alpha_1=a$. The first row consumes all ones. In the positive skew piece its length stays $a$ and it shifts one column left. The lower rows lose exactly the rightmost cell of row $t-1$ of the negative skew piece. This is an outer corner. That cell has forced letter $t-1$. Indeed column $R+1$ starts in row one and continues through row $t-1$. Columns are strict, and a ballot semistandard tableau has every letter of row $i$ at most $i$ by induction on the rows.

Remove that cell, keeping the first row all ones. The shift of the first row causes no column failure. The remaining word, including $H$, may fail ballot. Begin with $i=t-1$. As long as some prefix has more $i+1$ than $i$, change the first $i+1$ at which this failure occurs to $i$ and increment $i$ by one. Finally append the current $i$ in the detached singleton. This restores the original content.

Here are the validity and inversion details. At each step the only possible failure is for $i,i+1$ and the excess is at most one. This holds initially by the single deletion. Changing the first offending letter fixes every such failure and can introduce only the analogous failure one index higher. The procedure stops since the alphabet is bounded. Appending the final letter preserves ballot since the final content is $\alpha$.

In the subword on $i,i+1$ pair each $i+1$ with the most recent available $i$ to its left. The offending $i+1$ is the unique unpaired one. Its left neighbor in the tableau cannot also be $i+1$ since that would give a second failure of greater excess. Its upper neighbor cannot be $i$. Otherwise each consecutive $i+1$ to its right in the row also has $i$ above it by weak rows, strict columns and the skew shape. The upper run would supply enough available letters through this position. Thus the change preserves semistandardness. In the new word the changed letter is the first unpaired $i$. Before its position no $i$ was available and every later $i+1$ originally found a partner later than that position.

Consequently the final singleton determines the number of steps. Remove it and undo the steps in decreasing order, changing the first unpaired $i$ to $i+1$. Reinsert the forced corner and restore the original first row. Require a valid negative tableau and exact recovery of the proposed positive tableau by the forward procedure. This is a polynomial-time image test and proves injectivity.

Deleting these images subtracts (3) for every possible $j=2$. Distinct candidates use distinct positive pairs, and no larger $j$ contributes. This proves the theorem.

## 4. Certificate size and checks

We have $q\le\min(k,|\bar\mu|)<n$. The smaller partitions satisfy $U\subseteq\bar\mu$ and $H\subseteq\alpha$ by the Littlewood–Richardson rule, using symmetry of the two lower indices. All other data and checks have polynomial size and cost in unary $n$. Use a fixed encoding with unique padding and tags distinguishing alternatives.

In particular this gives a $\#\mathrm P$ interpretation, extending by zero outside the promised class, in any of the following cases.

* If $\min(k,|\bar\mu|)\le C\log^2(2+n)$ for fixed $C$, take as the smaller object an integer from one through $g_{U,V,H}$. The character formula computes that bound in polynomial time. There are $\exp(O(\sqrt q))$ partitions through size $q$, by the partition bound. For each cycle type the Murnaghan–Nakayama recursion memoizes subpartitions and suffixes of the cycle list. Even testing all subpartitions for each border strip fits this time bound up to polynomial factors. Character values have absolute value at most $q!$, which also serves as common denominator for the character inner product.
* If $\alpha$ or $\bar\mu$ is a hook, the corresponding nonempty smaller partition is a hook. Use [Liu's colored tableaux](https://arxiv.org/abs/1412.2180) for the smaller object.
* If $\alpha$ or $\bar\mu$ has at most two rows or two columns, apply [Lauda and Panova, Theorem 1.1 and Proposition 6.5](https://arxiv.org/pdf/2612.11653) to the corresponding smaller partition. For two columns transpose it and one other partition, twisting twice by sign. This consequence uses the cited preprint.

Where multiple methods apply, fix one before counting. The reduction also works recursively whenever the smaller objects themselves satisfy a positive rule that uses only one further Kronecker object of strictly smaller size per stage. There can be at most $n$ stages.

For every ordered triple at $1\le n\le11$ satisfying $R\le\omega_1$ and the theorem's positive hypotheses, skew character calculations of (3) agreed with ordinary character calculations of $g$. There were 57,752 triples, including 4,918 with $b=2$. For each nonzero negative contribution at fixed $\rho,\zeta,H$, a separate enumeration mapped each negative tableau to a distinct allowed positive tableau. Counting once per tableau with these indices, without repeating for multiplicity in $s_D*s_F$, there were 495 with $t=2$ and 29 with $t\ge3$. Two used an actual letter change after the deletion. These are finite checks only.

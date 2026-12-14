# A single-column obstruction for property F

## Target and status

[Naidu and Rowell, Conjecture 2.3](https://arxiv.org/abs/0903.4157), ProofAtlas #472, asks whether a complex braided fusion category has finite braid images on every tensor power of every object exactly when its Frobenius–Perron dimension $D$ is integral. The general question remains unresolved here. [Sun's first preprint](https://hexagonmath.org/2612.01643v1) reports the implication from finite images to weak integrality.

**Partial result.** Subject to the recent preprint inputs specified below, property F holds if
$$
                     D\mid 4p^4q^2r^2 m,
$$
where $p,q,r$ are distinct odd primes and $m$ is odd, square-free and coprime to $pqr$. There is no restriction on the sizes of the primes. The cases of interest have $v_p(D)=3,4$. A second family has $v_2(D)\le2$ and at most two distinct odd primes whose squares divide $D$, with arbitrary exponents on those odd primes.

The key step is a local obstruction to a simple nonpointed integral modular category. A denominator estimate for **one column** of a local matrix forces the entire principal block to have size four. A second column and the position of the unique active label then contradict character integrality. This uses both character congruences and twist data. Passing only to a list of possible degrees would lose the decisive constraint.

We use the block and rotation identities in [Azzouz, Burciu, Dong and Palcoux, §§3.3–3.6](https://hexagonmath.org/pdf/2612.01778v1), abbreviated ABDP. Their preprint reports a theorem for cube-free dimensions and flags pending human verification. The application to braid images uses [Sun, Dyadic rotations, Theorem 1.1, (7.1) and Corollaries 7.1 and 7.5](https://hexagonmath.org/pdf/2612.01718v1). Both are recent preprints. We give the extension beyond the cube-free hypothesis explicitly. We make no priority claim against other dimension bounds, including the [Burciu–Dong–Palcoux project](https://hexagonmath.org/2611.00233v4).

## Reduction for property F

Take a counterexample of smallest dimension within either of these divisor-closed families. By Sun, $v_2(D)=2$, the category is integral and its Müger center has odd dimension. That center is Tannakian by the description of symmetric fusion categories. If nontrivial, de-equivariantizing by it yields a smaller braided category with dimension dividing $D$. The braided tensor functor into it is faithful, so finiteness there implies finiteness here. Thus we have a modular category with the positive spherical structure.

A nontrivial invertible would make the adjoint subcategory proper by modular centralizer duality. Then Sun's (7.1) and minimality suffice. A proper nontrivial nondegenerate subcategory would give a decomposition into two smaller modular factors, each having property F. The product also has property F by considering pure braids on tuples of simples, which act by tensor products. Expanding an arbitrary object into simples and using finite index of the pure braid group gives the assertion for every object.

Finally a degenerate proper subcategory has a nontrivial symmetric center. A symmetric category of super type supplies a nontrivial invertible if its maximal Tannakian part is trivial, since it is then super vector spaces. For any nontrivial Tannakian subcategory $\operatorname{Rep}(G)$ in the ambient modular category, $|G|^2\mid D$ by the centralizer dimension formula and divisibility within the centralizer. Hence $4\nmid |G|$. For odd order $G$ is solvable by Feit–Thompson and has a nontrivial linear character. For even order the regular permutation action gives a nontrivial sign on an involution, since $|G|/2$ is odd. Either supplies the forbidden invertible. This leaves a simple nonpointed integral modular category. For these standard structural facts see [Drinfeld et al.](https://arxiv.org/abs/0906.0620) and [Etingof, Nikshych and Ostrik](https://arxiv.org/abs/math/0203060).

## Principal blocks with one small prime exponent

Work in such a simple modular category and write $0$ for its unit label. Use positive dimensions $d_X$, unnormalized modular matrix $S$, $s=S/\sqrt D$ and twist matrix $T$. The characters and formal codegrees are
$$
              \chi_X(Y)=S_{XY}/d_X,\qquad f_X=D/d_X^2\in\mathbb Z.
$$
All character values are algebraic integers. Galois conjugation permutes characters, preserving dimensions by the codegree formula. The action on $S$ therefore permutes rows, or equivalently columns, and fixes label $0$.

Two nonunits with coprime dimensions have $S_{XY}=0$. Indeed $|S_{XY}|<d_Xd_Y$ by simplicity. The labels attaining equality for fixed $X\ne0$ form a fusion subcategory by the triangle inequality and the spectral-radius bound $|\chi_X(Y)|\le d_Y$. It is proper since $\sum_Y|\chi_X(Y)|^2=f_X<D$. For coprime degrees, $S_{XY}/(d_Xd_Y)$ is an algebraic integer by Bézout and all conjugates have modulus less than one. This is ABDP Lemma 3.1 without any prime bound.

For a prime $\ell\mid D$ put $U_\ell$ equal to the diagonal of $\ell$-primary twist parts. Call a label active at $\ell$ when the corresponding entry differs from one. Such labels exist by the [Cauchy theorem for modular categories](https://arxiv.org/abs/1310.7050). Let $P_\ell$ be the block of $0$ for equality of character reductions at a place above $\ell$. This partition is independent of the place because Galois acts also by permuting arguments. In particular $P_\ell$ is Galois stable.

We use the following facts, recording where exponents matter.

1. The coordinate projection $E$ of each block commutes with $U_\ell$ and $sU_\ell s^{-1}$. Indeed ABDP Theorem 3.3 applied to the central simple $(i,j^*)$ gives $(sEs^{-1})_{ij}=0$ when the primary twists differ. Use that $s^2$ is duality. For $E$ principal and $Y$ active this gives
   $$
                         \sum_{Z\in P_\ell}d_Z\chi_Y(Z)=0.                 \tag{1}
   $$
2. If $\ell\nmid f_X$, the character idempotent $e_X=f_X^{-1}\sum_V\chi_X(V^*)[V]$ is integral at $\ell$ and separates $X$ after reduction. Its block is a singleton. Taking $j=0$ above gives $S_{iX}=0$ for every active $i$. Also $X$ is neutral. To see the latter, the local Weyl matrix at $\ell$ preserves that singleton line while the complementary Weyl matrix commutes with $U_\ell$. Their product is proportional to $s$, whose column $X$ is neutral. These matrices are specified below.
3. If $v_\ell(D)=2$, every label with $\ell\mid d_X$ meets the condition in item 2. Thus both the principal labels and the active labels have degrees prime to $\ell$.

Set $P=P_2$. All its degrees are odd. For $X,Y\in P$ the congruence $\chi_X(Y)\equiv d_Y$ at two gives $S_{XY}\ne0$. The nonunit degrees in $P$ therefore have pairwise common factors, but their collective gcd is one by (1), since the unit term equals one. There must be at least three nonunit degrees and at least three distinct odd primes among them. Indeed a singleton prime support would give a common prime. With just two available primes every support would then contain both.

This already excludes the family with at most two odd squared primes, since $d_X^2\mid D$. In the other family only $p,q,r$ can occur in $P$ and all three occur. The three supports $\{p,q\},\{p,r\},\{q,r\}$ must all appear by the gcd condition. In particular $v_q(D)=v_r(D)=2$.


### Audit of block orthogonality

Here is a short interpolation variant of the ABDP argument for item 1. For the central object $Z=(i,j^*)$ with unequal primary twists, let $FZ=i\otimes j^*$ be the underlying object and $\tau$ the unit coefficient. For every object $V$,
$$
                \tau([V]^{\ell^k}[FZ])\longrightarrow 0
$$
in the $\ell$-adic topology. Indeed this is the dimension of the rotation space with central input $Z^*$ and $\ell^k$ strands labeled $V$. The rotation has $\ell^k$th power a scalar of order divisible by $\ell$. By [Ng and Schauenburg, §§2, 5](https://arxiv.org/abs/0806.2493) the traces of all powers lie in the fixed cyclotomic field of the center's twist order $M$. Thus eigenvalue multiplicities are invariant under Galois over that field by Newton's identities. If the scalar has primary order $\ell^c$, the eigenvalues have primary order $\ell^{k+c}$ and prime-to-$\ell$ order dividing $M$. Orbit sizes are divisible by $\ell^{\max(0,k+c-v_\ell(M))}$, proving the limit.

Now work in a finite local splitting field with residue cardinality $Q$. The powers $[V]^{Q^h}$ converge, coordinate by character coordinate, to the Teichmüller lifts of their reductions, including zero. This follows by factoring a unit into its Teichmüller part and a principal unit. The limits for all objects span a unital algebra because tensor products multiply the limits. They separate the reduction blocks by definition. By interpolation the span contains each block indicator. By the limit above $\tau(-[FZ])$, meaning the linear map $x\mapsto\tau(x[FZ])$, vanishes on this span. Applied to a block indicator $\sum_{X\text{ in block}} e_X$, the value is $\sum_X\chi_X(i)\overline{\chi_X(j)}/f_X$ over that block, exactly the required matrix entry.

## Local Weyl matrices and column denominators

Here it is important to allow a nonsquare $D$ and a possible scalar anomaly. Take a linear modular lift $\rho$ with congruence level $n$ equal to the order of the lifted twist. It sends the standard Weyl element $w$ and upper elementary generator $u$ to scalar multiples of $s,T$ by roots of unity. Use [Dong, Lin and Ng, Theorem II and Remark 4.5](https://arxiv.org/abs/1201.6644). For a set $J$ of prime divisors of $n$, let $W_J$ be $\rho$ of $w$ in the Chinese remainder factors indexed by $J$ and the identity elsewhere, with $w=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$. Write $W_\ell$ for a single prime, and $W_{\ell'}$ for its complement. The matrices are unitary and $W_JW_{J^c}=\rho(w)$. The local group is generated up to scalars by $U_\ell$ and $sU_\ell s^{-1}$, since the upper and lower elementary matrices generate over a prime-power residue ring. In particular $W_\ell$ preserves every $\ell$-block. Local factors at distinct primes commute, including with the corresponding primary twists.

For clarity, if $\sigma_a$ acts by the power $a$ on $n$th roots, the cited theorem gives
$$
  \sigma_a(\rho(g))=\rho(b_a g b_a^{-1}),\qquad b_a=\operatorname{diag}(a,1).
$$
Indeed this holds on $u$ and on $w$, where $b_awb_a^{-1}=\operatorname{diag}(a,a^{-1})w$. The diagonal group element here acts as the Galois permutation of rows times a common scalar sign, because the unit column of the lifted $s$ is proportional to the rational dimension vector. Consequently

* $W_J$ has entries in $\mathbb Q(\zeta_{n_J})$ for $n_J=\prod_{\ell\in J}\ell^{v_\ell(n)}$.
* Each $\sigma_a(W_J)$ is $W_J$ with rows permuted and multiplied by a common sign, using the unit equal to $a$ on $J$ and one elsewhere.
* Complex conjugation sends $W_J$ to $W_J^{-1}$ by the displayed formula. Hence $W_J$ is symmetric. The rows of $W_J^{-1}$ also occur in conjugate pairs up to sign, by applying the same formula to $w_J^{-1}$.

**Column estimate.** If $\ell\notin J$ and $v_\ell(f_X)\le2$, column $X$ of $W_J$ is integral at all places over $\ell$. Here $\ell$ can also be outside $n$.

To check this take $h>0$ equal to one on the factors of $J$ and zero on the remaining factors modulo $n$, with $\ell\mid h$. Then
$$
                     A_h=sT^h s^{-1}
$$
is $R=W_J^{-1}$ multiplied on the left and right by diagonal matrices of roots of unity, by $u(wuw^{-1})u=w^{-1}$ in each selected factor. For the rotation trace $L_h^{ij}$ of [Ng and Schauenburg](https://arxiv.org/abs/0806.2493) use ABDP (3.8)–(3.10). For $y=f_Xe_X$ these give
$$
    L_h^{ij}(y)=f_X(A_h)_{iX}\overline{(A_h)_{jX}},\qquad
    L_h^{ij}(y)^\ell\equiv L_{h/\ell}^{ij}(y^\ell)
$$
in the residue field. The first formula follows by expanding the rotation trace against the idempotent and using multiplicativity of $\chi_X$. In the second, raising rotation eigenvalues to the $\ell$th power groups $\ell$ adjacent strands. Additivity and Frobenius extend the congruence from objects to integral algebraic coefficients. These traces are algebraic integers on such coefficients.

Pick row $j$ of $R$ equal up to sign to the conjugate of row $i$. Thus $f_XR_{iX}^2$ is integral, and has positive valuation if $\ell\mid f_X$ since $y^\ell=f_X^{\ell-1}y$. The entries of $R$ lie in a field unramified at $\ell$, so $v_\ell(R_{iX})$ is integral for $v_\ell(\ell)=1$. With $v_\ell(f_X)\le2$ this forces $v_\ell(R_{iX})\ge0$. Conjugating at all places gives the estimate. This localizes ABDP Lemma 3.5 to a single column, without any bound on other formal codegrees.

## Forcing the size of the dyadic block

Write $K=2W_2$. At two, $W_{2'}$ and its inverse are integral by the column estimate and symmetry. So $K$ is integral at two from $K=2\rho(w)W_{2'}^{-1}$, since $2/\sqrt D$ is a local unit. For $X\in P$, row $X$ of $2\rho(w)$ reduces to $d_X$ times row zero. The same holds for $K$, and symmetry gives
$$
                       K_{XY}\equiv d_Xd_YK_{00}\quad(X,Y\in P).
$$
The column $K_{\bullet 0}$ is supported on $P$. It cannot vanish on reduction because multiplying by $W_{2'}$ gives the unit column of $2\rho(w)$, with first entry a local unit. Thus $K_{00}$ is a unit and every entry on $P\times P$ is nonzero.

Choose $B,C$ with supports $\{p,q\}$ and $\{p,r\}$. In each column $v_p(f_X)\le4-2=2$ and every other odd valuation is at most two. Hence these two columns of $K$ consist of algebraic integers. For either one, the sum of squared moduli is four in every embedding by Galois symmetry. Each nonzero algebraic integer has mean squared modulus at least one by the norm inequality. Thus $|P|\le4$. We already have four labels. They are exactly $0,B,C,A$, with $A$ of support $\{q,r\}$.

All degrees in $P$ are distinct, so all its labels are Galois fixed. For any Galois action, the entries on $P\times P$ are therefore multiplied by a single sign. In particular their ratios are rational and all their absolute values are invariant under embeddings. Each entry of columns $B,C$ on $P$ has absolute value one by equality in the norm bound.

## Identifying the active line

There is at least one dyadically active label in $P$. Indeed $\rho(w)$ applied to the unit vector has nonzero component in every nonempty primary twist eigenspace, and $W_{2'}$ preserves those eigenspaces. Thus $W_2$ applied to the unit vector has the same property.

Every dyadically active $Y$ has $qr\mid d_Y$. To prove this fix $\ell=q$ or $r$ and take $Z\in P$ with $\ell\mid d_Z$. If $Y$ were also active at $\ell$, the singleton argument at $\ell$ would give $S_{ZY}=0$, while the principal congruence at two and odd $d_Y$ give the opposite. Thus $U_\ell$ is the identity on the space spanned by all dyadically active labels. This space is invariant under $W_\ell$. Since $W_{\ell'}$ commutes with $U_\ell$, the conjugate $sU_\ell s^{-1}=W_\ell U_\ell W_\ell^{-1}$ is also the identity there. Hence $W_\ell$ acts there by a root of unity, using the local elementary generators and their scalar normalization. For such $Y$, column $Y$ of $\rho(w)$ is therefore a root of unity times the corresponding column of $W_{\ell'}$, integral at $\ell$ by the column estimate since $v_\ell(D)=2$. Its first entry forces $\ell\mid d_Y$. This proves the assertion. Within $P$ only $A$ can be active.

Finally write $x=K_{00}$ and $z=K_{A0}$. The first column has squared norm four, giving $|x|^2+|z|^2=2$. Divide the block by any one of its entries of modulus one in column $B$. All entries are now real, those in columns $B,C$ are signs, and the scaled $x,z$ are denoted $x',z'$. Orthogonality of columns zero and $B$ gives
$$
                         \pm x'\pm z'\in\{-2,0,2\}.
$$
If the value is zero the magnitudes agree. Otherwise equality holds in Cauchy–Schwarz. In both cases $|z|=|x|=1$.

Let $E$ project onto $P$ and $v_A$ denote the coordinate vector at $A$. Since $W_{2'}$ commutes with $U_2$, the vector $EW_{2'}v_A$ is a multiple of $v_A$. Since $E$ commutes with $W_2$, the nonzero vector $Es v_A$ is proportional to $EW_2v_A$. Taking its $B$ to $0$ coordinate ratio gives
$$
                       \chi_A(B)=K_{BA}/K_{0A}=\pm1.
$$
But then $\chi_B(A)=\pm d_A/d_B$ is a rational algebraic integer while $p\mid d_B$ and $p\nmid d_A$. This contradiction completes the stated reduction.

## An obstruction allowing arbitrarily many squared primes

There is a further consequence for a hypothetical simple nonpointed integral modular category with $v_2(D)=2$. Suppose every odd prime except possibly $p$ has valuation at most two in $D$, with **no bound** on the number of such primes. Then every $X\in P$ satisfies
$$
                        v_p(f_X)\ge 3.
$$
In particular for exponent three or four at $p$, all the degrees in $P$ must avoid $p$. For exponent five or six, none can contain $p^2$. This is a restriction on the principal block, not an exclusion of these dimensions altogether.

Indeed if a column of $P$ has $v_p(f_X)\le2$, the same norm estimate forces exactly four labels. Call a nonunit active label $A$ in $P$, and the other nonunits $B,C$. Every prime other than $p$ occurring in their degrees divides $d_A$, by the active-space argument above applied to that prime. Since $B,C$ share a prime, it can only be $p$, and $p\nmid d_A$, by the gcd condition. There is no second active label in $P$, because applying the same argument with it in place of $A$ would force its degree to avoid $p$. The three nonunit supports are distinct, since repeated supports would force a common prime. Thus again all ratios in the block are rational.

If $v_p(D)\le4$, both $B,C$ give integral columns of $K$, and the preceding orthogonality argument gives the identical contradiction. For $v_p(D)\ge5$, the column satisfying the bound must be one of $B,C$, say $B$, and $p^2\mid d_B$. Normalize the block of $K$ by dividing by a modulus-one entry of column $B$. The result $L$ is real symmetric, satisfies $L^2=4I$ and has column $B$ consisting of signs. Write it in the order $0,B,C,A$ as
$$
                    L=\begin{pmatrix} H&v\\ v^t&u\end{pmatrix}.
$$
On the subspace of vectors $(x,0)$ with $x\perp v$, both $U_2$ and $W_2U_2W_2^{-1}$ act trivially. For the second assertion use $W_2^{-1}$ proportional to $L$ on this block. Since those two matrices generate the local action up to scalars, $L$ is scalar there. Consequently $H=cI+dvv^t$ with $|c|=2$. As $v_B=\pm1$ and $H_{BB}=\pm1$, we have $|d|\le3$. From $|H_{0B}|=1$ it follows that $1/|v_0|\le3$. The same projection onto the unique active coordinate gives
$$
                  |\chi_A(B)|=|v_B/v_0|\le3.
$$
But $\chi_A(B)$ is a nonzero rational integer and $d_A\chi_A(B)/d_B$ is also an integer. This forces $p^2\mid\chi_A(B)$, impossible. This proves the further obstruction.

## Boundary and prior result

The proof needs control of denominators for selected columns and a single active coordinate in the principal block. For example, with $v_p(D)=5$ a degree containing only one factor of $p$ can leave formal codegree valuation three. Strict positivity of $v_p(f_XR_{iX}^2)$ then permits $v_p(R_{iX})=-1$. With more squared primes the support constraints alone can also fail to single out an active label. General property F remains open in this analysis.

The companion program checks the finite support and orthogonality deductions, including the denominator threshold. It does not verify the preprint inputs or construct modular categories.

ProofAtlas #410 was screened separately. [Lin, Wang and Zheng](https://hexagonmath.org/2612.01691v2) report a simplified proof of Lin and Zheng's counterexample to the existence of pivotal structures in all fusion categories. This is a prior report, with no solution credit assigned here.

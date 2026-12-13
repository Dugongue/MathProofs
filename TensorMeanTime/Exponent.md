# Polynomial comparison for random symmetric trilinear forms in characteristic two

**Research draft.** Fix $k=\mathbb F_{2^e}$, write $q=2^e$ and put $V=k^n$. Let $A$ be uniform on the vector space of symmetric trilinear maps $V^3\to k$. All unordered entries, including those with repetitions, are independent uniform field elements. A transporter to $A'$ is an invertible linear $g$ with $A(x,y,z)=A'(gx,gy,gz)$.

**Theorem.** There is an invariantly successful deterministic polynomial-time comparison procedure that lists all transporters to any target, with a possible decline on a source set of probability at most $q^{-\Omega_q(\log^2 n)}$. Including the cost of exceptional cases via the earlier exact form completion described in §6, the total deterministic algorithm lists correctly on every input and satisfies
$$
      \mathbb E_A\max_{B\simeq A,\,A'}\operatorname{time}(B,A')
               \le \operatorname{poly}_q(n).
$$
Before imposing a polynomial time cutoff the decline bound is $q^{-n+O_q(1)}$. The successful-source assertion means that outside the exceptional set every presentation succeeds. No recognition of the exceptional set itself is required. The first assertion, proved in §§1–5, is independent of the earlier completion argument.

This is a separate case from [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). In characteristic two the polarization of a homogeneous cubic is alternating. Its repeated-index contraction vanishes identically, whereas that contraction is uniform here. In ordinary three-tensor comparison one cannot put the same vector in two independently changing modes. The argument gives no fixed-field subexponential bound for those problems.

## 1. A random matrix in the repeated indices

Write $\sigma$ for entrywise squaring. Use the matrix $B$ defined by
$$
                   A(x,x,y)=x^{\sigma\mathsf T} B y .
$$
Here $x^{\sigma\mathsf T}=(x^\sigma)^{\mathsf T}$. This matrix is uniform because every entry is a different unordered triple. Conditional on $B$, all remaining freedom is a uniform alternating trilinear form added to one fixed lift. Under pullback by $g$, $B\mapsto g^{\sigma\mathsf T}Bg$.

Suppose $B$ is invertible. Set
$$
 X=B^{-1},\quad R=X(X^{\sigma\mathsf T})^{-1},\quad
 h=e/\gcd(e,2),\quad C=R R^{\sigma^2}\cdots R^{\sigma^{2(h-1)}}.
$$
Then $X\mapsto g^{-1}X(g^{\sigma\mathsf T})^{-1}$, $R\mapsto g^{-1}Rg^{\sigma^2}$ and $C\mapsto g^{-1}Cg$. For $1\le i\le z=6$ put $Y_i=C^i X$ and form the matrices
$$
       D_i(a,b)=\sum_{j,k,u,v} A_{ajk} A^\sigma_{buv}
                                       X_{ju}(Y_i)_{kv}.
$$
Each $D_i$ transforms by $g^{\mathsf T}D_i g^\sigma$, so $E_i=X D_i^{\mathsf T}$ transforms by ordinary conjugation $g^{-1}E_i g$. Using distinct bridges $X,Y_i$ avoids the characteristic-two cancellation from contracting a symmetric tensor twice by the same matrix.

If the simultaneous commutant of the $E_i$ is just the scalars, compare these ordered operators by linear intertwining equations. An invertible solution implies a one-dimensional solution space by composition. Reject other dimensions and verify all nonzero multiples of an invertible generator on the original forms. It remains to estimate the probability of a larger commutant.

## 2. Rank distance of the bridges

For any fixed $b$, except with probability $q^{-\Omega_{b,e}(n^2)}$ conditional on invertibility, every nonzero polynomial of degree at most $b$ evaluated at $C$ has rank at least $\delta n$ for some constant $\delta>0$. Here polynomial coefficients belong to $k$.

To prove it, $X$ is uniform among invertible matrices. Follow the semilinear map
$$
       F(v)=R v^{\sigma^2},\qquad X^{\mathsf T}w=v^\sigma,
                         \qquad F(v)=Xw^\sigma.
$$
Thus $F^h=C$. Expose values of $X$ on a subspace $D$ and of $X^{\mathsf T}$ on a subspace $H$, initially both zero. To query the inverse transpose at a fresh right hand side $u\notin X^{\mathsf T}H$, the answer is uniform over the solutions of
$$
          (X d)^{\mathsf T}w=d^{\mathsf T}u\quad(d\in D)
$$
outside $H$. For a query of $X$ at a fresh $d\notin D$, the answer satisfies the transposed compatibility conditions and is uniform outside $XD$ in that affine fiber. These laws follow by completing partially prescribed independent rows and columns. More explicitly, for the forward query act on the output space by all invertible maps fixing $XD$ pointwise and preserving the projection to $H^*$ pointwise. Two vectors outside $XD$ with the same projection are related by such a map. If their common projection is outside the projection of $XD$, extend the map on $XD$ by these vectors and then choose compatible bases in the kernel and quotient. Otherwise subtract a common element of $XD$ and use a kernel basis change fixing $XD$ intersected with the kernel. For the inverse transpose apply the forward rule to $X^{-\mathsf T}$ with domain $X^{\mathsf T}H$ and transposed domain $XD$.

Attempt a small linear number $\lfloor \rho n\rfloor$ of chains, each of length $bh$ steps, always retaining exposures from failed chains. Choose the initial vector outside the span of all previously retained chain vectors and outside $(X^{\mathsf T}H)^{\sigma^{-1}}$. At each step the inverse-transpose query at $v^\sigma$ is fresh. Add its answer to $H$. Require $w^\sigma\notin D$, then expose $Xw^\sigma$, enlarge $D$, and require the new vector independent of previous chain vectors and fresh for the next inverse-transpose query. Retain the independent chain vectors. Each exceptional membership test costs $q^{-\Omega(n)}$ conditionally, since the affine fibers have at least $q^{n-\dim D}-q^{\dim H}$ or $q^{n-\dim H}-q^{\dim D}$ members as appropriate, and every excluded span has dimension at most $n/5$ for sufficiently small fixed $\rho$. The number of attempts and the chain length ensure these dimension bounds even if every attempt fails. By a union bound over failure patterns, fewer than half the chains succeeding costs $q^{-\Omega(n^2)}$. The vectors at multiples of $h$ in all successful chains are jointly independent. Every polynomial in question therefore sends their starting vectors to independent outputs, proving the claim.

Apply this with $b=2z+1$. For $e>2$ use the list $\mathcal F=(X,Y_1,\ldots,Y_z)$. For $e=1,2$ append the conjugate transposes $X^\dagger,Y_1^\dagger,\ldots,Y_z^\dagger$ where $\dagger=\sigma\mathsf T$. In these last cases $h=1$ and
$$
                   (C^i X)^\dagger=C^{-i-1}X .
$$
Multiplying on the left by $C^{z+1}$ converts the powers to nonnegative exponents. Thus in every case all nonzero linear combinations of the list have rank at least $\delta n$, where nonzero refers to the coefficients.

## 3. A rank test on exterior cubes

Regard each element of $\mathcal F$ as a linear map between two copies of $V$. Write $F_1,F_2,F_3$ for three maps, and define their alternating product
$$
   [F_1,F_2,F_3]\,(u_1\wedge u_2\wedge u_3)
     =\sum_{\pi\in S_3}
       F_1u_{\pi(1)}\wedge F_2u_{\pi(2)}\wedge F_3u_{\pi(3)} .
$$
It is symmetric in the maps and vanishes if two coincide. These assertions include characteristic two, by pairing terms. Consider an operator
$$
     K=\sum_i[X,Y_i,Z_i],
$$
where $Z_i$ are arbitrary matrices. For $e=1,2$ include also the terms $[X^\dagger,Y_i^\dagger,Z_i^\dagger]$ in $K$. The pairs of fixed maps indexing the terms are distinct unordered pairs in $\mathcal F$.

For every fixed positive integer $a$, if some $Z_i$ has rank distance greater than $C_0 a$ from the linear span of $\mathcal F$, then
$$
                  \operatorname{rank}K\ \ge\ a c_0 n^2
                  \tag{1}
$$
for sufficiently large $n$. Constants $C_0,c_0>0$ depend only on the fixed list size and $\delta$. There is also a bound $c_0 n^2$ whenever some $Z_i$ is outside the linear span, even at distance one.

Here is the proof. Set $f=|\mathcal F|$. We use this elementary selection rule. If every nonzero combination of $s$ maps has rank greater than $b+s$ on the current domain, there is a vector at which their values are independent modulo any prescribed $b$-space. Each nonzero combination falls into that space with probability less than $q^{-s}$ on a uniform vector. The same rule applies on restricted domains with ranks decreased by at most the codimension.

For a distinguished $Z_i$ at the indicated distance choose $a$ vectors $v_j$ such that the $(f+1)a$ values of $\mathcal F,Z_i$ on them are independent. Use the rule greedily with $C_0=3(f+1)$. Choose functionals $\ell_j$ killing all $\mathcal F v_k$ and taking $\ell_j Z_i v_k=\mathbf1_{j=k}$. For the distance-one variant only one vector is needed where $Z_i v\notin\langle\mathcal F v\rangle$. To justify this when the distance is at most $C_0$, subtract a closest combination and write $Z_i'=Z_i-F$ of rank between one and $C_0$. The selection rule gives independent values of $\mathcal F$ modulo $\operatorname{im} Z_i'$ outside probability $q^{f+C_0-\delta n}$. Requiring also $Z_i'v\ne0$ loses at most $1/q$. This gives the desired vector and functional.

Restrict two further input vectors to a space $U$ on which every $\ell_j$ kills every fixed or variable map in the sum, including the conjugate transposes when present. This loses bounded codimension for fixed $a$. Choose $t=\lfloor\delta n/(4f)\rfloor$ vectors $u_b$ in $U$ on which all $ft$ values of $\mathcal F$ are independent by the same rule. These $u_b$ are independent jointly with the $v_j$ by application of the $\ell_j Z_i$. On
$$
                         K(v_k\wedge u_b\wedge u_c),\quad b<c,
$$
contract with $\ell_j$ to obtain a bivector. Only terms where the variable map acts on $v_k$ can contribute. Read the coordinate of $Xu_b\wedge Y_i u_c$ in the wedge basis extending the $ft$ independent values. This coordinate is exactly $\mathbf1_{j=k}$. Coordinates belonging to other ordered choices $b'<c'$ give zero. The extra conjugate transpose terms use disjoint fixed pairs. This proves (1) with $a\binom t2$ independent columns, and proves its distance-one variant as well.

## 4. Conditional anti-concentration of the six matrices

Fix a $B$ passing the bridge rank estimate. Write $w$ for the independent alternating coefficients conditional on $B$. Every additive character of the ordered $D_i$ is the absolute field trace to $\mathbb F_2$ of a linear test against matrices $Z_i$, followed by the sign character. The degree-two part over $\mathbb F_2$ of its phase comes from
$$
             \operatorname{Tr}_{k/\mathbb F_2}
                       (w^{\mathsf T}K_0 w^\sigma),
                \qquad K_0=\sum_i[X,Y_i,Z_i].
$$
Indeed free coefficients are indexed by unordered triples of distinct indices. Expanding both tensor factors sums over all orderings on either triple, exactly the exterior-product matrix entries. All terms involving the fixed lift are affine over $\mathbb F_2$.

The polar map under the nondegenerate absolute trace pairing is
$$
                u\mapsto K_0 u^\sigma+
                  (K_0^{\mathsf T}u)^{\sigma^{-1}}.
$$
For $e=1,2$ this is $K u^\sigma$ from §3. For $e>2$ put $K=K_0$. After squaring the polar map, kernel vectors satisfy $K^\sigma u^{[4]}+K^{\mathsf T}u=0$. For $r=\operatorname{rank}_k K$, select a nonsingular $r$-minor in the leading coefficient. Fix all variables outside those columns and invert the selected rows to write each fourth power of the remaining variables as an affine linear form in them. The quotient algebra has dimension at most $4^r$ by reducing monomials. It bounds the number of rational solutions by interpolation. Hence the binary polar rank is at least $(e-2)r$ when $e>2$, and at least $r$ in every case. One additive difference bounds the absolute character bias by $2^{-r/2}$.

Now sum absolute biases over all frequencies. Those with every $Z_i$ in the span of $\mathcal F$ number $q^{O(1)}$. Those all within rank distance $C_0 a$ of that span and at least one outside number at most $q^{O_a(n)}$ by rank factorization, and each has bias at most $2^{-c_0 n^2/2}$. All remaining frequencies number at most $q^{zn^2}$ and their bias is at most $2^{-a c_0 n^2/2}$. Take $a$ a sufficiently large constant depending only on $q$. The absolute sum is $O_q(1)$. Fourier inversion thus bounds the probability of **every** event on the $D_i$ by $O_q(1)$ times its probability on independent uniform matrices. The same applies to $E_i$ by invertibility of $X$.

For a nonscalar matrix $P$ put $b=n-\max_\lambda\dim\ker(P-\lambda I)$ over the algebraic closure. Its commutant has dimension at most $n(n-b)$ by triangularizing $P$ on the right in $PU=UP$ and solving column by column. At most $q^{1+2nb}$ matrices have defect $b$, since for $b<n/2$ the dominant eigenvalue is unique and rational and larger defects allow the trivial bound. The probability some nonscalar commutes with all six matrices is therefore
$$
         O_q(1)\sum_{b\ge1} q^{1+2nb-znb}=q^{-4n+O_q(1)} .
$$
This proves the required estimate for nonsingular $B$.

## 5. Singular repeated-index matrix

Let $d$ be its positive nullity. Use the intrinsic maps $L,R_0:V\to V^*$ given by
$$
 L(x)(y)=A(x,x,y),\qquad R_0(x)(y)=A(y,y,x)^{\sigma^{-1}} .
$$
The inverse Frobenius in the second expression makes it linear in $y$. Both maps are semilinear in $x$, of nullity $d$, and transport by the original vector and covector actions. Put $W_0=\ker L+\ker R_0$ and $s=100$.

If $d\ge s$ take $s$ independent vectors in $\ker L$ by elimination. If $d<s$ start with a basis of $W_0$. If its dimension is below two, decline. Otherwise grow its span $W$ by adjoining one vector at a time from
$$
       L^{-1}\bigl(\langle A(W,W,-)\rangle+R_0W\bigr)
$$
outside $W$ until reaching $s$ independent vectors. If impossible, decline. Truncate any initial list already longer than $s$.

All possible target images of this list are covered by $q^{O_s(d)}$ trials. Reject a different nullity. For initial vectors in $W_0$ use arbitrary target vectors in the corresponding initial space. For each subsequent vector write its $L$ image as a combination of previous contractions and $R_0$ images, and use the same coefficients on target images already tried. Solve for all preimages under the target semilinear map. If consistent there are $q^d$. Discard dependent lists. This covers every genuine image even if the chosen source bases and lifts were arbitrary.

For chosen labels $x_i$ put $M_i=A(x_i,-,-)$ in matrix notation, and use $M'_i$ at the guessed target labels. Test the source pair space
$$
           \mathcal E=\{(P,Q): P M_i=M_i Q,\ 1\le i\le s\}.
$$
Decline when its dimension exceeds two. Otherwise solve $P M_i=M'_i Q$ and skip if the dimension differs, since an invertible solution identifies the spaces. Enumerate the remaining solutions with $P=Q^{-\mathsf T}$, checking $Qx_i$ and the full tensor equation. Each genuine map determines its target list and pair uniquely. The work is at most $q^{O_s(d)}\operatorname{poly}_q(n)$ with polynomial space.

### Failure of growth

Conditional on $d$, the two kernels of $B$ are independent uniform spaces by the independent row and column actions on a uniform matrix. Applying inverse Frobenius to one preserves this fact. Thus $\dim W_0<2$ has probability $O_q(q^{-n})$. For fixed $B$ with $\dim W_0\ge2$, a failure at dimension $u<s$ gives a space $W$ containing $W_0$ with
$$
  (\langle A(W,W,-)\rangle+R_0W)\cap\operatorname{im} L\subseteq LW .
$$
So the contractions and $R_0W$ lie in a space of dimension at most $u$ since $\dim LW=u-d$. This space may vary, but it contains $LW$ because $L(x)$ is itself a contraction. We count extensions of $LW$ only.

If $d\ge2$ we may still have $\dim W_0<2d$. For every $d<s$, before conditioning on $B$, the event $\ker L\cap\ker R_0\ne0$ costs $q^{-n+O_s(1)}$ by a line count. Outside it $u\ge 2d$. The $\binom u2$ off-diagonal contractions on a basis of $W$, projected onto a complement of $W$ in the argument, are independent uniform vectors of length $n-u$ conditional on $B$. Choosing the at most $d$ extra dimensions over $LW$ costs at most $q^{dn+O_s(1)}$. Choosing $W$ costs at most $q^{(u-2d)n+O_s(1)}$. Thus the saving is at least
$$
      \left(\binom u2-u+d\right)n-O_s(1).
$$
This yields the required $n-O_s(1)$ saving except at $d=1,u=2$. At that step take $x$ spanning $\ker L$ and $y$ spanning $\ker R_0$. If $LW$ and $R_0W$ are distinct, these two known lines already force a fixed containing plane, and the random off-diagonal contraction costs $q^{-n+O(1)}$. If they coincide, this too has probability $q^{-n+O(1)}$. Indeed fix distinct left and right kernel vectors as above conditional on the kernel lines. In coordinates beginning with $x,y$, the first row and second column of $B$ vanish. The remaining $(n-1)$-square is uniform invertible. The nonzero part of row two and of column one have independent off-intersection entries before conditioning on invertibility, which costs a factor at most four. Proportionality after the inverse Frobenius on column one costs at least $n-2$ equations up to $q$ scalar choices. These estimates prove that failure in any presentation costs $q^{-n+O_s(1)}$.

### The pair dimension after reaching $s$ vectors

Condition on any $B$. If $d<s$ and $W_0$ has dimension at least two, consider all $s$-spaces $W$ containing a fixed two-space in $W_0$ whenever the first $s$ selected vectors include it. For an initial space of dimension at least $s$, just choose a fixed $s$-space from it **before exposing the free alternating part**. For arbitrary presentations the issue of a possibly adaptive choice is handled below. We first prove the estimate for all $W$ containing a prescribed two-space.

There are at most $4q^{(s-2)n}$ choices for $W$. For fixed $W$, and a space $U$ of dimension $r$ and a covector space $J$ of dimension $r$, the inclusion $A(W,U,-)\subset J$ costs at least
$$
      \left(sr-\binom{\min(s,r)+1}{2}\right)(n-s-2r)
$$
linear equations on the alternating part. The dimension of $W\wedge U$ is $sr-\binom{\dim(W\cap U)+1}{2}$ by using an adapted basis. Test it against a complement of $W+U$ inside the annihilator of $J$, meaning a subspace of that annihilator disjoint from $W+U$. These exterior triples are independent. Summing over $U,J$ at cost at most $16q^{2rn}$ excludes every $2\le r\le 20s$ at probability cost $q^{-n+O_s(1)}$, since the first factor is at least $2r+s-1$ throughout this range. Also exclude a common kernel line of all $M_i$. For a line in $W$ the number of choices for it is bounded by $q^s$ and one pays $(s-1)(n-s-1)$ equations. For a line outside, count $q^n$ possibilities and pay $s(n-s-1)$. The same bound follows. Finally all nonzero slices have rank greater than $40s$ outside probability $q^{-\Omega(n^2)}$ by restricting to a complement of the label and using uniform off-diagonal entries.

For either $Q$ or $P^{\mathsf T}$ greedily choose $v_j$ until the vectors $v_j,Tv_j$ together cease to be independent or the count reaches $\lfloor n/4\rfloor$, where $T$ is that operator. If stopped before the cap, $T$ is scalar modulo the span of these pairs. Indeed every vector outside that span has image proportional to itself modulo it, and adding a vector in the span shows that its image lies in every quotient line and hence vanishes there. Thus rank distance to scalars is at most twice the count. For maximum count $j$ over both operators the number of pairs is at most $q^{8nj+O(n)}$ by rank factorization, or trivial counting at the cap.

The maximizing operator costs at least $j(n-2j)$ equations per free alternating slice. Test $M_i(Tv_l,w)=M_i(v_l,T'w)$ for complementary basis vectors $w$, with $T'$ the other operator. Distinct entries at $Tv_l,w$ are independent and the opposite terms involve an original $v_l$. In the actual slices, the complementary squares outside $W$ are independently free off diagonal. Restricting to these squares loses at most $sn$ equations per slice. Thus all $j\ge10s$ are excluded with probability $q^{-n+O_s(1)}$ after the union over $W$ and pairs, since $s j n/2-s^2 n$ dominates the choice exponents.

The residual ranks of $P,Q$ after subtracting scalars are therefore at most $20s$, and the scalars must agree by the slice rank bound. For residual ranks with maximum $r\ge2$, take the image of the larger residual operator, using transposition and symmetry if necessary. Its images by all $M_i$ lie in a space of dimension at most $r$, already excluded. Hence every nonscalar residual pair has both ranks one, since a zero component would imply a common kernel. All residual $Q$ and $P^{\mathsf T}$ images must be the same line $ky$. Indeed each such line is mapped into a line by every slice, and two different ones would violate the dimension-two exclusion. Writing $Q_{\rm res}=y\phi^{\mathsf T}$ and $P_{\rm res}=\psi y^{\mathsf T}$, any $M_i y\ne0$ forces $\phi,\psi$ to be equal multiples of this fixed vector by the pair equation. Thus $\dim\mathcal E\le2$.

If the initial space has dimension at least $s$, we can ensure presentation-independent success by minimizing the pair dimension over all independent $s$-tuples there, including when $d\ge s$ where we use just $\ker L$. The work remains $q^{O_s(d)}$ times a polynomial. Failure implies failure at one fixed $s$-space determined by $B$ in the original presentation, covered by the preceding bound. In the growth case all chosen spaces contain $W_0$, so the simultaneous estimate already applies.

## 6. Tail accounting and total search

Counting kernel spaces for the uniform repeated-index matrix gives $\Pr(d\ge j)\le4q^{-j^2}$. Thus the cost $q^{O_s(d)}\operatorname{poly}_q(n)$ has polynomial mean even maximizing over presentations and targets. Declining whenever $d>\lceil\log_q n\rceil$ gives the polynomial-time assertion with the stated exceptional probability. For total search omit this cutoff. Only the earlier declines of probability $q^{-n+O_q(1)}$ invoke completion.

For transparency the following last step invokes the earlier project drafts *Exact form comparison in arbitrary bases by sampling certified subspaces*, §§3–6 (FormsSharper), and *Exact mean-time comparison of cubic and alternating forms by Fourier certificates*, §6 (FormsCompletion). The exact claims needed are these.

* The deterministic form scan is correct on success, costs at most $q^{2n/3+O_q(\sqrt n)}(1+J)$ in every presentation, where $J$ is the source stabilizer order, and otherwise invokes simultaneous endomorphism completion.
* That last completion has negligible unconditional mean including the probability of reaching it, even allowing the maximum over presentations and targets. Indeed the scan failure in some presentation costs $q^{-Dn}$ for an arbitrarily large fixed $D$, with corresponding choices of scan constants. The last stage costs $q^{50n}\operatorname{poly}_q(n)Z$ for an invariant minimum endomorphism size satisfying $\mathbb E Z^2\le q^{O(n)}$ independently of $D$. Cauchy–Schwarz suffices.

These are stronger inputs than an ordinary mean-time guarantee for that earlier algorithm. In the first bound the nonscalar part of $J$ has negligible unconditional mean. For an invertible nonscalar with greedy pair count $j$ as in §5 there are at most $q^{4nj+O(n)}$ choices. Preservation costs at least $j\binom{n-2j}2$ independent equations on a uniform symmetric trilinear form. Evaluate on a first member of each pair and preimages of two distinct complementary basis vectors. In the transformed terms the second member and the two complementary vectors give distinct variables, while every original term has a first member. The sum over $j\ge1$ costs $q^{-\Omega(n^2)}$. The $O_q(1)$ scalar contribution and the scan overhead are multiplied by our own decline probability $q^{-n+O_q(1)}$. Both contributions to mean cost are therefore negligible. This proves the total assertion subject to the two stated prior estimates. The uncompleted algorithm and its exceptional-set bound do not use them.

The finite-field exponent improvement here comes from the covariant repeated-index matrix. For alternating scalar forms this matrix is zero. Applying §5 to that case would start with a whole-space kernel and require an exponential enumeration.

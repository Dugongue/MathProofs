# Canonizing trace-zero products and controlling higher moments

**Research proof for review**

Let $V=\mathbb F_q^n$, with the field in standard coordinates. Write $L_xy=xy$, $R_xy=yx$ for a bilinear multiplication $a$ on $V$. An isomorphism is a single invertible linear map preserving the product. Consider each of the following uniform distributions.

* Commutative products, possibly with the functional $\tau(x)=\operatorname{tr} L_x$ prescribed arbitrarily.
* Alternating products, meaning $xx=0$ for every $x$, again with $\tau$ optionally prescribed.
* Arbitrary bilinear products, with either, both or neither of the left and right traces prescribed arbitrarily.

No unit, associativity or Jacobi identity is imposed.

**Theorem.** Deterministic polynomial-workspace algorithms compute a canonical multiplication table with a realizing basis, and list all isomorphisms to any target exactly once, using streamed output. The algorithms are correct on every input. For
$$
       T_*=\max_{a'\simeq a,\,b} T(a',b)
$$
with the target omitted in canonization, the bounds for sufficiently large $n$ are
$$
 \begin{aligned}
       \mathbb E T_* &\le \operatorname{poly}(n,\log q),\\
       (\mathbb E T_*^p)^{1/p}&\le q^{O(p)}\operatorname{poly}(n,\log q)
                           &&(1\le p\le c n^{1/3}).
 \end{aligned}
$$
The positive constant $c$, all polynomial exponents and the dimension threshold are absolute. In particular every fixed positive integer moment is polynomial at fixed field size. The bounds hold **including on the trace-zero laws themselves**, with the same algorithms. Prescribed values pertain only to the distribution of the original draw. No trace value needs to be supplied to the algorithm, and presentations and targets are unrestricted.

**Uniform higher moments.** The same algorithms also satisfy
$$
        (\mathbb E T_*^p)^{1/p}\le\operatorname{poly}(n,\log q)
           \qquad(1\le p\le c'(\log n)^{1/3})
$$
with absolute constants. The factor $q^{O(p)}$ above matters only for the longer range of moments at growing fields. We prove a further tail bound in §7. This extends [the preceding marked-vector argument](AlgebraReview.md), whose original scan of every nonzero vector at trace zero could only be charged to the mean in the commutative and alternating laws.

## 1. Reductions and the new mark

Start with the commutative and alternating laws, conditional on any fixed $\tau$. In the unrestricted law pass to the alternating product $a^-(x,y)=a(x,y)-a(y,x)$. Conditional on any prescribed left and right traces this product is uniform with trace equal to their difference. Indeed antisymmetrization is onto the alternating products in every characteristic, by choosing entries on just one side of the diagonal. Its kernel consists of all commutative products. Varying in the kernel can add any common trace to the two traces, since a variation $h C$ with a nonzero vector $h$ and symmetric scalar form $C$ adds $C(-,h)$. The fibers have equal size. Therefore it suffices to canonize and list for the alternating part, recording and checking the original product in every candidate basis. This argument works also when one or both trace values are unspecified, by conditioning.

One may use a single procedure without being told the distribution. Test whether the product is alternating first, then whether it is commutative, and use the unrestricted reduction in the remaining case. Reject targets with incompatible types. In an unrestricted draw the contribution of the alternating branch is bounded by conditioning on the alternating subspace whenever possible, and the commutative branch by dropping the nonalternating requirement in that branch's cost bound and conditioning on the commutative subspace. The resulting conditional laws are uniform with the compatible trace constraints. For a commutative draw in characteristic two the alternating subspace also gives just the alternating law. In odd characteristic its intersection with the commutative law is the zero product. For that exceptional draw exhaustive cost at most $q^{n^2}$ times a polynomial is covered by probability at most $q^{-n^2(n+1)/2+n}$, even for the stated growing moments. The priority rule is invariant, so the branches also define one canonical representative.

Form the symmetric matrix
$$
               G(x,y)=\operatorname{tr}(L_x L_y).
$$
In characteristic two its diagonal in every basis is prescribed by $G(x,x)=\tau(x)^2$. At trace zero it is then alternating. Write $U=\ker G$ and $r=\dim U$.

* If $G$ is invertible put $D=G^{-1}$ in a basis $e_i$ and set
$$
           K=\sum_{i,j} D_{ij}L_{e_i} L_{e_j},\qquad
           \beta_j(y)=\operatorname{tr}(K^j L_y)
               \quad (0\le j<h=\lfloor\sqrt n\rfloor).
$$
Take the first nonzero $\beta_j$ and the unique $x$ with $G(x,-)=\beta_j$. If all vanish, proceed to completion.
* If $G$ is singular, use §6 to try to select a single intrinsic vector of $U$. If the test fails, take all nonzero vectors of $U$.

These are intrinsic sets. In particular $K$ transforms by conjugation because the two indices of $D$ transform contravariantly to the basis of input slices. Compare ranks and the singular test outcomes before scanning a target, so no adversarial target can increase the scan beyond the source family size times a polynomial.

We will show that the regular branch misses its mark with probability $q^{-\Omega(n^{3/2})}$, and the singular-branch scan has bounded first moment and $p$-norm $q^{O(p)}$. The generation and marked-basis arguments then finish the proof.

## 2. Quadratic rank for the pair of matrices

Let $a$ vary freely through the chosen commutative or alternating multiplication space, before imposing traces. Fix a nonsingular symmetric coefficient matrix $D$ for now, independent of $a$, and let $K_D=\sum D_{ij}L_{e_i}L_{e_j}$. Let $g=n(n+1)/2$ in odd characteristic and $g=n(n-1)/2$ in characteristic two. The $g$ free Gram entries are the upper triangle including the diagonal in odd characteristic and the strict upper triangle otherwise.

A quadratic phase on the product space is the sum of a linear functional of the free Gram entries and $\operatorname{tr}(P K_D)$ for an arbitrary $n$ by $n$ matrix $P$. The polarization of the first part is
$$
              \sum_{i,j}\Gamma_{ij}\operatorname{tr}(L_{e_i} M_{e_j}),
              \tag{1}
$$
where $M$ denotes the second, varying multiplication. Here $\Gamma$ ranges bijectively over symmetric matrices in odd characteristic and alternating matrices in characteristic two. This follows from the cross terms on each pair of entries, doubling the diagonal coefficient in odd characteristic. In particular the scalar term $P=\lambda I$ shifts $\Gamma$ by $2\lambda D$.

Two lower bounds on the rank of the polar bilinear form suffice. All ranks below are over the ground field.

**The Gram part alone.** For $v=\operatorname{rank}\Gamma$ its polar rank is at least $c_1 n^2 v$ for an absolute $c_1>0$. To see it, choose a basis in which the contravariant symmetric tensor $\Gamma$ splits into nonsingular blocks of sizes one or two and a zero block. Such a decomposition follows by splitting off a vector of nonzero norm or, for an alternating remainder, a nonzero pairing. Choose a coordinate set $I$ of size at most $n/4$ capturing rank at least $v/10$ in complete blocks for large $n$. Choose disjoint sets $A,B$ outside it of size $\lfloor n/4\rfloor$. In the first multiplication vary only the entries $a^u_{ib}$ with $u\in A,i\in I,b\in B$, together with their forced transposes in the input slots. In the second vary only the entries $m^b_{ju}$ with $j\in I$ and the same ranges for $b,u$, together with the forced transposes. Equation (1) on these variables has rank $|A||B|\operatorname{rank}\Gamma_{I,I}$. Indeed the output in each variation must be the inner input of the other variation, which fixes the ordering of the two slots. This proves the first bound, including characteristic two.

**A nonscalar coefficient.** For $P$ put
$$
             t=\min_{\lambda\in k}\operatorname{rank}(P-\lambda I).
$$
For any $\Gamma$ the polar rank of the combined phase is at least $c_2 n^2t$ with $c_2>0$ absolute. Choose vectors $u_i$ greedily with the $u_i,Pu_i$ all independent, stopping when stuck or when $\lfloor n/10\rfloor$ pairs have been reached. If stuck earlier with their span $S$, each $z\notin S$ has $Pz\in S+kz$. Applying this also to $z+s$ for $s\in S$ shows that $PS$ projects into every line of $V/S$, hence is contained in $S$. The induced map is scalar since it preserves every line. Consequently $t\le\dim S$. Thus we have $s\ge t/12$ pairs for large $n$.

In coordinates adapted to the pairs, let $J$ index the $u_i$ and $A$ index their images, so $P_{A,J}$ has rank $s$. Choose a further disjoint set $B$ of size $\lfloor n/10\rfloor$, and let $I$ comprise all remaining coordinates. By deleting rows and columns from $D$,
$$
             \operatorname{rank}D_{I,I}\ge n-2(2s+|B|)\ge 2n/5 .
$$
Vary only $a^u_{ib}$ and $m^b_{ja}$ with $u\in J$, $a\in A$, $b\in B$, $i,j\in I$, allowing the prescribed transposes of the inputs. Here the index $a\in A$ is a coordinate label. The Gram part vanishes on this rectangle, since $u\in J$ cannot be either input of the second variation. For the same reason the product in the opposite order vanishes. The surviving expression is
$$
  \sum_{\substack{a\in A,u\in J,b\in B\\ i,j\in I}}
             P_{au}D_{ij}\,a^u_{ib}m^b_{ja}.
$$
The forced transpose of the second variation would require an entry of $P_{I,J}$, which is zero since the chosen $P u_i$ are basis vectors in $A$. The forced transpose of the first variation cannot use the required inner input $b\in B$. This expression has rank $s|B|\operatorname{rank}D_{I,I}$, proving the second bound. Both arguments use invertible changes of variables in a polar form.

Finally choose $\lambda$ attaining $t$, write $P=\lambda I+P_0$ and let $v=\operatorname{rank}(\Gamma+2\lambda D)$. The part from $P_0$ alone has polar rank at most $2n^2 t$. Indeed the undifferenced expression factors through one copy of the array of matrices $P_0 L_{e_i}$ of total image dimension at most $n^2t$ in the first argument, and polarization adds its transpose. Rank subtraction and the preceding bounds give
$$
  \operatorname{rank}(\text{polar form})\ge
    \max(c_2 n^2t,\ c_1 n^2 v-2n^2t)
      \ \ge\ c_3 n^2(t+v)
      \tag{2}
$$
for another absolute constant $c_3>0$.

## 3. Point probabilities with additional linear tests

Work on the affine space specified by $\tau$. This imposes $n$ independent linear equations for large $n$. For a variation $u C$ its trace correction is $C(-,u)$, which fills the dual space in the commutative law. In the alternating law use two independent $u$, since the two hyperplanes of corrections sum to the dual. Restricting a polar form to this affine space loses at most $2n$ in rank.

Suppose we prescribe $b\le 2n^{3/2}$ more independent linear equations on that affine space. For fixed $D$ as in §2 and any specified values we claim
$$
\begin{aligned}
 \Pr(\text{free Gram entries and linear tests})&\le 2q^{-g-b},\\
 \Pr(\text{free Gram entries}, K_D\text{ and linear tests})
                   &\le 2q^{1-g-n^2-b}.
\end{aligned}
\tag{3}
$$
In particular this does not require independence of the quadratic tests.

Use Fourier inversion with any nontrivial additive character of $k$. The absolute bias of a quadratic phase with an arbitrary linear term is at most $q^{-w/2}$ when its polar rank is $w$. Indeed square the modulus, change variables to a difference and an original variable, and average the latter. The difference must lie in the polar radical by character orthogonality. This argument also applies in characteristic two.

For the second estimate, separate frequencies with $t+v>0$ in (2). There are at most $q^{1+2nt+2nv}$ choices for each $t,v$, by choosing the scalar and using rank factorizations. Including $q^b$ linear frequencies, their total absolute bias is at most
$$
          \sum_{t+v>0} q^{1+b+2n(t+v)+n-c_3 n^2(t+v)/2}
              =q^{-\Omega(n^2)} .
$$
The at most $q$ remaining quadratic frequencies can be bounded one at a time by summing their linear frequencies first. This inserts $q^b$ times the indicator of the prescribed linear event, whose mean is one. Dividing by $q^{g+n^2+b}$ proves the claim. For the first estimate use just (1) with its rank bound. Only one zero quadratic frequency occurs. The power of $q$ lost for the scalar frequency in the second estimate is harmless and allows relations such as $\operatorname{tr}K_D=\operatorname{tr}(D G)$.

## 4. The regular branch

For a uniform $n$ by $n$ matrix $K_0$ and $h=\lfloor\sqrt n\rfloor$ one has
$$
 \Pr(\exists\,0\ne P\in k[t],\ \deg P<h,\ 
                   \operatorname{rank}P(K_0)\le 3h)
                 \le q^{-\Omega(n^{3/2})}.
                 \tag{4}
$$
Indeed the kernel would be invariant of dimension $s\ge n-3h$, with minimal polynomial of degree at most $h$ on this subspace. There are at most $4q^{s(n-s)}$ subspaces from the Gaussian coefficient formula, and invariance of a fixed one costs $s(n-s)$ equations. Given invariance, the restriction is uniform. Expose Krylov sequences from vectors outside the invariant span so far, stopping each sequence on first dependence modulo that span. For a small minimal polynomial each of the first $\lfloor s/(2h)\rfloor$ sequences must stop within $h$ applications. Each new application has uniform image because its argument is independent of all previously tested arguments. Up to the indicated cap, dependence has conditional probability at most $q^{-s/2}$ per application. Thus the probability for the restriction is at most $(h q^{-s/2})^{\lfloor s/(2h)\rfloor}$, proving (4) after summation.

For fixed $K_0$ outside the exceptional set of (4), the $hn$ coordinates of
$$
                 y\longmapsto\operatorname{tr}(K_0^j L_y),
                 \qquad 0\le j<h,
$$
are independent linear forms on the full multiplication space. A relation would give vectors $y_j$ such that
$$
             \sum_j C(y_j,K_0^j z)=0
$$
for every $z$ and every scalar form $C$ of the given symmetry, by varying the product by $z C$. For any functional $\sigma$ and any functional $\lambda$ annihilating $Y=\langle y_j\rangle$, choose $C=\sigma\otimes\lambda\pm\lambda\otimes\sigma$ with the appropriate sign. This forces $\sum_j\sigma(y_j)K_0^j$ to have image in $Y$. A nontrivial relation permits a nonzero polynomial of rank at most $h$, contradicting the choice of $K_0$. In particular the last $h-1$ covectors give $(h-1)n$ independent linear tests after prescribing the first one, $\tau$.

We can now specify candidate values of $G$ and $K$ before testing. For each of at most $q^g$ regular choices $G_0$, set $D=G_0^{-1}$ in (3), and for each of $q^{n^2}$ possible $K_0$ require $K_D=K_0$. Exceptional $K_0$ in (4) contribute at most $2q\cdot q^{-\Omega(n^{3/2})}$ by (3) with $b=0$. For all other choices, the absence of a nonzero covector requires the last $(h-1)n$ linear tests to vanish, costing in total at most $2q^{1-(h-1)n}$ by (3). This proves the desired regular-branch bound. The order of specification matters here because $G$ determines $D$ and $K$ determines the linear tests.

## 5. Singular forms and mixed traces

For any $j\ge1$, (3) and the Gaussian subspace count show
$$
           \Pr(r\ge j)\le8q^{-j(j+\epsilon)/2},\qquad
           \epsilon=\begin{cases}1&\operatorname{char} k\ne2,\\ -1&\operatorname{char} k=2.\end{cases}
           \tag{5}
$$
For a fixed $j$-space in a symmetric form the first $j$ rows in an adapted basis impose $jn-\binom j2$ tests. In characteristic two the fixed diagonal leaves variations by alternating forms, and these rows impose $jn-\binom{j+1}2$ free tests or an inconsistency. There are at most $4q^{j(n-j)}$ choices of the space.

Fix an ordered independent $r$-tuple $e_1,\ldots,e_r$ and an adapted basis. Assume $1\le r\le 4H$, where
$$
 H=\left\lfloor(\log_2 n /10^6)^{1/3}\right\rfloor .
$$
All arguments with this parameter concern sufficiently large $n$. Write $A_i=L_{e_i}$. For $r\ge2$ use the alternating matrix polynomial
$$
             S=\sum_{\sigma\in\mathfrak S_r}
                  \operatorname{sgn}(\sigma) A_{\sigma(1)}\cdots A_{\sigma(r)}
$$
and covectors on the marked span defined by
$$
             \eta_j(x)=\operatorname{tr}(S^j L_x),
                    \qquad 2\le j\le 1+J,\qquad
             J=100H r .
$$
These expressions have degree at most $r(1+J)+1$ in the $A_i$. For $r=1$ instead use the traces of $A_1^d$ in $50H$ disjoint pairs of exponents $d\ge3$. In odd characteristic use pairs of consecutive integers both prime to the characteristic, choosing one such pair in each block of four consecutive integers beginning at 3. In characteristic two use consecutive odd exponents in disjoint pairs starting at 3. The exponents in each pair are coprime and at most $204H$.

**Joint estimate.** For any prescribed values of these statistics, numbering $b=rJ$ when $r\ge2$ and $b=100H$ for $r=1$, the probability that they occur **and** the marked span lies in the radical of $G$ is at most
$$
            2q^{-b-r(n-r)-g_r}+q^{-\Omega(n^2)},
                \tag{6}
$$
where $g_r=r(r+1)/2$ in odd characteristic and $r(r-1)/2$ otherwise. All probabilities condition on the fixed trace functional. No assumption about independence of a radical chosen after seeing the array is made.

To prove this, first expose the $A_i$. Conditional on their first $r$ columns, all remaining columns of these matrices are unrestricted independent uniform vectors before imposing the trace. This is because each input position with exactly one marked coordinate belongs to a unique marked slice. The rest of $\tau$ on the complementary space $W$ of dimension $n-r$ can always be corrected by variations on $W\times W$ as in §3. Thus imposing $\tau$ biases this exposure only by prescribing the $r$ matrix traces. For the internal radical conditions prescribe also the $g_r$ free Gram entries $\operatorname{tr}(A_i A_j)$ with both indices marked. Any forced diagonal incompatibility makes the event impossible.

We claim that before prescribing the matrix traces and conditional on any first columns, all these statistics, internal Gram entries and matrix traces are jointly pointwise uniform up to a factor two. In a nontrivial Fourier test take a highest-degree trace word with nonzero coefficient in the following cyclic sense. Linear traces are direct. The quadratic traces on distinct letters have a single cyclic class, and a square trace is used only in odd characteristic. For $r=1$ the top power is prime to the characteristic. For $r\ge2$, in $\eta_j(e_i)$ choose a term where the first permutation begins with $i$ and the last permutation ends with $i$. This is possible because $j\ge2$. In the cyclic word the extra letter $i$ is now the center of three consecutive $i$'s. Any decomposition into permutation blocks of length $r$ and one extra letter must use the middle of those three as the extra letter. Otherwise two consecutive block boundaries would be needed, or the first or last block would contain repeated letters. Thus this term occurs exactly once up to cyclic rotation, with coefficient $1$ or $-1$. Its counts $j+1$ for letter $i$ and $j$ for every other letter also exclude a nontrivial period and distinguish it from all other covectors or coordinates of this degree.

Here is an explicit bias bound. If the top degree $d=1$, averaging gives zero. Otherwise allocate $d$ disjoint index sets of width $w=\lfloor(n-r)/d\rfloor$ in $W$ and take $d$ mixed additive differences, one in each directed block around a cycle of these sets, in the matrix letter given by the chosen word at that position. These are legitimate independent variation directions because all blocks lie in the unrestricted columns. Cauchy–Schwarz on cosets of a variation subspace bounds the square of the absolute bias by the average character of the corresponding difference. Iterate on the original variables with the earlier increments held as extra variables and apply Cauchy–Schwarz also over those increments. Thus the original bias raised to $2^d$ is bounded by the final average. Formal expansion of a degree $d$ polynomial requires each increment exactly once. The blocks are disjoint and force cyclic ordering. This leaves the trace of a product of $d$ independent uniform $w$ by $w$ increments times a nonzero coefficient. For the permutation words the coefficient is nonzero by the unique decomposition and lack of period above. For a single pure power the rotation multiplicity is $d$, nonzero by the exponent choice.

Averaging the first increment gives the probability that the remaining product vanishes. This requires one of the $d-1$ matrices to have corank at least $w/(d-1)$ by the rank inequality for products, so the bias before taking the root is at most $4d q^{-w^2/(d-1)^2}$. Since $d\le\max(204H,4H(1+400H^2)+1)$, for large $n$ the original bias is at most $q^{-n^{3/2}}$. This beats the $q^{b+r+g_r}$ Fourier tests, since $b+r+g_r=O(H^3)$. The pointwise claim follows by Fourier inversion. Prescribing just the individual traces costs exactly $q^{-r}$ before conditioning. Hence the internal tests and statistics have conditional probability at most $2q^{-g_r-b}$.

It remains to impose $G(e_i,W)=0$ after this exposure. With probability $1-q^{-\Omega(n^2)}$ every nontrivial linear combination of $I,A_1,\ldots,A_r$ has rank greater than $2r+1$. A combination involving a marked matrix has uniform remaining columns before the $r$ trace tests, giving the claim by rank factorization and a union bound. A nonzero scalar always suffices. For any remaining exposure, variations on $W\times W$ attain all joint variations of $\tau|_W$ and $G(e_i,-)|_W$. Indeed a relation would be given by $y_0,\ldots,y_r\in W$ with
$$
                \sum_{i=0}^r C(y_i,\pi A_i z)=0,
$$
where $A_0=I$, $\pi$ is projection along the marked span, $z$ is arbitrary in $V$ and $C$ is any scalar form on $W$ of the chosen symmetry. As in §4 a nonzero relation supplies a nonzero combination of the matrices with image contained in the marked span plus the span of the $y_i$, contradicting the rank bound. Thus even given the prescribed trace the cross tests cost $r(n-r)$ independent equations. The exceptional exposures were charged unconditionally on the internal tests and statistics. This proves (6).

## 6. Resolving small radicals without scalar enumeration

If $1\le r\le 4H$, take any ordered basis of the radical $U$ and compute the statistics of §5. On changing that basis by an invertible matrix $Q$ on the right, $S$ scales by $\det Q$ by multilinearity and alternation, including characteristic two. Thus $\eta_j$ as an abstract covector scales by $(\det Q)^j$.

For $r\ge2$, use the first $J/2$ covectors in order to select the first $r-1$ independent ones. In the remaining half take successive disjoint pairs $(\eta_j,\eta_{j+1})$, requiring both covectors to lie outside the span of the selected $r-1$. If either selection fails, revert to full radical enumeration. For the first passing pair let $\Delta_j,\Delta_{j+1}$ be the determinants of the selected rows followed respectively by $\eta_j,\eta_{j+1}$, evaluated in the chosen basis of $U$. The ratio $z=\Delta_{j+1}/\Delta_j$ scales by $\det Q$, since the common rows and the determinant of the basis change cancel. Dividing each chosen covector $\eta_i$ by $z^i$ therefore gives an intrinsic ordered dual basis, using $\eta_j$ as the last row. Take the first primal basis vector as a mark. All these choices commute with transport by any algebra isomorphism.

For $r=1$, take the first pair of exponents $(d,e)$ with both traces nonzero. Compute fixed integers $s,t$ with $ds+et=1$. Divide the basis vector by
$$
                       \operatorname{tr}(A_1^d)^s\operatorname{tr}(A_1^e)^t
$$
to remove its arbitrary scaling. On failure enumerate the full radical as before. Computing $S$ by permutation enumeration has polynomial cost in $n$ because $r\le4H$, and even $r!\le n$ for sufficiently large $n$. The same holds for the remaining linear algebra and all powers. No factoring is required.

Under independent uniform values of the $b$ statistics, the failure fraction is at most $q^{-3Hr}$ for large $n$. For $r\ge2$ the probability the first half does not span even $r-1$ dimensions is bounded by $q^{r-J/2}$ by testing all nonzero annihilators. Once $r-1$ rows are selected, a disjoint pair fails with probability $1-(1-1/q)^2\le q^{-1/4}$ for $q\ge2$, independently over the last $J/4$ pairs. For $r=1$ apply the same pair bound to $50H$ independent pairs.

Apply (6) to the failing assignments and sum over a single fixed basis for each of at most $4q^{r(n-r)}$ possible radical spaces. The rank tests, ordering choices and success are independent of the chosen basis, and can be counted in the originally drawn presentation. Hence
$$
 \Pr(\dim\ker G=r,\ \text{normalization fails})
             \le 8q^{-g_r-3Hr}+q^{-\Omega(n^2)}
                \qquad(1\le r\le4H).
                \tag{7}
$$
In summing the exceptional term the exponent loss is at most $b+r(n-r)+O(1)=o(n^2)$. For $r>4H$ enumerate the entire nonzero radical immediately.

## 7. Completion, moments and a tail bound

For each candidate vector use the polynomial-time marked-basis test of [the marked-vector proof, §§2–4](AlgebraReview.md). Precisely, use the ordered family of traces $\operatorname{tr}(L_x^iL_y)$ at the candidate mark $x$, select a form whose radical is separated by those traces, and generate from the canonically recovered block. That result gives failure probability at most $q^{-\Omega(n^{4/3})}$ simultaneously over all nonzero marks. Conditioning on any one prescribed trace costs a factor at most $q^n$, which preserves the exponent. The same observation applies to the generation estimate (3) of that proof. The fixed-trace conditional application is to the commutative or alternating law, after the initial reduction if needed.

For canonization minimize the ordered table and marked-vector coordinates over the successful marks, retaining an actual realizing basis. Include the original table for a reduction from unrestricted products. For listing choose a single successful source mark and compare it to the target marks by the same polynomial-time test. Each equality of marked records supplies a unique map by matching bases, and a genuine isomorphism determines a unique image of the fixed source mark. On a target never run completion at an individual mark. If the source has no mark or no successful mark, use the exhaustive completion of [the marked-vector proof, §5](AlgebraReview.md) once. It scans generating tuples beginning at length 32. By (4) and the regular-branch argument, and by the simultaneous marked guarantee, this occurs with probability at most $q^{-\Omega(n^{4/3})}$ in any presentation. The cited bound $q^{-\Omega(d n^2)}$ for needing a tuple longer than $d\ge32$ then pays for every later scan. More explicitly, up to a common polynomial the $p$-norm contributed by completion is bounded by
$$
     q^{32n-\Omega(n^{4/3})/p}
          + \sum_{d=32}^{n-1} q^{(d+1)n-\Omega(d n^2)/p},
$$
bounded for $1\le p\le c n^{1/3}$ with small enough $c$. All exceptional events bounding the costs are invariant or simultaneous over presentations. The exhaustive scans are streamed in polynomial space.

Outside completion the cost is polynomial times at most $1+q^r$ in the singular case. Equation (5) bounds its $p$-norm by $q^{O(p)}$ times a polynomial by completing the square. More strongly, for $p\le H$ the $p$th moment of the enumeration multiplier is bounded by an absolute constant. Indeed the successful normalization costs a single mark, and (7) and (5) give the remaining bound
$$
  \sum_{1\le r\le4H} q^{pr}
              (8q^{-g_r-3Hr}+q^{-\Omega(n^2)})
       + 8\sum_{r>4H} q^{pr-r(r-1)/2}=O(1).
$$
This proves both moment claims. For bounded dimensions the algorithm may simply enumerate all bases. The field-uniform bounds require the stated dimension threshold.

There is additionally one polynomial $P(n,\log q)$ such that for integers $s\ge0$ the same algorithm satisfies
$$
 \Pr(T_*>P(n,\log q)q^s)
       \le q^{-\Omega(n^{4/3})}
                    +q^{-\Omega((s+1)(s+1+H))}.
$$
Indeed outside completion only a full scan with $r>s$ can exceed the threshold. Sum (7) through $4H$ and (5) thereafter. This estimate also gives a polynomial-time capped algorithm with a recognizable source exception $q^{-\Omega(H)}$.

## 8. Additional structures and prescribed commutators

The algorithms still apply if the input carries additional ordered tensors on the same space, transformed by the same map with the appropriate duals. Take a fixed number of bounded tensor orders. The additional data may depend arbitrarily on the random product. Append the full auxiliary tensors in the recovered basis to each record before minimization or comparison. Their inclusion can only filter the candidate maps. This gives canonization of the enriched object under simultaneous basis changes, and inherited listing and moment bounds.

**Arbitrary commutator laws in odd characteristic.** Fix any alternating product $b$, and draw a multiplication $a$ uniformly subject to
$$
                       a(x,y)-a(y,x)=b(x,y).
$$
Then $a=c+b/2$ for a uniform commutative product $c$. Recover $c$ by symmetrization, and use the theorem on $c$ with $b$ as additional data. This works conditional on any trace of $a$, since it merely shifts the prescribed trace of $c$. It is uniform over the chosen $b$. One can even choose $b$ from an arbitrary distribution and then draw uniformly in its fiber. In particular, taking $b$ uniformly from Lie brackets yields the uniform law on all Lie-admissible multiplications, meaning those whose commutator satisfies the Jacobi identity. Each bracket has the same number of lifts. This is a statement about the full random multiplication. It gives no mean bound for comparing Lie brackets alone. The reverse construction with the symmetrization fixed and a free alternating part works by the same argument.

**Trilinear forms with an identified dual.** Supply any nondegenerate bilinear pairing $B$ and a uniform scalar trilinear form $F$, optionally alternating or symmetric in its first two inputs. The definition $B(a(x,y),z)=F(x,y,z)$ is a linear bijection with the corresponding product law. Retaining $B$ as additional data yields the theorem for simultaneous equivalences of $(F,B)$. In particular for identical pairings it lists exactly the elements of the isometry group acting diagonally and carrying one form onto the other. This works also for alternating pairings and in characteristic two. The resulting canonical representative is for the pair and its pairing matrix is allowed to change with the canonical basis.

## 9. Finite checks and scope

Over prime fields of orders two, three, five and seven, 400 sampled pairs of variations checked the polar rectangle of §2 with both input sign conventions. In 300 random tests of the determinant transformation law in radical dimensions two, three and four, 147 prescribed sublists also admitted the determinant-ratio normalization. In those cases the ordered normalized covectors agreed after an arbitrary basis change. Testing every cyclic starting position for the word used in §5 gave a unique decomposition in 741 cases, covering $2\le r\le20$ and $2\le j\le40$. These checks concern finite identities only.

The results here are for a single simultaneous change of basis. They leave open independent-mode tensor isomorphism. The proof is informal and needs independent review, particularly the joint polar rank in §2 and the cyclic word isolation in §5.

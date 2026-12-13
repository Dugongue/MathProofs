# Canonical bases at every marked vector and mean time for alternating algebras

**Research proof for review**

Let $V=k^n$ with $k=\mathbb F_q$ in standard coordinates. Use any of the following uniform laws on products $a(x,y)=xy$.

1. Arbitrary bilinear maps $V\times V\to V$.
2. Commutative bilinear maps.
3. Alternating bilinear maps, meaning $xx=0$ for all $x$, in every characteristic.

No unit, associativity or Jacobi identity is imposed. These are algebras with **one simultaneous change of basis**. In particular, the third law is distinct from a random alternating scalar trilinear form.

**Theorem A.** For all three laws there are deterministic, polynomial-workspace algorithms, exact on all inputs, for canonization with a realizing basis and for listing all transporters to any target, without repetition and with streamed output. For large $n$, uniformly over prime powers $q$,
$$
  \mathbb E_a T_*(a)\le \operatorname{poly}(n,\log q),\qquad
  T_*(a)=\max_{a'\simeq a,\,b} T(a',b).
$$
For canonization drop $b$. For arbitrary bilinear maps even $\|T_*\|_2$ has this bound. All claims are about sufficiently large $n$, with an absolute threshold. At fixed $q$ the mean bounds extend to bounded dimensions by changing constants.

The result for alternating products needs a separate idea. Every one-generated subalgebra of a nonzero vector is just a line. The successful single-generator argument in [the first note](Algebras.md) therefore cannot apply.

**Theorem B.** In all three laws there is a deterministic polynomial-time test at a marked nonzero vector $x$. On success it produces a basis equivariantly, so all marked transporters to any target are recovered in polynomial time. Except with probability $q^{-\Omega(n^{4/3})}$ it succeeds **at every nonzero vector simultaneously**, in every presentation. On this event every nonidentity automorphism acts without fixed nonzero vectors. A total algorithm including failures gives
$$
  \|T_{*,\mathrm{marked}}\|_p\le\operatorname{poly}(n,\log q)
              \qquad(1\le p\le c n^{1/3})
$$
for an absolute $c>0$, with the source mark and target mark also maximized before taking the norm. Here $\|X\|_p=(\mathbb E X^p)^{1/p}$.

Write $\tau(x)=\operatorname{tr}(L_x)$ for $L_xy=xy$. Conditional on $\tau\ne0$, the unmarked algorithms of Theorem A can be taken to satisfy
$$
  \|T_*\|_p\le q^{O(p)}\operatorname{poly}(n,\log q)
              \qquad(1\le p\le c n^{1/3}).
$$
The last estimate gives polynomial moments of every fixed order for fixed fields on the stated conditional distribution. The unconditional second-moment assertion in Theorem A uses both traces available in the unrestricted law.

## 1. Review of the single-generator proof

The mean theorem of [the first note](Algebras.md) covers two laws. Four checks matter.

* Varying $a$ by $hC$ for a vector $h$ and scalar bilinear form $C$ changes the trace by $C(-,h)$. To keep $B(x,y)=\tau(xy)$ fixed, take $h$ in $H=\ker\tau$ after fixing nonzero $\tau$. Even with symmetric $C$, a column is free. For a proper subalgebra candidate $U\ne H$ take $h\in H\setminus U$. Setting $C(U,U)=0$ still leaves that column free in a basis adapted to $U,h$. This verifies the trace correction without charging the constraints a second time. For $U=H$ one must use the unconditional $B(H,H)$ test as in that note.
* When $B$ is invertible, $B(x,-)=\tau$ has a unique solution. The union over $x\in H\setminus0$ gives at most $q^{-1}$ jointly with regularity, before dividing by the chance of regularity. This is precisely what is needed for the second family of subspaces in §3 there.
* In the eight-vector argument the mixed products involving lifts project to independent entries against a complement of the initial eight vectors. The squares are independent even in the ordinary symmetric square in characteristic two. For alternating products these squares all vanish, which is why that proof does not extend.
* The high-dimensional tail requires several independent annihilators even when the first covering subalgebra has codimension two. The witnesses in the first note can be chosen by repeatedly extending a dual list to a $d$-space. A new annihilator vanishes on the entire list, hence is independent of all its predecessors. The independence of the resulting output coordinates is unconditional for each fixed choice of subspaces and functionals. A union bound then permits the choices to depend on the product.

A small implementation point in that proof is to enumerate the two trace fibers directly by linear algebra, without scanning all vectors and filtering. The cost of an extra factor $q$ would matter for uniformity in the field. The proof below gives a second route to the first mean theorem.

## 2. A uniform generation estimate

For each $r$-tuple its generated subalgebra can be computed by retaining independent vectors in order and repeatedly scanning the ordered products of the list, appending independent results until the span stabilizes. Use snapshots for each pass. On generation this provides an equivariant ordered basis. All these operations have polynomial cost.

We first prove a counting statement for **disjoint blocks of input vectors**. Fix an ordered independent list of $l$ vectors divided into $h$ blocks of $r$ vectors, so $l=hr\le n$, and $r\ge16$. Write $E_i$ for the span in block $i$. The probability that all these blocks generate subalgebras of dimensions at most $n/10$ is at most
$$
                   q^{-lrn/10}
                   \tag{1}
$$
for sufficiently large $n$. To see this fix candidate subalgebras $U_i\supset E_i$ of dimensions $s_i$ in this range. There are at most $4q^{(s_i-r)(n-s_i)}$ choices for each by the Gaussian coefficient estimate. In the input tensor space of the relevant law the products of $E_i$ with $U_i$ span a space of dimension at least
$$
 r s_i-r(r+1)/2\ \ge\ (r-1)s_i/2.
$$
This is the count in the exterior square by extending a basis. The symmetric square and unrestricted tensor product have at least as many positions.

In coordinates extending the initial list, each coordinate position belongs to the supports of at most two of the block spaces, since it has only two input indices. The dimension of their sum is therefore at least half the sum of their dimensions. Indeed choose coordinate positions giving an injective projection on the sum with as many positions as its dimension, by elimination. Each block must occupy at least its own dimension in this projection, and each position can serve at most two blocks. Select independent input products spanning the sum from the individual blocks. Each selected product has a specified block, and its output must lie in the corresponding $U_i$. Since the multiplication is a uniform linear map on the relevant input space, these outputs are independent. The resulting saving after space choices, apart from factors $4^h$, is at least
$$
       \left(\frac{9(r-1)}{40}-1\right)n\sum_i s_i.
$$
This exceeds $lrn/10$ with room for all dimension choices and constants, proving (1).

For any $s$ between $n/10$ and $n-1$, the probability of a proper $s$-dimensional subalgebra is at most
$$
                 4q^{-s(s-3)(n-s)/2}
                 \tag{2}
$$
using the exterior-square count and then summing over subspaces. Summing gives $q^{-\Omega(n^2)}$, or $q^{-\Omega(n^3)}$ if also $s\le9n/10$.

Take $k_0=\lfloor n^{2/3}\rfloor$ and $r=64$. Put $l=64\lfloor k_0/128\rfloor$. With failure probability $q^{-\Omega(n k_0)}$, **every ordered independent list of length $l$** has a generating block of length 64 among its consecutive disjoint blocks. Indeed exclude (2) once, then apply (1) and sum over at most $q^{ln}$ lists. This also applies to the first $l$ vectors of any longer independent list chosen after seeing the product.

**Very long generator lists.** Uniformly for $32\le d<n$, the probability that no ordered $d$-tuple generates is
$$
                   P_d\le q^{-\Omega(d n^2)} .
                   \tag{3}
$$
Set $r=\lfloor d/2\rfloor$. If every $r$-tuple generates a subalgebra of dimension at most $n/10$, use (1) on the initial $r\lfloor n/r\rfloor\ge n/2$ coordinate vectors in blocks of size $r$. Apply (2) to exclude dimensions between $n/10$ and $9n/10$. Otherwise an $r$-tuple generates a space of dimension greater than $9n/10$. Under the failure event every extension by at most $d-r$ vectors generates a proper subalgebra of codimension at most $n/10$.

Consequently there exist $d-r$ subalgebras of these small codimensions with independent annihilating functionals. Given fewer than $d-r$ previous choices, extend the original tuple by vectors dual to the chosen functionals. A nonzero annihilator of the resulting subalgebra is new. For each subalgebra and functional the number of possibilities is at most $4n q^{n^2/10+n}$. For fixed choices the independent output coordinates must vanish on the corresponding input squares, each imposing at least $\binom{\lfloor9n/10\rfloor}{2}$ conditions. Summation proves (3). No union over initial tuples is needed since the resulting witnesses no longer involve those tuples.

## 3. Traces at a mark give many covectors

Fix $x\in V\setminus0$ and set $L=L_x$. For $0\le j<k_0$ form the intrinsic covectors
$$
              \alpha_j(y)=\operatorname{tr}(L^j L_y).
$$
Let $A$ be their span. We will prove that the following requirements hold simultaneously at every $x$, except with probability $q^{-\Omega(n^{4/3})}$.

1. $\dim A\ge 3k_0/4$.
2. Some $\beta$ among the $\alpha_j$ gives a form $B_\beta(v,w)=\beta(vw)$ whose left radical $R_\beta$ satisfies $R_\beta\cap A^\perp=0$, where $A^\perp=\bigcap_{\alpha\in A}\ker\alpha$ in $V$.

Both requirements can be tested by linear algebra. Only these two tests and the generation test are used by the algorithm.

**A polynomial rank bound.** Outside a set of probability $q^{-\Omega(n^{4/3})}$ at a fixed mark,
$$
 \dim\ker L < k_0/8,\qquad
 \operatorname{rank}P(L)>3k_0
 \quad(0\ne P\in k[t],\ \deg P<k_0).
 \tag{4}
$$
Here and below estimates are for sufficiently large $n$. In the first two laws $L$ is a uniform endomorphism. In the alternating law it is uniform subject to $Lx=0$, so bounding probabilities in the unrestricted law costs a factor at most $q^n$. The nullity estimate follows from $\Pr(\dim\ker L\ge u)\le4q^{-u^2}$. A violation of the rank requirement supplies an invariant subspace of dimension $s\ge n-3k_0$, namely $\ker P(L)$, with minimal polynomial of degree at most $k_0$. There are at most $4q^{s(n-s)}$ choices, and a fixed choice is invariant with probability $q^{-s(n-s)}$. Conditional on invariance its restriction is uniform.

For a uniform endomorphism on dimension $s$, expose successive sequences $v,Lv,L^2v,\ldots$ modulo the invariant span already exposed, choosing each start outside that span. Stop a sequence on first dependence modulo the span. If the minimal polynomial has degree at most $k_0$, each sequence must stop within $k_0$ applications. For the first $\lfloor s/(2k_0)\rfloor$ such sequences, at every fresh application the vector at which the map is evaluated is independent of its previously tested arguments. Its image is conditionally uniform. The probability of dependence in one sequence is at most $k_0 q^{-s/2}$ as long as all earlier sequences stopped within the limit. Thus the total probability is at most
$$
     (k_0 q^{-s/2})^{\lfloor s/(2k_0)\rfloor}
             =q^{-\Omega(n^2/k_0)}.
$$
This proves (4) by summing over $s$. It avoids counting individual polynomials.

**Conditional uniformity.** Fix $L$ satisfying (4) and a complement $W$ to $kx$, with projection $\pi:V\to W$. The values of the multiplication on $W\times W$ are free before the trace tests. In the nonsymmetric law also fix the remaining products with $x$ in the second argument. For any subspace $D\le V$ of codimension at most $k_0$, varying just the free outputs on $W\times W$ in $D$ attains all variations of
$$
                       (\alpha_j|_W)_{j<k_0}.
                       \tag{5}
$$
Indeed, a relation would be given by $y_j\in W$ with $\sum_j\delta\alpha_j(y_j)=0$ under all such variations. Use variations $z C$ where $z\in D$ and $C$ is a scalar form on $W$ of the requisite symmetry, extended by zero on $x$. This gives
$$
              \sum_j C(y_j,\pi L^j z)=0
              \quad\text{for every }z\in D,C.
$$
For $Y=\langle y_j\rangle$, take any functional $\lambda$ on $W$ annihilating $Y$ and any functional $\sigma$ on $W$. Use the form $\sigma\otimes\lambda$ in the unrestricted law, its symmetrization in the symmetric law and its antisymmetrization in the alternating law. Only the first term survives in all cases, including characteristic two. Thus
$$
          \left(\sum_j\sigma(y_j)L^j\right)D\ \subseteq\ Y+kx .
$$
Any nonzero relation allows a $\sigma$ giving a nonzero formal polynomial. Its rank on $V$ would be at most $2k_0+1$, contradicting (4). This proves (5).

Taking $D=V$ shows that the $k_0$ restricted covectors are independent uniform draws in $W^*$. The chance their rank is below $3k_0/4$ is $q^{-\Omega(n k_0)}$ by counting relation spaces. The values $\alpha_j(x)=\operatorname{tr}(L^{j+1})$ are already determined.

Now condition on all the $\alpha_j$ as well as $L$ and the previously fixed products. Whenever $\beta_1,\ldots,\beta_h$ are independent members of $A$ chosen from the data exposed so far, the forms $B_{\beta_i}|_{W\times W}$ are independent uniform forms of the prescribed type. Before conditioning on (5) this follows by independence of output coordinates. Prescribing those forms leaves variations in $D=\bigcap_i\ker\beta_i$, and by (5) all trace corrections are still attainable. The fibers of a surjective linear map have equal size, proving the assertion even for data-dependent choices fixed by this conditioning.

## 4. Removing the ambiguity of a radical

Choose at least $\lfloor k_0/2\rfloor$ independent $\beta_i$ from the $\alpha_j$ with $\beta_i L\ne0$. This is possible by (4) and the dimension bound on $A$, since the space of functionals killing $L$ has dimension below $k_0/8$. For such a $\beta$, $B_\beta(x,-)=\beta L\ne0$. Any nonzero $v\in A^\perp$ in the left radical must therefore have nonzero projection to $W$. Given the exposed data in §3, $B_\beta(v,-)|_W$ is a fixed translate of a uniform row on $W$, or in the alternating law of a uniform row annihilating $\pi v$. In all cases it vanishes with probability at most $q^{-(n-2)}$. Summing over $v\in A^\perp$ gives a failure bound $q^{2-\dim A}$ for this test using only columns in $W$ and excluding $v\in kx$.

These enlarged failure events for different $\beta_i$ are independent by the last paragraph of §3. Hence the chance of no satisfactory $\beta$ is $q^{-\Omega(k_0^2)}$. Combining all bounds and summing over fewer than $q^n$ marks proves the two simultaneous requirements.

For the algorithm take the first satisfactory $\beta$ and the first independent covectors in the list as an ordered basis of $A$. Define
$$
 U=\{v\in V:B_\beta(v,-)\in A\}.
$$
This space has dimension at least $\dim A$ by rank-nullity. Its map into $k^{\dim A+k_0}$ given by the coordinates of $B_\beta(v,-)$ in the ordered basis of $A$ followed by $(\alpha_j(v))_j$ is injective by the radical test. Take the reduced row echelon basis of the image and pull it back uniquely. The result is an equivariant ordered basis of $U$. Apply the consecutive-block test of §2 and take the first generating block, closing it under multiplication in order. This gives the claimed canonical basis of $V$ at $x$.

Every selection in this fast test is intrinsic to $(a,x)$. Thus passing the test on one side forces passage on any isomorphic marked object. Records consist of the table and the coordinates of the mark in this basis. An equality yields exactly one marked isomorphism, found by matching bases. This proves the high-probability part of Theorem B. In particular the automorphism group on this event has order dividing $q^n-1$ by its free action on the nonzero vectors.

## 5. Marked or unmarked completion

When a prescribed fast procedure fails on the source, try all ordered tuples of lengths $32,33,\ldots,n$ until there is a generating tuple. A canonical representative is obtained by taking the least record at the first successful length, including the coordinates of the mark if given. The tuple coordinates can also be included as a tie breaker. To list maps choose a single generating tuple on the source, enumerate tuples of the matching length in the target, and compare the records including tuple coordinates. Matched bases give the unique map on the chosen tuple, and every transporter is found exactly once. This works for arbitrary targets, including targets on which finding any generating tuple might be costly. Retain only the current candidate and best record in memory. For $n<32$ enumerate ordered bases.

If the initial failure probability, including the maximum over presentations and any marks, is at most $q^{-\gamma n^{4/3}}$, this completion has polynomial running-time norm up to $p\le c n^{1/3}$. Indeed the first scan contributes at most
$$
            q^{32n-\gamma n^{4/3}/p}\operatorname{poly}(n,\log q)
$$
to that norm. Reaching the scan of length $d+1$ requires the event in (3). Its contribution is bounded by
$$
            q^{(d+1)n-\Omega(d n^2)/p}\operatorname{poly}(n,\log q).
$$
Sum the norms, reducing $c>0$ once for the first scan. The same reasoning permits conditioning on an event of probability at least $1/2$. Together with §4 this proves Theorem B.

## 6. Discarding the mark

Use $\tau=\alpha_0$ and put $B(v,w)=\tau(vw)$. The trace is uniform in all three laws. For a fixed direction $h\ne0$ the trace corrections $C(-,h)$ in the alternating law fill the hyperplane annihilating $h$. Two independent $h$ therefore suffice even in this law. Given $\tau\ne0$, choosing both directions in $\ker\tau$ makes the trace corrections independent of the specified $B$, exactly as in §1. Thus $B$ is uniform of the relevant symmetry type given $\tau\ne0$ and its actual value.

If $\tau=0$, take every nonzero vector as a candidate mark. Otherwise let $R$ be the left radical of $B$, of dimension $u$.

* For $u=0$ take the unique $x$ with $B(x,-)=\tau$.
* For $u>0$ and $\tau|_R\ne0$ take the affine fiber $x\in R$, $\tau(x)=1$.
* For $u>0$ and $\tau|_R=0$ take all of $R\setminus0$.

Run the marked fast test on this family. If some mark succeeds, take the least successful record for canonization. For listing fix a single successful source mark, require agreement of the family type and dimension, and scan the corresponding target family. Each map determines exactly one target mark. The polynomial test on a target mark never invokes completion. Only if **no** mark succeeds on the source use the unmarked completion of §5. The family is intrinsic. The maximum probability of any such failure is covered by the simultaneous test of §§2–4.

For $B$ of the three types the rank count gives
$$
    \Pr(u\ge j\mid \tau)\le 4q^{-b(j)},\qquad
      b(j)=j^2,\quad j(j+1)/2,\quad j(j-1)/2
$$
respectively for any specified nonzero $\tau$. Indeed killing a fixed $j$-space by left contraction costs $jn$, $jn-\binom j2$ or $jn-\binom{j+1}2$ independent coordinates. Conditional on $u$ the radical is uniform by congruence invariance, and $\Pr(R\subseteq\ker\tau\mid u,\tau)\le q^{-u}$ for $u>0$ by exposing a random ordered basis. Thus for nonzero trace the expected candidate count is at most
$$
       1+4\sum_{u\ge1} q^{-u(u-1)/2}(q^{u-1}+1)=O(1).
$$
In the alternating case the normalization at $u=2$ saves an essential factor $q$ for varying fields. At trace zero the cost of $q^n$ marks is paid by probability $q^{-n}$. For higher conditional moments bounding the list size by $q^u$ and completing the square gives a norm at most $q^{O(p)}$. Theorem A's mean claim and the conditional moment bound follow, including the completion costs.

**Second moment in the unrestricted law.** In this law use the right trace $\rho(x)=\operatorname{tr}(y\mapsto yx)$ if $\tau=0$. These traces are jointly uniform. In basis coordinates $a_{ij}^{h}$ vary the entries $a_{ij}^{j}$ with $j\ne i$ for each left trace coordinate and $a_{ji}^{j}$ for each right trace coordinate independently. Thus the double-zero case costs $q^{-2n}$. For either trace considered on its own the second moment of its candidate count on the nonzero stratum, weighted by that stratum, is bounded by
$$
          1+4\sum_{u\ge1} q^{2u-u^2}=O(1).
$$
The right-trace statement follows by reversing products, using its corresponding left radical in the reversed product. For the right-trace contribution drop the further restriction that the left trace vanished. The marked test is still run on the original product. This proves the unconditional second-moment bound.

All candidate families are enumerated directly in their affine coordinates. All tests and closure steps use only finite-field arithmetic, elimination and polynomial-length records. Polynomial workspace suffices even on the last branch. $\square$

**Several ordered products.** Give $V$ an ordered list of $t$ multiplications of any of the three types, all compared by the same linear map. The first mean bound remains valid if just one specified product is uniform. The others may be chosen arbitrarily after seeing it. Use that product throughout, appending the complete ordered list of tables in each constructed basis to the record. Now suppose $h\le t$ specified products are independent and uniform, possibly of different types. For $h\le c n^{1/3}$ one obtains the unconditioned estimate
$$
                        \|T_*\|_h\le \operatorname{poly}(n,t,\log q)
$$
with absolute constants. Indeed compute the marked-family size $N_i$ for each of those $h$ products by §6, using just its left trace, and select the smallest, breaking ties by index. This is invariant and needs no enumeration of any of the families. On a target, require that the selected index, type and size agree. The scan contribution has bounded multiplier in $h$-norm by
$$
      \mathbb E(\min_i N_i)^h\le \mathbb E\prod_i N_i
                   =\prod_i\mathbb E N_i\le C^h
$$
with $C$ absolute. The simultaneous mark guarantee fails on the selected product with probability at most the sum of the $h$ failure probabilities. For completion use the first specified product as the source of generating tuples, keeping the full table list in the comparison. The estimate (3) for that product suffices without conditioning on selection. The same proof with $h$ capped at $\lfloor c n^{1/3}\rfloor$ handles longer lists. This result requires the products to be distinguished by their indices, with no additional linear change mixing those indices.

## 7. Limits and further implications

The same algorithm gives the marked result conditional on **every prescribed trace value**, including zero, since conditioning loses at most $q^n$ in the two exceptional estimates of §§2–5. There is also a deterministic polynomial-time source recognizer for each of the unmarked problems with failure probability $O(1/q)+q^{-\Omega(n^{4/3})}$. For example cap the candidate count at one, run the fast test and decline if the cap is exceeded or the mark fails. For the alternating law a regular form gives one mark and a one-dimensional radical gives one unless the trace vanishes on it. Higher radical dimensions cost $O(1/q)$. At fixed field size a cap polynomial in $n$ gives a superpolynomially small rejection probability by the same quadratic tail.

For a **single unmarked** alternating or commutative law the unconditional higher-moment problem remains. The probability $q^{-n}$ of a vanishing trace pays for an exhaustive scan of nonzero vectors only in the first moment. The unrestricted second moment uses the additional trace. No reduction from ordinary independent-mode tensor isomorphism preserving these input laws is assumed.

**Finite checks.** Over the prime fields of orders two, three and five, 24 random products per law and field were tested in dimension 15 with three powers. All 216 instances passed both a direct rank check of the trace-correction map for $D=A^\perp$ and a change-of-basis check of the ordered basis of $U$ in §4. The smaller test parameters address the linear formulas alone. The proof is informal and the asymptotic estimates require independent review.

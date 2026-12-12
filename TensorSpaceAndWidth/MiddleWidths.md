# Exact deterministic comparison through the middle matrix-space dimensions

**Research draft.** Fix a finite field $k=\mathbb F_q$, put $N=n^2$, and write $V=M_n(k)$. For two subspaces of $V$ of dimension $m$, list all pairs of invertible matrices acting by $M\mapsto PMQ^{-1}$ that carry one space onto the other. Define $r=\min(m,N-m)$.

**Main bound.** Section 7 gives mean time $q^{r(N-r)/(2N)+O_q(n^{3/2})}$ by marking a subspace of the domain. This gives $q^{N/8+o(N)}$ at the midpoint. We first prove two estimates useful for smaller widths and for exact completion.

**Theorem 1.** A deterministic algorithm is correct on every input. For a uniform source and arbitrary target its mean bit cost, even taking the maximum over all basis presentations of the source and all targets before the expectation, is at most
$$
                    q^{r/2+O_q(n\log n)}
                    \qquad (2\le r\le N/2).
$$
In particular the exponent at the midpoint is $n^2/4+O_q(n\log n)$. For the one-dimensional or codimension-one case the same bound holds for decision and a witness. For explicit listing the endpoint $r=1$ can have much larger output.

**Theorem 2.** For trilinear forms on dimensions $n,n,m$ with three independent basis changes, deterministic total listing against an arbitrary target has the same mean bound with $r=m$ for $2\le m\le N/2$. The maximum over changes of bases of the uniform source is again inside the mean. For $N/2<m\le N$ deterministic total decision and one witness have the bound with $r=N-m$.

These are square-root exponents in the number of labels, with a subexponential overhead at middle dimensions. They leave a fixed-field $q^{o(m)}$ bound open when $m$ and $N-m$ are both proportional to $N$.

## 1. Strategy

We use [the deterministic collision lists and pointed comparison of Fixed Widths, §§1–2](../TensorThresholdsAndSearch/FixedWidths.md). Its many-probe estimate treats $n\ll m\ll n^2$. Near the midpoint, that estimate loses too much in counting the projections of many probes into the same matrix space. We retain their pairwise orthogonality equations and show that even after conditioning on these equations, generating the full algebra remains likely. We also handle noninjective pencils by reducing to their images.

Throughout §§2–4 assume
$$
                    10^6 n\le m\le N/2
$$
for sufficiently large $n$. The large constant is chosen for slack. Use the trace pairing $\langle X,Y\rangle=\operatorname{tr}(XY)$, a nondegenerate symmetric form in every characteristic. Let $J\in V$ be any fixed nonzero matrix and $S$ a uniform $m$-space through $J$. Write $H=S\cap S^\perp$ and $h=\dim H$.

**Pointed lemma.** Except with probability at most $q^{-20N}$, we have $h\le20n$ and the following procedure gives a generating pair for $V$ as a unital algebra. Take $K=4096$. For every matrix $C$ of rank at most $2K$, try every $X\in S$ with $C-X\in S^\perp$. Test all ordered pairs among the outputs.

With the cap enforced, the cost is $q^{O(n)}$ times a polynomial. The probes can be enumerated by factoring through dimension $2K$, each solution set is empty or a coset of $H$, and algebra generation takes only linear algebra. These choices commute with conjugation. The procedure uses no random bits.

## 2. Restricting the annihilators of the equations

Fix a space $\mathcal B$ of dimension $Kn$ in which every nonzero matrix has rank between $K+1$ and $2K$. For existence identify $k^n$ with $\mathbb F_{q^n}$, restrict the maps
$$
                    x\longmapsto \sum_{i=0}^{K-1} a_i x^{q^i}
$$
to a fixed $2K$-space, then extend by zero on a fixed complement. The coefficients vary independently in $\mathbb F_{q^n}$. A nonzero polynomial has at most $q^{K-1}$ roots, proving the rank and dimension claims. This space is used for counting only.

For a proper nonzero subspace $U\subset k^n$ of dimension $j$, write $R_U$ for the annihilator under the trace pairing of the matrices preserving $U$. In adapted coordinates $R_U$ is the single off-diagonal block of maps with image in $U$ killing $U$. Its dimension is $j(n-j)$ and all ranks are at most $\min(j,n-j)$.

Except with probability $q^{-32N+O(n)}$, simultaneously for every $U$ with $\min(j,n-j)\le K$,
$$
                       \dim((S+\mathcal B)\cap R_U)\le64 .
                       \tag{1}
$$
Indeed $R_U\cap\mathcal B=0$. A violation gives 65 independent matrices of rank at most $K$ in $S+\mathcal B$, independent modulo $\mathcal B$. Choose 64 still independent modulo $\mathcal B+kJ$. Subtracting a member of $\mathcal B$ from each, one gets 64 vectors in $S$ independent modulo $kJ$. There are only $q^{O(n)}$ choices for the low-rank matrices and the subtractions, by rank factorization and the dimension of $\mathcal B$. For any specified independent choices the containment probability is at most $4q^{-64(N-m)}$ by counting subspaces. This proves (1) without enumerating $U$.

## 3. Projected probes and residuals

Use the hull count of [Fixed Widths, §3](../TensorThresholdsAndSearch/FixedWidths.md), whose dimensional bounds use only the Gaussian coefficient estimate
$$
                 q^{v(u-v)}\le {u\brack v}_q\le4q^{v(u-v)}.
$$
For each possible totally isotropic $H$ orthogonal to $J$, put
$$
       L=N-2h,\qquad b=m-h,\qquad B=(kJ+H)/H,\qquad z=\dim B.
$$
The true quotient $S'=S/H$ is a nondegenerate $b$-space through $B$ in the nondegenerate $L$-space $H^\perp/H$. For upper bounds count the desired spaces relative to **all** $b$-spaces through $B$, including the degenerate ones. When summing these fractions over hull choices, the total weight at fixed $h,z$ is at most
$$
        16q^{h-h(h-1)/2}\quad(z=1),\qquad
        16q^{-m+h-(h-1)(h-2)/2}\quad(z=0).
$$
Indeed choose a basis of $H$ orthogonally in sequence, starting with $J$ when $z=0$, divide by the corresponding basis count, multiply by the number of $b$-spaces through $B$ and divide by the number of $m$-spaces through $J$. These weights sum to $O_q(1)$ and $h>20n$ costs at most $q^{-100N}$.

Given $H$ within the cap, choose $512n$ probes $C_i$ in $\mathcal B\cap H^\perp$ independent modulo $H+kJ$. At most $2h+1$ dimensions are lost from $\mathcal B$. Choose the probes before counting $S'$. In the quotient split each into
$$
                         c_i=x_i+y_i,\qquad
                          x_i\in S',\quad y_i\in(S')^\perp
$$
using nondegeneracy for the spaces being counted. We can discard at most $q^{-100N}$ of the denominator to ensure each list $x_i\bmod B$ and $y_i$ loses fewer than $64n$ dimensions from independence. For a loss of $e=64n$ in the first list, $(S')^\perp$ contains an $e$-space in $\langle c_i\rangle+B$ by subtracting the corresponding combinations in $B$. For the second list $S'$ contains an $e$-space in $\langle c_i\rangle$, disjoint from $B$. Counting the imposed spaces first, the total fraction is at most
$$
          16 q^{e(512n+1)}
                 \left(q^{-e(b-z)}+q^{-e(L-b)}\right).
$$
This gives the claim since $b-z\ge(10^6-21)n$ and $L-b\ge N/2-20n$.

Delete fewer than $128n$ indices so both lists are independent in the indicated senses. Of the original consecutive disjoint pairs at least $128n$ remain intact. Keep exactly $128n$ pairs and relabel the retained probes $1,\ldots,r'$ with $r'=256n$. This costs at most $2^{512n}$ choices. The $x_i$ are independent modulo $B$ and the $y_i$ are independent. Their spans together with $B$ are direct because $S'$ is nondegenerate.

## 4. Counting with all pairwise equations

Assume (1) and suppose that no generating pair is found. Lift each $x_i$ to $X_i\in H^\perp$ and put $Y_i=C_i-X_i$. Every lift of $x_i$ belongs to $S$ and $Y_i\in S^\perp$. Thus **every** choice of these lifts fails to give a generating pair. We count all choices and later divide by $q^{hr'}$.

Given a preceding lift list, necessary linear conditions on $X_i$ are
$$
  X_i\in H^\perp,\quad \langle C_i-X_i,J\rangle=0,\qquad
  \langle X_i,Y_j\rangle=\langle C_i-X_i,X_j\rangle=0
                   \quad(1\le j<i).
$$
The coefficient space is
$$
    F_i=H+kJ+\langle X_j,Y_j:j<i\rangle,\qquad
    f_i=\dim F_i=h+z+2(i-1)\le 533n .
$$
This follows by the directness in §3. In counting we continue only prefixes having the required dimension at the next step and satisfying $\dim(F_i\cap R_U)\le64$ for every $U$ covered by (1). Indeed $F_i\subseteq S+\mathcal B$ for every actual list. There are at most $q^{N-f_i}$ possible entries at step $i$.

**Pair cost.** For consecutive indices $i,i+1$ forming a retained pair, failure of generation reduces the product bound $q^{2N-f_i-f_{i+1}}$ by a factor of at most $q^{-n+O_q(\log n)}$. The second affine system may depend on the first entry, so we give the argument conditionally at each step.

For a fixed proper nonzero $U$ of dimension $j$, preserving $U$ imposes $j(n-j)-\dim(F_i\cap R_U)$ additional equations on the first matrix. For every admissible first matrix the same bound holds with $F_{i+1}$ for the second. Put $D_j=64$ for $\min(j,n-j)\le K$ and $D_j=533n$ otherwise. Summing over possible common $U$ gives relative factor at most
$$
                    4\sum_{j=1}^{n-1}q^{-j(n-j)+2D_j}
                          \le q^{-n+O_q(\log n)} .
$$
For the large subspaces use $j(n-j)\ge Kn/2$.

An irreducible pair that generates a proper algebra is still rarer. Its unrestricted count is at most $O_q(n)q^{2N-N/2}$ by [the field-centralizer count, §3](../TensorSearchAndDeterminants/AverageRecovery.md). Indeed the commutant contains a field of some degree $e\ge2$ dividing $n$. All copies of that field are conjugate, numbering at most $4q^{N-N/e}$, and the two matrices must lie in a centralizer of dimension $N/e$. Dividing this unrestricted count by the product bound still gives $q^{-N/2+O(n)}$. This proves the pair cost.

**Net exponent.** For fixed lifted outputs the quotient $S'$ contains $B$ and all $x_i$, and lies in the orthogonal complement of all $y_i$. Thus its number of choices is at most $4q^{(b-z-r')(L-r'-b)}$. Relative to the denominator of §3 this costs at most $4q^{-r'(L-z-r')}$. Including the lift division, the total fraction of failed lists for the retained indices is at most
$$
         4q^{\sum_{i=1}^{r'}(N-f_i)-hr'-r'(L-z-r')
                            -(r'/2)(n-O_q(\log n))}.
$$
The first three terms of the exponent sum to just $r'$ since $\sum_i f_i=r'(h+z)+r'(r'-1)$. The bound is at most $q^{-100N}$ for large $n$. In particular the quadratic loss in the number of probes has canceled. Summing over retained sets and the hull weights and adding the exceptions in §§2–3 proves the pointed lemma. $\square$

## 5. Records, exact comparison and mean cost

Continue with $10^6n\le m\le N/2$. Represent the source and target spaces by injective pencils $A,A':k^m\to V$. A transporter satisfies $PA(x)=A'(gx)Q$ for all $x$, with an invertible label map $g$ determined by the ambient pair.

Call a nonzero label $x$ eligible if $M=A(x)$ has corank at most eight. At each such label try every invertible $D$ with $\operatorname{rank}(D-M)\le8$, using rank factorization. At least one exists by filling the missing block in rank normal form. Apply the pointed procedure to
$$
                 S=D^{-1}A(k^m),\qquad J=D^{-1}M .
$$
For each generating pair use [the pointed record of Fixed Widths, §2](../TensorThresholdsAndSearch/FixedWidths.md). Build a word basis from the identity by keeping independent words in queue order and right multiplying retained words by both generators in order. Record the two right multiplication matrices, the coordinates of $J$, and a reduced row echelon basis for $S$, all in that basis. Retain the word basis and $D$ separately for reconstruction. Each label costs $q^{O(n)}$ time. The records at a single label can also be streamed in polynomial space, keeping for example just the least record and one occurrence if only a witness is desired.

Equal records identify an algebra isomorphism taking $S,J$ to their counterparts. It is conjugation by $Q$ unique up to scalar, found from the images of the matrix units as in the cited argument. With target completion $D'$ use $P=D'QD^{-1}$. Recover $g$ by linear algebra. This gives a transporter taking $x$ to the target label. Conversely every transporter carries each source occurrence to an equal record at $gx$, using $D'=PDQ^{-1}$ and conjugating the probes and outputs by $Q$. Thus matching all occurrences and restoring the simultaneous scalar on $P,Q$ recovers every transporter between successful pointed instances. Success is also unchanged on scaling $x$ by a nonzero element of $k$, by scaling $D$ along with $M$.

**Frequency of successful records.** For a fixed nonzero $x$, condition on $M$ and pencil injectivity. If eligible, fix one $D$ depending only on $M$. Then $S$ is uniform through $J$ because the other slices in a basis beginning at $x$ were independent uniform matrices before conditioning on injectivity. By the pointed lemma and a union bound the probability of any eligible point without a record is at most $q^{-19N}$. This event concerns all labels and all completions, so it is invariant under all changes of bases.

In particular, put $\gamma_q=\prod_{i\ge1}(1-q^{-i})>0$. Except with probability $q^{-m+O_q(1)}$, at least a fraction $\gamma_q/2$ of the projective points have records. Indeed before conditioning on injectivity, slices at chosen representatives of distinct projective points are pairwise independent uniform matrices and each is invertible with probability at least $\gamma_q$. Apply the variance bound to the fraction invertible, condition on injectivity at a bounded cost and use the preceding simultaneous guarantee. The result applies in every presentation of the source.

**Comparison.** Use the two deterministic lists of [Fixed Widths, §1](../TensorThresholdsAndSearch/FixedWidths.md), omitting zero and duplicates. Their sizes and construction time are bounded by
$$
      q^{m/2+O_q(n\log(2m/n)+\sqrt{m\log m})}
                  \le q^{m/2+O_q(n\log n)} .
$$
The construction there uses only $n\le m$ and sufficiently large $m$ for this estimate. For every $g$ and every polynomial function of degree at most $n$ nonzero somewhere, they contain corresponding labels $x,gx$ with nonzero value at $x$ if the function vanishes at zero.

Require at least one eligible source label on the first list and records at every such eligible label. If either check fails use the fallback below. Otherwise sort and match all records on eligible labels from the two lists, verify all maps and remove duplicates. An $(n-8)$-minor nonzero at the first eligible slice gives a polynomial as above. For each transporter, applying the list property to this minor finds a corresponding pair of eligible labels. The source label has a record and its transported occurrence appears on the target side, proving exactness.

Each source occurrence and actual transporter fix one target label, which has at most $q^{O(n)}$ occurrences. Thus the time including all matches fits the stated bound times one plus the source stabilizer size. This size has bounded mean. Indeed apply [the fixed-operator count of All Widths, §5](../FixedFormsWidthsAndMeasurements/AllWidths.md) to the tensor product operator $L$ acting by $M\mapsto PMQ^{-1}$. When at least one matrix is nonscalar, the codimension $b_0$ of the largest geometric eigenspace is at least $n$ by triangularizing the opposite invertible factor. The count after this step uses only $b_0,N,m$. For $b_0<N/2$ the probability of preservation is at most $q^{-mb_0/8+O(\log n)}$ by the two intersection bounds there. For $b_0\ge N/2$ it is at most $O_q(q^{-mN/4})$ if $m\le N/4$ by triangularizing the induced map on the space, and at most $q^{-m(N-m)+N^2/8+O(N)}$ otherwise by the similarity class count. Summation over at most $q^{2N}$ pairs is negligible. Scalar pairs contribute a constant.

**Fallback.** Failure of the first check implies there is no eligible label anywhere, by applying the list property to each minor with $g=I$. In particular all $m$ original independent uniform slices before conditioning have corank at least nine. Each costs at most $4q^{-81}$ by counting killed nine-spaces. Together with the simultaneous record estimate, the probability that some presentation needs fallback is at most $q^{-37m}$ after conditioning on injectivity.

Apply [the twelve-slice algorithm of Fixed Widths, §4](../TensorThresholdsAndSearch/FixedWidths.md). Minimize the size $Z$ of the simultaneous endomorphism space over twelve independent source labels. For each independent target tuple solve the linear intertwiner equations. Skip spaces of size different from $Z$, since an invertible solution would identify the spaces by composition. Enumerate the rest and verify all invertible pairs on the full spaces. The cost is at most $q^{12m} Z$ times a polynomial, including minimization. The cited second moment estimate gives $\mathbb E Z^2=O_q(1)$ by comparison with twelve independent uniform slices and conditioning on pencil injectivity at bounded cost. The estimate is independent of $m$. Cauchy–Schwarz now makes the mean fallback cost negligible. All controlling quantities are invariant under source equivalence, including the minimum $Z$.

**Remaining dimensions.** For $3\le m<10^6 n$ use [the three-slice bound of Fixed Widths, §5](../TensorThresholdsAndSearch/FixedWidths.md), of mean cost $q^{3m}$ times a polynomial. At $m=2$ apply the same procedure with two slices. The expected endomorphism space size is at most $q^{O_q(n)}$. In the notation of that argument, group endomorphism pairs $P,Q$ by similarity classes, let $z_P,z_Q$ be their centralizer dimensions and $D$ the dimension of $PM=MQ$. There are $q^{O(n)}$ class pairs, each with at most $q^{2N-z_P-z_Q+O(n)}$ matrix pairs. The probability for two independent uniform slices is $q^{-2(N-D)}$, and $2D\le z_P+z_Q$ by the Jordan block formula. Conditioning on linear independence again costs a bounded factor. Dimension one requires only matrix rank for decision and one witness. Dimension zero is trivial for these tasks. Finally if $m>N/2$ take annihilators in the coordinate pairing, converting the two ambient maps to inverse transposes. This gives a bijection of transporter lists and preserves uniformity. Exhaustive search suffices for bounded $n$. This proves Theorem 1. $\square$

## 6. Tensors with arbitrary pencil kernels

Write $l=\dim\ker A$, $t=m-l$. Reject a target of different pencil rank. Conditional on $t$ the image is a uniform $t$-space, and
$$
                 \Pr(\dim\ker A=l)\le4q^{-l(N-m+l)}
$$
by counting killed subspaces. Any image equivalence lifts to an invertible label map by matching kernel bases and lifts of image bases. All lifts can be tried in at most $q^{ml}$ choices since differences take values in the target kernel. The trilinear changes in the conventions of [Fixed Widths, §2](../TensorThresholdsAndSearch/FixedWidths.md) are $(Q,P^{-\mathsf T},g)$.

Suppose $2\le m\le N/2$. For $t\ge2$, Theorem 1 followed by listing lifts gives mean time at most
$$
              4q^{m/2+O_q(n\log n)}
                       \sum_{l\ge0} q^{-l(N-2m+l)} .
$$
The sum is bounded even at the midpoint.

For $t=1$ the mean cost to list the image equivalences alone is at most $q^{N+O_q(\log n)}$. Indeed a source generator of corank $j$ requires at most $q^{N+j^2}$ linear solutions for each possible target generator of equal rank. In rank normal form the equation $PM=M'Q$ has $(n-j)^2+2j(n-j)=N-j^2$ independent constraints. A uniform nonzero generator has corank $j$ with probability at most $O_q(q^{-j^2})$ by the killed-subspace bound, and rank is invariant under scaling. After multiplying by the probability of this pencil rank and the lift count the net exponent decreases by
$$
                  (m-1)(N-m-1)\ge N-3
$$
up to a constant factor in cost. For $t=0$ try all ambient pairs at cost at most $q^{2N}$ times a polynomial. The corresponding decrease is $m(N-m)\ge2N-4$. Thus even these two cases fit the claimed bound.

For $N/2<m\le N$ use only one witness on the image spaces and lift it once. The effective parameter $\min(t,N-t)$ is at most $N-m+l$, so the mean is at most
$$
               4q^{(N-m)/2+O_q(n\log n)}
                        \sum_{l\ge0} q^{l/2-l^2}.
$$
This proves Theorem 2, since all the estimates already allow the maximum over presentations and targets. $\square$

## 7. A smaller exponent by marking a subspace of the domain

**Theorem 3.** Uniformly in the ranges of Theorems 1 and 2, the same conclusions hold with mean bit cost
$$
                 q^{\,r(N-r)/(2N)+O_q(n^{3/2})}.
$$
In particular the leading exponent at the midpoint is $N/8$. This saves a positive fraction of the previous exponent when $m$ and $N-m$ are both proportional to $N$. The exponent is still linear in $m$ in this regime.

First consider matrix spaces, taking annihilators to assume $m\le N/2$. For $m<400 n^{5/4}$ use Theorem 1 directly. Otherwise write $\mathcal S\subseteq\operatorname{Hom}(X,V_1)$, where $X,V_1$ both have dimension $n$. Define
$$
 d=\lfloor m/n\rfloor-\lceil200 n^{1/4}\rceil,\qquad
 p=n-d,\qquad l=m-nd,\qquad h=\lceil n^{3/4}\rceil .
$$
Here $p\ge n/2$ and $200 n^{5/4}\le l\le 202 n^{5/4}$ for large $n$. On each side take all $d$-spaces $U$ inside a fixed $\lceil(n+d)/2\rceil$-space of the domain. Every invertible $Q$ carries at least one listed space to a listed space by the intersection dimension of the two larger spaces after transport. Each list has size at most
$$
                 4q^{d(n-d)/2+O(n)}
                     \le q^{m(N-m)/(2N)+O(n)}
$$
because $d\le m/n\le n/2$. Enumeration by reduced row echelon bases costs polynomial time per entry.

Put $W=X/U$ and
$$
    R=\{M\in\mathcal S:M U=0\}\subseteq\operatorname{Hom}(W,V_1),
    \qquad Z=\mathcal S|_U\subseteq\operatorname{Hom}(U,V_1).
$$
If $e=\operatorname{codim} Z$ in its displayed ambient space, then $\dim R=l+e$. Require $e\le h$ and that $\mathcal S$ contain no rank-one matrix. The latter can be tested in $q^{O(n)}$ time. A failed requirement gives no record.

### Frames by Euclidean division

We describe a list of pairs of ordered bases for $W,V_1$ from $R$. All choices are tried, so any equivalence of rectangular spaces carries each output to an output. The list may be empty. At an intermediate stage the space consists of maps $D\to E$ of dimensions $u,v$ with $h\le u\le v\le n$. Start with $W,V_1$. Write
$$
                         v=tu+\delta,\qquad 0\le\delta<u.
$$
Try ordered tuples of $t$ maps and denote their horizontal concatenation by $A:D^t\to E$.

* If $\delta>h$, require $A$ injective and try two more maps whose images together with $\operatorname{im} A$ span $E$. Recurse on the space obtained by composing every map with $E\to E/\operatorname{im} A$ and then taking duals, giving dimensions $\delta,u$. A recursive frame gives a basis of $D$ by dualizing the resulting basis of $D^*$. Obtain a basis of $E$ by retaining independent images of the ordered $D$ basis under the $t+2$ maps in order.
* If $\delta\le h$, try every correction $B:D^t\to E$ of rank at most $b=\lceil\sqrt h\rceil$ for which $A_0=A+B$ is injective. Try two further maps $C,C'$ in the current space, requiring their images together with $\operatorname{im} A_0$ to span $E$. We explain how to frame the domain. Once framed, use $A_0$ on the ordered direct sum basis followed by $C,C'$ on the domain basis, retaining independent images in order to frame $E$.

Write $\pi_1:D^t\to D$ for the first projection. If $\delta=0$, require $\pi_1 A_0^{-1} C$ and $\pi_1 A_0^{-1} C'$ to generate the full algebra on $D$. Try every nonzero starting vector and greedily retain independent images under the ordered word basis. They span because the algebra sends this vector everywhere.

If $\delta>0$, use the partial endomorphism
$$
             f=\pi_1 A_0^{-1} C \quad\text{on}\quad
             D_1=C^{-1}(\operatorname{im}A_0).
$$
Let $a=\operatorname{codim}D_1$ and require $a>0$. Put $D_0=D$ and $D_{j+1}=\{x\in D_1:f(x)\in D_j\}$. These form a decreasing flag. Put $s=\lfloor(u-h)/a\rfloor$ and require $\dim D_j=u-ja$ through $j=s$. If $s=0$ try every basis of $D$, since $u<h+a\le2h$. Otherwise try every ordered basis of $D_{s-1}$, whose dimension is less than $h+2a\le3h$. Apply $1,f,\ldots,f^{s-1}$ in order to that basis and keep the first independent vectors. These applications are defined. For $1\le j\le s-1$, the induced map
$$
            D_j/D_{j+1}\longrightarrow D_{j-1}/D_j
$$
is injective by the preimage identity and is an isomorphism by the dimension condition. The chosen vectors therefore span all of $D$ by successively filling each quotient.

These rules transport under changes of bases. The nonterminal step uses quotients, duals and ordered independence. Under domain and range changes $T,P$, the correction transforms like $A$, by left multiplication by $P$ and right multiplication by $(T^{\oplus t})^{-1}$. The normalized endomorphisms or partial endomorphism thus transform by conjugation with $T$, including their domains. All choices of starting data are tried.

At each stage the sum of dimensions decreases from $u+v$ to $\delta+u$ by $tu$, counting also the formal last decrease at termination. Thus $\sum tu\le2n$ and $\sum(t+2)\le6n/h$ since $u\ge h$ and $t\ge1$. Every current matrix space has dimension at most $l+e$. The terminal correction and basis enumeration cost $q^{O(nb+h^2)}$ by rank factorization and enumeration in dimension at most $3h$. The total cost is at most
$$
          q^{O((l+e)n/h+nb+h^2)}
                   =q^{O(n^{3/2})} .
$$

### Recovering the missing columns

For a section $\sigma:W\to X$, the space $\mathcal S$ determines a graph map
$$
       G: Z\longrightarrow \operatorname{Hom}(W,V_1)/R,\qquad
       Y\longmapsto M\sigma\bmod R,\quad M|_U=Y,\ M\in\mathcal S .
$$
The value is well defined. Changing the section by $F:W\to U$ adds the map $Y\mapsto YF\bmod R$.

For each nonzero $v\in V_1$ in the order of the chosen coordinates consider
$$
                E_v=\{u\in U^*:v\otimes u\in Z\}.
$$
The linear map on $E_v$ sending $u$ to $G(v\otimes u)$ modulo the further space $v\otimes W^*$ is independent of the section. It is injective. If a nonzero $u$ had zero image, subtracting a member of $R$ from the corresponding $M$ would give a nonzero matrix in $\mathcal S$ with image in $kv$, contrary to the rank-one check.

Use the fixed frames for $V_1,W$ to represent this last quotient by elimination and take a reduced row echelon basis of the image of $E_v$. Pull it back uniquely to a basis of $E_v$. The union of these bases spans $U^*$. Indeed for any $u\in U^*$ the condition $v\otimes u\in Z$ gives at most $e\le h<n$ homogeneous linear equations on $v$, so it holds for some nonzero $v$. Retain the first independent vectors in order, and use the dual basis of $U$. This construction takes $q^{O(n)}$ time and commutes with transport of the frames.

With these frames, take the lexicographically least graph map $G$ under all changes of section, in fixed quotient coordinates and a reduced basis of $Z$. This is linear elimination on an affine space. Retain one section giving that map. The key is the reduced row echelon basis of $\mathcal S$ in the chosen range basis and the domain basis consisting of the basis of $U$ followed by the lifted basis of $W$. This key is determined by $R,Z$ and the minimized graph map in the frames. Consequently it is identical on transported choices, regardless of the minimizing sections retained.

Matching keys give an actual transporter by matching the bases. To recover all transporters for this match, keep the range map, the map on $U$ and the quotient map fixed, and allow every shear from the quotient to the marked space in the target. Solve the linear equations requiring the two graph maps to agree after the shear. All solutions are invertible as block triangular changes of bases, and each gives a transporter. This includes any original transporter carrying the frame choices to one another, because only the section lifts are unspecified. All maps can be checked directly.

The time per marked space before joining is bounded by
$$
                 q^{O_q(n^{3/2})}\operatorname{poly}_q(n)
                       =q^{O_q(n^{3/2})} .
$$
Require at least one record at **each** listed source space, falling back to Theorem 1 if any fails. Otherwise join with all target records. The list intersection property and transport of choices prove exactness. Each source occurrence and transporter determine one target marked space. Charging each shear solution to its actual transporter, the total cost including sorting, verification and duplicate removal fits the claimed bound times one plus the source stabilizer size. Its mean is bounded by §5.

### Probability of finding frames

Fix $U$ before drawing the uniform space. Model $\mathcal S$ by $m$ independent uniform matrices conditioned on independence. Their restrictions to $U$ before conditioning are independent uniform. An $h$-dimensional annihilator of these restrictions costs $mh$ equations, giving
$$
                       \Pr(e>h)\le O_q(q^{-h(l+h)}).
$$
Conditional on $e$, the space $R$ is a uniform $(l+e)$-space of $n$ by $p$ matrices. This follows by invariance under all linear automorphisms of the ambient matrix space preserving the kernel of restriction, which induce all linear automorphisms on that kernel.

We show failure of the frame construction for such an $R$ costs at most $q^{-10N}$. For the proof only, begin with $l+e$ independent uniform ambient rectangular matrices. Conditioning on linear independence to give a basis of $R$ costs a bounded factor. We find one successful sequence of choices using fresh matrices from this supply before that conditioning. At any stage the transformation from original to current matrices is a surjective linear map between the ambient matrix spaces, since projection and dualization have that property. It is determined by past choices. Thus fresh samples are still independent uniform matrices of the current shape, conditional on the past.

For a nonterminal concatenation build its blocks one at a time. Each must inject into the quotient by the preceding images. The quotient dimension is at least $u+\delta$, so failure on one trial costs at most $q^{-\delta}$ by counting nonzero kernel vectors. Once all blocks are chosen the two more maps must jointly cover the residual $\delta$-space, failing with probability at most $q^{\delta-2u}$ by counting annihilating functionals.

In the terminal concatenation use the same injective step up to the penultimate block, with quotient dimension at least $2u$. For the last block require kernel dimension at most $b$ after projection. Failure costs at most $4q^{-b^2}$ by counting killed $b$-spaces. The concatenation then has nullity at most $b$. Correct it to an injection by mapping its kernel isomorphically into a complement of its image, and fix the correction before drawing $C,C'$. The two maps together fail to span the residual space with probability at most $q^{\delta-2u}$ by counting annihilating functionals. When $\delta=0$ their normalized endomorphisms are independent uniform matrices on $D$ by surjectivity of $\pi_1 A_0^{-1}$. The failure probability for generation is at most $q^{-u+O_q(\log u)}$ by the unconstrained count of §4.

For $\delta>0$ split $E$ as $\operatorname{im}A_0$ plus a complement and identify the first summand with $D^t$. The first block $F:D\to D$ and residual block $K:D\to k^\delta$ of $C$ are independent uniform. The event $K=0$ costs $q^{-u\delta}$. Given $K$ of rank $a>0$, we have $D_1=\ker K$, $f=F|_{D_1}$, and by the preimage rule
$$
            D_j^\perp=\sum_{i=0}^{j-1}(F^*)^i\operatorname{im} K^*,
$$
where $*$ denotes dual and $\perp$ annihilator. After revealing $F^*$ on $D_{j-1}^\perp$, the next space $D_j^\perp$ is known. Given success so far, reveal $F^*$ on $a$ new basis vectors extending to that space. Their images are independent uniform conditional on the previous exposure. Failure to add $a$ dimensions modulo $D_j^\perp$ costs at most $q^{-(u-(j+1)a)}\le q^{-h}$ whenever $j+1\le s$, by testing nontrivial linear combinations. A union bound over at most $n$ steps suffices. This calculation does not condition on the separate spanning test.

Retry each failed step with fresh matrices, keeping all successes. Each step uses at most two samples per trial and has conditional failure probability at most $q^{-h/2}$ for large $n$. Only $O(n/h)$ successes are required. If unfinished after $\lfloor l/2\rfloor$ trials, at least $l/3$ trials failed. A union bound over their positions gives probability at most
$$
                        2^l q^{-hl/6}\le q^{-20N}.
$$
This proves the stated bound after conditioning. A successful sequence uses only choices tried in the deterministic construction.

Union over at most $4q^{N/4}$ possible $U$ in the entire domain. The remaining global exception, presence of a rank-one matrix, has probability at most $O_q(q^{2n+m-N})$ by counting factorizations. Thus the probability some presentation needs fallback is at most $q^{-N/2+O_q(n)}$.

For clarity, charging the previous algorithm on this exceptional set uses more than its unconditional mean. For large $n$ in the present range $m\ge10^6 n$. Its first stage in §5 costs at most $q^{m/2+O_q(n\log n)}$ times one plus the stabilizer size. Scalar pairs are bounded, and the expected number of nonscalar pairs is $q^{-\Omega(mn)}$ by the same fixed-operator estimates in §5. Hence the first stage charged on this exception is negligible. Its twelve-slice fallback already has negligible unconditional mean. This proves the matrix-space claim, with the maximum over presentations inside the mean.

### Tensor transfer

Repeat §6 with the improved image bound. The function $b(t)=t(N-t)/(2N)$ on $[0,N]$ has slope bounded in absolute value by $1/2$. Thus replacing $m$ by $t=m-l_0$ for kernel dimension $l_0$ costs at most $l_0/2$ in the leading exponent. In the listing range the resulting sum after counting lifts is bounded by a constant times $\sum_{l_0\ge0}q^{l_0/2-l_0^2}$, with image dimensions zero and one handled separately exactly as in §6. In the decision and witness range the same sum suffices without the lift factor. This proves Theorem 3. $\square$

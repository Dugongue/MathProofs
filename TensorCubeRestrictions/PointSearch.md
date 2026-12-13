# Two obstructions to subexponential search on ordinary cubes

**Research draft.** For unrestricted ordinary three-tensor isomorphism the deterministic all-target bound in [Unmarked](../TensorMeanTime/Unmarked.md) is $q^{n/2}\operatorname{poly}(n,q)$ in mean with exponential storage. Here are two limits on proposed improvements. The first allows adaptive linear measurements of implicit lists of point records in a black-box model. The second concerns concrete matrix constructions on the tensor itself, including exterior and symmetric powers with indices that pass through the map unchanged. Neither establishes a lower bound for general tensor algorithms.

## 1. Implicit lists and adaptive measurements

Let $\Omega$ be the $M=(q^n-1)/(q-1)$ projective points. Let records be vectors in a finite field $K$, of any fixed common length for the instance. In the independent experiment take two independent tables of independent uniform records. In the matched experiment take one such table $A$ and set $B(gx)=A(x)$ for a uniform projective linear transformation $g$. An adaptive classical algorithm may query any scalar linear combination of record coordinates **across both tables**. Each query may touch up to $s$ projective points per side, with arbitrary supports and coefficients chosen from the whole transcript. Computation between queries is unrestricted.

**Theorem 1.** For at most $t$ queries the total variation distance between transcript laws, including any private coins, is at most
$$
 \min\left(1,\frac{t^2s}{M}\right).
$$
If $4t^2s\le M$, the distance is also at most
$$
              16(1+\lfloor\log_2 M\rfloor)\frac{t^2}{M}.           \tag{1}
$$
Consequently even queries that combine $q^{(1-\delta)n}$ point records at unit cost, for any fixed $\delta>0$, do not suffice for $q^{o(n)}$ queries to distinguish the two laws with constant advantage. For such a budget the bound in (1) is $q^{-n+o(n)}$ at fixed $q$.

**Proof.** Fix the coins. Run the independent experiment and sample $g$ independently. At each complete transcript let $U,V$ be the spans of the source and target halves of the queried coefficient rows. Their dimensions are at most $t$. Unless
$$
                              gU\cap V\ne0,                        \tag{2}
$$
the matched experiment for this $g$ gives that transcript exactly the same probability. Indeed identifying record variables sends a row pair $(u,v)$ to $gu+v$. The map is injective on $U\oplus V$ when (2) fails. Thus all linear dependencies among rows are preserved, so the answer constraints have the same consistency and rank. For adaptive queries the fixed transcript specifies the rows. Its probability is exactly the probability that these constraints hold. Include $g$ in both joint laws for this comparison. Their total variation is bounded by the independent probability of (2), since everywhere else the masses coincide.

For the first estimate, select at most $t$ point positions on which restriction is injective on $U$ by pivoting scalar columns. If (2) holds, one of their images belongs to the support of $V$, containing at most $ts$ points. Transitivity gives the bound.

For (1), group possible nonzero common vectors by their support sizes in $[w,2w)$ for powers of two $w$. On each side take the union of supports of vectors of weight below $2w$ in the corresponding span. Each union has size at most $a=\min(2tw,ts)$ since a basis selected among those vectors covers the union. If (2) holds at this scale then the image of the first union meets the second in at least $w$ points. For the intersection count $Z$, two-transitivity gives
$$
       \mathbb E Z\le a^2/M\le 2t^2sw/M\le w/2,\qquad
       \operatorname{Var}Z\le \mathbb E Z.
$$
Indeed distinct membership indicators have nonpositive covariance, since two distinct projective points map to a uniform ordered distinct pair by basis extension. Chebyshev gives probability at most $4a^2/(Mw^2)\le16t^2/M$. Sum over scales and average the coins. $\square$

The conclusion also applies to disjoint injective tables versus identical injective tables up to $g$, with additive error at most $3M^2/|K|^h$ for record length $h$. Condition the independent experiment on distinctness across all $2M$ entries and the matched one on distinctness within $A$, using the collision union bound. For $s=1$ the first estimate recovers the square-root obstruction. At $s=M$ one can just compare the two global sums. The support threshold is substantive.

### Arbitrary nonlinear summaries

Suppose instead that each answer is an **arbitrary function of one side**. The side and support are specified by the transcript so far. On every path the union of supports per side has size at most $D$, and the complete transcript after fixing coins has at most $2^b$ values. Then the total variation distance is at most
$$
                            \sqrt{Db\log(2)/M}.
$$
Thus $t$ calls each reporting at most $h$ bits from at most $s$ specified positions on one side, with fixed-length padding, have advantage at most $t\sqrt{sh\log(2)/M}$. This includes arbitrary nonlinear summaries of whole subspaces of labels. A linear query across both sides could also be split in two, though (1) has stronger dependence on the parameters.

**Proof.** After fixing coins a transcript specifies a rectangle of allowed table pairs, since each answer constrains only one table. Fix a positive-probability transcript in the independent experiment. Its two supports are $I,J$. The conditional laws on those supports are independent uniforms on their respective allowed sets. Let $a_I,a_J$ be their entropy deficits relative to uniform, in natural units. Their sum is the negative log probability of the transcript.

For fixed $g$ the shared positions are $I\cap g^{-1}J$, identified with $gI\cap J$. Write $P,Q$ for the two conditional laws projected to these positions and $U$ for uniform there. The matched-to-independent probability ratio of this transcript at this $g$ is
$$
                   \mathbb E_U[(P/U)(Q/U)] .
$$
Indeed under independent unrestricted tables, conditioning the shared coordinates to agree gives the matched law on the supports. For nonnegative $x,y$, $xy\ge1-(1-x)_+-(1-y)_+$. Hence the deficit of this ratio below one is bounded by the sum of the two projected total variation distances to uniform.

Over uniform $g$ each position on the first side survives projection with probability $|J|/M$. By the chain rule the projected entropy deficit is at most the sum over retained coordinates of their original conditional deficits in a fixed ordering. Conditioning on fewer earlier coordinates can only increase conditional entropy. Thus the mean projected deficits are bounded by $Da_I/M,Da_J/M$. Total variation to uniform is at most the square root of half the entropy deficit. To see this, group the outcomes where the density exceeds one and their complement, using convexity of $x\log x$. The resulting binary divergence as a function of the first probability has second derivative at least four and vanishes with derivative zero at equality.

Summing the two bounds by Cauchy–Schwarz gives mean ratio deficit at most $\sqrt{D(a_I+a_J)/M}$. Average over independent transcripts and use concavity, since their entropy is at most $b\log 2$. This bounds total variation by summing positive probability deficits, and averaging the private coins preserves the result. $\square$

Both models allow dependence between inspected lists via reused entries and adaptive choices. The underlying record variables are independent on the source. Actual tensor records contain structured information, including possible frames, and a tensor algorithm also has access to the coefficients of the input. Thus these bounds isolate what an acceleration would have to exploit beyond these models.

## 2. Balanced maps with exterior or symmetric powers

Write $T=\sum_{i=1}^n s_i\otimes z_i$ with $s_i\in X\otimes Y$, all three dimensions $n$, over an arbitrary field. Choose either exterior or symmetric algebra separately for $X$ and $Y$, and let $A_{p,q}$ be the tensor product of their degree $p,q$ pieces. In this section $q$ is a degree. Write $a_{p,q}=\dim A_{p,q}$.

Use exterior powers $B_r=\Lambda^r Z^*$ if the two choices agree. If they differ use $B_r=(\operatorname{Sym}^r Z)^*$, with the basis dual to ordinary monomials. Consider the natural map
$$
 d_{p,q,r}: A_{p,q}\otimes B_r\longrightarrow A_{p+1,q+1}\otimes B_{r-1},
 \qquad d(u\otimes v)=\sum_i s_i u\otimes \iota_{z_i}v,
$$
where contraction on the symmetric dual is dual to multiplication. Successive maps compose to zero. In the agreeing case the $s_i$ commute and exterior contractions anticommute and square to zero. In the mixed case the $s_i$ anticommute and square to zero, while contractions commute. These assertions include characteristic two.

**Theorem 2.** Suppose $1\le p,q,r=o(n)$ and the ratio of codomain to domain dimensions tends to one. For every tensor the rank divided by the domain dimension is at most
$$
 \begin{cases}
     1-e^{-1}+o(1) & r=1,\\
     (1+r/(r+1))^{-1}+o(1) & r\ge2 .
 \end{cases}
$$
These spaces have dimension $\exp(o(n))$. Balancing is possible, for instance at $p=q=\lfloor\sqrt n\rfloor$, $r=1$. The theorem rules out inversion even after taking a nearly full square minor.

### Counting independent columns

Write $D_{p,q,r}$ for the rank and $N_{p,q,r}=a_{p,q}\dim B_r$ for the domain dimension. Put
$$
 x=pq/n^2,\qquad \varepsilon=(p-1)/(n+p-1)+(q-1)/(n+q-1).
$$
Then
$$
 D_{p-1,q-1,r}\ \ge\ x(D_{p,q,r}-\varepsilon N_{p,q,r}).           \tag{3}
$$
Take a maximal independent set of image columns in monomial bases. For each pair of variable indices in $X,Y$ count the selected columns whose input monomials contain both. These outputs factor through the lower-degree map by multiplying back the two variables, up to signs. Thus each pair contributes at most $D_{p-1,q-1,r}$. A column with distinct-variable support sizes $i,j$ contributes $ij$ to the total, losing $pq-ij\le q(p-i)+p(q-j)$ from the nominal count. Over **all** columns the average loss is at most $pq\varepsilon$. Indeed exterior monomials have full support size and a uniform degree-$p$ symmetric monomial contains a given variable with probability $p/(n+p-1)$. This proves (3). For two exterior choices one can use $\varepsilon=0$. The proof holds unchanged with fewer slices when $r=1$.

For fixed $p,q$,
$$
                  D_{p,q,r+1}\ge\frac{n-r}{r+1}D_{p,q,r}.          \tag{4}
$$
Order the $Z$ indices uniformly at random. For each independent column of the old map append any index $j$ larger than all indices present in its $B_r$ monomial. For fixed $j$, project the new outputs onto terms still containing $j$. Removing $j$ recovers the old independent columns up to signs, since contraction in $j$ disappears under projection. No column formed with smaller appended index has any term containing $j$. Taking the largest appended index in a putative relation proves joint independence. An old column using $l\le r$ distinct indices permits on average $(n-l)/(l+1)$ new ones, giving (4).

### Rank loss

By the complex identity the image of $d_{p-1,q-1,r+1}$ lies in the kernel of $d_{p,q,r}$. Equations (3) and (4) give
$$
 N_{p,q,r}-D_{p,q,r}
 \ \ge\ x\frac{n-r}{r+1}(D_{p,q,r}-\varepsilon N_{p,q,r}).
$$
The exact successive-dimension ratios for the two algebras are $(n-p)/(p+1)$ and $(n+p)/(p+1)$, and likewise for $q$. The ratio for the decreasing factor is $r/(n-r+1)$ or $r/(n+r-1)$. Thus balance gives $(p+1)(q+1)\sim nr$. Both $p,q$ tend to infinity by sublinearity, so $pq\sim nr$ and the second bound follows. The subexponential dimensions follow from $\binom{n+k}{k}\le(e(n+k)/k)^k$.

For $r=1$ let $D_i$ be the rank using the first $i$ slices and $a=a_{p,q}$. Adding the next slice increases the rank by at most $a$ minus the rank obtained by multiplying the first $i$ slices into $A_{p-1,q-1}$. Indeed every element of that latter image, on multiplication by the new slice, already belongs to the earlier image in degree $(p+1,q+1)$ by commutation up to sign. Thus (3) yields
$$
                 D_{i+1}\le (1-x)D_i+a+xi\varepsilon a .
$$
Iterating from zero gives $D_n/(na)\le(1-(1-x)^n)/(nx)+xn\varepsilon/2$. Since $nx\to1$, this proves the first bound. $\square$

The rank losses are universal and hold over extension fields as well. They leave open algorithms using the kernels, other equivariant maps, or a way of computing structured aggregate invariants of the tensor directly. No $q^{o(n)}$ unrestricted average-time upper bound follows.

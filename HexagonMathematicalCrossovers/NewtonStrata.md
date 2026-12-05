# Exponentially many Newton polygons in one Fourier–Hadamard equivalence class

## Results

Let p be an odd prime, ζ a primitive p-th root of unity, and v the valuation on Q_p(ζ) with v(ζ−1)=1. For permutations σ of F_p and functions τ:F_p→F_p normalized by τ(0)=0, set H(σ,τ)_{ij}=ζ^{iσ(j)+τ(j)} for i,j∈F_p. Use 0⁻¹=0 for the inversion permutation ι. Write m=(p−1)/2. Slope lists below use v(p)=p−1.

1. **Lowest stratum, arbitrary σ, p≥5.** The minimum possible Newton polygon of H(σ,τ) has slopes 1,1,2,3,…,p−3,p−2,p−2. A given H(σ,τ) attains it if and only if S=Σ_j τ(j) is nonzero and every leading principal minor of (Σ_j σ(j)^r j^s)_{r,s≥1} of sizes 1 through m−1 is nonzero in F_p. For each σ this gives either zero or exactly (p−1)p^{p−2} normalized phases attaining the minimum. In particular inversion attains the minimum for exactly that many phases. Among monomial permutations σ(j)=j^d, with gcd(d,p−1)=1 and 0^d=0, inversion is the only one attaining the minimum for any phase.
2. **Next polygon for inversion, p≥7.** Among phases with S=0, the lowest possible polygon P has vertices at abscissas 0,1,3,4,…,p−3,p−1,p. Its heights there are 0,1,binom(k,2)+2 for 3≤k≤p−3, p(p−1)/2−(p−2), and p(p−1)/2, respectively. Exactly (p−1)p⁴(p²−p+1)^{m−3} phases have this polygon. It is the unique pointwise least polygon among all inversion phases outside the first stratum.
3. **Exponential family, p≥11.** Take any set Z⊆{4,…,m−1} containing no three consecutive integers. Delete vertices with abscissas in Z∪(p−Z) from P and join the remaining vertices in order, obtaining a polygon P_Z. Each P_Z occurs in the fixed inversion family and the polygons are pairwise distinct. Let ε_k=0 when k∈Z and ε_k=1 otherwise, for 3≤k≤m. The exact number of phases for P_Z is
   (p−1)p⁴ ∏_{k=3}^{m−1} N(ε_k,ε_{k+1}),
   where N(0,0)=2p−1, N(0,1)=p−1, N(1,0)=(p−1)² and N(1,1)=p²−p+1.
   Thus at least T_{m−4} different Newton polygons occur in this one permutation family, where T_0=1,T_1=2,T_2=4 and T_n=T_{n−1}+T_{n−2}+T_{n−3}. In particular the number is at least 2^{ceil((m−4)/2)}. Each also occurs as the Newton polygon, with slopes divided by p−1 and multiplicities multiplied by p−1, of an abelian variety of dimension p(p−1)/2 over F_p.
4. **Controls at p=7.** The counts in the first two strata are 100842 and 14406, respectively, as in the source paper's exhaustive table for inversion. These counts follow from the all-prime proof. They do not independently validate the table's two higher strata.

## Proof

### Pascal factorization and symmetry

Choose integer representatives 0,…,p−1 and let t=ζ−1. Put L_{ir}=binom(i,r), D_t=diag(t^r), U_{rj}=((ζ^{σ(j)}−1)/t)^r, and D_τ=diag(ζ^{τ(j)}). Take the row r=0 of U to be identically 1. The binomial theorem gives H=L D_t U D_τ. The lower triangular matrix L has diagonal 1, so H is similar to D_t W, where W=U D_τ L is integral. For e_k the k-th elementary symmetric function of its eigenvalues, principal-minor expansion gives
$$
 e_k=\sum_{|J|=k}t^{\sum_{r\in J} r}\det W[J,J].
$$
The term with J={0,…,k−1} has uniquely smallest weight b_k=binom(k,2). For 2≤k≤m, the only index set of weight b_k+1 is {0,…,k−2,k}. The least weight of a set of size k omitting 0 is b_k+k. The least weight of a set containing p−1 is b_k+p−k.

By the character orthogonality of the original Fourier matrix, HH*=pI. The eigenvalues of H* are their complex conjugates, and also p divided by the eigenvalues of H. Conjugation preserves v because Q(ζ) has a unique prime over p. Consequently
$$
 v(e_{p-k})=v(e_k)+(p-1)(p/2-k),
$$
including vanishing coefficients under the convention v(0)=∞. This follows by taking complementary products and using v(det H)=p(p−1)/2. The slope list is symmetric under slope ↦ (p−1)−slope. We can check the first m coefficients and then reflect.

### First stratum

Modulo t, W_{r,s} is Σ_j σ(j)^r binom(j,s), with the power of exponent zero taken as 1 even at zero. The first row and column are zero in F_p on indices 0 through p−2. For the row, Σ_j binom(j,s)=binom(p,s+1). For the column use that σ is a permutation and that Σ_x x^r=0 in F_p when 0≤r≤p−2. The valuation of the integer p is p−1, so W_{00}=Σ_j(1+t)^{τ(j)} is congruent to tS modulo t².

For 2≤k≤m, the weight-b_k+1 term has zero determinant modulo t. In the leading weight-b_k term, any determinant contribution not pairing row 0 with column 0 contains two entries divisible by t. Thus
$$
 t^{-(b_k+1)}e_k\bmod t
 = S\left(\prod_{s=1}^{k-1}1/s!\right)
   \det\left(\sum_j \sigma(j)^r j^s\right)_{1\le r,s<k}.
$$
Indeed the lower right matrix first uses the binomial basis; each binomial column is a linear combination of the power columns up through its degree, with diagonal factor 1/s! and zero constant term for s≥1. Also e_1=tr H is divisible by t, since ζ≡1 and the trace has p summands. These bounds and symmetry put all coefficient points on or above the first polygon. Its interior slope changes are precisely at k=2,…,p−2. Such a strict vertex must be a coefficient point to occur in the lower hull. The formula therefore proves the equivalence and the exact count for each σ, since S is a nonzero linear functional on the p−1 normalized phase variables. For inversion the moment matrix at these indices is −I, by finite-field power sums. For σ(j)=j^d, the first moment is nonzero only if d+1≡0 mod p−1, which proves the monomial assertion.

### Second-order coefficients in the inversion family

Suppose S=0 and σ=ι. The trace has t-coefficient Σ_{j≠0} (1+τ(j))=−1 in F_p, so v(e_1)=1. For 2≤k≤m, v(e_k)≥b_k+2. To see the bound, in the leading minor row 0 and column 0 are divisible by t and W_{00} is divisible by t². A term omitting 0 has weight at least b_k+k. A term containing p−1 has weight at least b_k+p−k. All other minors include 0, avoid p−1, and are divisible by t² for the same reason as the leading minor. For 3≤k≤m only the leading minor can contribute to order b_k+2.

For this leading minor right-multiply the column block by the upper triangular change from binomial columns to powers of j (constant column unchanged). This multiplies its determinant by ∏_{s=1}^{k−1}s!, a unit. The resulting lower right block B is −I modulo t. The upper right and lower left blocks are divisible by t. Their leading row and column of residues are respectively (A_s)_{1≤s<k} and (A_{−r})_{1≤r<k}, where
$$
 A_r=\sum_{j\ne0}\tau(j)j^r,\qquad r\in\mathbb Z/(p-1).
$$
For the lower left coefficient also differentiate U's row r once. For x=j⁻¹, this term is r x^{r−1} binom(x,2), whose sum over j is zero in F_p since it is a linear combination of the power sums for r and r+1, both between 1 and p−2. The upper-left entry divided by t² has residue Σ_j binom(τ(j),2)=½Σ_j τ(j)². Here the constant integer coefficient p and the integer coefficient Σ_j τ(j) of t contribute nothing, as their valuations are at least p−1 and p respectively. Inverting B over the valuation ring and taking the one-dimensional Schur complement gives
$$
 t^{-(b_k+2)}e_k\bmod t
 = \frac{(-1)^{k-1}}{\prod_{s=1}^{k-1}s!}
   \left(\tfrac12\sum_j\tau(j)^2+\sum_{r=1}^{k-1}A_r A_{-r}\right).
$$
Finite-field multiplicative orthogonality gives Σ_{r=0}^{p−2}A_rA_{−r}=−Σ_{j≠0}τ(j)². Because A_0=S=0, the parenthesized expression equals
$$
 C_k=-\sum_{r=k}^{m-1} A_r A_{-r} - \tfrac12 A_m^2.
$$
Thus for 3≤k≤m the valuation is b_k+2 if C_k≠0 and at least b_k+3 otherwise. This is an equality assertion in the first case and an integral lower bound in the second, including when e_k=0.

### Polygon construction and counts

The coefficient bounds for S=0 put the Newton polygon on or above P. At k=2 the bound b_2+2=3 lies on the segment between (1,1) and (3,5), and by symmetry so does the bound at p−2. For k=3,…,p−3 the consecutive heights b_k+2 form a strictly convex sequence when joined to the stated outer vertices. In particular P occurs exactly when C_3,…,C_m are all nonzero. The count below shows this event is nonempty for every p≥7. All phases outside the first stratum have S=0 by the inversion case of part 1.

At a selected abscissa k with C_k=0, the coefficient height is at least one above the original vertex height. Over a chord between retained quadratic-height vertices a and b, the chord exceeds the original height at an integer k by (k−a)(b−k)/2. For deletion runs of length at most two, b−a≤3 and this excess is at most one. The same is true for the reflected runs, which are disjoint from the original runs and leave both central vertices. So whenever the zero pattern on 3,…,m is exactly Z, every coefficient lies on or above P_Z and all retained vertices are attained. This proves equality of the hull. Conversely a nonzero C_k at a deleted vertex puts a coefficient strictly below P_Z, while a zero C_k at a retained strict vertex removes the necessary point on that hull. The condition S=0 is also necessary, since S≠0 has the first polygon. This proves the exact pattern criterion. Different sets give different retained strict vertices. The count of binary strings of length m−4 avoiding three consecutive marked positions satisfies the displayed recurrence by considering the lengths 0,1,2 of the terminal marked run. Marking an arbitrary subset of alternating positions gives the simpler exponential bound.

The vector (A_r)_{r=0}^{p−2} is an invertible F_p-linear transform of the normalized phase function on F_p^× by character orthogonality. After fixing A_0=0, choose A_m nonzero in p−1 ways, which gives C_m≠0. The four coordinates A_1,A_{−1},A_2,A_{−2} are free for p≥7. For k descending from m−1 to 3, choose A_k and A_{−k} to obtain the required status of C_k=C_{k+1}−A_kA_{−k}. A prescribed nonzero product has p−1 ordered factorizations. Product zero has 2p−1. Taking complements in p² choices gives N(1,0) and N(1,1). This proves all the counts. At p=7, the exponent m−3 is zero and the second count is 6·7⁴=14406; the first count is 6·7⁵=100842.

### Frobenius realization over the same prime field

Let K=Q(ζ), and regard H as a rational endomorphism of K^p. Its rational characteristic polynomial is the field norm of its characteristic polynomial over K. All complex embeddings give Hadamard matrices with HH*=pI, so this endomorphism is semisimple and its eigenvalues are Weil p-integers. Its adjoint supplies an integral Verschiebung on the lattice Z[ζ]^p. Since p is totally ramified in K, the rational polynomial's Newton slopes are the K-polynomial's slopes repeated p−1 times, after dividing by p−1 to use v(p)=1.

To account for real eigenvalues, let a be the multiplicity of x²−p in the rational characteristic polynomial. If √p∉K, each factor of x²−p over K is the whole quadratic and a is a multiple of [K:Q]=p−1. If √p∈K, write m_+ and m_- for the two real-root multiplicities over K. Then a=(p−1)(m_++m_-)/2. Since Q(√p) lies in K's real subfield of degree (p−1)/2, that degree is even. Hence a is even in either case.

The nonreal primary rational summand of K^p is stable under H and H*=pH⁻¹. Its intersection with Z[ζ]^p is a full lattice stable under both. Centeleghe–Stix, Theorem 1, realizes it as the Frobenius lattice of an abelian variety over F_p. The Honda–Tate simple abelian surface for √p has Weil polynomial (x²−p)². Appending a/2 copies of this surface realizes the full rational polynomial without any scalar twist. Its degree is p(p−1), giving the stated dimension. Distinct Newton polygons imply distinct isogeny classes, although the phase counts above count matrices and do not count isomorphism classes of varieties.

## Sources and scope

- Teo Banica, *Arithmetic aspects of complex Hadamard matrices*, [Hexagon 2611.01151v1](https://hexagonmath.org/pdf/2611.01151v1), especially Propositions 5.1–5.2, Theorem 5.3, Theorem 6.2 and §8. The current version checked is the November 26 first deposit. The manuscript gives the first polygon as a lower bound, computes some finite cases, and explicitly leaves general polygons and stratum sizes open. The moment criterion, two all-prime counts, controlled deletion construction and resulting exponential family are the additions here.
- Centeleghe and Stix, *Categories of abelian varieties over finite fields I*, [Theorem 1](https://msp.org/ant/2015/9-1/ant-v9-n1-p07-p.pdf). For the real-root factor, see [Waterhouse, *Abelian varieties over finite fields*](https://www.numdam.org/item/ASENS_1969_4_2_4_521_0.pdf), Chapter 2, Case 2 in the discussion after the theorem of Honda, p. 528.
- The manuscript is a paper proof. No Lean kernel verification or global priority claim is made. The criteria describe the first stratum for every column permutation and a specified family of higher strata for inversion.

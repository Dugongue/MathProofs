# Two-site entropy for multiplying arithmetic tags

The transfer to a spectral algebra uses only a restricted product rule. At the multiplication step both factors already possess **constant** certificates, and one factor can be tapped above that constant at a single site. This permits a two-site calculation with no general formula for the pressure of a linear configuration.

The reference is OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions* (11 December 2026), especially Definition 9.1, pp. 62–63, and §§9.3, 10.2–10.4, pp. 66–73. The argument below gives a substitute for the paired-row estimate and the two product rules for purposes of that transfer. It uses the underlying tensor formalism of §§4 and 7. The resulting certificate is a sufficient rule for a finite-place pressure saving.

## 1. The two-site calculation

Fix a prime $p$, normalize $v_p(p)=1$ and take $\pi^{p-1}=-p$. Use $E(z)=\exp(\pi z)$ as a formal power series. Put $c_j=\pi^j/j!$. With $s_p(j)$ the base-$p$ digit sum, counting the multiples of $p^i$ in the factorial gives

$$
 v_p(c_j)=\frac{j}{p-1}-\sum_{i\ge1}\left\lfloor\frac j{p^i}\right\rfloor
 =\frac{s_p(j)}{p-1}\le C_p\log(1+j).
$$

Fix $t>0$, $\lambda=c/t$ for a fixed $c>0$ and sites $Q,O$ a distance $w$ apart. The geometric functional $H$ on a matrix between the sites is $w\log\operatorname{rank}$ by invertible changes of bases and the direct sum rule. Its local counterpart $\mathcal P$ takes the same value on identity matrices by that rule, is nonincreasing under integral local maps, and satisfies $\mathcal P(\alpha T)=\mathcal P(T)+\lambda\log|\alpha|_p$. Assume $\mathcal P(T)\le H(T)$ on integral tensors, as in (4.3).

A row at a site means a coefficient index there. A tap of a variable means a power index there. A row of degree $j$ at intercept $A$ incurs a score $-Aj/t$, and a tap earns $Aj/t$. In $N$ copies fix the total degree of each index type across copies. Keep the individual degree lists as the indices of the resulting matrix. Pressure is the supremum of the functional plus score per copy over totals and copy counts. Equivalently one can repeat any fixed sector and take asymptotic rates.

**Lemma.** Take a row $u$ at $Q$ with intercept $A$, a row $v$ at $O$ with intercept $B$, and a tap of $u$ at $O$ with intercept $D$. The weight is $E(-uv)$. If $\alpha=A+B>0$ and $A-D\ge\alpha$, the geometric pressure is

$$
 R_H=-w\log(1-\exp(-\alpha/(tw)))
$$

for $w>0$, and zero for $w=0$. In both cases
$0\le R_H-R_{\mathcal P}=O_{p,c,w,\alpha}(t^{-1}\log(2+t))$ as $t\to\infty$.

**Proof.** A single-copy coefficient is
$$
 [u^d v^e]E(-uv)u^r=(-1)^e c_e\,{\bf1}_{d=e+r}.
$$
For a nonzero sector with total $u$-row degree $L$, the cost is at least $\alpha L/t$ by summing $\alpha e+(A-D)r$. At $Q$ the dimension is at most $\binom{N+L-1}{L}$, the number of weak compositions. This remains an upper bound on rank when the sites coincide, where the geometric value is zero. Setting the tap total to zero gives a diagonal matrix of precisely that dimension for distinct sites, at minimum cost. Thus for $w>0$ the geometric pressure is the supremum over $z\ge0$ of
$$
 w[(1+z)\log(1+z)-z\log z]-\alpha z/t .
$$
Indeed the coefficient of $x^L$ in $(1-x)^{-N}$ is bounded above by $(1-x)^{-N}x^{-L}$ for $0<x<1$. Taking $x=L/(N+L)$ gives the entropy bound for $L>0$, attained in the limit $L/N\to z$ by Stirling's formula. The maximizing $z$ is $(\exp(\alpha/(tw))-1)^{-1}$, giving the displayed value.

For the local lower bound use just these same diagonal sectors. The valuation of each diagonal entry is at most $C_p N\log(1+L/N)$ by concavity. Divide each entry into a common power of $\pi$ of valuation just above this bound, using a single integral diagonal map. The resulting scalar identity gives a loss per copy of at most
$\lambda\log p\,[C_p\log(1+L/N)+1/N]$.
The maximizing $z$ is $O(t)$, as required. For $w=0$ take all degrees zero. Integrality gives the other inequality. $\square$

**Exact local refinement.** For $w>0$ and $A-D-\alpha\ge c\log p/(p-1)$ one also has
$$
 R_{\mathcal P}=w\log\sum_{j\ge0}
 e^{-\alpha j/(tw)}|c_j|_p^{\lambda/w}.
$$
In particular, when the unused tap has a strictly higher cost, this holds for all sufficiently small fixed $c$.

To prove it, begin with the sector of total row degree $L$ at $Q$ and zero tap degree. Every sector at the same $L$ and tap total $R$ is obtained by a local map at $O$. For each list $d$ of row degrees send the corresponding origin basis vector to the sum over $e+r=d$ of the basis vectors indexed by $(e,r)$ with the required totals, using multipliers $\prod_i(-1)^{r_i}c_{e_i}/c_{d_i}$. The identity
$v_p(c_d)-v_p(c_e)=(d-e)/(p-1)-v_p(d!/e!)$ for $d\ge e$ shows that multiplying the entire map by $\pi^R$ makes it integral. Thus the local value can increase by at most $\lambda R\log p/(p-1)$, covered by the additional cost $(A-D-\alpha)R/t$.

For the diagonal sector the direct sum rule gives the scored value per copy as
$$
 \frac wN\log [X^L]\left(\sum_{j\ge0}
 e^{-\alpha j/(tw)}|c_j|_p^{\lambda/w}X^j\right)^N .
$$
Each coefficient is bounded by the value at one. Conversely truncate at any fixed degree $J$ before taking powers. A coefficient is at least the truncated value at one raised to $N$ divided by $NJ+1$. Send $N$ and then $J$ to infinity. This proves the exact formula, with nonnegative coefficients justifying the truncation. $\square$

**Size of the loss.** In this exact range, for fixed $p,c,w,\alpha$,
$$
 R_H-R_{\mathcal P}=\frac{c\log t}{2t}+O(t^{-1}).
$$
Indeed put $u=\alpha/(tw)$ and let $J$ have probabilities $(1-e^{-u})e^{-uj}$ for $j\ge0$. The ratio of the two partition sums is $\mathbb E \exp(-b V)$ with $b=c\log p/(tw)$ and $V=s_p(J)/(p-1)$. The digit at position $i$ has probabilities proportional to $e^{-up^i d}$ for $0\le d<p$, by summing over complete blocks of length $p^{i+1}$. Its mean is $(p-1)/2+O_p(up^i)$ for $up^i\le1$ and $O_p(e^{-up^i})$ otherwise. Both error sums are bounded by geometric series, hence $\mathbb E V=(\log t)/(2\log p)+O(1)$. Also $\mathbb E V^2=O(\log^2(2+t))$ by concavity of $\log^2(e+x)$ on $x\ge0$ and $\mathbb E J=O(t)$. Applying $0\le e^{-z}-1+z\le z^2/2$ for $z\ge0$ and taking the negative logarithm times $w$ proves the claim. Thus the leading loss for this auxiliary is independent of the prime and the distance when they are held fixed.

## 2. A product test using just one elevated tap

Work in the phase reduction of §9.2. A marker $S$ of degree $k$ earns $k\beta/t$ on the local side and zero on the geometric side, where $\beta=c(p-1)\log(p)/p^2$. A constant certificate of height $C$ at tag $a$ for $x$ can be used to reduce a phase $E(S^a x\theta)$ whenever $\theta$ has a tap at $O$ of intercept strictly greater than $-C+a\beta$. This is exactly the test (9.4) for a constant profile. Indeed the testing profile is the maximum of the affine functions from its taps, and a constant below this maximum everywhere is a tap at the origin by the convex hull rule of Lemma 7.4. Conversely such a tap supplies the constant bound.

Here reduction has the meaning in §§9.2.2–9.2.3. One may adjoin independent unmarked systems with geometric and local pressures differing by $O(t^{-1}\log(2+t))$, make transformations preserving the respective pressures, and end with factors whose marker coefficient of degree $k$ has valuation at least $k(p-1)/p^2$. Such a coefficient offsets the entire local marker charge by (4.3). The reductions are valid in the presence of other phases independent of any fresh rows.

**Product rule.** Let $x,y$ both have taps at $(O,0)$ and constant certificates at height $C>0$ with tags $a,b>0$, $a+b\le m<p$. Suppose $x$ has a tap at some $(Q,H_0)$ with $H_0>C$. Then $xy$ has a constant certificate at height $C$ with tag $a+b$. Also, multiplying by any signal tapped at $(O,0)$ preserves a single constant certificate.

**Proof.** For the last assertion absorb the multiplier into the testing signal, using the product tap at $O$. For the first assertion let $\eta$ test the product. Choose a tap of $\eta$ at $O$ with intercept
$-C+(a+b)\beta+\varepsilon$, where $0<\varepsilon<C$. Decreasing the intercept is allowed. Use the lemma with

$$
 A=H_0-a\beta,\qquad B=-C+a\beta+\varepsilon/2,\qquad D=-a\beta .
$$

Indeed $A+B=H_0-C+\varepsilon/2$ lies strictly between zero and $A-D=H_0$.

Adjoin the independent rows and tap of the lemma. In the weight translate $u$ by $-S^a x$ and $v$ by $-S^b y\eta$. Then
$$
 -(u-S^a x)(v-S^b y\eta)+S^{a+b}xy\eta
 =-uv+S^a xv+S^b y\eta u .
$$
The two new tests use $v$ at intercept $B>-C+a\beta$ and $\eta u$ at intercept $-C+b\beta+\varepsilon$. Both are at $O$. They meet exactly the separate constant certificates.

For the invariance of pressure, first translate every occurrence of a row of intercept $R$ by $-S^i z$, where $z$ is available at the row site with intercept $R+i\beta$ or higher. A target coefficient of degree $d$ uses source coefficients of degrees $d+j$ with multiplier $\binom{d+j}{j}(-z)^j$ and marker shift $ij$. A duplicate tap of $z$ provides this power. The extra source tap reward minus the extra row cost is at least $ij\beta/t$, covering the local marker shift. The geometric side needs no such reward. Restore any tap of the translated row of intercept $R'$ by adding $S^i z$ to its argument. Here the source degrees $d-j,j$ on the translated tap and a tap of $z$ have at least the same surplus whenever that tap of $z$ has intercept at least $R'+i\beta$.

These conditions hold for the $u$-row by the elevated tap of $x$, for its tap by the origin tap of $x$, and for the $v$-row by the product tap of $y\eta$ at the origin. All coefficients used in the maps are integral. At total marker degree $k$ only totals $\sum j\le k/i$ are needed for each operation. Individual lists of indices at each total are handled by a single local matrix at the relevant site. Thus only polynomially many sectors occur along sequences with degrees linear in copy count, so their sum costs zero in the rate by Lemma 7.2. Reversing the signs gives the opposite comparisons. The auxiliary system is unmarked at insertion and its pressures add by independence. Its local and geometric costs differ by the error in the lemma. The reductions for the two factors can now be applied successively with fresh rows. $\square$

This proves the rule directly in the local pressure formalism without using the general paired-row lemma or the two-sided product of profiles (9.1).

## 3. Why constants suffice in the transfer

Restrict certificates to the original actual-read, divisibility, Frobenius, sum, maximum and decrease rules, together with the product rule proved above. Integral scalar multiplication is also allowed by absorbing the scalar into the testing signal. One can decrease the tag at every stage. In a product first use either factor alone if its tag suffices, and otherwise split the requested tag between the two factors within their available tags. This is induction on a finite derivation. No product with a varying certified profile is needed.

Here is the verification at the two points in the transfer where multiplication of certified signals matters. Use a fixed gap $G>0$ on the compact momentum space. A signal passes tag $j$ at a point when some certified profile at that tag exceeds $G$ there. Write $\Sigma_j$ for its closed set of failures.

1. Empty $\Sigma_j$ gives a finite subcover by the strict success sets. Take the maximum and then lower to a constant $C>G$ by compactness. Multiplying by any signal tapped at $(O,0)$ preserves the constant. Together with the sum rule this gives the ideal needed for the quotient. In particular, multiplication preserves global success even in the central cell.

2. For a product failing tag $r$, split each factor using the common cuts of Lemma 10.2. Expand the product. By the sum rule at least one pair of summands still fails at the specified point. Let $a,b$ be their highest globally successful tags, using zero for none. Each is below $r$ by the ideal property. If either cell is noncentral, put that factor first. Its tap profile $K$ has $K(0)>G$ by the cut construction, so one affine piece supplies a tap of intercept $H_0>G$. If $a+b\ge r$, both tags are positive and may be decreased to sum to $r$. Choose $C$ strictly between $G$ and the minimum of $H_0$ and the two global certificate heights. The product rule gives global success at tag $r$, a contradiction. Thus $a+b<r$ when either cell is noncentral, and $\max(a,b)<r$ always.

The separate location argument still uses the **ordinary** product of two tapped reads from Remark 7.5. It needs no tagged product. More explicitly, if $K_1,K_2$ are the nonnegative tap profiles of the offending pair, their infimal convolution is finite because both profiles are finite and bounded below. This is an actual read, so at a failure it is at most $G$. At finite momentum the definition of convolution gives arbitrarily close decompositions with sum of costs at most $G+o(1)$. At a compactified momentum one first approximates by finite momenta, using continuity of the extended profile. Taking a convergent subnet of the pairs gives the closed addition relation with each limiting cost at most $G$. Both points lie in their assigned cells since the cost outside is strictly higher. The remaining refinement and limiting steps of §10.4 are unchanged. The initial constraints used in Lemma 12.2 are actual reads and single Frobenius certificates, so restricting the certificate language in this way retains those inputs. This observation does not assert preservation of arbitrary starting hypotheses that might themselves use the full rule (9.1).

## 4. Scope of the reduction

An elevated tap is enough to make the constant tags add because it pays for the translated row at one site while the two separate tests occur at the origin. The entropy comparison is exact on the geometric side and has vanishing loss on the local side. The gain is independent of the number of pieces of the original tap profile. The method still uses the comparison functional at a place, the remaining phase reductions including Frobenius, the existence of cut masks and the spectral forcing assertion for the chosen arithmetic data. In particular, a local estimate for an auxiliary matrix does not by itself supply a product inequality for a common tensor at all primes or an independent proof of the Riemann hypothesis.


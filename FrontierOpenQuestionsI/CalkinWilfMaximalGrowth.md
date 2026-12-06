# Maximal growth of bounded l-ary partition functions (Calkin–Wilf CW2)


## Results

| # | Result | Status |
|---|---|---|
| 1 | **Calkin–Wilf problem CW2 is answered YES.** For every k < l^2-1 the maximal growth of b_{k,l} is strictly sublinear. The maximal values are known exactly for every k in [l, l^2-1]: max_{n<l^{m+1}} b_{k,l}(n) = y_m, from a two-term recurrence. | PROVED (written proof below). The formula was also checked by C++ on 660 (l,k,m) cases, all passing; that check is exploration only and is not used in the proof. |
| 2 | **Coons's limsup question (2026) is answered NO.** The maximal growth exponent is not strictly increasing in k for k ≥ l-1. In the range l-1 ≤ k ≤ l^2-1 it fails exactly at the (l-1)(l-2)/2 pairs (k,k+1) = (al+r, al+r+1) with 1 ≤ a ≤ r ≤ l-2. The smallest is (l,k) = (3,4) vs (3,5), where both exponents equal log_3 2. | PROVED (corollary of 1) |
| 3 | **Coons's liminf question is answered NO.** For every l ≥ 2 the liminf exponent is 0 for all k in [l-1, max(l, 2l-3)]. | PROVED (short) |
| - | Bunkbed neighbours (Tang's self-avoiding-walk question; arboreal-gas bunkbed) | PARKED |
| - | Alikhani–Peng domination-polynomial unimodality | KILLED (no lever; the twin-fort method of 2611.11352 does not transfer) |
| - | Resistance-regular Conjecture 7.6 (2611.21670) | PARKED (computational flavour) |

## Source questions

- N. J. Calkin and H. S. Wilf, *Binary partitions of integers and Stern–Brocot-like trees*, unpublished preprint (1998, revised 2009). Problem CW2 asks: "Is k = l^2-1 the first time we get linear maximum growth?"
- M. Coons, *The Calkin–Wilf problems on l-ary partition functions*, arXiv:2611.08109 (5 Nov 2026), https://arxiv.org/abs/2611.08109. Section 3 lists CW2 as one of three problems that remain open. Coons calls it "extremely interesting" and says it would be enough to show that b_{l^2-2,l} has strictly sublinear maximal growth. He also asks whether limsup log b_{k,l}(n)/log n < limsup log b_{k+1,l}(n)/log n for all k ≥ l-1, and "What about the limit inferiors?"
- Prior art. For k = l the result is Defant's theorem (maximum equal to a Fibonacci number; E-JC 23(4) P4.8, arXiv:1506.07824), with a shorter proof by Coons and Spiegelhofer (arXiv:1511.08267). In our notation this is the case a=1, r=0. No other case was found on arXiv or the web. Coons, a coauthor of the k=l work, states CW2 is open as of Nov 2026. A repo grep for Calkin, hyperbinary and Stern found nothing relevant.

## Setup

Fix l ≥ 2 and k ≥ 0. b_{k,l}(n) is the number of sequences (a_p)_{p≥0} with a_p in [0,k] and sum a_p l^p = n. Equivalently B(z) = prod_j (1+z^{l^j}+...+z^{k l^j}) = (1+...+z^k) B(z^l), so b(n) = sum over j with lj ≤ n ≤ lj+k of b(j).

Write k = al + r with 0 ≤ r ≤ l-1. Assume l ≤ k ≤ l^2-1, so that 1 ≤ a ≤ l-1. Put c := min(r+1, a+1). Define

  y_0 = 1, y_1 = a+1, y_{m+2} = a y_{m+1} + c y_m,

and let rho = rho(k) := (a + sqrt(a^2+4c))/2 be the positive root of x^2 = ax + c. If r ≥ a, then c = a+1, y_m = (a+1)^m and rho = a+1.

**Theorem 1.** For all m ≥ 0, max_{0≤n<l^{m+1}} b_{k,l}(n) = y_m. For m ≥ 1 the maximum is attained at the following n_*, which has m+1 base-l digits:
- if r ≥ a: n_* = (a a ... a 0)_l, with m copies of a followed by 0;
- if r < a: n_* has n_0 = 0, and for 1 ≤ j ≤ m the digit n_j is a when m-j is even and r when m-j is odd. So the top digit is a, the digits alternate a, r downward, and the last digit is 0.

Consequently b_{k,l}(n) ≤ C n^{log_l rho} for all n, and b_{k,l}(n_*) ≥ c' n_*^{log_l rho}. Hence limsup log b_{k,l}(n)/log n = log_l rho(k).

Examples:
- l=2, k=2 (Stern): y_m = F_{m+2}, rho = phi. This is the classical Lucas/Defant case.
- k = l^2-2 (CW2): rho = ((l-1)+sqrt((l-1)(l+3)))/2. For l=3 this is 1+sqrt3.
- l=3, k=6: y = 1, 3, 7, 17, 41, ..., the Pell numbers, with rho = 1+sqrt2.

## Proof

**Digit-pair encoding.** Write each digit as a_p = u_p + l v_p with u_p in [0,l-1]. Because a_p ≤ al+r < (a+1)l, we get v_p in [0,a], and v_p = a forces u_p ≤ r. Conversely every such pair gives an allowed digit. Let U and V be the numbers with base-l digits u_p and v_p. Then n = U + lV. So:

  b_{k,l}(n) = #{V ≥ 0 : lV ≤ n, digits of V lie in [0,a], and no position p has v_p = a together with u_p > r}, where U = n - lV.

Call a position p with v_p = a and u_p > r a *clash*.

**Borrow automaton.** Fix n < l^{m+1} with digits n_0, ..., n_m. Since V ≤ n/l < l^m, V is a digit string v_0, ..., v_{m-1}. Compute U = n - lV digit by digit, with v_{-1} = 0 and beta_0 = 0:

  x_p = n_p - v_{p-1} - beta_p,  u_p = x_p mod l,  beta_{p+1} = [x_p < 0].

Here x_p lies in [-l, l-1]. A string v_0..v_{p-1} is *good* if it has no clash at any position < p. The digit u_p and the borrow beta_{p+1} depend only on (beta_p, v_{p-1}), so they are determined by the string. Call a good string of length p *special* if u_p > r: such a string cannot be extended by v_p = a. Let

  T_p = #good strings of length p,  s_p = #special ones.

Then b(n) = #{good strings of length m with beta_{m+1} = 0} ≤ T_m. (Position m has v_m = 0, so it cannot clash.)

**Two relations.**
- (R1) T_{p+1} = (a+1) T_p - s_p.
- (R2) s_{p+1} ≥ (a-r) T_p - s_p. This is trivial if r ≥ a, since s ≥ 0.

Proof of (R2). Fix a good string sigma of length p. As w runs over [0,a], the residue u_{p+1} = (n_{p+1} - w - beta_{p+1}(sigma)) mod l takes a+1 distinct values, because a+1 ≤ l. At most r+1 of these lie in [0,r], so at least a-r of the extensions (sigma, w) are special if they are good. The extension (sigma, w) fails to be good only when sigma is special and w = a, which costs at most one per special sigma.

**Upper bound.** By (R1) at p+1 and p, then (R2):

  T_{p+2} = (a+1) T_{p+1} - s_{p+1}
          ≤ (a+1) T_{p+1} - (a-r) T_p + s_p
          = (a+1) T_{p+1} - (a-r) T_p + (a+1) T_p - T_{p+1}
          = a T_{p+1} + (r+1) T_p.

If r ≥ a, use instead the trivial bound T_p ≤ (a+1)^p. In both cases T_{p+2} ≤ a T_{p+1} + c T_p, with T_0 = 1 and T_1 ≤ a+1. The recurrence has nonnegative coefficients, so induction gives T_m ≤ y_m. Hence b(n) ≤ y_m for every n < l^{m+1}.

**Attainment when r ≥ a.** Take n_* = (a...a0)_l and any V with digits in [0,a]. Then x_p = a - v_{p-1} ≥ 0, so there are no borrows, U ≥ 0 and u_p ≤ a ≤ r: no clash is possible. Therefore b(n_*) = (a+1)^m = y_m.

**Attainment when r < a.** Take n_* as in the theorem. Say a good string is *loaded at p* if v_{p-1} = a and beta_p = 1.

*Claim: no good string is loaded at any p in [1, m+1].*
- beta_1 = 0, because x_0 = n_0 = 0.
- Suppose a good string is loaded at p ≥ 2, so x_{p-1} < 0.
  - If n_{p-1} = a: x_{p-1} < 0 forces v_{p-2} = a and beta_{p-1} = 1, so x_{p-1} = -1 and u_{p-1} = l-1 > r. Together with v_{p-1} = a this is a clash, a contradiction.
  - If n_{p-1} = r: being good with v_{p-1} = a requires u_{p-1} = l + x_{p-1} ≤ r. So v_{p-2} + beta_{p-1} ≥ l, which forces a = l-1, v_{p-2} = a and beta_{p-1} = 1: the string is loaded at p-1. Since the digits alternate, n_{p-2} = a, or p-1 = 1, where beta_1 = 0. Either way we reach a contradiction.

Consequences of the claim:
- (i) beta_{m+1} = 1 would mean loaded at m, because n_m = a. So no good string is lost to the final borrow, and b(n_*) = T_m.
- (ii) At every position with n_p = a, all good strings have beta_{p+1} = 0.

*Equality in (R2).* Let sigma be a good string of length p.
- Case n_{p+1} = a, so n_p = r (or p = 0).
  - If beta_{p+1}(sigma) = 1: the residues u_{p+1} for w = 0..a-1 are a-1, ..., 0, and w = a gives l-1. The special extensions are w in [0, a-r-2] together with w = a, so there are exactly a-r of them, and w = a is one of them.
  - If beta_{p+1}(sigma) = 0: the residues are a, ..., 0, and there are again a-r special extensions. But here w = a gives u = 0, which is not special.
  - A special sigma has u_p > r, which needs x_p < 0, so beta_{p+1}(sigma) = 1. (If p = 0, there are no special strings, since u_0 = 0.) So a special sigma loses exactly its extension w = a, which is one of its special extensions.
- Case n_{p+1} = r, so n_p = a: by (ii), beta_{p+1}(sigma) = 0. The residues are u = r - w for w ≤ r, which are not special, and u = l + r - w in [l+r-a, l-1] for w in [r+1, a], which are special. That gives exactly a-r special extensions, and w = a is one of them.

So s_{p+1} = (a-r) T_p - s_p exactly. Also s_0 = 0, so T_1 = a+1. The computation in the upper bound then holds with equality, T_m = y_m, and b(n_*) = y_m. ∎

## Corollaries

**CW2 (YES).** b_{k,l} is increasing in k, so it suffices to treat k = l^2-2, where a = l-1 and c = r+1 = l-1. Then rho < l, because l^2 > (l-1)l + (l-1). Hence

  b_{k,l}(n) ≤ b_{l^2-2,l}(n) ≤ C n^{log_l rho_l} = o(n).

At k = l^2-1, b = floor(n/l)+1 is linear. For k > l^2-1 the average order n^{log_l(k+1)-1} is already superlinear. So k = l^2-1 is the first, and in fact the only, k with linear maximal growth. Moreover the exact sublinear exponent is log_l(((l-1)+sqrt((l-1)(l+3)))/2).

**Coons's limsup question (NO).** Write alpha(k) = log_l rho(k).
- Inside block a, rho = (a+sqrt(a^2+4(r+1)))/2 increases strictly for r ≤ a, then stays at a+1 for r in [a, l-1].
- Between blocks it jumps from a+1 to ((a+1)+sqrt((a+1)^2+4))/2 > a+1.
- From k = l-1 (where b ≡ 1, so alpha = 0) to k = l, it goes from 0 to log_l phi.

So on [l-1, l^2-1] strictness fails exactly on the plateaus k in [a(l+1), (a+1)l-1], for 1 ≤ a ≤ l-2. That is (l-1)(l-2)/2 pairs, none when l = 2. The smallest failure is l = 3: alpha(4) = alpha(5) = log_3 2.

The plateau is easy to see directly. b_{2l-1,l}(n) = #{j ≤ n/l : the base-l digits of j are in {0,1}}. At n = (1...10)_l with m ones, every 0/1 string V works for k = l+1, because u_p = 1 - v_{p-1} ≤ 1.

**Coons's liminf question (NO).** Let l-1 ≤ k ≤ 2l-3 with l ≥ 3, or k in {1,2} with l = 2. Take n = l^m - 1. If k = l-1 then b ≡ 1. Otherwise a = 1 and r = k-l ≤ l-3. Then x_p = l-1-v_{p-1}-beta_p ≥ 0, so there are no borrows, and u_p ≥ l-2 > r for every p. So every v_p = 1 would clash, which leaves V = 0 and b(l^m-1) = 1. The l = 2, k = 2 case is the same: u_p = 1 > 0. Therefore the liminf exponent is 0 on the whole range, and strictness already fails at (l-1, l).

## Remarks and no-gos

- **Method.** Encode digits a = u + l v. A digit bound becomes a forbidden-pair constraint between two ordinary base-l numbers coupled by U + lV = n. The borrow automaton then turns joint-spectral-radius questions into a scalar two-term recurrence: T_{p+1} = (a+1)T_p - s_p and s_{p+1} ≥ (a-r)T_p - s_p. The scalar reduction is exact because the a+1 consecutive values of w hit the low residue window at most r+1 times. This should extend to k ≥ l^2 with digits u + l v + l^2 w and more counters. That is the next target, for the exact exponent for all k (numerics for l=2, k=4 give ratio 2.53862).
- **Extremizers.** The maximizers always alternate the two "critical" digits a and r. The key no-go is the "loaded state" lemma: a borrow cannot propagate through an alternating a/r digit pattern without creating a clash.
- **Coons's general hope** of deciding max growth from properties of the generating function alone is not the right lens. Here the exponent depends on min(r+1, a+1), which comes from the digit-pair combinatorics, not on the Mahler asymptotics.
- **Killed.** Domination-polynomial unimodality cannot be reached through twin-fort constructions. Beaton–Brown monotonicity of r_k means any dip needs a sharp threshold above n/2.


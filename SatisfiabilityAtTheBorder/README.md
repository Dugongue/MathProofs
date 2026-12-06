# Satisfiability at the border: what degenerations of tensors can and cannot see

> **Status.** Informal written proofs, self-checked, for review. Not formalized. The novelty search was light.

Tensors are of order three over a field K. R is rank, R_ the border rank, R~ the asymptotic rank, Q, Q_, Q~ the subrank, border subrank and asymptotic subrank, SR the slice rank (equal to partition rank in order three), GR the geometric rank, and <r> the unit tensor. Border notions are degenerations over K[eps, 1/eps]; over finite K, R~ and Q~ are asymptotic, so a logarithmic field extension cost is harmless. Two standard chains are used: Q <= Q_ <= SR, GR <= smallest format; and any flattening rank <= R~ <= R_ <= R, with Q_ <= Q~.

**Summary.**

1. (Blinding.) Every tensor t embeds in an explicit tensor t^ of polynomial format with R(t^) = R(t) + explicit constant, while all of Q, Q_, Q~, SR, GR, R_, R~ of t^ equal numbers fixed by the format. So any rank encoding of SAT can be made one in which nothing in this list sees SAT.
2. (Subrank.) Deciding Q(T) >= n for n x n x N tensors is NP-hard over every field, NP-complete over finite fields, already on tensors with Q_ = Q~ = SR = GR = n.
3. (Copies.) For completion tensors, rank under direct sums is exactly additive, so the SAT gap survives amortisation; under Kronecker powers it vanishes, with R(T^{(x)k}) <= (k+1) R_(T)^k.
4. (Compression.) The unit tensor on satisfying assignments, compressed generically to s x s x s, has rank and border rank exactly min(#phi, g(s)), where g(s) ~ s^2/3 is the generic rank. There border rank sees SAT perfectly; the hardness is in writing the tensor down.

**Literature status.** NP-hardness of border rank of 3-tensors was stated as open in Bläser, Ikenmeyer, Lysikov, Pandey, Schreyer (arXiv 1911.02534; statements read). The same paper has slice rank NP-hard, and slice rank at most r is a closed condition, so for slice rank the border does see SAT. Bläser, Ikenmeyer, Jindal, Lysikov (STOC 2018; statement read second-hand in 1911.02534) prove border *completion* rank NP-hard. A search of arXiv titles and abstracts on "border rank" and "subrank" up to December 2026, and web searches, found no later NP-hardness proof for border rank and no hardness result at all for subrank. This note does not settle border rank.

## 1. The blinding theorem

Let t = sum_{w=1}^d e_w (x) A_w in K^d (x) K^b (x) K^c with A_1, ..., A_d linearly independent b x c matrices. Put m = b + c + d. Rows of m x m matrices: x_1..x_b (the rows of the A_w) and y_1..y_{c+d}. Columns: z_1..z_c (the columns of the A_w), g_1..g_d, and h_1..h_b. Let S be the set of positions

- (x_i, g_w): db positions; (x_i, h_j): b^2 positions; (y_i, z_j) and (y_i, g_w): (c+d)^2 positions.

Define t^ = t + sum_{s in S} f_s (x) E_s, with new basis vectors f_s in the first factor. Its format is N x m x m with N = d + |S|.

**Theorem 1 (PROVED).** Over every field:

- R(t^) = R(t) + |S|;
- R_(t^) = R~(t^) = N, the first flattening rank;
- Q(t^) = Q_(t^) = Q~(t^) = SR(t^) = GR(t^) = m, the other two flattening ranks.

*Proof.* *Rank.* The bound <= is clear. Let t^ = sum_{j=1}^r a_j (x) b_j (x) c_j, and let the first factor be W + F with W = <e_w>, F = <f_s>. The images of the a_j span (W+F)/W: otherwise a nonzero functional vanishing on W and on every a_j contracts t^ to 0, whereas it contracts t^ to a nonzero combination of the E_s. Choose |S| of the a_j whose images form a basis, and let pi be the projection to W along their span. Then pi(t^) = t + sum_s pi(f_s) (x) E_s has rank at most r - |S|. Setting the rows y and the columns g, h to zero removes every E_s and leaves t. So R(t) <= r - |S|.

*Border rank.* The slices A_w and E_s are linearly independent, so N <= R~(t^). Let a_{w,i} be row i of A_w, as a vector in <z_j>. For eps != 0,

sum_{i,w} (f_{iw} + eps^{-1} e_w) (x) x_i (x) (g_w + eps a_{w,i}) - eps^{-1} sum_w e_w (x) (sum_i x_i) (x) g_w
= sum_{i,w} f_{iw} (x) x_i (x) g_w + t + eps sum_{i,w} f_{iw} (x) x_i (x) a_{w,i}.

The left side has db + d rank-one terms. Adding the remaining |S| - db rank-one terms gives t^ + eps t_1 with N terms, for every eps != 0.

*Subrank.* Keep only the first-factor coordinates of the stars (x_i, h_i), i <= b, and of c + d stars matching the rows y bijectively with the columns z, g. The result is <m>. So Q >= m, and m is the format bound. QED

**Corollary 1.1 (PROVED, from the hardness of rank).** Given T of format N x m x m with R_(T) = R~(T) = N and all subrank-type invariants equal to m, all promised, deciding R(T) <= r is as hard as tensor rank: NP-hard over every field (Håstad; Hillar–Lim; arbitrary fields), and as hard as the existential theory of K (Schaefer–Štefankovič). Composed with Håstad's reduction: phi -> T_phi has rank at most r(phi) iff phi is satisfiable, while every invariant above takes a value depending only on the numbers of variables and clauses.

*Remark (Håstad's slices).* Theorem 1 needs the slices independent. If they are dependent, replace t by its concise form; d is then computable in polynomial time, and is determined by the counts whenever Håstad's slices are independent.

**Corollary 1.2 (closed tests).** Any polynomial equation for the variety of tensors of border rank <= N vanishes on T_phi for all phi. So no closed lower-bound method, in particular none based on coordinate rings or orbit closures of <N>, proves R(T_phi) > N, although R(T_phi) - N = R(t) - d is the quantity that encodes phi.

**Analytic rank (PROVED).** Over F_q, let z' = (z,g) in F_q^{c+d}. The bias of t^ counts (x, y; z', h) with x h^T = 0, y z'^T = 0, and t together with the (x, g) stars vanishing on (x, z'). This set lies in the union of four subspaces {x=y=0}, {x=z'=0}, {h=y=0}, {h=z'=0}, each of size q^m, and contains the first. So m - log_q 4 <= AR(t^) <= m: phi can move the analytic rank only inside a window of width log_q 4.

## 2. Subrank is NP-hard, and the border erases the hardness

For a linear space L of matrices, let T_L be the tensor whose slices are a basis of L. If L is inside n x n matrices, then Q(T_L) = n iff L contains n rank-one matrices u_i (x) v_i with (u_i) and (v_i) bases: a restriction to <n> uses invertible maps on the two n-dimensional factors, and its first map picks n elements of L that become the E_ii.

**Theorem 2 (PROVED).** Let 0 != L' be a space of q x q matrices and n = 2q - 1. Put

L = [[L', *], [*, 0]], with row blocks U_1 (dimension q), U_0 (q-1), column blocks V_1 (q), V_0 (q-1), and both off-diagonal blocks arbitrary.

Then Q(T_L) = n iff L' contains a rank-one matrix, whereas Q_(T_L) = Q~(T_L) = SR(T_L) = GR(T_L) = n always.

*Proof.* Suppose u (x) v in L has rank one, u = (u_1, u_0), v = (v_1, v_0). Then u_0 (x) v_0 = 0 and u_1 (x) v_1 in L'. If L' has no rank-one matrix, then u_1 = 0 or v_1 = 0. In the first case u lies in U_0 and v in V_1; in the second, u in U_1 and v in V_0. In a family with independent u's and independent v's there are at most dim U_0 = q-1 of the first kind and dim V_0 = q-1 of the second, so fewer than n.

If u (x) v in L' has rank one, complete u to a basis u, u^2, ..., u^q of U_1 and v to a basis v, v^2, ..., v^q of V_1; pair the u^i with a basis of V_0, and a basis of U_0 with the v^i. These n rank-one elements of L have both families bases.

For the border, take M in L' and (i,j) with M_ij = 1. Use n slices: M; stars matching the rows of U_1 other than i with V_0; and stars matching U_0 with the columns of V_1 other than j. Multiply the rows of U_1 other than i and the columns of V_1 other than j by eps, and each star slice by eps^{-1}. The stars are unchanged, and M becomes E_ij + O(eps). The limit is <n>. The other invariants lie between Q_ and n. QED

**Corollary 2.1 (PROVED).** Over every field, deciding whether an n x n x N tensor has subrank n is NP-hard, even under the promise that its border subrank, asymptotic subrank, slice rank and geometric rank are all n. Over a fixed finite field it is NP-complete.

*Proof.* Reduce from monotone 1-in-3 SAT. Let L' be the symmetric matrices X indexed by 0, 1, ..., v with X_ii = X_i0 for i >= 1 and, for each clause {x,y,z}, X_x0 + X_y0 + X_z0 = X_00 and X_xy = X_xz = X_yz = 0. A nonzero rank-one element is lambda u u^T with u_i^2 = u_i u_0. If u_0 = 0 then u = 0, so u_0 = 1 after scaling and u_i is 0 or 1. The products force at most one true variable per clause and the sum forces exactly one, in every characteristic. Conversely an exact assignment gives such a u. Two variables lying in no clause make L' nonzero, through E_ij + E_ji. QED

So Theorems 1 and 2 are dual: SAT decides T <= <r> (respectively <n> <= T), while the corresponding *degeneration* to or from a unit tensor is true for every formula.

## 3. Many copies

Let P be a b x c partial matrix with star set S_0 whose known part A (zero on the stars) is nonzero; mr(P) is the least rank of a completion. The completion tensor is t_P = e_0 (x) A + sum_{s in S_0} f_s (x) E_s. Adding a column of stars gives T_P with M stars, and as in Theorem 1

R(T_P) = M + mr(P), R_(T_P) = R~(T_P) = M + 1.

Deciding mr(P) <= 3 is NP-hard (Peeters 1996, as quoted in Chawin–Haviv, arXiv 2506.18440).

**Theorem 3 (PROVED).**

- Direct sums: R(T_P^{+k}) = k R(T_P), and R_(T_P^{+k}) = k(M+1).
- Kronecker powers: R(T_P^{(x)k}) <= (k+1)(M+1)^k, if K has at least k+1 nonzero elements.

So deciding whether the rank *per copy* is at most M+3 is NP-hard for every number of copies and in the limit, while the rank per Kronecker factor, R(T_P^{(x)k})^{1/k}, tends to M+1 whatever P is.

*Proof.* For direct sums, the substitution argument of Theorem 1 removes all kM stars. What remains is sum_j e_0^j (x) X_j, where each X_j is block diagonal and block j of X_j is a completion of P. Its rank is at least that of the flattening joining the first and third factors, a b k-row matrix that is block diagonal with i-th row block [X_1[i,i], ..., X_k[i,i]], of rank at least rank X_i[i,i] >= mr(P). The total is at least kM + k mr(P). The border rank is squeezed by the first flattening. For powers, (T_P + eps t_1)^{(x)k} is a polynomial of degree k in eps, has rank at most (M+1)^k at each eps != 0, and its value at 0 is a combination of its values at k+1 nonzero points. QED

## 4. Compression of the evaluation tensor

Let Sat(phi) be the set of satisfying assignments and E_phi = sum_{x in Sat(phi)} e_x (x) e_x (x) e_x, of format 2^N in each factor. This is <#phi>, so R, R_, R~, Q, Q_, Q~, SR and GR all equal #phi for trivial reasons.

**Theorem 4 (PROVED; K algebraically closed).** Let g(s) be the generic border rank in format s x s x s. For linear maps P, Q, R from K^{2^N} to K^s outside a proper closed set independent of phi, and for all phi on N variables simultaneously, (P(x)Q(x)R)E_phi has border rank min(#phi, g(s)) and rank min(#phi, g(s)).

*Proof.* The compressed tensor is sum_{x in Sat(phi)} p_x (x) q_x (x) r_x, with generic vectors. Let r = #phi. For r <= g(s) this is a generic point of the secant variety sigma_r. The secant varieties increase strictly until they fill the space, so the generic point of sigma_r has border rank r; it has rank at most r by construction. For r > g(s) it is a generic tensor of the format, of rank and border rank g(s). There are finitely many sets Sat(phi); intersect the open conditions. QED

Since g(s) is at least s^3/(3s-2) and grows like s^2/3 in characteristic zero (Lickteig), a format of s counts solutions up to about s^2/3 and then saturates. Every s >= 1 separates 0 from positive. A non-generic choice makes this explicit: with l(x) the integer whose bits are x, the s x s Hankel matrix (sum_{x in Sat(phi)} l(x)^{i+j}) over Q has rank min(#phi, s), by Vandermonde. Its entries are #P-hard to compute and its rank is trivial.

Read together with Section 1: when the tensor retains the assignments, every border invariant counts them and the tensor is hard to write; when the tensor is easy to write, as in Section 1, rank still decides SAT and no border invariant in the list does. The NP-hardness of slice rank, a closed invariant, shows the second half is a property of these encodings and these invariants, not a universal law.

## ESTABLISHED

Theorems 1–4 and their corollaries. Blindness is for all of R_, R~, Q, Q_, Q~, SR, GR and the flattening ranks at once (Theorem 1), and for Q_, Q~, SR, GR with Q hard (Theorem 2).

## KILLED

- Universal blindness ("the border always forgets SAT"): false; slice rank is closed and NP-hard.
- NP-hardness of border rank through rank-one slices and substitution: the usual reductions from matrix completion do not transfer as they stand. A star can be paid for once and used to absorb a whole row of the fixed slice to first order; padding by one column of stars keeps the excess rank but destroys all excess border rank. The border substitution lemma minimises over all subspaces, including those made of stars, and so returns only the flattening bound here.
- Format lower bounds for the evaluation tensor as evidence of hardness: format 1 already detects SAT (Theorem 4).

## SURVIVES

NP-hardness of border rank, asymptotic rank and border subrank are all left open. Theorem 1 says a proof needs tensors whose border rank exceeds their flattening ranks.

## NEXT

1. Is deciding Q_(T) = n for n x n x N tensors polynomial? By Hilbert–Mumford it asks for a frame and integer weights.
2. An encoding with unabsorbable stars: rank-one slices in distinct rows and columns (diagonals plus one matrix), where border rank lies between M plus half a commutator rank and M + mr(P).

## Weakest steps

- The novelty of Theorem 1 and Corollary 2.1 rests on title/abstract and web searches only. The ingredients (substitution, first-order degenerations) are classical.
- NP-hardness of rank over all fields, Peeters' theorem and the closedness of slice rank are cited, not reproved; Peeters was not read directly.
- Q_ <= Q~ , Q_ <= GR and Q_ <= SR are standard facts (Strassen; Kopparty–Moshkovitz–Zuiddam), used as quoted.

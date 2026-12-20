# Short rows for rank tests by polynomial codes

In OpenAI, *The Tate conjecture for divisors in positive characteristic* (19 December 2026), pp. 4–7 and §2, multiples of a Brauer class give labels. A nonzero difference obstructs gluing. The cohomological calculation produces a gap in matrix ranks, and simultaneous approximation by small blocks limits the information those matrices can transmit. Figure 1.3 illustrates the amplification between these steps. Our argument uses the exchange obstruction of Lemma 2.12 as a cited input. It uses no assertion about the truth of the Tate conjecture.

We replace the affine-plane storage in §2.3 by a general recovery code. Over elementary abelian groups the rows can have length $O(t^\varepsilon)$ for any fixed $\varepsilon>0$ when the message alphabet has logarithmic size $t$. Both the tolerable correct-case defect and the tolerable perturbation improve in this regime. This application concerns a different symbol group from the growing cyclic prime powers used in the geometric argument.

## 1. A transfer theorem for recovery codes

Work over an algebraically closed field of fixed positive characteristic $p$. Write $\rho$ for rank divided by dimension on endomorphisms. All data may vary along a sequence. Let $Q$ be a finite abelian group of order $q\ge2$ prime to $p$. Suppose a message $x\in Q^k$ is encoded in $C=O(k)$ cells with values in $Q$. For each position $i$ there are $ah$ disjoint recovery sets of size at most $b$. Each recovers $x_i$ by a signed sum of cells, using fixed signs and fixed sets independent of the message. Sets for different positions can overlap arbitrarily.

A symbol $u$ has a tuple of matrix letters on the same memory $M$, including identity. Put $m=k\log_2 q\to\infty$ and assume $\log\dim M=O(\log q)$. Suppose there is a list of $L$ tuples on spaces of dimensions at most $D$ such that for each symbol its tuple is in the Zariski closure of the following approximations.

* Take direct sums of list entries, allowing repetitions, in a common basis for the tuple up to simultaneous conjugation.
* Add perturbations whose common kernel has relative codimension at most $\eta$.

Require $C\log(LD)=o(m)$. A test reads an $h$ by $(b+1)$ array. Its operator is a sum of tensor products of one letter per cell and one arbitrary matrix on a common auxiliary space, as in (2.1) of the cited paper. The choice of terms is independent of the symbols. Allow any finite auxiliary dimension. For fixed row signs $\epsilon_j=\pm1$, consider inputs whose row sums are $\epsilon_j\xi$ with the same $\xi\in Q$.

**Theorem.** There is no sequence of such tests with rank fraction at least $1-f$ for $\xi=0$ and at most $1-\delta$ for every $\xi\ne0$, provided
$$
                kC\eta+kaf+k(q-1)(1-\delta)^a=o(1).
$$
Unused row cells may be filled with zeros. Thus this applies also to tests requiring more columns than the stated number.

**Proof.** Use registers $A,B$ with distinguished message factors of dimension $q^k$ each. On $A$ keep two memory copies for every stored cell, one for each sign, acting conditionally on the first message $x$. Thus $\log\dim A=O(m)$. Put all workspace, padding and guess memories on $B$, reusing them between positions. They can be enlarged by identity factors. No bound on their total dimension is needed.

At position $i$ and guess $u$ allocate $h$ disjoint sets to each of $a$ tests. Multiply the recovery signs in row $j$ by $\epsilon_j$, and put $-\epsilon_j u$ in its last slot. This gives $\xi=x_i-u$. Tensor the $a$ tests, using fresh auxiliary factors within this comparison, to obtain $P_{iu}$ acting blockwise in $x$ and trivially on the second message. Write $S_{iu}$ for translation by $u$ in position $i$ on that message. On summand $x$ the correct $P_{i,x_i}$ has corank fraction at most $af$ and each other $P_{iu}$ has rank fraction at most $(1-\delta)^a$.

Use the two products, in identical order,
$$
 U=\prod_i\left(\sum_u P_{iu}\right),\qquad
 V=\prod_i\left(\sum_u P_{iu}S_{iu}\right).
$$
Let $D_*$ be the ordered product of correct operators on each summand. Replacing one factor at a time shows that $U,V$ differ from $D_*,\mathrm{Add}\,D_*$ respectively by rank fractions at most $k(q-1)(1-\delta)^a$. Here $\mathrm{Add}$ takes $(x,y)$ to $(x,y+x)$ and fixes the auxiliary factors. Only subadditivity and nonincrease of rank under multiplication are required. Complete $D_*$ to an invertible $P$ by a change of rank fraction at most $kaf$. Consequently $(P,\mathrm{Add}\,P)$ differs from $(U,V)$ by $o(1)$ in each rank fraction.

For exact template sums both products have the same block decomposition. Distribute the tensor product over all direct sums. An ordered tuple of $2C$ template choices determines both block actions, including the sums over guesses, since the control pattern is independent of $x$. There are at most $L^{2C}$ types, each of first-register dimension at most $D^{2C}$. Both are $2^{o(m)}$. On tensoring the common kernels within each message summand the lost fraction is at most $2C\eta$. On this space the entire factor at one position is unchanged, because each term reads any stored cell at most once. Telescoping gives at most $2kC\eta$ for either product. This step does not require the kernels to be invariant. Polynomial dependence on the stored tuples and density of finite products of dense sets put $(P,\mathrm{Add}\,P)$ in the closure of pairs
$$
                     (U_0+R,V_0+R')
$$
with the same block description for $U_0,V_0$ and both error fractions $o(1)$, including the fixed corrections above. All bounds are fixed before taking closure at each size.

Restrict to the open set where the first entry is invertible. Complete $U_0$ blockwise to an invertible $\widetilde U$, identically on repeated copies. Its change has rank fraction at most $\rho(R)$. Since the rank distance between invertible operators equals that between their inverses,
$$
      \rho\big((V_0+R')(U_0+R)^{-1}-V_0\widetilde U^{-1}\big)
      \le \rho(R')+2\rho(R).
$$
The quotient on the left before subtraction depends regularly on the pair. Thus addition lies in the closure of one block operation plus a vanishing rank fraction. The two products avoid assuming that the correct summand acts locally.

In the product character basis given by a symmetric perfect pairing on $Q^k$, addition acts on frequency labels by $(u,v)\mapsto(u-v,v)$. The pairing exists by cyclic decomposition and the characteristic hypothesis. Local basis changes therefore give reverse subtraction with the same bounds. Addition, reverse subtraction and addition take $(x,y)$ to $(-y,x)$, and a local negation exchanges the messages. Errors add by telescoping and composition respects closure. This contradicts Lemma 2.12, p. 10 of that manuscript, which excludes such an approximation of exchange by a bounded product of local operators and block operators of subexponential type count and first-register dimension when $\log\dim A=O(m)$. $\square$

## 2. Many recoveries from short rows

Let $\ell\ne p$ be prime, $Q=(\mathbb F_\ell)^t$, $q=\ell^t$. Fix $d\ge2$ and let $s$ be a power of $\ell$. Use the $s^d$ points of affine $d$-space over $\mathbb F_s$. The storage code is the kernel over $\mathbb F_\ell$ of the incidence matrix of all affine lines against points. Use it independently on each of the $t$ coordinates of a symbol.

**Rate and availability.** This code has dimension at least
$$
                {s-2+d\choose d}
$$
over $\mathbb F_\ell$, and every coordinate is recoverable from $(s^d-1)/(s-1)$ disjoint sets of size $s-1$.

Indeed rank of the incidence matrix does not change under field extension. Over $\mathbb F_s$ evaluate all polynomials of total degree at most $s-2$. These evaluations are independent on a monomial basis by interpolation in each variable. On every line their sum vanishes since the sum of the $j$th powers in the field is zero for $0\le j<s-1$, including the constant case. This supplies the dimension bound over the smaller field without claiming the polynomials themselves take values in that field. Any line through a point recovers its entry as the negative sum of the other entries. Distinct directions give disjoint sets. Select an information set by Gaussian elimination, so the $k$ free message positions are actual coordinates and $k=\Theta_d(s^d)$. There is no need to store additional line sums. This is the elementary low-degree polynomial evaluation construction underlying Reed–Muller codes.

**Short-row obstruction.** Fix the number of rows $h$ and gap $0<\delta<1$. Choose $a=\lceil ct\rceil$ with $c>\log\ell/(-\log(1-\delta))$. Choose the least power $s$ of $\ell$ with $s^{d-1}\ge ah$. Thus
$$
 s=\Theta(t^{1/(d-1)}),\qquad C=s^d=\Theta(t^{1+1/(d-1)}).
$$
For memories of dimension $\exp(O(t))$ and $L,D=\exp(o(t))$, the test with $s$ columns is impossible if
$$
       f=o(t^{-2-1/(d-1)}),\qquad
       \eta=o(t^{-2-2/(d-1)}).
$$
Indeed the three terms of §1 tend to zero, the last exponentially. Any larger number of columns works by padding. At $d=3$ this gives order $\sqrt t$ columns with $f=o(t^{-5/2})$ and $\eta=o(t^{-3})$. At fixed $d$ the rate constant may depend on $d$, so this statement does not assert constant-length rows.

Equivalently, for every fixed $\varepsilon>0$ one may use at most $\lceil t^\varepsilon\rceil$ columns for sufficiently large $t$, excluding even $f,\eta=o(t^{-2-\varepsilon})$ by choosing $2/(d-1)<\varepsilon$. The rank gap only has to be tested on the arrays used by the recovery code, including their wrong guesses. In particular at one level this argument needs at most $kqa$ arrays per message, regardless of the number of possible input arrays.

## 3. The exact scope of the saving

For arbitrary abelian $Q$ one can instead store points and line sums of an affine plane of side $s$, giving $s+1$ disjoint recoveries of size $s$ by subtracting the other points. This recovers the storage argument of the cited paper. At $s$ of order $t$ its two error terms require $f=o(t^{-3})$ and $\eta=o(t^{-4})$ for $a$ of order $t$. In higher dimension storing every line separately would take order $s^{2d-2}$ cells, defeating the required linear storage. The incidence kernel removes that cost. Its positive rate was proved using **equal characteristic of the code alphabet and the line field**. It cannot be inferred merely by replacing an elementary abelian alphabet by a cyclic group of the same cardinality. The matrices in the exchange argument continue to live in the separate characteristic $p$.


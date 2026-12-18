# Canonical forms classified by equivalence-class size

## Headline

**Theorem A.** For every oracle $A$ and every nondecreasing $f:\mathbb N\to\mathbb R_{\ge1}$ that is not below $2$ everywhere, the following are equivalent: every polynomial-time equivalence relation whose classes have at most $f$ members has a polynomial-time canonical form; every such relation that already has a polynomial-time complete invariant has a polynomial-time canonical form; $\mathsf P^A=\mathsf{UP}_{\le f}^A$.

Combined with the "linked fates" theorems of Carleton, Chavrimootoo, Hemaspaandra, Narváez, Taliancich and Welsh (arXiv 2606.20399), this gives three equivalences. Canonizing relations with classes of size two is equivalent to $\mathsf P=\mathsf{UP}$. Polynomial class size is equivalent to $\mathsf P=\mathsf{FewP}$, and class size $2^{n^k}$ to $\mathsf P=\mathsf{NP}$. "Bounded class size" is also the exact relativizing threshold: for every unbounded nondecreasing $f\in 2^{n^{O(1)}}$ there is an oracle relative to which all bounded-class relations have canonical forms, but some relation with classes of size at most $f$ has a polynomial-time complete invariant and no polynomial-time canonical form.

**Honest rank.** This turns the repository result CanonicalFormsAndPNP (currently #4) from a single equivalence into a full classification of the CF versus Ker question by class size, with a sharp relativized threshold at bounded size. It is a clean classification, but the new proof is short and inherits most of its force from #4 and from 2606.20399. Our estimate is **#18–#28**, so it lands at the edge of the top 20 at best.

The two algebraic targets got no theorems. These were robust or gap hardness of border rank from reverse hypercontractivity, and Ailon-type bounds for tensor problems. Section 6 states them precisely and gives the specific obstruction found in each case. We found no error in the preprints used.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem A: for nondecreasing $f\not<2$ and every oracle, $\mathsf{CF}_f=\mathsf{Ker}_f \iff \mathsf{CF}_f=\mathsf{PEq}_f \iff \mathsf P=\mathsf{UP}_{\le f}$, and the shortlex-first form is then computable | PROVED |
| 2 | Concrete thresholds: size $k$ (any constant $k\ge2$) $\iff \mathsf P=\mathsf{UP}$; size $n+1$, or any polynomial $n^k+k$, $\iff \mathsf P=\mathsf{FewP}$; size $2^{n^k}$ $\iff \mathsf P=\mathsf{NP}$ | PROVED (uses 2606.20399 Thm 3.1 and Cor 3.9, both relativizing) |
| 3 | Polynomial stretch: $\mathsf{CF}_{f(n)}=\mathsf{Ker}_{f(n)} \iff \mathsf{CF}_{f(n^k)+O(1)}=\mathsf{Ker}_{f(n^k)+O(1)}$ | PROVED (uses 2606.20399 Thm 3.8) |
| 4 | Sharp relativized threshold: for every unbounded nondecreasing $f\in2^{n^{O(1)}}$ there is an oracle $B$ with $\mathsf{CF}_k^B=\mathsf{PEq}_k^B$ for every constant $k$ but $\mathsf{CF}_f^B\ne\mathsf{Ker}_f^B$. More generally, every pair $(f_1,f_2)$ satisfying the hypotheses of 2606.20399 Thm 3.10 separates the two canonization questions | PROVED (uses 2606.20399 Thms 3.2, 3.10) |
| 5 | Robust NP-hardness of approximating complex border rank within a constant factor, or within any additive $\omega(1)$ | OPEN |
| 6 | Ailon-type $\Omega(\sqrt{s}\,n\log n)$ rotation-count bounds for orthogonal circuits computing tensor-flattening maps | OPEN |

## 1. Definitions

All machines may query a fixed oracle $A$, and everything below relativizes. $\mathsf P^A$ and $\mathsf{FP}^A$ are as usual. Following Lange–Rossmanith as used in 2606.20399 §2, for $f:\mathbb N\to\mathbb R_{\ge1}$ the class $\mathsf{UP}_{\le f}^A$ consists of the languages $L$ accepted by a nondeterministic polynomial-time oracle machine $N$ that satisfies two conditions. Every $x\notin L$ has no accepting path. Every $x\in L$ has between $1$ and $f(|x|)$ accepting paths. We have $\mathsf{UP}=\mathsf{UP}_{\le1}$, and $\mathsf{FewP}=\bigcup_k\mathsf{UP}_{\le n^k}$.

Let $R$ be an equivalence relation on $\{0,1\}^*$. We write $[x]$ for the class of $x$ and $\mu(C)$ for the length of a shortest member of a class $C$.

- $R\in\mathsf{PEq}_f^A$ means that $R$ is decidable in $\mathsf P^A$ and every class $C$ satisfies $|C|\le f(\mu(C))$. Since $f$ is nondecreasing, this is the same as $|[x]|\le f(|x|)$ for every $x$, and in particular every class is finite.
- $R\in\mathsf{Ker}_f^A$ means $R\in\mathsf{PEq}_f^A$ and there is $c\in\mathsf{FP}^A$ with $x\,R\,y\iff c(x)=c(y)$. This is a complete invariant.
- $R\in\mathsf{CF}_f^A$ means $R\in\mathsf{PEq}_f^A$ and there is a canonical form $c\in\mathsf{FP}^A$. That is, $x\,R\,c(x)$ for every $x$, and $c(x)=c(y)$ whenever $x\,R\,y$.

We have $\mathsf{CF}_f^A\subseteq\mathsf{Ker}_f^A\subseteq\mathsf{PEq}_f^A$. These are the classes of Fortnow–Grochow ("Complexity classes of equivalence problems revisited", arXiv 0907.4775, Definition 1.1), restricted by the size of the classes. If $f(n)<2$ for all $n$, every class is a singleton and all three classes coincide trivially. So we assume throughout that $f(n_0)\ge2$ for some $n_0$, and then $f(n)\ge2$ for all $n\ge n_0$.

**Inputs from 2606.20399** (Carleton, Chavrimootoo, Hemaspaandra, Narváez, Taliancich, Welsh, "Linked fates", LIPIcs). Numbering follows the source, where the theorem counter is shared within sections. The paper states in §3, after Cor 3.9, that all of these relativize.

- Thm 3.1 (Watanabe): $\mathsf P=\mathsf{UP}\iff\mathsf P=\mathsf{UP}_{\le k}$ for each constant $k$.
- Thm 3.5 (constant addition): for every nondecreasing $f$, $\mathsf P=\mathsf{UP}_{\le f(n)}\iff\mathsf P=\mathsf{UP}_{\le f(n)+O(1)}$.
- Thm 3.8: for every nondecreasing $f$ and $k\ge1$, $\mathsf P=\mathsf{UP}_{\le f(n)}\iff\mathsf P=\mathsf{UP}_{\le f(n^k)+O(1)}$.
- Cor 3.9: (iii) $\mathsf P=\mathsf{UP}_{\le n^k+k}\iff\mathsf P=\mathsf{FewP}$; (v) $\mathsf P=\mathsf{UP}_{\le 2^{n^k}}\iff\mathsf P=\mathsf{NP}$.
- Thm 3.2: for every unbounded nondecreasing $f\in2^{n^{O(1)}}$ there is an oracle $A$ with $\mathsf P^A=\mathsf{UP}_{O(1)}^A\subsetneq\mathsf{UP}_{\le f}^A$.
- Thm 3.10: for $f_1\le f_2$ nondecreasing satisfying their conditions (a)–(d), there is an oracle $B$ with $\mathsf P^B=\mathsf{UP}_{\le f_1}^B\subsetneq\mathsf{UP}_{\le f_2}^B$.

We checked the proof of Thm 3.5 (Lemmas 3.6, 3.7 and the final step) line by line and found it correct. The poisoned machine $N_S$ has at most $\mathrm{acc}_M(x)-1$ accepting paths, and the final machine $N_L$ is unambiguous.

**Input from the repository note CanonicalFormsAndPNP.** We use its anchor/witness construction, in the section "An equivalence relation for a witness verifier", and its length argument, in "Canonization yields a decision algorithm". We re-prove the parts we need below, because the class-size bookkeeping is new.

## 2. Theorem A (PROVED)

**Theorem A.** Let $A$ be any oracle and $f:\mathbb N\to\mathbb R_{\ge1}$ nondecreasing with $f(n_0)\ge2$ for some $n_0$. The following are equivalent.

1. $\mathsf P^A=\mathsf{UP}_{\le f}^A$.
2. Every $R\in\mathsf{PEq}_f^A$ has an $\mathsf{FP}^A$ canonical form, namely the shortlex-first member of the class.
3. $\mathsf{CF}_f^A=\mathsf{PEq}_f^A$.
4. $\mathsf{CF}_f^A=\mathsf{Ker}_f^A$.

**Proof of (1)⇒(2).** Let $R\in\mathsf{PEq}_f^A$. Encode triples $z=\langle x,1^\ell,p\rangle$ with $|z|\ge|x|$, and let
$$\mathrm{Pref}_R=\{\langle x,1^\ell,p\rangle:\ \ell\le|x|,\ \exists y\in\{0,1\}^\ell\text{ with prefix }p\text{ and }x\,R\,y\}.$$
The nondeterministic machine works as follows. It rejects malformed inputs and inputs with $\ell>|x|$. Otherwise it guesses exactly $\ell$ bits $y$, and accepts if and only if $p$ is a prefix of $y$ and $x\,R\,y$, which it checks in $\mathsf P^A$. Distinct accepting paths carry distinct $y\in[x]$. The number of accepting paths on $z$ is therefore at most $|[x]|\le f(|x|)\le f(|z|)$, using monotonicity and $|x|\le|z|$. Hence $\mathrm{Pref}_R\in\mathsf{UP}_{\le f}^A=\mathsf P^A$.

On input $x$, the algorithm first finds the least $\ell\le|x|$ with $\langle x,1^\ell,\varepsilon\rangle\in\mathrm{Pref}_R$. Such an $\ell$ exists because $\ell=|x|$ works with $y=x$. It then fixes the bits of a member of length $\ell$ from left to right, always taking $0$ when it stays feasible. This makes $O(|x|^2)$ queries to a $\mathsf P^A$ set and outputs the shortlex-least member of $[x]$. That member depends only on the class.

**(2)⇒(3)⇒(4)** are immediate from $\mathsf{CF}_f^A\subseteq\mathsf{Ker}_f^A\subseteq\mathsf{PEq}_f^A$.

**Proof of (4)⇒(1).** Put $g(n)=\max(f(n)-1,1)$, which is nondecreasing, so $g(n)=f(n)-1$ for $n\ge n_0$. We first show $\mathsf{UP}_{\le g}^A\subseteq\mathsf P^A$.

Let $L\in\mathsf{UP}_{\le g}^A$ via a machine $N$ with running time at most $(n+2)^e$. Let $V(x,w)$ accept if and only if $|w|=(|x|+2)^e$ and $w$ encodes an accepting computation path of $N$ on $x$ (unused bits zero). Then $\#\{w:V(x,w)=1\}=\mathrm{acc}_N(x)\le g(|x|)$, which is $0$ when $x\notin L$.

Use the encodings of CanonicalFormsAndPNP: $\gamma(x)=1^{|x|}0x$, anchor $a(x,d)=0\gamma(x)1^d0\,0^{(n+2)^d}$, and witness string $b(x,d,w)=1\gamma(x)1^d0w$. Define $R_L$ in one change from that note: witness strings exist only for $|x|\ge n_0$. So the class indexed by $(x,d)$ with $n=|x|\ge n_0$ is $\{a(x,d)\}\cup\{b(x,d,w):V(x,w)=1\}$, and every other string is a singleton.

- *Class sizes.* A nonsingleton class has $|C|\le1+g(n)=f(n)$. Each member has length greater than $n$, so $|C|\le f(\mu(C))$. Singletons satisfy $1\le f$. So $R_L\in\mathsf{PEq}_f^A$: membership is decided by parsing the headers, checking $V$, and checking the anchor's zero tail with capped arithmetic, exactly as in the note.
- *Complete invariant.* Map an anchor or a valid witness string of type $(x,d)$ with $|x|\ge n_0$ to $0\gamma(x)1^d0$, and every other $z$ to $1z$. This lies in $\mathsf{FP}^A$. So $R_L\in\mathsf{Ker}_f^A$, and by (4) it has a canonical form $c\in\mathsf{FP}^A$.
- *Decision.* Let $|c(z)|\le C(|z|+1)^k$. Fix $d>ek$ with $2^{d-ek}>C(d+10)^k$. For a valid witness string, $|b|+1\le(d+10)(n+2)^e$, so
$$|c(b)|\le C(d+10)^k(n+2)^{ek}<(n+2)^d<|a(x,d)|.$$
Hence $c(b)\ne a(x,d)$, so $c(b)$ is a witness string, and $c(a)=c(b)$ begins with $1$. If $x\notin L$, the anchor is a singleton and $c(a)=a$ begins with $0$.

The decision procedure, for $|x|\ge n_0$, computes $c(a(x,d))$ for this one fixed $d$ and accepts if and only if the result begins with $1$. Finitely many shorter inputs are hard-wired. Since $|a(x,d)|$ is polynomial in $|x|$, this gives $L\in\mathsf P^A$.

So $\mathsf P^A=\mathsf{UP}_{\le g}^A$. Since $g(n)+1=\max(f(n),2)\ge f(n)$, Thm 3.5 of 2606.20399 gives $\mathsf P^A=\mathsf{UP}_{\le g+1}^A\supseteq\mathsf{UP}_{\le f}^A$. That theorem is relativized, as that paper states, and it holds for every nondecreasing $g$, bounded or not. Its induction never uses unboundedness, and for constant $g=1$ it re-proves Watanabe's theorem. This proves (1). $\square$

**Remarks.**

- The proof of (4)⇒(1) also recovers a witness: $c(a)$ is a witness string.
- The class-size bound $|C|\le f(\mu(C))$ is measured at the *shortest* member, which is the weakest of the natural choices. Measuring at any member gives the same class by monotonicity.
- The construction in CanonicalFormsAndPNP is the case $f=2^{n^{O(1)}}$, and the off-by-one cost of the anchor is absorbed by Thm 3.5. This is the one place where the new preprint is used essentially.

## 3. Corollary 2: concrete thresholds (PROVED)

These hold for every oracle.

- **(a)** For each constant $k\ge2$: $\mathsf{CF}_k=\mathsf{Ker}_k\iff\mathsf{CF}_k=\mathsf{PEq}_k\iff\mathsf P=\mathsf{UP}$. Apply Theorem A with $f\equiv k$, then Thm 3.1, which gives $\mathsf P=\mathsf{UP}_{\le k}\iff\mathsf P=\mathsf{UP}$. In particular, canonizing relations whose classes have at most two members, given a polynomial-time complete invariant, is exactly as hard as $\mathsf P=\mathsf{UP}$. By Grollmann–Selman, that in turn is equivalent to the nonexistence of one-to-one one-way functions in the worst-case sense. This is cited as background and not used.
- **(b)** $\mathsf{CF}_{n+1}=\mathsf{Ker}_{n+1}\iff\mathsf P=\mathsf{FewP}$, and likewise for $n^k+k$ with any fixed $k$. Apply Theorem A, then Cor 3.9(iii). Consequently, with $\mathsf{Ker}_{\rm poly}=\bigcup_k\mathsf{Ker}_{n^k+k}$ and similarly for $\mathsf{CF}_{\rm poly}$, we get $\mathsf{CF}_{\rm poly}=\mathsf{Ker}_{\rm poly}\iff\mathsf P=\mathsf{FewP}$. For "⇐", each $f=n^k+k$ is covered. For "⇒", the case $k=1$ suffices.
- **(c)** For each $k\ge1$: $\mathsf{CF}_{2^{n^k}}=\mathsf{Ker}_{2^{n^k}}\iff\mathsf P=\mathsf{NP}$. Apply Theorem A, then Cor 3.9(v). This sharpens CanonicalFormsAndPNP: the hypothesis may be restricted to relations with classes of size at most $2^{|x|}$.

## 4. Corollary 3: polynomial stretch (PROVED)

For nondecreasing $f$ with some $f(n_0)\ge2$, all $k\ge1$ and all $j\ge0$, and every oracle:
$$\mathsf{CF}_{f(n)}=\mathsf{Ker}_{f(n)}\iff\mathsf{CF}_{f(n^k)+j}=\mathsf{Ker}_{f(n^k)+j}.$$

Both sides are equivalent by Theorem A to $\mathsf P=\mathsf{UP}_{\le f(n)}$ and to $\mathsf P=\mathsf{UP}_{\le f(n^k)+j}$ respectively. Thm 3.8, together with Fact 2.1 of 2606.20399 (monotonicity in the bound) for the direction "right ⇒ left", makes these equivalent. $\square$

## 5. Theorem 4: the threshold is sharp under relativization (PROVED)

**(a)** Let $f\in2^{n^{O(1)}}$ be nondecreasing and unbounded. There is an oracle $B$ such that both of the following hold:

- $\mathsf{CF}_k^B=\mathsf{PEq}_k^B$ for every constant $k$;
- some $R\in\mathsf{Ker}_f^B$ has no $\mathsf{FP}^B$ canonical form.

*Proof.* Thm 3.2 of 2606.20399 gives $B$ with $\mathsf P^B=\mathsf{UP}^B_{O(1)}\ne\mathsf{UP}_{\le f}^B$. The first bullet follows from Theorem A applied to each constant $k$. If $\mathsf{CF}_f^B=\mathsf{Ker}_f^B$ held, Theorem A would give $\mathsf P^B=\mathsf{UP}_{\le f}^B$, a contradiction. Theorem A applies because $f$ is unbounded, so $f\ge2$ eventually. $\square$

**(b)** For every pair $f_1\le f_2$ satisfying conditions (a)–(d) of Thm 3.10 of 2606.20399, there is an oracle $B$ with $\mathsf{CF}_{f_1}^B=\mathsf{PEq}_{f_1}^B$ and $\mathsf{CF}_{f_2}^B\ne\mathsf{Ker}_{f_2}^B$. The proof is the same. Condition (c) forces $f_2$ to be unbounded, so Theorem A applies to $f_2$.

**Reading.** Bounded class size is the exact relativizing boundary. Below it, all canonization questions are the single question $\mathsf P=\mathsf{UP}$ (Corollary 2(a)). Any unbounded growth can be robustly separated from it (Theorem 4(a)). Inside the unbounded range, the only robust links are polynomial stretch plus additive constants (Corollary 3 and Theorem 4(b)). Both directions are now known for canonization exactly as they are for ambiguity.

## 6. The two algebraic targets (OPEN), with the obstructions found

### 6.1 Gap hardness of border rank (item 5, OPEN)

**Precise question.** Is there $\varepsilon>0$ such that it is NP-hard to distinguish complex border rank $\le r$ from border rank $\ge(1+\varepsilon)r$? A weaker version asks for $\ge r+t(r)$ with $t\to\infty$. Either version may be asked for tensors of the format in the repository note GeometryForecasts/Border.

**What the existing reduction gives.** The repository note GeometryForecasts (Border, §§2–3) proves border rank $\le r$ versus $>r$, where $r=\dim W$ is the dimension of the slice space. We rechecked its classification of rank-one points: the only solutions are $z_0=1$, $z\in\{0,1\}^V$ supported on a clique of size $w$, with $(w-2)(w-k)=0$. The cases $w=0,1$ fail (1) because $2k\ne0$ and $k-1\ne0$. A $k$-clique forces a proper colouring through the selector. We also rechecked the zero-tangent argument and found no error.

**The method cannot give more than $+1$.** The argument needs a border decomposition with exactly $\dim W$ terms, so that the limiting rank-one matrices form a basis of the limit of the $W_l$. With $R>\dim W$ terms the limits only span some $R$-dimensional limit space containing $W$, and counting points gives nothing.

Direct sums do not help either. The same tangent computation shows that a block-diagonal sum of $t$ no-instances has only $t|E|$ isolated rank-one points. That proves border rank $>t\,r$, but again only by one, and additivity of border rank fails in general (Schönhage).

**Why the reverse-hypercontractivity machinery does not plug in.** Guruswami–Li (arXiv 2612.25490, Thm 3.14 "Robust UG-hardness for balanced interior inductive predicates", via Cor 3.6 "Basic SDP gaps imply robust UG-hardness") give *Unique-Games* hardness of *robust* approximation for Boolean folded idempotent PCSPs. To use it for border rank, a reduction would have to map near-satisfiable instances to border rank near $\dim W$. It would also have to map instances that are not $Q$-satisfiable to border rank $\ge(1+\varepsilon)\dim W$. The second requirement is an explicit lower bound of the form $(1+\varepsilon)\cdot(\text{concise dimension})$. In the unbalanced format $(a+1)\times(a+1)\times r$ with $r\asymp a^2$, we expect such a bound to lie beyond what flattening or Koszul-flattening methods certify for slice spaces of this kind. Our heuristic, which we did not prove, is that those methods add $O(a)$ to the trivial bound $\dim W$, and $O(a)$ is $o(r)$ here.

So a gap theorem appears to need a new lower-bound method, not just a new reduction. We record this as an obstruction, not a theorem. For tensor rank without "border", constant-factor approximation hardness is known to go through substitution-type arguments, which have no border analogue. We did not re-derive it here.

### 6.2 Ailon's bound and tensor maps (item 6, OPEN)

Ailon (arXiv 2612.26900, Thm 1.1) proves that every exact in-place circuit of real plane rotations computing $X_\alpha=e^{\alpha G}$, with $G=\begin{pmatrix}0&F\\-F^{\mathsf T}&0\end{pmatrix}$ and $F$ the normalized Walsh–Hadamard matrix, has at least $\tfrac n{12}\sqrt{\sin\alpha}\log_2n$ gates.

We verified the elementary parts. The first is the entropy value $\Phi(X_\alpha)=n\,h_2(s^2)+ns^2\log_2(n/2)$, computed per column. The second is the shifted-start bound $m\ge\tfrac{ns}2\log_2(n/2)$, which uses $\sin^2(\pi/4\mp\alpha/2)=(1\mp s)/2$. The third is the rank bound $m\ge n/2$: $X_\alpha-I$ has eigenvalues $e^{\pm i\alpha}-1\ne0$, and each gate changes the rank of the difference from the identity by at most $2$.

The proof is specific to a *single orthogonal target matrix*. Our tensor problems are not computations of a fixed orthogonal linear map. Tensor isomorphism and border rank are decision problems over group orbits, and ExactAverageTensorSearch is an exact listing algorithm over $\mathbb F_q$. We found no orthogonal map whose fast computation is implied by an algorithm for any of them. So no transfer theorem was proved.

The natural candidate is the orthogonal map $\exp(\alpha\,\mathrm{ad}(G))$ acting on $n\times n$ matrices, the "conjugation by $X_\alpha$" flattening. It is already covered by Ailon's theorem applied blockwise, because it is a tensor product with the identity. It is therefore not new.

## What is new relative to the sources

1. Theorem A: neither CanonicalFormsAndPNP nor Fortnow–Grochow nor 2606.20399 states any class-size-bounded CF/Ker equivalence. Fortnow–Grochow have only CF = Ker ⇒ NP = UP, and Ker = PEq ⇒ UP ⊆ BQP.
2. Corollary 2: size-two canonization ⇔ P = UP, and polynomial size ⇔ P = FewP, are new as statements about canonical forms. Part (c) strengthens CanonicalFormsAndPNP.
3. Corollary 3: this transfers 2606.20399 Thm 3.8 to canonization. It is new only through Theorem A.
4. Theorem 4: these are the first oracles separating bounded-size canonization from unbounded-size canonization. It is new only through Theorem A.
5. Items 5 and 6: there are no new theorems. The new content is the precise obstruction statements, plus rechecks of Border §§2–3 and of 2606.20399 Thm 3.5, with no error found.

## Enumeration-only data

None. No computation was needed. Every argument above is by hand.

## Open questions

1. **Randomized analogue.** Does $\mathsf{UP}_{\le f}\subseteq\mathsf{ZPP}$ imply $\mathsf{UP}_{\le f+1}\subseteq\mathsf{ZPP}$? This would be a randomized form of 2606.20399 Thm 3.5. If it holds, the Las Vegas variant of Theorem A follows in the same way as in CanonicalFormsAndPNP. The poisoning proof does not obviously go through, because the set $R$ there is only shown to be in $\mathsf{NP}^{\mathsf{ZPP}}$.
2. **Length-restricted classes.** Does Theorem A hold for length-restricted relations, $x\,R\,y\Rightarrow|x|=|y|$? The anchor construction is essentially unbalanced (CanonicalFormsAndPNP, last section), and Fortnow–Grochow Thm 5.5 gives an oracle with $\mathsf{CF}_p=\mathsf{Ker}_p$ and $\mathsf P\ne\mathsf{NP}$. For constant class size, is $\mathsf{CF}_{2,=}=\mathsf{Ker}_{2,=}$ equivalent to $\mathsf P=\mathsf{UP}$, or is there an oracle separating them?
3. **Gap border rank** (item 5). Is there $\varepsilon>0$ with border rank $\le r$ versus $\ge(1+\varepsilon)r$ NP-hard, or at least UG-hard? A positive answer needs a lower-bound method beating flattenings by a constant factor on concise slice spaces of dimension $\Theta(a^2)$ in $(a+1)\times(a+1)$ matrices.
4. **Symmetric-matrix version** of item 3: the same question restricted to slice spaces of symmetric matrices, which is the form the reduction in GeometryForecasts produces.

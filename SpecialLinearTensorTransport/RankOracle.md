# Deterministic rank spectra for perturbed diagonal pencils

Let $k=\mathbb F_q$ be fixed. We use ordinary three-tensor isomorphism decisions over the same field when explicitly indicated.

**Application.** The positive theorem of [LowProduct](LowProduct.md) holds **deterministically** with cost $q^{O_q(r)}\operatorname{poly}(N)$. The input is a multiplication cube of a commutative associative local unital algebra of dimension $N$ with residue $k$, in independent bases, of ordinary tensor rank at most $2N-1+r$. The target is arbitrary. This gives witnesses and exact counts for every simultaneous determinant triple, using ordinary TI decisions. In particular logarithmic excess suffices for a uniform deterministic polynomial-time Turing reduction. No rank decomposition is supplied.

The new step is a deterministic replacement for the Fourier search in Section 4 there. The rank itself can depend on every hidden coordinate. Its **correction** has an approximate decision tree of small depth, even when the diagonal entries satisfy arbitrary linear relations. The tree is used to prove that explicit samples work. It never has to be found.

## 1. A pencil theorem

Suppose a linear matrix pencil $M(x)$, $x\in W^*$, has in some fixed row and column bases the expression
$$
                         M(x)=D(x)+P(x).
$$
Here $D$ is rectangular diagonal with entries $x(b_i)$, $1\le i\le m$, with padding by zero rows or columns allowed. The linear map $x\mapsto P(x)$ has image dimension at most $a$, and every $P(x)$ has matrix rank at most $s$. Neither the bases nor the decomposition are known. These hypotheses include a perturbation by $s$ arbitrary pure tensors, with $a\le s$.

Put $F(x)=\operatorname{rank}M(x)$, $B$ the larger matrix dimension or one if larger, and use Fourier coefficients
$$
       \widehat F(w)=\mathbb E_x F(x)\overline{\psi(x(w))}
$$
for a fixed nontrivial additive character $\psi$ of $k$.

**Pencil theorem.** For $0<\tau\le1$ one can list all frequencies with magnitude at least $\tau$ and none with magnitude less than $\tau/2$, deterministically without an oracle, in time
$$
                    q^{O_q(a+s)}\operatorname{poly}(N,1/\tau)
$$
for dense input size $N$ and ordinary rational thresholds of polynomial bit size. If the $b_i$ span to codimension $c$, a threshold $q^{-O_q(s+1)}$ suffices to obtain a list spanning to codimension at most $c+O_q(s+1)$.

## 2. The stopping rule

Let
$$
          H(x)=\sum_{i=1}^m [x(b_i)\ne0],\qquad C(x)=F(x)-H(x).
$$
Thus $|C|\le s$, and also $|C|\le B$. We describe an adaptive tree querying linear forms of $x$ in the hidden coordinates. First reveal at most $a$ linear forms determining $P(x)$, and fix a factorization $P(x)=UV$ of inner dimension $s$ by a prescribed rule, padding if needed. Write $u_i$ for row $i$ of $U$, $v_i$ for column $i$ of $V$.

Maintain two spans, of the $u_j$ and of the $v_j$ at revealed diagonal positions $j$ with $x(b_j)=0$. Call a remaining position relevant when at least one of its two vectors lies outside its respective span. Take any relevant position by a fixed rule and reveal its diagonal entry. A dependent query is answered from earlier queries. A zero answer increases the sum of the two span dimensions by at least one. Iterate until no relevant position remains.

**Claim.** The correction is then determined, and can be computed by putting all remaining entries equal to zero even if this does not correspond to a possible label.

Indeed the matrix
$$
                 \begin{pmatrix} D & U \\ V & -I_s\end{pmatrix}
$$
has rank $s+F$ by block elimination. For each unrevealed $i$, clear $u_i$ by subtracting a combination of revealed zero rows, and clear $v_i$ by subtracting a combination of revealed zero columns. These operations affect only the indicated borders since the selected rows and columns are zero in $D$. Each remaining entry now contributes exactly its nonzero indicator to the rank of the bordered matrix, hence nothing to the correction. This proves the claim.

Under a uniform label, every linearly independent new query after the initial phase is uniform conditional on all earlier answers. At most $2s$ relevant queries can return zero. Consequently for $0<\delta<1$ truncation after
$$
                 L=\left\lceil 16q(s+1+\ln(1/\delta))\right\rceil
$$
independent new queries after the initial phase leaves probability at most $\delta$ undecided. Indeed one can continue the fresh answers with independent symbols after stopping. Reaching the limit with more work remaining requires at most $2s$ zeros in $L$ trials, bounded by the binomial lower-tail inequality with mean $L/q$. Dependent queries need no branching and are finished whenever possible.

There are at most $q^{a+L}$ leaves, each an affine subspace. On a decided leaf the correction is constant. On an undecided leaf replace it by zero. This gives a piecewise constant $C_0$ with $|C_0|\le B$. This reasoning does not require that the entries $x(b_i)$ be independent, nor even that they be nonzero linear forms.

## 3. Deterministic prefix energies

Use coordinates on the dual label space and the corresponding dual coordinates on $W$. For a frequency prefix $w_0$ use the identity of [Membership, Section 1](Membership.md)
$$
      \sum_{w\text{ extending } w_0}|\widehat F(w)|^2
       =\mathbb E_{z,z',y} F(z,y) F(z',y)
                              \psi((z'-z)(w_0)).
                 \tag{1}
$$
It follows by summing over suffix characters. All three variables on the right are uniform and independent, with $z,z'$ of the prefix length.

For any $0<\eta<1$ there is a deterministic sample approximating the probability of **every** affine subspace in the joint variable to additive $\eta$, of size polynomial in the dimension and $1/\eta$. In dimension $l>0$ use
$$
              \big(\operatorname{Tr}_{K/k}(u v^i)\big)_{0\le i<l},
                      \qquad (u,v)\in K^2 ,
$$
with the smallest extension size $|K|\ge l/\eta$. For nonzero frequency, averaging its character over $u$ vanishes unless $v$ is a root of a nonzero polynomial of degree less than $l$. Expand an affine space indicator in the characters of its annihilator with total absolute coefficient sum one. This proves the assertion. Constructing the extension by exhaustive search is polynomial in $|K|$ over our fixed field. Dimension zero needs a single sample.

Set $J=q^{a+L}$, $A=2B+BJ$ and take
$$
             \delta=\frac{\tau^2}{4096 B^2},\qquad
             \eta=\frac{\tau^2}{4096(q A^2+B^2 J)} .
$$
Use a rational upper rounding of the depth if needed. Evaluate (1) on the sample with the **actual** matrix ranks.

To verify accuracy replace $F$ temporarily by $F_0=H+C_0$. Then $0\le F_0\le B$ since this function is either $F$ or $H$. It is a sum of affine space indicators with total absolute coefficient weight at most $A$, writing each nonzero test as one minus a zero test. The phase is a sum of at most $q$ affine indicators with unit coefficients in absolute value. Products and pullbacks here are again affine indicators or zero. Thus the sampling discrepancy for the replaced product is at most $qA^2\eta$. The probability that either label is undecided is at most $2\delta$ under the uniform law and at most $2(\delta+J\eta)$ on the sample. Restoring the actual ranks costs at most $2B^2$ times the sum of those probabilities. The total is less than $\tau^2/16$. Taking real parts and approximating the fixed roots of unity to further error at most $\tau^2/16$ in the result suffices, requiring polynomial bit complexity.

Retain prefixes whose estimated energy is at least $\tau^2/2$. Every heavy frequency survives. The true energy of each retained prefix is at least $\tau^2/4$, and by Parseval there are at most $4B^2/\tau^2$ such prefixes at each length. At full length the survivors give the claimed list. The zero-dimensional case follows directly. Since $J=q^{O_q(a+s+1)}(B/\tau)^{O_q(1)}$, all stated costs follow. The tree, its leaves, and $F_0$ appear only in the proof of accuracy.

## 4. Transport and the algebra result

For clarity the span bound uses
$$
    t=\left\lceil\frac{2s+1}{1-1/q}\right\rceil,\qquad
    \tau=q^{-t}/2 .
$$
Let $R$ be the span of the true frequencies of magnitude at least $\tau$. If the diagonal labels had at least $t$ independent images modulo $R$, let $D_0$ be the span of $t$ corresponding labels. Restricting $x$ to their common annihilator lowers the mean of $H$ by at least $(1-1/q)t$, as each selected entry disappears and no other entry increases in mean. The mean of $F$ falls by at least one. But the change up to sign is the sum of the nonzero-frequency coefficients on $D_0$ by character orthogonality. Its magnitude is at most $(q^t-1)\tau<1/2$ since $D_0\cap R=0$. This gives the span bound including the possible codimension $c$ of the original labels.

For pencil comparisons the true magnitudes transport under the map on $W$. Therefore **every** comparison sends the source list at threshold $\tau$ into the target list at threshold $\tau/2$. For self comparisons use two thresholds as well. With ordinary TI tests one can prescribe the map on $W$ along a stabilizer chain with $q^{O_q(a+s+c)}\operatorname{poly}(N)$ cost. Extend a basis chosen from the first list one vector at a time with images in the larger list. For the remaining basis vectors first try all possible images modulo the prescribed span, then refine through a descending complete flag inside it with $q$ choices at a time. The target flag is already known. This gives one actual action on $W$ and representatives for every stabilizer step by greedy completion. When necessary first check ordinary existence to ensure a target has the same promise.

Apply this to the multiplication $J_A/J_A^2\times J_A/J_A^2\to W=J_A^2/J_A^3$ of a normalized algebra with radical $J_A$. [LowProduct, Sections 1–3](LowProduct.md) gives exactly the required partial diagonal representation for its pencil, with $s=19r+1$, $a\le s$ and $c\le s$. The first two estimates hold because the remaining tensor is a sum of at most $s$ pure tensors, and the last because all products span $W$. This replaces all randomized searches in Section 4 there. The extensions through the higher layers, the final ordered comparisons and the determinant and orbit accounting in Sections 5 and 6 there are unchanged. This proves the application.

The query tree is related to the image tests of [Bypass](Bypass.md). Here a label may be repeated arbitrarily many times, and there is no lower bound on the dimension of the span of any designated subset of labels. The two border spans give the stopping criterion in place of a hypothesis of independence on small blocks. For [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) the remaining issue on local algebras includes removing the exponential dependence on rank excess. The procedure only evaluates ranks on finite-field samples. It does not produce a formal determinant character of the kind discussed in [FormalCost](FormalCost.md) using [OpenAI's Hamiltonian-cycle theorem](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026).


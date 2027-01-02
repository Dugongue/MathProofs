# The selected-sum bound in every rank and its equality cases

The arbitrary-rank question following Theorem 9 of Designolle and Farkas, [*k-fold unbiased measurements and maximal incompatibility*](https://arxiv.org/abs/2609.20728v1), has an affirmative answer. Saturation for **one** strictly positive weight vector forces saturation for **every** nonnegative weight vector and determines the entire selected spectra.

## Statement

Let $k,n\ge2$. On a complex Hilbert space of finite dimension $d>0$ take $k$ projective measurements $(P_{i,a})_{a=1}^n$, with projections summing to the identity in each setting. We allow unequal ranks and zero projections. For a selection write $P_i=P_{i,a_i}$. For $A\subseteq K=[k]$ and weights $w_i>0$ put

$$
 S_A=\sum_{i\in A} w_iP_i,\quad
 \mu_A(t)=\prod_{i\in A}\left(1-\frac{w_i}{n}\frac{d}{dt}\right)t^n,
 \quad \lambda_A=\max\{x: \mu_A(x)=0\}.
$$

**Theorem.** One has
$$
 \max_{(a_1,\ldots,a_k)}\|S_K\|\ge\lambda_K.
$$
Equality holds exactly for algebraic $k$-fold unbiased measurements (Definition 1 in the cited paper). In that case $d=nr$, all outcomes have rank $r$, and $\det(tI-S_A)=\mu_A(t)^r$ for every subset, selection and nonnegative weight vector. With all weights one this gives the proposed bound with $\mu_{k,n}$ of Eq. (5), and equality is equivalent also to spectral $k$-fold unbiasedness. The inequality extends to zero weights by continuity.

## Two recursions

Write $g_A=\mu_A'/(n\mu_A)$, so $g_\varnothing=1/t$. All roots are real and nonnegative. Adding $i$ replaces $\mu_B$ by $\mu_B(1-w_i g_B)$. Each old root loses one copy, and the normalized logarithmic derivative decreases from positive infinity to negative infinity between consecutive distinct roots, and from positive infinity to zero above the largest. This accounts for all roots and shows $\lambda_{B+i}>\lambda_B$, with $g_B(\lambda_{B+i})=1/w_i$.

Homogeneity in $t$ and the weights gives, with $f_i(x)=w_ix/(1-w_ix)$,
$$
 t g_A=1+\frac1n\sum_{i\in A}f_i(g_{A-i}). \tag{1}
$$
Indeed the total degree is $n$ and $\partial_{w_i}\mu_A=-\mu'_{A-i}/n$.

For $t$ strictly above the largest selected norm in $A$, let $R_B=(tI-S_B)^{-1}$ for $B\subseteq A$ and $h_B=\mathbb E\operatorname{Tr}(R_B)/d$, with independent uniform choices. Delete each setting in its own term of the trace identity. For $i\in A$ take an isometry $V_i$ onto the selected range, with zero-dimensional domain allowed. Set $B=A-i$ and $C=V_i^* R_B V_i$.

Conjugating $w_i P_i<tI-S_B$ by $R_B^{1/2}$ gives $w_i C<I$ by equality of the nonzero spectra of the two Gram products. The resolvent identity gives
$$
 V_i^*R_A=(I-w_i C)^{-1}V_i^*R_B.
$$
For fixed other outcomes there are exactly $d$ eigenvalues of $C$ in total over the $n$ choices at $i$, counted with multiplicity. Their sum is $\operatorname{Tr}R_B$. Give these eigenvalues equal mass and average over the other outcomes. This law has mean $h_B$. Strict convexity gives
$$
 \frac{w_i}{d}\mathbb E\operatorname{Tr}(P_iR_A)
 =\frac1n\mathbb E_{\rm law} f_i(x)\ge\frac1n f_i(h_B).
$$
Taking the trace of $tR_A=I+S_A R_A$ therefore gives
$$
 t h_A\ge 1+\frac1n\sum_{i\in A}f_i(h_{A-i}). \tag{2}
$$
Equality requires every compression at each $i$ to equal $h_{A-i}I$, independent of all choices. For $t$ above both the largest selected norm and $\lambda_A$, induction using (1), (2) and strict monotonicity gives $h_A\ge g_A$. The latter diverges at $\lambda_A$ from above. A strictly smaller largest norm is impossible.

## Equality at a single parameter

Suppose every full sum is bounded by $tI$ at $t=\lambda_K$. Every proper sum has a positive gap there, since averaging the omitted settings adds $(\sum_{i\notin B}w_i)I/n$. For $B=K-i$ the compression argument gives $w_iC\le I$. Its mean satisfies
$$
 1/w_i\ge h_B\ge g_B=1/w_i
$$
at this $t$. Thus every eigenvalue equals $1/w_i$. Descend through the proper subsets. Equality $h_A=g_A$ forces equality term by term in (2) and in comparison to (1), giving $h_{A-i}=g_{A-i}$ and the scalar compression identities. In all,
$$
 V_i^*R_BV_i=g_B I \qquad(i\notin B). \tag{3}
$$
Taking $B=\{j\}$ and expanding the one-projection inverse gives $P_iP_jP_i=P_i/n$ for every pair of different settings. The range maps in both directions are injective on their domains, so all outcome ranks agree and equal $d/n$.

## Extracting cycles and proving the converse

For $i\notin B$ put
$$
 C_i(B)=\sum_{(j_1,\ldots,j_s)\text{ ordering }B} V_i^*P_{j_1}\cdots P_{j_s}V_i,\qquad C_i(\varnothing)=I .
$$
The algebraic condition says $C_i(B)=|B|!n^{-|B|} I$ for the full remaining set. This implies all smaller identities by summing out one setting at a time, since deleting one letter leaves the same number of insertions in each shorter order.

For $T$ omitting $i$, assume (3) for all compressions at $j\in U\subseteq T$ with residual set $U-j$. Then
$$
 V_i^*R_T V_i =
 \sum_{B\subseteq T}
 \frac{\mu_{T\setminus B}(t)}{\mu_T(t)}
 \frac{\prod_{j\in B}w_j}{t^{|B|+1}} C_i(B). \tag{4}
$$
Indeed expand $t R_U=I+\sum_{j\in U} w_j V_j V_j^* R_U$, replacing $V_j^*R_U$ by $(1-w_jg_{U-j})^{-1}V_j^*R_{U-j}$. Each step deletes the chosen letter. The factors $\mu_{U-j}/\mu_U$ telescope, and stopping at the identity produces every ordered subset once. This is a weighted variant of the deletion expansion in the Omega Institute's [all-order resolvent argument](https://github.com/the-omega-institute/trureturing-source-theories/blob/1dc9a0f6aac8269d8bc104549920416e618b450f/docs/develop/theory/MUB_DESIGNOLLE_FARKAS_ALL_ORDER_UNBIASED_EQUIVALENCE.md). Here it is used at just one parameter to extract rigidity.

At equality, induct on $|T|$ in (4). All shorter cycles are fixed. The left side is (3) and the last coefficient is positive, so $C_i(T)$ is constant across choices of outcomes in $T$. Its average is $|T|! n^{-|T|} I$ by completeness. This proves necessity.

Conversely take algebraic measurements. The two-setting identities imply equal ranks as above. Work at large $t$ with arbitrary positive weights. Induct on $|T|$, starting with the empty determinant $t^d$ and empty compression $I/t$. Given (3) for smaller residual sets, the determinant lemma at $j\in T$ gives
$$
 \det(tI-S_T)=\mu_{T-j}(t)^r(1-w_jg_{T-j})^r=\mu_T(t)^r .
$$
Then (4) makes every outside compression scalar, independent of the outside outcome. Its scalar is $\operatorname{Tr}R_T/d=g_T$ by summing over that outcome and logarithmically differentiating the determinant. This completes the induction. Polynomial identity extends the formula to every $t$, and continuity allows zero weights.

The Omega Institute established the algebraic–spectral equivalence separately. The implication here starts with a bound on the largest eigenvalue alone. The selected-sum theorem concerns an upper bound on visibility. It does not establish a universal lower bound on visibility or settle the SOS hierarchy conjecture.

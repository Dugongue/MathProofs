# A ballot tableau rule one step below a Kronecker stability bound

Write the three partitions of $n$ as $\lambda=(n-a,\alpha)$, $\mu=(n-b,\beta)$, $\nu=(n-c,\gamma)$, where $a,b,c$ are the sizes of their tails. Arrange the inputs so $a\ge b,c$, and then so $\beta_1\le\gamma_1$, with missing parts zero. Resolve ties deterministically. Put

$$
 d=b+c-a,\qquad h=\lambda_1-\lambda_2.
$$

We give a positive reduction for $g_{\lambda,\mu,\nu}$ when $h\ge d-1$. It uses Littlewood–Richardson tableaux and Kronecker objects of size at most $d$. For $h\ge d$ the usual stable formula suffices. **At $h=d-1$ one extra test on a tableau replaces a subtraction.** In one case the test just asks whether an entry in the first row exceeds one.

Here are consequences for [ProofAtlas 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json).

* When $d=1$ the rule works for every $h$ and uses ordinary tableaux alone.
* Throughout $h\ge d-1$ it gives polynomial-size witnesses with polynomial-time verification when $d=O(\log^2 n)$, for unary inputs. The same holds without a bound on $d$ if a tail is a hook or has at most two rows or two columns, using the cited rules for those shapes.
* The jump in multiplicity on adding one box to each first row at $h=d-1$ realizes every Littlewood–Richardson coefficient, even at $d=1$.

This is a restricted result. The proof of the reduction works for arbitrary $d$ in the indicated range of $h$. It does not supply polynomial witnesses for arbitrary smaller Kronecker objects. The arguments are written proofs for review, without a claim of priority.

## 1. The two terms to be compared

Write $c^A_{B,C}$ for the Littlewood–Richardson coefficient, with a tableau of shape $A/B$ and content $C$. Rows are weakly increasing, columns strictly increasing. The reading word goes right to left within rows, top to bottom. The ballot condition means that in every prefix the number of each letter is at least the number of the next one. For three subscripts use two tableaux via

$$
 c^A_{B,C,D}=\sum_Q c^Q_{B,C}c^A_{Q,D}.
$$

Order the factors as written. Let $R$ be the reduced Kronecker coefficient of $\alpha,\beta,\gamma$. [Briand, Orellana and Rosas, Theorem 1.1 and Lemma 2.1](https://arxiv.org/pdf/0907.4652) give both the correction formula and Littlewood's positive expansion

$$
 R=\sum g_{u,v,z}\,
 c^\beta_{u,s,t}\,
 c^\gamma_{v,t,r}\,
 c^\alpha_{z,s,r}. \tag{1}
$$

The sum runs over partitions $u,v,z,s,t,r$ with $|u|=|v|=|z|=k$. Empty partitions are allowed. Size balance forces $k+2|t|=d$. In particular the reduced coefficient vanishes when $d<0$ and is $c^\alpha_{\beta,\gamma}$ when $d=0$.

In the correction formula, delete row $i$ of $\lambda$ and add one cell to each earlier row. Use the resulting partition in place of $\alpha$ in the reduced coefficient, with alternating signs starting positive at $i=1$. The sizes of these partitions are $n-\lambda_i+i-1$ and increase strictly. At $i=2$ the increase over $a$ is $h+1$. Thus for $h\ge d$ we get $g_{\lambda,\mu,\nu}=R$. If $h=d-1$, set

$$
 A=(\alpha_1+d,\alpha_2,\ldots).
$$

The term at $i=2$ now has size $b+c$, and both $b,c$ are positive because $d\le\min(b,c)$. Only the first two terms survive as possible contributions, giving

$$
 g_{\lambda,\mu,\nu}=R-c^A_{\beta,\gamma}. \tag{2}
$$

At $n+1$ with tails unchanged the coefficient is $R$. The bound $h=d$ is sufficient for stability and need not be sharp for a particular triple.

## 2. Distinguishing one part of the positive count

The objects of (1) consist of the six partitions, one object for $g_{u,v,z}$ and the intermediate shapes and tableaux for the three triple coefficients. Use exactly one empty marker for $g_{u,(k),u}=1$, since a row labels the trivial representation. Throughout, $(0)$ denotes the empty partition.

Assume $h=d-1$ and put $x=\max(0,\beta_1-\alpha_1)$. Use the ordinary count (1) unchanged in either of the following cases.

* $\beta$ is not contained in $A$.
* $2x>d$.

In the first case the correction is zero. In the second, assuming containment, at most $d-x$ columns beyond column $\alpha_1$ meet $A/\beta$. There are at most $\alpha_1+d-x$ columns available for the $\gamma_1$ ones, but $\gamma_1\ge\beta_1=\alpha_1+x$ is larger.

Otherwise form

$$
 B=(\beta_1-x,\beta_2,\ldots),\qquad
 k=d-2x,\qquad m=d-x .
$$

Here $B\subseteq\alpha$, and $B$ is a partition since $\beta_2\le\alpha_2$. Choose $u\subseteq B$ by taking the first $k$ boxes in row order from top to bottom, left to right. This is possible since $k\le b-x$. In each column of $B/u$ enter $1,2,\ldots$ from top to bottom. Call this filling $T$ and its content $s$. It is an LR tableau. The column tops move weakly upwards as one moves right, so the rows are weakly increasing. Each letter greater than one has its predecessor above it in the same column, giving the ballot property.

Distinguish the following part of (1), allowing $r$ to vary.

* Set $v=(k)$, $z=u$ and $t=(x)$. Use $u,s$ just chosen.
* For $\beta$ use intermediate shape $B$, tableau $T$ and the unique row filling of $\beta/B$ with $x$ ones.
* For $\gamma$ use intermediate shape $(m)$ and the unique LR filling for $c^{(m)}_{(k),(x)}$. Leave the last tableau free.
* For $\alpha$ use intermediate shape $B$ and tableau $T$. Leave the last tableau free.

In total this part has size

$$
 \sum_r c^\gamma_{(m),r}\,c^\alpha_{B,r}
 = [s_\gamma]\,s_{(m)}s_{\alpha/B}. \tag{3}
$$

The symbol $[s_\gamma]$ takes a Schur coefficient. The equality follows by expanding the skew Schur function.

## 3. The positive rule

Keep every object outside the distinguished part. **In place of the distinguished part** take ballot semistandard tableaux of content $\gamma$ on the following diagram. Place a detached row of length $m$ strictly above and entirely to the right of $\alpha/B$. Retain only tableaux satisfying the following condition.

* If $x>0$, retain none.
* If $x=0$, retain the tableau precisely when the first row of $\alpha/B$ contains an entry greater than one. The row index here is that of $\alpha$, even if some skew rows are empty.

The detached row is part of the tableau. There is no extra choice of $r$ or of the two free tableaux in this alternative.

**Proof.** Before the retention test these tableaux count (3). The detached diagram is a skew shape and its Schur function factors because its pieces share neither rows nor columns. Its detached row consists entirely of ones by the ballot condition.

When $x>0$, the first row of $\alpha/B$ is empty. The first row of $A/\beta$ has length $m$ and lies entirely to the right of all lower rows. The remaining rows coincide with those of $\alpha/B$. Hence all the tableaux in (3) count the correction in (2).

When $x=0$, slide the detached row to the right end of the first row of $\alpha/\beta$. The word is unchanged, and no new cell has a cell below it. The only possible failure is a decrease in the row at the join. This happens exactly when an entry in the original first row exceeds one. Every successful filling gives an LR tableau of $A/\beta$, and detaching the last $d$ entries of its first row reverses this operation. The successful fillings therefore count the correction. Retaining the failures proves the rule. $\square$

**Example.** Take $\lambda=(3,2,1,1)$, $\mu=(5,1,1)$ and $\nu=(3,3,1)$. Then $d=2$, $h=1$, $x=0$. The detached row has two ones. The two remaining cells of $\alpha/\beta$ are in positions $(1,2)$ and $(3,1)$. They read either $1,2$ or $2,1$. The second choice survives. There is one other object of (1) outside the distinguished part. The answer is two, and extending the first rows gives three.

## 4. Certificate size

The reduction needs at most one smaller Kronecker object in any witness. For $d=1$ we have $k=1$ in (1), so the factor is always one. In this case the ordinary objects are equivalently a removable corner of each tail and an LR tableau for the three remaining shapes. This follows by grouping the one-box factor with a different factor if necessary. For the local test of Section 3 use the grouping specified in (1).

For unary inputs, all auxiliary partitions and tableaux outside the smaller Kronecker factor have polynomial size. Checking each condition, including equality with the distinguished choices, takes polynomial time. The disjoint alternatives require one tag. Use a fixed canonical encoding and zero padding so that representations of the same object are never counted twice.

The following are sufficient ways to complete a polynomial-time verifier.

1. If $d\le C\log^2(2+n)$ for any fixed $C$, one may use a positive integer label at most $g_{u,v,z}$, computing just this small bound by the ordinary character formula. To see the time bound, there are $\exp(O(\sqrt{k}))$ partitions through size $k$. Indeed evaluate the partition generating product at $q=e^{-1/\sqrt k}$ for $k>0$. Its logarithm is $\sum_{j\ge1}1/(j(e^{j/\sqrt k}-1))=O(\sqrt k)$, and $q^{-k}=e^{\sqrt k}$. The Murnaghan–Nakayama rule for a fixed cycle type can be evaluated by memoizing subshapes and the remaining suffix of the cycle type. Even trying every subpartition for a removable border strip stays within $\exp(O(\sqrt k))$ times polynomial factors. The character sum uses the same time bound, with polynomial bit lengths by the factorial bound on dimensions and common denominator $k!$. This variant uses signed arithmetic in the small verifier.
2. Each of $u,v,z$ is contained respectively in $\beta,\gamma,\alpha$ for a nonzero term, by the ordinary LR rule. A nonempty subpartition of a hook is a hook. Thus if one tail is a hook use the colored tableaux of [Blasiak](https://arxiv.org/abs/1209.2018) in [Liu's simplified rule](https://arxiv.org/abs/1412.2180). The shape, color, order and ballot tests on explicitly listed cells take polynomial time.
3. If any tail has at most two rows, use the marked forest theorem and unary verification of [Lauda and Panova, Theorem 1.1 and Proposition 6.5](https://arxiv.org/pdf/2612.11653). If it has at most two columns, transpose that smaller partition and one other, which preserves multiplicity by twisting twice by the sign representation. This case uses the recent forest preprint. In particular this includes instances with a three-row input and no bound on the numbers of rows in the other two inputs.

Use the trivial marker for empty or trivial factors whenever applicable. Where several methods apply choose one in advance. The resulting counts are in $\#\mathrm P$ on the stated classes (extend by zero outside each class). No multiplication by the number of ways of choosing a method is intended.

## 5. Hardness already at the boundary

We give separate count-preserving reductions for the ordinary coefficient and the jump, both with $d=1,h=0$. Write $c^E_{P,Q}$ for an arbitrary LR coefficient with $|E|=|P|+|Q|>0$.

**Ordinary coefficient.** Let $l=\ell(E)$ and assume $\ell(P),\ell(Q)\le l$, since otherwise the answer is zero. Pad the three shapes to $l$ parts and put

$$
 P'=P+(1^l),\qquad Q'=Q+(1^l),\qquad E'=E+(2^l).
$$

Then $c^{E'}_{P',Q'}=c^E_{P,Q}$ by tensoring both factors by the determinant representation of $\mathrm{GL}_l$. Equivalently multiply both Schur polynomials in $l$ variables by the product of all variables. Choose $M=|E|+2$ and take

$$
 \alpha=(2M+1,E'),\qquad \beta=(M,P',1),\qquad
 \gamma=(M,Q',1),\qquad n=|\alpha|+2M+1 .
$$

These tails give partitions with $d=1,h=0$ and $a\ge b,c$. The correction in (2) vanishes since its outer first part $2M+2$ exceeds the sum $2M$ of the two inner first parts. Indeed in an LR filling the skew first row must consist entirely of ones.

At $d=1$, grouping (1) by Pieri gives the sum of $c^{\alpha^-}_{\beta^-,\gamma^-}$ over one corner deletion from each tail. The same first-row bound forces deletion from the first row of $\alpha$ and prohibits deletion from the first rows of $\beta,\gamma$. Now the outer first part is exactly the sum of the inner first parts. Erasing all three first rows preserves the coefficient. The skew first row consumes all ones, and the lower rows form the smaller LR tableau after decreasing each entry by one. Conversely the first row supplies enough ones for the ballot test, and every cell below it has larger entry.

With those rows erased the outer shape has length $l$, so both inner shapes must have length at most $l$ by containment and symmetry. Hence the bottom singleton in each of $\beta,\gamma$ must have been deleted. What remains is exactly $c^{E'}_{P',Q'}$. This proves equality for one ordinary Kronecker query.

**Jump.** Choose $M=|E|+2$ again and take instead

$$
 \alpha=(2M-1,E),\qquad \beta=(M,P),\qquad
 \gamma=(M,Q),\qquad n=|\alpha|+2M-1 .
$$

Here again $d=1,h=0$. Equation (2) identifies the jump at the next size with $c^{(2M,E)}_{(M,P),(M,Q)}$. Erasing the three first rows as above gives $c^E_{P,Q}$.

Both constructions have linear total size in unary. For exceptional zero or empty cases use the same constructions on the fixed zero and unit LR examples $c^{(3,1)}_{(1,1),(1,1)}=0$ and $c^{(2)}_{(1),(1)}=1$. The jump has LR witnesses by (2), and the ordinary coefficient has the tableau witnesses above. Thus using [Panova's unary hardness theorem, Theorem 6.2](https://hexagonmath.org/pdf/2611.01117v1), each is $\#\mathrm P$-complete under deterministic polynomial-time Turing reductions on the boundary $d=1,h=0$. This complexity conclusion relies on that preprint. The two count-preserving identities are independent of it. Hardness of exact counting here implies no hardness statement about deciding positivity.

## 6. Finite checks

For $1\le n\le10$, keeping the first argument distinguished and sorting the other two by first tail part and then lexicographically by tail, there were 3,260 triples with $a\ge b,c$, $d\ge1$ and $h=d-1$. The value of (1) from direct LR enumeration and small character sums agreed with the ordinary character sum plus $c^A_{\beta,\gamma}$ in all cases. In 962 cases the correction was positive.

The two initial exclusions left 2,399 triples. A separate count used chains of states encoding the ballot counts so far, the last letter in each column and the preceding row index and letter. Each move adds one legal entry in reading order. Starting at the empty state and summing over predecessor states counts all fillings. The counts for the detached diagrams agreed with (3), and the glued counts agreed with $c^A_{\beta,\gamma}$. The jump padding identity also agreed with direct LR counts for all 4,658 triples $E,P,Q$ of total outer size one through eight with the two inner lengths at most the outer length. The ordinary padding identity was checked through outer size five using the three corner deletions. These tests check examples only.

# An antipodal Fourier estimate and abundant elements in union-closed families

Let $F$ be a finite family of subsets of $V$ closed under pairwise union, with $n=|V|\ge2$. Write $m=|F|$, $d=2^{-n}m$, and put

$$
\beta=\frac{13+\sqrt{19}}{96},\qquad
d_*=\frac18+\frac{\beta}{2}=\frac{37+\sqrt{19}}{192}.
$$

**Theorem 1 (directional densities).** Suppose that for every ordered pair of distinct points $i,j$ the fraction of the whole cube consisting of members containing $i$ and missing $j$ is at least $s/4$, where $\beta\le s\le1$. Then

$$
\sum_{A\in F}(2|A|-n)\ \ge\
\frac{s-\beta}{1-s+\beta}\, U,\qquad
U=\#\{(A,i): A\in F,\ i\notin A,\ A\cup\{i\}\notin F\}.
$$

In particular some point is in at least half the members. If $s>\beta$ and $F$ is not the full cube, some point is in strictly more than half.

**Theorem 2 (two deletions).** If $d\ge d_*$ and for every distinct $i,j$ at most $2^{n-4}$ members miss both, then either $F$ is the full cube or some point belongs to strictly more than half the members.

**Corollary using Bai's local theorem.** Every finite union-closed family with a nonempty member and density at least $d_*$ on its union has a point in at least half its members.

Compare X. Bai, [*The union-closed sets conjecture for dense families*](https://doi.org/10.5281/zenodo.25519906), 22 December 2026, Theorems 1.1, 1.3, 1.5 and 2.1. The directional threshold here is $\beta/4$ in place of $35/768$, and the density threshold in the corollary is approximately $0.215411$ in place of $83/384$. The new step is to estimate inverse Fourier degree on a derivative by retaining the support of its antipodal difference. We give the boundary argument of Bai in the form needed here, so that only the corollary requires the local theorem from that preprint. We do not address all densities.

## 1. A bound for arbitrary indicators

Use uniform measure and the orthonormal Walsh characters on a sign cube. Write $W_k(g)$ for the sum of squared Fourier coefficients at degree $k$. For any indicator $g$ of mean $a$ we have

$$
\sum_{k\ge1}\frac{W_k(g)}{k+1}\le 2\beta a. \tag{1}
$$

Assume $a>0$. Let $O$ be the event $g(x)\ne g(-x)$ and write $\Pr(O)=2b$. Thus $0\le b\le \min(a,1/2)$. The total odd Fourier mass is the squared norm of $(g(x)-g(-x))/2$, hence $b/2$.

If $W_1>0$, let $L$ be the linear part divided by its norm. Then $\mathbb E L^2=1$ and $\mathbb E L^4\le3$ by expanding the fourth power of a sum of independent signs. Consequently

$$
\sqrt{W_1}=\mathbb E[gL]\le\tfrac12\mathbb E[1_O|L|],
\qquad
\mathbb E[1_O L^2]\le 2b+\sqrt{2b(1-2b)\cdot 2}.
$$

The second bound is Cauchy–Schwarz on the covariance. Applying Cauchy–Schwarz to the first gives $W_1\le b(b+\sqrt{b(1-2b)})$, also true if $W_1=0$.

Bound the weights of even positive degrees by $1/3$ and those of odd degrees above one by $1/4$. The left side of (1) is at most

$$
\frac{a-a^2}{3}-\frac b{24}+\frac{W_1}{4}
\le \frac{a-b}{3}+
 b\left(\frac7{24}-\frac b{12}+\frac{\sqrt{b(1-2b)}}4\right).
$$

Here we used $a^2\ge b^2$. With $z=4b-1$ the parenthesis is $(13-z+3\sqrt{2}\sqrt{1-z^2})/48$, at most $(13+\sqrt{19})/48=2\beta$. This proves (1) since $2\beta>1/3$.

## 2. From derivatives to expansion

For a down-set $Q$ in a cube, put $q=\Pr(Q)$ and $t_j=\Pr(Z\in Q,\ j\notin Z,\ Z\cup\{j\}\notin Q)$. Take $t=\max_j t_j$ and $I=\sum_j t_j$. We use cubes with at least one coordinate. We claim

$$
q(1-q)\le \sum_j t_j(t_j+\beta)\le I(t+\beta). \tag{2}
$$

Indeed the difference $g_j$ of the absent and present slices of $1_Q$ is an indicator on the remaining cube with mean $2t_j$. Its coefficient at $S$ is twice the coefficient of $1_Q$ at $S\cup\{j\}$, taking absent as the positive sign. Counting each nonconstant coefficient once gives

$$
q(1-q)=\frac14\sum_j\sum_{k\ge0}\frac{W_k(g_j)}{k+1}.
$$

Use (1) on the positive levels and $W_0(g_j)=4t_j^2$ to obtain (2).

If $q+t\le1-s$, we have $1-q\ge s>0$ and

$$
t+\beta\le 1-q-(s-\beta)\le(1-q)(1-s+\beta).
$$

Therefore $I\ge c q$, with $c=1/(1-s+\beta)$.

## 3. Counting boundary edges

For a family $R$ write $e(R)$ for the number of upward edges leaving it. If a down-set $B$ satisfies $e(Q)\ge c|Q|$ for every down-set $Q\subseteq B$, then the same is true for every $R\subseteq B$. Indeed take a largest maximizer of $c|R|-e(R)$ inside $B$. For any coordinate let $P,T$ be its absent and present slices. Replace these by either $(P\cup T,T)$ or $(P,P\cap T)$. Both choices stay inside $B$. Their mean size is unchanged and each has the same number $|P\setminus T|$ of exiting edges along the coordinate. The mean boundary in other directions cannot increase by submodularity of the directed cut (apply it to each edge separately). Both choices therefore maximize, and the size rule forces $T\subseteq P$. This proves the claim.

For fixed $i$, work on the cube on $V\setminus\{i\}$. Let $F_0,F_1$ be the absent and present slices, and let $B$ consist of sets containing no member of $F_1$. For every down-set $Q\subseteq B$ its density in the slice missing $j$ is $q+t_j$, at most $1-s$ by Theorem 1's hypothesis on $F_1$. Hence $e(R)\ge c|R|$ for every $R\subseteq B$ by Section 2 and the preceding argument.

For $Z\in B$ containing a member of $F_0$, let $A=M_0(Z)$ be the largest such member, which exists by union closure. For each possible $A$ let

$$
\mathcal S_A=\{S\subseteq V\setminus(A\cup\{i\}): A\cup S\in B,\ M_0(A\cup S)=A\}.
$$

This is a down-set. For $A\subseteq A'$ among these indices, $\mathcal S_{A'}\subseteq\mathcal S_A$, since every member of $F_0$ inside $A\cup S$ then lies inside $(A\cup S)\cap A'=A$. So $v(Z)=1/|\mathcal S_A|$ is increasing within $B$, assigning zero when $M_0$ is undefined. Also $\sum_{Z\in B}v(Z)=|F_0\setminus F_1|$, since $A\in F_0$ contains a member of $F_1$ exactly when $A\in F_1$, by union closure.

Apply the expansion inequality to positive superlevel sets of $v$. They have no upward exits inside $B$. Integrating gives

$$
c|F_0\setminus F_1|\le\sum_{Z\in B,\ j\notin Z,\ j\ne i,\ Z\cup\{j\}\notin B}v(Z). \tag{3}
$$

Send each nonzero term to a downward exit of $F$. Let $C'$ be the union of all members of $F_1$ inside $Z\cup\{j\}$. It contains $j$ and contains $A=M_0(Z)$ by closure under union with $A$. Write $C'=A\cup S_0\cup\{j\}$, with $S_0\subseteq Z\setminus A$. The exit is from $C=C'\cup\{i\}$ to $T=C\setminus\{j\}$. No member of $F$ inside $T$ contains $i$, and the largest member inside $T$ is $A$.

For a fixed receiving exit, $T$ determines $A$, and there are at most $r=|T\setminus A|$ possibilities for $i$. For each, the set $S_0=T\setminus(A\cup\{i\})$ is fixed. The total weight sent for this $i$ is at most the fraction of $\mathcal S_A$ containing $S_0$, at most $2^{1-r}$ by deleting arbitrary subsets of $S_0$ in the down-set. Thus the total is at most $r2^{1-r}\le1$.

Sum (3) over $i$. The left side is $cU$, so the number $D$ of downward exits satisfies $D\ge cU$. Cancellation of internal cube edges gives $\sum_{A\in F}(2|A|-n)=D-U$. If $U=0$ and $F$ is proper, $D>0$ by connectivity and nonemptiness. This proves Theorem 1.

## 4. Density

Under Theorem 2's assumptions, suppose no strict majority exists. At least $m/2$ members miss $j$, so at least $m/2-2^{n-4}$ contain $i$ and miss $j$. Apply Theorem 1 with $s=2d-1/4>\beta$ (the density is rational and $d_*$ irrational). The counts force $s\le1$. The strict conclusion applies unless $F$ is the full cube.

For the corollary with $n\ge4$, if the two-deletion hypothesis fails, the cube on $Y=V\setminus\{i,j\}$ contains more than $2^{|Y|}/4$ members, including a nonempty one. Bai's local theorem gives a point of $Y$ in at least half of $F$. Otherwise use Theorem 2. For $n\le3$ a singleton member gives the claim by adjoining it to members missing its point, and without singletons every nonempty member has size at least two. In that case if there are at least three nonempty members the mean size is at least $3/2$, and one or two nonempty members have a common point. This completes the deduction.


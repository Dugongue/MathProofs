# Two leading rows and a hook in Foulkes' conjecture

For $1\le a<b$ write $\Delta_{a,b}=h_b[h_a]-h_a[h_b]$, using complete symmetric functions and plethysm. For every $1\le k<a$ we give one product for all Schur coefficient differences at shapes

$$
\lambda=(ab-k-1-n,n,2,1^{k-1}).
$$

At consecutive degrees the product is the character of a tensor product of two exterior powers of binary representations. This proves Foulkes' inequality on these shapes for $b=a+1$, with no bound on the number of rows. For arbitrary gaps the formula reduces the question on this family to the unimodality of explicit polynomials. The general Foulkes conjecture remains open here.

[Peng's fixed-dimension theorem](https://hexagonmath.org/pdf/2612.01518v1) gives eventual comparison with any fixed bound on row count. Lemma 2.1 there also gives the comparison for tails below the first two rows of size at most $b-a$ and for single columns. [Peng's quadratic-boundary paper](https://hexagonmath.org/pdf/2612.00293v2) proves the conjecture in orders through nine and further ranges. The older [hook and near-hook formulas](https://www.emis.de/journals/EJC/Volume_11/PDF/v11i1r11.pdf) include shapes with a hook plus one row. Here the extra box in row three permits two different kinds of contributions, which we combine before taking multiplicities.

## Product formula

Let $U$ be the standard representation of $\mathrm{SL}_2(\mathbb C)$ and $P_i=\mathrm{Sym}^i U$. Use the symmetric quantum integers $[j]=(z^j-z^{-j})/(z-z^{-1})$, so $[j]$ is the character of $P_{j-1}$ for $j>0$. Use factorials $[j]!=[1]\cdots[j]$, with empty product one, and Gaussian coefficients $B(N,j)=[N]!/([j]![N-j]!)$. Characters are evaluated at $\operatorname{diag}(z,z^{-1})$.

**Theorem 1.** Put $M=ab-2a-k^2-1$ and $n_0=a+k(k-1)/2$. Form the Laurent polynomial

$$
G_k=\frac{[b-a][a+b-k-1]!}{[a][b][k-1]![a-k-1]![b-k-1]!}. \tag{1}
$$

Then for every valid shape above

$$
[s_\lambda]\Delta_{a,b}
=[z^{ab-k-1-2n}](1-z^{-2})G_k. \tag{2}
$$

In particular the difference is zero below $n_0$ and is one at $n_0$ whenever that shape exists. The largest exponent in (1) is $M$, and all exponents have its parity.

**Corollary 2.** At $b=a+1$ the character becomes

$$
G_k=B(a-1,k-1)B(2a-k,a-k-1).
$$

It is the character of

$$
\bigwedge^{k-1} P_{a-2}\otimes
\bigwedge^{a-k-1} P_{2a-k-1}.
$$

Consequently every difference in (2) is nonnegative.

Indeed cancel the factorials in (1) and use the usual exterior power character, obtained by choosing subsets from the geometric progression of weights of $P_i$. Extraction in (2) takes the multiplicity of $P_{ab-k-1-2n}$ by subtraction of adjacent weights. This also gives equality or strictness at every legal $n$ by finite subset counts.

## Proof of the product

Use a binary alphabet $X=(z,z^{-1})$ and a further alphabet $Y$ of sufficiently many letters. Put $\nu_k=(2,1^{k-1})$. First find the coefficient $D_k$ of $s_{\nu_k}(Y)$ in $\Delta_{a,b}(X+Y)$.

In the smaller outer power, decompose $\mathrm{Sym}^b(U\oplus Y)$ by the number $i$ of letters from $Y$, giving $P_{b-i}\otimes \mathrm{Sym}^i Y$. Here we also use $Y$ for the corresponding vector space. An occurrence of $\nu_k$ permits only $i=0,1,2$ and at most one factor with $i=2$. Indeed the factors embed into tensor products, and a horizontal strip in this hook has size at most two. Removing a horizontal strip of size two leaves a column. The symmetric power of the $i=1$ summand is governed by the Cauchy identity.

With one double factor this gives the binary character

$$
\mathrm{Sym}^{a-k}(P_b)\otimes \bigwedge^{k-1}P_{b-1}\otimes P_{b-2}.
$$

With only single factors the character is

$$
\mathrm{Sym}^{a-k-1}(P_b)\otimes
\left(P_{b-1}\otimes\bigwedge^k P_{b-1}-\bigwedge^{k+1}P_{b-1}\right),
$$

where the parenthesis is the hook by Pieri. The larger outer power is obtained by interchanging $a,b$ throughout.

Set $C_k=[a+b-k]!/([k]![a-k]![b-k]!)$. The exterior and symmetric power formulas are $\mathrm{ch}(\bigwedge^u P_v)=B(v+1,u)$ and $\mathrm{ch}(\mathrm{Sym}^u P_v)=B(u+v,u)$. The subtracted exterior term is unchanged by interchange. The other two terms in the smaller outer power give

$$
C_k\left(\frac{[k][b-1]}{[b-k+1]}+
\frac{[a-k][b]}{[a+b-k]}\right).
$$

Subtracting this from its interchange gives

$$
D_k=[k]U_k+[k-2]U_{k-1},\qquad
U_j=\frac{[b-a][a+b-j-1]!}{[j]![a-j]![b-j]!}.
$$

Here $[k-2]=-1$ at $k=1$. The identities used are

$$
[b-k][a]-[a-k][b]=[k][b-a],
$$

$$
[a-1][b-k+1]-[b-1][a-k+1]=[k-2][b-a],
$$

both immediate from the definition. The difference at any column in $Y$ of height $j\le a$ vanishes, since a column uses only singles and its binary character is $C_j$. This includes the empty column.

## Removing the first two rows

Multiply $\Delta_{a,b}(X+Y)$ by the cross factor

$$
\prod_{y\in Y}(1-y/z)(1-yz).
$$

The coefficient of $s_{\nu_k}(Y)$ becomes

$$
\sum_{j=1}^k (-1)^{k-j}[k-j+1]D_j. \tag{3}
$$

Indeed by dual Cauchy a term from the cross factor for partition $\beta$ on $Y$ has coefficient $(-1)^{|\beta|}s_{\beta'}(X^{-1})$. Any prior subshape of $\nu_k$ contributing nontrivially must itself be $\nu_j$ since column terms vanish. The remaining skew diagram is a single column of size $k-j$, leaving the binary character $[k-j+1]$.

To see how (3) gives the Schur coefficients, keep the first two variables independent until the last step. Multiply also by the within-group Weyl factors $\prod_{i<j}(1-x_j/x_i)$ for each group, ordered with $X$ first. The full alternant identity extracts the Schur coefficient at any dominant monomial. The within-$Y$ factors give exactly the extraction in (3). In $X$ the total degree is fixed at $ab-k-1$, so specializing to $z,z^{-1}$ loses no coefficients. The last Weyl factor is $1-z^{-2}$. This proves (2) once (3) equals (1).

Substitution of the formula for $D_j$ combines neighboring terms by

$$
[k-j+1][j]-[k-j][j-1]=[k].
$$

Including the endpoints, (3) is $[k]\sum_{j=0}^k(-1)^{k-j}U_j$. Put $V_{-1}=0$ and $V_j=U_j[a-j][b-j]/([a][b])$. The identity

$$
[a-j][b-j]+[j][a+b-j]=[a][b]
$$

gives $U_j=V_j+V_{j-1}$. Hence (3) is $[k]V_k$, exactly (1), proving Laurent polynomiality. Taking highest exponents gives $M$, with leading coefficient one and with exponents differing by multiples of two. This proves all claims.

## A finite extension and a remaining inequality

Write $G_k=z^M g(z^{-2})$, with $g$ a palindromic integer polynomial of degree $M$. The comparisons for the whole family are equivalent to the coefficients of $g$ being nondecreasing through the middle. Indeed $n_0\ge2$, and each coefficient up to the middle corresponds to the valid $n=n_0+i$.

The accompanying integer program proves this comparison for every $a\le24$ and every $b>a$ on the stated shapes. If $k\ge a-1$, the smaller outer power has no such summand by Pieri since the shape has $k+2$ rows. For $b-a>k$ use the binary reduction of [Peng, Lemma 2.1](https://hexagonmath.org/pdf/2612.01518v1#page=3). The remaining 2,024 triples are tested by the program.

Here are details justifying packed arithmetic. In each tested case $b<2a$. Replace each $[j]$ of (1) by $(1-q^j)/(1-q)$ to obtain $g(q)$. Factor this as

$$
g(q)=B_q(L,b) B_q(b-1,k)
\frac{(1-q^{b-a})(1-q^k)}{(1-q^a)(1-q)},
\qquad L=a+b-k-1,
$$

where $B_q$ denotes the ordinary Gaussian polynomial starting with constant one. To bound coefficients, cancel $1-q$ against $1-q^k$. The product of the two Gaussian polynomials and the resulting geometric sum has nonnegative coefficients summing to at most $2^{L+b-1}k$. Division by $1-q^a$ takes partial sums along residues, and subtraction of the shifted copy cannot produce larger absolute values. Thus the base $B=2^{6a+6}$ is more than four times the bound.

Evaluate exactly at $q=B$ by integer division. With $m=\lfloor M/2\rfloor$, add $(B/2)\sum_{j=0}^m B^j$ to $(1-B)g(B)$. Its first $m+1$ digits are precisely the signed consecutive differences shifted by $B/2$ because no borrow or carry occurs at any of these places. A bit mask checks their high bits simultaneously. All runs use assertions. The independent small check uses symmetric group characters from power sums on 116 shapes, and an optional finite-domain elimination verifies subset counts for six consecutive-degree products.

The formula leaves a specific question for the remaining gaps. Is $g$ unimodal for every $a\ge25$, $2\le b-a\le k\le a-2$? This concerns only the stated hook tails. General partitions are outside this reduction.

[Back to overview](README.md)

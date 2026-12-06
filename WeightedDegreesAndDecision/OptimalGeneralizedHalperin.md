# The optimal generalized Halperin conjecture

Let $k$ be a field of characteristic zero. Give $P=k[x_1,\ldots,x_n]$ positive integer weights $w_1,\ldots,w_n$, and put $W=\max_j w_j$. Let $f_1,\ldots,f_m$ be nonzero weighted homogeneous polynomials of positive weights $d_1,\ldots,d_m$, where $m,n\geq 1$. Suppose $A=P/I$ is Artinian for $I=(f_1,\ldots,f_m)$.

**Theorem.** If $d_i>(m-1)(W-1)$ for every $i$, then $A$ has no nonzero $k$-linear derivation of strictly negative weight. This proves Conjecture 1.7 of Bingyi Chen and Stephen S.-T. Yau as stated over characteristic-zero fields. A zero generator can be deleted and the resulting threshold only decreases. A nonzero generator of weight zero gives the zero quotient, where the conclusion holds. [Chen and Yau, *On nonexistence of negative weight derivations on moduli algebras*, Conjecture 1.7](https://www.mathnet.ru/eng/sm10201)

## Proof

Write $P_q$ for the weight-$q$ part of $P$, interpreting $P_q=0$ for $q<0$. The ideals $\bigoplus_{q\ge b}A_q$ form a descending chain with zero intersection. As $A$ is Artinian, the chain is eventually zero. In particular each element of $A$ of positive weight is nilpotent.

Let $\delta$ be a nonzero derivation of weight $-s$, with $s$ a positive integer. For each $j$ choose $p_j\in P_{w_j-s}$ lifting $\delta(\bar x_j)$. We choose all $p_j$ with zero constant term. To justify this in weight zero, if a nilpotent $u$ satisfies $\delta(u)=c\in k^\times$, take the least $a\geq1$ for which $u^a=0$. Applying $\delta$ gives $a c u^{a-1}=0$, a contradiction in characteristic zero. For the zero quotient the theorem is immediate, so $k$ maps injectively into $A$ here.

Define the derivation $D=\sum_j p_j\partial/\partial x_j$ of $P$. It lifts $\delta$, preserves $I$, and maps the ideal $(x_1,\ldots,x_n)$ into itself. Its negative weight makes it locally nilpotent. Hence
$$
\Phi(g)=\exp(tD)g=\sum_{\ell\geq0}\frac{D^\ell g}{\ell!}\,t^\ell
$$
defines a $k$-algebra homomorphism $P\to P[t]$, by the iterated Leibniz rule. Evaluation at $t=0$ is the identity, so $\Phi(g)\neq0$ for $g\neq0$. Moreover $\partial_t\Phi(g)=\Phi(Dg)$.

Let $b_j=\deg_t\Phi(x_j)$ and $\lambda=\max_j b_j/w_j$. Since $D\neq0$, some $b_j\geq1$ and $\lambda\geq 1/W$. Also $s\lambda<1$. Indeed $D^{b_j}x_j$ is a nonzero element of the positive-weight ideal and has weight $w_j-sb_j>0$. For every nonzero weighted homogeneous $g$ of weight $d$, substitution into its monomials gives
$$
\deg_t\Phi(g)\leq \lambda d. \tag{1}
$$
Define $a_i=\deg_t\Phi(f_i)$ and $e_i=d_i-a_i/\lambda$. These are nonnegative defects $e_i$ by (1).

At least one $e_i$ is zero. Choose $j$ with $b_j/w_j=\lambda$. The class of $x_j$ is nilpotent, so for some $N\geq 1$ there is a homogeneous identity
$$
x_j^N=\sum_i h_i f_i,\qquad h_i\in P_{Nw_j-d_i}.
$$
The image of the left side under $\Phi$ has $t$-degree $Nb_j=\lambda Nw_j$, since $P$ is a domain. If all $e_i>0$, each nonzero term on the right would have $t$-degree at most $\lambda(Nw_j-d_i)+a_i<\lambda Nw_j$ by (1), a contradiction.

Start with an index $i$ of defect zero. If $a_i=0$, then $d_i=e_i=0$, contrary to $d_i>0$. For any index with $a_i>0$, write
$$
D f_i=\sum_j h_{ij} f_j,\qquad h_{ij}\in P_{d_i-s-d_j}.
$$
Every nonzero coefficient has $d_j<d_i$. The image of the left side has $t$-degree $a_i-1$, since it is $\partial_t\Phi(f_i)$ and $k$ has characteristic zero. Thus some nonzero term on the right has $t$-degree at least $a_i-1$. For its index $j$, (1) gives
$$
a_i-1\leq \deg_t\Phi(h_{ij})+a_j
 \leq \lambda(d_i-s-d_j)+a_j,
\qquad
e_j\leq e_i+\frac1\lambda-s. \tag{2}
$$
Repeat this step if $a_j>0$. The relation weights strictly decrease, so after $r\leq m-1$ steps we reach an index $\ell$ with $a_\ell=0$. Its defect is $d_\ell$, and (2) shows that
$$
\min_i d_i\leq d_\ell\leq r\left(\frac1\lambda-s\right)
\leq (m-1)(W-s)\leq (m-1)(W-1).
$$
This contradicts the hypothesis and proves the theorem.

## Refinements for a specified degree type

Set $S=\{\sum_j c_j w_j:c_j\in\mathbb Z_{\geq0}\}$ and $S_+=S\setminus\{0\}$. For $s\geq1$, consider only shifts for which some $w_j-s\in S_+$. Let $W_s$ be the largest such $w_j$. On the relation indices form the directed graph with edge $i\to j$ if $d_i-s-d_j\in S$. Let $L_s$ be the maximum length in edges of a directed path.

A sufficient vanishing criterion is $\min_i d_i>L_s(W_s-s)$ for every shift under consideration. In (2) every step follows an edge in this graph. Any nonconstant coordinate $\Phi(x_j)$ requires $p_j\neq0$, so it has $w_j\leq W_s$, and $\lambda\geq1/W_s$. The proof therefore bounds the terminal defect by $L_s(W_s-s)$. Shifts with $W_s$ undefined already have $\delta(\bar x_j)=0$ for every $j$.

Another sufficient criterion uses the spread $\Delta=\max_i d_i-\min_i d_i$. If $\Delta W<\max_i d_i$, then $A$ has no nonzero derivation of negative weight. Indeed $D^u f_i\in I_{d_i-us}$. A nonzero such polynomial in $I$ has weight at least $d_{\min}=\min_j d_j$, so $a_i\leq(d_i-d_{\min})/s$. At a zero-defect index $i$, this gives
$$
\frac1W\leq\lambda=\frac{a_i}{d_i}
\leq \frac{d_i-d_{\min}}{s d_i}
\leq \frac{\Delta}{\max_i d_i},
$$
contrary to the spread hypothesis.

## Sharpness

For any integers $W\geq2$ and $m\geq3$, take $x,y$ of weights $W,1$, and $I=(x,y^{W-1})^{m-1}$. Its $m$ minimal monomial generators have weights $(m-1)W-j$ for $0\leq j\leq m-1$, since they are $x^{m-1-j}y^{j(W-1)}$. Thus
$$
d_{\min}=(m-1)(W-1),\qquad
d_{\max}=(m-1)W,\qquad
\Delta=m-1 .
$$
The quotient is Artinian. The derivation $y^{W-1}\partial/\partial x$ carries a generator into a multiple of the next generator or to zero. Its image of $x$ survives in the quotient because $m-1\geq2$. This is the sharpness family from Chen and Yau with $w_2=1$. It attains equality in both numerical thresholds. [Chen and Yau, Example 1.8](https://www.mathnet.ru/eng/sm10201)

## Relation to the classical Halperin conjecture and prior work

Meier’s criterion identifies the classical positive-elliptic fibre question with vanishing of negative-degree derivations of its rational cohomology algebra. For a positively elliptic fibre expressed by $n$ even-weight generators and a homogeneous regular sequence of $n$ relations, the theorem proves rational $E_2$-collapse whenever the displayed degree bound or either refined criterion holds. An unrestricted positively elliptic algebra has no such imposed degree bound. [Meier, *Rational universal fibrations and flag manifolds*, Theorem A](https://doi.org/10.1007/BF01450686), [Kennard and Wu, *Halperin’s conjecture in formal dimensions up to 20*, introduction](https://doi.org/10.1080/00927872.2023.2186705)

Chen, Yau and Zuo proved a large-degree theorem with threshold $(m-1)(w_1w_2)^{n-1}$ for sorted weights $w_1\ge w_2\ge\cdots$ and $n\geq2$. Their proof descends in relation degree using an auxiliary weight on monomials. Here the $t$-degree of the exponential of a lift supplies the auxiliary degree and the identity for $x_j^N$ gives the starting equality. The 2026 work of Chen, Liu, Yau and Zuo proves vanishing for Jacobian ideals without a lower degree bound. Ma independently treats isolated complex weighted homogeneous hypersurface singularities and also uses weighted scaling of additive orbits. Both October papers concern gradient ideals. The statement proved here allows any list of weighted homogeneous generators of an Artinian ideal and uses the conjectured degree threshold. [Chen, Yau and Zuo, *Non-existence of negative weight derivations on positively graded Artinian algebras*, Main Theorem A and Theorem 4.1](https://doi.org/10.1090/tran/7628), [Chen, Liu, Yau and Zuo, *Non-existence of negative weight derivations on Jacobian algebras*, Theorem 1.1](https://arxiv.org/html/2610.25615v1), [Ma, *Non-existence of Negative Weight Derivations of the Moduli Algebras of Isolated Weighted Homogeneous Hypersurface Singularities*, Theorem 1.1](https://arxiv.org/html/2610.25177v2)


Aleksandrov’s 2026 paper claims the classical complete-intersection conjecture. Chen, Liu, Yau and Zuo identify a gap in §8 of that argument and give an example in which the contraction-extension step raises the dimension from zero to one. The vanishing theorem above uses Artinianness in the original ring through the identity for $x_j^N$. [Aleksandrov, *Derivations of Artinian complete intersections*](https://www.mathnet.ru/eng/aa1987), [Chen, Liu, Yau and Zuo, footnote 1](https://arxiv.org/html/2610.25615v1#S1)

# Clique restrictions, information and approximation

How much does a restriction on the use of variables cost? For CLIQUE the answer depends on the number of incident vertices and on the size of the clique sought. We give the full dependence and show that the same exponent governs the information needed to choose small span programs on a family of restrictions.

* [CLIQUE at every threshold](geometry.md) gives the classification over every field. Its proof includes a homogeneous ideal criterion for the absence of a small transversal in a uniform hypergraph.
* [Choosing a small span program](entropy.md) relates exact size to distributions testing size and error simultaneously. It determines the information and asymptotic list size for any finite dictionary at every required success fraction.
* [Affine descent](descent.md) characterizes polynomial Boolean circuit size by local shifted Hamming distance fits with corruption up to $1/(r+1+\lceil\varepsilon n\rceil)$ for every fixed $\varepsilon>0$. [Literal supports](support.md) give the corresponding real span program theorem with unbounded coefficients and both polarities.
* [Nearest tensors of bounded border rank](tensor.md) proves a global approximation theorem for a linear form times a quadric. It also exhibits two sections with the same points and different infinitesimal structure.

The first two results combine particularly well. Here we give **explicit distributions**, a quantitative bound for a single program and a matching order of information for adaptive selection. The circuit and tensor theorems are independent of this argument.

## A distributional rank bound

Use the constraint system in [Section 3 of the CLIQUE proof](geometry.md) with $h$ sites, $m$ arcs and alphabet size $\lambda$. Work over the reals or complex numbers. Let $\mu$ be the positive law obtained by independent uniform arc labels $x_e\in[\lambda]$, offering the resulting single option at each site. Let $\nu$ be the negative law obtained from independent fair bits $y_{e,j}$, offering the options whose induced divergence at the site equals its prescribed charge modulo two. The charges sum to one modulo two. Every option has a separate availability bit. These laws also describe the corresponding graph restrictions via Section 4 of that proof.

For a monotone span program $A$ of size $w$, write $a=\mu(A)$ and $b=\nu(A)$ for its acceptance probabilities. We claim

$$
a(1-4^h b)\ \le\ w\,2^h\lambda^{-h/10}. \tag{1}
$$

The bound concerns programs that can make mistakes on **both** sides.

**Proof.** Write $M(x,y)$ for the character sum matrix in the CLIQUE proof with $b$ there set to two. We use three properties established by its expansion.

1. The characters $\chi_x(y)=(-1)^{\sum_e y_{e,x_e}}$ are orthonormal under the uniform array law. In row $x$ the coefficient of $\chi_{x'}$ is the indicator of $x=x'$.
2. Every entry has absolute value at most $2^h$.
3. On the rectangle for any availability bit, where the positive offers it and the negative omits it, the rank is at most $2^h\lambda^{m-h/10}$. Indeed there are at most $2^h$ binary summands after cancellation.

Restrict the rows to the $l=a\lambda^m$ accepted labellings. Zero the columns where the program accepts a negative array. On the remaining rectangle the pairing of target expressions and separating functionals in the CLIQUE proof bounds the rank of the resulting matrix by $w\,2^h\lambda^{m-h/10}$. This use of the program requires correctness only on that rectangle.

Take the Fourier coefficients of each remaining row function, including its zeroed entries, against just the $l$ characters indexed by those rows. The resulting square matrix $H$ has no larger rank. Before zeroing it was the identity. By Bessel's inequality each row of $H-I_l$ has squared norm at most $4^h b$. On the kernel of $H$ the difference acts as minus the identity. Hence

$$
l-\operatorname{rank}H\le\|H-I_l\|_F^2\le l\,4^h b .
$$

Combining and dividing by $\lambda^m$ proves (1). $\square$

## The information cost at variable clique size

Let $E$ touch $t$ of $v$ vertices, let $k$ be the clique size, and put

$$
B=\min\{v-k,\ k\log_2(1+t/k)\},\qquad s=\min(k,t,v-k).
$$

There are absolute constants $c>0$ and $s_0$ with the following property. Whenever $s\ge s_0$, there is a subcube with all varying edges in $E$ and the two laws above such that for $L$ independent positive inputs, **the least mutual information needed for half the coordinates to succeed in expectation is $\Theta(LB)$ bits** under the following budgets.

* Mean program size is at most $2^{cB}$.
* Mean acceptance probability on a fresh independent negative input is at most $2^{-cB}$.

A selector sees the whole tuple before choosing the $L$ real or complex monotone span programs. Both averages include its randomness and all coordinates. Information is measured between the positive tuple and the tuple of programs. The upper bound even allows perfect success and zero false positives.

**Proof.** We choose the site count carefully because the same constant occurs in both budgets. Let $a_0=1204$ be the exponent in the option count. Write $R=\min(t,v-k)$ and $u=R/s\ge1$. We have

$$
s\le B\le 2s\log_2(1+u).
$$

For the lower bound use concavity of $\log_2(1+x)$ on $[0,1]$ when $t<k$. For the upper bound use $t\le 2R$ when $R\ge k$, and $B\le R/\ln 2$ otherwise.

Choose a sufficiently large absolute $C$ and put

$$
c=\frac1{100a_0 C},\qquad
h=\left\lfloor\frac{\min(s,B/(1000a_0))}{C}\right\rfloor,\quad
\lambda=\left\lfloor(R/(8h))^{1/a_0}\right\rfloor,\quad
J=h\log_2\lambda .
$$

Take $C$ large enough that $\log_2\lambda\ge 2000$ and $\log_2\lambda\ge a_0^{-1}\log_2(1+u)$, possible since $R/h\ge Cu$. Then take $s_0$ large enough that the floor in $h$ loses at most a factor two and the graph construction applies. The requirements $2h\le k$ and $8h\lambda^{a_0}\le R$ of Section 4 hold. We have

$$
h\le cB/10,\qquad 25cB\le J=O(B).
$$

Indeed when the minimum defining $h$ is $s$, we get $J\ge s\log_2(1+u)/(2a_0 C)\ge25cB$. Otherwise use $\log_2\lambda\ge2000$. For the upper bound $h$ is bounded above and below by absolute multiples of $s$, and $s\log_2(1+u)\le B$ since $\log_2(1+u)\le u$ for $u\ge1$ and $s\le k$.

From (1) we have $a\le 4^h b+w2^{h-J/10}$. Under the product of the marginal input and program laws for each coordinate, the average success probability is therefore at most

$$
2^{2h-cB}+2^{cB+h-J/10}=2^{-\Omega(B)}.
$$

As in [Corollary 2](entropy.md), the chain rule, data processing for the acceptance event and joint convexity lower-bound the information in bits by $L$ times the binary relative entropy between actual and independent average success. At actual success at least one half this is $\Omega(LB)$.

Conversely, return the conjunction of the $h$ offered bits on each sampled positive. It rejects every negative, accepts this positive and uses $h$ vectors, one distinct basis vector per bit with their sum as target. There are at most $\lambda^m$ choices since each positive comes from an arc labelling. The number of arcs is at most $602h$, so the tuple contains at most $602LJ=O(LB)$ bits of information. The size fits the cap for sufficiently large $s_0$. $\square$

The lower bound applies to a specified representation of the answers. Choosing a program and communicating the value of a function under a partition of its input are different tasks. No unrestricted communication or circuit lower bound is inferred.

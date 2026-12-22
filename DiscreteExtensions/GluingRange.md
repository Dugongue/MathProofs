# Exact ranges for Bell gluing with prescribed diagonal

Fix a complete family of $d+1$ mutually unbiased complex bases and omit one basis, used as the coordinate system. For a nonzero orthogonal projector $P$ of rank $r$ let $p_i=P_{ii}<1$, $D=\operatorname{diag}(p)$, $a=\max_i p_i$ and

```math
H=(I-D)^{-1},\qquad c=1/\operatorname{tr}(PH),\qquad u=(r-\sum_i p_i^2)/r^2.
```

The issue is how much information is lost by keeping only one basis distribution. It parallels the distinction between feasible statistics and realizing configurations in Claude's [note 201](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit). Related work includes [Zhu and Hayashi](https://arxiv.org/abs/1901.09772) on verification and [Needham and Shonkwiler](https://www.math.colostate.edu/~clayton/research/papers/sgframes.pdf) on frame connectivity.

## The coefficient

Use vectorized matrices with Hilbert–Schmidt inner product. For each rank-one projector $U$ from a retained basis form $|PUP\rangle\langle PUP|$ and sum them to obtain $R$. Let $\lambda$ be the greatest real number with $R\ge\lambda|P\rangle\langle P|$. This coefficient measures the amount of the ideal vectorized output in the positive operator.

The traceless diagonal spaces of the complete family are mutually orthogonal by unbiasedness and exhaust the traceless matrices by dimension. Each basis contributes its diagonal projection, including the scalar direction. Removing the omitted diagonal projection and compressing by $X\mapsto PXP$ therefore gives

```math
\lambda-1=\min_{X=PXP,\ \operatorname{tr}X=1} Q(X),\qquad Q(X)=\|X\|_F^2-\sum_i|X_{ii}|^2.
```

Indeed the full sum before removal is identity plus $|I\rangle\langle I|$. Test the compressed inequality on supported matrices and scale to trace one, since trace-zero tests hold automatically. Taking operator traces also gives $\operatorname{tr}R=r^2+r-\sum_i p_i^2$.

## Equality and stability

**Theorem.** We have $1+c\le\lambda\le1+u$. Lower equality holds exactly when $PD=DP$. Upper equality holds exactly when $B=PDP-(\sum_i p_i^2/r)P$ vanishes. More precisely,

```math
\lambda-1-c\ge(1-a)c^2\|PH(I-P)\|_F^2,
```

```math
\frac{\|B\|_F^2}{r^2}\le1+u-\lambda\le\frac{\|B\|_F^2}{r^2(1-a)}.
```

For supported $X$, $|X_{ii}|^2\le p_i\|Xe_i\|^2$, so $Q(X)\ge(1-a)\|X\|_F^2$. Under the trace constraint,

```math
Q(X)\ge\|X(I-D)^{1/2}\|_F^2
=c+\|(X-cPH)(I-D)^{1/2}\|_F^2.
```

Bound the last square below by $1-a$ times the unweighted square, then project on the right by $I-P$. Equality at $c$ forces $PH(I-P)=0$, hence commutation with $H$ and $D$ by adjunction. Conversely under commutation $cPH$ is feasible and attains equality column by column.

For supported trace-zero $Z$ expand

```math
Q(P/r+Z)=u-2\operatorname{Re}\langle B,Z\rangle/r+Q(Z).
```

The asserted bounds follow by sandwiching $Q(Z)$ between $(1-a)\|Z\|_F^2$ and $\|Z\|_F^2$ and completing squares, since $B$ is itself supported and trace zero.

## Filling the interval with the same diagonal

**Range theorem.** Suppose each distinct positive diagonal level $a_j$ has multiplicity $n_j\ge r$, and $k_j=n_ja_j$ is integral. Then every value of $[1+c,1+u]$ occurs at this exact diagonal. Two or more positive levels give a nondegenerate interval even with fixed rank and total agreement trace.

Partition $r$ rows into sets $J_j$ of sizes $k_j$. Take $U_j$ to be the first $r$ rows of the normalized Fourier matrix of order $n_j$. Concatenate the blocks

```math
F_j(t)=\operatorname{diag}_{i=1}^r\left(\sqrt{(1-t)\mathbf1_{\{i\in J_j\}}+tk_j/r}\right)U_j,\qquad 0\le t\le1,
```

inserting zero columns as needed. Then $FF^*=I_r$ by row orthogonality and the squared column norms are exactly $p$. Thus $P=F^*F$ has the required diagonal. At zero the row supports separate the levels, giving commutation with $D$. At one $FDF^*$ is scalar. These attain both endpoints.

Writing $X=F^*YF$ reduces the minimum to trace-one matrices of fixed size. The bound $Q(X)\ge(1-a)\|Y\|_F^2$ and trial value $u$ allow a single compact ball throughout, hence the minimum is continuous. Finally $c$ and $u$ are respectively the weighted harmonic and arithmetic means of $1-p_i$ divided by $r$, with weights $p_i/r$. This gives strict separation for distinct positive levels.

For instance in dimension seven the diagonal $(1/2,1/2,1/4,1/4,1/4,1/4,0)$ gives exactly $[1+3/10,1+5/16]$.

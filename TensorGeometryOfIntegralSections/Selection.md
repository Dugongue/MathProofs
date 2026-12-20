# Every integer fiber can be soluble while section existence is undecidable

There is a fixed smooth family of anchored rank-three matrix completions over the plane with coordinates $e,n$, having one prescribed entry per input, such that for every natural $e$:

1. Every integer $n$, including negative integers, has an integral rank-three completion. A total computable choice exists uniformly in both inputs.
2. Over each $\mathbb Z[1/p]$ there is an affine simultaneous completion, with the same right factor throughout the plane.
3. The set of $e$ admitting a polynomial integral completion in $n$ is computably enumerable complete. In fact a positive instance has an affine integral completion with fixed right factor.
4. On a negative instance **every** integral choice has some entry of absolute value at least $2^{n^2}$ at every integer $n$.

## The two branches

Take a complete computably enumerable set $S$ of naturals with integer polynomial certificate $F(e,w)=0$. Let $H(m,y,z)=0$ be an integer polynomial certificate of $y=2^{m^2}$ on all integer inputs $m$. Such a certificate exists by DPRM, for instance by using a nonnegative input $m^2$ and restricting the output to the naturals by four squares.

Use independent internal variables $s,e',m,w,y,z$. Take the residuals

$$
 s(s-1),\quad sF(e',w),\quad (1-s)H(m,y,z),\quad
 e-e',\quad (1-s)n-m .
$$

Multiply each by $h$ from [the open family](Open.md), then impose invertibility of 1 plus three times each resulting expression. On integral points the residuals must vanish. Setting $s=0$ always supplies a solution. Enumeration finds witnesses uniformly. If $e\in S$ take $s=1$, fix a certificate, and take $m=0$ and constant remaining internal variables. If $e\notin S$, $s=0$ is forced, so $y=2^{n^2}$. This precludes any polynomial integral section by growth.

## Transferring the estimates

In the circuit for the last two residuals compute $he$ and $[h(1-s)]n$ with the dedicated external rows of [the completion construction](Completion.md). Use no other occurrences of those inputs. At each prime inversion take $h=0$. On the integral positive branch $e$ is fixed and $h(1-s)=0$. All internal registers and columns are therefore constant on the respective sections. The master row for $y$ contains $y$ itself as an entry of the completed matrix. This proves all four assertions, including the growth estimate on negative instances. Polynomial section existence is also directly enumerable by testing polynomial identities.

The same argument transfers to [the two-copy observation problem](Powers.md) for **existence of polynomial sections**. On a negative instance a hypothetical polynomial vector assignment would give a polynomial normalized frame at each integer $n$. The frame determinants are integer polynomials taking only values $\pm1$ on infinitely many inputs, hence constant signs. Inverse frames then have polynomial entries. The normalized register $y$ would be polynomial, a contradiction. No literal entrywise bound of $2^{n^2}$ before normalization is required for this conclusion.

## Distinct quantifier questions

For the universal two-input family of [the open construction](Open.md), coverage of every natural fiber is $\Pi^0_2$-complete as the first input varies. The very same rank-three compiler preserves that result. The family in this note instead promises total coverage and tests existence of one polynomial choice. Deciding each individual input on the promised family needs no search. Constructing witnesses and identifying a regular choice are separate questions.

## Transfer to every nonzero bilinear map

Apply the order construction to the same two branches. Enforce integer membership of the internal integer variables by the number-ring definitions, guarding those tests by $h$ as in the open construction. For the positive branch choose constant witnesses for these definitions, including the ones for $m=0$. In an order $O$ clear the coefficients of $h(1-s)$ and $hm$ into $O$ before multiplying the former by the external input. Use the separate unit tests and linear lifts of [the bilinear model](Bilinear.md). This gives an affine integral section for each positive $e$, and affine sections after every prime inversion for all inputs.

Conversely any integral polynomial section gives polynomial normalized columns by the determinant argument. Projection to the order, and evaluation of the fixed integral basis combination representing $y$, produce a polynomial in $K[n]$. For $e\notin S$ this would take the values $2^{n^2}$ on all integers, impossible after any complex embedding of $K$. Thus the same completeness result under total coverage holds for the original bilinear format, including its smooth schematic closure.
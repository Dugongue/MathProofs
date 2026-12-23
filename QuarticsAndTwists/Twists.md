# Counting parameters of arithmetic tensor restrictions

The one-entry question in [Ganz](https://hexagonmath.org/2612.03148v1) suggests counting parameters where a fixed target becomes attainable. We count distinct parameters, regardless of how many maps realize the restriction. We also track the number of classes at each such parameter. All classes below are modulo the target action in [Geometry, Theorem 3](Geometry.md).

We take the following results as external inputs. Truth Mines contribution 404 on finite-fold representations enters through Geometry. For the analytic estimates we use three further Truth Mines contributions, in the precise forms below.

* Contribution 410, *Prove Granville’s integral twist conjecture with a power saving*, supplies the integral asymptotic in Theorem 1.
* Contribution 412, *Prove Granville’s asymptotic for rational points on quadratic twists in all genera at least two*, supplies its rational counterpart.
* Contribution 417 on rationally soluble superelliptic twists supplies the order of growth in Theorem 4.

Here a pencil means a source tensor depending affinely on one scalar. The transfer arguments do not require estimates on the least height of a rational point.

## Theorem 1. Two exponents in a fixed format, with free selection on the integral side

Fix an even integer $r\ge6$ and put $F(x)=x^r+1$. Let $I$ and $Q$ be the nonzero signed squarefree integers $d$ for which

$$
d y^2=F(x)
$$

has a solution over the integers and rationals respectively. List $I$ by increasing absolute value as $d_1,d_2,\ldots$. All its members are positive. Let $W_e$ enumerate the computably enumerable subsets of the positive integers.

There are a fixed integral tensor target and a fixed source with two variable diagonal entries $e,d$ in its matrix slices such that the following hold. Fixing any natural $e$ leaves just one varying entry. Throughout, count nonzero signed squarefree parameters of absolute value at most $D$.

* The rational spectrum is exactly $Q$, independently of $e$, with count $\sim c_Q D^{2/r}$.
* The integral spectrum is exactly $\{d_j:j\in W_e\}$. Every integral class set is finite. In particular, for $W_e$ all positive integers its counting function is
$$
M(D)=c_I D^{1/r}+O_{r,\epsilon}(D^{2/(3r-2)+\epsilon})
$$
for every $\epsilon>0$. Both constants are strictly positive.
* For each prime $p$, solubility over $\mathbb Z_p$ is independent of $e$ and is exactly local integral solubility of the twist. At every $d_j$, all local integral tests and the rational test therefore succeed for every $e$.

**Proof.** The polynomial is separable and has no rational zero. Thus $y\ne0$ is automatic. Contributions 410 and 412 give the displayed estimates for the two twist sets, since the least even degree at least $r$ is $r$. In particular $I$ is infinite. Membership of $I$ is decidable and each integral solution set is finite by the effective hyperelliptic bounds of Bérczes, Evertse and Győry, *Effective results for hyper- and superelliptic equations over number fields*, applied to $F(x)=d y^2$ over the ordinary integers. Thus the increasing listing and inverse index on its domain are computable.

Apply [Geometry, Theorem 1](Geometry.md) over the integers with base $(e,d)$ and desired integral image

$$
\{(e,d_j):j\in W_e\}.
$$

This set is computably enumerable by the preceding paragraph. Take the fiber product over the base with the displayed twist equation, using separate variables. In each fiber the product has a rational point precisely when the twist does, since the auxiliary factor has a rational point. Likewise for local integral points. The integral points are exactly a product of two finite sets for each nonzero $d$. Apply Geometry, Theorem 3 to this affine presentation. Its classification over the respective rings gives all the assertions. ∎

## Theorem 2. Exact arithmetic classification of normalized leading terms

For the single two-entry family of Theorem 1 let $N_e(D)$ count its integral successes. As $e$ varies, the possible limits of

$$
N_e(D)/(c_I D^{1/r})
$$

are exactly the left-$\Pi^0_2$ reals in $[0,1]$. The same list describes all upper limits. The possible lower limits are precisely the left-$\Sigma^0_3$ reals there. Here left refers to the complexity of the strict rational lower cut. In all three assertions restricting to pencils with many-one complete integral membership leaves the lists unchanged.

**Proof.** We have the exact identity $N_e(D)=|W_e\cap[1,M(D)]|$. Because each $d_j$ is positive, $M(D)$ visits every positive integer, in order, and the denominator is asymptotic to $M(D)$. Thus the three questions are exactly the density, upper density and lower density questions for c.e. sets. Apply Downey, Jockusch and Schupp, *Asymptotic density and computably enumerable sets*, Theorems 5.13, 5.6 and 5.7 respectively.

To get completeness, remove all powers of two from the index set and reinsert $2^k$ just when $k$ belongs to a fixed many-one complete c.e. set. The change affects at most $1+\log_2 m$ positions through $m$. Membership reduces to integral success by $k\mapsto d_{2^k}$ and integral success on squarefree parameters is itself c.e. ∎

## Theorem 3. Power savings with arbitrary degrees of unsolvability

Fix rational $0<a<1$, a c.e. set $C$ of positive integers and any nondecreasing unbounded computable function $h$ from positive integers to positive integers. There is a specialization with integral membership of exactly the Turing degree of $C$ and

$$
0\le N_e(D)-\lfloor aM(D)\rfloor\le h(M(D))
$$

whenever $M(D)>0$. Even for complete membership one may thus retain the error exponent of contribution 410 and the leading coefficient $ac_I$.

**Proof.** Take the decidable positions $j$ where $\lfloor aj\rfloor$ increases. In the infinite complement choose a computable strictly increasing sequence $b_k$ with $h(b_k)\ge k$ and $b_k\ge 2^k$. Add $b_k$ just for $k\in C$. This gives a c.e. set of indices of precisely the required degree, since the range of the increasing sequence and the inverse there are decidable and computable respectively. The two bounds on $b_k$ give both the claimed discrepancy and an independent logarithmic bound. Transfer by Theorem 1, using decidability of $I$ for the upper Turing reduction. The logarithmic error is absorbed by the power saving. ∎

## Theorem 4. Logarithmic factors and large finite class sets in one pencil

There is a single one-entry pencil whose rational success count on signed cubefree $0<|d|\le D$ has order $D^{1/3}(\log D)^2$. Its integral spectrum on those parameters is many-one complete. Every integral class set there is finite, and along the successful parameters its size eventually exceeds every total computable function of $|d|$.

**Proof.** Use the curve $d y^3=x^4+1$. Its rational success count is the quartic case of contribution 417. Indeed the polynomial is separable with no rational zeros, the genus condition $4+3+1<12$ holds, and the three candidate exponents in that result are $2/6,3/9,4/12$, all equal. Thus the maximum is attained three times.

The positive cubefree integers admitting integral solutions are decidable with finite solution sets at each parameter by the same effective bounds as in Theorem 1, now for exponent three. They are infinite because every positive value $x^4+1$ is a cube times a cubefree integer and a finite union of the solution sets would be finite. Write their increasing list as $b_1,b_2,\ldots$.

Fix a many-one complete c.e. set $C$ of positive integers. For an enumeration $\varphi_i$ of partial computable functions on natural numbers with natural values, prescribe the auxiliary integral image in coordinates $(d,z)$ by

$$
d=b_j,\quad j\in C,\quad
\left[z=0\ \text{or}\ \exists i\le d\ \bigl(\varphi_i(d)\downarrow\ \text{and}\ 0\le z\le\varphi_i(d)\bigr)\right].
$$

This is c.e. with finite sections at each $d$ because only finitely many indices are eligible. Apply Geometry, Theorem 1 and then treat $z$ as an unknown. Take the product with the cubic twist over $d$. Rationally one may always set $z=0$ and use a rational point of the auxiliary factor. Integrally the successful parameters are exactly $b_j$ with $j\in C$, giving completeness. Finiteness follows by the finite sections and finite fibers. For any total computable function of index $i$ and any success $d\ge i$ the number of distinct values of $z$ is at least $1+\varphi_i(d)$. Geometry, Theorem 3 transfers the whole product to restriction classes with a single variable diagonal entry. ∎

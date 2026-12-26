# Undecidable attainment with only one unit of rank uncertainty

**Theorem.** From a finite presentation of a group $G$ one can effectively construct a commutative algebra free of finite rank over the integers and a two-by-two matrix $H$ over it. After extension to every field $k$ the algebra $R$ is local Artinian with radical cube zero and residue field $k$. Put

$$
b_l=\operatorname{irank}_R(H^{\oplus l}),
$$

where inner rank is the minimum width of a free factorization. Always $l\le b_l\le l+1$, so the asymptotic rank $\lim b_l/l$ is one. There is the following dichotomy.

* If $G$ has no nontrivial finite quotient, $b_l=l+1$ for every $l\ge1$ over every field.
* Otherwise $b_l=l$ for all sufficiently large multiples of three over every field, with one threshold valid simultaneously. For $3\nmid l$ one always has $b_l=l+1$.

Consequently, for **each fixed field** it is undecidable whether the asymptotic rank is attained, even with this promise. The same holds for simultaneous attainment at a common repetition over all fields. There is no computable upper bound in terms of input length for the first attaining repetition when one exists, even for a single fixed field.

We use the theorem of Martin R. Bridson and Henry Wilton that no algorithm decides whether a finitely presented group has a nontrivial finite quotient. See [The triviality problem for profinite completions](https://arxiv.org/abs/1401.2273).

## 1. Finite quotients and a full-rank equation

For a presentation on $r$ generators introduce invertible matrices $X_i$ satisfying the relators. Inverses here and below are extra variables with two inverse equations. Adjoin the single equation

$$
\sum_{i=1}^r\sum_{j=1}^2 L_{ij}(I-X_i)R_{ij}=I. \tag{1}
$$

If $G$ has a nontrivial finite quotient of order $h$, its regular permutation representation solves the group equations in size $h$ over every field. At least one generator acts by cycles of length at least two. The kernel of its difference from identity consists of vectors constant along each cycle, so that difference has rank at least $h/2$. Any matrix of rank at most that rank is a left and right multiple of the difference, by rank normal form. Split identity into two diagonal projections of ranks at most $\lceil h/2\rceil$ to obtain (1).

Conversely suppose the equations have a positive-dimensional solution over any field. The entries of the finitely many matrices generate a nonzero finitely generated commutative ring over the integers. Reduce modulo a maximal ideal. Its residue field is finite. Indeed by Zariski's lemma it is finite over its prime field. In characteristic zero the finitely many generators of this number field as a ring would all be integral after multiplying by a common integer $N>0$. The generated ring would then lie in the ring of algebraic integers with $N$ inverted, which omits the reciprocal of any prime not dividing $N$. This excludes characteristic zero. The reduced equations still include (1), so the image of $G$ in the finite linear group is nontrivial.

## 2. Making existence imply eventual existence

Take an idempotent $P$ and impose all the preceding relations in its corner. Explicitly, every variable $U$ of that system is required to equal $PUP$ and all identity constants in those relations become $P$. Add a variable pair $C,D$ and impose

$$
CPD=I-P.
$$

In positive dimension $n$ the rank $d$ of $P$ must be at least $n/2$, and the relations on its image give a solution of Section 1. Conversely every solution in size $d$ gives a solution of the enlarged system in each size $d\le n\le 2d$. Extend by zeros and take $P$ the coordinate projection of rank $d$. The last relation follows from rank normal form.

The solutions of Section 1 in size $h$ repeat by direct sums in sizes $th$ for all positive $t$. Every $n\ge h$ lies between $th$ and $2th$ for $t=\lfloor n/h\rfloor$. Thus the enlarged system has solutions over every field in every size $n\ge h$ in the affirmative case, and none in positive dimension otherwise.


## 3. Making the asymptotic value unconditional

Use the following two ingredients from [One integral matrix with asymptotic inner rank unattained over every field](../UniversalUnattainedRank/README.md).

1. Sections 1 and 2 there give a fixed finite polynomial system $\mathcal B$ over the integers with no solutions in positive dimension over any field. In every dimension divisible by six over every field it admits assignments with each residual of rank at most eight. The relations are $A^2=B^3$, $TA=BT$ and invertibility of $A,B,T,AB-BA$.
2. Theorem 2 there converts a finite noncommutative polynomial system admitting such approximations into an integral algebra and matrix of the kind in our theorem. The construction uses only the coefficient list and error and divisibility bounds. It gives $l\le b_l\le l+1$ and $b_l=l$ precisely if $l=3n$ and the input system has a size $n$ solution. The factor three comes from representing directed matrix products on three copies of the original space.

Combine Section 2 with $\mathcal B$ by a second corner construction. Introduce an idempotent $E$, placing all of Section 2 in its corner and $\mathcal B$ in the complementary corner. Use disjoint variables, require the corresponding supports and replace each identity by the respective corner identity. In particular $CPD=E-P$ in the first corner. Exact solutions necessarily have $E=I$, since the other corner admits no positive-dimensional solution. Conversely every exact solution of Section 2 extends with the other variables zero.

Independently of $G$, take $E=0$ and all variables of the first corner zero. The approximations for $\mathcal B$ now give the bounds required for the translation, with the same constants six and eight. This proves the theorem's rank dichotomy with threshold $3h$ in the affirmative case.

## 4. Effectivity of the obstruction

The two alternatives are distinguished by existence of an attaining repetition. They are also distinguished by whether the positive attaining set has natural density zero or one third. The finite quotient theorem therefore implies undecidability for both questions. On this family even failure of attainment cannot be semidecided, since the presence of a nontrivial finite quotient is semidecidable by enumerating finite groups and maps of generators.

Finally fix any field $k$, with prime field $K$. Suppose a computable function of description length bounded the first attaining repetition over $k$ on affirmative inputs. For all repetitions through the bound, test existence of a factorization of width $l$ over an algebraic closure of $K$. Each such question is decidable by ideal membership for the polynomial equations on factor entries, using the Nullstellensatz. Equivalently, one may enumerate finite algebraic witnesses and polynomial certificates of inconsistency in parallel. A solution over $k$ implies a solution over the algebraic closure of $K$, because an inconsistency identity over $K$ precludes solutions in every extension. Negative inputs have no solutions over any field. The bounded tests would decide the finite quotient problem, a contradiction. This argument needs no effectiveness assumption on $k$ itself. $\square$

The proof concerns finite attainment with a known asymptotic value. It makes no undecidability assertion for evaluating the limit in this family.

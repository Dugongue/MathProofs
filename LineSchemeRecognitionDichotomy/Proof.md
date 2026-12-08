# A polynomial recognition island for line-schemes: point-degree two

**Status: written proof, not independently audited.** The positive theorem (§2)
uses no unverified external input and holds over every infinite field. The
background hardness it is contrasted with (§1) rests on an AI-produced Hexagon
preprint and is stated CONDITIONALLY, exactly as in the source it is quoted from.

## 0. The two recognition problems

**Segments (the input paper).** A non-strict straight-segment representation assigns
to each vertex of a hypergraph a straight segment so that the hyperedges are
realised by the prescribed contacts. Recognising which hypergraphs have one is
hard in general, but Hexagon 2612.00706 gives a polynomial-time algorithm for
hypergraphs of **rank at most four** (hyperedges of size $\le4$) and **vertex degree
at most two**. Both parameters are bounded, and this is still the frontier case the
paper has to work for.

**Line-schemes (our line).** A *line-scheme* is the incidence datum of a simple
rank-$3$ matroid: a finite set of *points*, a finite set of *lines* (rank-$2$ flats),
and an incidence relation. A *realisation over a field $K$* assigns a nonzero vector
$x_p\in K^3$ to each point and a nonzero covector $y_\ell\in K^3$ to each line with
$\langle x_p,y_\ell\rangle=0$ whenever $p$ is on $\ell$; it is *faithful* (equivalently,
a direction-injective orthogonal representation of the Levi graph in the sense of the
Kochen–Specker embedding problem) if in addition distinct points have distinct
directions, distinct lines have distinct directions, and $\langle x_p,y_\ell\rangle
\ne0$ whenever $p$ is **not** on $\ell$. Recognising realisable line-schemes is the
projective-realisability problem for rank-$3$ matroids.

Here the point *degree* is the number of lines through a point; the *rank* is the
largest number of points on a line.

## 1. Background hardness (quoted, conditional)

From the companion development (via Hsu, Hexagon 2612.00181, Prop. 6, where the
matroid$\leftrightarrow$orthogonal-representation equivalence is verified):

* Over $\mathbb R$, recognising realisable line-schemes is $\exists\mathbb R$-complete
  (Mnëv; Shor), already for Levi graphs that are bipartite and $4$-cycle-free.
* Over $\mathbb Q$ it is many-one equivalent to Hilbert's tenth problem over
  $\mathbb Q$ (von Staudt; Sturmfels), hence c.e.-complete granting $\mathbb Z$
  Diophantine in $\mathbb Q$.

These are CONDITIONAL on the cited unaudited inputs and are used here only as the
backdrop against which the island below is sharp.

## 2. The degree-two island

**Theorem 1.** Let $S$ be a line-scheme in which **every point lies on at most two
lines** (point-degree $\le2$), with no bound on rank. Over every infinite field $K$:

1. $S$ has a faithful realisation over $K$ **iff** no two distinct points have the
   same, size-two, line-neighbourhood (no two points are declared to lie on the same
   two lines). This condition is checkable in time $O(|S|)$, so recognition is in P.
2. When realisable, a realisation with coordinates in the prime field's rational
   closure exists; in particular **over $\mathbb Q$ a realisation with rational
   coordinates exists.** There is no Diophantine obstruction.

*Proof.* Write $d(p)$ for the degree of $p$.

*Necessity of the condition.* If distinct points $p\ne q$ both lie exactly on lines
$\{\ell,\ell'\}$, then in any realisation $x_p$ and $x_q$ are each orthogonal to both
$y_\ell$ and $y_{\ell'}$. As $\ell\ne\ell'$ are distinct lines they have (faithfully)
distinct directions $[y_\ell]\ne[y_{\ell'}]$, so $y_\ell,y_{\ell'}$ are independent and
their common orthogonal direction is one-dimensional; hence $[x_p]=[x_q]$, violating
direction-injectivity. So the condition is necessary. (Two points sharing both lines
is the matroid-level statement that $\{p,q\}$ would be a line meeting $\ell,\ell'$
each in two points — a non-simple configuration — but we allow the input to declare
it and simply certify non-realisability.)

*Sufficiency — an explicit realisation.* Assume the condition holds. Choose the
covectors $y_\ell\in K^3$, one per line, **generically**: this is possible over an
infinite field because every requirement below is the non-vanishing of a fixed
nonzero polynomial in the entries of the $y_\ell$, and a finite set of nonzero
polynomials over an infinite field has a common non-root (and the field's rational
closure already contains such a point, giving (2)). Concretely take the $y_\ell$ in
"sufficiently general position": no two parallel, no three concurrent, and avoiding
the finitely many further proper subvarieties named below.

Now define the points.
* $d(p)=2$, $p$ on $\ell,\ell'$: set $x_p:=y_\ell\times y_{\ell'}$ (the cross
  product), the unique direction orthogonal to both. Then $\langle x_p,y_\ell\rangle
  =\langle x_p,y_{\ell'}\rangle=0$: **both incidences hold automatically**, for every
  choice of covectors.
* $d(p)=1$, $p$ on $\ell$ only: choose $x_p$ a generic vector with $\langle x_p,
  y_\ell\rangle=0$ (a generic point of the $2$-dimensional orthogonal complement).
* $d(p)=0$: choose $x_p$ generic in $K^3$.

All declared incidences hold by construction. It remains to verify faithfulness,
which is a finite list of non-vanishing (open, non-empty) conditions, each a nonzero
polynomial in the generic data:

* *Non-incidences* $\langle x_p,y_\ell\rangle\ne0$ for $p$ not on $\ell$. For
  $d(p)=2$, $x_p=y_a\times y_b$ and $\langle y_a\times y_b,y_\ell\rangle=\det(y_a,y_b,
  y_\ell)$, which is nonzero unless $\ell$ passes through the point $a\cap b$; since
  $p$ is not declared on $\ell$ and $\ell\notin\{a,b\}$, this triple concurrence is
  **not forced** and is avoided by generic $y_\ell$. For $d(p)\le1$, $x_p$ was chosen
  generically, so $\langle x_p,y_\ell\rangle\ne0$ for all non-incident $\ell$.
* *Distinct point directions* $[x_p]\ne[x_q]$. If both have degree $2$ with line
  pairs $\{a,b\}\ne\{a',b'\}$ (guaranteed by the hypothesis when $d=2$), then
  $y_a\times y_b$ and $y_{a'}\times y_{b'}$ are generically non-parallel: parallelism
  forces the two pairs of lines to be concurrent, a proper condition avoided
  generically unless the pairs coincide, which they do not. Mixed and lower-degree
  cases are immediate from the generic choices.
* *Distinct line directions* $[y_\ell]\ne[y_{\ell'}]$: part of the generic choice.

Each listed condition is the complement of a proper subvariety; over an infinite
field their finite intersection is non-empty and contains a point of the rational
closure, proving (1) and (2). $\qquad\blacksquare$

**Remark (why incidence is free here).** The whole point is that with degree $\le2$,
every incidence is *structurally satisfied*: a point on two lines is their
intersection, a point on one line is free on it. No incidence imposes a constraint on
the covectors, so no system of equations couples the lines — the only possible
failures are the finitely many combinatorially *forced* coincidences, and those are
read off the Levi graph in linear time.

## 3. The contrast, and where hardness re-enters

Theorem 1 is the line-scheme analogue of the segment paper's degree-$2$ hypothesis,
but the two problems carry their difficulty on different axes.

* **Rank is irrelevant for line-schemes at degree $2$.** Theorem 1 holds for lines of
  arbitrary length; a point on a long line is just a free point on it. For segments,
  by contrast, rank is the hard axis: the paper must bound it at $4$ and the step from
  rank $3$ to rank $4$ is where the real work (four- and five-support port
  certificates, the quartic classification) lies.
* **Degree is the hard axis for line-schemes.** The first genuine constraint on the
  covectors is a *concurrence*: three lines through one point is the condition
  $\det(y_a,y_b,y_c)=0$, the first time an incidence is not automatic. Degree $\ge3$
  is therefore where the nonlinear coupling — and, through iterated concurrences, the
  von Staudt arithmetic underlying the §1 hardness — begins. So the segment
  dichotomy's tractable corner (rank $\le4$, degree $\le2$) and the line-scheme
  tractable corner (degree $\le2$, any rank) meet exactly at degree $2$, and the two
  problems' hard directions are transposed.

**Corollary 2.** Over $\mathbb Q$, the degree-$2$ line-schemes are *all* realisable
with rational coordinates whenever they pass the linear-time test of Theorem 1(1);
the Hilbert's-tenth hardness of the general line-scheme problem over $\mathbb Q$
therefore cannot appear below point-degree $3$. The exact degree threshold for
$\exists\mathbb R$-hardness over $\mathbb R$ (is degree $3$ already hard, as the
concurrence constraint suggests, or does a bounded point-degree always keep the
problem tractable the way bounded rank does for segments?) is left open.

## 4. Scope and honesty

* §2 (Theorem 1, Corollary 2) is PROVED and uses no external unaudited input; it is
  elementary projective geometry over an infinite field.
* §1 is quoted CONDITIONALLY from the companion development and the cited Hexagon
  preprints; it is used only as the hard backdrop.
* The open problem in Corollary 2 — the precise point-degree threshold for hardness —
  is the natural line-scheme counterpart of the segment paper's rank threshold
  ($\le4$ tractable, $\ge5$ open) and is genuinely open here: the number-line of the
  von Staudt construction has unbounded point-degree, so the standard hardness proof
  does not immediately give a bounded-degree hard family.

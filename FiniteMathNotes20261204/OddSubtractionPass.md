# Odd subtraction games with one pass

Let $a$ be a positive integer and let $T$ be a finite set of odd positive integers that contains $1$. In normal play on a single heap of size $x$, a move removes $at$ stones for some $t\in T$, provided that at least $at$ stones remain before the move. One shared pass can be used only while a subtraction is legal. Write $q=\lfloor x/a\rfloor$ and $M=\max T$. With the pass spent, the Sprague–Grundy value is $q\bmod 2$. With the pass available, the value is
$$
H(x)=
\begin{cases}
0,&q=0,\\
1,&q>0\text{ even},\\
2,&q\in T,\\
0,&q\text{ odd and }q\notin T.
\end{cases}
$$

## Proof

A subtraction preserves the remainder of $x$ modulo $a$, takes $q$ to $q-t$, and is legal exactly when $t\le q$. The pass is available exactly at positive $q$ until it is spent. Thus it suffices to work with $a=1$.

Without a pass, every subtraction changes parity and subtraction by $1$ ensures that the set of options is nonempty at every positive heap. The mex recurrence gives $q\bmod 2$ by induction. With the pass available, the heap $0$ has value $0$. At positive even $q$, all subtraction options have odd heap sizes, whose pass-available values are $0$ or $2$ by induction. The pass leads to value $0$, so the mex is $1$. At odd $q$, the pass leads to value $1$, as do all subtractions to positive even heaps. There is a subtraction to heap $0$ precisely when $q\in T$. The mex is therefore $2$ when $q\in T$, and $0$ otherwise.

## Periodicity and the two mex identities

Ordinary reverse mex holds at every $x$. Every forward addition of a legal move has the opposite quotient parity, so its ordinary value is $1-(q\bmod 2)$.

For the pass-available sequence, $H(x)=1-(q\bmod 2)$ for $q>M$, so $2a$ is a period from $x=a(M+1)$. This is the earliest periodic starting point, since $H(a(M+1)-1)=2$ and this value never recurs. The least eventual period is $2a$. Indeed, write a positive period as $d=ka+r$ with $0\le r<a$. If $r>0$, choose a sufficiently large multiple $x$ of $a$. The values at $x$ and $x+a-r$ agree, but after shifting by $d$ their quotients differ by one, so their values differ. If $r=0$, periodicity holds exactly when $k$ is even.

Pass-available reverse mex holds for $q>M$. All additions reach the periodic part and change the quotient parity. At $q=M$, the value is $2$ and every forward option has value $1$, whose mex is $0$.

The backward mex with the pass option omitted agrees with $H$ for $q\ge M+2$. At odd $q>M$, all subtraction options are positive even heaps, of value $1$. At even $q\ge M+2$, the subtraction options have values $0$ or $2$ and the subtraction by $1$ reaches a heap greater than $M$, of value $0$. At $q=M+1$, all subtraction options are positive odd heaps. Their mex is $1=H(x)$ exactly when some option has value $0$, equivalently when $M+1-t\notin T$ for some $t\in T$.

## Application to Conjecture 3

Larsson, Manabe and Miyadera's Conjecture 3(b) considers $T=\{1,2n+1,2n+3\}$. The clause printed as (iii) considers $T=\{1,2n+1,2n+5\}$. In the first case, the reflection $t\mapsto M+1-t$ preserves $T$ precisely when $n=1$. In the second, it preserves $T$ precisely when $n=2$. In either case it exchanges $1$ and $M$, so preservation is equivalent to the middle move being fixed.

In both cases the sharp common onset of periodicity and the two pass-available mex identities is $a(M+2)$ in the reflection-invariant case and $a(M+1)$ in every other case. At $q=M$, reverse mex fails. In the reflection-invariant case at $q=M+1$, backward mex without the pass also fails.

Under the convention that the pass requires a legal subtraction, the proposed onset $aM+1$ fails for every $a\ge 2$, since the quotient there is still $M$. It also fails at $a=1$ in the reflection-invariant cases. For example, with moves $\{1,3,5\}$ and heap $6$, all three subtraction options have value $2$, so their mex is $0$, while $H(6)=1$. The unqualified ordinary reverse-mex statement and the bound $H(x)<4$ hold throughout both families.

## Pass at every positive heap

The preprint describes the pass as unavailable at terminal positions, but its worked recurrence in §3 assigns pass-available value $1$ to heap $1$ when the minimum subtraction is $2$. That calculation uses a pass at every positive heap. For this convention the formula above still applies when $a$ divides $x$. When $a$ does not divide $x$, the formula is instead $H(x)=1-(q\bmod 2)$ for every $q$.

Indeed, in a nonzero residue class the pass is always legal when unused, including at quotient $0$. At quotient $0$ its sole option has ordinary value $0$, giving pass-available value $1$. At every positive quotient, subtraction changes parity and its pass-available options have value $q\bmod 2$, by induction. The pass itself has that same option value, so the mex is $1-(q\bmod 2)$. The backward mex with the pass omitted holds at every positive quotient in these residue classes. Reverse mex holds at every quotient.

In this convention the first heap in the periodic tail is $aM+1$, since the last value $2$ occurs at $aM$. The least period is $2a$ by the same block argument. The sharp common onset of periodicity and both mex identities is $aM+1$ in the non-invariant case and $a(M+1)+1$ in the reflection-invariant case. In the latter case, the failure after $aM$ occurs just at $x=a(M+1)$.

Thus the printed onset in the two odd families fails under either convention, already at $a=1$ in each reflection-invariant case. Under the convention used in the preprint's worked recurrence, it is correct for the other parameter values.

## A counterexample in the additive family

Conjecture 3(a) also predicts that the two pass-available mex identities hold for $x\ge 6an+4a+1$ with moves $\{a,2an,2an+a\}$. Put $a=1$ and $n=2$ so both pass conventions coincide. For the move set $\{1,4,5\}$ the ordinary and pass-available values up to heap $18$ are obtained by their defining mex recurrences, as follows. Each string starts at the first heap in its row.

| Heaps | Ordinary | Pass available |
| --- | --- | --- |
| 0–7 | 01012323 | 02101402 |
| 8–15 | 01012323 | 30130130 |
| 16–18 | 010 | 124 |

The pass-available value at heap $18$ is $4$, which cannot be the mex of the three subtraction values or the mex of the three forward values. This heap is beyond the proposed onset $17$.

The Lean development checks the formulas and mex identities for the convention that permits a pass only when a subtraction is legal. The other convention and the additive counterexample are proved above.

[Larsson, Manabe and Miyadera, *A Subtraction Nim with a Pass*, §§3–4](https://arxiv.org/html/2605.14321v1#S3)


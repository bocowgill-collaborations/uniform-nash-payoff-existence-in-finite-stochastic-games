# A strategic selector eliminates every positive payoff from a joint quitting prize

Two owners share a prize that they can obtain by quitting together. When the prize selector is fixed at its unique maximin label on singleton exits, the owners can obtain the whole prize in an exact equilibrium. When the selector chooses its label strategically, their largest common payoff among finite-horizon approximate Nash equilibria tends to zero with the regret tolerance, uniformly in the horizon.

## The finite game

There is one live state. Owners 1, 2 and 3 independently choose whether to wait or quit. A fourth player, the selector, simultaneously chooses $L$ or $R$. Actions and states are public. The following table gives payoffs in the order (owner 1, owner 2, owner 3, selector). On the first nonempty quitting set $J$, the indicated vector is paid on that date and every later date. The empty row gives only the current live-stage payoff.

| Quitting set $J$ | Label $L$ | Label $R$ |
|---|---|---|
| $\varnothing$ | $(0,0,0,1)$ | $(0,0,0,0)$ |
| $\{1\}$ or $\{2\}$ | $(0,0,0,1)$ | $(0,0,0,0)$ |
| $\{3\}$ | $(0,0,1,1)$ | $(0,0,1,0)$ |
| $\{1,2\}$ | $(1,1,1/2,0)$ | $(0,0,0,1)$ |
| $\{1,3\}$ | $(0,0,1,0)$ | $(0,0,1,0)$ |
| $\{2,3\}$ or $\{1,2,3\}$ | $(0,0,0,0)$ | $(0,0,0,0)$ |

All payoffs are nonnegative. The physical uniform upper minmax of **each** player is zero. For owner 1 or 2 the other member of the pair can always wait. For owner 3 the opponents can have owner 2 quit immediately and owner 1 wait. For the selector the owners can quit immediately in the exact set $\{1,3\}$. Each prescription caps the corresponding payoff at zero for every horizon and every deviation.

Every singleton row pays the selector the probability assigned to $L$, as does the live row. Thus $L$ is the unique maximin mixture over singleton rows, whether or not the live row is included. Freeze this label at $L$. If owners 1 and 2 quit immediately and owner 3 waits, the owner payoff is $(1,1,1/2)$ in an exact Nash equilibrium at every horizon. Owners 1 and 2 receive their maximum, and owner 3 receives zero if it joins them. All three owner payoffs strictly exceed their physical minmax. The selector's receipt at this outcome is its minmax of zero.

## Theorem

For a profile of unrestricted behavioral strategies in the physical game with the selector active, let $u$ denote the common expected $N$-stage average payoff of owners 1 and 2, and let $r$ bound the largest unilateral expected average-payoff gain at that horizon. Then
$$
\lim_{r\downarrow0}\ \sup_{N\ge1}\
\sup_{\sigma\ \mathrm{with\ maximum\ regret}\ \le r}u(N,\sigma)=0.
$$
Consequently every uniform Nash payoff in the physical game gives owners 1 and 2 zero. This bound is attained. Prescribe immediate quits by owners 1 and 3, waiting by owner 2, and label $R$. The payoff is $(0,0,1,0)$. Owner 3 earns its maximum. Owner 1 cannot earn the joint prize against a quitting owner 3, owner 2 cannot earn it against this tuple and label, and the selector gets zero under either label. These are exact Nash comparisons for every horizon.

### Conditional incentives at a stopping time

Let $W(r)$ denote the double supremum in the theorem and set $W=\lim_{r\downarrow0}W(r)$, which exists by monotonicity and boundedness. For a possibly unreached stopping time $D$ selecting a live decision history through date $N$, put $w_D=(N-D+1)/N$ on reaching it and zero otherwise. At such a history let $U_D$ be the common conditional average of owners 1 and 2 over **the remaining horizon**. Let $R_D$ be the maximum of the four players' remaining-horizon deviation gains, each computed with the entire preceding public history fixed. Assign zero values on nonarrival.

For each player, following the profile up to $D$ and using a remaining-horizon best reply thereafter is a feasible deviation. Distinct selected histories are incompatible along a single play. Multiplying conditional gains by $w_D$ accounts for every remaining stage exactly once. Summing the four root regret bounds yields
$$
\mathbb E[w_D R_D]\le 4r,\qquad
\mathbb E\!\left[w_D\big(U_D-W(\eta)\big)_+\right]\le 4r/\eta
\quad(\eta>0).
\tag{1}
$$
Indeed, on $R_D\le\eta$ the continuation is an $\eta$-Nash profile in this same one-live-state game for its remaining horizon. On its complement, $0\le U_D\le1$. The inherited history is fixed, and hence any unrestricted behavioral continuation can be treated as a strategy from a fresh live start. This argument uses only the four root Nash inequalities. The same proof applies if $D$ is defined only on some successor branches.

### Approaching the largest possible payoff

Suppose $W>0$. Choose $r_n\downarrow0$ and profiles, with respective horizons $N_n$, such that $u_n\to W$ and their maximum regret is at most $r_n$. Fix $0<c<W$. For each profile and live history let $p_i$ be owner $i$'s prescribed quit probability,
$$
g=p_1p_2(1-p_3),\qquad e=1-(1-p_1)(1-p_2)(1-p_3).
$$
Let $H$ be the first live decision through the horizon with $e>0$ and $g/e\ge c$. All quantities used to recognize $H$ are determined before current actions are drawn. At $H$, $p_1,p_2\ge c$ because $e\ge p_1,p_2$ and $g\le p_1p_2$.

Set $w=w_H$. At every earlier live history, the conditional chance of a good exit (exact $\{1,2\}$ and $L$) is at most $c$ times the chance of any exit. An exit at date $d$ contributes the fraction $(N-d+1)/N$ of the horizon. Earlier exits are disjoint from reaching $H$. Summing these inequalities over earlier live histories, and using that each such fraction is at most one, gives
$$
u_n\le c(1-\mathbb E w)+\mathbb E[wU_H].
\tag{2}
$$
In particular, the first term includes all payoffs on paths which absorb without reaching $H$. There are no positive common owner payoffs during live play. By (1) with $\eta_n=\sqrt{r_n}$, $\mathbb E[w(U_H-W)_+]\to0$. Combining this with (2) and $W>c$ gives
$$
\mathbb E w\to1,\qquad \mathbb E[w|U_H-W|]\to0.
\tag{3}
$$
Write integrals below with this subprobability weight $\mathbb E[w\,\cdot]$ and suppress $n$ in the notation.

### Both owners must exercise at the stopping time

Fix $i\in\{1,2\}$ and let $k$ be the other owner of the pair. At $H$, let $C_i,B_i$ be its conditional remaining-horizon payoff from respectively quitting or waiting at this date, then following its prescribed strategy if the game continues. Conditional independence gives $U_H=p_i C_i+(1-p_i)B_i$. The deviation that quits at $H$ precisely when that one-step change is profitable gives
$$
\mathbb E[w(1-p_i)(U_H-B_i)]
=\mathbb E[w p_i(C_i-U_H)]\le r_n.
\tag{4}
$$
Waiting earns owner $i$ zero on this date and earns zero forever if a rival quits now. If everyone waits, there can be a remaining payoff only from the next decision through the horizon. Define $D=H+1$ on the event that $H<N$ and everyone waits at $H$, and leave $D$ unreached otherwise. Since $w_D=(N-H)/N$ on this event, multiplying $B_i$ by the honest probability $1-p_i$ gives the exact identity
$$
\mathbb E[w(1-p_i)B_i]=\mathbb E[w_D U_D].
$$
This equality integrates over the actual selector label and resulting history. It also holds at $p_i=1$, where the hypothetical waiting branch has zero honest weight. Applying (1) on this second stopping line gives
$$
\mathbb E[w_D U_D]\le W\mathbb E[w_D]+o(1)
\le W\mathbb E[w(1-p_i)(1-p_k)(1-p_3)]+o(1).
$$
The final inequality uses $(N-H)/(N-H+1)\le1$ and independence of the current owner draws. Substituting this into (4), and using (3) to replace $U_H$ by $W$, gives
$$
Wc\,\mathbb E[w(1-p_i)]\le o(1),
$$
since $p_k\ge c$ at $H$. Therefore both $p_1$ and $p_2$ converge to one in the weighted $L^1$ sense.

### Owner 3 and the selector

Let $\ell$ be the conditional probability of $L$ at $H$. The good immediate exit contributes $p_1p_2(1-p_3)\ell$ to $U_H$. Any other contribution requires unanimous waiting and is bounded by its conditional probability $(1-p_1)(1-p_2)(1-p_3)$. Thus $U_H-(1-p_3)\ell$ tends to zero in weighted $L^1$. By (3),
$$
\mathbb E[w\,\mathbf1_{\{\ell<W/2\}}]\longrightarrow0 .
$$
If owner 3 waits at $H$ it earns at least $\tfrac12 p_1p_2\ell$. If it quits it earns at most $1-p_2$, since it receives zero whenever owner 2 also quits. The deviation that waits at $H$ gives
$$
\tfrac12\mathbb E[w p_3p_1p_2\ell]\le r_n+\mathbb E[w p_3(1-p_2)]\longrightarrow0.
$$
It follows that $\mathbb E[w p_3]\to0$, using the preceding lower bound on $\ell$ outside a set of vanishing weight and the weighted convergence of $p_1,p_2$.

Finally, let the selector follow its original policy until $H$ and choose $R$ there. This preserves the distribution of $H$. The choice is simultaneous with the owners' independent draws, so its payoff on the immediate exact pair exit gives a lower bound of $\mathbb E[w p_1p_2(1-p_3)]\to1$. Its other receipts are nonnegative. Its honest payoff must therefore tend to one by the root regret bound. At every stage the selector payoff plus the common owner payoff is at most one. This contradicts $u_n\to W>0$ and proves the theorem.

The argument rules out lifting this specified frozen payoff by any behavioral profile in the full game. It leaves other equilibrium payoffs available, including the explicit physical equilibrium above. It complements the [positive result for gradually absorbing frozen witnesses](freezing-a-strategic-prize-selector.md). The elimination theorem and the stopping-time estimates have been proved on paper.

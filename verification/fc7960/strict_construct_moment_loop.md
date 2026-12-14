# A diagonal in the aggregate marked-edge relaxation

The strict five-player game has rational diagonals when a marked edge keeps the first stage's Bellman comparisons and replaces the remaining dates by aggregate exit masses. Both examples below fall outside the closure of physical tails with all-date regret tending to zero. [Marked relation and game](../../docs/uniform-subgame-perfection-marked-relation.md)

At the first stage the hazards of $D,A,B$ are $31/200000,1/500,1/20000$. The other players Wait. Use honest and core-only tail survival $s=19/20$, with no fifth-only exit or tail collision and with positive exit mass on each core singleton. The opening and post-mark collision coordinates are $16708760/2083774126089$ and $15873322/2083774126089$. Both exceed $1/140000$ and lie below $1/3601$. Thus the proposed edge meets any marked threshold at most $1/20000$ and any collision floor at most $1/140000$. Constants from the marked relation may be weakened to these levels if needed. The sum of the opening core hazard and the tail exit mass is below one.

Write $u,w$ for the opening and post-mark quotes. The three actors' quotes $u_i$ are the exact immediate Quit values. Their corresponding $w_i$ are their joining adjustments divided by rival survival. For the inactive core player $C$, solve $u_C=B_C+C_0w_C$, where $B_C$ is its first-date raw waiting receipt and $C_0$ is core survival there. The proposed tail has core aggregate exit receipt $2(1-s)$, so its quote must satisfy $\sum_{i\le4} w_i=s\sum_{i\le4}u_i+2(1-s)$. This determines $w_C$. The four singleton masses $a_i$ then follow from
$$
w_i-su_i+(1-s)=a_i+5a_{i+2}.
$$
The fifth quotes are $1-3601K$ at both boundaries. The exact singleton masses, their positivity, the diagonal equations, and all first-stage inequalities are checked with Python's rational arithmetic. From the repository root run

```sh
python3 verification/fc7960/strict_construct_moment_loop.py
```

## A necessary moment inequality for credible tails

Consider any physical tail that has honest opening quote $w$, honest ending quote $u$ on survival, exact backward honest and optimal-deviation recursions, and quoted regret at most $\eta$ at every date. Let $a_Q$ be its unconditional probability of first exit with core set $Q\ne\varnothing$, where a concurrent fifth quit leaves these receipts unchanged. The fifth-only prize $b$ is positive for the core. Define
$$
L_i=\sum_{Q\ne\varnothing} a_Q\big(-R_i(Q)\big)_+
$$
for core player $i$. For each date $t$ let $s_t$ be honest survival to that date from the opening of the tail. Iterating the honest recursion gives $s_t U_i(t)=w_i$ minus the expected receipts on exits strictly before $t$. Hence $s_tU_i(t)\le w_i+L_i$. If $w_i+L_i+\eta<0$, then $U_i(t)\le w_i+L_i$ at each reached date because $0<s_t\le1$.

Immediate Quit pays zero when no other core player quits and at least $-31$ otherwise. Its expected value is therefore at least $-31H_{-i}(t)$, where $H_{-i}(t)$ is the union hazard of the other core players. The comparison with $U_i(t)+\eta$ gives $31H_{-i}(t)\ge-w_i-L_i-\eta$. Independence makes the probability of a collision involving $i$ equal to $p_i(t)H_{-i}(t)$. The probability of a solo core exit by $i$ is at most $p_i(t)$. Multiplying by $s_t$ and summing dates gives the necessary inequality
$$
31\sum_{Q\ni i,\ |Q|\ge2}a_Q\ \ge\big(-w_i-L_i-\eta\big)_+ a_{\{i\}}.
$$
When $-w_i-L_i-\eta\le0$ the inequality is immediate. The right side is continuous in all moment variables and in $\eta$, so the constraint also holds for limits of tails. In the first candidate $w_D+1/20<-1/100$, $L_D\le1/20$, and $a_{\{D\}}>0$, with no collision mass. Thus this outer diagonal violates the inequality at tolerance zero.

## A moment inequality from forcing Wait

For the second candidate, retain the same opening hazards and the same survival $s$. Put tail mass $1/200000$ on the collision $\{D,A\}$, no mass on other collisions or fifth-only exits, and solve for the new singleton masses. Use the tail core aggregate $2(1-s-1/200000)+\sum_{i\le4}R_i(\{D,A\})/200000$ in the spectator equation and subtract $R_i(\{D,A\})/200000$ when computing each singleton residual. The replay verifies positive singleton masses, both collision quotes above $1/140000$ and below $1/3601$, the diagonal equations, and the necessary inequality above for every core player.

Write $a_5$ for the mass of fifth-only exits and set
$$
\omega_i=w_i-ba_5-\sum_{Q\ne\varnothing}a_Q\big(R_i(Q)\big)_+.
$$
If $\omega_i>0$, the unnormalized future quote at each date is at least $\omega_i$, by subtracting the positive receipts on previous exits. As $s_t\le1$, the conditional quote $U_i(t)$ is also at least $\omega_i$. Let $Q_i(t)$ be the immediate Quit value. At each date where $U_i(t)>Q_i(t)$, force Wait and otherwise follow the prescription, using the original ending quote on survival. At a selected date the quit probability $p_i(t)$ is strictly below one, and the one-date gain relative to the honest continuation is $p_i(t)(U_i(t)-Q_i(t))/(1-p_i(t))$. The gains telescope against the honest quotes after weighting by the deviating survival probabilities. These are at least the honest survival probabilities because the deviation only suppresses quits. The quoted regret bounds the total gain by $\eta$, so
$$
\sum_t s_t p_i(t)\big(U_i(t)-Q_i(t)\big)\le\eta.
$$
Here including unselected dates can only decrease the sum. Interchanging the stage and coalition sums using independence yields the following necessary implication.
$$
\omega_i>0\quad\Longrightarrow\quad
\omega_i\sum_{Q\ni i}a_Q\le\eta+\sum_{Q\ni i}a_QR_i(Q).
$$
The second candidate has $\omega_C>1$ and its only $C$-involved exit is a positive solo mass, which pays $C$ zero. It therefore violates the implication at tolerance zero. Its strict violation persists along every convergent sequence of approximate witnesses. The marked relation may still have a different diagonal or an infinite path.

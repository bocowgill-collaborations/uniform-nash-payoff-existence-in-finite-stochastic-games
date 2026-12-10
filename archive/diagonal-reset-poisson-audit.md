# Rare resets and the transport term in an exit mark

The range bound for honest values survives a vanishing reset rate. The supported-action terminal incidence need not vanish, even at an exact stationary discounted Nash equilibrium with a common physical upper minmax. This is a counterexample to a step in the rare-reset argument for [communicating regions](communicating-three-terminal-interests.md). The original game in the example has an elementary uniform equilibrium.

## Regenerative calculation

Fix a stationary independent product on a finite live set. Let $Q$ be its true substochastic live kernel, $h=1-Q\mathbf1$ its true exit probability, $B$ its unconditional contribution to one player's permanent receipt, and $g$ the bounded live reward. Suppose all receipts and flows have absolute value at most $L$. Fix a probability $\nu$ of full support with $c_0=\min_s\nu(s)>0$. After an ordinary live successor, independently reset to $\nu$ with probability $\eta>0$; ordinary exits remain genuine. The virtual live kernel and the further redirection of genuine exits are

$$
 Q^\eta=(1-\eta)Q+\eta(1-h)\nu,\qquad
 K_\eta=Q^\eta+h\nu=D+[\eta+(1-\eta)h]\nu,\quad D=(1-\eta)Q.
$$

Let $\pi K_\eta=\pi$, $q=\pi h$, $c=\eta+(1-\eta)q$, and $R=(I-D)^{-1}=\sum_{k\ge0}D^k$. Full-support minorization gives uniqueness, and direct multiplication gives

$$
  \pi=c\nu R,\qquad R\mathbf1\le\mathbf1/\eta,\qquad
  (Rh)(s)\le q/(c c_0).
\tag{1}
$$

The last inequality follows from nonnegativity and $c\nu Rh=q$. Its left side is the probability of a true exit in a single regenerative episode starting at $s$, before the first artificial reset. In particular the crude bound $h(s)\le q/\pi(s)$ and a second division by the mixing rate are unnecessary. State masses can genuinely be of order $\eta$.

Let $V$ denote honest discounted values **in the virtual live-reset game**, with odds $\alpha>0$, so $(1+\alpha)V=B+\alpha g+Q^\eta V$. Set $w=\nu V$. Then

$$
 V-w\mathbf1=((1+\alpha)I-D)^{-1}
            [B-hw+\alpha(g-w\mathbf1)].
\tag{2}
$$

The nonnegative resolvent on the right is bounded entrywise by $R$, and $|B-hw|\le 2Lh$. Consequently $\|V-w\mathbf1\|_\infty\le 2L[q/(c c_0)+\alpha/\eta]$. If $q>0$, each episode started at $\nu$ has true exit probability $q/c>0$, and hence true absorption has finite mean from every virtual initial state. Write $U=B+Q^\eta U$ for the undiscounted honest terminal value and $y=\nu U$. The same proof with $\alpha=0$ gives

$$
 U-y\mathbf1=R(B-hy),\qquad
 y=\pi B/q,\qquad
 \|U-y\mathbf1\|_\infty\le 2Lq/(c c_0).
\tag{3}
$$

For $q=0$, all $h(s)=0$ as $\pi$ has full support; there is no true terminal law. The usual span of either vector is at most twice its corresponding sup-norm bound. With $q,\alpha=o(\eta)$ these are common values up to $o(1)$. Physical values *without* live resets need not coalesce: two noninteracting states exiting at equal vanishing probabilities to opposite permanent receipts retain terminal span two. Such probabilities can be chosen by a neutral actor in a fixed finite game.

## Discounted receipt, live occupation, and a supported move

Multiply the true virtual Bellman equality by $\pi$ and use $K_\eta=Q^\eta+h\nu$. Exact balance gives

$$
 (q+\alpha)w=\pi B+\alpha\pi g+\alpha(w-\pi V).
\tag{4}
$$

Whenever $q\asymp\alpha\ll\eta$, the common discounted value is within $O((q+\alpha)/\eta)$ of the convex combination of the actual conditional terminal mean $y=\pi B/q$ with weight $q/(q+\alpha)$ and the live occupation flow $\pi g$ with the remaining weight. Along a convergent product subsequence with $q,\eta\to0$, the limiting occupation is invariant for the limiting physical $Q$ and charges only zero-hazard rows (in joint state-action occupation). Indeed the redirections have total mass $O(q+\eta)$. Its state marginal splits into invariant measures of closed recurrent classes of the limiting honest product on its support. This balance locates the limiting live flow. It gives no unilateral certificate for walking from a specified starting class to another class.

For any physical pure move $b$ at $s$ use the actual rivals' product, and write $\delta=V-w\mathbf1$, so $\nu\delta=0$. Its unnormalized discounted Bellman residual is exactly

$$
 F_{s,b}=B_b-h_bw+
         (1-\eta)Q_b\delta-\delta_s+\alpha(g_b-V_s).
\tag{5}
$$

At a stationary discounted Nash equilibrium $F_{s,b}\le0$ at every own move, with equality on the support. Therefore the raw terminal score is at most $2\|\delta\|_\infty+2L\alpha$, and its absolute value on the support has the same bound. For a rare supported action with probability $p=p_s(b)\to0$, multiply (5) by $\pi_s p/q$. With $q\asymp\alpha\ll\eta$ the flow correction is $O(\pi_s p)=o(1)$. Extracting the physical inter-state term gives

$$
 \frac{\pi_s p}{q}(B_b-h_b w)
 =-\frac{(1-\eta)\pi_s p}{q}
     \sum_z Q_b(z)(\delta_z-\delta_s)+o(1).
\tag{6}
$$

Indeed, the remaining correction to the right is $\pi_s p[\eta+(1-\eta)h_b]\delta_s/q$: the part with $h_b$ is $o(1)$ since $\pi_s p h_b\le q$, and the other part is $O(\pi_s p)$ by (2) when $q\asymp\alpha$. Thus the discarded-transit argument works for a given mark if $\pi_s p=o(\eta)$, or if its survival kernel never changes the bias. In general (6) retains a signed term even with state occupation correctly included. The sum of the *unexpanded* transport terms in (5) over all honest rows is zero by invariance and $\nu\delta=0$; that conservation law does not impose a zero contribution for each mark.

## Fixed finite witness with both rare participants

Two live states $A,B$, two permanent prizes $+1,-1$, and zero live payoffs suffice. Player 1 receives the displayed permanent reward. Player 2 always receives zero. Take $\nu(A)=\nu(B)=1/2$. Player 2 has actions Base, Trigger, Idle, Doom. Doom forces true permanent $-1$ from either state against any action. At $B$, player 1 has one effective move: Base causes $-1$, all non-Doom alternatives stay at $B$. At $A$ player 1 chooses Wait or Switch. With Wait, Base yields $+1$ and Trigger or Idle retain $A$. With Switch, Trigger yields $+1$ and Base or Idle transfer to $B$. No physical transition or reward in this game depends on the perturbation. Doom gives player 1 identical original and reset upper minmax $-1$ throughout. The selected price below is zero.

Take $\eta\downarrow0$, $r=\eta^2$, and tested discount odds $a=r$. Player 2 chooses Base with probability $r$ at both states, Trigger with probability $e$ at $A$, and otherwise Idle. At $A$, player 1 switches with probability $p=\eta$. The independent mixing is feasible for small $\eta$. Set

$$
 d=\frac{r}{1+a-(1-r)(1-\eta)},\qquad
 e=\frac{(2+a-\eta)d}{1+(1-\eta)d}.
\tag{7}
$$

Then $V_A=d,V_B=-d$ and $w=0$. Indeed the Wait and $B$ Bellman equations are opposites with $(1+a)d=r+(1-r)(1-\eta)d$. The Switch row has Bellman right side $e-(1-e)(1-\eta)d=(1+a)d$ by (7). Thus all supported actions are exactly optimal against these rivals; discounted contraction verifies optimality even against unrestricted behavioral deviations, while player 2 is always indifferent. This is a genuine discounted Nash profile of the virtual game. Also $d/\eta\to1$ and $e/\eta\to2$.

The honest state hazards are $h_A=(1-p)r+pe$, $h_B=r$. In the further redirected chain $K_\eta$, the off-diagonal entries are

$$
 K_\eta(A,B)=\tfrac12[\eta+(1-\eta)h_A]+(1-\eta)p(1-e),\qquad
 K_\eta(B,A)=\tfrac12[\eta+(1-\eta)r].
$$

So $\pi_A=K_\eta(B,A)/(K_\eta(A,B)+K_\eta(B,A))\to1/4$, $h_A/r\to3$, and $q/r\to3/2$. The only absorbing event carrying the mark Switch is the simultaneous pair (Switch, Trigger) at $A$, with true prize $+1$. Its normalized mass $\pi_Ape/q\to1/3$. Both factors have logarithmic rarity exponent $1/2$ relative to $q$. The supported physical terminal score at the common discounted price consequently satisfies

$$
 \frac{\pi_A p}{q}(B_{\rm Switch}-h_{\rm Switch}w)
 =\frac{\pi_Ape}{q}\longrightarrow\frac13 .
$$

The offsetting physical transport in (6) is $-(1-\eta)\pi_Ap(1-e)2d/q\to-1/3$. Using the true virtual terminal price $y$ instead of $w$ changes the last normalized raw score by $o(1)$, because (4) gives $y=a\pi V/q=O(d)$ for these zero live flows. There is a stronger variant using (7) with $a=0$ and still $r=\eta^2$. Every stationary and behavioral own response absorbs with uniformly positive per-date probability for fixed $\eta$. The same two equations are exact undiscounted terminal Bellman ties, $U_A=d,U_B=-d,y=0$, and the same marked contribution tends to $1/3$.

Thus neither an exact own discounted tie nor an exact own harmonic terminal tie permits replacing the rare action's physical survival transport by zero. This example does not test additional restrictions on selected rows that might arise from another fixed-point construction. To recover a mark argument, one needs an incentive-compatible physical implementation of the transfer between live states, or a structural bound on the right side of (6) for the specific selected rows. The witness has no external correlating device and does not challenge uniform Nash existence. No compiler, proof server or solver was started for this calculation.

# Sequential terminal tests for signed recursive games

Consider a finite public game with zero rewards at its live states $S$ and permanent prizes $R(t)\in[-B,B]^I$ on absorption, where $B\ge1$. The terminal payoff is the prize on absorption and zero on perpetual live play. Actions are independently randomized conditional on the full public record. Use the sup norm.

**Theorem (paper proof).** The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds if and only if the successive compact menus below stay nonempty at every state. Each step tests either honest play or a single player. Its witnesses are finite trees with terminal comparisons at every node, including histories of prescribed probability zero.

In a counterexample with the fewest live states, the first failed test has a common strictly positive minimum at all live states. At an honest test, the minimizing prices are common and every one-stage Nash product on minimizing inputs stays live. At a test of player $i$, **every available live price is strictly negative for $i$**. The sets of minimizing own prices are common, and every one-stage Nash product on minimizing inputs has a best response of $i$ keeping play live. These conclusions concern the menu just before the failure.

We use the [equivalence with all-history terminal equilibrium](uniform-subgame-perfection-recursive.md) and the [normalization of terminal menus](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation). The argument extends the [honest terminal residual](uniform-subgame-perfection-positive-residual.md) by testing what an individual player can earn when a negative surviving label is replaced by zero.

## 1. The finite tests

At each state $s$ take a nonempty compact menu $X_s\subseteq[-B,B]^I$, using the singleton true prize at each permanent state. A trial is a finite public tree from a specified state. It ends on absorption or at a live leaf with label $w\in X_t$ in the actual state $t$. Allow variable leaf times of bounded length, including a single root leaf. Include every feasible action tuple and successor. Write $W$ for the endpoint label or prize, $L$ for the event of a live leaf, and $y=\mathbb E W$ under compliance. At each node the honest price is the conditional expectation computed from that node using its prescribed continuation.

The error of a trial is the largest unilateral gain **at any node** when terminal receipts are $W$. This tests full continuation policies. In addition to this common error, record one of the following root quantities:
$$
\begin{aligned}
 b_0&=\mathbb E[{\bf1}_L\|W\|],\\
 b_i&=\sup_{\tau_i}\mathbb E_{\tau_i}
       [W_i+{\bf1}_L(-W_i)^+]-y_i,\qquad i\in I .                 \tag{1}
\end{aligned}
$$
The other players use their prescriptions under $\mathbb E_{\tau_i}$. The extra term in the second line replaces a live leaf's payment to $i$ by $\max(W_i,0)$. Both quantities are nonnegative, using compliance as an option in the second line.

For $x\in X_s$ let $r_j^X(s,x)$ be the least limiting $b_j$ over sequences of trials from $s$ with errors tending to zero and honest prices tending to $x$. Here $j=0$ or $j\in I$. Equivalently, take the closure of the bounded triples (error, honest price, $b_j$) and minimize the last coordinate in the fiber at $(0,x)$. Thus the minima exist, the functions are lower semicontinuous, and a single root leaf gives
$$
    0\le r_0^X(s,x)\le\|x\|,\qquad
    0\le r_i^X(s,x)\le(-x_i)^+                                  \tag{2}
$$
at live states. All residuals are zero at permanent states.

We call a menu terminally closed if every limit of honest prices from trials of vanishing error belongs to the corresponding menu. Equivalently, the distances to the menus tend to zero uniformly over all nodes of all such trials, by taking subtrees and using compactness. Let $\mathcal N(X)$ take all one-stage Nash outputs using an $X_t$ price for each actual successor record, including unsupported ones. For nonempty terminally closed menus put
$$
                 C(X)=\bigcap_{l\ge0}\mathcal N^l(X).
$$
The [normalization lemma](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation) gives nonempty compact terminally closed menus with $\mathcal N(C(X))=C(X)$. In particular each normalized price can be continued by an exact one-stage Nash decomposition.

Start with $X^0=C(\text{full box})$, where the box has the prescribed permanent singletons. Use any fixed sequence in which $0$ and each player occur infinitely often, for example a repeated cycle. At step $k$ with test $j$ form
$$
 Z_s^k=\{x\in X_s^k:r_j^{X^k}(s,x)=0\}.
$$
If any $Z_s^k$ is empty the test fails. Otherwise put $X^{k+1}=C(Z^k)$. The procedure uses only nested menus.

**Substitution and closure.** In a trial of error $d$ replace each live leaf of label $w$ by a trial of error at most $e$ and honest price within $e$ of $w$. The old honest prices move by at most $e$. At every old node a deviator's expected payment grows by at most $2e$, by conditioning on the original endpoint under that policy. Hence the new terminal error is at most $d+3e$. For a test $j$, choose the appended trials with $b_j\le r_j^X(t,w)+e$. The new honest residual for test $0$ is at most $\mathbb E[{\bf1}_L r_0^X(t,W)]+e$ when that test is used. For a test of $i$, the new $b_i$ is at most
$$
 \sup_{\tau_i}\mathbb E_{\tau_i}
          [W_i+{\bf1}_L r_i^X(t,W)]-y_i+3e .                     \tag{3}
$$
Indeed an appended adjusted payment is at most $w_i+r_i^X(t,w)+2e$, and the root price changes by at most $e$. These estimates also apply when only selected leaves are replaced, retaining the original live corrections in (1) at unreplaced leaves.

In particular if $X$ is terminally closed, so is any everywhere nonempty zero family $Z$ obtained from it. For a sequence of vanishing-error trials into $Z$, append the chosen trials into $X$ with $e\to0$. For the targeted test the first two terms on the right of (3) together are at most the original terminal error, since all the appended residuals are zero. The new $b_j$ tends to zero in either test and the limiting price belongs to $X$ by terminal closure. It therefore belongs to $Z$. This proves that every normalization used above is legitimate.

## 2. From surviving menus to a single profile

If all tests succeed put $X^\infty_s=\bigcap_k X_s^k$. These compact sets are nonempty. The nested menus converge to them in Hausdorff distance, uniformly over the finitely many states. Also $\mathcal N(X^\infty)=X^\infty$ by compactness of the one-stage products and their finite arrays of prices, using $\mathcal N(X^k)=X^k$ at every step.

Every $x\in X^\infty_s$ admits trials into $X^\infty$ of arbitrarily small error, price mismatch and $b_j$ for each test $j$. Use arbitrarily late occurrences of $j$ and membership in $Z_s^k$. Project their $X^k$ leaf labels to $X^\infty$ at uniformly vanishing cost. A change of at most $e$ in every leaf moves every honest price by at most $e$, the terminal error by at most $2e$ and the quantities in (1) by at most $2e$, independently of the lengths.

Choose one root in each limiting menu before the tolerance. In each round play one exact Nash decomposition into $X^\infty$, then one trial of each type in the cyclic order. Start each new part at the actual preceding label and state. Freeze at the true prize on absorption. At trial number $n$ require error, mismatch and the tested $b_j$ all at most $e_n>0$, where $\sum_n e_n$ can be arbitrarily small. The exact stages have zero error and mismatch. A trial can have length zero. The exact stage in each round ensures that play is specified at all physical dates. All choices are made on the actual public tree, including after unsupported observations.

At successive part boundaries let $V$ be the current label, held at the prize after absorption. From an arbitrary history inside a part, use the honest price of the remaining subtree as the first label and finish that part. At a part boundary the conditional expectation of the next $V_i$ under an override by $i$ is at most the present $V_i+2e_n$ for a trial and at most $V_i$ for an exact stage. The honest expectation differs from the present label by at most $e_n$. The same bounds hold for the first partial part by the all-node terminal comparison. Each part ends in finite time conditional on its starting record, and a deviation may use the entire past.

Under an override, adding the remaining deterministic tail of the upper error allowances to $V_i$ gives a bounded supermartingale at the boundaries. Thus $V_i$ converges almost surely and in expectation. Under compliance this holds for every coordinate. At the ends of the honest tests the expectation of the live norm is at most $e_n$. Hence on perpetual survival the honest limit is zero almost surely.

Under an override by $i$, at the start of a test for $i$ with $V_i\le-\delta<0$ the expected adjusted payment in (1) is at most $-\delta+2e_n$. Since this payment is nonnegative on live leaves and at least $-B$ on absorption, any such sufficiently late test absorbs with conditional probability at least $\delta/(2B)$. The expected number of these live starts is finite, by summing the probabilities of the disjoint absorptions. On perpetual survival a limit strictly below $-\delta$ would give infinitely many such starts. Taking positive rational $\delta$ proves that the deviator's limiting label is nonnegative on survival.

Consequently the honest limiting label equals the terminal payoff, and the deviator's limiting own label bounds the terminal payoff from above. The estimates at part boundaries give honest root mismatch at most $\sum_n e_n$ and terminal regret at most $3\sum_n e_n$ at every history. The [signed terminal theorem](uniform-subgame-perfection-recursive.md) gives the required uniform Cesàro conclusion with the selected roots.

## 3. Stopping trials in a smaller game

The following argument proves necessity and the freezing property used for a first failure. Fix a reached menu $X^k$. Freeze any proper subset $A\subset S$, possibly empty, at chosen prices $z_t\in X_t^k$ for $t\in A$. Treat them as permanent prizes in the smaller game. Suppose we have a sequence of profiles there with all-history terminal regrets $d_l\to0$. At a still-live record $h$ let $U(h)$ be the honest terminal expectation and $D_i(h)$ the supremum under an override by $i$, suppressing the profile index. Thus
$$
                    U_i(h)\le D_i(h)\le U_i(h)+d_l .
$$
At an endpoint use its prize, including $z_t$ upon frozen arrival. Let $T$ be the time of first genuine or frozen absorption, with $T=\infty$ if play never ends.

**Stopping for an honest test.** From any still-live starting record, cut at $T$ or a finite deadline $N$, whichever comes first. On unended branches pay $U(h_N)$. The honest expected norm there, counted with its probability, is at most $B\Pr(N<T<\infty)$ by conditioning on the record. Choose $N$ to make this at most $1/l$.

**Stopping for a targeted test.** Fix $\delta>0$. Stop also at the first still-live record with $D_i\ge-\delta$. There is a deadline $N$ making the probability of a still-live deadline leaf with $D_i<-\delta$ at most $1/l$ under **every** override by $i$. Indeed, on the event $E_N$ of staying live and below $-\delta$ through date $N$, every continuation has conditional probability at least $\delta/B$ of eventual absorption. Otherwise the bound $-B$ on prizes and zero on perpetual survival contradict the definition of $D_i$. For any fixed override,
$$
              (\delta/B)\Pr(E_N)\le\Pr(N<T<\infty)\longrightarrow0 .
$$
The probabilities of $E_N$ are decreasing continuous functions of the override on the compact product of behavioral simplexes, since $E_N$ is determined by finitely many records for the fixed profile. The convergence is uniform by the nested closed-set property. Pay $U$ at still-live stops. Replacing $U_i$ there by $\max(U_i,0)$ costs at most $\delta+d_l+B/l$ in expectation under every override. We take $\delta=1/l$.

Both stopped trees have honest root price $U$ and terminal error at most $d_l$ in the ordinary endpoint labels. At every internal history a deviator can resume compliance at the stop, reproducing those labels in expectation. The deadlines may depend on the profile and starting record. This suffices for any sequence of such records.

**Projection through earlier tests.** Uniformly over the still-live records of these profiles,
$$
                 \operatorname{dist}(U(h),X^k_{s_h})\longrightarrow0 .
                                                                    \tag{4}
$$
We give the induction, including normalization. Suppose all limiting prices belong to a terminally closed family $Z$, and every frozen $z_t$ lies in $C(Z)_t$. Then all limiting prices belong to $C(Z)$. For every fixed depth, take a converging subsequence of the first levels of products and prices after rerooting. At frozen arrivals append exact Nash decompositions of $z_t$ into $C(Z)$ to the required depth in the original game. At genuine absorptions keep the prize. All one-step comparisons pass to exact Nash comparisons, since one change followed by compliance was allowed at each record and the honest prices satisfy the expectation recursion. The limiting root therefore belongs to every $\mathcal N^l(Z)$, proving the assertion. This proves (4) at $k=0$ using the full box.

Suppose the assertion holds through $X^q$ with $q<k$. Apply the stopping rule of test $q$ above to any chosen sequence of records. At each unended stop project $U$ to $X^q$ at uniformly vanishing cost by the induction hypothesis. At frozen arrivals graft trials into $X^q$ of vanishing error, mismatch and tested residual, possible since $z_t\in Z_t^q$. Use the substitution estimate of Section 1. The unended stops contribute vanishing honest norm or vanishing adjusted-payment correction by the stopping estimates. The grafts contribute vanishing residual. Thus every limiting root price belongs to $Z^q$. The preceding normalization argument gives membership in $X^{q+1}$. At every step uniformity follows by taking any offending sequence of records and extracting convergent prices in one fixed state. This proves (4).

For necessity take $A=\varnothing$ and profiles with all-history terminal regrets tending to zero, supplied by the signed terminal theorem. At each reached step the same stopping and projection argument places every limiting root price in the next zero family, with no frozen grafts needed. Every state has an initial record. Hence no step fails, and the fixed limiting roots also survive normalization. This completes the equivalence.

## 4. What a first failure forces

Suppose a counterexample has the fewest live states. Let $X=X^k$ at the first failed step of type $j$, and abbreviate $r_s(x)=r_j^X(s,x)$. Write
$$
       a_s=\min_{x\in X_s}r_s(x),\qquad
       M_s=\{x\in X_s:r_s(x)=a_s\},\qquad a=\max_{s\in S}a_s .
$$
Compactness and failure give $a>0$. Freeze any nonempty proper subset $A$ at prices $z_t\in X_t$. By minimality the smaller game has profiles as in Section 3. For a sequence of still-live records in state $s$ with honest prices tending to $u$, (4) gives $u\in X_s$.

Apply the stopping rule for the failed test, project the unended labels to $X$ and append trials approaching $r_t(z_t)$ at frozen arrivals. For test $0$ this gives
$$
      r_s(u)\le \liminf_l\sum_{t\in A}p_{l,t}\,r_t(z_t),            \tag{5}
$$
where $p_{l,t}$ is the honest probability of a frozen arrival at $t$ by the stop. For a test of $i$ write $W_l$ for the ordinary stopped payment before projection or grafting, $U_l$ for the honest starting price, and $F_t$ for a frozen arrival at $t$ by the stop. Then
$$
 r_s(u)\le\liminf_l\ \sup_{\tau_i}
 \left\{\mathbb E_{\tau_i}\!\left[W_{l,i}+
          \sum_{t\in A}{\bf1}_{F_t}r_t(z_t)\right]-U_{l,i}\right\}.
                                                                    \tag{6}
$$
Indeed (3) charges the frozen residuals, and the adjustment at unended leaves is uniformly negligible by Section 3. All errors tend to zero. The lower limits in (5) and (6) follow by taking a subsequence attaining the lower limit and a further convergent subsequence of the bounded trial quantities. The ordinary payment in (6) has expected gain at most $d_l$ for every override.

If some $a_t<a$, freeze precisely those states at minimizing prices. From a maximizing state both (5) and (6) give $a\le\max_{t\in A}a_t<a$. Thus
$$
                             a_s=a>0\qquad(s\in S).                \tag{7}
$$
With one live state (7) is immediate. The following common-price assertions in that case need no freezing either.

**Honest failure.** Freeze a single $t$ at $z\in M_t$. From every other state (5) forces honest frozen arrival with probability tending to one, since the left side is at least $a$ and the right side is at most $a$. Thus $u=z$ and $z\in M_s$. Reversing the roles gives common minimizing sets. For a one-stage Nash product with every supported live label minimizing, and any other live prices in $X$, let $Y$ be its honest output and $H$ its absorption probability. Terminal closure gives $Y\in X_s$. Substitution gives
$$
                       a\le r_s(Y)\le (1-H)a .
$$
Thus $H=0$ and $Y\in M_s$.

**Targeted failure.** Now $j=i$. By (2) and (7),
$$
                       x_i\le-a\qquad(x\in X_s,\ s\in S).          \tag{8}
$$
In particular, for any frozen choices in $X$, (4) makes $D_i\le-a/2$ throughout the smaller game's still-live records for large $l$. Every override of $i$ then reaches a genuine or frozen prize almost surely, by the same conditional absorption argument as in Section 3.

Freeze a single $t$ at $z\in M_t$. In (6) take overrides approaching the displayed suprema. The ordinary gain is at most $d_l$, and the only extra term is $a\Pr_{\tau_i}(F_t)$. Since $r_s(u)\ge a$, the arrival probabilities tend to one, the ordinary gains tend to zero and $r_s(u)=a$. Boundedness gives $u_i=z_i$. Consequently the compact sets
$$
                          \{x_i:x\in M_s\}
$$
are identical across the live states. The argument forces the own coordinate because the high arrival probability here is under an override.

Finally, assign minimizing prices to **all** live records of a one-stage game and take any Nash product with output $Y$. For a pure action $d$ of player $i$, let $H_d$ be the absorption probability under that override and $Z_i(d)=\mathbb E_{d,x_{-i}}W_i-Y_i$ its ordinary gain, with $x$ denoting the prescribed product. By (3),
$$
          a\le r_s(Y)\le \max_d\{Z_i(d)+(1-H_d)a\}\le a .          \tag{9}
$$
Thus $Y\in M_s$ and some best response has $H_d=0$. If the minimizing labels are chosen with a common own price $p$, that response pays $p$ with certainty, so $Y_i=p$. All rows with positive absorption probability then give conditional mean prize at most $p$ to $i$.

If the common minimizing own-price set contains some $p'<p$, the same Nash product has a **supported** action of $i$ with zero absorption probability. Reprice every live record following an unsupported action of $i$ at a minimizing label with own price $p'$. This weakens only that player's comparisons, since each rival faces the original prescribed mixture of $i$. The product stays Nash with unchanged output. By (9) there is a best response with zero absorption probability, and every unsupported action with zero absorption probability now pays only $p'<Y_i$. The resulting supported action also stays live in the original game. $\square$

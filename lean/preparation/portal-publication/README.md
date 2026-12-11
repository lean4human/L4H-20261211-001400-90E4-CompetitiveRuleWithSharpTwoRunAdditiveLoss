# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    One competitive rule with sharp additive loss on at most two runs

## Original statement

    Does there exist a universal real constant $c\ge 1$ such that for every real reset price $K>0$ one can choose a single deterministic online rule $\pi_K$ satisfying the following for every finite session $S$ and every comparator schedule $r$ on $S$?
    
    $$C_{\pi_K}(S)\le c\,C_r(S),$$
    
    and, if the increment sequence of $S$ has at most two runs,
    
    $$C_{\pi_K}(S)\le C_r(S)+2K.$$
    
    Here $C_{\pi_K}(S)$ is the cost of the schedule induced by $\pi_K$. Because a cost-minimizing comparator exists, requiring both bounds for every comparator is equivalent to requiring them against the optimum with hindsight.

## Source or original work

    Vasco Schiavo (2026), A Sharp Additive Bound for the Threshold Rule in Repeated Rent-or-Buy, arXiv:2611.06955v1, Section 5.B, third open question, PDF p. 15. The model is specified in Section 2, Definitions 2–4, PDF pp. 3–4.

## Definitions and assumptions

    A session $S$ consists of $T\ge 1$ calls and a schedule-independent list $(a_1,\ldots,a_{T-1})$ of nonnegative real increments. An arbitrary comparator schedule is a vector $r=(r_1,\ldots,r_T)\in\{0,1\}^T$ with $r_t=1$ denoting a reset. Define the incoming history $h_t$ and cost by
    
    $$h_1=0,\qquad h_{t+1}=(1-r_t)h_t+a_t\quad(1\le t<T),\qquad C_r(S)=\sum_{t=1}^T(h_t+r_tK).$$
    
    Every call pays the full incoming history, including reset calls and the final call. There is no cost after the last call. On call $t$ the rule sees only the prefix $(a_1,\ldots,a_{t-1})$, which is empty at the first call. The rule may depend on $K$ and has no advance information about the horizon or the runs. A run is a maximal contiguous block of equal increments. The empty increment list has zero runs, and a list with at most two runs is a concatenation of two constant lists, allowing empty lists and equal rates.

# Channel Reallocation Test Design

For deciding whether to move recruitment or acquisition budget between channels. Built after a comparison that looked decisive and was not.

## The flaw this exists to prevent

A vendor reports cost per applicant for your account. A second channel reports cost per applicant for a narrow role type. You compare the two numbers and conclude the second channel wins.

The numbers are not comparable. One is a blended average across every role you run, weighted by whatever mix happened to be live. The other is specific to one high-demand role. The blend hides the range. You are comparing a portfolio average to a single position and calling it a channel result.

The same trap shows up in ecommerce as blended ROAS against a single campaign's ROAS, and in B2B as cost per lead across all forms against cost per lead from one gated asset.

Before you compare two cost figures, ask three questions:

1. What population is in the denominator of each?
2. Over what window, and did both windows contain the same seasonality?
3. Was demand held constant, or did one channel get the easier requisitions?

If any answer differs, the comparison is not evidence.

## The design

**Structure.** Concurrent matched split. Not sequential. Sequential tests confound the channel with the calendar.

**Matching.** Pair requisitions or campaigns on the attributes that drive difficulty: role type, seniority, location, shift or offer terms, and historical time to fill. Assign one of each pair to each channel. Unmatched inventory stays out of the test.

**Duration.** Long enough to clear the full funnel lag, which for hiring means through offer acceptance, not through application. Two months is a realistic floor. Anything shorter measures top of funnel and calls it a hiring result.

**Budget.** Equal spend per arm, or equal spend per matched pair if pairs differ in cost.

## Metrics

**Primary: cost per quality outcome.** Define quality before launch and write the definition down. For hiring, this is typically cost per hire that clears a stated screen, not cost per applicant. Applicant volume is the metric every channel optimizes for and the one that correlates worst with the thing you need.

**Secondary:** time to fill, screen pass rate, offer acceptance rate, and 90-day retention if you can wait for it.

**Diagnostic:** cost per applicant, click through rate, apply start to apply complete. Useful for explaining a result. Never the basis for a decision.

## Reading the result

State the minimum difference that would change your budget decision before you see data. If the observed gap is smaller than that, the finding is no difference, regardless of what the percentage change looks like.

Report the confidence interval or the range across matched pairs, not just the point estimate. Two channels with overlapping ranges have not been separated by this test.

Write down what you would need to see to run it again. Channel performance decays; a result is good for a season, not forever.

## One-page brief format

Objective. Design in three sentences. Matched pairs and how they were matched. Primary metric and its definition. Result with range. Decision. What we would test next.

Fits on one page. If it does not, the test was too complicated.

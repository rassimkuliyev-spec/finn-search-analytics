FINN | Search visibility and clicks
Extract the entire ZIP and open FINN_Analytics_EN.pbip in Power BI Desktop. Select Home > Refresh to load the embedded aggregate. No CSV path is required.

Scope: first 1,000 users in file order, up to 20 steps each. Only search impressions appear in the report. events.csv also includes recommendation events. UserRow is an ordinal, not a platform ID. The depth slicer on Search overview filters that page.

Reading the charts: click share uses all clicks with a verified rank as denominator for the selected depth. On Position visibility, the denominator at rank k is the number of sample impressions reaching k. The numerator includes only clicks verified at k. Unknown rank is never imputed. Zero is an internal code. Depth derives from slate_lengths minus the reserved slot. Up to 24 ranks can be verified using the stored array.

Reconciliation: 11,551 searches = 2,222 no-click + 31 unresolved + 9,298 verified. Of verified clicks, 4,546 occurred at ranks 1–3 (48.9%). Authors retained 10% of no-click slates, restricted user activity and capped depth. Rates describe this sample. The observational data do not establish the effect of changing rank.

Source: https://github.com/finn-no/recsys_slates_dataset/tree/b394e522db42e66d002144d484f4e2b941b519c2
Methods: https://doi.org/10.1007/s10618-022-00849-w
Reproduce from the original data/data.npz with python reproduce.py data.npz. To audit the CSV, run audit.sql in DuckDB from this folder.

Exact depth counts each impression once. Reach at rank k includes every impression with depth >= k. Reach values across positions overlap. The last recorded depth is capped at 25.

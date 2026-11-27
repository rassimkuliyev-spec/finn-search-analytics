# Where do users click in search results?
Product analytics portfolio case using the public FINN.no ranked-list dataset. Built with AI assistance using Python, SQL and Power BI Desktop.

In 11,551 search impressions from the first 1,000 user rows, 9,298 clicks have a verified position. Of these, 4,546 (48.9%) landed in the top three. When users saw at least ten listings, the share was 752 of 3,601 (20.9%). Short lists mechanically concentrate clicks at the top.

![Share by depth](depth.png)

## Reproduce
Open FINN_Analytics_EN.pbip in Power BI Desktop and refresh. From the repository directory, run audit.sql and depth.sql in DuckDB on events.csv. README.txt documents the extraction and input fields.

## Interpretation
An impression is one displayed list. Viewing depth measures how far the user scrolled. Rank is the selected position. The sample uses the first 1,000 users in file order. FINN retained 10% of no-click impressions. Rates describe this extract; a causal ranking effect requires an experiment. A future A/B test could randomize users between ranking variants and compare the share initiating contact. This extract contains neither assignment nor contact outcomes.

[Source dataset](https://github.com/finn-no/recsys_slates_dataset) · [Research paper](https://doi.org/10.1007/s10618-022-00849-w)

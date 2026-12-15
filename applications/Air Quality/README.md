# SPod sensor data

For Section 5.1, start with the [window and sensor index](../README.md#air-quality) and the [saved curves](../../engineering/E45_SPod_1Hz_Window/results_3265072/). They correspond to the one-second readings from site S08, sensor d, on 15 June 2018.

- [grab_chunk.R](../../engineering/E45_SPod_1Hz_Window/data/grab_chunk.R) extracts the two-hour window from the original daily file.
- [e45c_subset.R](../../engineering/E45_SPod_1Hz_Window/data/e45c_subset.R) selects the complete 50-minute window from that extract.
- [make_spod_window.R](../../paper/figures/make_spod_window.R) recreates the paper plots using the fitted curves.

The [data inventory](DATA.md) records the older daily-file inventory and 10-second analysis. Check the data provider's redistribution terms before sharing the underlying sensor files.

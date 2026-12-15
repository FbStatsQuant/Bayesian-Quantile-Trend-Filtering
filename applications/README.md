# Applications

## Air quality

[Section 5.1](../paper/sections/data_application.tex) uses one reading per second from SPod sensor d at site S08 on 15 June 2018. The source is the air-quality study of Brantley, Guinness and Chi (2020), *The Annals of Applied Statistics* 14(2), 585–604. The readings are in detector counts.

| Window | Observations | Results |
| --- | --- | --- |
| 13:20 through 14:09:59 | All 3,000 seconds observed | [Main analysis and README](../engineering/E45_SPod_1Hz_Window/results_3265072/) |
| 13:10 through 15:09:59 | 7,080 observed seconds, 120 interpolated | [Two-hour analysis](../engineering/E45_SPod_1Hz_Window/results_3248670/) |

The [window extraction code](../engineering/E45_SPod_1Hz_Window/data/) identifies the inputs. The [plotting script](../paper/figures/make_spod_window.R) reads saved fits, so it does not require the full daily files. The [data notes](Air%20Quality/) distinguish this analysis from the earlier 10-second series. Third-party data are subject to the provider's terms.

## Growth centiles

[Section 5.2](../paper/sections/data_application.tex) reports an earlier analysis fitting each centile separately. The [growth directory](Growth/) contains the data and a joint-sampler example. A [separate rerun](../engineering/E48_Growth_Rerun/) implements grouped individual fits and the LMS comparison. The original scripts for the growth PDFs are unavailable.

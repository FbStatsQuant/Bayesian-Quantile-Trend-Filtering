# Munich Rent: archived result draws

The Munich rent application was removed from the paper on 2026-10-28. The code, the small data (`data/`) and the current k = 2 summaries (`results_k2/`) stay in this folder. The older and superseded draws under `Others/results*` (about 115 MB of .rds, 90 files: `results`, `results_onizuka`, `results_onizuka_k2`, `results_pmala`, `results_pmala_k2`) were planned for archiving to the PC through E-01 and removal from git.

Update 2026-12-02 (Engineering): that removal was never applied. Under the H3 decision (`engineering/H_RW/H3_PLAN.md`) the 33 draws stay tracked in this private repository, and the public build drops them. No E-01 receipt is recorded; E-01 ran from Owls. Owls down since 2026-12-02; this is not running on the PC.

- PC location: TODO (E-01 run id from the receipt).  Receipt: TODO.
- Per-file SHA-256 of the archived .rds files (taken before removal):

| File (under Others/) | Bytes | SHA-256 |
|---|---|---|
| results/all_quantile_fits.rds | 12476827 | e375d2714cb7f0d1a85e303c725d4dfc050f3afa2695f5c6b3971cb5a0c8417a |
| results/fit_tau_10.rds | 2680451 | 62e0c83681f304573dabb6b5a19d3eeb0a779bdcdd99955c3912867307563c73 |
| results/fit_tau_30.rds | 2734111 | 53e47bd3f8e7a0b35612c20bc555058d82add6c828501d767fbc042a52f6efb1 |
| results/fit_tau_50.rds | 2624722 | 91926967381c161fae82c6f9860f469e8ec910e8e5a9c52e804eb54ef5a3470d |
| results/fit_tau_70.rds | 2517179 | d5318b5869d1f0ff11a66995d5c249c8acb86ddb15f7514903996e169cc6a394 |
| results/fit_tau_90.rds | 1913151 | 35bfd92089b690b9c195957b9f7910b4fa263a49f4c212a69c0a860da46e2185 |
| results_onizuka/fit_tau_10.rds | 4835388 | 68dc165a032b3fab5de503d3294ccac9d3a7372942005e3d8765af7f3e020e43 |
| results_onizuka/fit_tau_30.rds | 4835716 | 8691046931355a21baed3bb2d6d97d0287feaa87f02f6f7b741498fc97e981c8 |
| results_onizuka/fit_tau_50.rds | 4806164 | b8b26c24ca6b475c3862d0980b588809854942747de27960fce04ab2490337db |
| results_onizuka/fit_tau_70.rds | 4775020 | 82823ffdf0a97b26c330525e0cc012c97c9124222a23852b72e582e9ad807bbe |
| results_onizuka/fit_tau_90.rds | 4775254 | 848ffd9c35dc01979a0233cb000e800473e9b41b1187ad40e42c7a7aec57f359 |
| results_onizuka_k2/all_quantile_fits.rds | 24115580 | dce6c5826037b2f876bbc75413d539698a0d6b7a2267fab9bd178ac101eba399 |
| results_onizuka_k2/fit_tau_10.rds | 4864235 | 7c7afb5bfd881186f431f7ad5fb7d84f255278eab360584790bd5dd5e2871bc4 |
| results_onizuka_k2/fit_tau_30.rds | 4846664 | 377e34a050f888787726837725bb36613615deff06eaa7dbe535874d23a2931d |
| results_onizuka_k2/fit_tau_50.rds | 4820844 | 6aa2d94b707dc4dcd9bce9a47661aa4a630b297df218c5a5f6d98bf145297665 |
| results_onizuka_k2/fit_tau_70.rds | 4794628 | b1ac871764efaf041e181b02f0194ba5e4cffd5437203a4e0cfa7142039a6125 |
| results_onizuka_k2/fit_tau_90.rds | 4789010 | 874d3f46619d03ad73396c9a43f5fefceed3587417a0fba899166cc559a932d0 |
| results_pmala/fit_tau_10.rds | 2695378 | 32e47a32efbbabbd24eaa1d3ca716dbbc1d81bbc13a62f6ccf31625197541503 |
| results_pmala/fit_tau_30.rds | 3197967 | ec0c114b4ffb3b4ca49c7e5d23b1e3e07743e86bf1a71341f00004c13a9335e0 |
| results_pmala/fit_tau_50.rds | 3123830 | d5eab6aaec95ffb5f12e14c9e43a00b5e5e2517c6d358bdfbb01523c77c8d9fb |
| results_pmala/fit_tau_70.rds | 2831025 | 61109329d6c457f9343e3f5b3f2e1050b608b9af88e08bbc86b71a370ea45311 |
| results_pmala/fit_tau_90.rds | 2268437 | fa46afa703f03702576d5f9024da6fef4ab12884f36632773bb1b3e63f316f15 |
| results/validated/all_quantile_fits.rds | 440431 | c11158f87e8b7bd30f2186cea0051a8462990ef5b0d7ec25e63f471a61cbeb6d |
| results/validated/fit_tau_10_chain_01.rds | 44269 | 446214876b661528ae40f171e004ba5629622ef1b910b69c600f6510b95ad245 |
| results/validated/fit_tau_10_chain_02.rds | 44288 | 62000179b9a68ec9278ba3786e14255a1c108fd257b9b9da3e27668477fe2392 |
| results/validated/fit_tau_30_chain_01.rds | 44199 | 139cef86b9b0adfd45c05315346a02c0bbeaf1382f46a88b2e271b4dc5aab498 |
| results/validated/fit_tau_30_chain_02.rds | 44217 | 137eece8f1ada48f0a94dfb731965feac3f64f5241093e39479257775ff95227 |
| results/validated/fit_tau_50_chain_01.rds | 44254 | e83ec3d324f7ed2cce70f46a5b8fe0e0c972d099f31b2572ef073e8c113c5e31 |
| results/validated/fit_tau_50_chain_02.rds | 43340 | 56ca8b8885dd712f3de666e16b7dd08d82ae31a7cde0a80da070392917a94f3a |
| results/validated/fit_tau_70_chain_01.rds | 44259 | 60c8c95ea5cd6c6c7aaaa2547ca4dc2336cc50a3f79c3929b282fbb1237e5c95 |
| results/validated/fit_tau_70_chain_02.rds | 43289 | 55e04c5c80bc94efe66d9ffff5050a0ad115e8ddae5d8b907ad26dd7ceaa2c6f |
| results/validated/fit_tau_90_chain_01.rds | 44249 | 69014675c8b1885dfcb2bc4f8c912cbdfad6e2b0707386398bb6330156a59357 |
| results/validated/fit_tau_90_chain_02.rds | 44098 | b670c84025629b8cca25e04f5a1febcede79ba35777ce6618364345c6c838ba2 |

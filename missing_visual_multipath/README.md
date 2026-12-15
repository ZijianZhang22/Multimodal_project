# Alignment experiments

[Report overview](../README.md) · [Setup](../docs/setup.md) · [French retrieval and ablations](../docs/ablations/README.md) · [Tests](tests/)

Run commands from the repository root. Python files implement experiments and shared routines. Shell scripts provide launchers for specific configurations. Start with `modal_validation.py` for speech as a pivot and `audio_target_retrieval.py` for speech as a retrieval target.

## Image pivots and language retrieval

[`reverse_visual_bridge.py`](reverse_visual_bridge.py) · [`reverse_visual_extended.py`](reverse_visual_extended.py) · [`flickr_sw_textcontrol.py`](flickr_sw_textcontrol.py) · [`run_flickr_sw_fresh.sh`](run_flickr_sw_fresh.sh) · [`modal_validation.py`](modal_validation.py)

## Text pivots and visual retrieval

[`run.py`](run.py) · [`run.sh`](run.sh) · [`run_xm3600_sw_image.py`](run_xm3600_sw_image.py) · [`missing_modal_ot.py`](missing_modal_ot.py)

## Pivot comparison and map selection

[`run_pivot_fusion.py`](run_pivot_fusion.py) · [`geometry_correction.py`](geometry_correction.py) · [`edge_geometry_retrieval.py`](edge_geometry_retrieval.py) · [`run_oeaa_cifar.py`](run_oeaa_cifar.py) · [`run_mc_oeaa.py`](run_mc_oeaa.py) · [`run_bags.py`](run_bags.py)

## Rosetta feature comparisons

[`rosetta_official_bridge.py`](rosetta_official_bridge.py) · [`run_rosetta_official_bridge.sh`](run_rosetta_official_bridge.sh) · [`confirm_rosetta85.py`](confirm_rosetta85.py) · [`rosetta_subspace_diag.py`](rosetta_subspace_diag.py)

## Speech experiments

[`audio_target_retrieval.py`](audio_target_retrieval.py) · [`audio_stronger.py`](audio_stronger.py) · [`audio_cross_dataset.py`](audio_cross_dataset.py) · [`audio_paper_compare.py`](audio_paper_compare.py) · [`audio_official_gcpa.py`](audio_official_gcpa.py)

## Generation and classification

[`bridge_downstream.py`](bridge_downstream.py) · [`bridge_image_generation.py`](bridge_image_generation.py) · [`run_image_generation.sh`](run_image_generation.sh)

## Controls and parameter sweeps

[`ablate_visual_pivots.py`](ablate_visual_pivots.py) · [`run_visual_ablation.sh`](run_visual_ablation.sh) · [`add_text_only_baselines.py`](add_text_only_baselines.py) · [`run_text_only_baselines.sh`](run_text_only_baselines.sh) · [`shuffle_image_ablation.py`](shuffle_image_ablation.py) · [`wrong_image_math.py`](wrong_image_math.py) · [`run_wrong_image.sh`](run_wrong_image.sh) · [`sweep_pair_budgets.py`](sweep_pair_budgets.py) · [`run_pair_sweep.sh`](run_pair_sweep.sh) · [`run_dim_sweep.sh`](run_dim_sweep.sh)

# Recovering Missing Edges in Multilingual and Multimodal Alignment Graphs

**A Comparison of Visual, Text and Speech Pivots**  
Zijian Zhang · Johns Hopkins University · Multimodal Understanding and Generation, Fall 2026

Can two frozen encoders be aligned without paired examples between them? We fit separate maps to a shared pivot using disjoint auxiliary pairs, or reuse a pretrained alignment such as CLIP. The experiments compare pivot choices, orthogonal and ridge maps, and three rules for selecting maps from observed edges.

## Code by report section

Most experiment scripts live in [missing_visual_multipath](missing_visual_multipath/). The files below are entry points for separate experiments.

| Section | Experiment | Scripts |
| --- | --- | --- |
| 3 | Feature preparation and alignment | [visual_anchor](visual_anchor/), [multilingual_rosetta](multilingual_rosetta/), [flickr8k_mt_joint](flickr8k_mt_joint/), [xm3600_shared](xm3600_shared/) |
| 4 | Language retrieval via images and shuffled controls | `modal_validation.py`, `flickr_sw_textcontrol.py`, `shuffle_image_ablation.py` |
| 5 | Visual retrieval via text and low-resource Swahili transfer | `reverse_visual_bridge.py`, `reverse_visual_extended.py`, `run_xm3600_sw_image.py` |
| 6 | Comparing and combining pivots | `run_pivot_fusion.py` |
| 7 | Ridge and orthogonal maps, Rosetta features | `geometry_correction.py`, `edge_geometry_retrieval.py`, `rosetta_official_bridge.py`, `confirm_rosetta85.py` |
| 7 | OEAA, MC-OEAA and BAGS | `run_oeaa_cifar.py`, `run_mc_oeaa.py`, `run_bags.py` |
| 8 | Speech retrieval, image synthesis and captioning | `audio_target_retrieval.py`, `audio_stronger.py`, `bridge_image_generation.py`, `bridge_downstream.py` |

## Getting started

For a small numerical check of the BAGS rule, run these commands from the repository root with Python 3 and NumPy installed.

```bash
python3 missing_visual_multipath/run_bags.py --self-test
```

For Flickr8K with Swahili and matched text pivots, start from a CUDA-enabled PyTorch environment with network access and writable cache space. The launcher prepares a virtual environment and downloads dependencies and features.

```bash
bash missing_visual_multipath/run_flickr_sw_fresh.sh
```

Check individual scripts for dataset paths, feature caches, and model requirements. Some experiments require additional packages, external Rosetta embeddings, or caches produced by earlier runs. Directory-level notes include exploratory settings and sweeps. Use the report for the settings associated with each table.

## Provenance

This repository collects the alignment experiments from [the original development snapshot](https://github.com/ZijianZhang22/Multimodal_test_switch/tree/9828e217fa35f1b91aa8e7166aa3aeb94a02d6a0). The import preserves the original directory structure. Data, feature caches and model weights are excluded.

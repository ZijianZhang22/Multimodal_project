# Recovering Missing Edges in Multilingual and Multimodal Alignment Graphs

**A Comparison of Visual, Text and Speech Pivots**  
Zijian Zhang · Johns Hopkins University · Fall 2026  
Multimodal Understanding and Generation

[Experiment index](missing_visual_multipath/README.md) · [Setup and checks](docs/setup.md) · [Ablation notes](docs/ablations/README.md)

How can we compare Chinese and German captions when we have no translations and the speakers described different photographs? We fit a separate map from each language to the same image encoder, then compare captions in that shared space. We also reverse the direction of transfer and connect Swahili to images through English using CLIP.

## Follow the report

| Section | Focus | Start here |
| --- | --- | --- |
| 3 | Frozen encoders and disjoint training pairs | [Visual features](visual_anchor/README.md) · [Language features](multilingual_rosetta/README.md) |
| 4 | Images as a bridge between languages | [Flickr8K](missing_visual_multipath/flickr_sw_textcontrol.py) · [XM3600 and FLORES](missing_visual_multipath/modal_validation.py) |
| 5 | Text as a bridge to images | [French](missing_visual_multipath/run.py) · [Swahili and CLIP](missing_visual_multipath/run_xm3600_sw_image.py) |
| 6 | Image vs. English text pivots | [Matched budgets and fusion](missing_visual_multipath/run_pivot_fusion.py) |
| 7 | Ridge, orthogonal maps and automatic selection | [Retrieval](missing_visual_multipath/edge_geometry_retrieval.py) · [OEAA](missing_visual_multipath/run_oeaa_cifar.py) · [MC-OEAA](missing_visual_multipath/run_mc_oeaa.py) · [BAGS](missing_visual_multipath/run_bags.py) |
| 8 | Speech and generation | [Speech pivot](missing_visual_multipath/modal_validation.py) · [Synthesis](missing_visual_multipath/bridge_image_generation.py) · [Captioning](missing_visual_multipath/bridge_downstream.py) |

The retrieval experiments show that the advantage of a text pivot varies with how captions were written. Ridge often helps retrieval, but using it on a visual edge can hurt classification. The selection experiments test whether local retrieval scores predict those downstream effects.

## Quick check

From the repository root with Python 3 and NumPy installed, run the synthetic checks for pivot fusion and map selection.

```bash
bash scripts/check_alignment.sh
```

For GPU runs and feature preparation, see [Setup](docs/setup.md). The [Flickr8K](flickr8k_mt_joint/README.md) and [XM3600](xm3600_shared/README.md) directories contain additional shared-image controls.

## Source

This repository collects the alignment experiments from [the original development snapshot](https://github.com/ZijianZhang22/Multimodal_test_switch/tree/9828e217fa35f1b91aa8e7166aa3aeb94a02d6a0). Datasets, model weights and feature caches are external. The report defines the settings used for its tables. The ablation notes also cover exploratory runs.

# Setup and checks

[Project overview](../README.md) · [Experiment index](../missing_visual_multipath/README.md)

Run the examples from the repository root. Use an isolated Python environment. The numerical checks and full experiments have different requirements.

## Numerical checks

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install 'numpy>=1.26,<3'
bash scripts/check_alignment.sh
```

The [check script](../scripts/check_alignment.sh) calls the built-in synthetic tests for pivot fusion, OEAA and BAGS. It stops on the first failure. These checks do not evaluate the reported benchmark scores.

## Flickr8K with Swahili and English text controls

Use a separate GPU environment with CUDA-enabled PyTorch 2.6 or later in the 2.x series, network access and writable storage. The [launcher](../missing_visual_multipath/run_flickr_sw_fresh.sh) creates a virtual environment under `visual_anchor/`, installs the [feature dependencies](../visual_anchor/requirements_real.txt) and pandas, and prepares the image and language features before evaluation.

```bash
bash missing_visual_multipath/run_flickr_sw_fresh.sh
```

## Reusing features

| Location | Contents |
| --- | --- |
| `visual_anchor/real_work_clip_native/` | Flickr8K visual and text features |
| `multilingual_rosetta/work/` | Additional language features |
| `/workspace/rosetta_modal_validation_cache` | Multimodal validation cache used by pivot fusion |
| `/workspace/reverse_visual_cache` | Flickr8K cache used by pivot fusion |
| `/workspace/flickr_sw_textcontrol_cache` | Swahili control cache used by pivot fusion |

Several experiments assume a writable `/workspace` directory. Inspect each entry point before launching a full run. For example, use the following command to see the pivot fusion cache and output options.

```bash
python3 missing_visual_multipath/run_pivot_fusion.py --help
```

Speech, generation and Rosetta feature experiments have separate data and package requirements. See the [experiment index](../missing_visual_multipath/README.md) for their entry points.

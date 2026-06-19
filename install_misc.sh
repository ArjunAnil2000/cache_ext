#!/bin/bash
set -eu -o pipefail

# Tools required for running benchmarks

echo "Installing additional tools..."
sudo apt-get update
# Tools:
#   fio: Required for CPU overhead experiments
#   cgroup-tools: Required for all experiments for cgroup management
#   python3-ruamel.yaml: Required for Python benchmarking scripts
#   python3-numpy: Required for Python plotting scripts
#   python3-matplotlib: Required for Python plotting scripts
#   python3-pandas: Required for Python plotting scripts
#   python3-psutil: Required for Python fio benchmarking script
#   jupyter-core: Required for running Jupyter notebook for figures
#   jupyter-notebook: Required for running Jupyter notebook for figures
#   screen: Required for running long-running scripts in the background
#   clang-14: policies/Makefile pins this exact version (CLANG ?= clang-14);
#     never installed by any other script even though it's a hard
#     dependency for compiling BPF policies (also listed in mem-evolve's
#     CLAUDE.md system deps). Distro-default `clang` is a different,
#     newer version on most Ubuntu releases (e.g. 18 on 24.04 noble) and
#     is NOT a substitute.
sudo apt-get install -y fio cgroup-tools python3-ruamel.yaml python3-numpy \
			python3-matplotlib python3-pandas python3-psutil \
			jupyter-core jupyter-notebook screen clang-14

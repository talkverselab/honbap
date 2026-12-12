#!/bin/bash
# 적용 강도 시험 24장. GPU 관리 방의 시작 신호 뒤에만 실행.
docker rm -f honbap-klein >/dev/null 2>&1
docker run --rm --name honbap-klein --gpus all --ipc=host -e HF_HUB_OFFLINE=1 -e PYTHONPATH=/hk/pylib:/art/pylib -v ~/hanja_klein/pylib:/hk/pylib:ro -v ~/art/pylib:/art/pylib:ro -v ~/honbap-klein:/w -v ~/models:/models:ro nvcr.io/nvidia/pytorch:26.10-py3 python /w/eval_scale.py > ~/honbap-klein/eval_scale.log 2>&1

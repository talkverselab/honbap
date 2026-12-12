#!/bin/bash
# 혼밥 화풍 LoRA(flux2-klein-base-4b), 2026-12-11 — gym-free Klein 과 같은 방식. GPU 관리 세션의 「혼밥혼술 시작」 뒤에만 실행.
# 학습 2000스텝(250마다 체크포인트) → 시험 그림(base·1000·2000 × 12) 까지 한 번에.
L=~/honbap-klein/queue.log; log(){ echo "$(date "+%m-%d %H:%M") $*" >> $L; }
log "food start"
docker rm -f honbap-klein >/dev/null 2>&1
docker run --rm --name honbap-klein --gpus all --ipc=host -e HF_HUB_OFFLINE=1 -e PYTHONPATH=/hk/pylib:/art/pylib -v ~/hanja_klein/pylib:/hk/pylib:ro -v ~/art/pylib:/art/pylib:ro -v ~/honbap-klein:/w -v ~/models:/models:ro nvcr.io/nvidia/pytorch:26.10-py3 bash -c "
cd /w && python train_dreambooth_lora_flux2_klein.py \
  --pretrained_model_name_or_path /models/flux2-klein-base-4b \
  --dataset_name /w/set_food --caption_column text --instance_prompt \"HONBAP8 style\" \
  --output_dir /w/out_food --resolution 1024 --train_batch_size 1 --gradient_accumulation_steps 1 \
  --rank 32 --lora_alpha 32 --learning_rate 1e-4 --lr_scheduler constant --lr_warmup_steps 100 \
  --max_train_steps 1500 --checkpointing_steps 250 --guidance_scale 1 \
  --gradient_checkpointing --cache_latents --mixed_precision bf16 --skip_final_inference --seed 0 \
  && python eval_food.py base 750 1500" > ~/honbap-klein/train_food.log 2>&1
log "food exit $?"

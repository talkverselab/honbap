# 혼밥 화풍 LoRA 시험(2026-12-11): 학습 세트에 없는 장면 12개, base(LoRA 없음) vs 체크포인트. 28스텝, guidance 4.
import sys, os, json, time, torch
from diffusers import Flux2KleinPipeline
W = "/w"; J = json.load(open(f"{W}/eval_food_prompts.json"))
pipe = Flux2KleinPipeline.from_pretrained("/models/flux2-klein-base-4b", torch_dtype=torch.bfloat16).to("cuda")
cur = None
for ck in sys.argv[1:]:
    if ck != cur:
        if cur not in (None, "base"): pipe.unload_lora_weights()
        if ck != "base": pipe.load_lora_weights(f"{W}/out_food/checkpoint-{ck}" if ck != "final" else f"{W}/out_food")
        cur = ck
    out = f"{W}/eval_food/{ck}"; os.makedirs(out, exist_ok=True)
    for j in J:
        f = f"{out}/{j['id']}.jpg"
        if os.path.exists(f): continue
        p = ("HONBAP8 style, " if ck != "base" else "") + j["prompt"]
        t = time.time()
        pipe(prompt=p, height=1024, width=1024, num_inference_steps=28, guidance_scale=4.0,
             generator=torch.Generator("cuda").manual_seed(7)).images[0].save(f, quality=92)
        print(ck, j["id"], round(time.time() - t, 1), "s", flush=True)
print("EVAL_DONE", flush=True)

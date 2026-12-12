# 혼밥 화풍 LoRA 적용 강도 시험(2026-12-12): 2000스텝 LoRA 를 1.3·1.6 배로 걸어 같은 12장면을 다시 그림. 결과 /w/eval/2000_x13, 2000_x16.
import os, json, time, torch
from diffusers import Flux2KleinPipeline
W = "/w"; J = json.load(open(f"{W}/eval_prompts.json"))
pipe = Flux2KleinPipeline.from_pretrained("/models/flux2-klein-base-4b", torch_dtype=torch.bfloat16).to("cuda")
pipe.load_lora_weights(f"{W}/out_r32/checkpoint-2000", adapter_name="h")
for sc in (1.3, 1.6):
    pipe.set_adapters(["h"], [sc])
    out = f"{W}/eval/2000_x{int(sc * 10)}"; os.makedirs(out, exist_ok=True)
    for j in J:
        f = f"{out}/{j['id']}.jpg"
        if os.path.exists(f): continue
        t = time.time()
        pipe(prompt="HONBAP8 style, " + j["prompt"], height=1024, width=1024, num_inference_steps=28, guidance_scale=4.0,
             generator=torch.Generator("cuda").manual_seed(7)).images[0].save(f, quality=92)
        print(sc, j["id"], round(time.time() - t, 1), "s", flush=True)
print("EVAL_DONE", flush=True)

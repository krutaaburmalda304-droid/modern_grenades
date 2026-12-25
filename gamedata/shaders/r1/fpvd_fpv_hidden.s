-- Render-only FPV chassis mask. No colour/depth writes, no bone changes.
function normal(shader, t_base, t_second, t_detail)
    shader:begin("model_env_lq", "model_env_lq")
        :fog(false)
        :zb(true, false)
        :blend(true, blend.zero, blend.one)
        :sorting(2, true)
    shader:sampler("s_base"):texture(t_base)
end

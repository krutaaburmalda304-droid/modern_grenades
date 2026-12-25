-- Render-only FPV chassis mask. No colour/depth writes, no bone changes.
function normal(shader, t_base, t_second, t_detail)
    shader:begin("deffer_model_flat", "deffer_base_flat")
        :fog(false)
        :zb(true, false)
        :blend(true, blend.zero, blend.one)
        :sorting(2, true)
    shader:dx10texture("s_base", t_base)
    shader:dx10sampler("smp_base")
    shader:dx10color_write_enable(false, false, false, false)
end

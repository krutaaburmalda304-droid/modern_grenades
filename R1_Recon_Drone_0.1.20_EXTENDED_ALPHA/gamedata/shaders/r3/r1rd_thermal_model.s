function normal(shader,t_base,t_second,t_detail)
    shader:begin("r1rd_thermal_model","r1rd_thermal_model")
        :sorting(2,true):blend(false,blend.one,blend.zero)
        :zb(true,false):fog(false)
    shader:dx10texture("s_base",t_base)
    shader:dx10sampler("smp_base")
end

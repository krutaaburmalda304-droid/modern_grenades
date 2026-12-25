function normal(shader,t_base,t_second,t_detail)
    shader:begin("model_def_lq","r1rd_silhouette")
        :sorting(2,true):blend(true,blend.srcalpha,blend.invsrcalpha)
        :zb(false,false):fog(false)
    shader:dx10texture("s_base",t_base)
    shader:dx10sampler("smp_base")
end

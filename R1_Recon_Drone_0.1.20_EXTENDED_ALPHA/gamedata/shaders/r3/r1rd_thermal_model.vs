#include "common.h"
#include "skin.h"
struct v2p {float2 tc0:TEXCOORD0;float3 c0:COLOR0;float4 hpos:SV_Position;};
v2p project_model(v_model v) {
    v2p o;float3 view=mul(m_WV,v.P);
    // Two centimeters of view-space bias avoid fighting the identical parent mesh.
    view.z=max(.01,view.z-.02);o.hpos=mul(m_P,float4(view,1));o.tc0=v.tc.xy;
    // Cheap, approximate surface variation from already skinned geometry.
    // No skin/clothing identification: the upper-body bias is artistic, not anatomy.
    float3 normal=normalize(mul((float3x3)m_WV,v.N.xyz));
    float facing=abs(normal.z);
    float upper=smoothstep(.65,1.65,v.P.y);
    float warmth=.58+.20*facing+.12*upper;
    o.c0=warmth.xxx;return o;
}
#ifdef SKIN_NONE
v2p main(v_model v){return project_model(v);}
#endif
#ifdef SKIN_0
v2p main(v_model_skinned_0 v){return project_model(skinning_0(v));}
#endif
#ifdef SKIN_1
v2p main(v_model_skinned_1 v){return project_model(skinning_1(v));}
#endif
#ifdef SKIN_2
v2p main(v_model_skinned_2 v){return project_model(skinning_2(v));}
#endif
#ifdef SKIN_3
v2p main(v_model_skinned_3 v){return project_model(skinning_3(v));}
#endif
#ifdef SKIN_4
v2p main(v_model_skinned_4 v){return project_model(skinning_4(v));}
#endif

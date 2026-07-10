#include "traffic_light.h"

bool rule_1(bool r,bool l,bool u, bool d)
{
return r&&l;
    
}
bool rule_2(bool r,bool l,bool u, bool d)
{
 return (r^l)&& !(u&&d);
    
}
bool rule_3(bool r,bool l,bool u, bool d)
{
 return !(r&&l)&&(u&&d);
    
}
bool rule_4(bool r,bool l,bool u, bool d)
{
 return !(r||l)&&(u^d);
    
}
bool rule_5(bool r,bool l,bool u, bool d)
{
 return !(r||l)&&!(u||d);
    
}








void traffic_light(bool r,bool l,bool u, bool d,bool *ew,bool *ns)
{
#pragma HLS INTERFACE mode=ap_ctrl_none port=return
#pragma HLS INTERFACE mode=ap_none port=ns
#pragma HLS INTERFACE mode=ap_none port=ew
#pragma HLS INTERFACE mode=ap_none port=d
#pragma HLS INTERFACE mode=ap_none port=u
#pragma HLS INTERFACE mode=ap_none port=l
#pragma HLS INTERFACE mode=ap_none port=r
    
    bool ew_rule_1 =  rule_1(r, l, u, d);
	bool ew_rule_2 =  rule_2(r, l, u, d);
	bool ns_rule_3 =  rule_3(r, l, u, d);
	bool ns_rule_4 =  rule_4(r, l, u, d);
	bool ew_rule_5 =  rule_5(r, l, u, d);

	*ew =   ew_rule_1 || ew_rule_2 ||  ew_rule_5;

	*ns = ns_rule_3 || ns_rule_4;
}   
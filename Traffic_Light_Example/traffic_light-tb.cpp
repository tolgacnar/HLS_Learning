#include "traffic_light-tb.h"
#include <iostream>

void traffic_light_sotfware(
		bool  r_sensor,
		bool  l_sensor,
		bool  u_sensor,
		bool  d_sensor,
		bool *ns_light,
		bool *ew_light	)
{

	//rule 1
	 if (r_sensor == 1 && l_sensor==1) //both lanes R and L are occupied
	 {
		 *ew_light = 1;
		 *ns_light = 0;
	 }
	 //rule 2
	 if (((r_sensor == 1 || l_sensor==0) || (r_sensor == 0 || l_sensor== 1))  //one of lanes R and L is occupied
			 && (u_sensor == 0 && d_sensor == 0)  //both lanes U and D are not occupied
	    )
	 {
		 *ew_light = 1;
		 *ns_light = 0;
	 }
	 // rule 3
	 if ((u_sensor == 1 && d_sensor == 1) //both lanes U and D are occupied
			 && !(r_sensor == 1 && l_sensor==1) //cars are not detected on both lanes L and R
	    )
	 {
		 *ew_light = 0;
		 *ns_light = 1;
	 }
	 //rule 4
	 if (((u_sensor == 1 || d_sensor == 0) || (u_sensor == 0 || d_sensor == 1)) //one of the lanes U and D is occupied
			&& (r_sensor == 0 && l_sensor== 0) //  both lanes L and R are vacant
		 )
	 {
		 *ew_light = 0;
		 *ns_light = 1;
	 }
	 //rule 5
	 if ((r_sensor == 0 || l_sensor==0) && (u_sensor == 0 && d_sensor == 0)) //all lanes are vacant
	 {
		 *ew_light = 1;
		 *ns_light = 0;
	 }

}

int main() {
int status = 0;

bool r,l,u,d,ew;
bool ns;
bool ew_golden;
bool ns_golden;
int k=0,j=0;
for (int rr = 0; (rr < 2) && (status == 0); rr++) {
    for (int ll = 0; (ll < 2) && (status == 0); ll++) {
        for (int uu = 0; (uu < 2) && (status == 0); uu++) {
            for (int dd = 0; (dd < 2) && (status == 0); dd++) {
                l = ll;
                r = rr;
                u = uu;
                d = dd;
                traffic_light(r, l, u, d, &ew, &ns);
                traffic_light_sotfware(r, l, u, d, &ns_golden, &ew_golden);
                if ((ns != ns_golden) || (ew != ew_golden)) {
                    status = -1;
                    std::cout << "Error at "
                                << " l_sensor = " << l << " r_sensor = " << r
                                << " u_sensor = " << u
                                << " d_sensor = " << d
                                << " ns_light_hw = " << ns << " ns_light_sw = " << ns_golden
                                << " ew_light_hw = " << ew << " ew_light_sw = " << ew_golden
                                << std::endl;
                }
                }
        }
    }
}

 /* for(int i=0; i<8;i++){
        if(d[i]!=d_golden[i]){
            std::cout << "Error at " << i << ": d[" << i << "] = " << d[i] << " != d_golden[" << i << "] = " << d_golden[i] << std::endl;
            status =1;
            break;
        }
        std::cout << "Data at " << i << ": d[" << i << "] = " << d[i] << " = d_golden[" << i << "] = " << d_golden[i] << std::endl;
        
    }*/

 





 
if (status == 0) {
std::cout << "Test Passed" << std::endl;
} else {
std::cout << "Test Failed" << std::endl;
}
return status;
}
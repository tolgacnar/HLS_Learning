#include "conditional_statement_exercise-01.h"


void conditional_statement(ap_int<8> a,bool led1, bool led2)
{
    if(a.test(0))
    {
        led1=0;
        led2=1;
    }else {
        led1=1;
        led2=0;
    }
}

bool func(ap_int<9> a)
{
    for(int i=0;i<6;i++)
    {
        if(a.range(i+3,i)==(0b1011))
        {
            return   true;
        }
    }
    return false;
}
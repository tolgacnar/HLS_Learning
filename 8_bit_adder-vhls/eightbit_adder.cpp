void full_adder(bool a,bool b,bool cin,bool *cout,bool *d)
{
    
    *cout=((a^b)&&cin)||(a&&b);
    *d=(a^b)^cin;
    
}


void eightbit_adder(bool a0,bool a1,bool a2,bool a3,bool a4, bool a5, bool a6, bool a7,bool b0, bool b1, bool b2, bool b3, bool b4, bool b5, bool b6, bool b7,
bool *d0,bool *d1,bool *d2,bool *d3,bool *d4, bool *d5, bool *d6, bool *d7, bool *cout)
{
    bool c0,c1,c2,c3,c4,c5,c6,c7;
    full_adder(a0,b0,0,d0,&c0);
    full_adder(a1,b1,c0,d1,&c1);
    full_adder(a2,b2,c1,d2,&c2);
    full_adder(a3,b3,c2,d3,&c3);
    full_adder(a4,b4,c3,d4,&c4);
    full_adder(a5,b5,c4,d5,&c5);
    full_adder(a6,b6,c5,d6,&c6);
    full_adder(a7,b7,c6,d7,&c7);

    *cout=c7;
}
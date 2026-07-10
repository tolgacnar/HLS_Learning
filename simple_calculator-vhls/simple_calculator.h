#ifndef __SIMPLE_CALCULATOR_H__
#define __SIMPLE_CALCULATOR_H__
#include <ap_int.h>

typedef ap_int<5> int5;
typedef ap_uint<4> uint4;

typedef ap_int<10> int10;
typedef ap_uint<10> uint10;

typedef ap_uint<8> uint8;
typedef ap_uint<16> uint16;

const unsigned int seven_segment_negative = 0b10111111;
const unsigned int seven_segment_off      = 0b11111111;
const unsigned int seven_segment_code [16] = {
    0b11000000,    // 0 or O----- > index 0
    0b11111001,    // 1---------- > index 1
    0b10100100,    // 2---------- > index 2
    0b10110000,    // 3---------- > index 3
    0b10011001,    // 4---------- > index 4
    0b10010010,    // 5---------- > index 5
    0b10000010,    // 6---------- > index 6
    0b11111000,    // 7---------- > index 7
    0b10000000,    // 8---------- > index 8
    0b10010000,    // 9---------- > index 9

    0b10001000,    // A---------- > index 10
    0b10000011,    // b---------- > index 11
    0b11000110,    // C---------- > index 12
    0b10100001,    // d---------- > index 13
    0b10000110,    // E---------- > index 14
    0b10001110     // F---------- > index 15
};

#endif //__SIMPLE_CALCULATOR_H__
#include "simple_calculator.h"

int10 operations(
		int5 a,
		int5 b,

		uint4 code) {


	int10 result;



	switch (code) {

	case 0:
		result = a + b;
		break;
	case 1:
		result = a - b;
		break;
	case 2:
		result = a & b;
		break;
	case 3:
		result = a | b;
		break;
	case 4:
		result = ~(a & b);
		break;
	case 5:
		result = a ^ b;
		break;
	case 6:
		result = ~a;
		break;
	case 7:
		result = -a;
		break;
	default:
		result = a+b;
		break;
	}

	return result;
}


uint8 seven_segment_digit_code (short int d) {

	uint8 segment_data;
	switch(d) {
	case 0:
		segment_data = seven_segment_code[0];
		break;
	case 1:
		segment_data = seven_segment_code[1];
		break;
	case 2:
		segment_data = seven_segment_code[2];
		break;
	case 3:
		segment_data = seven_segment_code[3];
		break;
	case 4:
		segment_data = seven_segment_code[4];
		break;
	case 5:
		segment_data = seven_segment_code[5];
		break;
	case 6:
		segment_data = seven_segment_code[6];
		break;
	case 7:
		segment_data = seven_segment_code[7];
		break;
	case 8:
		segment_data = seven_segment_code[8];
		break;
	case 9:
		segment_data = seven_segment_code[9];
		break;
	case 10:
		segment_data = seven_segment_code[10];
		break;
	case 11:
		segment_data = seven_segment_code[11];
		break;
	case 12:
		segment_data = seven_segment_code[12];
		break;
	case 13:
		segment_data = seven_segment_code[13];
		break;
	case 14:
		segment_data = seven_segment_code[14];
		break;
	case 15:
		segment_data = seven_segment_code[15];
		break;
	default:
		segment_data = seven_segment_off;
		break;
	}


	return segment_data;
}

void display_digits(

		short int d0,
		short int d1,
		short int d2,
		short int d3,

		uint4     select_digit,

		uint8    *segment_data,
		uint4    *segment_enable)
{




	*segment_data   = seven_segment_off;
	*segment_enable = 0b1111;

	uint8 segment_data_0;
	uint8 segment_data_1;
	uint8 segment_data_2;
	uint8 segment_data_3;

	segment_data_0 = seven_segment_digit_code(d0);
	segment_data_1 = seven_segment_digit_code(d1);
	segment_data_2 = seven_segment_digit_code(d2);



	if (select_digit == 0b0001) {
		*segment_data = segment_data_0;
		*segment_enable = 0b1110;
	} else if (select_digit == 0b0010) {
		*segment_data = segment_data_1;
		*segment_enable = 0b1101;
	} else if (select_digit == 0b0100) {
		*segment_data = segment_data_2;
		*segment_enable = 0b1011;
	} else if (select_digit == 0b1000) {
		if (d3 == 1) {
			*segment_data   = seven_segment_negative;
		} else {
			*segment_data   = seven_segment_off;
		}
		*segment_enable = 0b0111;
	} else {
		*segment_data   = seven_segment_off;
		*segment_enable = 0b1111;
	}
}


uint10 div10(uint10 r) {
#pragma HLS INLINE off

	return (r/10);
}

void extract_digits(
		bool  hex_dec,
		int10 result,
		short int &d0,
		short int &d1,
		short int &d2,
		short int &d3) {


	short int sign = 0;
	uint10 r = result;
	if (result < 0) {
		sign = 1;
		r = -result;
	} else {
		sign = 0;
		r = result;
	}

	d0 = 0;
	d1 = 0;
	d2 = 0;
	d3 = 0;

	if (hex_dec == 0) {
		//first decimal digit
		d0 = r-10*div10(r);

		r = r/10;
		//second decimal digit
		d1 = r-10*div10(r);

		r = r/10;
		//third decimal digit
		d2 = r-10*div10(r);
	} else {
		//first decimal digit
		d0 = r(3, 0);
		//second decimal digit
		d1 = r(7, 4);
		//third decimal digit
		d2 = r(9, 8);
	}

	d3 = sign;
}





void simple_calculator(int5 a,
    int5 b,
    bool hex_dec,
    uint4 code,
    uint4 select_digit,
   
    uint16 *leds,
    uint8 *segment_data,
    uint4 *segment_enable){
#pragma HLS INTERFACE mode=ap_ctrl_none port=return
#pragma HLS INTERFACE mode=ap_none port=segment_enable
#pragma HLS INTERFACE mode=ap_none port=segment_data

#pragma HLS INTERFACE mode=ap_none port=leds
#pragma HLS INTERFACE mode=ap_none port=select_digit
#pragma HLS INTERFACE mode=ap_none port=code
#pragma HLS INTERFACE mode=ap_none port=hex_dec

#pragma HLS INTERFACE mode=ap_none port=b

#pragma HLS INTERFACE mode=ap_none port=a

int10 result=0;

result=operations(a,b,code);

short int d0=0,d1=0,d2=0,d3=0;
extract_digits(hex_dec,result,d0,d1,d2,d3);
display_digits(d0,d1,d2,d3,select_digit,segment_data,segment_enable);

*leds = (code,hex_dec,(ap_uint<1>)0b0,b,a);
}
#include "delay.h"

extern volatile uint32_t timerdone;
extern volatile uint32_t g_100ms_count1;
extern volatile uint32_t g_ms_count;

void msdelay(uint32_t tms)
{
    g_ms_count = tms>>2;
    g_100ms_count1 = 0;
    timerdone = 1;
    while(timerdone != 0)
	{
		//busy wait loop
	}

}

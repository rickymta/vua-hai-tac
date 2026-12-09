<?php

interface ILuckyPointer
{
	public function getInfo();
	public function roll($num = 1, $freeTimes = 0, $goodsTimes = 0, $goldTimes = 0);
	public function getRollLog();
}

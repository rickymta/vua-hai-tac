<?php

class DepositPlanConf
{
	// Cũ: mọi suất quỹ đều tính ngày trả lãi từ mốc cố định 2017-10-25 10:00 (ngày HĐ gốc kết thúc),
	// nên mua xong là lĩnh hết ngay. Giữ lại để tham khảo; không còn dùng.
	const CLOSE_YMD = '20171025';

	const CLOSE_TIME = '100000';

	// VHT: khớp với layIn.xml của client (startTime / closeTime / maxNum).
	const BUY_START = '20221001100000';

	const BUY_END = '20991001100000';

	// Tổng số suất một nhân vật được mua (cộng mọi loại quỹ).
	const MAX_NUM = 10;
}

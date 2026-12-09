<?php

class ExchangeShop implements IExchangeShop
{
    private $uid;

    /* 
	 * 构造函数
	 */
    public function __construct()
    {
    	$this->uid = RPCContext::getInstance()->getUid();
    }
	
	public function exchangShopInfo($type = '')
	{
		if ($type == LotteryLogic::SHOP_TYPE)	// đổi điểm phúc lợi Cào trúng thưởng
		{
			return LotteryLogic::shopInfo($this->uid);
		}
		if ($type == TwelveMountainLogic::SHOP_TYPE)	// cửa hàng giá trị khiêu chiến (Khiêu chiến cuối cùng)
		{
			return TwelveMountainLogic::shopInfo($this->uid);
		}
		return ExchangeShopLogic::exchangShopInfo();
	}

	public function exItem($type, $exItemId, $num)
	{
		if ($type == LotteryLogic::SHOP_TYPE)
		{
			return LotteryLogic::shopExchange($this->uid, $exItemId, $num);
		}
		if ($type == TwelveMountainLogic::SHOP_TYPE)
		{
			return TwelveMountainLogic::shopExchange($this->uid, $exItemId, $num);
		}
		return ExchangeShopLogic::exItem($this->uid, $type, $exItemId, $num);
	}
	
	public function getIsReward()
	{
		return 'err';
	}
}

package depositplanmodule.mvc.view.utils
{
   import util.ChineseString;
   import util.Globalization;
   
   public class GL
   {
      
      public static const TIME:String = "{2}/{1}/{0} {3}:{4}";
      
      public static const HAD_FUND:String = "Đã mua {0} suất";
      
      public static const DETAIL:String = Globalization.getString("DepositPlan.3");
      
      public static const YOU_BUY_FUND:String = Globalization.getString("DepositPlan.4");
      
      public static const PHASE_RETURN:String = Globalization.getString("DepositPlan.5");
      
      public static const CONFIRM_RECEIVE:String = "Tổng cộng {0} vàng, xác nhận lĩnh?";
      
      public static const FUND_TYPE:String = Globalization.getString("DepositPlan.7");
      
      public static const FUND_BUY_NUM:String = Globalization.getString("DepositPlan.8");
      
      public static const FUND_RETURN_TOTAL:String = "Tổng lĩnh";
      
      public static const FUND_RETURNED:String = Globalization.getString("DepositPlan.10");
      
      public static const FUND_NEXT_RETURN:String = "Kỳ tới";
      
      public static const FUND_NOW_RETURN:String = "Lĩnh được";
      
      public static const FUND_ACTION:String = Globalization.getString("DepositPlan.13");
      
      public static const DAY_AFTER:String = Globalization.getString("DepositPlan.14");
      
      public static const TODAY:String = Globalization.getString("DepositPlan.29");
      
      public static const CAN_RECEIVE:String = Globalization.getString("copyPrize.17");
      
      public static const CAN_BUY:String = " trở lên";
      
      public static const NO_START:String = Globalization.getString("DepositPlan.15");
      
      public static const PRICE:String = Globalization.getString("DepositPlan.16");
      
      public static const FINALLY_RETURN:String = Globalization.getString("DepositPlan.17");
      
      public static const INCOME:String = Globalization.getString("DepositPlan.18");
      
      public static const VIP_LEVEL:String = Globalization.getString("union.82");
      
      public static const RETURN_CYCLE:String = Globalization.getString("DepositPlan.19");
      
      public static const BUY_FUND:String = Globalization.getString("DepositPlan.21");
      
      public static const NOW_GOLD:String = Globalization.getString("DiscountPromotions.10");
      
      public static const UNIT:String = Globalization.getString("DepositPlan.20");
      
      public static const CAN_BUY_NUM:String = Globalization.getString("DepositPlan.22");
      
      public static const INPUT_BUY_NUM:String = Globalization.getString("DiscountPromotions.12");
      
      public static const CONFIRM_BUY:String = "Bạn xác nhận mất {0} vàng để mua {1} suất {2}?";
      
      public static const NUM_NOT_ENOUGH:String = Globalization.getString("DepositPlan.24");
      
      public static const TIP_BUY_VIP:String = Globalization.getString("DepositPlan.25");
      
      public static const INFO:String = "1. Mỗi nhân vật mua tối đa 10 suất (cộng mọi loại quỹ).\n2. Tính từ lúc mua: lĩnh ngay đợt đầu, sau đó mỗi 5 ngày một đợt.\n3. VIP càng cao mua được quỹ càng lời.";
      
      public static const BUY_INFO_TITLE:String = Globalization.getString("DepositPlan.27");
      
      public static const FUND_INFO:String = "<p align='center'>Mỗi suất <font color='#FFFFFF'>{0}</font> vàng, sau {1} ngày nhận tổng <font color='#00FF00'>{2}</font> vàng!</p>";
      
      public static const BTN_VIEW:String = Globalization.getString("DepositPlan.30");
      
      public static const EVENT_TIME_TITLE:String = Globalization.getString("LuckyLottery.18");
      
      public static const BUY:String = Globalization.getString("union.45");
      
      public static const RECHARGE:String = Globalization.getString("recharge.2");
      
      public static const RECEIVE:String = Globalization.getString("mail.11");
      
      public static const CONFIRM:String = Globalization.getString("Globalization.37");
      
      public static const CANCEL:String = Globalization.getString("Globalization.38");
      
      public static const GOLD:String = Globalization.getString("Gl.43");
      
      public static const GOLD_NOT_ENOUGH:String = Globalization.getString("bag.53");
      
      public static const SPEN_GOLD:String = Globalization.getString("fresh.13");
      
      public static const NOT:String = Globalization.getString("user.8");
      
      public static const EVENT_END:String = Globalization.getString("Holiday.4");
      

      // VHT: số gọn: 100000 -> "100k", 2700000 -> "2,7tr", 2100000000 -> "2,1tỷ".
      // Dùng ChineseString.numShort của Main.swf nếu có (hàm định dạng dùng chung), không thì quy tắc cùng kiểu ở đây.
      public static function num(param1:Number) : String
      {
         var _loc2_:Object = ChineseString;
         if(_loc2_.hasOwnProperty("numShort"))
         {
            return String(_loc2_["numShort"](param1));
         }
         return numLocal(param1);
      }

      public static function numLocal(param1:Number) : String
      {
         var _loc2_:Number = Math.abs(param1);
         var _loc3_:String = "";
         if(param1 < 0)
         {
            _loc3_ = "-";
         }
         if(_loc2_ >= 1000000000)
         {
            return _loc3_ + numUnit(_loc2_ / 1000000000) + "tỷ";
         }
         if(_loc2_ >= 1000000)
         {
            return _loc3_ + numUnit(_loc2_ / 1000000) + "tr";
         }
         if(_loc2_ >= 1000)
         {
            return _loc3_ + numUnit(_loc2_ / 1000) + "k";
         }
         return _loc3_ + String(Math.floor(_loc2_));
      }

      // Dưới 10: tối đa 1 chữ số thập phân (cắt bớt), dấu phẩy: 1.25 -> "1,2". Từ 10 trở lên: phần nguyên.
      private static function numUnit(param1:Number) : String
      {
         var _loc2_:Number = NaN;
         if(param1 >= 10)
         {
            return String(Math.floor(param1 + 0.0000001));
         }
         _loc2_ = Math.floor(param1 * 10 + 0.0000001) / 10;
         return String(_loc2_).replace(".",",");
      }
      
      // VHT: câu "Chu kì trả lãi" của màn Chi tiết, dựng từ return="ngày|vàng,...":
      // "Lĩnh ngay 40k, sau đó cứ 5 ngày lĩnh 20k (4 lần). Tổng 120k vàng."
      public static function returnInfo(param1:Vector.<Vector.<Number>>, param2:Number) : String
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:String = "";
         var _loc5_:Boolean = true;
         var _loc6_:Number = 0;
         var _loc7_:int = 0;
         if(_loc3_ > 1)
         {
            _loc6_ = param1[1][0] - param1[0][0];
         }
         _loc7_ = 2;
         while(_loc7_ < _loc3_)
         {
            if(param1[_loc7_][1] != param1[1][1])
            {
               _loc5_ = false;
            }
            if(param1[_loc7_][0] - param1[_loc7_ - 1][0] != _loc6_)
            {
               _loc5_ = false;
            }
            _loc7_++;
         }
         if(_loc3_ < 2)
         {
            _loc5_ = false;
         }
         if(param1[0][0] != 0)
         {
            _loc5_ = false;
         }
         if(_loc5_)
         {
            _loc4_ = "Lĩnh ngay " + num(param1[0][1]) + ", sau đó cứ " + _loc6_ + " ngày lĩnh " + num(param1[1][1]) + " (" + (_loc3_ - 1) + " lần).";
         }
         else
         {
            _loc7_ = 0;
            while(_loc7_ < _loc3_)
            {
               if(_loc7_ > 0)
               {
                  _loc4_ += ", ";
               }
               _loc4_ += "ngày " + param1[_loc7_][0] + ": " + num(param1[_loc7_][1]);
               _loc7_++;
            }
            _loc4_ = "Lĩnh " + _loc4_ + ".";
         }
         return _loc4_ + " Tổng " + num(param2) + " vàng.";
      }
      
      public function GL()
      {
         super();
      }
   }
}


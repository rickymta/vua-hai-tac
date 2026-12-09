package spirit.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SpiritDataProxy extends Proxy
   {
      
      public static const NAME:String = "SpiritDataProxy";
      
      public function SpiritDataProxy()
      {
         super(NAME);
      }
      
      public function getForestSpiritDic() : Dictionary
      {
         var _loc1_:Dictionary = new Dictionary();
         var _loc2_:Array = this.getForestSpiritList();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_[SpiritData(_loc2_[_loc4_]).uid] = _loc2_[_loc4_];
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function getForestSpiritList() : Array
      {
         return MainData.getInstance().spiritGroupData.getForestSpiritList();
      }
      
      public function getHuntSpiritList() : Array
      {
         return MainData.getInstance().spiritGroupData.getHuntSpiritList();
      }
      
      public function getSpiritDataByTid(param1:String) : SpiritData
      {
         return MainData.getInstance().spiritGroupData.getSpiritDataByTid(param1);
      }
      
      public function getSpiritDataByUid(param1:String) : SpiritData
      {
         return MainData.getInstance().spiritGroupData.getSpiritDataByUid(param1);
      }
      
      public function getSpiritForestCurSlots() : int
      {
         return MainData.getInstance().spiritGroupData.forest_slots;
      }
      
      public function getSpiritForestMaxSlots() : int
      {
         return SpiritManager.instance.getSpiritForestMaxSlots();
      }
      
      public function getOpenSlotNeedGold(param1:int) : int
      {
         return SpiritManager.instance.getOpenSlotNeedGold(param1);
      }
      
      public function getSpiritNormalFeedTimes() : int
      {
         return MainData.getInstance().spiritGroupData.normal_feed_times;
      }
      
      public function getSpiritGoldFeedTimes() : int
      {
         return MainData.getInstance().spiritGroupData.gold_feed_times;
      }
      
      public function getEquipSpiritUid() : String
      {
         return MainData.getInstance().spiritGroupData.equip_elveid.toString();
      }
      
      public function getForestCanReward() : Boolean
      {
         return MainData.getInstance().spiritGroupData.canReward;
      }
      
      public function getRewardItemList() : Array
      {
         var _loc4_:SpiritData = null;
         var _loc5_:Array = null;
         var _loc1_:Array = [];
         var _loc2_:Array = this.getForestSpiritList();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as SpiritData;
            if(_loc4_.canReward)
            {
               _loc5_ = _loc4_.rewardList;
               _loc1_ = _loc1_.concat(_loc5_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function isSpiritCaveFull() : Boolean
      {
         return MainData.getInstance().spiritGroupData.isSpiritCaveFull;
      }
      
      public function getHeritageItemCost() : String
      {
         return SpiritManager.instance.getHeritageItemCost();
      }
      
      public function getHeritageGoldCost() : int
      {
         return SpiritManager.instance.getHeritageGoldCost();
      }
      
      public function isHeritageSpiritValid(param1:SpiritData, param2:SpiritData, param3:Boolean) : Boolean
      {
         if(!param1)
         {
            if(param3)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.77"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
            }
            return false;
         }
         if(!param2)
         {
            if(param3)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.78"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
            }
            return false;
         }
         if(param1.level == 1 && param1.exp == 0)
         {
            if(param3)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.79"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
            }
            return false;
         }
         if(param1.uid == param2.uid)
         {
            if(param3)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.83"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
            }
            return false;
         }
         if(param1.quality > param2.quality)
         {
            if(param3)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.80"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
            }
            return false;
         }
         return true;
      }
   }
}


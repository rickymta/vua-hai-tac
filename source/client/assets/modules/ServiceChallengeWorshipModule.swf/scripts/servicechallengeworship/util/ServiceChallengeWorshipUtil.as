package servicechallengeworship.util
{
   import game.data.*;
   import game.data.group.HeroDetailData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.utils.GeneralUtil;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ServiceChallengeWorshipUtil
   {
      
      public static const inputLimit:int = 32;
      
      public function ServiceChallengeWorshipUtil()
      {
         super();
      }
      
      public static function ifEnough(param1:int) : String
      {
         var xml:XML = null;
         var type:int = param1;
         xml = XmlManager.worship.worship.(@id == type)[0];
         if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0 && costBelly(int(xml.@costBellyBase.toString())) > MainData.getInstance().userData.belly_num)
         {
            return Globalization.getString("servicechallengeworship.5");
         }
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0 && int(xml.@costGold.toString()) > MainData.getInstance().userData.gold_num)
         {
            return Globalization.getString("servicechallengeworship.6");
         }
         return null;
      }
      
      public static function subValues(param1:int, param2:int) : void
      {
         var xml:XML = null;
         var type:int = param1;
         var level:int = param2;
         xml = XmlManager.worship.worship.(@id == type)[0];
         if(xml.@addBellyBase.toString() != "" && int(xml.@addBellyBase.toString()) != 0)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + addBelly(int(xml.@addBellyBase.toString()),level);
         }
         if(xml.@addPrestige.toString() != "" && int(xml.@addPrestige.toString()) != 0)
         {
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(xml.@addPrestige.toString());
         }
         if(xml.@addExperience.toString() != "" && int(xml.@addExperience.toString()) != 0)
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + addExperience(int(xml.@addExperience.toString()),level);
         }
         if(xml.@addExecution.toString() != "" && int(xml.@addExecution.toString()) != 0)
         {
            MainData.getInstance().userData.execution_time = MainData.getInstance().userData.execution_time + int(xml.@addExecution.toString());
         }
         if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - costBelly(int(xml.@costBellyBase.toString()));
         }
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@costGold.toString());
         }
      }
      
      public static function costLabel(param1:XML, param2:int, param3:String) : String
      {
         var arr:Array = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         xml = XmlManager.worship.worship.(@id == type)[0];
         arr = [];
         if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.7"),costBelly(int(xml.@costBellyBase.toString()))));
         }
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.8"),int(xml.@costGold.toString())));
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      public static function addLabel(param1:XML, param2:int, param3:String, param4:int) : String
      {
         var arr:Array = null;
         var arr2:Array = null;
         var vvv:* = undefined;
         var goodsArr:Array = null;
         var it:IBasicInterface = null;
         var color:uint = 0;
         var itemColor:String = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         var level:int = param4;
         xml = XmlManager.worship.worship.(@id == type)[0];
         arr = [];
         if(xml.@addBellyBase.toString() != "" && int(xml.@addBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.9"),addBelly(int(xml.@addBellyBase.toString()),level)));
         }
         if(xml.@addPrestige.toString() != "" && int(xml.@addPrestige.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.10"),int(xml.@addPrestige.toString())));
         }
         if(xml.@addExperience.toString() != "" && int(xml.@addExperience.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.11"),addExperience(int(xml.@addExperience.toString()),level)));
         }
         if(xml.@addExecution.toString() != "" && int(xml.@addExecution.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.12"),int(xml.@addExecution.toString())));
         }
         if(xml.@addGoods.toString() != "")
         {
            arr2 = xml.@addGoods.toString().split(",");
            for each(vvv in arr2)
            {
               goodsArr = vvv.toString().split("|");
               it = goodsArr.length == 2 ? ItemManager.getInstance().getItemTemplate(goodsArr[0]) : null;
               color = 0;
               itemColor = null;
               if(it != null)
               {
                  color = uint(ItemQualityInfo.getQualityColor(it.quality));
                  itemColor = MessageReceive.parseColor(color);
               }
               arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.13"),it.name,itemColor,goodsArr[1]));
            }
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      public static function addLabelAtTop(param1:XML, param2:int, param3:String, param4:int) : String
      {
         var arr:Array = null;
         var arr2:Array = null;
         var vvv:* = undefined;
         var goodsArr:Array = null;
         var it:IBasicInterface = null;
         var color:uint = 0;
         var itemColor:String = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         var level:int = param4;
         xml = XmlManager.worship.worship.(@id == type)[0];
         arr = [];
         if(xml.@addBellyBase.toString() != "" && int(xml.@addBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.14"),addBelly(int(xml.@addBellyBase.toString()),level)));
         }
         if(xml.@addPrestige.toString() != "" && int(xml.@addPrestige.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.15"),int(xml.@addPrestige.toString())));
         }
         if(xml.@addExperience.toString() != "" && int(xml.@addExperience.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.16"),addExperience(int(xml.@addExperience.toString()),level)));
         }
         if(xml.@addExecution.toString() != "" && int(xml.@addExecution.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.17"),int(xml.@addExecution.toString())));
         }
         if(xml.@addGoods.toString() != "")
         {
            arr2 = xml.@addGoods.toString().split(",");
            for each(vvv in arr2)
            {
               goodsArr = vvv.toString().split("|");
               it = goodsArr.length == 2 ? ItemManager.getInstance().getItemTemplate(goodsArr[0]) : null;
               color = 0;
               itemColor = null;
               if(it != null)
               {
                  color = uint(ItemQualityInfo.getQualityColor(it.quality));
                  itemColor = MessageReceive.parseColor(color);
               }
               arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.18"),it.name,itemColor,goodsArr[1]));
            }
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      public static function costLabelAtTip(param1:XML, param2:int, param3:String) : String
      {
         var arr:Array = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         xml = XmlManager.worship.worship.(@id == type)[0];
         arr = [];
         if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.19"),costBelly(int(xml.@costBellyBase.toString()))));
         }
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.20"),int(xml.@costGold.toString())));
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      private static function addBelly(param1:int, param2:int = 0) : int
      {
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         if(param2 == 0)
         {
            param2 = int(_loc3_.level);
         }
         return param1 * param2;
      }
      
      private static function costBelly(param1:int) : int
      {
         return param1;
      }
      
      private static function addExperience(param1:int, param2:int = 0) : int
      {
         if(param2 == 0)
         {
            param2 = int(MainData.getInstance().groupData.roleModle.level);
         }
         return param1 * param2;
      }
      
      public static function maxWorshipCount() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         var _loc6_:* = XmlManager.worship.worship;
         for each(_loc4_ in _loc6_)
         {
            _loc1_ = int(_loc4_.@worshipChannel.toString());
            _loc2_ = _loc4_.@worshipCountPeriod.toString() != "" ? int(_loc4_.@worshipCountPeriod.toString()) : 0;
            _loc3_ = _loc4_.@worshipCountDay.toString() != "" ? int(_loc4_.@worshipCountDay.toString()) : 0;
         }
         return _loc1_ == 0 ? _loc2_ : _loc3_;
      }
      
      public static function currentViewId() : int
      {
         var xml:XML = null;
         var id:int = 0;
         var arr:XMLList = null;
         xml = XmlManager.getXml("conquest").children().(@id == MainData.getInstance().serviceChallengeData.id)[0];
         id = judgeInTimeById(MainData.getInstance().serviceChallengeData.id,false) ? int(MainData.getInstance().serviceChallengeData.id - 1) : int(MainData.getInstance().serviceChallengeData.id);
         arr = XmlManager.getXml("conquest").children().(@id == id);
         if(Boolean(arr) && arr.length() > 0)
         {
            return arr[0].@viewId;
         }
         return 0;
      }
      
      public static function currentId() : int
      {
         var xml:XML = null;
         var id:int = 0;
         xml = XmlManager.getXml("conquest").children().(@id == MainData.getInstance().serviceChallengeData.id)[0];
         id = judgeInTimeById(MainData.getInstance().serviceChallengeData.id) ? int(xml.@preID) : int(MainData.getInstance().serviceChallengeData.id);
         return id;
      }
      
      public static function judgeInTimeById(param1:int, param2:Boolean = true) : Boolean
      {
         var xml:XML = null;
         var now:Number = NaN;
         var min:Number = NaN;
         var max:Number = NaN;
         var id:int = param1;
         var judgeBegin:Boolean = param2;
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         now = Number(TimeManager.getInstance().getTime());
         min = Number(GeneralUtil.parseDate(xml.@signTime.toString().split(",").shift().split("|")[0]).getTime());
         max = Number(GeneralUtil.parseDate(xml.@last_time.toString().split(",").pop().split("|")[1]).getTime());
         return now < max && (!judgeBegin || now > min);
      }
   }
}


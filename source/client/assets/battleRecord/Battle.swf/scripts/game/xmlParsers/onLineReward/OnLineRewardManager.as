package game.xmlParsers.onLineReward
{
   import game.data.user.UserData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class OnLineRewardManager
   {
      
      public function OnLineRewardManager()
      {
         super();
      }
      
      public static function getRewardQuility(param1:int, param2:int) : int
      {
         var _loc5_:int = 0;
         var _loc6_:IBasicInterface = null;
         var _loc3_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         var _loc4_:int = int(XmlManager.giftPrize[param1].attribute("quality_" + param2));
         if(_loc3_ == 5)
         {
            _loc5_ = int(XmlManager.giftPrize[param1].attribute("value_" + param2));
            _loc6_ = ItemManager.getInstance().getItemTemplate(_loc5_.toString());
            return _loc6_.quality;
         }
         return _loc4_;
      }
      
      public static function getRewardValue(param1:int, param2:int, param3:int) : Number
      {
         var _loc4_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         var _loc5_:String = XmlManager.giftPrize[param1].attribute("value_" + param2);
         switch(_loc4_)
         {
            case 5:
            case 9:
               return 0;
            case 6:
            case 7:
               return int(_loc5_) * param3;
            case 20:
               return _loc5_.split("|")[1];
            default:
               return int(_loc5_);
         }
      }
      
      public static function getRewardImg(param1:int, param2:int) : *
      {
         var _loc4_:String = null;
         var _loc5_:IBasicInterface = null;
         var _loc6_:Array = null;
         var _loc7_:IBasicInterface = null;
         var _loc3_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         _loc4_ = XmlManager.giftPrize[param1].attribute("value_" + param2);
         switch(_loc3_)
         {
            case 1:
            case 6:
               return UIManager.getUISkin("gift_belly");
            case 2:
            case 7:
               return UIManager.getUISkin("gift_experence");
            case 3:
               return UIManager.getUISkin("gift_gold");
            case 4:
               return UIManager.getUISkin("gift_execution");
            case 5:
               _loc5_ = ItemManager.getInstance().getItemTemplate(_loc4_.toString());
               return UrlManager.getItemImgUrl(_loc5_.itemSmall);
            case 8:
               return UIManager.getUISkin("gift_prestige");
            case 20:
               _loc6_ = _loc4_.split("|");
               _loc7_ = ItemManager.getInstance().getItemTemplate(_loc6_[0]);
               return UrlManager.getItemImgUrl(_loc7_.itemSmall);
            case 21:
               return UIManager.getUISkin("gift_energy_stone");
            case 22:
               return UIManager.getUISkin("gift_element_stone");
            default:
               return "";
         }
      }
      
      public static function getRewardDetailInfoTips(param1:int, param2:int, param3:int) : String
      {
         var _loc4_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         var _loc5_:int = int(XmlManager.giftPrize[param1].attribute("value_" + param2));
         switch(_loc4_)
         {
            case 1:
               return StringUtil.substitute(Globalization.getString("activitySign.3"),_loc5_);
            case 2:
               return StringUtil.substitute(Globalization.getString("activitySign.4"),_loc5_);
            case 3:
               return StringUtil.substitute(Globalization.getString("activitySign.6"),_loc5_);
            case 4:
               return StringUtil.substitute(Globalization.getString("activitySign.7"),_loc5_);
            case 5:
            case 20:
               return XmlManager.giftPrize[param1].attribute("prizeInfo_" + param2);
            case 6:
               return StringUtil.substitute(Globalization.getString("activitySign.3"),_loc5_ * param3);
            case 7:
               return StringUtil.substitute(Globalization.getString("activitySign.4"),_loc5_ * param3);
            case 8:
               return StringUtil.substitute(Globalization.getString("activitySign.5"),_loc5_);
            case 21:
               return StringUtil.substitute(Globalization.getString("sign.27"),_loc5_);
            case 22:
               return StringUtil.substitute(Globalization.getString("sign.26"),_loc5_);
            default:
               return "";
         }
      }
      
      public static function getRewardTips(param1:int, param2:int) : String
      {
         var _loc3_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         var _loc4_:String = XmlManager.giftPrize[param1].attribute("value_" + param2);
         switch(_loc3_)
         {
            case 1:
               return StringUtil.substitute(Globalization.getString("sign.5"),_loc4_);
            case 2:
               return StringUtil.substitute(Globalization.getString("sign.6"),_loc4_);
            case 3:
               return StringUtil.substitute(Globalization.getString("sign.7"),_loc4_);
            case 4:
               return StringUtil.substitute(Globalization.getString("sign.8"),_loc4_);
            case 5:
               return "";
            case 6:
               return StringUtil.substitute(Globalization.getString("sign.9"),_loc4_);
            case 7:
               return StringUtil.substitute(Globalization.getString("sign.10"),_loc4_);
            case 8:
               return StringUtil.substitute(Globalization.getString("sign.11"),_loc4_);
            case 21:
               return StringUtil.substitute(Globalization.getString("sign.27"),_loc4_);
            case 22:
               return StringUtil.substitute(Globalization.getString("sign.26"),_loc4_);
            default:
               return "";
         }
      }
      
      public static function getRewardItemNum(param1:int) : int
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:uint = 0;
         var _loc10_:Array = null;
         var _loc11_:IBasicInterface = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(XmlManager.giftPrize[param1].attribute("max_prize"));
         var _loc4_:int = 0;
         while(_loc2_ < _loc3_)
         {
            _loc5_ = int(XmlManager.giftPrize[param1].attribute("type_" + (_loc2_ + 1)));
            _loc6_ = XmlManager.giftPrize[param1].attribute("value_" + (_loc2_ + 1));
            if(_loc5_ == 5)
            {
               _loc4_++;
            }
            else if(_loc5_ == 9 || _loc5_ == 20)
            {
               _loc7_ = _loc6_.split(",");
               _loc8_ = int(_loc7_.length);
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  if(_loc7_[_loc9_] != "")
                  {
                     _loc10_ = _loc7_[_loc9_].split("|");
                     _loc11_ = ItemManager.getInstance().getItemTemplate(_loc10_[0]);
                     _loc4_ += Math.ceil(int(_loc10_[1]) / _loc11_.maxStacking);
                  }
                  _loc9_++;
               }
            }
            _loc2_++;
         }
         return _loc4_;
      }
      
      public static function getItemInfo(param1:int) : int
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc2_:int = 0;
         var _loc3_:XML = XmlManager.giftPrize[param1];
         var _loc4_:int = int(_loc3_.@max_prize);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc5_ + 1;
            _loc7_ = int(_loc3_.attribute("type_" + _loc6_));
            _loc8_ = _loc3_.attribute("value_" + _loc6_);
            switch(_loc7_)
            {
               case 5:
               case 9:
               case 20:
                  _loc2_ += 1;
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getRewardShowInfos(param1:int) : Array
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc11_:IBasicInterface = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:uint = 0;
         var _loc15_:Array = null;
         var _loc16_:IBasicInterface = null;
         var _loc2_:Array = [];
         var _loc3_:XML = XmlManager.giftPrize[param1];
         var _loc4_:int = int(_loc3_.@max_prize);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc5_ + 1;
            _loc7_ = int(_loc3_.attribute("type_" + _loc6_));
            _loc8_ = _loc3_.attribute("value_" + _loc6_);
            _loc9_ = int(_loc3_.attribute("quality_" + _loc6_));
            _loc10_ = {
               "quality":_loc9_,
               "num":_loc8_
            };
            _loc10_.tips = getRewardTips(param1,_loc6_);
            _loc10_.img = getRewardImg(param1,_loc6_);
            switch(_loc7_)
            {
               case 5:
                  _loc11_ = ItemManager.getInstance().getItemTemplate(_loc8_);
                  _loc10_.quality = _loc11_.quality;
                  _loc10_.itemTempID = _loc8_;
                  _loc10_.num = 1;
                  _loc2_.push(_loc10_);
                  break;
               case 9:
               case 20:
                  _loc12_ = _loc8_.split(",");
                  _loc13_ = int(_loc12_.length);
                  _loc14_ = 0;
                  while(_loc14_ < _loc13_)
                  {
                     if(_loc12_[_loc14_] != "")
                     {
                        _loc15_ = _loc12_[_loc14_].split("|");
                        _loc16_ = ItemManager.getInstance().getItemTemplate(_loc15_[0]);
                        _loc10_ = {
                           "quality":_loc16_.quality,
                           "num":_loc15_[1],
                           "itemTempID":_loc15_[0],
                           "tips":""
                        };
                        _loc10_.img = UrlManager.getItemImgUrl(_loc16_.itemSmall);
                        _loc2_.push(_loc10_);
                     }
                     _loc14_++;
                  }
                  break;
               default:
                  _loc10_ && _loc2_.push(_loc10_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getRewardDesc(param1:int, param2:int, param3:int) : String
      {
         var _loc5_:int = 0;
         var _loc7_:IBasicInterface = null;
         var _loc4_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         _loc5_ = int(XmlManager.giftPrize[param1].attribute("value_" + param2));
         var _loc6_:String = "";
         switch(_loc4_)
         {
            case 1:
               _loc6_ = Globalization.beili + "*" + _loc5_;
               break;
            case 2:
               _loc6_ = Globalization.yueli + "*" + _loc5_;
               break;
            case 3:
               _loc6_ = Globalization.jinbi + "*" + _loc5_;
               break;
            case 4:
               _loc6_ = Globalization.xingdongli + "*" + _loc5_;
               break;
            case 5:
               _loc7_ = ItemManager.getInstance().getItemTemplate(_loc5_.toString());
               _loc6_ = _loc7_.name;
               break;
            case 6:
               _loc6_ = Globalization.beili + "*" + _loc5_ * param3;
               break;
            case 7:
               _loc6_ = Globalization.yueli + "*" + _loc5_ * param3;
               break;
            case 8:
               _loc6_ = Globalization.shengwang + "*" + _loc5_;
         }
         return _loc6_;
      }
      
      public static function getRewardInfo(param1:int, param2:int, param3:int) : String
      {
         var _loc5_:String = null;
         var _loc7_:IBasicInterface = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:uint = 0;
         var _loc11_:Array = null;
         var _loc4_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         _loc5_ = XmlManager.giftPrize[param1].attribute("value_" + param2);
         var _loc6_:String = "";
         switch(_loc4_)
         {
            case 1:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.5"),_loc5_) + "，";
               break;
            case 6:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.5"),int(_loc5_) * param3) + "，";
               break;
            case 2:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.6"),_loc5_) + "，";
               break;
            case 7:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.6"),int(_loc5_) * param3) + "，";
               break;
            case 3:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.7"),_loc5_) + "，";
               break;
            case 4:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.8"),_loc5_) + "，";
               break;
            case 8:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.11"),_loc5_) + "，";
               break;
            case 5:
               _loc7_ = ItemManager.getInstance().getItemTemplate(_loc5_);
               _loc6_ = MessageReceive.getItemColorName(int(_loc5_)) + "*1，";
               break;
            case 9:
            case 20:
               _loc8_ = _loc5_.split(",");
               _loc9_ = int(_loc8_.length);
               _loc10_ = 0;
               while(_loc10_ < _loc9_)
               {
                  if(_loc8_[_loc10_] != "")
                  {
                     _loc11_ = _loc8_[_loc10_].split("|");
                     _loc6_ += MessageReceive.getItemColorName(int(_loc11_[0])) + "*" + _loc11_[1];
                     _loc6_ = _loc6_ + "，";
                  }
                  _loc10_++;
               }
               break;
            case 21:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.24"),_loc5_) + "，";
               break;
            case 22:
               _loc6_ = StringUtil.substitute(Globalization.getString("sign.25"),_loc5_) + "，";
         }
         return _loc6_;
      }
      
      public static function getAllRewardInfo(param1:int, param2:int, param3:uint = 0) : String
      {
         var index:int = 0;
         var type:int = 0;
         var value:String = null;
         var tempItem:IBasicInterface = null;
         var items:Array = null;
         var len:int = 0;
         var j:uint = 0;
         var itemValues:Array = null;
         var prizeID:int = param1;
         var lv:int = param2;
         var numColor:uint = param3;
         var addColor:Function = function(param1:int):String
         {
            return param1 != 0 ? "<font color=\'" + numColor + "\'>" + param1 + "</font>" : param1.toString();
         };
         var gift:XML = XmlManager.giftPrize[prizeID];
         var max:int = int(gift.@max_prize);
         var str:String = "";
         var i:int = 0;
         while(i < max)
         {
            index = i + 1;
            type = int(gift.attribute("type_" + index));
            value = gift.attribute("value_" + index);
            switch(type)
            {
               case 1:
                  str += StringUtil.substitute(Globalization.getString("sign.5"),addColor(int(value))) + "，";
                  break;
               case 6:
                  str += StringUtil.substitute(Globalization.getString("sign.5"),addColor(int(value) * lv)) + "，";
                  break;
               case 2:
                  str += StringUtil.substitute(Globalization.getString("sign.6"),addColor(int(value))) + "，";
                  break;
               case 7:
                  str += StringUtil.substitute(Globalization.getString("sign.6"),addColor(int(value) * lv)) + "，";
                  break;
               case 3:
                  str += StringUtil.substitute(Globalization.getString("sign.7"),addColor(int(value))) + "，";
                  break;
               case 4:
                  str += StringUtil.substitute(Globalization.getString("sign.8"),addColor(int(value))) + "，";
                  break;
               case 8:
                  str += StringUtil.substitute(Globalization.getString("sign.11"),addColor(int(value))) + "，";
                  break;
               case 5:
                  tempItem = ItemManager.getInstance().getItemTemplate(value);
                  str += MessageReceive.getItemColorName(int(value)) + "*1，";
                  break;
               case 9:
               case 20:
                  items = value.split(",");
                  len = int(items.length);
                  j = 0;
                  while(j < len)
                  {
                     if(items[j] != "")
                     {
                        itemValues = items[j].split("|");
                        str += MessageReceive.getItemColorName(int(itemValues[0])) + "*" + itemValues[1];
                        str += "，";
                     }
                     j++;
                  }
                  break;
               case 21:
                  str += StringUtil.substitute(Globalization.getString("sign.24"),addColor(int(value))) + "，";
                  break;
               case 22:
                  str += StringUtil.substitute(Globalization.getString("sign.25"),addColor(int(value))) + "，";
            }
            i++;
         }
         str = str.substr(0,str.length - 1);
         return str;
      }
      
      public static function setRewards(param1:UserData, param2:int, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = int(XmlManager.giftPrize[param2].@max_prize);
         var _loc5_:int = 1;
         while(_loc5_ <= _loc4_)
         {
            _loc6_ = int(XmlManager.giftPrize[param2].attribute("type_" + _loc5_));
            _loc7_ = int(XmlManager.giftPrize[param2].attribute("value_" + _loc5_));
            switch(_loc6_)
            {
               case 1:
                  param1.belly_num += _loc7_;
                  break;
               case 6:
                  param1.belly_num += _loc7_ * param3;
                  break;
               case 2:
                  param1.experience_num += _loc7_;
                  break;
               case 7:
                  param1.experience_num += _loc7_ * param3;
                  break;
               case 3:
                  param1.gold_num += _loc7_;
                  break;
               case 4:
                  param1.cur_execution += _loc7_;
                  break;
               case 8:
                  param1.prestige_num += _loc7_;
            }
            _loc5_++;
         }
      }
      
      public static function getRewardInfoByType(param1:String, param2:int, param3:int) : Object
      {
         var _loc4_:String = null;
         switch(param1)
         {
            case "reward_belly":
               if(param3 == 1)
               {
                  return {
                     "img":UIManager.getUISkin("gift_belly"),
                     "tips":StringUtil.substitute(Globalization.getString("prizeTips.1"),param2)
                  };
               }
               return {
                  "img":UIManager.getUISkin("gift_belly"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.9"),param2)
               };
            case "reward_experience":
               if(param3 == 1)
               {
                  return {
                     "img":UIManager.getUISkin("gift_experence"),
                     "tips":StringUtil.substitute(Globalization.getString("prizeTips.2"),param2)
                  };
               }
               return {
                  "img":UIManager.getUISkin("gift_experence"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.10"),param2)
               };
            case "reward_belly_single":
               return {
                  "img":UIManager.getUISkin("gift_belly"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.5"),param2)
               };
            case "reward_experience_single":
               return {
                  "img":UIManager.getUISkin("gift_experence"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.6"),param2)
               };
            case "reward_gold":
               return {
                  "img":UIManager.getUISkin("gift_gold"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.7"),param2)
               };
            case "reward_prestige":
               return {
                  "img":UIManager.getUISkin("gift_prestige"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.11"),param2)
               };
            case "reward_execution":
               return {
                  "img":UIManager.getUISkin("gift_execution"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.8"),param2)
               };
            case "reward_soul":
               return {
                  "img":UIManager.getUISkin("gift_blue_soul"),
                  "tips":StringUtil.substitute(Globalization.getString("activity.64"),param2)
               };
            case "reward_honour":
               return {
                  "img":UIManager.getUISkin("gift_honour"),
                  "tips":StringUtil.substitute(Globalization.getString("activity.65"),param2)
               };
            case "reward_element":
               return {
                  "img":UIManager.getUISkin("gift_element_stone"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.26"),param2)
               };
            case "reward_energy":
               return {
                  "img":UIManager.getUISkin("gift_energy_stone"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.27"),param2)
               };
            case "reward_sign":
               return {
                  "img":UIManager.getUISkin("gift_imprint_stone"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.28"),param2)
               };
            case "reward_recover":
               return {
                  "img":UIManager.getUISkin("gift_recover_stone"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.29"),param2)
               };
            case "reward_tech":
               return {
                  "img":UIManager.getUISkin("gift_tech_skill"),
                  "tips":StringUtil.substitute(Globalization.getString("sign.30"),param2)
               };
            case "reward_strongWorldPoint":
               return {
                  "img":UIManager.getUISkin("gift_mingwang_icon"),
                  "tips":StringUtil.substitute(Globalization.getString("StrongWorldFight.11"),param2)
               };
            case "reward_medal":
               return {
                  "img":UIManager.getUISkin("gift_peak_medal"),
                  "tips":StringUtil.substitute(Globalization.getString("peakFightRank.1"),param2)
               };
            default:
               return null;
         }
      }
   }
}


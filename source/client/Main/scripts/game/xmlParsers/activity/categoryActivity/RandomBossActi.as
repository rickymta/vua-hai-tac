package game.xmlParsers.activity.categoryActivity
{
   import game.Environment;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.Activity;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class RandomBossActi extends Activity
   {
      
      private var _specialXML:XML;
      
      public function RandomBossActi(param1:XML)
      {
         super(param1);
         this._specialXML = XmlManager.getXml("randomboss").children()[0];
      }
      
      override public function isShow() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:Number = ServiceChallengeState.parseStringToTime(this._specialXML.@showTime).time;
         var _loc2_:Date = StringToDate.transferOpenTimeToDate();
         var _loc3_:Number = _loc2_.time;
         if(_loc3_ > _loc1_)
         {
            return false;
         }
         var _loc4_:Number = ServiceChallengeState.parseStringToTime(this._specialXML.@starttime).time;
         var _loc5_:Number = ServiceChallengeState.parseStringToTime(this._specialXML.@endtime).time;
         var _loc6_:Number = TimeManager.getInstance().getTime();
         if(_loc4_ < _loc6_ && _loc6_ < _loc5_)
         {
            return true;
         }
         return false;
      }
      
      override public function isActive() : Boolean
      {
         var _loc8_:Date = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         if(!this.isShow())
         {
            return false;
         }
         var _loc1_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc2_:int = int(this._specialXML.@level);
         if(_loc1_ < _loc2_)
         {
            return false;
         }
         var _loc3_:Date = ServiceChallengeState.parseStringToTime(this._specialXML.@starttime);
         var _loc4_:Date = ServiceChallengeState.parseStringToTime(this._specialXML.@endtime);
         var _loc5_:int = (_loc4_.time - _loc3_.time) / (24 * 3600000);
         var _loc6_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc7_:int = 0;
         while(_loc7_ <= _loc5_)
         {
            _loc8_ = new Date(_loc3_.time + _loc7_ * 24 * 3600000);
            _loc8_.hours = 23;
            _loc8_.minutes = 59;
            _loc8_.seconds = 59;
            if(_loc8_.time >= _loc6_.time)
            {
               if(!checkYear(String(_loc8_.fullYear),_loc6_.fullYear))
               {
                  return false;
               }
               if(!checkMonth(String(_loc8_.month + 1),_loc6_.month + 1))
               {
                  return false;
               }
               if(!checkDate(String(_loc8_.date),_loc6_.date))
               {
                  return false;
               }
               _loc9_ = this._specialXML.@daystarttime;
               _loc10_ = this._specialXML.@dayendtime;
               if(!checkTime(_loc9_ + "," + _loc10_,_loc6_))
               {
                  return false;
               }
            }
            _loc7_++;
         }
         return true;
      }
      
      override public function surplusOpenTime() : Number
      {
         var _loc7_:Number = NaN;
         if(!this.isShow())
         {
            return Number.MAX_VALUE;
         }
         var _loc1_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc2_:int = int(this._specialXML.@level);
         if(_loc1_ < _loc2_)
         {
            return Number.MAX_VALUE;
         }
         if(this.isActive())
         {
            return Number.MAX_VALUE;
         }
         var _loc3_:String = this._specialXML.@daystarttime;
         var _loc4_:Date = new Date(TimeManager.getInstance().getTime());
         _loc4_.hours = parseInt(_loc3_.slice(0,2));
         _loc4_.minutes = parseInt(_loc3_.slice(2,4));
         _loc4_.seconds = parseInt(_loc3_.slice(4));
         var _loc5_:Number = TimeManager.getInstance().getTime();
         if(_loc4_.time < _loc5_)
         {
            _loc4_.time += 24 * 3600000;
            _loc7_ = ServiceChallengeState.parseStringToTime(this._specialXML.@endtime).time;
            if(_loc4_.time > _loc7_)
            {
               return Number.MAX_VALUE;
            }
         }
         var _loc6_:Number = _loc4_.time + this.offSet - _loc5_;
         if(_loc6_ > 0)
         {
            return _loc6_ + 1000;
         }
         return Number.MAX_VALUE;
      }
      
      override public function get timeInfo() : String
      {
         var _loc1_:XMLList = XmlManager.getXml("randomboss").randomboss;
         var _loc2_:Date = ServiceChallengeState.parseStringToTime(_loc1_.@starttime);
         var _loc3_:Date = ServiceChallengeState.parseStringToTime(_loc1_.@endtime);
         var _loc4_:String = StringUtil.substitute(Globalization.getString("guildService.20"),_loc2_.fullYear,_loc2_.month + 1,_loc2_.date) + "——";
         _loc4_ = _loc4_ + (StringUtil.substitute(Globalization.getString("guildService.20"),_loc3_.fullYear,_loc3_.month + 1,_loc3_.date) + "    ");
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc6_:String = _loc1_.@daystarttime;
         _loc5_.hours = parseInt(_loc6_.slice(0,2));
         _loc5_.minutes = parseInt(_loc6_.slice(2,4));
         _loc5_.seconds = parseInt(_loc6_.slice(4));
         var _loc7_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc8_:String = _loc1_.@dayendtime;
         _loc7_.hours = parseInt(_loc8_.slice(0,2));
         _loc7_.minutes = parseInt(_loc8_.slice(2,4));
         _loc7_.seconds = parseInt(_loc8_.slice(4));
         return _loc4_ + (Globalization.getString("activity.20") + Activity.formatTime(_loc5_.hours) + ":" + Activity.formatTime(_loc5_.minutes) + " - " + Activity.formatTime(_loc7_.hours) + ":" + Activity.formatTime(_loc7_.minutes));
      }
      
      override public function get description() : String
      {
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc1_:String = super.description;
         var _loc2_:XMLList = XmlManager.getXml("randomboss").randomboss;
         var _loc3_:int = int(_loc2_.@level);
         var _loc4_:Array = _loc2_.@troopappear.split(",");
         var _loc5_:Array = _loc2_.@troopdisappear.split(",");
         var _loc6_:int = int(_loc4_.length);
         var _loc7_:String = "";
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ += Activity.transferTime(_loc4_[_loc8_]) + "--";
            _loc7_ = _loc7_ + (Activity.transferTime(_loc5_[_loc8_]) + "、");
            _loc8_++;
         }
         _loc7_ = _loc7_.substring(0,_loc7_.length - 1);
         var _loc9_:Array = String(_loc2_.@town).split(",");
         var _loc10_:String = "";
         for each(_loc11_ in _loc9_)
         {
            _loc10_ += XmlManager.townConf[_loc11_].@townName.toString() + "、";
         }
         _loc10_ = _loc10_.substring(0,_loc10_.length - 1);
         return StringUtil.substitute(decodeURIComponent(_loc1_),_loc3_,_loc7_,_loc10_);
      }
   }
}


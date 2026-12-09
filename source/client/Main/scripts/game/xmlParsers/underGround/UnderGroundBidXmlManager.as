package game.xmlParsers.underGround
{
   import flash.events.Event;
   import game.Environment;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.utils.CountTimer;
   import util.Globalization;
   import util.ModelUtilities;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class UnderGroundBidXmlManager
   {
      
      private static var _instance:UnderGroundBidXmlManager;
      
      private var xml:XML;
      
      public var curIdIndex:int;
      
      public var dayArr:Array = [];
      
      public var monthArr:Array = [];
      
      private var cTimer:CountTimer;
      
      public var needLevel:int;
      
      public function UnderGroundBidXmlManager()
      {
         super();
         this.xml = XmlManager.underGroundXml;
      }
      
      public static function get instance() : UnderGroundBidXmlManager
      {
         _instance = _instance || new UnderGroundBidXmlManager();
         return _instance;
      }
      
      public function isInActivie() : Boolean
      {
         var _loc3_:XML = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:* = 0;
         var _loc1_:Boolean = false;
         var _loc2_:XMLList = XmlManager.underGroundXml.children();
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc8_:Number = TimeManager.getInstance().getTime();
         _loc10_ = int(_loc2_.length() - 1);
         while(_loc10_ > -1)
         {
            _loc3_ = _loc2_[_loc10_];
            _loc5_ = ModelUtilities.timeStringToNumber(String(_loc3_.@show_time));
            if(_loc4_ <= _loc5_)
            {
               _loc6_ = ModelUtilities.timeStringToNumber(String(_loc3_.@start_time));
               _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@end_time));
               _loc9_ = Number(_loc3_.@lasttime);
               if(_loc9_ != 0)
               {
                  _loc7_ = _loc9_ * 1000 + _loc7_;
               }
               this.needLevel = int(_loc3_.@level);
               if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
               {
                  _loc1_ = true;
                  this.curIdIndex = _loc3_.@id;
                  break;
               }
            }
            _loc10_--;
         }
         return _loc1_;
      }
      
      public function startCountTime() : void
      {
         if(this.cTimer == null)
         {
            this.countTime();
         }
      }
      
      public function countTime() : void
      {
         if(this.cTimer != null)
         {
            this.cTimer.stop();
            this.cTimer = null;
         }
         this.cTimer = new CountTimer();
         this.cTimer.stop();
         var _loc1_:String = this.getXmlNameStr(this.curIdIndex.toString(),"opentime");
         var _loc2_:Array = _loc1_.split("|");
         var _loc3_:String = _loc2_[1];
         var _loc4_:Number = StringToDate.praseTimeStrToNum(_loc3_) - 60 * 10 * 1000;
         var _loc5_:Number = (_loc4_ - TimeManager.getInstance().getTime()) / 1000;
         if(_loc5_ > 0)
         {
            this.cTimer.addEventListener(CountTimer.EVENT_TIMER,this.updateTimeHandler);
            this.cTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeHandler);
            this.cTimer.start(_loc5_);
         }
      }
      
      private function updateTimeHandler(param1:Event) : void
      {
      }
      
      private function completeHandler(param1:Event) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.channel = 2;
         _loc2_.sender_uid = 0;
         _loc2_.sender_uname = "";
         _loc2_.sender_utid = 0;
         _loc2_.sender_utype = 0;
         _loc2_.showFace = 0;
         _loc2_.sender_utype = TimeManager.getInstance().getTime();
         _loc2_.message_text = Globalization.getString("underGroundShop.3");
         AppFacade.instance.sendNotification(NoticeConst.TO_COUNT_TIMER_UNDERGROUND,_loc2_);
         this.cTimer.stop();
      }
      
      public function getXmlNameStr(param1:String, param2:String) : String
      {
         var curId:String = param1;
         var attStr:String = param2;
         return XmlManager.underGroundXml.children().(@id == curId).attribute(attStr);
      }
      
      public function startAndEndTime(param1:String) : void
      {
         var startTimeStr:String = null;
         var endTimeStr:String = null;
         var startDate:Date = null;
         var endDate:Date = null;
         var curNumber:Number = NaN;
         var oneDate:Number = NaN;
         var totalDays:int = 0;
         var t:int = 0;
         var curTime:Number = NaN;
         var curDate:Date = null;
         var curId:String = param1;
         startTimeStr = XmlManager.underGroundXml.children().(@id == curId).attribute("start_time");
         endTimeStr = XmlManager.underGroundXml.children().(@id == curId).attribute("end_time");
         startDate = StringToDate.parseTimeStrToDate(startTimeStr);
         endDate = StringToDate.parseTimeStrToDate(endTimeStr);
         curNumber = endDate.getTime() - startDate.getTime();
         oneDate = 60 * 60 * 24 * 1000;
         totalDays = Math.ceil(curNumber / oneDate);
         this.dayArr = [];
         this.monthArr = [];
         t = 0;
         while(t < totalDays)
         {
            curTime = startDate.getTime() + oneDate * t;
            curDate = new Date(curTime);
            this.monthArr.push(curDate.getMonth() + 1);
            this.dayArr.push(curDate.getDate());
            t++;
         }
      }
   }
}


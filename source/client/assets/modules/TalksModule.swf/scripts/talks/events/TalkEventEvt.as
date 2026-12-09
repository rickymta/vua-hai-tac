package talks.events
{
   import flash.events.Event;
   
   public class TalkEventEvt extends Event
   {
      
      public static const REFRESH:String = "refresh";
      
      public static const REFRESH_ALL:String = "refreshAll";
      
      public static const TALK:String = "talk";
      
      public static const REFRESHED:String = "refreshed";
      
      private var _winId:int;
      
      private var _awardName:String = "";
      
      private var _refreshAllByGoldUtilHero:Boolean = false;
      
      private var _confirmFlag:Boolean = true;
      
      public var flag:int = 0;
      
      public function TalkEventEvt(param1:String, param2:int = 1, param3:String = "", param4:Boolean = true, param5:Boolean = false, param6:int = 0)
      {
         super(param1,false,false);
         this._winId = param2;
         this._awardName = param3;
         this._confirmFlag = param4;
         this._refreshAllByGoldUtilHero = param5;
         this.flag = param6;
      }
      
      public function get refreshAllByGoldUtilHero() : Boolean
      {
         return this._refreshAllByGoldUtilHero;
      }
      
      public function get confirmFlag() : Boolean
      {
         return this._confirmFlag;
      }
      
      public function get winId() : int
      {
         return this._winId;
      }
      
      public function get awardName() : String
      {
         return this._awardName;
      }
      
      override public function clone() : Event
      {
         return new TalkEventEvt(type,this.winId,this.awardName);
      }
      
      override public function toString() : String
      {
         return formatToString("TalkEvent","winId","awardName");
      }
   }
}


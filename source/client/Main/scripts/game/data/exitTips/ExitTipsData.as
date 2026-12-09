package game.data.exitTips
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.BindableData;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.NetConst;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ExitTipsData extends BindableData
   {
      
      public var allBlueCount:int;
      
      public var arenaCount:int;
      
      public var boatCount:int;
      
      public var cookCount:int;
      
      public var eliteCount:int;
      
      public var gemmaxtixCount:int;
      
      public var impelCount:int;
      
      public var orderCount:int;
      
      public var smeltCount:int;
      
      public var soulCount:int;
      
      public var talkCount:int;
      
      public var treasureCount:int;
      
      public var vassalCount:int;
      
      public var tipsStr:String;
      
      private var isRun:Boolean;
      
      private var timer:Timer;
      
      public function ExitTipsData()
      {
         super();
         this.timer = new Timer(0);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerrun);
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_EXIT_TIPS;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.allBlueCount = param1.allblue;
         this.arenaCount = param1.arena;
         this.boatCount = param1.boat;
         this.cookCount = param1.cook;
         this.eliteCount = param1.elite;
         this.gemmaxtixCount = param1.gemmaxtix;
         this.impelCount = param1.impel;
         this.orderCount = param1.oder;
         this.smeltCount = param1.smelt;
         this.soulCount = param1.soul;
         this.talkCount = param1.talk;
         this.treasureCount = param1.treasure;
         this.vassalCount = param1.vassal;
         this.addStr();
         this.startTimer();
      }
      
      public function addStr() : String
      {
         this.tipsStr = "";
         var _loc1_:int = 0;
         var _loc2_:String = Globalization.getString("exitTips.1");
         if(this.boatCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr = _loc1_ + Globalization.getString("exitTips.2") + this.boatCount + _loc2_;
         }
         if(this.cookCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.3") + this.cookCount + _loc2_;
         }
         if(this.orderCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.4") + this.orderCount + _loc2_;
         }
         if(this.eliteCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.5") + this.eliteCount + _loc2_;
         }
         if(this.arenaCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.6") + this.arenaCount + _loc2_;
         }
         if(this.talkCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.7") + this.talkCount + _loc2_;
         }
         if(this.treasureCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.8") + this.treasureCount + _loc2_;
         }
         if(this.smeltCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.9") + this.smeltCount + _loc2_;
         }
         if(this.soulCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.10") + this.soulCount + _loc2_;
         }
         if(this.vassalCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.11") + this.vassalCount + _loc2_;
         }
         if(this.gemmaxtixCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.12") + this.gemmaxtixCount + _loc2_;
         }
         if(this.impelCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.13") + this.impelCount + _loc2_;
         }
         if(this.allBlueCount > 0)
         {
            _loc1_ += 1;
            this.tipsStr += "\n" + "\n" + _loc1_ + Globalization.getString("exitTips.14") + this.allBlueCount + _loc2_;
         }
         if(MainData.getInstance().groupData.roleModle.level <= 30)
         {
            this.tipsStr = "";
         }
         return this.tipsStr;
      }
      
      public function timerrun(param1:Event) : void
      {
         this.timer.stop();
         this.timer.delay = this.getNextTime();
         this.timer.start();
         AppFacade.instance.sendNotification(NoticeConst.GET_EXIT_TIPS_DATA);
      }
      
      private function getNextTime() : Number
      {
         var _loc1_:Date = null;
         if(TimeManager.getInstance().getHour() < 4)
         {
            _loc1_ = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),4);
         }
         else
         {
            _loc1_ = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),4);
            _loc1_.time += 24 * 60 * 60 * 1000;
         }
         _loc1_.time += 1000;
         return _loc1_.time - TimeManager.getInstance().getTime();
      }
      
      public function startTimer() : void
      {
         if(this.isRun)
         {
            return;
         }
         this.isRun = true;
         this.timer.delay = this.getNextTime();
         this.timer.start();
      }
   }
}


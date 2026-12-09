package captain.mvc.view
{
   import captain.mvc.AnswerQuestEvent;
   import captain.mvc.mc.SailingPaneMC;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.rooms.IQuestionInterface;
   import mmo.ext.color.ColorLib;
   import mmo.ui.control.UISprite;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class SailingPanel extends UISprite
   {
      
      public static const SAIL:String = "sail";
      
      public static const SAILBYGOLD:String = "sailByGold";
      
      public static const DELSAILCD:String = "delSailCD";
      
      public var sailMC:SailingPaneMC;
      
      private var timer:Timer;
      
      private var _cdtime:int;
      
      public function SailingPanel()
      {
         super();
         this.y = 8;
         this.x = -6;
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.changeTimer_Handler);
         this.sailMC = new SailingPaneMC();
         addChild(this.sailMC);
         this.sailMC.mc_anwser1.addEventListener(TextEvent.LINK,this.onLink);
         this.sailMC.mc_anwser2.addEventListener(TextEvent.LINK,this.onLink);
         this.sailMC.mc_anwser3.addEventListener(TextEvent.LINK,this.onLink);
         this.sailMC.mc_anwser4.addEventListener(TextEvent.LINK,this.onLink);
         this.sailMC.btn_cd.addEventListener(MouseEvent.CLICK,this.delCDTime_Handler);
         this.sailMC.btn_goldSailing.addEventListener(MouseEvent.CLICK,this.goldSailing_Handler);
         this.sailMC.btn_sailing.addEventListener(MouseEvent.CLICK,this.sail_Handler);
         this.sailMC.btn_sailing.visible = false;
         this.sailMC.btn_goldSailing.visible = false;
      }
      
      private function changeTimer_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = this._cdtime - int(TimeManager.getInstance().getTime() / 1000);
         if(_loc2_ <= 0)
         {
            this.timer.stop();
            this.timer.reset();
            this.sailMC.txt_returnTime.textColor = ColorLib.color_00FF00;
            this.sailMC.txt_returnTime.text = Globalization.getString("sail.54");
            this.sailMC.btn_cd.visible = false;
            return;
         }
         this.sailMC.txt_returnTime.textColor = ColorLib.color_00a8ff;
         this.sailMC.txt_returnTime.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
      }
      
      private function sail_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(SAIL));
      }
      
      private function goldSailing_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(SAILBYGOLD));
      }
      
      private function delCDTime_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(DELSAILCD));
      }
      
      public function setSailInfo(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:String, param8:int) : void
      {
         this.sailMC.txt_getBelly.text = param1.toString();
         this.sailMC.txt_costGold.text = StringUtil.substitute(Globalization.getString("sail.48"),param2.toString());
         this.sailMC.txt_sailNum.text = param4 + "/" + param3;
         this.sailMC.txt_boat_name.text = param7;
         this.sailMC.txt_notice.text = StringUtil.substitute(Globalization.getString("sail.49"),param8);
         if(param4 == 0)
         {
            this.sailMC.btn_sailing.enabled = false;
         }
         else
         {
            this.sailMC.btn_sailing.enabled = true;
         }
         this.sailMC.btn_goldSailing.setToolTip(StringUtil.substitute(Globalization.getString("sail.50"),param6));
         this.sailMC.ship.loadShip(param5);
         this.sailMC.ship.play();
      }
      
      public function setAdventureData(param1:IQuestionInterface, param2:Boolean, param3:Array) : void
      {
         var _loc6_:String = null;
         this.sailMC.adventure_name.text = param1 ? param1.name : "";
         this.sailMC.adventure_Info.text = param1 ? param1.info : "";
         var _loc4_:int = param1 ? int(param1.questionNum + 1) : 0;
         this.sailMC.mc_anwser1.visible = false;
         this.sailMC.mc_anwser2.visible = false;
         this.sailMC.mc_anwser3.visible = false;
         this.sailMC.mc_anwser4.visible = false;
         this.sailMC.openPrize_bj.visible = param2;
         var _loc5_:uint = 1;
         while(_loc5_ < _loc4_)
         {
            this.sailMC["mc_anwser" + _loc5_].visible = Boolean(param1["answer" + _loc5_]);
            _loc6_ = "<a href=\"event:" + param1.id + "_" + _loc5_ + "\"><u>" + param1["answer" + _loc5_] + "</u></a>";
            if(param2)
            {
               this.sailMC["mc_anwser" + _loc5_].setData(_loc6_,param3[_loc5_ - 1]);
            }
            else
            {
               this.sailMC["mc_anwser" + _loc5_].setData(_loc6_,"");
            }
            _loc5_++;
         }
      }
      
      public function setQuestionsInfo(param1:Array) : void
      {
      }
      
      private function onLink(param1:TextEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.text.split("_")[0]);
         var _loc3_:int = int(param1.text.split("_")[1]);
         var _loc4_:int = this.sailMC.btn_page.currentPage - 1;
         dispatchEvent(new AnswerQuestEvent(_loc2_,_loc3_,_loc4_,AnswerQuestEvent.ANSWER));
      }
      
      public function setEndCDTime(param1:int) : void
      {
         this._cdtime = param1;
         var _loc2_:int = this._cdtime - int(TimeManager.getInstance().getTime() / 1000);
         if(_loc2_ > 0)
         {
            this.timer.reset();
            this.timer.start();
            this.changeTimer_Handler(null);
            this.sailMC.btn_cd.visible = true;
         }
         else
         {
            this.timer.stop();
            this.sailMC.txt_returnTime.textColor = ColorLib.color_00FF00;
            this.sailMC.txt_returnTime.text = Globalization.getString("sail.54");
            this.sailMC.btn_cd.visible = false;
         }
      }
   }
}


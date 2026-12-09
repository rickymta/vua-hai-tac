package interService.view.ui
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.time.TimeManager;
   
   public class BattleProgress extends UISprite
   {
      
      public static const STARTPK:String = "startPK";
      
      public static const OVERPK:String = "overPK";
      
      public static const OPEN:String = "circle_green";
      
      public static const CLOSE:String = "circle_grey";
      
      private var postionX:Array = [1,80,160,239,318];
      
      private var comps:Array;
      
      private var timer:Timer;
      
      private var _startDate:Date;
      
      private var _pro:Number;
      
      private var _gap:Number;
      
      public function BattleProgress()
      {
         var _loc4_:ProComp = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("serviceWar_pro");
         addChild(_loc1_);
         var _loc2_:int = int(this.postionX.length);
         this.comps = [];
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new ProComp(_loc3_ + 1);
            _loc4_.x = this.postionX[_loc3_];
            _loc4_.y = 1;
            this.comps.push(_loc4_);
            addChild(_loc4_);
            _loc3_++;
         }
         this.timer = new Timer(1000,1);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.complementHandler);
      }
      
      private function complementHandler(param1:TimerEvent) : void
      {
         this.timer.stop();
         if(this._pro == 5)
         {
            dispatchEvent(new Event(OVERPK));
         }
         this.updateProData(this._startDate,this._gap);
      }
      
      public function setData(param1:String, param2:Number) : void
      {
         var _loc7_:String = null;
         this.timer.stop();
         this.timer.reset();
         this._pro = 0;
         this._gap = param2;
         this._startDate = ServiceChallengeState.parseStringToTime(param1);
         var _loc3_:String = ServiceChallengeState.parseDateToTimeStrByType(this._startDate,ServiceChallengeState.TYPE_HOURS_MINITE);
         this.resetPro();
         var _loc4_:Date = new Date(this._startDate.fullYear,this._startDate.month,this._startDate.date,this._startDate.hours,this._startDate.minutes,this._startDate.seconds);
         var _loc5_:int = int(this.comps.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = ServiceChallengeState.parseDateToTimeStrByType(_loc4_,ServiceChallengeState.TYPE_HOURS_MINITE);
            this.comps[_loc6_].txt_time.text = _loc7_;
            _loc4_.seconds += param2;
            _loc6_++;
         }
         this.updateProData(this._startDate,this._gap);
      }
      
      private function updateProData(param1:Date, param2:Number) : void
      {
         var _loc3_:int = this.comps.length + 1;
         var _loc4_:Number = 0;
         var _loc5_:int = this._pro;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = param1.time - TimeManager.getInstance().getTime();
            if(_loc4_ > 0)
            {
               break;
            }
            ++this._pro;
            param1.seconds += param2;
            _loc5_++;
         }
         if(_loc4_ > 0)
         {
            this.timer.reset();
            this.timer.delay = _loc4_;
            this.timer.start();
         }
         this.updateProgress(this._pro);
      }
      
      private function updateProgress(param1:int) : void
      {
         if(param1 == 0)
         {
            this.resetPro();
            return;
         }
         if(param1 == 1)
         {
            dispatchEvent(new Event(STARTPK));
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1)
         {
            ProComp(this.comps[_loc2_]) && ProComp(this.comps[_loc2_]).updateState(OPEN);
            _loc2_++;
         }
      }
      
      private function resetPro() : void
      {
         var _loc1_:int = int(this.comps.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            ProComp(this.comps[_loc2_]).updateState(CLOSE);
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         this.comps = null;
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.complementHandler);
         this.timer = null;
         super.dispose();
      }
   }
}

import flash.display.Sprite;
import game.manager.UIManager;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;
import mx.resources.ResourceManager;
import mx.utils.StringUtil;
import util.createLabel;

class ProComp extends Sprite
{
   
   private var bg:UISkin;
   
   public var txt_time:Label;
   
   public function ProComp(param1:int)
   {
      super();
      var _loc2_:Label = createLabel(StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.12"),param1),-12,22,0,this,"left",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
      _loc2_.x = -14;
      _loc2_.y = -20;
      addChild(_loc2_);
      this.bg = UIManager.getUISkin("circle_grey");
      this.bg.name = "circle_grey";
      addChild(this.bg);
      this.txt_time = createLabel("",-14,22,0,this,"left",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
   }
   
   public function updateState(param1:String) : void
   {
      if(this.bg.name == param1)
      {
         return;
      }
      this.bg.parent && removeChild(this.bg);
      this.bg = UIManager.getUISkin(param1);
      this.bg.name = param1;
      addChild(this.bg);
   }
}

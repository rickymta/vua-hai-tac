package town.mvc.view
{
   import flash.events.TimerEvent;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import game.manager.GlobalDataManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import townManager.TownMonsterManager;
   import util.Globalization;
   
   public class TownPirateArenaMediator extends Mediator
   {
      
      public static const NAME:String = "town.mvc.view.TownPirateArenaMediatro";
      
      private var _delayTimer:Timer;
      
      public function TownPirateArenaMediator()
      {
         super(NAME);
         this._delayTimer = new Timer(TownMonsterManager.PIRATE_ARENA_AUTO_TIME_DELAY);
         this._delayTimer.addEventListener(TimerEvent.TIMER,this.delayHandler);
      }
      
      override public function onRemove() : void
      {
         this._delayTimer.stop();
         this._delayTimer = null;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_POP_PIRATE_ARENA_TIPS,NoticeConst.SC_PIRATE_ARENA_ATTACK_CDFAIL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_POP_PIRATE_ARENA_TIPS:
               this.winStreakTips(_loc2_);
               break;
            case NoticeConst.SC_PIRATE_ARENA_ATTACK_CDFAIL:
               if(!PirateArenaManager.isAutoAttack)
               {
                  return;
               }
               this._delayTimer.start();
         }
      }
      
      private function winStreakTips(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc10_:* = undefined;
         var _loc11_:Object = null;
         var _loc12_:int = 0;
         var _loc13_:XML = null;
         var _loc14_:String = null;
         var _loc2_:TextFormat = TextFormatLib.RED_24;
         var _loc4_:String = "";
         var _loc5_:String = "";
         var _loc9_:int = int(GlobalDataManager.instance.heroInfo.uid);
         for(_loc10_ in param1)
         {
            _loc11_ = param1[_loc10_];
            _loc12_ = int(_loc11_.uid);
            if(_loc12_ == _loc9_ && _loc11_.win_streak > 0 && _loc11_.win_streak < 5)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("groupwar." + String(21 + _loc11_.win_streak)),
                  "textFormat":TextFormatLib.RED_22,
                  "runTime":0.5,
                  "delay":3,
                  "queue":true,
                  "offsetY":-5
               });
            }
            if(_loc11_.win_streak > 4)
            {
               _loc13_ = ActivityManager.getPirateArenaTips(_loc11_.win_streak);
               if(_loc13_)
               {
                  _loc6_ = _loc13_.@color.split(",");
                  _loc7_ = "<font color=\'" + _loc6_[1] + "\'>" + _loc11_.uname + "</font>";
                  _loc4_ = "<font color=\'" + _loc6_[0] + "\'>" + String(_loc13_.@winStreak).replace(/\{0\}/g,_loc7_) + "</font>";
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc4_,
                     "textFormat":_loc2_,
                     "runTime":0.5,
                     "delay":3,
                     "queue":true,
                     "offsetY":-5
                  });
               }
            }
            else
            {
               _loc13_ = ActivityManager.getPirateArenaTips(_loc11_.last_win_steak,true);
               if(_loc13_)
               {
                  _loc6_ = _loc13_.@color.split(",");
                  _loc8_ = "<font color=\'" + _loc6_[1] + "\'>" + _loc11_.uname + "</font>";
                  _loc14_ = _loc10_ == "attack" ? param1["defender"].uname : param1["attack"].uname;
                  _loc7_ = "<font color=\'" + _loc6_[1] + "\'>" + _loc14_ + "</font>";
                  _loc5_ = "<font color=\'" + _loc6_[0] + "\'>" + String(_loc13_.@winStreakEnd).replace(/\{0\}/g,_loc7_).replace(/\{1\}/g,_loc8_).replace(/\{2\}/g,_loc11_.last_win_steak) + "</font>";
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc5_,
                     "textFormat":_loc2_,
                     "runTime":0.5,
                     "delay":3,
                     "queue":true,
                     "offsetY":-5
                  });
               }
            }
         }
      }
      
      private function delayHandler(param1:TimerEvent) : void
      {
         this._delayTimer.stop();
         sendNotification(NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK);
      }
   }
}


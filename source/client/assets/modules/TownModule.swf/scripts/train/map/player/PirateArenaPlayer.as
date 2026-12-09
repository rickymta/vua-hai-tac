package train.map.player
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import train.SceneVars;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class PirateArenaPlayer extends OthRole
   {
      
      private var _hpBar:ProgressBar;
      
      private var _cdText:Label;
      
      private var _cdTimer:CountTimer;
      
      private var _reviveCdTimer:CountTimer;
      
      private var _isShow:Boolean = true;
      
      public function PirateArenaPlayer()
      {
         super();
         this._cdText = new Label("",TextFormatLib.format_verdana_0xff0000_12px);
         this.headTag.addChild(this._cdText);
         this._hpBar = new ProgressBar(UIManager.getUISkin("pro_red_small"),UIManager.getUISkin("pro_bg_small"),80);
         this.addChild(this._hpBar);
         this._cdTimer = new CountTimer();
         this._cdTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this._cdTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountTimerComplete);
         this._reviveCdTimer = new CountTimer();
         this._reviveCdTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onReviveCountTimerHandler);
      }
      
      private function onCountTimerComplete(param1:Event) : void
      {
         this._cdText.visible = false;
         this.isShow = true;
         this.visible = true;
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this._cdText.text = StringUtil.substitute(Globalization.getString("pirateArena.5"),this._cdTimer.nextTimeFormat);
      }
      
      public function isCanAttack() : Boolean
      {
         if(!this.visible)
         {
            return false;
         }
         if(!PirateArenaManager.instance.returnIsOk())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return false;
         }
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         if(SceneVars.me.info.cdEndTime - _loc1_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return false;
         }
         if(SceneVars.me.info.cdReviveTime - _loc1_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return false;
         }
         var _loc2_:Number = info.cdEndTime - _loc1_;
         if(_loc2_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return false;
         }
         var _loc3_:Number = info.cdReviveTime - _loc1_;
         if(_loc3_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return false;
         }
         return true;
      }
      
      override public function mouseClickHandler() : void
      {
         if(PirateArenaManager.isAutoAttack)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.18"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc1_:Boolean = this.isCanAttack();
         if(_loc1_)
         {
            MapLine.instance.targetData = null;
            SceneVars.me.findPirateArenaPlayer(this.info.uid,false,this.tx,this.ty);
         }
      }
      
      override protected function updateNameY(param1:int) : void
      {
         super.updateNameY(param1);
         this._hpBar.y = param1 + 5;
         this._hpBar.x = -20;
         this._cdText.x = -55;
         this._cdText.y = this.headTag.headBmp.y - 18;
      }
      
      public function refHp() : void
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         var _loc2_:Number = info.cdReviveTime - _loc1_;
         this._cdTimer.stop();
         this._reviveCdTimer.stop();
         if(_loc2_ > 0)
         {
            this.visible = false;
            if(_loc2_ > 0)
            {
               this._reviveCdTimer.start(int(_loc2_ / 1000));
            }
         }
         else
         {
            this.visible = true;
            this._hpBar.updateProgressByVal(info.townTeamBossHp,info.townTeamBossMaxHp,true);
            _loc2_ = info.cdEndTime - _loc1_;
            if(_loc2_ > 0)
            {
               this._cdTimer.start(int(_loc2_ / 1000));
               this._cdText.visible = true;
            }
         }
      }
      
      public function onReviveCountTimerHandler(param1:Event) : void
      {
         this._reviveCdTimer.stop();
         this.visible = true;
         info.townTeamBossHp = info.townTeamBossMaxHp;
         info.cdReviveTime = 0;
         this._hpBar.updateProgressByVal(info.townTeamBossHp,info.townTeamBossMaxHp,true);
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Number = info.cdEndTime - _loc2_;
         if(_loc3_ > 0)
         {
            this._cdTimer.start(int(_loc3_ / 1000));
            this._cdText.visible = true;
         }
         else
         {
            this._cdTimer.stop();
            this._cdText.visible = false;
         }
      }
      
      public function isCanAutoAttack() : Boolean
      {
         if(!this.visible)
         {
            return false;
         }
         if(!PirateArenaManager.instance.returnIsOk())
         {
            return false;
         }
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         var _loc2_:Number = info.cdEndTime - _loc1_;
         if(_loc2_ > 0)
         {
            return false;
         }
         var _loc3_:Number = info.cdReviveTime - _loc1_;
         if(_loc3_ > 0)
         {
            return false;
         }
         return true;
      }
      
      public function get isShow() : Boolean
      {
         return this._isShow;
      }
      
      public function set isShow(param1:Boolean) : void
      {
         this._isShow = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._cdTimer && this._cdTimer.stop();
         this._cdTimer = null;
         this._reviveCdTimer && this._reviveCdTimer.stop();
         this._reviveCdTimer = null;
      }
   }
}


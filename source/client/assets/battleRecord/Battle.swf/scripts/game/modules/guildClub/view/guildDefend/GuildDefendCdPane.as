package game.modules.guildClub.view.guildDefend
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.guildClub.mediator.GuildDefendCdMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModulePart;
   import game.mvc.module.ModuleUtil;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GuildDefendCdPane extends ModulePart implements IModulePart
   {
      
      private var _cdLabel:Label;
      
      private var _cdValue:Label;
      
      private var _cdBtn:ImgButton;
      
      private var _curNumValue:Label;
      
      private var _endValueSp:Sprite;
      
      private var _minitues1:UISkin;
      
      private var _minitues2:UISkin;
      
      private var _second1:UISkin;
      
      private var _second2:UISkin;
      
      private var _cdCountTimer:CountTimer;
      
      private var _endCountTimer:CountTimer;
      
      public function GuildDefendCdPane()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("guildDefendBg");
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("guildDefendTitle");
         _loc2_.x = 4;
         _loc2_.y = 4;
         this.addChild(_loc2_);
         this._endValueSp = new Sprite();
         this._endValueSp.x = 180;
         this._endValueSp.y = 6;
         this.addChild(this._endValueSp);
         this._minitues1 = UIManager.getUISkin("guildDefendNum0");
         this._endValueSp.addChild(this._minitues1);
         this._minitues2 = UIManager.getUISkin("guildDefendNum0");
         this._minitues2.x = 20;
         this._endValueSp.addChild(this._minitues2);
         var _loc3_:UISkin = UIManager.getUISkin("guildDefendSign");
         _loc3_.x = 40;
         this._endValueSp.addChild(_loc3_);
         this._second1 = UIManager.getUISkin("guildDefendNum0");
         this._second1.x = 60;
         this._endValueSp.addChild(this._second1);
         this._second2 = UIManager.getUISkin("guildDefendNum0");
         this._second2.x = 80;
         this._endValueSp.addChild(this._second2);
         this._cdLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._cdLabel.width = 200;
         this.addChild(this._cdLabel);
         this._cdValue = new Label("",TextFormatLib.format_0x00A8FF_12px_s);
         this.addChild(this._cdValue);
         this._cdBtn = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         this._cdBtn.y = 38;
         this.addChild(this._cdBtn);
         this._cdBtn.addEventListener(MouseEvent.CLICK,this.clearCdHandler);
         var _loc4_:Label = new Label(Globalization.getString("Globalization.427"),TextFormatLib.format_0x00FF00_12px);
         _loc4_.x = 186;
         _loc4_.y = 35;
         this.addChild(_loc4_);
         this._curNumValue = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._curNumValue.x = 252;
         this._curNumValue.y = 35;
         this.addChild(this._curNumValue);
         this._cdCountTimer = new CountTimer();
         this._cdCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.timerHandler);
         this._cdCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeHandler);
         this._endCountTimer = new CountTimer();
         this._endCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.endTimerHandler);
         this._endCountTimer.showType = CountTimer.showType_minutes_seconds;
         this._endCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.endCompleteHandler);
         AppFacade.instance.registerMediator(new GuildDefendCdMediator(this));
      }
      
      private function endTimerHandler(param1:Event) : void
      {
         var _loc2_:String = this._endCountTimer.nextTimeFormat;
         this._minitues1.bitmapData = AssetManager.getImgData("guildDefendNum" + _loc2_.charAt(0));
         this._minitues2.bitmapData = AssetManager.getImgData("guildDefendNum" + _loc2_.charAt(1));
         this._second1.bitmapData = AssetManager.getImgData("guildDefendNum" + _loc2_.charAt(3));
         this._second2.bitmapData = AssetManager.getImgData("guildDefendNum" + _loc2_.charAt(4));
      }
      
      private function endCompleteHandler(param1:Event) : void
      {
         var _loc3_:Array = null;
         if(GameScene.getCurrentScene() == GameScene.CLUB)
         {
            _loc3_ = [ModuleName.module_TopSpecialButtonModule,ModuleName.module_TaskTrack];
            ModuleUtil.openModules(_loc3_);
         }
         var _loc2_:Array = [ModuleName.GUILD_DEFEND_CD_MODULE,ModuleName.GUILD_DEFEND_RANK_MODULE];
         ModuleUtil.closeModules(_loc2_);
         AppFacade.instance.sendNotification(NoticeConst.SC_GUILD_DEFEND_END);
      }
      
      private function timerHandler(param1:Event) : void
      {
         this._cdValue.text = this._cdCountTimer.nextTimeFormat;
      }
      
      public function completeHandler(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK);
      }
      
      private function clearCdHandler(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var win:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         var gold:int = MainData.getInstance().userData.gold_num;
         var xml:XML = XmlManager.getXml("guildboss").children()[0];
         var baseGold:int = int(xml.@purgeGold);
         var riseGold:int = int(xml.@purgeGoldAdd);
         var num:int = MainData.getInstance().guildData.clearcd_count;
         var needGold:int = baseGold + riseGold * num;
         if(gold < needGold)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.420"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_GUILD_DEFEND_COSTGOLD))
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_CLEAR_CD);
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_GUILD_DEFEND_COSTGOLD,win.cbAlertAgain.isCheck);
               AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            win = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowCdPane") as ConfirmSwitchShowWindow;
            win && (win.cbAlertAgain.isCheck = false);
            win = PopUpCenter.confirmSwitchShowWin(this,"CdPane",StringUtil.substitute(Globalization.getString("Globalization.421"),needGold),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_CLEAR_CD);
            },clickCheckHandler,0,true);
            win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
      }
      
      public function updateCd() : void
      {
         var _loc1_:Number = MainData.getInstance().guildData.fight_cd_time;
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:Number = TimeManager.getDiffTime(_loc2_,_loc1_);
         if(_loc3_ > 0)
         {
            this._cdValue.visible = true;
            this._cdBtn.visible = true;
            this._cdLabel.text = Globalization.getString("Globalization.418");
            this._cdLabel.x = 6;
            this._cdLabel.y = 35;
            this._cdValue.x = 74;
            this._cdValue.y = 35;
            this._cdBtn.x = 142;
            this._cdCountTimer.start(_loc3_ / 1000);
         }
         else
         {
            this._cdBtn.visible = false;
            this._cdValue.visible = false;
            this._cdLabel.text = Globalization.getString("Globalization.417");
            this._cdLabel.x = 6;
            this._cdLabel.y = 35;
         }
      }
      
      public function updateEndTime() : void
      {
         var _loc1_:GuildDefendActi = ActivityManager.getActivityByID(17) as GuildDefendActi;
         if(_loc1_.isActive())
         {
            this._endCountTimer.start(_loc1_.surplusTime());
         }
         else
         {
            this._endCountTimer.stop();
         }
      }
      
      public function updateRound() : void
      {
         this._curNumValue.text = String(MainData.getInstance().guildData.attack_round);
      }
      
      public function updatePos() : void
      {
         this.x = Core.stgW - 282 >> 1;
         this.y = 50;
      }
      
      override public function show(param1:Object) : void
      {
         this.updateEndTime();
         this.updateCd();
         this.updateRound();
         this.updatePos();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(GuildDefendCdMediator.NAME);
         this._cdCountTimer.stop();
         this._cdCountTimer = null;
         this._endCountTimer.stop();
         this._endCountTimer = null;
         super.dispose();
      }
   }
}


package game.modules.activity.view.win.guildBattle
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.activity.mediator.GuildMemberMediator;
   import game.modules.activity.view.mc.guildBattle.GuildPlayerUI;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GuildMemberWin extends PopUpWindow
   {
      
      public static const WIDTH:int = 495;
      
      public static const HEIGHT:int = 485;
      
      public var guildMemberUI:GuildPlayerUI;
      
      public var guildMemberAdjustWin:GuildMemberAdjustWindow;
      
      private var _playerDataArr:Array;
      
      public function GuildMemberWin()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("guildWarMemberTitle").bitmapData);
         this.guildMemberUI = new GuildPlayerUI();
         this.guildMemberUI.x = 2;
         if(this.guildMemberUI.adjustMemberBtn)
         {
            this.guildMemberUI.adjustMemberBtn.addEventListener(MouseEvent.CLICK,this.onClickAdjustBtn);
         }
         pane.addChild(this.guildMemberUI);
         AppFacade.instance.registerMediator(new GuildMemberMediator(this));
      }
      
      private function onClickAdjustBtn(param1:MouseEvent) : void
      {
         var _loc2_:ServiceWarUpdateFightInfoProxy = AppFacade.instance.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
         var _loc3_:int = int(_loc2_.guildWarDistanceFromStartTime()[1]);
         var _loc4_:Array = _loc2_.guildWarCurTimeCanUpdateFightInfo(_loc3_);
         if(_loc4_[0] != 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.47"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(GuildMemberAdjustWindow.NAME))
         {
            PopUpCenter.removePopUp(GuildMemberAdjustWindow.NAME);
         }
         else
         {
            this.guildMemberAdjustWin = new GuildMemberAdjustWindow();
            PopUpCenter.addPopUp(GuildMemberAdjustWindow.NAME,this.guildMemberAdjustWin,true,true);
            this.guildMemberAdjustWin.freshPlayerList(this._playerDataArr);
         }
      }
      
      public function enterSetData(param1:Array) : void
      {
         this._playerDataArr = param1;
         this.guildMemberUI.setPlayerData(param1);
         this.guildMemberUI.setFightCd();
         this.guildMemberUI.updateWinning();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(GuildMemberMediator.NAME);
         super.dispose();
      }
   }
}


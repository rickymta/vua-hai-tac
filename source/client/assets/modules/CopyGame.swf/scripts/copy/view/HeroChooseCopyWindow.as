package copy.view
{
   import copy.commands.CopyReplayListCommand;
   import copy.commands.HeroCopyBattleCommand;
   import copy.commands.OpenMonsterWinCommand;
   import copy.mediator.HeroCopyChooserMediator;
   import copy.proxy.ArmyDataProxy;
   import copy.proxy.HeroCopyChooserProxy;
   import copy.proxy.HeroCopyInfoProxy;
   import copy.proxy.NPCFormationProxy;
   import copy.proxy.UseFormationProxy;
   import copy.proxy.UserDataInCopyProxy;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.formation.commands.FormationCommands;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroChooseCopyWindow extends PopUpWindow
   {
      
      private var _enterBtn:Button;
      
      private var _leaveBtn:Button;
      
      private var _bg:UISkin;
      
      private var _tip:TextField = new TextField();
      
      private var _txtFormat:TextFormat = TextFormatLib.format_0xFFB932_12px;
      
      private var _nameTxtFormat:TextFormat = TextFormatLib.format_0x00FF00_12px;
      
      public function HeroChooseCopyWindow()
      {
         super(396,166);
         isLive = true;
         setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
         this._bg = UIManager.getUISkin("pane_bg_light");
         this._bg.setSize(370,90);
         this._bg.x = 13;
         this._bg.y = 30;
         addChild(this._bg);
         this._tip.x = 50;
         this._tip.y = 50;
         this._tip.width = 300;
         this._tip.multiline = true;
         this._tip.wordWrap = true;
         addChild(this._tip);
         this._enterBtn = new Button(Globalization.getString("heroCopy.4"),this._txtFormat,80,UIManager.getMultiUISkin("button_big"));
         this._enterBtn.x = 100;
         this._enterBtn.y = 125;
         addChild(this._enterBtn);
         this._leaveBtn = new Button(Globalization.getString("heroCopy.5"),this._txtFormat,80,UIManager.getMultiUISkin("button_big"));
         this._leaveBtn.x = 210;
         this._leaveBtn.y = 125;
         addChild(this._leaveBtn);
         this._leaveBtn.addEventListener(MouseEvent.CLICK,this.closeHandler);
         this.regPureMVC();
      }
      
      private function get proxy() : HeroCopyChooserProxy
      {
         return AppFacade.instance.retrieveProxy(HeroCopyChooserProxy.NAME) as HeroCopyChooserProxy;
      }
      
      public function get enterBtn() : Button
      {
         return this._enterBtn;
      }
      
      public function get leaveBtn() : Button
      {
         return this._leaveBtn;
      }
      
      private function closeHandler(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function setTxt(param1:String, param2:String) : void
      {
         this._tip.defaultTextFormat = this._txtFormat;
         this._tip.htmlText = StringUtil.substitute(Globalization.getString("heroCopy.1"),param1,param2);
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new HeroCopyChooserMediator(this));
         _loc1_.registerProxy(new HeroCopyChooserProxy());
         _loc1_.registerProxy(new HeroCopyInfoProxy());
         _loc1_.registerProxy(new ArmyDataProxy());
         _loc1_.registerProxy(new UserDataInCopyProxy());
         _loc1_.registerProxy(new NPCFormationProxy());
         _loc1_.registerProxy(new UseFormationProxy());
         _loc1_.registerCommand(NoticeConst.CS_HERO_COPY_BATTLE,HeroCopyBattleCommand);
         _loc1_.registerCommand(NoticeConst.CS_COPY_REPLAYLIST,CopyReplayListCommand);
         _loc1_.registerCommand(NoticeConst.OPEN_MONSTER_WINDOW,OpenMonsterWinCommand);
         if(!_loc1_.hasCommand(NoticeConst.CS_FORMATION_INCREASELV))
         {
            _loc1_.registerMultiCommand(FormationCommands,NoticeConst.CS_FORMATION_INCREASELV,NoticeConst.CS_FORMATION_USE,NoticeConst.CS_FORMATION_UPDATE,NoticeConst.CS_FORMATION_GETCD_ENDTIME);
         }
      }
      
      private function removePureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.removeMediator(HeroCopyChooserMediator.NAME);
         _loc1_.removeProxy(HeroCopyChooserProxy.NAME);
         _loc1_.removeProxy(HeroCopyInfoProxy.NAME);
         _loc1_.removeProxy(ArmyDataProxy.NAME);
         _loc1_.removeProxy(UserDataInCopyProxy.NAME);
         _loc1_.removeProxy(NPCFormationProxy.NAME);
         _loc1_.removeProxy(UseFormationProxy.NAME);
         _loc1_.removeCommand(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER);
         _loc1_.removeCommand(NoticeConst.CS_COPY_REPLAYLIST);
         _loc1_.removeCommand(NoticeConst.OPEN_MONSTER_WINDOW);
         _loc1_.removeCommand(NoticeConst.CS_HERO_COPY_BATTLE);
         _loc1_.removeMultiCommand(NoticeConst.CS_FORMATION_INCREASELV,NoticeConst.CS_FORMATION_USE,NoticeConst.CS_FORMATION_UPDATE,NoticeConst.CS_FORMATION_GETCD_ENDTIME);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removePureMVC();
      }
   }
}


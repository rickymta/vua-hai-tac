package WorldResBattleList.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CtrlRound extends Sprite
   {
      
      public var round:uint;
      
      public var resId:int;
      
      public var lblResName:Label;
      
      public var lblResLevel:Label;
      
      public var btnEnter:Button;
      
      public var lblWaiting:Label;
      
      public var lblWatchRecord:Label;
      
      public var lblWatchRecordContainer:Sprite;
      
      public var vs1:Sprite;
      
      public var lblVs1LeftLevel:Label;
      
      public var lblVs1RightLevel:Label;
      
      public var lblVs1LeftName:Label;
      
      public var lblVs1RightName:Label;
      
      public var vs1VsIco:UISkin;
      
      public var lblWin:Label;
      
      public var gongFangLeft:UISkin;
      
      public var shouFangLeft:UISkin;
      
      public var gongFangRight:UISkin;
      
      public var shouFangRight:UISkin;
      
      public var vs2:Sprite;
      
      public var lblVs2Level:Label;
      
      public var lblVs2Name:Label;
      
      private var _joinGuildIds:Array;
      
      private var _recordId:int;
      
      public function CtrlRound()
      {
         super();
         this._joinGuildIds = new Array();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.width = 460;
         _loc1_.height = 77;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("goldOre");
         _loc2_.x = 10;
         _loc2_.y = 10;
         addChild(_loc2_);
         this.lblResLevel = new Label("",TextFormatLib.format_0xffb932_14px_verdana);
         this.lblResLevel.x = 75;
         this.lblResLevel.y = 10;
         addChild(this.lblResLevel);
         this.lblResName = new Label("",TextFormatLib.format_0xFFB932_14px);
         this.lblResName.x = 130;
         this.lblResName.y = 10;
         addChild(this.lblResName);
         var _loc3_:UISkin = UIManager.getUISkin("split_line2");
         _loc3_.x = 75;
         _loc3_.y = 30;
         _loc3_.width = 290;
         addChild(_loc3_);
         this.btnEnter = new Button(Globalization.getString("worldResBattle.6"),null,75);
         this.btnEnter.x = 375;
         this.btnEnter.y = 15;
         addChild(this.btnEnter);
         this.lblWaiting = new Label(Globalization.getString("worldResBattle.7"),TextFormatLib.format_0xa5a5a5_12px);
         this.lblWaiting.x = 385;
         this.lblWaiting.y = 21;
         addChild(this.lblWaiting);
         this.lblWatchRecord = new Label(Globalization.getString("worldResBattle.8"),TextFormatLib.format_0x00FF00_12px);
         this.lblWatchRecordContainer = new Sprite();
         this.lblWatchRecordContainer.x = 385;
         this.lblWatchRecordContainer.y = 21;
         this.lblWatchRecordContainer.addChild(this.lblWatchRecord);
         this.lblWatchRecordContainer.useHandCursor = true;
         this.lblWatchRecordContainer.buttonMode = true;
         this.lblWatchRecordContainer.addEventListener(MouseEvent.CLICK,this.onClick);
         var _loc4_:Sprite = new Sprite();
         _loc4_.graphics.beginFill(16711680,0);
         _loc4_.graphics.drawRect(0,0,this.lblWatchRecordContainer.width,this.lblWatchRecordContainer.height);
         _loc4_.graphics.endFill();
         _loc4_.useHandCursor = true;
         _loc4_.buttonMode = true;
         this.lblWatchRecordContainer.addChild(_loc4_);
         addChild(this.lblWatchRecordContainer);
         this.vs1 = new Sprite();
         this.vs2 = new Sprite();
         this.addVs1();
         this.addVs2();
         this.vs1.x = this.vs2.x = 62;
         this.vs1.y = this.vs2.y = 45;
         addChild(this.vs1);
         addChild(this.vs2);
         this.hideAllStateChangeAbleUI();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_TEAM_WAR_RECORD,this.recordId);
      }
      
      public function hideEnterWaitWatch() : void
      {
         this.btnEnter.visible = false;
         this.lblWaiting.visible = false;
         this.lblWatchRecordContainer.visible = false;
      }
      
      public function hideVsUI() : void
      {
         this.vs1.visible = this.vs2.visible = false;
      }
      
      public function hideWinVsIcon() : void
      {
         this.lblWin.visible = this.vs1VsIco.visible = false;
      }
      
      public function hideAllStateChangeAbleUI() : void
      {
         this.hideWinVsIcon();
         this.hideVsUI();
         this.hideEnterWaitWatch();
      }
      
      private function addVs1() : void
      {
         this.gongFangLeft = UIManager.getUISkin("gongFang");
         this.shouFangLeft = UIManager.getUISkin("shouFang");
         this.vs1.addChild(this.gongFangLeft);
         this.vs1.addChild(this.shouFangLeft);
         this.lblVs1LeftLevel = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblVs1LeftLevel.x = 32;
         this.vs1.addChild(this.lblVs1LeftLevel);
         this.lblVs1LeftName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblVs1LeftName.x = 80;
         this.vs1.addChild(this.lblVs1LeftName);
         this.vs1VsIco = UIManager.getUISkin("VS25X16");
         this.vs1VsIco.x = 180;
         this.vs1.addChild(this.vs1VsIco);
         this.gongFangRight = UIManager.getUISkin("gongFang");
         this.shouFangRight = UIManager.getUISkin("shouFang");
         this.shouFangRight.x = this.gongFangRight.x = 210;
         this.vs1.addChild(this.gongFangRight);
         this.vs1.addChild(this.shouFangRight);
         this.lblVs1RightLevel = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblVs1RightLevel.x = 242;
         this.vs1.addChild(this.lblVs1RightLevel);
         this.lblVs1RightName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblVs1RightName.x = 290;
         this.vs1.addChild(this.lblVs1RightName);
         this.lblWin = new Label(Globalization.getString("worldResBattle.9"));
         this.lblWin.x = 180;
         this.vs1.addChild(this.lblWin);
      }
      
      private function addVs2() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("shouFang");
         this.vs2.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("worldResBattle.10"),TextFormatLib.format_0xffb932_12px);
         _loc2_.x = 32;
         this.vs2.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("VS25X16");
         _loc3_.x = 135;
         this.vs2.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("gongFang");
         _loc4_.x = 165;
         this.vs2.addChild(_loc4_);
         this.lblVs2Level = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblVs2Level.x = 197;
         this.vs2.addChild(this.lblVs2Level);
         this.lblVs2Name = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblVs2Name.x = 245;
         this.vs2.addChild(this.lblVs2Name);
      }
      
      public function get joinGuildIds() : Array
      {
         return this._joinGuildIds;
      }
      
      public function setJoinGuildIds(... rest) : void
      {
         var _loc2_:int = 0;
         this._joinGuildIds.splice(0,this._joinGuildIds.length);
         for each(_loc2_ in rest)
         {
            this._joinGuildIds.push(_loc2_);
         }
      }
      
      public function get recordId() : int
      {
         return this._recordId;
      }
      
      public function set recordId(param1:int) : void
      {
         this._recordId = param1;
      }
   }
}


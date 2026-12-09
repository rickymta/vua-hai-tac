package treasure.ui
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class TreasureRetureSceneUI extends Sprite
   {
      
      public var lblCanRobTimes:Label;
      
      public var lblNpcRobTimes:Label;
      
      public var lblNextRobTime:Label;
      
      public var lblCanHuntTimes:Label;
      
      public var lblRetureTime:Label;
      
      public var btnImmediatelyRob:Button;
      
      public var btnImmediatelyArrived:Button;
      
      public var btnHunt:Button;
      
      public var btnHideBoat:Button;
      
      public var btnShowBoat:Button;
      
      public var btnLeave:Button;
      
      public var oceanUpLayer:Sprite;
      
      public var ocean:Sprite;
      
      public var oceanDownLayer:Sprite;
      
      public var robMsgContainer:Sprite;
      
      public var npcBackContent:Sprite;
      
      public var npc_text:Label;
      
      public var bg_npc:UISkin;
      
      public var txtMsg:TextField;
      
      public var sp:ScrollPane;
      
      public var ctrlRobTip:CtrlRobTip;
      
      public var npcRobTip:NpcRobTip;
      
      public var blackBoatTip:BlackBoatRobTip;
      
      public var treasureHuntCartoon:MovieClip;
      
      public var treasureCartoon:MovieClip;
      
      private var bg_v4:UISkin;
      
      public var btnExchange:Button;
      
      public var btn_bag:Button;
      
      public var btn_treasureShip:Button;
      
      public var blackCartoon:MovieClip;
      
      public function TreasureRetureSceneUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("treasureBg");
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("treasureTitle");
         _loc2_.x = 30;
         _loc2_.y = 20;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("bg_v3");
         _loc3_.y = 125;
         _loc3_.width = 165;
         _loc3_.height = 110;
         this.addChild(_loc3_);
         this.lblCanRobTimes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblNpcRobTimes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblNextRobTime = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblCanHuntTimes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblRetureTime = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblCanRobTimes.x = this.lblNextRobTime.x = this.lblCanHuntTimes.x = this.lblRetureTime.x = this.lblNpcRobTimes.x = 5;
         this.lblCanRobTimes.y = _loc3_.y + 5;
         this.lblNpcRobTimes.y = _loc3_.y + 30;
         this.lblNextRobTime.y = this.lblNpcRobTimes.y + 25;
         this.lblCanHuntTimes.y = this.lblNextRobTime.y + 25;
         this.lblRetureTime.y = this.lblCanHuntTimes.y + 25;
         this.btnImmediatelyRob = new Button("",null,120,UIManager.getMultiUISkin("btn_CD"));
         this.btnImmediatelyArrived = new Button("",null,120,UIManager.getMultiUISkin("btn_CD"));
         this.btnImmediatelyRob.x = 143;
         this.btnImmediatelyRob.y = _loc3_.y + 57;
         this.btnImmediatelyArrived.x = 143;
         this.btnImmediatelyArrived.y = _loc3_.y + 107;
         addChild(this.lblCanRobTimes);
         addChild(this.lblNpcRobTimes);
         addChild(this.lblNextRobTime);
         addChild(this.lblCanHuntTimes);
         addChild(this.lblRetureTime);
         addChild(this.btnImmediatelyRob);
         addChild(this.btnImmediatelyArrived);
         this.btn_bag = new Button("",null,120,UIManager.getMultiUISkin("bag"));
         this.btnExchange = new Button("",null,120,UIManager.getMultiUISkin("treasureExchange"));
         this.btnHunt = new Button("",null,120,UIManager.getMultiUISkin("goTreasure"));
         this.btnHideBoat = new Button("",null,120,UIManager.getMultiUISkin("treasureHide"));
         this.btnShowBoat = new Button("",null,120,UIManager.getMultiUISkin("treasureShow"));
         this.btnLeave = new Button("",null,120,UIManager.getMultiUISkin("exitArenaBtn"));
         this.btn_treasureShip = new Button("",null,120,UIManager.getMultiUISkin("tresasreShip"));
         this.btnLeave.x = Core.stgW - 15 - this.btnLeave.width;
         this.btnShowBoat.x = this.btnHideBoat.x = this.btnLeave.x - 15 - this.btnHideBoat.width;
         this.btnExchange.x = this.btnHideBoat.x - 15 - this.btnExchange.width;
         this.btn_bag.x = this.btnExchange.x - 15 - this.btn_bag.width;
         this.btnHunt.x = this.btn_bag.x - 15 - this.btnHunt.width;
         this.btn_treasureShip.x = this.btnHunt.x - 15 - this.btn_treasureShip.width;
         this.btnExchange.y = this.btnHunt.y = 1;
         this.btnShowBoat.y = this.btnHideBoat.y = 5;
         this.btnLeave.y = 7;
         this.btn_bag.y = 10;
         this.btn_treasureShip.y = this.btnHunt.y;
         this.btnHideBoat.setToolTip(Globalization.getString("Treasurehidetips.1"));
         this.btnShowBoat.setToolTip(Globalization.getString("Treasurehidetips.2"));
         addChild(this.btnHunt);
         addChild(this.btnHideBoat);
         addChild(this.btnShowBoat);
         addChild(this.btnLeave);
         addChild(this.btnExchange);
         addChild(this.btn_bag);
         addChild(this.btn_treasureShip);
         this.oceanDownLayer = new Sprite();
         addChild(this.oceanDownLayer);
         this.ocean = new Sprite();
         this.ocean.x = 140;
         this.ocean.y = 225;
         addChild(this.ocean);
         this.oceanUpLayer = new Sprite();
         addChild(this.oceanUpLayer);
         this.robMsgContainer = new Sprite();
         this.bg_v4 = UIManager.getUISkin("bg_v4");
         this.bg_v4.width = 430;
         this.bg_v4.height = 150;
         this.robMsgContainer.addChild(this.bg_v4);
         var _loc4_:UISkin = UIManager.getUISkin("treasureRobMsg");
         _loc4_.x = 10;
         _loc4_.y = 5;
         this.robMsgContainer.addChild(_loc4_);
         this.sp = new ScrollPane(420,110);
         this.sp.x = 8;
         this.sp.y = 30;
         this.robMsgContainer.y = 85;
         this.robMsgContainer.addChild(this.sp);
         this.txtMsg = new TextField();
         this.txtMsg.autoSize = TextFieldAutoSize.NONE;
         this.txtMsg.wordWrap = true;
         this.txtMsg.multiline = true;
         this.txtMsg.width = 420;
         this.sp.addToPane(this.txtMsg);
         addChild(this.robMsgContainer);
         this.ctrlRobTip = new CtrlRobTip();
         this.ctrlRobTip.visible = false;
         addChild(this.ctrlRobTip);
         this.npcRobTip = new NpcRobTip();
         this.npcRobTip.visible = false;
         addChild(this.npcRobTip);
         this.blackBoatTip = new BlackBoatRobTip();
         this.blackBoatTip.visible = false;
         addChild(this.blackBoatTip);
         this.setAlignRightUIPos();
         this.treasureHuntCartoon = Core.dataLib.getObject(UrlManager.getTreasureHuntCartoon()) as MovieClip;
         this.treasureHuntCartoon.visible = false;
         this.treasureHuntCartoon.stop();
         addChild(this.treasureHuntCartoon);
         this.treasureCartoon = AssetManager.getMc("TreasureNpc");
         this.treasureCartoon.visible = false;
         this.treasureCartoon.x = (Core.stgW - this.treasureCartoon.width / 2 >> 1) + 75;
         this.treasureCartoon.y = 100;
         this.treasureCartoon.stop();
         addChild(this.treasureCartoon);
         this.blackCartoon = AssetManager.getMc("BlackBoatNpcTip");
         this.blackCartoon.visible = false;
         this.blackCartoon.x = (Core.stgW - this.treasureCartoon.width / 2 >> 1) + 75;
         this.blackCartoon.y = 175;
         this.blackCartoon.stop();
         addChild(this.blackCartoon);
      }
      
      public function setAlignRightUIPos() : void
      {
         this.robMsgContainer.x = Core.stgW - this.robMsgContainer.width;
         this.btnLeave.x = Core.stgW - 15 - this.btnLeave.width;
         this.btnShowBoat.x = this.btnHideBoat.x = this.btnLeave.x - 15 - this.btnHideBoat.width;
         this.btnExchange.x = this.btnHideBoat.x - 15 - this.btnExchange.width;
         this.btn_bag.x = this.btnExchange.x - 15 - this.btn_bag.width;
         this.btnHunt.x = this.btn_bag.x - 15 - this.btnHunt.width;
         this.btn_treasureShip.x = this.btnHunt.x - 15 - this.btn_treasureShip.width;
      }
   }
}


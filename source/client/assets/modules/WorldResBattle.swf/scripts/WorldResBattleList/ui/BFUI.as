package WorldResBattleList.ui
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.xmlParsers.worldRes.WorldResConfigManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BFUI extends Sprite
   {
      
      public var btnExperienceInspire:Button = null;
      
      public var btnGoldInspire:Button = null;
      
      public var btnGoldOpenFlag:Button = null;
      
      public var btnJoinChallenge:Button;
      
      public var btnViewChallengeDetail:Button;
      
      public var flagMarkMap:Object = null;
      
      private const STAGEWIDTH:int = 1260;
      
      private const STAGEHEIGHT:int = 660;
      
      public var lblLeftGuildLevel:Label;
      
      public var lblLeftGuildName:Label;
      
      public var lblLeftPeopleNum:Label;
      
      public var lblRightGuildLevel:Label;
      
      public var lblRightGuildName:Label;
      
      public var lblRightPeopleNum:Label;
      
      public var lblAt:Label;
      
      public var lblAtAdd:Label;
      
      public var lblDt:Label;
      
      public var lblDtAdd:Label;
      
      public var lblInspireCd:Label;
      
      public var lblInspireCdTime:Label;
      
      public var lblBattleCountDown:Label;
      
      public var lblChallengeCountDown:Label;
      
      public var btnLeftFlower:Button;
      
      public var btnLeftEgg:Button;
      
      public var btnRightFlower:Button;
      
      public var btnRightEgg:Button;
      
      public var lblLeftFlower:Label;
      
      public var lblLeftEgg:Label;
      
      public var lblRightFlower:Label;
      
      public var lblRightEgg:Label;
      
      private var lblLeftGuildLevel2:Label;
      
      private var lblLeftGuildName2:Label;
      
      private var lblRightGuildLevel2:Label;
      
      private var lblRightGuildName2:Label;
      
      public var btnExit:Button;
      
      public var btnPartner:Button;
      
      public var btnFormation:Button;
      
      public var arrowbossContainer:UISprite;
      
      public var battleFieldShieldContainer:UISprite;
      
      private var brave:UISkin;
      
      private var sword:UISkin;
      
      private var fightAgain:UISkin;
      
      private var wall:UISkin;
      
      private var _filters:Array = [FilterLib.enbaleFilter];
      
      private var boatRowBoatNums:Array = [1,3,4,4,5,7,12,14];
      
      public var boatPutOrder:Array = [36,24,37,17,25,38,12,18,26,39,8,13,19,27,40,4,9,14,20,28,41,1,5,10,15,21,29,42,0,2,6,11,16,22,30,43,3,7,16,23,31,32,33,34,35,44,45,46,47,48,49];
      
      private var firstLeftBoatPos:Point = new Point(28,141);
      
      private var sh:int = 20;
      
      private var sv:int = 10;
      
      private var leftBoatContainer:Sprite;
      
      public var ctrlLeftBoats:Vector.<CtrlLeftBoat> = new Vector.<CtrlLeftBoat>();
      
      private var firstRightBoatPos:Point = new Point(1168,456);
      
      private var rightBoatContainer:Sprite;
      
      public var ctrlRightBoats:Vector.<CtrlRightBoat> = new Vector.<CtrlRightBoat>();
      
      public function BFUI()
      {
         super();
         var _loc1_:Bitmap = Core.dataLib.getImg("bitmaps/worldResBattle/battleField.jpg");
         addChild(_loc1_);
         this.leftBoatContainer = new Sprite();
         addChild(this.leftBoatContainer);
         this.addAllLeftBoats();
         this.rightBoatContainer = new Sprite();
         addChild(this.rightBoatContainer);
         this.addAllRightBoats();
         var _loc2_:Bitmap = Core.dataLib.getImg("bitmaps/worldResBattle/battleFieldCloud.jpg");
         addChild(_loc2_);
         this.btnExit = new Button("",null,120,UIManager.getMultiUISkin("exitArenaBtn"));
         this.btnPartner = new Button("",null,120,UIManager.getMultiUISkin("partner"));
         this.btnFormation = new Button("",null,120,UIManager.getMultiUISkin("formation"));
         this.btnExit.x = Core.stgW - 30 - this.btnExit.width;
         this.btnExit.y = Core.stgH - 15 - this.btnExit.height;
         addChild(this.btnExit);
         this.btnPartner.x = this.btnExit.x - 30 - this.btnPartner.width;
         this.btnPartner.y = this.btnExit.y;
         addChild(this.btnPartner);
         this.btnFormation.x = this.btnPartner.x - 30 - this.btnFormation.width;
         this.btnFormation.y = this.btnExit.y - 7;
         addChild(this.btnFormation);
         var _loc3_:UISkin = UIManager.getUISkin("battleFieldVS");
         _loc3_.x = 369;
         addChild(_loc3_);
         this.lblLeftGuildLevel = new Label("",TextFormatLib.format_0xFFEEC6_12px_verdana);
         this.lblLeftGuildLevel.x = 382;
         this.lblLeftGuildLevel.y = 7;
         addChild(this.lblLeftGuildLevel);
         this.lblLeftGuildName = new Label("",TextFormatLib.format_0xFFEEC6_12px);
         this.lblLeftGuildName.x = 435;
         this.lblLeftGuildName.y = 7;
         addChild(this.lblLeftGuildName);
         this.lblLeftPeopleNum = new Label("",TextFormatLib.format_0xFFEEC6_12px_verdana);
         this.lblLeftPeopleNum.x = 520;
         this.lblLeftPeopleNum.y = 7;
         addChild(this.lblLeftPeopleNum);
         this.lblRightGuildLevel = new Label("",TextFormatLib.format_0xFFEEC6_12px_verdana);
         this.lblRightGuildLevel.x = 694;
         this.lblRightGuildLevel.y = 7;
         addChild(this.lblRightGuildLevel);
         this.lblRightGuildName = new Label("",TextFormatLib.format_0xFFEEC6_12px);
         this.lblRightGuildName.x = 740;
         this.lblRightGuildName.y = 7;
         addChild(this.lblRightGuildName);
         this.lblRightPeopleNum = new Label("",TextFormatLib.format_0xFFEEC6_12px_verdana);
         this.lblRightPeopleNum.x = 830;
         this.lblRightPeopleNum.y = 7;
         addChild(this.lblRightPeopleNum);
         var _loc4_:UISkin = UIManager.getUISkin("bg_v1");
         _loc4_.width = 225;
         _loc4_.y = 100;
         addChild(_loc4_);
         var _loc5_:Sprite = new Sprite();
         _loc5_.y = 100;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("arrowboss");
         this.arrowbossContainer = new UISprite();
         this.arrowbossContainer.x = 5;
         this.arrowbossContainer.y = 5;
         this.arrowbossContainer.addChild(_loc6_);
         _loc5_.addChild(this.arrowbossContainer);
         var _loc7_:UISkin = UIManager.getUISkin("battleFieldShield");
         this.battleFieldShieldContainer = new UISprite();
         this.battleFieldShieldContainer.x = 90;
         this.battleFieldShieldContainer.y = 5;
         this.battleFieldShieldContainer.addChild(_loc7_);
         _loc5_.addChild(this.battleFieldShieldContainer);
         this.lblAt = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblAt.x = 30;
         this.lblAt.y = 10;
         _loc5_.addChild(this.lblAt);
         this.lblAtAdd = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblAtAdd.x = 48;
         this.lblAtAdd.y = 10;
         this.lblDt = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblDt.x = 110;
         this.lblDt.y = 10;
         _loc5_.addChild(this.lblDt);
         this.lblDtAdd = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblDtAdd.x = 128;
         this.lblDtAdd.y = 10;
         var _loc8_:UISkin = UIManager.getUISkin("split_line2");
         _loc8_.width = 215;
         _loc8_.y = 26;
         _loc5_.addChild(_loc8_);
         var _loc9_:UISprite = new UISprite();
         _loc9_.setToolTip(WorldResConfigManager.warFlagInfoArray[3].des);
         _loc9_.x = 10;
         _loc9_.y = 30;
         this.brave = UIManager.getUISkin("brave");
         _loc9_.addChild(this.brave);
         _loc5_.addChild(_loc9_);
         var _loc10_:UISprite = new UISprite();
         _loc10_.setToolTip(WorldResConfigManager.warFlagInfoArray[1].des);
         _loc10_.x = 60;
         _loc10_.y = 30;
         this.sword = UIManager.getUISkin("sword");
         _loc10_.addChild(this.sword);
         _loc5_.addChild(_loc10_);
         var _loc11_:UISprite = new UISprite();
         _loc11_.setToolTip(WorldResConfigManager.warFlagInfoArray[0].des);
         _loc11_.x = 110;
         _loc11_.y = 30;
         this.fightAgain = UIManager.getUISkin("fightAgain");
         _loc11_.addChild(this.fightAgain);
         _loc5_.addChild(_loc11_);
         var _loc12_:UISprite = new UISprite();
         _loc12_.setToolTip(WorldResConfigManager.warFlagInfoArray[2].des);
         _loc12_.x = 160;
         _loc12_.y = 30;
         this.wall = UIManager.getUISkin("wall");
         _loc12_.addChild(this.wall);
         _loc5_.addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("split_line2");
         _loc13_.width = 215;
         _loc13_.y = 81;
         _loc5_.addChild(_loc13_);
         this.btnExperienceInspire = new Button("",null,120,UIManager.getMultiUISkin("btnExpInspire"));
         this.btnExperienceInspire.x = 15;
         this.btnExperienceInspire.y = 95;
         _loc5_.addChild(this.btnExperienceInspire);
         this.btnGoldInspire = new Button("",null,120,UIManager.getMultiUISkin("btnGoldInspire"));
         this.btnGoldInspire.x = 80;
         this.btnGoldInspire.y = 95;
         this.btnGoldInspire.setToolTip(StringUtil.substitute(Globalization.getString("worldResBattle.11"),WorldResConfigManager.inspireCostGold));
         _loc5_.addChild(this.btnGoldInspire);
         this.btnGoldOpenFlag = new Button("",null,120,UIManager.getMultiUISkin("openFlag"));
         this.btnGoldOpenFlag.x = 145;
         this.btnGoldOpenFlag.y = 95;
         this.btnGoldOpenFlag.setToolTip(Globalization.getString("worldResBattle.51"));
         _loc5_.addChild(this.btnGoldOpenFlag);
         this.lblInspireCd = new Label(Globalization.getString("worldResBattle.12"),TextFormatLib.format_0xffb932_12px);
         this.lblInspireCd.x = 40;
         this.lblInspireCd.y = 150;
         this.lblInspireCd.visible = false;
         _loc5_.addChild(this.lblInspireCd);
         this.lblInspireCdTime = new Label("",TextFormatLib.format_0x00a8ff_12px);
         this.lblInspireCdTime.x = 110;
         this.lblInspireCdTime.y = 150;
         _loc5_.addChild(this.lblInspireCdTime);
         var _loc14_:UISkin = UIManager.getUISkin("bg_v2");
         _loc14_.width = 345;
         _loc14_.x = 460;
         _loc14_.y = 50;
         addChild(_loc14_);
         var _loc15_:Sprite = new Sprite();
         _loc15_.x = 459;
         _loc15_.y = 50;
         addChild(_loc15_);
         var _loc16_:Label = new Label(Globalization.getString("worldResBattle.13"),TextFormatLib.format_0xffb932_12px);
         _loc16_.x = 105;
         _loc15_.addChild(_loc16_);
         var _loc17_:Label = new Label(Globalization.getString("worldResBattle.14"),TextFormatLib.format_0xffb932_12px);
         _loc17_.x = 81;
         _loc17_.y = 17;
         _loc15_.addChild(_loc17_);
         this.lblBattleCountDown = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblBattleCountDown.x = 175;
         _loc15_.addChild(this.lblBattleCountDown);
         this.lblChallengeCountDown = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblChallengeCountDown.x = 175;
         this.lblChallengeCountDown.y = 17;
         _loc15_.addChild(this.lblChallengeCountDown);
         this.btnLeftFlower = new Button("",null,120,UIManager.getMultiUISkin("btnThrowFlower"));
         this.btnLeftEgg = new Button("",null,120,UIManager.getMultiUISkin("btnThrowEgg"));
         this.btnRightFlower = new Button("",null,120,UIManager.getMultiUISkin("btnThrowFlower"));
         this.btnRightEgg = new Button("",null,120,UIManager.getMultiUISkin("btnThrowEgg"));
         this.btnLeftFlower.x = 10;
         this.btnLeftEgg.x = 75;
         this.btnRightFlower.x = 215;
         this.btnRightEgg.x = 280;
         this.btnLeftFlower.y = this.btnLeftEgg.y = this.btnRightFlower.y = this.btnRightEgg.y = 50;
         _loc15_.addChild(this.btnLeftFlower);
         _loc15_.addChild(this.btnLeftEgg);
         _loc15_.addChild(this.btnRightFlower);
         _loc15_.addChild(this.btnRightEgg);
         this.lblLeftFlower = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblLeftEgg = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblRightFlower = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblRightEgg = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblLeftFlower.y = this.lblLeftEgg.y = this.lblRightFlower.y = this.lblRightEgg.y = 55;
         this.lblLeftFlower.x = 45;
         this.lblLeftEgg.x = 105;
         this.lblRightFlower.x = 245;
         this.lblRightEgg.x = 310;
         _loc15_.addChild(this.lblLeftFlower);
         _loc15_.addChild(this.lblLeftEgg);
         _loc15_.addChild(this.lblRightFlower);
         _loc15_.addChild(this.lblRightEgg);
         var _loc18_:UISkin = UIManager.getUISkin("vs38X24");
         _loc18_.x = 155;
         _loc18_.y = 60;
         _loc15_.addChild(_loc18_);
         this.lblLeftGuildLevel2 = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblLeftGuildName2 = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblRightGuildLevel2 = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblRightGuildName2 = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblLeftGuildLevel2.x = 10;
         this.lblLeftGuildName2.x = 55;
         this.lblRightGuildLevel2.x = 195;
         this.lblRightGuildName2.x = 240;
         this.lblLeftGuildLevel2.y = this.lblLeftGuildName2.y = this.lblRightGuildLevel2.y = this.lblRightGuildName2.y = 80;
         this.btnJoinChallenge = new Button(Globalization.getString("worldResBattle.15"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnJoinChallenge.setTextOffset(0,-2);
         this.btnViewChallengeDetail = new Button(Globalization.getString("worldResBattle.16"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnViewChallengeDetail.setTextOffset(0,-2);
         this.btnJoinChallenge.x = 589;
         this.btnJoinChallenge.y = 165;
         this.btnViewChallengeDetail.x = 589;
         this.btnViewChallengeDetail.y = 195;
         addChild(this.btnJoinChallenge);
         addChild(this.btnViewChallengeDetail);
         this.hideAllFlagBgLight();
         this.flagMarkMap = {
            1:this.fightAgain,
            2:this.sword,
            3:this.wall,
            4:this.brave
         };
         var _loc19_:Sprite = new Sprite();
         _loc19_.graphics.beginFill(16773120,0);
         _loc19_.graphics.drawRect(0,0,369,70);
         _loc19_.graphics.endFill();
         _loc19_.x = 465;
         _loc19_.y = 95;
         addChild(_loc19_);
      }
      
      public function hideAllFlagBgLight() : void
      {
         this.brave.filters = this.sword.filters = this.fightAgain.filters = this.wall.filters = this._filters;
      }
      
      public function set guildLevelLeft(param1:int) : void
      {
         this.lblLeftGuildLevel2.text = this.lblLeftGuildLevel.text = "Lv." + param1;
      }
      
      public function set guildLevelRight(param1:int) : void
      {
         this.lblRightGuildLevel2.text = this.lblRightGuildLevel.text = "Lv." + param1;
      }
      
      private function addAllLeftBoats() : void
      {
         var _loc2_:int = 0;
         var _loc3_:CtrlLeftBoat = null;
         var _loc5_:int = 0;
         var _loc1_:int = int(this.boatRowBoatNums.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc1_)
         {
            _loc2_ = int(this.boatRowBoatNums[_loc4_]);
            _loc5_ = 0;
            while(_loc5_ < _loc2_)
            {
               _loc3_ = new CtrlLeftBoat();
               _loc3_.x = this.firstLeftBoatPos.x + (this.sh + 50) * _loc5_;
               _loc3_.y = this.firstLeftBoatPos.y + (this.sv + 50) * _loc4_;
               _loc3_.visible = true;
               this.leftBoatContainer.addChild(_loc3_);
               this.ctrlLeftBoats.push(_loc3_);
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      private function addAllRightBoats() : void
      {
         var _loc2_:int = 0;
         var _loc3_:CtrlRightBoat = null;
         var _loc5_:int = 0;
         var _loc1_:int = int(this.boatRowBoatNums.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc1_)
         {
            _loc2_ = int(this.boatRowBoatNums[_loc4_]);
            _loc5_ = 0;
            while(_loc5_ < _loc2_)
            {
               _loc3_ = new CtrlRightBoat();
               _loc3_.x = this.firstRightBoatPos.x - (this.sh + 50) * _loc5_;
               _loc3_.y = this.firstRightBoatPos.y - (this.sv + 50) * _loc4_;
               _loc3_.visible = false;
               this.rightBoatContainer.addChild(_loc3_);
               this.ctrlRightBoats.push(_loc3_);
               _loc5_++;
            }
            _loc4_++;
         }
      }
   }
}


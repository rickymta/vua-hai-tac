package team.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class TeamUI extends Sprite
   {
      
      public var btnDismiss:Button = null;
      
      public var btnKickOut:Button = null;
      
      public var btnStart:Button = null;
      
      public var btnQuit:Button = null;
      
      public var btnCreat:Button = null;
      
      public var btnCreatRobot:Button = null;
      
      public var lblResidue:Label;
      
      public var jinrishengyuzuduicishu:Label;
      
      public var dayAdd:Label;
      
      private var _teamListContainer:Sprite;
      
      public var pageNav:PageNavigator;
      
      public var ctrlTeams:Array;
      
      public var ckbAutoStartPrev:CheckBox;
      
      public var ckbAutoStartSet:CheckBox;
      
      public var ckbAutoStartShow:CheckBox;
      
      public var memberListContainer:Sprite;
      
      public var cbLimit:ComboBox;
      
      public var lblLimit:Label;
      
      public var lblTempMemberNum:Label;
      
      public var dangqianduiwurenwu:Label;
      
      public var lblMaxMemberNum:Label;
      
      public var btnShout:Button;
      
      public var ctrlMembers:Vector.<CtrlMember>;
      
      public var btnInvitFriends:Button;
      
      private var copyInfoContainer:Sprite;
      
      public var ctcArmyName:CtrlTitleContainer;
      
      public var ctcArmyLevel:CtrlTitleContainer;
      
      public var ctcArmyNum:CtrlTitleContainer;
      
      public var ctcMaxWin:CtrlTitleContainer;
      
      public var ctcMemberNum:CtrlTitleContainer;
      
      public var slotTemp1:SlotTemplete;
      
      public var slotTemp2:SlotTemplete;
      
      public var slotTemp3:SlotTemplete;
      
      public var arrowLeft:ImgButton;
      
      public var arrowRight:ImgButton;
      
      public var slot1:Slot;
      
      public var slot2:Slot;
      
      public var slot3:Slot;
      
      public var slots:Array = new Array();
      
      public var slotTemps:Array = new Array();
      
      public var lblJingYan:Label;
      
      public var lblYueLi:Label;
      
      public var btnReturn:Button;
      
      public var infoLb:Label;
      
      public var perDay:Label;
      
      public var time_1:Label;
      
      public var time_2:Label;
      
      public var fightForceIcon:UISkin;
      
      public function TeamUI()
      {
         super();
         this.addCopyInfoUI();
         this.addTeamList();
         this.addMemberList();
         this.jinrishengyuzuduicishu = new Label(Globalization.getString("teamModule.47"),TextFormatLib.format_0xFFB932_14px_songti);
         this.jinrishengyuzuduicishu.x = 270;
         this.jinrishengyuzuduicishu.y = 415;
         addChild(this.jinrishengyuzuduicishu);
         this.dayAdd = addChild(new Label("",TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.dayAdd.x = 557;
         this.dayAdd.y = 415;
         this.lblResidue = new Label("",TextFormatLib.format_verdana_0x00a8ff_14px);
         this.lblResidue.x = 395;
         this.lblResidue.y = 415;
         addChild(this.lblResidue);
      }
      
      private function addTeamList() : void
      {
         var _loc1_:CtrlTeam = null;
         this.ctrlTeams = new Array();
         this._teamListContainer = new Sprite();
         this._teamListContainer.x = 215;
         this._teamListContainer.y = 34;
         this._teamListContainer.addChild(new CtrlPaneBg(240,375,Globalization.getString("teamModule.8")));
         var _loc2_:uint = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new CtrlTeam();
            _loc1_.visible = false;
            _loc1_.x = 10;
            _loc1_.y = 30 + _loc2_ * (_loc1_.height + 10);
            this._teamListContainer.addChild(_loc1_);
            this.ctrlTeams.push(_loc1_);
            _loc2_++;
         }
         this.btnDismiss = new Button(Globalization.getString("teamModule.9"),null,54,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnDismiss.x = 10;
         this.btnDismiss.y = 340;
         this.btnDismiss.setTextOffset(0,-1);
         this._teamListContainer.addChild(this.btnDismiss);
         this.pageNav = new PageNavigator();
         this.pageNav.x = 125;
         this.pageNav.y = 340;
         this._teamListContainer.addChild(this.pageNav);
         this.btnReturn = new Button(Globalization.getString("teamModule.10"),null,54,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnReturn.x = 68;
         this.btnReturn.y = 340;
         this.btnReturn.setTextOffset(0,-1);
         this._teamListContainer.addChild(this.btnReturn);
         addChild(this._teamListContainer);
      }
      
      private function addMemberList() : void
      {
         var _loc1_:CtrlMember = null;
         this.memberListContainer = new Sprite();
         this.memberListContainer.x = 460;
         this.memberListContainer.y = 34;
         this.memberListContainer.addChild(new CtrlPaneBg(320,375,Globalization.getString("teamModule.11")));
         this.dangqianduiwurenwu = new Label(Globalization.getString("teamModule.12"),TextFormatLib.format_0x00a8ff_14px);
         this.dangqianduiwurenwu.x = 75;
         this.dangqianduiwurenwu.y = 40;
         this.memberListContainer.addChild(this.dangqianduiwurenwu);
         this.lblTempMemberNum = new Label("",TextFormatLib.format_0x00a8ff_14px);
         this.lblTempMemberNum.x = this.dangqianduiwurenwu.x + this.dangqianduiwurenwu.textWidth + 5;
         this.lblTempMemberNum.y = 40;
         this.memberListContainer.addChild(this.lblTempMemberNum);
         this.lblMaxMemberNum = new Label("",TextFormatLib.format_0x00a8ff_14px);
         this.lblMaxMemberNum.x = this.lblTempMemberNum.x + 10;
         this.lblMaxMemberNum.y = 40;
         this.memberListContainer.addChild(this.lblMaxMemberNum);
         this.btnShout = new Button("",null,36,UIManager.getMultiUISkin("button_shout"));
         this.btnShout.x = this.lblMaxMemberNum.x + 15;
         this.btnShout.y = 35;
         this.btnShout.setToolTip(Globalization.getString("teamModule.13"));
         this.memberListContainer.addChild(this.btnShout);
         this.fightForceIcon = this.memberListContainer.addChild(UIManager.getUISkin("TeamFightForceIcon")) as UISkin;
         this.fightForceIcon.x = 255;
         this.fightForceIcon.y = 50;
         this.ctrlMembers = new Vector.<CtrlMember>();
         var _loc2_:int = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = new CtrlMember();
            _loc1_.order = _loc2_;
            if(_loc2_ == 0)
            {
               _loc1_.btnDown.visible = _loc1_.btnKick.visible = _loc1_.btnUp.visible = false;
               _loc1_.showLeader();
            }
            _loc1_.x = 5;
            _loc1_.y = 75 + _loc2_ * (_loc1_.height + 5);
            _loc1_.visible = false;
            this.memberListContainer.addChild(_loc1_);
            this.ctrlMembers.push(_loc1_);
            _loc2_++;
         }
         this.btnStart = new Button(Globalization.getString("teamModule.14"),null,80);
         this.btnStart.x = 120;
         this.btnStart.y = 339;
         this.memberListContainer.addChild(this.btnStart);
         this.btnInvitFriends = new Button(Globalization.getString("copy.87"),null,80);
         this.btnInvitFriends.x = 120;
         this.btnInvitFriends.y = 339;
         this.memberListContainer.addChild(this.btnInvitFriends);
         this.btnQuit = new Button(Globalization.getString("teamModule.15"),null,80);
         this.btnQuit.x = 120;
         this.btnQuit.y = 339;
         this.memberListContainer.addChild(this.btnQuit);
         this.btnCreat = new Button(Globalization.getString("teamModule.16"),null,80);
         this.btnCreat.x = 120;
         this.btnCreat.y = 325;
         this.memberListContainer.addChild(this.btnCreat);
         this.btnCreatRobot = new Button(Globalization.getString("copy.86"),null,80);
         this.btnCreatRobot.x = 120;
         this.btnCreatRobot.y = 285;
         this.memberListContainer.addChild(this.btnCreatRobot);
         this.ckbAutoStartPrev = new CheckBox(Globalization.getString("teamModule.17") + "",TextFormatLib.format_0xffb932_12px);
         this.ckbAutoStartPrev.x = 0;
         this.ckbAutoStartPrev.y = 295;
         this.memberListContainer.addChild(this.ckbAutoStartPrev);
         this.ckbAutoStartSet = new CheckBox(Globalization.getString("teamModule.17") + "",TextFormatLib.format_0xffb932_12px);
         this.ckbAutoStartSet.x = 110;
         this.ckbAutoStartSet.y = 325;
         this.memberListContainer.addChild(this.ckbAutoStartSet);
         this.ckbAutoStartShow = new CheckBox(Globalization.getString("teamModule.17") + "",TextFormatLib.format_0xffb932_12px);
         this.ckbAutoStartShow.x = 110;
         this.ckbAutoStartShow.y = 325;
         this.ckbAutoStartShow.enabled = false;
         this.memberListContainer.addChild(this.ckbAutoStartShow);
         this.lblLimit = new Label(Globalization.getString("teamModule.18"),TextFormatLib.format_0xffb932_12px);
         this.lblLimit.x = 90;
         this.lblLimit.y = 155;
         this.lblLimit.width = 140;
         this.memberListContainer.addChild(this.lblLimit);
         this.cbLimit = new ComboBox(80);
         this.cbLimit.x = 95 + this.lblLimit.width;
         this.cbLimit.y = 155;
         this.memberListContainer.addChild(this.cbLimit);
         this.infoLb = new Label("",TextFormatLib.format_0xFFFFFF_14px);
         this.infoLb.htmlText = Globalization.getString("copy.88");
         this.infoLb.x = 77;
         this.infoLb.y = 120;
         this.memberListContainer.addChild(this.infoLb);
         this.perDay = new Label(Globalization.getString("copy.89"),TextFormatLib.format_0xFFFFFF_14px);
         this.perDay.x = this.infoLb.x + 15;
         this.perDay.y = this.infoLb.y + 48;
         this.memberListContainer.addChild(this.perDay);
         this.time_1 = new Label("11:30 - 13:00",TextFormatLib.green_12px);
         this.time_1.x = this.perDay.x + 40;
         this.time_1.y = this.perDay.y - 30 + this.perDay.textHeight;
         this.memberListContainer.addChild(this.time_1);
         this.time_2 = new Label("19:30 - 22:00",TextFormatLib.green_12px);
         this.time_2.x = this.time_1.x;
         this.time_2.y = this.time_1.y + 20 + this.perDay.textHeight;
         this.memberListContainer.addChild(this.time_2);
         addChild(this.memberListContainer);
      }
      
      public function fixUIPosition(param1:Boolean, param2:Boolean = false) : void
      {
         this.memberListContainer.addChild(this.btnCreatRobot);
         this.memberListContainer.addChild(this.infoLb);
         this.memberListContainer.addChild(this.perDay);
         this.memberListContainer.addChild(this.time_1);
         this.memberListContainer.addChild(this.time_2);
         this.ckbAutoStartPrev.y = 260;
         this.ckbAutoStartPrev.x = 110;
         this.lblLimit.y = 45;
         this.cbLimit.y = 45;
         this.btnCreatRobot.filters = param2 ? [] : [FilterLib.enbaleFilter];
         this.btnCreatRobot.enabled = param2;
         if(param1)
         {
            this.memberListContainer.addChild(this.infoLb);
            this.memberListContainer.addChild(this.perDay);
            this.memberListContainer.addChild(this.time_1);
            this.memberListContainer.addChild(this.time_2);
            this.ckbAutoStartPrev.y = 260;
            this.ckbAutoStartPrev.x = 110;
            this.lblLimit.y = 45;
            this.cbLimit.y = 45;
         }
         else
         {
            this.infoLb.parent && this.memberListContainer.removeChild(this.infoLb);
            this.perDay.parent && this.memberListContainer.removeChild(this.perDay);
            this.time_1.parent && this.memberListContainer.removeChild(this.time_1);
            this.time_2.parent && this.memberListContainer.removeChild(this.time_2);
            this.lblLimit.y = 155;
            this.cbLimit.y = 155;
         }
      }
      
      private function addCopyInfoUI() : void
      {
         var _loc3_:CtrlTitleContainer = null;
         this.copyInfoContainer = new Sprite();
         this.copyInfoContainer.x = 10;
         this.copyInfoContainer.y = 34;
         this.copyInfoContainer.addChild(new CtrlPaneBg(200,375,Globalization.getString("teamModule.19")));
         this.ctcArmyName = new CtrlTitleContainer(Globalization.getString("teamModule.20"),TextFormatLib.format_0xFFED89_12px_center);
         this.ctcArmyLevel = new CtrlTitleContainer(Globalization.getString("teamModule.21"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         this.ctcArmyNum = new CtrlTitleContainer(Globalization.getString("teamModule.22"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         this.ctcMaxWin = new CtrlTitleContainer(Globalization.getString("teamModule.23"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         this.ctcMemberNum = new CtrlTitleContainer(Globalization.getString("teamModule.24"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         var _loc1_:Array = [this.ctcArmyName,this.ctcArmyLevel,this.ctcArmyNum,this.ctcMaxWin,this.ctcMemberNum];
         var _loc2_:Sprite = new Sprite();
         this.copyInfoContainer.addChild(_loc2_);
         var _loc4_:uint = _loc1_.length;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = _loc1_[_loc5_] as CtrlTitleContainer;
            _loc3_.y = _loc5_ * (_loc3_.height + 7) + 30;
            _loc3_.x = 4;
            _loc2_.addChild(_loc3_);
            _loc5_++;
         }
         var _loc6_:UISkin = UIManager.getUISkin("text_bg");
         _loc6_.x = 5;
         _loc6_.y = 216;
         _loc6_.width = 190;
         _loc6_.height = 120;
         this.copyInfoContainer.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("title_bg");
         _loc7_.x = 60;
         _loc7_.y = 204;
         _loc7_.width = 80;
         _loc7_.height = 26;
         this.copyInfoContainer.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("teamModule.25"),TextFormatLib.format_0xebce82_12px);
         _loc8_.x = 73;
         _loc8_.y = 206;
         this.copyInfoContainer.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("text_bg4");
         _loc9_.x = 17;
         _loc9_.y = 235;
         _loc9_.width = 160;
         this.copyInfoContainer.addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("text_bg4");
         _loc10_.x = 17;
         _loc10_.y = 260;
         _loc10_.width = 160;
         this.copyInfoContainer.addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("exp_yueli");
         _loc11_.x = 24;
         _loc11_.y = 237;
         this.copyInfoContainer.addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("exp_jingyan");
         _loc12_.x = 24;
         _loc12_.y = 262;
         this.copyInfoContainer.addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.getString("teamModule.26"),TextFormatLib.format_0xffb932_12px);
         _loc13_.x = 50;
         _loc13_.y = 236;
         this.copyInfoContainer.addChild(_loc13_);
         var _loc14_:Label = new Label(Globalization.getString("teamModule.27"),TextFormatLib.format_0xffb932_12px);
         _loc14_.x = 50;
         _loc14_.y = 259;
         this.copyInfoContainer.addChild(_loc14_);
         this.lblJingYan = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblJingYan.x = 90;
         this.lblJingYan.y = 259;
         this.copyInfoContainer.addChild(this.lblJingYan);
         this.lblYueLi = new Label("",TextFormatLib.format_0x00FF00_12px_verdana);
         this.lblYueLi.x = 90;
         this.lblYueLi.y = 236;
         this.copyInfoContainer.addChild(this.lblYueLi);
         this.arrowLeft = new ImgButton(UIManager.getMultiUISkin("prizeLeftArrow"));
         this.arrowLeft.x = 5;
         this.arrowLeft.y = 280;
         this.slot1 = new Slot();
         this.slot1.x = 22;
         this.slot1.y = 283;
         this.slotTemp1 = new SlotTemplete();
         this.slot2 = new Slot();
         this.slot2.x = 75;
         this.slot2.y = 283;
         this.slotTemp2 = new SlotTemplete();
         this.slot3 = new Slot();
         this.slot3.x = 128;
         this.slot3.y = 283;
         this.slotTemp3 = new SlotTemplete();
         this.arrowRight = new ImgButton(UIManager.getMultiUISkin("prizeRightArrow"));
         this.arrowRight.x = 180;
         this.arrowRight.y = 280;
         this.slots.push(this.slot1);
         this.slots.push(this.slot2);
         this.slots.push(this.slot3);
         this.slotTemps.push(this.slotTemp1);
         this.slotTemps.push(this.slotTemp2);
         this.slotTemps.push(this.slotTemp3);
         this.copyInfoContainer.addChild(this.slot1);
         this.copyInfoContainer.addChild(this.slot2);
         this.copyInfoContainer.addChild(this.slot3);
         this.copyInfoContainer.addChild(this.arrowLeft);
         this.copyInfoContainer.addChild(this.arrowRight);
         var _loc15_:Label = new Label(Globalization.getString("teamModule.28"),TextFormatLib.format_0xffb932_12px);
         _loc15_.x = 20;
         _loc15_.y = 345;
         this.copyInfoContainer.addChild(_loc15_);
         addChild(this.copyInfoContainer);
      }
   }
}


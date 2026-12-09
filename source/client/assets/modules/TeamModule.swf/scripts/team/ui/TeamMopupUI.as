package team.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import team.config.TeamMopupAttackConfig;
   import util.Globalization;
   
   public class TeamMopupUI extends Sprite
   {
      
      public var btnDismiss:Button = null;
      
      public var btnKickOut:Button = null;
      
      public var btnStart:Button = null;
      
      public var btnQuit:Button = null;
      
      public var btnCreatRobot:Button = null;
      
      private var attackCountLabel:Label;
      
      public var attackCount:Label;
      
      private var attackNeedTimeLabel:Label;
      
      public var attackNeedTime:Label;
      
      private var infoLabel:Label;
      
      public var memberListContainer:Sprite;
      
      public var infoContainer:Sprite;
      
      public var lblTempMemberNum:Label;
      
      public var dangqianduiwurenwu:Label;
      
      public var lblMaxMemberNum:Label;
      
      public var ctrlMembers:Vector.<CtrlMember>;
      
      public var beginAttackBtn:Button;
      
      public var btnInvitFriends:Button;
      
      private var fightForceIcon:UISkin;
      
      public function TeamMopupUI()
      {
         super();
         this.addInfo();
         this.addMemberList();
      }
      
      private function addInfo() : void
      {
         this.infoContainer = new Sprite();
         this.infoContainer.x = 10;
         this.infoContainer.y = 25;
         this.infoContainer.addChild(new CtrlPaneBg(184,340,Globalization.getString("teamModule.53")));
         addChild(this.infoContainer);
         var _loc1_:UISkin = this.infoContainer.addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc1_.width = 162;
         _loc1_.height = 22;
         _loc1_.x = 5;
         _loc1_.y = 35;
         var _loc2_:UISkin = this.infoContainer.addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc2_.width = 162;
         _loc2_.height = 22;
         _loc2_.x = 5;
         _loc2_.y = 70;
         this.attackCountLabel = this.infoContainer.addChild(new Label(Globalization.getString("teamModule.54"),TextFormatLib.format_0xFFF600_12px)) as Label;
         this.attackCountLabel.x = 10;
         this.attackCountLabel.y = 35;
         this.attackCount = this.infoContainer.addChild(new Label()) as Label;
         this.attackCount.x = 110;
         this.attackCount.y = 35;
         this.attackNeedTimeLabel = this.infoContainer.addChild(new Label(Globalization.getString("teamModule.55"),TextFormatLib.format_0xFFF600_12px)) as Label;
         this.attackNeedTimeLabel.x = 10;
         this.attackNeedTimeLabel.y = 70;
         this.attackNeedTime = this.infoContainer.addChild(new Label()) as Label;
         this.attackNeedTime.x = 110;
         this.attackNeedTime.y = 70;
         this.infoLabel = this.infoContainer.addChild(new Label(StringUtil.substitute(Globalization.getString("teamModule.56"),TeamMopupAttackConfig.perBattleTime),TextFormatLib.format_0xFFB932_12px_songti)) as Label;
         this.infoLabel.wordWrap = true;
         this.infoLabel.width = 160;
         this.infoLabel.x = 10;
         this.infoLabel.y = 170;
      }
      
      private function addMemberList() : void
      {
         var _loc1_:CtrlMember = null;
         this.memberListContainer = new Sprite();
         this.memberListContainer.x = 200;
         this.memberListContainer.y = 25;
         this.memberListContainer.addChild(new CtrlPaneBg(310,340,Globalization.getString("teamModule.11")));
         addChild(this.memberListContainer);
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
         this.beginAttackBtn = this.memberListContainer.addChild(new Button(Globalization.getString("teamModule.57"),null,80)) as Button;
         this.beginAttackBtn.x = 60;
         this.beginAttackBtn.y = 285;
         this.btnInvitFriends = new Button(Globalization.getString("copy.87"),null,80);
         this.btnInvitFriends.x = 160;
         this.btnInvitFriends.y = 285;
         this.memberListContainer.addChild(this.btnInvitFriends);
      }
   }
}


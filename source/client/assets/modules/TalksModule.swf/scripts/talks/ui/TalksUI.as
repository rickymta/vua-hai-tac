package talks.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class TalksUI extends Sprite
   {
      
      public var txtResidueTimes:Label = null;
      
      public var dayAdd:Label = null;
      
      public var btnAllRefresh:Button = null;
      
      public var btnFreeRefresh:Button = null;
      
      public var talkUIRefArr:Vector.<CtrlTalk> = null;
      
      public var ctd:CtrlTalkDialog;
      
      public var pageNav:PageNavigator;
      
      public var cboxAllRefresh:CheckBox = null;
      
      public var lblGold:Label;
      
      public var lblGoldTextDes:Label;
      
      public var text_bg_21:UISkin;
      
      public var text_bg_long:UISkin;
      
      public var ctrlPartners:Vector.<CtrlPartner>;
      
      public var talkRefreshTimesTextContainer:Sprite;
      
      public var cboxAllRefreshTextContainer:Sprite;
      
      public var lblRefreshTimes:Label;
      
      public var lblNoLimit:Label;
      
      public var botRefreshHeroCheckBox:CheckBox;
      
      public var botRefreshPrestigeCheckBox:CheckBox;
      
      public var botRefreshGoldCheckBox:CheckBox;
      
      public function TalksUI()
      {
         var _loc3_:CtrlPartner = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("talkUIGirl");
         _loc1_.x = 3;
         _loc1_.y = 172;
         addChild(_loc1_);
         var _loc2_:CtrlTContainer = new CtrlTContainer(585,145,Globalization.getString("talks.10"));
         _loc2_.x = 10;
         _loc2_.y = 30;
         addChild(_loc2_);
         this.ctrlPartners = new Vector.<CtrlPartner>();
         var _loc4_:uint = 0;
         while(_loc4_ < 7)
         {
            _loc3_ = new CtrlPartner();
            _loc3_.x = 20 + _loc4_ * (74 + 8);
            _loc3_.y = 65;
            addChild(_loc3_);
            this.ctrlPartners.push(_loc3_);
            _loc4_++;
         }
         this.pageNav = new PageNavigator();
         this.pageNav.x = 253;
         this.pageNav.y = 143;
         addChild(this.pageNav);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.width = 240;
         _loc5_.height = 26;
         _loc5_.x = 260;
         _loc5_.y = 180;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("talks.35"),TextFormatLib.format_0xFFED89_12px);
         _loc6_.x = 300;
         _loc6_.y = 183;
         addChild(_loc6_);
         this.text_bg_21 = UIManager.getUISkin("text_bg_2");
         this.text_bg_21.width = 240;
         this.text_bg_21.height = 26;
         this.text_bg_21.x = 245;
         this.text_bg_21.y = 395;
         addChild(this.text_bg_21);
         this.text_bg_long = UIManager.getUISkin("text_bg_2");
         this.text_bg_long.width = 450;
         this.text_bg_long.height = 26;
         this.text_bg_long.x = 145;
         this.text_bg_long.y = 395;
         addChild(this.text_bg_long);
         this.dayAdd = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this.dayAdd.x = 450;
         this.dayAdd.y = 435;
         this.txtResidueTimes = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana);
         this.cboxAllRefresh = new CheckBox(Globalization.getString("talks.12"),TextFormatLib.format_0xFFED89_12px);
         this.btnAllRefresh = new Button(Globalization.getString("talks.13"),null,75);
         this.btnAllRefresh.enabled = false;
         this.cboxAllRefreshTextContainer = new Sprite();
         this.cboxAllRefreshTextContainer.x = 290;
         this.cboxAllRefreshTextContainer.y = 400;
         this.cboxAllRefreshTextContainer.addChild(this.cboxAllRefresh);
         this.cboxAllRefresh.x = 0;
         this.lblGold = new Label("",TextFormatLib.format_0xFFF600_12px_verdana);
         this.lblGold.x = 105;
         this.lblGold.y = -2;
         this.cboxAllRefreshTextContainer.addChild(this.lblGold);
         this.lblGoldTextDes = new Label(Globalization.getString("talks.14"),TextFormatLib.format_0xFFF600_12px);
         this.lblGoldTextDes.x = 125;
         this.lblGoldTextDes.y = -2;
         this.cboxAllRefreshTextContainer.addChild(this.lblGoldTextDes);
         addChild(this.cboxAllRefreshTextContainer);
         this.txtResidueTimes.x = 407;
         this.txtResidueTimes.y = 178;
         this.btnAllRefresh.x = 280;
         this.btnAllRefresh.y = 435;
         addChild(this.txtResidueTimes);
         addChild(this.btnAllRefresh);
         this.btnFreeRefresh = new Button(Globalization.getString("talks.15"),null,75);
         this.btnFreeRefresh.x = this.btnAllRefresh.x + 95;
         this.btnFreeRefresh.y = this.btnAllRefresh.y;
         addChild(this.btnFreeRefresh);
         this.talkUIRefArr = new Vector.<CtrlTalk>();
         this.addTalkUI(1,130,210,10);
         this.addTalkUI(2,290,210,40);
         this.addTalkUI(3,450,210,60);
         this.ctd = new CtrlTalkDialog();
         this.ctd.x = 180;
         this.ctd.y = 120;
         this.ctd.visible = false;
         addChild(this.ctd);
         this.talkRefreshTimesTextContainer = new Sprite();
         var _loc7_:Label = new Label(Globalization.getString("talks.16"),TextFormatLib.format_0xFFED89_12px);
         this.lblRefreshTimes = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana);
         this.lblRefreshTimes.x = 107;
         this.lblRefreshTimes.y = -5;
         this.lblNoLimit = new Label(Globalization.getString("talks.17"),TextFormatLib.format_0xFFFFFF_12px);
         this.lblNoLimit.x = 107;
         this.talkRefreshTimesTextContainer.addChild(_loc7_);
         this.talkRefreshTimesTextContainer.addChild(this.lblRefreshTimes);
         this.talkRefreshTimesTextContainer.addChild(this.lblNoLimit);
         addChild(this.talkRefreshTimesTextContainer);
         this.setAllCtrlsVisible(false);
         this.botRefreshPrestigeCheckBox = new CheckBox(Globalization.getString("talks.37"),TextFormatLib.format_0xFFB932_12px);
         this.botRefreshPrestigeCheckBox.x = 180;
         this.botRefreshPrestigeCheckBox.y = 465;
         this.botRefreshPrestigeCheckBox.setToolTip(Globalization.getString("talks.39"));
         addChild(this.botRefreshPrestigeCheckBox);
         this.botRefreshHeroCheckBox = new CheckBox(Globalization.getString("talks.29"),TextFormatLib.format_0xFFB932_12px);
         this.botRefreshHeroCheckBox.x = this.botRefreshPrestigeCheckBox.x + 130;
         this.botRefreshHeroCheckBox.y = this.botRefreshPrestigeCheckBox.y;
         this.botRefreshHeroCheckBox.setToolTip(Globalization.getString("talks.30"));
         addChild(this.botRefreshHeroCheckBox);
         this.botRefreshGoldCheckBox = new CheckBox(Globalization.getString("talks.38"),TextFormatLib.format_0xFFB932_12px);
         this.botRefreshGoldCheckBox.x = this.botRefreshHeroCheckBox.x + 130;
         this.botRefreshGoldCheckBox.y = this.botRefreshHeroCheckBox.y;
         this.botRefreshGoldCheckBox.setToolTip(Globalization.getString("talks.40"));
         addChild(this.botRefreshGoldCheckBox);
      }
      
      public function setAllCtrlsVisible(param1:Boolean) : void
      {
         this.txtResidueTimes.visible = param1;
         this.btnAllRefresh.visible = param1;
         this.btnFreeRefresh.visible = param1;
         this.cboxAllRefresh.visible = param1;
         this.lblGold.visible = param1;
         this.lblGoldTextDes.visible = param1;
         this.talkRefreshTimesTextContainer.visible = param1;
         this.cboxAllRefreshTextContainer.visible = param1;
         this.lblRefreshTimes.visible = param1;
         this.lblNoLimit.visible = param1;
      }
      
      private function addTalkUI(param1:int, param2:int, param3:int, param4:uint) : void
      {
         var _loc5_:CtrlTalk = new CtrlTalk(param1);
         _loc5_.x = param2;
         _loc5_.y = param3;
         _loc5_.openLevel = param4;
         addChild(_loc5_);
         this.talkUIRefArr.push(_loc5_);
      }
      
      public function getTalkUIByWinId(param1:int) : CtrlTalk
      {
         return this.talkUIRefArr[param1 - 1];
      }
   }
}


package userHookOn.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import userHookOn.data.UserOnHookData;
   import userHookOn.event.UserOnHookEvent;
   import util.Globalization;
   
   public class UserOnHookUI extends UISprite
   {
      
      private var _infoSprite:Sprite;
      
      private var _infoBg:UISkin;
      
      public var onHookList1:OnhookListUI;
      
      public var onHookList2:OnhookListUI;
      
      private var _onHookList3:OnhookListUI;
      
      public var onHookList4:OnhookListUI;
      
      private var _efficiencyUnit:Label;
      
      private var _expBorder:UISkin;
      
      private var _expTips:Label;
      
      private var _openFullDayBtn:Button;
      
      public var speedHalfBtn:Button;
      
      private var _spendGoldLabel:Label;
      
      public var speedFastBtn:Button;
      
      private var _speedFastGlodLabel:Label;
      
      private var _descSprite:Sprite;
      
      private var _descBg:UISkin;
      
      private var _descText1:Label;
      
      private var _descText2:Label;
      
      private var _upgradeStatus:int = 0;
      
      public function UserOnHookUI()
      {
         super();
         this._infoSprite = new Sprite();
         this._infoSprite.x = 3;
         this.addChild(this._infoSprite);
         this._infoBg = UIManager.getUISkin("group_bg");
         this._infoBg.width = 439;
         this._infoBg.height = 187;
         this._infoSprite.addChild(this._infoBg);
         this.onHookList1 = new OnhookListUI(Globalization.getString("practice.12"));
         this.onHookList1.x = 4;
         this.onHookList1.y = 14;
         this._infoSprite.addChild(this.onHookList1);
         this.onHookList2 = new OnhookListUI(Globalization.getString("practice.13"));
         this.onHookList2.x = 4;
         this.onHookList2.y = 45;
         this._infoSprite.addChild(this.onHookList2);
         this._onHookList3 = new OnhookListUI(Globalization.getString("practice.14"));
         this._onHookList3.x = 4;
         this._onHookList3.y = 76;
         this._infoSprite.addChild(this._onHookList3);
         this.onHookList4 = new OnhookListUI(Globalization.getString("practice.15"));
         this.onHookList4.x = 4;
         this.onHookList4.y = 107;
         this._infoSprite.addChild(this.onHookList4);
         this._efficiencyUnit = new Label(Globalization.getString("practice.16"),TextFormatLib.format_0xffed89_12px);
         this._efficiencyUnit.x = 120;
         this._efficiencyUnit.y = 18;
         this._infoSprite.addChild(this._efficiencyUnit);
         this._expBorder = UIManager.getUISkin("expBorder");
         this._expBorder.x = 273;
         this._expBorder.y = 2;
         this._infoSprite.addChild(this._expBorder);
         this._expTips = new Label(Globalization.getString("practice.17"),TextFormatLib.format_0xffb932_12px);
         this._expTips.x = 285;
         this._expTips.y = 156;
         this._infoSprite.addChild(this._expTips);
         this._openFullDayBtn = new Button(Globalization.getString("practice.18"),null,90);
         this._openFullDayBtn.x = 10;
         this._openFullDayBtn.y = 150;
         this._openFullDayBtn.visible = false;
         this._infoSprite.addChild(this._openFullDayBtn);
         this.speedHalfBtn = new Button(Globalization.getString("practice.19"),null,90);
         this.speedHalfBtn.y = 150;
         this._spendGoldLabel = new Label("",TextFormatLib.format_0xFFF600_12px);
         this._spendGoldLabel.y = 134;
         this._spendGoldLabel.autoSize = "center";
         this._spendGoldLabel.width = 90;
         this.speedFastBtn = new Button("",null,90);
         this.speedFastBtn.y = 150;
         this._speedFastGlodLabel = new Label("",TextFormatLib.format_0xFFF600_12px);
         this._speedFastGlodLabel.y = 134;
         this._speedFastGlodLabel.autoSize = "center";
         this._speedFastGlodLabel.width = 90;
         this._infoSprite.addChild(this._speedFastGlodLabel);
         this._descSprite = new Sprite();
         this._descSprite.x = 3;
         this._descSprite.y = 190;
         this.addChild(this._descSprite);
         this._descBg = UIManager.getUISkin("group_bg");
         this._descBg.width = 439;
         this._descBg.height = 71;
         this._descSprite.addChild(this._descBg);
         this._descText1 = new Label(Globalization.getString("practice.20"),TextFormatLib.format_0x00A8FF_12px);
         this._descText1.x = 16;
         this._descText1.y = 13;
         this._descSprite.addChild(this._descText1);
         this._descText2 = new Label(Globalization.getString("practice.21"),TextFormatLib.format_0x00A8FF_12px);
         this._descText2.x = 16;
         this._descText2.y = 37;
         this._descSprite.addChild(this._descText2);
      }
      
      public function setOnHookInfo(param1:UserOnHookData) : void
      {
         this._onHookList3.textValue.text = StringUtil.substitute("{0}/{1}",param1.surSpeedupNum,param1.speedNumMax);
         this._spendGoldLabel.text = StringUtil.substitute(Globalization.getString("practice.22"),param1.speedHalfGold);
         if(param1.surSpeedupNum <= 0)
         {
            this.speedFastBtn.text = Globalization.getString("practice.28");
            this._speedFastGlodLabel.visible = false;
         }
         else
         {
            this.speedFastBtn.text = param1.surSpeedupNum >= 10 ? StringUtil.substitute(Globalization.getString("practice.29"),10) : StringUtil.substitute(Globalization.getString("practice.29"),param1.surSpeedupNum);
            this._speedFastGlodLabel.text = StringUtil.substitute(Globalization.getString("practice.22"),param1.speedFastGold);
            this._speedFastGlodLabel.visible = true;
         }
         if(param1.isUpgradeBtnView)
         {
            this._openFullDayBtn.visible = true;
            this.speedHalfBtn.x = this._openFullDayBtn.x + this._openFullDayBtn.width;
            this._spendGoldLabel.x = this.speedHalfBtn.x + 12;
            this._openFullDayBtn.addEventListener(MouseEvent.CLICK,this.upgradeHandler);
         }
         else
         {
            this._openFullDayBtn.visible = false;
            this._spendGoldLabel.x = 55;
            this.speedHalfBtn.x = 40;
            this._openFullDayBtn.removeEventListener(MouseEvent.CLICK,this.upgradeHandler);
         }
         this.speedFastBtn.x = this.speedHalfBtn.x + this.speedHalfBtn.width;
         this._speedFastGlodLabel.x = this.speedFastBtn.x + 12;
         this._infoSprite.addChild(this._spendGoldLabel);
         this._infoSprite.addChild(this.speedHalfBtn);
         this._infoSprite.addChild(this.speedFastBtn);
         if(param1.upgradeStatus == 0)
         {
            this._openFullDayBtn.text = Globalization.getString("practice.23");
         }
         else if(param1.upgradeStatus == 1)
         {
            this._openFullDayBtn.text = Globalization.getString("practice.24");
         }
      }
      
      private function upgradeHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new UserOnHookEvent(UserOnHookEvent.UPGRADE_PRACTICE));
      }
   }
}


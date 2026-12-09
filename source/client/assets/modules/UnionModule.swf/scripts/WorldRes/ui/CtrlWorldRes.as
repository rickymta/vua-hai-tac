package WorldRes.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CtrlWorldRes extends Sprite
   {
      
      public var id:int;
      
      public var lblLevel:Label;
      
      public var lblName:Label;
      
      public var ctcGuildName:CtrlTitleContainer;
      
      public var ctcGuildIncome:CtrlTitleContainer;
      
      public var ctcGuildCanAttatckLevel:CtrlTitleContainer;
      
      public var ctcState:CtrlTitleContainer;
      
      public var btnViewSignList:Button;
      
      public var btnSignUp:Button;
      
      public var coverGuildLevel:UISprite;
      
      private var _signupStateStr:String = "";
      
      public function CtrlWorldRes()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 215;
         _loc1_.height = 345;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("bigGoldOre");
         _loc2_.x = 55;
         _loc2_.y = 18;
         addChild(_loc2_);
         this.lblLevel = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblLevel.x = 50;
         this.lblLevel.y = 98;
         addChild(this.lblLevel);
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblName.x = 100;
         this.lblName.y = 98;
         addChild(this.lblName);
         this.ctcGuildName = new CtrlTitleContainer(Globalization.getString("WorldRes.6"),TextFormatLib.format_0xFFED89_12px_center);
         this.ctcGuildIncome = new CtrlTitleContainer(Globalization.getString("WorldRes.7"),TextFormatLib.format_0xffb932_12px_verdana_center);
         this.ctcGuildCanAttatckLevel = new CtrlTitleContainer(Globalization.getString("WorldRes.8"),TextFormatLib.format_0xffb932_12px_verdana_center);
         this.ctcState = new CtrlTitleContainer(Globalization.getString("WorldRes.9"),TextFormatLib.format_0x00FF00_12px_center);
         this.ctcGuildIncome.x = this.ctcGuildName.x = this.ctcGuildCanAttatckLevel.x = this.ctcState.x = 3;
         this.ctcGuildName.y = 125;
         this.ctcGuildIncome.y = 160;
         this.ctcGuildCanAttatckLevel.y = 195;
         this.ctcState.y = 230;
         addChild(this.ctcGuildName);
         addChild(this.ctcGuildIncome);
         addChild(this.ctcGuildCanAttatckLevel);
         addChild(this.ctcState);
         this.btnViewSignList = new Button(Globalization.getString("WorldRes.10"),null,75);
         this.btnSignUp = new Button(Globalization.getString("WorldRes.11"),null,75);
         this.btnSignUp.setToolTip(Globalization.getString("WorldRes.12"));
         this.btnViewSignList.x = 74;
         this.btnViewSignList.y = 265;
         this.btnSignUp.x = 74;
         this.btnSignUp.y = 300;
         addChild(this.btnViewSignList);
         addChild(this.btnSignUp);
         this.coverGuildLevel = new UISprite();
         this.coverGuildLevel.x = this.ctcGuildCanAttatckLevel.x;
         this.coverGuildLevel.y = this.ctcGuildCanAttatckLevel.y;
         this.coverGuildLevel.graphics.beginFill(16711680,0);
         this.coverGuildLevel.graphics.drawRect(0,0,this.ctcGuildCanAttatckLevel.width,this.ctcGuildCanAttatckLevel.height);
         this.coverGuildLevel.height = this.ctcGuildCanAttatckLevel.height;
         addChild(this.coverGuildLevel);
      }
      
      public function set resLevel(param1:int) : void
      {
         this.lblLevel.text = "Lv." + param1;
      }
      
      public function get signupStateStr() : String
      {
         return this._signupStateStr;
      }
      
      public function set signupStateStr(param1:String) : void
      {
         this._signupStateStr = param1;
      }
   }
}


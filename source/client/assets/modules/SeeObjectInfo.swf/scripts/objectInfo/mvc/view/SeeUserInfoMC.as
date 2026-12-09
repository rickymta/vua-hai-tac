package objectInfo.mvc.view
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class SeeUserInfoMC extends Sprite
   {
      
      public var txt_location:Label;
      
      public var txt_guild:Label;
      
      public var txt_attack:Label;
      
      public var txt_title:Label;
      
      public var txt_reward:Label;
      
      public var btn_shield:Button;
      
      public var btn_addFriend:Button;
      
      public var btn_chat:Button;
      
      public var txt_jobTitle:Label;
      
      public var txt_group:Label;
      
      public var achieveBox:UIBox;
      
      public var btn_page:PageNavigator;
      
      public function SeeUserInfoMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(394,324);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("icon_bg");
         _loc1_.x = 10;
         _loc1_.y = 15;
         _loc1_.setSize(172,294);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("seeObj_bg");
         _loc1_.x = 12;
         _loc1_.y = 17;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.x = 398;
         _loc1_.setSize(185,324);
         addChild(_loc1_);
         this.createBg(204,22,186,24);
         this.createBg(204,22,186,58);
         this.createBg(204,22,186,92);
         this.createBg(204,22,186,126);
         this.createBg(204,22,186,160);
         this.createBg(204,22,186,194);
         this.createBg(204,22,186,228);
         this.createLabel(Globalization.getString("seeObj.1"),184,26,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_jobTitle = this.createLabel("",240,26,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",120);
         this.createLabel(Globalization.getString("seeObj.2"),184,60,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_title = this.createLabel("",240,60,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",120);
         this.createLabel(Globalization.getString("seeObj.3"),184,94,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_group = this.createLabel("",240,94,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",120);
         this.createLabel(Globalization.getString("seeObj.4"),184,128,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         var _loc2_:TextFormat = TextFormatLib.format_0xFFFFFF_12px;
         _loc2_.underline = true;
         this.txt_guild = this.createLabel("",240,128,_loc2_,[FilterLib.glow_0x272727],"center",120);
         _loc2_.underline = false;
         this.createLabel(Globalization.getString("seeObj.5"),184,162,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_attack = this.createLabel("",240,164,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",120);
         this.createLabel(Globalization.getString("seeObj.6"),184,196,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_reward = this.createLabel("",240,196,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],"center",120);
         _loc1_ = UIManager.getUISkin("star");
         _loc1_.x = 330;
         _loc1_.y = 194;
         addChild(_loc1_);
         this.createLabel(Globalization.getString("seeObj.7"),184,230,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_location = this.createLabel("",240,230,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",120);
         this.btn_chat = new Button(Globalization.getString("menu.2"),TextFormatLib.format_0xFFB932_12px,72,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_chat.x = 198;
         this.btn_chat.y = 258;
         addChild(this.btn_chat);
         this.btn_addFriend = new Button(Globalization.getString("menu.6"),TextFormatLib.format_0xFFB932_12px,72,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_addFriend.x = 286;
         this.btn_addFriend.y = 258;
         addChild(this.btn_addFriend);
         this.btn_shield = new Button(Globalization.getString("menu.4"),TextFormatLib.format_0xFFB932_12px,72,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_shield.x = 198;
         this.btn_shield.y = 288;
         addChild(this.btn_shield);
         this.btn_chat.setTextOffset(0,-1);
         this.btn_addFriend.setTextOffset(0,-1);
         this.btn_shield.setTextOffset(0,-1);
         this.createLabel(Globalization.getString("seeObj.8"),414,3,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727],"center",146);
         this.achieveBox = new UIBox();
         this.achieveBox.leftSpace = 14;
         this.achieveBox.topSpace = 0;
         this.achieveBox.lineMaxChildrenNumber = 1;
         this.achieveBox.rowMaxChildrenNumber = 5;
         this.achieveBox.x = 398;
         this.achieveBox.y = 32;
         addChild(this.achieveBox);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 434;
         this.btn_page.y = 292;
         this.btn_page.init(1,1);
         addChild(this.btn_page);
      }
      
      private function createLabel(param1:String, param2:int, param3:int, param4:TextFormat, param5:Array, param6:String = "", param7:int = 0) : Label
      {
         var _loc8_:Label = null;
         _loc8_ = new Label(param1,param4,param5);
         param6 != "" && (_loc8_.autoSize = "center");
         _loc8_.x = param2;
         _loc8_.y = param3;
         param7 && (_loc8_.width = param7);
         addChild(_loc8_);
         return _loc8_;
      }
      
      private function createBg(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:UISkin = UIManager.getUISkin("text_bg");
         _loc5_.setSize(param1,param2);
         _loc5_.x = param3;
         _loc5_.y = param4;
         addChild(_loc5_);
      }
   }
}


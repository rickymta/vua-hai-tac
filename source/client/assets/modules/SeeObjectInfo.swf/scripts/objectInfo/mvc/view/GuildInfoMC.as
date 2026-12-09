package objectInfo.mvc.view
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class GuildInfoMC extends Sprite
   {
      
      public var icon:Icon;
      
      public var txt_guildName:Label;
      
      public var txt_guildhead:Label;
      
      public var txt_guildLv:Label;
      
      public var txt_group:Label;
      
      public var txt_worldrank:Label;
      
      public var txt_grouprank:Label;
      
      public var txt_guildPersonNum:Label;
      
      public var txt_guildDesc:Label;
      
      public var btn_close:Button;
      
      public var group_west:UISkin;
      
      public var group_south:UISkin;
      
      public var group_north:UISkin;
      
      public function GuildInfoMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(402,120);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("icon_bg");
         _loc1_.x = 15;
         _loc1_.y = 18;
         addChild(_loc1_);
         this.icon = new Icon();
         this.icon.x = 16;
         this.icon.y = 19;
         addChild(this.icon);
         this.group_west = UIManager.getUISkin("small_west");
         this.group_south = UIManager.getUISkin("small_south");
         this.group_north = UIManager.getUISkin("small_north");
         this.group_west.visible = this.group_south.visible = this.group_north.visible = false;
         this.group_west.x = this.group_south.x = this.group_north.x = 50;
         this.group_west.y = this.group_south.y = this.group_north.y = 5;
         addChild(this.group_west);
         addChild(this.group_south);
         addChild(this.group_north);
         this.createBg(165,18,90,10);
         this.createBg(165,18,90,34);
         this.createBg(165,18,90,58);
         this.createBg(165,18,90,82);
         this.createLabel(Globalization.gonghuimingcheng,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],96,10);
         this.createLabel(Globalization.huizhangmingcheng,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],96,34);
         this.createLabel(Globalization.gonghuidengji,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],96,58);
         this.createLabel(Globalization.suoshuzhenyin,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],96,82);
         this.createBg(130,18,265,10);
         this.createBg(130,18,265,34);
         this.createBg(130,18,265,58);
         this.createLabel(Globalization.shijiepaiming,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],270,10);
         this.createLabel(Globalization.zhenyingpaiming,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],270,34);
         this.createLabel(Globalization.gonghuirenshu,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],270,58);
         this.txt_guildName = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],150,10,"center",96);
         this.txt_guildhead = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],150,34,"center",96);
         this.txt_guildLv = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],150,58,"center",96);
         this.txt_group = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],150,82,"center",96);
         this.txt_worldrank = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],320,10,"center",76);
         this.txt_grouprank = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],320,34,"center",76);
         this.txt_guildPersonNum = this.createLabel("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],320,58,"center",76);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(402,100);
         _loc1_.y = 126;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.gonghuixuanyan,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 18;
         _loc2_.y = 130;
         _loc2_.width = 368;
         addChild(_loc2_);
         this.txt_guildDesc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_guildDesc.x = 15;
         this.txt_guildDesc.y = 156;
         this.txt_guildDesc.multiline = true;
         this.txt_guildDesc.wordWrap = true;
         this.txt_guildDesc.width = 304;
         addChild(this.txt_guildDesc);
         this.btn_close = new Button(Globalization.guanbi,TextFormatLib.format_0xFFB932_12px,86);
         this.btn_close.x = 158;
         this.btn_close.y = 228;
         addChild(this.btn_close);
      }
      
      public function createLabel(param1:String, param2:TextFormat, param3:Array, param4:int, param5:int, param6:String = "", param7:int = 0) : Label
      {
         var _loc8_:Label = null;
         _loc8_ = new Label(param1,param2,param3);
         param6 != "" && (_loc8_.autoSize = param6);
         _loc8_.x = param4;
         _loc8_.y = param5;
         param7 && (_loc8_.width = param7);
         addChild(_loc8_);
         return _loc8_;
      }
      
      private function createBg(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(param1,param2);
         _loc5_.x = param3;
         _loc5_.y = param4;
         addChild(_loc5_);
      }
   }
}


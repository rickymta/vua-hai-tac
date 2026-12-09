package objectInfo.mvc.view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class AchieveInfoComponent extends UISprite
   {
      
      public var txt_name:Label;
      
      public var txt_achieve:Label;
      
      public var achieve:Icon;
      
      public function AchieveInfoComponent()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("formation_bg");
         _loc1_.setSize(50,50);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 156;
         _loc1_.y = 58;
         addChild(_loc1_);
         this.achieve = new Icon();
         addChild(this.achieve);
         _loc1_ = UIManager.getUISkin("arrow_achieve");
         _loc1_.x = 70;
         _loc1_.y = 28;
         addChild(_loc1_);
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = "center";
         this.txt_name.x = 46;
         this.txt_name.y = 2;
         this.txt_name.width = 110;
         addChild(this.txt_name);
         this.txt_achieve = new Label("",TextFormatLib.format_0xFFFF99_12px,[FilterLib.glow_0xFF7200_6px]);
         this.txt_achieve.x = 82;
         this.txt_achieve.y = 24;
         this.txt_achieve.width = 110;
         addChild(this.txt_achieve);
      }
   }
}


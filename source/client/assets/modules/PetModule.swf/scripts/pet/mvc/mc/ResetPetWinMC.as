package pet.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.pet.mvc.view.mc.DescRadioButton;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class ResetPetWinMC extends Sprite
   {
      
      public var txt_num:Label;
      
      public var label_notice:Label;
      
      public var btn_ok:Button;
      
      public var btn_cancel:Button;
      
      public var btn_egg:DescRadioButton;
      
      public var btn_gold:DescRadioButton;
      
      public function ResetPetWinMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("group_bg");
         _loc1_.setSize(324,68);
         _loc1_.x = 4;
         _loc1_.y = 68;
         addChild(_loc1_);
         this.label_notice = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_notice.wordWrap = true;
         this.label_notice.x = 16;
         this.label_notice.y = 73;
         this.label_notice.width = 302;
         addChild(this.label_notice);
         this.btn_ok = new Button("",TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_ok.setTextOffset(0,-2);
         this.btn_ok.x = 70;
         this.btn_ok.y = 139;
         addChild(this.btn_ok);
         this.btn_cancel = new Button("",TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_cancel.setTextOffset(0,-2);
         this.btn_cancel.x = 190;
         this.btn_cancel.y = 139;
         addChild(this.btn_cancel);
         var _loc2_:String = Guid.getUID();
         this.btn_egg = new DescRadioButton(Globalization.getString("pet.13"),TextFormatLib.format_0xFFED89_12px,TextFormatLib.format_0xFFB932_12px,_loc2_);
         this.btn_egg.x = 14;
         this.btn_egg.y = 8;
         addChild(this.btn_egg);
         this.btn_gold = new DescRadioButton(Globalization.getString("pet.14"),TextFormatLib.format_0xFFF600_12px,TextFormatLib.format_0xFFB932_12px,_loc2_);
         this.btn_gold.x = 14;
         this.btn_gold.y = 38;
         addChild(this.btn_gold);
         this.txt_num = new Label("",TextFormatLib.format_verdana_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.txt_num.x = 282;
         this.txt_num.y = 6;
         addChild(this.txt_num);
      }
   }
}


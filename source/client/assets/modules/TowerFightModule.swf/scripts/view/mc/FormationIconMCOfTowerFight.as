package view.mc
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class FormationIconMCOfTowerFight extends UISprite
   {
      
      public var iconList:UIBox;
      
      public var nextOpen_txt:Label;
      
      public var btn_page:PageNavigator;
      
      public var increaseLvBtn:Button;
      
      public var useFormationBtn:Button;
      
      public var noticeTxt:Label;
      
      public function FormationIconMCOfTowerFight()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("formation_bg");
         _loc1_.setSize(125,288);
         addChild(_loc1_);
         this.iconList = new UIBox();
         this.iconList.x = 4;
         this.iconList.y = 12;
         this.iconList.leftSpace = 4;
         this.iconList.topSpace = 4;
         this.iconList.lineSpace = 16;
         this.iconList.rowSpace = 16;
         addChild(this.iconList);
         this.nextOpen_txt = new Label("",TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.nextOpen_txt.multiline = true;
         this.nextOpen_txt.wordWrap = true;
         this.nextOpen_txt.x = 6;
         this.nextOpen_txt.y = 220;
         this.nextOpen_txt.width = 112;
         this.nextOpen_txt.height = 38;
         addChild(this.nextOpen_txt);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 6;
         this.btn_page.y = 260;
         addChild(this.btn_page);
         this.increaseLvBtn = new Button(Globalization.getString("formation.1"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.increaseLvBtn.setTextOffset(0,-2);
         this.increaseLvBtn.x = 28;
         this.increaseLvBtn.y = 294;
         addChild(this.increaseLvBtn);
         this.useFormationBtn = new Button(Globalization.getString("formation.2"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.useFormationBtn.setTextOffset(0,-2);
         this.useFormationBtn.x = 28;
         this.useFormationBtn.y = 324;
         addChild(this.useFormationBtn);
         _loc1_ = UIManager.getUISkin("line2");
         _loc1_.width = 280;
         _loc1_.x = -270;
         _loc1_.y = 314;
         addChild(_loc1_);
         this.noticeTxt = new Label("",TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.noticeTxt.x = -265;
         this.noticeTxt.y = 317;
         addChild(this.noticeTxt);
      }
   }
}


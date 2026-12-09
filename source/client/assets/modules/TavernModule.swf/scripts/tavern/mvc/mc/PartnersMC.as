package tavern.mvc.mc
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import util.Globalization;
   
   public class PartnersMC extends UISprite
   {
      
      public var pageNavigator_btn:PageNavigatorEnhance;
      
      public var need_txt:Label;
      
      public var invite_btn:Button;
      
      public var active_btn:Button;
      
      public var heroList:UIBox;
      
      public var bg1:UISkin;
      
      public var bg2:UISkin;
      
      public var bg3:UISkin;
      
      public var need_label:Label;
      
      public function PartnersMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(391,382);
         addChild(_loc1_);
         this.bg1 = UIManager.getUISkin("text_bg");
         this.bg1.x = 10;
         this.bg1.y = 14;
         this.bg1.setSize(374,105);
         addChild(this.bg1);
         this.bg2 = UIManager.getUISkin("text_bg");
         this.bg2.x = 10;
         this.bg2.y = 122;
         this.bg2.setSize(374,105);
         addChild(this.bg2);
         this.bg3 = UIManager.getUISkin("text_bg");
         this.bg3.x = 10;
         this.bg3.y = 230;
         this.bg3.setSize(374,105);
         addChild(this.bg3);
         this.heroList = new UIBox();
         this.heroList.x = 25;
         this.heroList.y = 20;
         this.heroList.topSpace = 0;
         this.heroList.leftSpace = 0;
         this.heroList.lineMaxChildrenNumber = 4;
         this.heroList.rowMaxChildrenNumber = 3;
         this.heroList.lineSpace = 18;
         this.heroList.rowSpace = 10;
         addChild(this.heroList);
         this.pageNavigator_btn = new PageNavigatorEnhance();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 35;
         this.pageNavigator_btn.y = 346;
         this.pageNavigator_btn.firstPage_btn.setToolTip(Globalization.getString("tavern.22"));
         this.pageNavigator_btn.endPage_btn.setToolTip(Globalization.getString("tavern.23"));
         addChild(this.pageNavigator_btn);
         _loc1_ = UIManager.getUISkin("key_value_bg");
         _loc1_.x = 166;
         _loc1_.y = 345;
         _loc1_.width = 136;
         addChild(_loc1_);
         this.need_label = new Label(Globalization.getString("tavern.3"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.need_label.x = 172;
         this.need_label.y = 345;
         addChild(this.need_label);
         this.need_txt = new Label("",TextFormatLib.format_verdana_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.need_txt.autoSize = "center";
         this.need_txt.x = 232;
         this.need_txt.y = 345;
         this.need_txt.width = 64;
         addChild(this.need_txt);
         this.invite_btn = new Button(Globalization.getString("tavern.4"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.invite_btn.x = 308;
         this.invite_btn.y = 346;
         this.invite_btn.setTextOffset(0,-2);
         addChild(this.invite_btn);
         this.active_btn = new Button(Globalization.getString("tavern.5"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.active_btn.x = 308;
         this.active_btn.y = 346;
         this.active_btn.setTextOffset(0,-2);
         addChild(this.active_btn);
      }
   }
}


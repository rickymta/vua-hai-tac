package view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class WinerGain extends UISprite
   {
      
      public var winerBg:UISkin;
      
      public var sp:UISprite;
      
      private var scro:ScrollPane;
      
      private var txt:Label;
      
      private var beiliTxt:Label;
      
      private var yueliTxt:Label;
      
      private var yuansuTxt:Label;
      
      private var haihunTxt:Label;
      
      public var beili:Label;
      
      public var yueli:Label;
      
      public var yuansu:Label;
      
      public var haihun:Label;
      
      public var slotList:UIBox;
      
      public var goods:Slot;
      
      public var goods1:Slot;
      
      public function WinerGain()
      {
         super();
         this.winerBg = UIManager.getUISkin("group_bg");
         this.winerBg.setSize(154,190);
         addChild(this.winerBg);
         this.scro = new ScrollPane(140,180);
         this.scro.x = 10;
         this.scro.y = 5;
         addChild(this.scro);
         this.sp = new UISprite();
         this.scro.addToPane(this.sp);
         this.txt = new Label(Globalization.getString("towerfight.43"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt.x = 3;
         this.txt.y = 7;
         this.sp.addChild(this.txt);
         var _loc1_:UISkin = UIManager.getUISkin("level_bg");
         _loc1_.y = 26;
         _loc1_.width = 120;
         this.sp.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("level_bg");
         _loc2_.x = _loc1_.x;
         _loc2_.y = _loc1_.y + 24;
         _loc2_.width = 120;
         this.sp.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("level_bg");
         _loc3_.x = _loc2_.x;
         _loc3_.y = _loc2_.y + 24;
         _loc3_.width = 120;
         this.sp.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("level_bg");
         _loc4_.x = _loc3_.x;
         _loc4_.y = _loc3_.y + 24;
         _loc4_.width = 120;
         this.sp.addChild(_loc4_);
         this.beiliTxt = new Label(Globalization.getString("towerfight.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.beiliTxt.x = this.txt.x + 10;
         this.beiliTxt.y = this.txt.y + 20;
         this.sp.addChild(this.beiliTxt);
         this.yueliTxt = new Label(Globalization.getString("towerfight.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.yueliTxt.x = this.beiliTxt.x;
         this.yueliTxt.y = this.beiliTxt.y + 24;
         this.sp.addChild(this.yueliTxt);
         this.yuansuTxt = new Label(Globalization.getString("towerfight.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.yuansuTxt.x = this.beiliTxt.x - 3;
         this.yuansuTxt.y = this.yueliTxt.y + 24;
         this.sp.addChild(this.yuansuTxt);
         this.haihunTxt = new Label(Globalization.getString("towerfight.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.haihunTxt.x = this.yuansuTxt.x;
         this.haihunTxt.y = this.yuansuTxt.y + 24;
         this.sp.addChild(this.haihunTxt);
         this.beili = new Label("0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.beili.x = this.beiliTxt.x + 43;
         this.beili.y = this.beiliTxt.y;
         this.beili.width = 60;
         this.beili.autoSize = "center";
         this.sp.addChild(this.beili);
         this.yueli = new Label("0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.yueli.x = this.yueliTxt.x + 43;
         this.yueli.y = this.yueliTxt.y;
         this.yueli.width = 60;
         this.yueli.autoSize = "center";
         this.sp.addChild(this.yueli);
         this.yuansu = new Label("0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.yuansu.x = this.yuansuTxt.x + 46;
         this.yuansu.y = this.yuansuTxt.y;
         this.yuansu.width = 60;
         this.yuansu.autoSize = "center";
         this.sp.addChild(this.yuansu);
         this.haihun = new Label("0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.haihun.x = this.haihunTxt.x + 46;
         this.haihun.y = this.haihunTxt.y;
         this.haihun.width = 60;
         this.haihun.autoSize = "center";
         this.sp.addChild(this.haihun);
         var _loc5_:Label = new Label(Globalization.getString("towerfight.44"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = this.haihunTxt.x - 10;
         _loc5_.y = this.haihun.y + 24;
         this.sp.addChild(_loc5_);
         this.slotList = new UIBox();
         this.slotList.lineMaxChildrenNumber = 2;
         this.slotList.rowMaxChildrenNumber = 3;
         this.slotList.topSpace = 0;
         this.slotList.leftSpace = 7;
         this.slotList.rowSpace = 20;
         this.slotList.lineSpace = 10;
         this.slotList.x = _loc4_.x;
         this.slotList.y = _loc4_.y + 50;
         this.sp.addChild(this.slotList);
      }
   }
}


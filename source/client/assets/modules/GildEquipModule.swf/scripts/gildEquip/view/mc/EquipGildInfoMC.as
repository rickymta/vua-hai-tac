package gildEquip.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   import util.createLabel;
   
   public class EquipGildInfoMC extends UISprite
   {
      
      public var srcSlot:Slot;
      
      public var targSlot:Slot;
      
      public var txt_name_src:Label;
      
      public var txt_lv_src:Label;
      
      public var txt_name_targ:Label;
      
      public var txt_lv_targ:Label;
      
      public var sp_lv_src:Sprite;
      
      public var sp_lv_targ:Sprite;
      
      public var txt_property_src:Label;
      
      public var txt_property_targ:Label;
      
      public var txt_desc:Label;
      
      public var btn_gild:Button;
      
      public var box:UIBox;
      
      public var txt_costBelly:Label;
      
      public var leftStar:UISkin;
      
      public var rightStar:UISkin;
      
      public var spStars:Sprite;
      
      public function EquipGildInfoMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(266,396);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("train_bg");
         _loc2_.x = 9;
         _loc2_.y = 26;
         _loc2_.setSize(250,360);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("gild.12"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.x = 12;
         _loc3_.y = 2;
         _loc3_.width = 210;
         addChild(_loc3_);
         this.txt_name_src = createLabel("",20,36,88,this,"center",TextFormatLib.format_0xFFED89_12px);
         this.txt_lv_src = createLabel("",44,60,32,this,"center",TextFormatLib.format_0xFFED89_12px);
         this.leftStar = UIManager.getUISkin("star");
         this.spStars = new Sprite();
         addChild(this.spStars);
         this.sp_lv_src = new Sprite();
         this.sp_lv_src.x = 10;
         this.sp_lv_src.y = 65;
         addChild(this.sp_lv_src);
         this.srcSlot = new Slot();
         this.srcSlot.x = 41;
         this.srcSlot.y = 85;
         addChild(this.srcSlot);
         createLabel(Globalization.getString("gild.2"),25,142,84,this,"center",TextFormatLib.format_0xFFED89_12px);
         _loc2_ = UIManager.getUISkin("descBorder");
         _loc2_.setSize(112,43);
         _loc2_.y = 162;
         _loc2_.x = 13;
         addChild(_loc2_);
         this.txt_property_src = createLabel("",15,166,0,this,"left",TextFormatLib.format_0x00FF00_12px);
         _loc2_ = UIManager.getUISkin("arrow_left_green");
         _loc2_.x = 105;
         _loc2_.y = 98;
         addChild(_loc2_);
         this.txt_name_targ = createLabel("",156,36,88,this,"center",TextFormatLib.format_0xFFED89_12px);
         this.txt_lv_targ = createLabel("",173,60,32,this,"center",TextFormatLib.format_0xFFED89_12px);
         this.rightStar = UIManager.getUISkin("star");
         this.sp_lv_targ = new Sprite();
         this.sp_lv_targ.x = 138;
         this.sp_lv_targ.y = 65;
         addChild(this.sp_lv_targ);
         this.targSlot = new Slot();
         this.targSlot.x = 174;
         this.targSlot.y = 85;
         addChild(this.targSlot);
         createLabel(Globalization.getString("gild.2"),159,142,84,this,"center",TextFormatLib.format_0xFFED89_12px);
         _loc2_ = UIManager.getUISkin("descBorder");
         _loc2_.setSize(112,43);
         _loc2_.y = 162;
         _loc2_.x = 142;
         addChild(_loc2_);
         this.txt_property_targ = createLabel("",144,166,0,this,"left",TextFormatLib.format_0x00FF00_12px);
         this.txt_desc = createLabel("",30,220,196,this,"center",TextFormatLib.format_0xFFED89_12px);
         _loc2_ = UIManager.getUISkin("text_bg_2");
         _loc2_.setSize(235,24);
         _loc2_.x = 15;
         _loc2_.y = 254;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("text_bg_2");
         _loc2_.setSize(235,24);
         _loc2_.x = 15;
         _loc2_.y = 284;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("text_bg_2");
         _loc2_.setSize(235,24);
         _loc2_.x = 15;
         _loc2_.y = 316;
         addChild(_loc2_);
         this.box = new UIBox();
         this.box.x = 21;
         this.box.y = 252;
         this.box.rowSpace = 10;
         addChild(this.box);
         createLabel(Globalization.getString("gild.8"),8,319,110,this,"right");
         this.txt_costBelly = createLabel(Globalization.getString("gild.8"),132,319,0,this,"left",TextFormatLib.format_0xFFF600_12px);
         this.btn_gild = new Button(Globalization.getString("gild.1"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.btn_gild.x = 96;
         this.btn_gild.y = 350;
         this.btn_gild.enabled = false;
         addChild(this.btn_gild);
      }
      
      public function clearStars() : void
      {
         while(this.spStars.numChildren > 0)
         {
            this.spStars.removeChildAt(0);
         }
      }
   }
}


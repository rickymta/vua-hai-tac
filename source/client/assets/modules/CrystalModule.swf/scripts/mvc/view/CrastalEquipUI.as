package mvc.view
{
   import flash.display.DisplayObject;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class CrastalEquipUI extends UISprite
   {
      
      public var mainslot:Slot;
      
      public var txt_name:Label;
      
      public var slot1:Slot;
      
      public var slot2:Slot;
      
      public var btn_change:Button;
      
      public var btn_desc:Button;
      
      public var btn_autoSplit:Button;
      
      public var mcSp:UISprite;
      
      public var txt_belly:Label;
      
      public var txt_yueli:Label;
      
      public var num:int;
      
      public var lbl_belly:Label;
      
      public var txt_explain:Label;
      
      public var txt_Lv:Label;
      
      public var txt_lvStar:UISkin;
      
      public var txt_Mainlv:Label;
      
      public var txt_MainlvStar:UISkin;
      
      public var sp:UISprite;
      
      public function CrastalEquipUI()
      {
         super();
         var _loc1_:DisplayObject = addChild(UIManager.getUISkin("exchange_bg"));
         _loc1_.x = 10;
         this.mcSp = new UISprite();
         addChild(this.mcSp);
         this.sp = new UISprite();
         this.addChild(this.sp);
         this.txt_Lv = new Label("0",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_Lv.x = 283;
         this.txt_Lv.y = 73;
         this.addChild(this.txt_Lv);
         this.txt_lvStar = UIManager.getUISkin("star");
         this.txt_lvStar.x = 300;
         this.txt_lvStar.y = 70;
         this.addChild(this.txt_lvStar);
         var _loc2_:UISkin = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 268;
         _loc2_.y = 90;
         addChild(_loc2_);
         this.slot1 = new Slot();
         this.slot1.x = 277;
         this.slot1.y = 99;
         addChild(this.slot1);
         _loc2_ = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 40;
         _loc2_.y = 90;
         addChild(_loc2_);
         this.slot2 = new Slot();
         this.slot2.x = 49;
         this.slot2.y = 99;
         addChild(this.slot2);
         _loc2_ = UIManager.getUISkin("exchange_srcItembg");
         _loc2_.x = 158;
         _loc2_.y = 148;
         addChild(_loc2_);
         this.mainslot = new Slot();
         this.mainslot.x = 167;
         this.mainslot.y = 157;
         addChild(this.mainslot);
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = "center";
         this.txt_name.x = 138;
         this.txt_name.y = 212;
         this.txt_name.width = 110;
         addChild(this.txt_name);
         _loc2_ = UIManager.getUISkin("exchange_money_bg");
         _loc2_.x = 114;
         _loc2_.y = 280;
         addChild(_loc2_);
         this.lbl_belly = new Label(Globalization.getString("CrystalRecast.3"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.lbl_belly.x = 118;
         this.lbl_belly.y = 280;
         addChild(this.lbl_belly);
         this.txt_belly = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.txt_belly.autoSize = "center";
         this.txt_belly.x = 170;
         this.txt_belly.y = 280;
         this.txt_belly.width = 82;
         addChild(this.txt_belly);
         this.btn_change = new Button(Globalization.getString("CrystalRecast.4"),TextFormatLib.format_0xFFB932_12px,78);
         this.btn_change.x = 152;
         this.btn_change.y = 318;
         addChild(this.btn_change);
         this.btn_desc = new Button("",TextFormatLib.format_0xFFB932_12px,78,UIManager.getMultiUISkin("soul_Help_button"));
         this.btn_desc.x = 302;
         this.btn_desc.y = 308;
         addChild(this.btn_desc);
         _loc2_ = UIManager.getUISkin("key_value_bg");
         _loc2_.width = 130;
         _loc2_.x = 122;
         _loc2_.y = 246;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("CrystalRecast.5"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         _loc3_.x = 128;
         _loc3_.y = 246;
         addChild(_loc3_);
         this.txt_yueli = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_yueli.autoSize = "center";
         this.txt_yueli.x = 186;
         this.txt_yueli.y = 246;
         this.txt_yueli.width = 68;
         addChild(this.txt_yueli);
         this.txt_explain = new Label(Globalization.getString("CrystalRecast.6"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_explain.width = 100;
         this.txt_explain.wordWrap = true;
         this.txt_explain.multiline = true;
         this.txt_explain.x = 25;
         this.txt_explain.y = 310;
         this.addChild(this.txt_explain);
      }
      
      public function setStar(param1:int) : void
      {
         this.txt_Mainlv = new Label(param1.toString(),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_Mainlv.x = 175;
         this.txt_Mainlv.y = 132;
         this.sp.addChild(this.txt_Mainlv);
         var _loc2_:Array = ["star","redStar","purpleStar"];
         var _loc3_:int = (param1 - 1) / 10;
         this.txt_MainlvStar = UIManager.getUISkin(_loc2_[_loc3_]);
         this.txt_MainlvStar.x = 200;
         this.txt_MainlvStar.y = 130;
         this.sp.addChild(this.txt_MainlvStar);
      }
      
      public function clearInfo() : void
      {
         var _loc1_:int = 1;
         while(_loc1_ <= 2)
         {
            Slot(this["slot" + _loc1_]).clearInfo();
            Slot(this["slot" + _loc1_]).visible = false;
            _loc1_++;
         }
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         this.btn_change.enabled = false;
         this.mainslot.clearInfo();
         this.txt_yueli.text = "";
         this.txt_belly.text = "";
         this.txt_name.text = "";
         this.txt_Lv.visible = false;
         this.txt_lvStar.visible = false;
         this.resetMainSlot();
      }
      
      public function resetMainSlot() : void
      {
         var _loc1_:SlotTemplete = new SlotTemplete();
         this.mainslot.setItem(_loc1_,false,false,true,false);
      }
   }
}


package splitEquip.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.items.ItemManager;
   import game.manager.AssetManager;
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
   
   public class SplitEquipUI extends Sprite
   {
      
      public var mainslot:Slot;
      
      public var txt_name:Label;
      
      public var slot1:Slot;
      
      public var slot2:Slot;
      
      public var slot3:Slot;
      
      public var slot4:Slot;
      
      public var slot5:Slot;
      
      public var btn_change:Button;
      
      public var btn_receive:Button;
      
      public var btn_desc:Button;
      
      public var btn_autoSplit:Button;
      
      public var mcSp:UISprite;
      
      public var bgMC:MovieClip;
      
      public var txt_belly:Label;
      
      public var txt_yueli:Label;
      
      public var num:int;
      
      public var txt_enegry:Label;
      
      public var txt_element:Label;
      
      public var lbl_enery:Label;
      
      public var lbl_element:Label;
      
      public var bg_element:UISkin;
      
      public var bg_enegry:UISkin;
      
      public var lbl_belly:Label;
      
      public var lbl_fashionStone:Label;
      
      public var txt_fashionStone:Label;
      
      public var bg_fashionStone:UISkin;
      
      public function SplitEquipUI()
      {
         super();
         var _loc1_:DisplayObject = addChild(UIManager.getUISkin("exchange_bg"));
         _loc1_.x = 10;
         this.mcSp = new UISprite();
         addChild(this.mcSp);
         this.bgMC = AssetManager.getMc("exchange.ExchangeBgMC");
         this.bgMC.stop();
         this.bgMC.x = 186;
         this.bgMC.y = 180;
         addChild(this.bgMC);
         var _loc2_:UISkin = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 154;
         _loc2_.y = 18;
         addChild(_loc2_);
         this.slot1 = new Slot();
         this.slot1.x = 163;
         this.slot1.y = 27;
         this.slot1.visible = false;
         addChild(this.slot1);
         _loc2_ = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 268;
         _loc2_.y = 90;
         addChild(_loc2_);
         this.slot2 = new Slot();
         this.slot2.x = 277;
         this.slot2.y = 99;
         this.slot2.visible = false;
         addChild(this.slot2);
         _loc2_ = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 255;
         _loc2_.y = 211;
         addChild(_loc2_);
         this.slot3 = new Slot();
         this.slot3.x = 264;
         this.slot3.y = 220;
         this.slot3.visible = false;
         addChild(this.slot3);
         _loc2_ = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 48;
         _loc2_.y = 210;
         addChild(_loc2_);
         this.slot4 = new Slot();
         this.slot4.x = 57;
         this.slot4.y = 219;
         this.slot4.visible = false;
         addChild(this.slot4);
         _loc2_ = UIManager.getUISkin("exchange_itembg");
         _loc2_.x = 40;
         _loc2_.y = 90;
         addChild(_loc2_);
         this.slot5 = new Slot();
         this.slot5.x = 49;
         this.slot5.y = 99;
         this.slot5.visible = false;
         addChild(this.slot5);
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
         _loc2_.y = 270;
         addChild(_loc2_);
         this.lbl_belly = new Label(Globalization.getString("sail.19"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.lbl_belly.x = 118;
         this.lbl_belly.y = 270;
         addChild(this.lbl_belly);
         this.txt_belly = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.txt_belly.autoSize = "center";
         this.txt_belly.x = 170;
         this.txt_belly.y = 270;
         this.txt_belly.width = 82;
         addChild(this.txt_belly);
         this.bg_element = UIManager.getUISkin("exchange_money_bg");
         this.bg_element.x = 114;
         this.bg_element.y = 294;
         addChild(this.bg_element);
         this.lbl_element = new Label(Globalization.getString("split.24"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.lbl_element.x = 118;
         this.lbl_element.y = 294;
         addChild(this.lbl_element);
         this.txt_element = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.txt_element.autoSize = "center";
         this.txt_element.x = 170;
         this.txt_element.y = 294;
         this.txt_element.width = 82;
         addChild(this.txt_element);
         this.bg_enegry = UIManager.getUISkin("exchange_money_bg");
         this.bg_enegry.x = 114;
         this.bg_enegry.y = 318;
         addChild(this.bg_enegry);
         this.lbl_enery = new Label(Globalization.getString("split.25"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.lbl_enery.x = 118;
         this.lbl_enery.y = 318;
         addChild(this.lbl_enery);
         this.txt_enegry = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.txt_enegry.autoSize = "center";
         this.txt_enegry.x = 170;
         this.txt_enegry.y = 318;
         this.txt_enegry.width = 82;
         addChild(this.txt_enegry);
         var _loc3_:Label = new Label(Globalization.getString("split.26"),TextFormatLib.format_0x00FF00_12px);
         _loc3_.multiline = true;
         _loc3_.wordWrap = true;
         _loc3_.x = 16;
         _loc3_.y = 338;
         _loc3_.width = 90;
         addChild(_loc3_);
         this.btn_change = new Button(Globalization.getString("split.4"),TextFormatLib.format_0xFFB932_12px,78);
         this.btn_change.x = 101;
         this.btn_change.y = 338;
         addChild(this.btn_change);
         this.btn_receive = new Button(Globalization.lingqu,TextFormatLib.format_0xFFB932_12px,78);
         this.btn_receive.x = 101;
         this.btn_receive.y = 338;
         addChild(this.btn_receive);
         this.btn_autoSplit = new Button(Globalization.getString("split.11"),TextFormatLib.format_0xFFB932_12px,78);
         this.btn_autoSplit.x = 197;
         this.btn_autoSplit.y = 338;
         addChild(this.btn_autoSplit);
         this.btn_desc = new Button("",TextFormatLib.format_0xFFB932_12px,78,UIManager.getMultiUISkin("soul_Help_button"));
         this.btn_desc.x = 302;
         this.btn_desc.y = 308;
         addChild(this.btn_desc);
         _loc2_ = UIManager.getUISkin("key_value_bg");
         _loc2_.width = 130;
         _loc2_.x = 122;
         _loc2_.y = 246;
         addChild(_loc2_);
         var _loc4_:Label = new Label(Globalization.getString("split.6"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         _loc4_.x = 128;
         _loc4_.y = 246;
         addChild(_loc4_);
         this.txt_yueli = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_yueli.autoSize = "center";
         this.txt_yueli.x = 186;
         this.txt_yueli.y = 246;
         this.txt_yueli.width = 68;
         addChild(this.txt_yueli);
         this.bg_fashionStone = UIManager.getUISkin("exchange_money_bg");
         this.bg_fashionStone.x = 114;
         this.bg_fashionStone.y = 294;
         addChild(this.bg_fashionStone);
         this.lbl_fashionStone = new Label(Globalization.getString("Strengthen.107"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.lbl_fashionStone.x = 118;
         this.lbl_fashionStone.y = 294;
         addChild(this.lbl_fashionStone);
         this.txt_fashionStone = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.txt_fashionStone.autoSize = "center";
         this.txt_fashionStone.x = 170;
         this.txt_fashionStone.y = 294;
         this.txt_fashionStone.width = 82;
         addChild(this.txt_fashionStone);
         this.lbl_fashionStone.visible = false;
         this.txt_fashionStone.visible = false;
         this.bg_fashionStone.visible = false;
      }
      
      public function setChangeItems(param1:Object) : int
      {
         var _loc3_:String = null;
         var _loc4_:SlotTemplete = null;
         var _loc2_:uint = 1;
         this.num = 0;
         for(_loc3_ in param1)
         {
            _loc4_ = new SlotTemplete();
            _loc4_.num = param1[_loc3_];
            _loc4_.tempID = int(_loc3_);
            Slot(this["slot" + _loc2_]).visible = true;
            Slot(this["slot" + _loc2_]).setItem(_loc4_,false,false,false,false);
            _loc2_++;
            this.num += Math.ceil(param1[_loc3_] / ItemManager.getInstance().getItemTemplate(_loc3_).namespace1::maxStacking);
         }
         return _loc2_ - 1;
      }
      
      public function clearInfo() : void
      {
         var _loc1_:int = 1;
         while(_loc1_ <= 5)
         {
            Slot(this["slot" + _loc1_]).clearInfo();
            Slot(this["slot" + _loc1_]).visible = false;
            _loc1_++;
         }
         this.mainslot.clearInfo();
         this.txt_yueli.text = "";
         this.txt_belly.text = "";
         this.txt_name.text = "";
         this.txt_element.text = "";
         this.txt_enegry.text = "";
         this.txt_fashionStone.text = "";
         this.num = 0;
         this.resetMainSlot();
      }
      
      public function resetMainSlot() : void
      {
         var _loc1_:SlotTemplete = new SlotTemplete();
         this.mainslot.setItem(_loc1_,false,false,true,false);
      }
   }
}

namespace namespace1 = "game.items.framework.interfaces:IBasicInterface";

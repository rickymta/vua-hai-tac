package blacksmith.ui
{
   import blacksmith.xmlParser.EquipUpgradeManager;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.UIManager;
   import game.xmlParsers.strengthen.StrengthenManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class EquipUpGradeGoldSp extends UISprite
   {
      
      public var srcSlot:Slot;
      
      public var aimSlot:Slot;
      
      public var itemsBox:Array;
      
      public var btn_make:Button;
      
      public var costBelly:Label;
      
      public var costSoul:Label;
      
      public var btn_help:ImgButton;
      
      public var btn_look:ImgButton;
      
      private var src_force_lv:Label;
      
      private var aim_force_lv:Label;
      
      public function EquipUpGradeGoldSp()
      {
         var _loc4_:SourceSlot = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("equipUp_makebg");
         _loc1_.setSize(410,378);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("equipUp_slotBg");
         _loc1_.x = 88;
         _loc1_.y = 24;
         addChild(_loc1_);
         this.srcSlot = new Slot(UIManager.getUISkin("fu_equip"));
         this.srcSlot.x = 96.75;
         this.srcSlot.y = 32.75;
         addChild(this.srcSlot);
         _loc1_ = UIManager.getUISkin("hammer");
         _loc1_.x = 98;
         _loc1_.y = 89;
         addChild(_loc1_);
         this.src_force_lv = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.src_force_lv.x = 119.75;
         this.src_force_lv.y = 89;
         addChild(this.src_force_lv);
         _loc1_ = UIManager.getUISkin("equipUp_slotBg");
         _loc1_.x = 256;
         _loc1_.y = 24;
         addChild(_loc1_);
         this.aimSlot = new Slot(UIManager.getUISkin("main_equip"));
         this.aimSlot.x = 264.75;
         this.aimSlot.y = 32.75;
         addChild(this.aimSlot);
         var _loc2_:Label = new Label(Globalization.getString("equipUpgrade.29"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 184;
         _loc2_.y = 89;
         _loc2_.width = 100;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("hammer");
         _loc1_.x = 266.75;
         _loc1_.y = 89;
         addChild(_loc1_);
         this.aim_force_lv = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.aim_force_lv.x = 290;
         this.aim_force_lv.y = 89;
         addChild(this.aim_force_lv);
         _loc1_ = UIManager.getUISkin("equipUp_text_bg");
         _loc1_.x = 4;
         _loc1_.y = 106;
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("equipUpgrade.27"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 180;
         _loc2_.y = 112;
         addChild(_loc2_);
         this.itemsBox = [];
         var _loc3_:uint = 0;
         while(_loc3_ < 6)
         {
            _loc4_ = new SourceSlot(UIManager.getUISkin("weizhi_equip"));
            _loc4_.y = 144;
            _loc4_.x = 20 + _loc3_ * (15 + 50);
            addChild(_loc4_);
            this.itemsBox.push(_loc4_);
            _loc3_++;
         }
         this.costBelly = this.createKeyValueLabel(Globalization.getString("equipUpgrade.23"),120,214);
         this.costSoul = this.createKeyValueLabel(Globalization.getString("equipUpgrade.24"),120,248);
         _loc1_ = UIManager.getUISkin("purpleSoul");
         _loc1_.x = 242;
         _loc1_.y = 248;
         addChild(_loc1_);
         this.btn_make = new Button(Globalization.getString("equipUpgrade.1"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.btn_make.enabled = false;
         this.btn_make.x = 176;
         this.btn_make.y = 330;
         addChild(this.btn_make);
         this.btn_help = new ImgButton(UIManager.getMultiUISkin("equipUp_help"));
         this.btn_help.x = 342;
         this.btn_help.y = 310;
         addChild(this.btn_help);
         this.btn_look = new ImgButton(UIManager.getMultiUISkin("equipUp_btn_goldShow"));
         this.btn_look.x = 270;
         this.btn_look.y = 313;
         addChild(this.btn_look);
      }
      
      public function createKeyValueLabel(param1:String, param2:Number, param3:Number, param4:String = "train_bg") : Label
      {
         var _loc5_:UISkin = UIManager.getUISkin(param4);
         _loc5_.setSize(150,24);
         _loc5_.x = param2;
         _loc5_.y = param3;
         addChild(_loc5_);
         var _loc6_:Label = new Label(param1,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = param2 + 6;
         _loc6_.y = param3 + 2;
         addChild(_loc6_);
         var _loc7_:Label = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.autoSize = "center";
         _loc7_.x = param2 + 62;
         _loc7_.y = param3 + 2;
         _loc7_.width = 70;
         addChild(_loc7_);
         return _loc7_;
      }
      
      public function setUpEquipInfo(param1:Equipment) : void
      {
         var _loc10_:Array = null;
         var _loc11_:SlotTemplete = null;
         this.btn_make.enabled = true;
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         var _loc3_:SlotTemplete = new SlotTemplete();
         var _loc4_:int = int(IEquipmentInterface(param1.template).upID);
         _loc3_.tempID = EquipUpgradeManager.instance.getAimItem(_loc4_);
         this.srcSlot.setItem(_loc2_,false,false,false,false);
         this.aimSlot.setItem(_loc3_,false,false,false,false);
         this.costBelly.text = EquipUpgradeManager.instance.getUpNeedBelly(_loc4_).toString();
         this.costSoul.text = EquipUpgradeManager.instance.getUpNeedSoul(_loc4_).toString();
         var _loc5_:Array = EquipUpgradeManager.instance.getNeedItems(_loc4_);
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_)
         {
            if(_loc5_[_loc7_] != "")
            {
               _loc10_ = _loc5_[_loc7_].split("|");
               _loc11_ = new SlotTemplete();
               _loc11_.tempID = _loc10_[0];
               this.itemsBox[_loc7_].setItem(_loc11_,MainData.getInstance().bagData.userBag.numItems(_loc10_[0]),_loc10_[1]);
            }
            _loc7_++;
         }
         this.src_force_lv.text = param1.reinforce_level.toString();
         var _loc8_:Template_Equipment = ItemManager.getInstance().getItemTemplate(_loc3_.tempID.toString()) as Template_Equipment;
         var _loc9_:int = int(StrengthenManager.getItemReforceLVByBelly(_loc8_.strengthenFeeID,param1.sellNum - param1.template.sellNum));
         this.aim_force_lv.text = _loc9_.toString();
      }
      
      public function clearEquipInfo() : void
      {
         this.srcSlot.clearInfo();
         this.aimSlot.clearInfo();
         var _loc1_:int = int(this.itemsBox.length);
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            SourceSlot(this.itemsBox[_loc2_]).clearInfo();
            _loc2_++;
         }
         this.costBelly.text = "";
         this.costSoul.text = "";
         this.btn_make.enabled = false;
      }
   }
}

import flash.display.Sprite;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;
import mmo.ui.control.slot.IBaseSlotItem;
import mmo.ui.control.slot.Slot;

class SourceSlot extends Sprite
{
   
   private var st:Slot;
   
   private var lbl:Label;
   
   public function SourceSlot(param1:UISkin)
   {
      super();
      this.st = new Slot(param1);
      addChild(this.st);
      this.lbl = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.lbl.autoSize = "right";
      this.lbl.y = 30;
      this.lbl.x = 0;
      this.lbl.width = 48;
      addChild(this.lbl);
   }
   
   public function setItem(param1:IBaseSlotItem, param2:int, param3:int) : void
   {
      this.st.setItem(param1,false,false,false,false);
      this.lbl.text = param2 + "/" + param3;
      this.lbl.textColor = param2 >= param3 ? 65280 : 16711680;
   }
   
   public function clearInfo() : void
   {
      this.st.clearInfo();
      this.lbl.text = "";
   }
}

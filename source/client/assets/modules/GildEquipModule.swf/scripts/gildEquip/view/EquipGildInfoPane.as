package gildEquip.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.stringformat.StringFormatter;
   import gildEquip.view.mc.EquipGildInfoMC;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EquipGildInfoPane extends UISprite
   {
      
      private var mc:EquipGildInfoMC;
      
      private var srcItem:SlotItem;
      
      private var targItem:SlotItem;
      
      public function EquipGildInfoPane()
      {
         super();
         this.mc = new EquipGildInfoMC();
         this.mc.btn_gild.addEventListener(MouseEvent.CLICK,this.gildHandler);
         addChild(this.mc);
      }
      
      private function gildHandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            dispatchEvent(new BaseEvent("equipGild",this.srcItem.item));
         }
      }
      
      public function setData(param1:Equipment, param2:XML) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:CostComponent = null;
         var _loc14_:int = 0;
         var _loc15_:IBasicInterface = null;
         this.clearInfo();
         var _loc3_:int = int(Template_Equipment(param1.template).maxGildingLv);
         this.mc.txt_name_src.text = this.mc.txt_name_targ.text = param1.name;
         this.srcItem = new SlotItem();
         this.srcItem.item = param1;
         this.mc.srcSlot.setItem(this.srcItem,false,false,false,false);
         this.mc.txt_lv_src.text = param1.gildlevel.toString();
         var _loc4_:String = StringFormatter.format(this.srcItem.item,StringFormatter.MODE_EQUIPMENT_GILD_LIST);
         this.mc.txt_property_src.htmlText = _loc4_;
         var _loc5_:Array = ["star","redStar","purpleStar"];
         if(_loc3_ > param1.gildlevel)
         {
            this.targItem = new SlotItem();
            this.targItem.item = param1.clone();
            _loc6_ = (Equipment(this.targItem.item).gildlevel - 1) / 10;
            this.mc.leftStar = UIManager.getUISkin(_loc5_[_loc6_]);
            this.mc.leftStar.x = 75;
            this.mc.leftStar.y = 57;
            this.mc.spStars.addChild(this.mc.leftStar);
            Equipment(this.targItem.item).gildlevel = Equipment(this.targItem.item).gildlevel + 1;
            _loc7_ = (Equipment(this.targItem.item).gildlevel - 1) / 10;
            this.mc.rightStar = UIManager.getUISkin(_loc5_[_loc7_]);
            this.mc.rightStar.x = 202;
            this.mc.rightStar.y = 57;
            this.mc.spStars.addChild(this.mc.rightStar);
            this.mc.txt_lv_targ.text = Equipment(this.targItem.item).gildlevel.toString();
            _loc8_ = StringFormatter.format(this.targItem.item,StringFormatter.MODE_EQUIPMENT_GILD_LIST);
            this.mc.txt_property_targ.htmlText = _loc8_;
            this.mc.btn_gild.enabled = true;
            this.mc.txt_desc.text = StringUtil.substitute(Globalization.getString("gild.11"),param1.name,_loc3_);
            _loc9_ = String(param2.@needItem).split("|");
            _loc10_ = String(param2.attribute("lv_num_" + int(param1.gildlevel + 1))).split("|");
            _loc11_ = int(param2.attribute("lv_belly_" + int(param1.gildlevel + 1)));
            _loc12_ = int(_loc9_.length);
            this.mc.clearAllChild(this.mc.box);
            _loc14_ = 0;
            while(_loc14_ < _loc12_)
            {
               _loc15_ = ItemManager.getInstance().getItemTemplate(_loc9_[_loc14_]);
               _loc13_ = new CostComponent(_loc15_.name,MainData.getInstance().bagData.userBag.numItems(_loc9_[_loc14_]),_loc10_[_loc14_]);
               this.mc.box.addChild(_loc13_);
               _loc14_++;
            }
            this.mc.box.x = (264 - 102 * _loc12_ - 10 * (_loc12_ - 1)) / 2;
            this.mc.txt_costBelly.text = _loc11_.toString();
         }
         else
         {
            this.targItem = null;
            this.mc.txt_desc.htmlText = Globalization.getString("gild.13");
            this.mc.txt_costBelly.text = "0";
         }
         this.mc.targSlot.setItem(this.targItem,false,false,false,false);
      }
      
      public function clearInfo() : void
      {
         this.mc.txt_costBelly.text = "";
         this.mc.txt_desc.text = "";
         this.mc.txt_name_src.text = "";
         this.mc.txt_name_targ.text = "";
         this.mc.txt_property_src.text = "";
         this.mc.txt_property_targ.text = "";
         this.mc.txt_lv_src.text = "";
         this.mc.txt_lv_targ.text = "";
         this.mc.srcSlot.clearInfo();
         this.mc.targSlot.clearInfo();
         this.mc.clearAllChild(this.mc.box);
         this.mc.btn_gild.enabled = false;
         this.mc.clearStars();
      }
      
      override public function dispose() : void
      {
         this.srcItem = null;
         this.targItem = null;
         super.dispose();
      }
   }
}

import flash.display.Sprite;
import flash.text.TextFormatAlign;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.label.Label;
import mx.utils.StringUtil;
import util.Globalization;

class CostComponent extends Sprite
{
   
   private var elementLable:Label;
   
   private var _labelValue:Label;
   
   public function CostComponent(param1:String, param2:int, param3:*)
   {
      super();
      this.elementLable = new Label("",TextFormatLib.format_0xFFB932_12px);
      this.elementLable.y = 4;
      this.elementLable.width = 108;
      this.elementLable.autoSize = TextFormatAlign.CENTER;
      addChild(this.elementLable);
      this.elementLable.htmlText = StringUtil.substitute(Globalization.getString("gild.9"),param1,param2);
      this._labelValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
      this._labelValue.y = 33;
      this._labelValue.width = 108;
      this._labelValue.autoSize = TextFormatAlign.CENTER;
      addChild(this._labelValue);
      this._labelValue.htmlText = StringUtil.substitute(Globalization.getString("gild.10"),param1,param3);
   }
}

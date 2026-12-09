package strengthen.mvc.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class StrengthenTreasureBornPanel extends UISprite
   {
      
      public static const TREASURE_BORN:String = "TREASURE_BORN";
      
      private var _itemName:Label;
      
      private var _forgeLv:Label;
      
      private var _itemIcon:Slot;
      
      private var _costNumMoreLabel:Label;
      
      private var _propertyArr:Array = [];
      
      private var _introMaxLabel:Label;
      
      private var _costMc1:CostComponent;
      
      private var _strengthBtn:Button;
      
      private var curY:int = 65;
      
      public function StrengthenTreasureBornPanel()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("treasureReborn.1"),TextFormatLib.format_0xebce82_12px);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.x = 12;
         _loc2_.y = 2;
         _loc2_.width = 180;
         addChild(_loc2_);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFED89_12px_center);
         _loc3_.x = 15;
         _loc3_.y = 28;
         _loc3_.wordWrap = true;
         var _loc4_:TextFormat = _loc3_.defaultTextFormat;
         _loc4_.leading = 3;
         _loc4_.letterSpacing = 1;
         _loc3_.defaultTextFormat = _loc4_;
         _loc3_.width = 175;
         addChild(_loc3_);
         _loc3_.text = Globalization.getString("treasureReborn.4");
         this._itemName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._itemName.autoSize = TextFieldAutoSize.RIGHT;
         this._itemName.x = 30;
         this._itemName.y = 68 + this.curY;
         this._itemName.width = 100;
         addChild(this._itemName);
         this._forgeLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._forgeLv.x = 136;
         this._forgeLv.y = 68 + this.curY;
         addChild(this._forgeLv);
         this._itemIcon = new Slot();
         this._itemIcon.x = 80;
         this._itemIcon.y = 90 + this.curY;
         addChild(this._itemIcon);
         this._introMaxLabel = new Label(Globalization.getString("treasureReborn.6"),TextFormatLib.format_verdana_0xffed89_12px);
         this._introMaxLabel.x = 55;
         this._introMaxLabel.y = 282 + this.curY;
         addChild(this._introMaxLabel);
         this._costMc1 = new CostComponent(Globalization.getString("Strengthen.100"),"elementStone");
         this._costMc1.x = 25;
         this._costMc1.y = 305 + this.curY;
         addChild(this._costMc1);
         var _loc5_:Label = new Label(Globalization.getString("treasureReborn.5"),TextFormatLib.format_verdana_0xffed89_12px);
         _loc5_.x = 55;
         _loc5_.y = 265;
         addChild(_loc5_);
         this._strengthBtn = new Button(Globalization.getString("treasureReborn.8"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this._strengthBtn.setTextOffset(0,-1);
         this._strengthBtn.x = 73;
         this._strengthBtn.y = 230;
         addChild(this._strengthBtn);
         this._strengthBtn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target == this._strengthBtn)
         {
            this.dispatchEvent(new Event(StrengthenTreasureBornPanel.TREASURE_BORN));
         }
      }
      
      public function setTreasureStrengthData(param1:TreasureItem) : void
      {
         var _loc6_:int = 0;
         if(param1 == null)
         {
            return;
         }
         this._strengthBtn.filters = [];
         this._strengthBtn.mouseEnabled = true;
         this._itemName.text = param1.name;
         this._forgeLv.text = "+" + param1.reinforce_level;
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         this._itemIcon.setItem(_loc2_,false,false,false,false);
         var _loc3_:int = param1.strengthLevelMax - param1.reinforce_level >= 10 ? 10 : int(param1.strengthLevelMax - param1.reinforce_level);
         var _loc4_:Template_Treasure = param1.template as Template_Treasure;
         var _loc5_:Array = param1.strengthInfo;
         if(_loc5_ == null)
         {
            this._strengthBtn.filters = [FilterLib.enbaleFilter];
            this._strengthBtn.mouseEnabled = false;
            return;
         }
         var _loc7_:int = int(param1.reinforce_level);
         var _loc8_:Array = (param1.template as Template_Treasure).strengthProperty;
         this.updateElementNum(param1.rebornElementNum);
      }
      
      public function updateElementNum(param1:int) : void
      {
         this._costMc1.updateLabelValue(String(param1));
      }
      
      public function clearStrengTreasureInfo() : void
      {
         this._itemName.text = "";
         this._forgeLv.text = "";
         this._itemIcon.clearInfo();
         this._introMaxLabel.text = "";
      }
   }
}

import flash.display.Sprite;
import flash.text.TextFormatAlign;
import game.manager.UIManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;

class CostComponent extends Sprite
{
   
   public var elementLable:Label;
   
   private var _labelValue:Label;
   
   public function CostComponent(param1:String, param2:String = "")
   {
      var _loc4_:UISkin = null;
      super();
      var _loc3_:UISkin = UIManager.getUISkin("level_bg");
      _loc3_.setSize(160,20);
      addChild(_loc3_);
      this.elementLable = new Label(param1,TextFormatLib.format_0xFFB932_12px);
      addChild(this.elementLable);
      if(param2 != "")
      {
         _loc4_ = UIManager.getUISkin(param2);
         _loc4_.x = 3;
         _loc4_.y = 1;
         addChild(_loc4_);
         this.elementLable.x = 20;
      }
      else
      {
         this.elementLable.width = 60;
         this.elementLable.autoSize = TextFormatAlign.CENTER;
      }
      this._labelValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
      this._labelValue.x = 70;
      this._labelValue.width = 70;
      this._labelValue.autoSize = TextFormatAlign.CENTER;
      addChild(this._labelValue);
   }
   
   public function updateLabelValue(param1:String) : void
   {
      this._labelValue.text = param1;
   }
}

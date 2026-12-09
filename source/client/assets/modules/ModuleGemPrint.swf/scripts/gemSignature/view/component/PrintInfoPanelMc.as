package gemSignature.view.component
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.items.framework.items.Gem;
   import game.manager.UIManager;
   import gemSignature.manager.GemPrintManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PrintInfoPanelMc extends Sprite
   {
      
      public var curItem:PrintSlotItem;
      
      public var nextItem:PrintSlotItem;
      
      public var curProperty:PrintPropertyItem;
      
      public var nextProperty:PrintPropertyItem;
      
      public var maxLv:Label;
      
      private var _costMc1:CostComponent;
      
      private var _costMc2:CostComponent;
      
      public var printBtn:Button;
      
      public function PrintInfoPanelMc()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(282,392);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("gemSignature.3"),TextFormatLib.format_0xebce82_12px);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.x = 12;
         _loc2_.y = 2;
         _loc2_.width = 242;
         this.addChild(_loc2_);
         this.curItem = new PrintSlotItem("fu_equip");
         this.curItem.x = 45;
         this.curItem.y = 32;
         this.addChild(this.curItem);
         this.nextItem = new PrintSlotItem("main_equip");
         this.nextItem.x = 160;
         this.nextItem.y = 32;
         this.addChild(this.nextItem);
         var _loc3_:UISkin = UIManager.getUISkin("arrow");
         _loc3_.x = 130;
         _loc3_.y = 58;
         this.addChild(_loc3_);
         this.curProperty = new PrintPropertyItem();
         this.curProperty.x = 10;
         this.curProperty.y = 148;
         this.addChild(this.curProperty);
         this.nextProperty = new PrintPropertyItem();
         this.nextProperty.x = 143;
         this.nextProperty.y = 148;
         this.addChild(this.nextProperty);
         this.maxLv = new Label("",TextFormatLib.format_0xebce82_12px);
         this.maxLv.autoSize = "center";
         this.maxLv.x = 5;
         this.maxLv.y = 236;
         this.maxLv.width = 280;
         this.addChild(this.maxLv);
         this._costMc1 = new CostComponent(Globalization.getString("gemSignature.5"),"sign_stone_small");
         this._costMc1.x = 65;
         this._costMc1.y = 276;
         this.addChild(this._costMc1);
         this._costMc2 = new CostComponent(Globalization.getString("gemSignature.4"));
         this._costMc2.x = 65;
         this._costMc2.y = 300;
         this.addChild(this._costMc2);
         this.printBtn = new Button(Globalization.getString("gemSignature.3"),null,70,UIManager.getMultiUISkin("button_big"));
         this.printBtn.x = 105;
         this.printBtn.y = 340;
         this.addChild(this.printBtn);
      }
      
      public function updateSignStone(param1:int) : void
      {
         this._costMc1.updateLabelValue(String(param1));
      }
      
      public function updateCost(param1:Gem) : void
      {
         if(!param1)
         {
            this._costMc2.updateLabelValue("");
            return;
         }
         var _loc2_:int = GemPrintManager.getPrintCost(param1);
         this._costMc2.updateLabelValue(String(_loc2_));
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

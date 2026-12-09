package blacksmith.ui.refresh
{
   import blacksmith.mc.TreasurePropertyMC;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class RefreshPropertyComponentBase extends Sprite
   {
      
      public static const MAX_PROPERTY_NUM:int = 8;
      
      public static const BG_WIDTH:int = 250;
      
      public static const BG_WIDTH2:int = 295;
      
      public static const BG_HEIGHT:int = 258;
      
      protected var smithItemSlot:Slot;
      
      protected var itemName:Label;
      
      protected var propertyLabel:Label;
      
      private var _allSelectBox:CheckBox;
      
      protected var allReplaceBtn:Button;
      
      protected var propertyMcArr:Array = [];
      
      private var _selectLayerArr:Array = [];
      
      public var changePropertyFun:Function;
      
      public var replaceFun:Function;
      
      public function RefreshPropertyComponentBase(param1:Boolean = true)
      {
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         var _loc6_:TreasurePropertyMC = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("board_bg");
         _loc2_.setSize(BG_WIDTH2,BG_HEIGHT);
         this.addChild(_loc2_);
         this.smithItemSlot = new Slot(UIManager.getUISkin("treasure1Slot"));
         this.smithItemSlot.x = 70;
         this.smithItemSlot.y = 8;
         this.addChild(this.smithItemSlot);
         this.itemName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.itemName.x = 124;
         this.itemName.y = 22;
         this.addChild(this.itemName);
         if(param1)
         {
            _loc4_ = UIManager.getUISkin("level_bg2");
            _loc4_.setSize(132,18);
            _loc4_.x = 6;
            _loc4_.y = 65;
            this.addChild(_loc4_);
            _loc5_ = new Label(Globalization.getString("treasureSmith.25"),TextFormatLib.format_0xFFB932_12px);
            _loc5_.x = 11;
            _loc5_.y = 64;
            this.addChild(_loc5_);
            this.propertyLabel = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading2);
            this.propertyLabel.x = 106;
            this.propertyLabel.y = 64;
            this.addChild(this.propertyLabel);
            this._allSelectBox = new CheckBox(Globalization.getString("treasureSmith.26"),TextFormatLib.format_0xFFB932_12px);
            this._allSelectBox.x = 230;
            this._allSelectBox.y = 65;
            this.addChild(this._allSelectBox);
            this._allSelectBox.addEventListener(MouseEvent.CLICK,this.onSelectAllHandler);
         }
         else
         {
            this.allReplaceBtn = new Button(Globalization.getString("treasureSmith.27"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
            this.allReplaceBtn.x = 222;
            this.allReplaceBtn.y = 65;
            this.addChild(this.allReplaceBtn);
            this.allReplaceBtn.visible = false;
            this.allReplaceBtn.addEventListener(MouseEvent.CLICK,this.onReplaceAllHandler);
         }
         var _loc3_:int = 0;
         while(_loc3_ < MAX_PROPERTY_NUM)
         {
            _loc6_ = new TreasurePropertyMC(_loc3_ + 1,param1);
            _loc6_.x = 7;
            _loc6_.y = 90 + _loc3_ * 20;
            this.propertyMcArr.push(_loc6_);
            _loc6_.propertyCheckBox && _loc6_.propertyCheckBox.addEventListener(MouseEvent.CLICK,this.onChangeLayer);
            _loc6_.replaceBtn && _loc6_.replaceBtn.addEventListener(MouseEvent.CLICK,this.onReplaceHandler);
            _loc3_++;
         }
      }
      
      private function onReplaceAllHandler(param1:MouseEvent) : void
      {
         this.replaceFun && this.replaceFun(0);
      }
      
      private function onReplaceHandler(param1:MouseEvent) : void
      {
         this.replaceFun && this.replaceFun((param1.target.parent as TreasurePropertyMC).propertyLayer);
      }
      
      private function onChangeLayer(param1:MouseEvent) : void
      {
         this.changePropertyFun && this.changePropertyFun();
      }
      
      private function onSelectAllHandler(param1:MouseEvent) : void
      {
         var _loc3_:TreasurePropertyMC = null;
         var _loc2_:int = 0;
         while(_loc2_ < MAX_PROPERTY_NUM)
         {
            _loc3_ = this.propertyMcArr[_loc2_];
            if(Boolean(_loc3_.propertyCheckBox) && _loc3_.isCanSelect)
            {
               _loc3_.propertyCheckBox.isCheck = this._allSelectBox.isCheck;
            }
            _loc2_++;
         }
         this.changePropertyFun && this.changePropertyFun();
      }
      
      private function removeAllPropertyMc() : void
      {
         var _loc1_:TreasurePropertyMC = null;
         for each(_loc1_ in this.propertyMcArr)
         {
            _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
            if(_loc1_.propertyCheckBox)
            {
               _loc1_.propertyCheckBox.isCheck = false;
            }
            _loc1_.isCanSelect = false;
         }
      }
      
      protected function showPropertyMc(param1:Item, param2:Boolean) : void
      {
      }
      
      protected function updateLayerProperty(param1:Item, param2:int, param3:Boolean = true) : void
      {
      }
      
      public function setPropertyData(param1:Item, param2:int) : void
      {
      }
      
      public function updateLayerBySmith(param1:Item, param2:Array) : void
      {
      }
      
      public function updateLayerByReplace(param1:Item, param2:Array, param3:int) : void
      {
      }
      
      public function clearPropertyInfo() : void
      {
         this.smithItemSlot.clearInfo();
         this.itemName.text = "";
         if(this.propertyLabel)
         {
            this.propertyLabel.text = "";
         }
         if(this._allSelectBox)
         {
            this._allSelectBox.isCheck = false;
         }
         if(this.allReplaceBtn)
         {
            this.allReplaceBtn.visible = false;
         }
         this.removeAllPropertyMc();
      }
      
      public function get selectLayerArr() : Array
      {
         var _loc1_:TreasurePropertyMC = null;
         this._selectLayerArr.length = 0;
         var _loc2_:int = 0;
         while(_loc2_ < MAX_PROPERTY_NUM)
         {
            _loc1_ = this.propertyMcArr[_loc2_];
            if(_loc1_.propertyCheckBox.isCheck)
            {
               this._selectLayerArr.push(_loc1_.propertyLayer);
            }
            _loc2_++;
         }
         return this._selectLayerArr;
      }
      
      public function resetLayerSelect() : void
      {
         var _loc1_:TreasurePropertyMC = null;
         if(this._allSelectBox)
         {
            this._allSelectBox.isCheck = false;
         }
         for each(_loc1_ in this.propertyMcArr)
         {
            if(_loc1_.propertyCheckBox)
            {
               _loc1_.propertyCheckBox.isCheck = false;
               _loc1_.isCanSelect = false;
            }
         }
      }
   }
}


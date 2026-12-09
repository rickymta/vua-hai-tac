package union.view.component
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class BuildItemLittleComp extends UISprite
   {
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _maxBtn:Button;
      
      private var _buildItem:UnionShopIcon;
      
      private var addBuildValue:Label;
      
      private var buildIcon:UISkin;
      
      private var valueLb:Label;
      
      public var curNum:int;
      
      public var curTempId:int;
      
      public var singlePrice:int;
      
      public var buildNum:int;
      
      public var itemOneId:int;
      
      public function BuildItemLittleComp()
      {
         super();
         this._buildItem = new UnionShopIcon();
         this._buildItem.x = 0;
         this._buildItem.y = 0;
         addChild(this._buildItem);
         this._reduceBtn = addChild(new ImgButton(UIManager.getMultiUISkin("minus"))) as ImgButton;
         this._reduceBtn.x = this._buildItem.x + 60;
         this._reduceBtn.y = this._buildItem.y + 5;
         this._numInput = addChild(new TextInput("",100)) as TextInput;
         this._numInput.x = this._reduceBtn.x + 30;
         this._numInput.y = this._reduceBtn.y + 2;
         this._numInput.restrict = "0-9";
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         this._addBtn = addChild(new ImgButton(UIManager.getMultiUISkin("plus"))) as ImgButton;
         this._addBtn.x = this._numInput.x + 110;
         this._addBtn.y = this._reduceBtn.y;
         this._maxBtn = new Button(Globalization.getString("user.2"),TextFormatLib.format_0xffb932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this._maxBtn.setTextOffset(0,-2);
         this._maxBtn.x = this._addBtn.x + 35;
         this._maxBtn.y = this._addBtn.y;
         addChild(this._maxBtn);
         this.addBuildValue = new Label(Globalization.getString("unionShop.37"),TextFormatLib.format_0xffb932_12px);
         this.addBuildValue.x = this._reduceBtn.x + 40;
         this.addBuildValue.y = this._reduceBtn.y + 25;
         addChild(this.addBuildValue);
         this.buildIcon = UIManager.getUISkin("unionShopBuildIcon");
         this.buildIcon.x = this.addBuildValue.x + 70;
         this.buildIcon.y = this.addBuildValue.y + 2;
         addChild(this.buildIcon);
         this.valueLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.valueLb.x = this.buildIcon.x + 13;
         this.valueLb.y = this.addBuildValue.y;
         addChild(this.valueLb);
         this._reduceBtn.addEventListener(MouseEvent.CLICK,this.reduceHandler);
         this._addBtn.addEventListener(MouseEvent.CLICK,this.addHandler);
         this._maxBtn.addEventListener(MouseEvent.CLICK,this.maxHandler);
      }
      
      public function setItemInfo(param1:int, param2:int, param3:int) : void
      {
         this.curTempId = param1;
         this.curNum = param2;
         var _loc4_:* = ItemManager.getInstance().getItemTemplate(String(this.curTempId));
         var _loc5_:Item = ItemManager.getInstance().getItemInstanceByID(this.curTempId);
         this.itemOneId = _loc4_.id;
         var _loc6_:SlotTemplete = new SlotTemplete();
         _loc6_.tempID = this.curTempId;
         _loc6_.num = int(this.curNum);
         this.singlePrice = int(param3);
         this._buildItem.setItem(_loc6_,false,false,false,false);
         if(this.curNum >= 0)
         {
            this.updateCost(1);
         }
         else
         {
            this.updateCost(0);
         }
      }
      
      private function reduceHandler(param1:MouseEvent) : void
      {
         this.updateCost(int(this._numInput.text) - 1);
      }
      
      private function addHandler(param1:MouseEvent) : void
      {
         this.updateCost(int(this._numInput.text) + 1);
      }
      
      private function maxHandler(param1:MouseEvent) : void
      {
         this.updateCost(int(this.curNum));
      }
      
      private function onChangeText(param1:Event) : void
      {
         this.updateCost(int(this._numInput.text));
      }
      
      private function updateCost(param1:int = 1) : void
      {
         if(param1 <= 0)
         {
            this._numInput.text = String(0);
         }
         else if(param1 >= this.curNum)
         {
            this._numInput.text = String(this.curNum);
         }
         else
         {
            this._numInput.text = String(param1);
         }
         var _loc2_:int = int(this._numInput.text);
         this.buildNum = _loc2_;
         if(this.curNum == 1)
         {
            this._addBtn.enabled = false;
            this._reduceBtn.enabled = false;
            this._maxBtn.enabled = false;
         }
         else
         {
            if(_loc2_ < this.curNum)
            {
               this._addBtn.enabled = true;
               this._maxBtn.enabled = true;
            }
            else
            {
               this._addBtn.enabled = false;
               this._maxBtn.enabled = false;
            }
            if(_loc2_ > 1)
            {
               this._reduceBtn.enabled = true;
            }
            else
            {
               this._reduceBtn.enabled = false;
            }
         }
         this.valueLb.text = String(_loc2_ * int(this.singlePrice));
      }
   }
}


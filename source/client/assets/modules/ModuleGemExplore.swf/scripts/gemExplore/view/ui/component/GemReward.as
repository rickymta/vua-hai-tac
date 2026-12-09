package gemExplore.view.ui.component
{
   import flash.display.Sprite;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class GemReward extends Sprite
   {
      
      public var itemIcon:Icon;
      
      public var slot:Slot;
      
      public var saleText:TextButton;
      
      private var _id:int;
      
      private var _itemId:int = 0;
      
      public function GemReward()
      {
         super();
         this.itemIcon = new Icon();
         this.slot = new Slot();
         this.slot.width = 48;
         this.slot.height = 48;
         this.addChild(this.slot);
         this.saleText = new TextButton(Globalization.baoshimaichu,32,TextFormatLib.greenNormal_12px,[],65280,65280);
         this.saleText.x = 8;
         this.saleText.y = 48;
         this.addChild(this.saleText);
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get itemId() : int
      {
         return this._itemId;
      }
      
      public function set itemId(param1:int) : void
      {
         this._itemId = param1;
      }
   }
}


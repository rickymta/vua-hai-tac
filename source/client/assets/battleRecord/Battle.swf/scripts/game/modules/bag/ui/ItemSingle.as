package game.modules.bag.ui
{
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class ItemSingle extends UISprite
   {
      
      public var item:Slot;
      
      public var chooseBtn:RadioButton;
      
      public var itemId:String;
      
      public function ItemSingle()
      {
         super();
         this.item = new Slot();
         this.item.x = 20;
         this.item.y = 20;
         addChild(this.item);
         this.chooseBtn = new RadioButton("");
         this.chooseBtn.x = 35;
         this.chooseBtn.y = 72;
         addChild(this.chooseBtn);
         this.chooseBtn.gpName = "choose";
      }
      
      public function setData(param1:String, param2:int = 0) : void
      {
         var _loc3_:SlotTemplete = new SlotTemplete();
         var _loc4_:Array = param1.split("|");
         _loc3_.tempID = _loc4_[0];
         this.itemId = _loc4_[0];
         this.item.setItem(_loc3_,false,false,false,false);
         this.item._itemNum_txt.text = String(_loc4_[1]);
         if(param2 == 0)
         {
            this.chooseBtn.isCheck = true;
         }
         else
         {
            this.chooseBtn.isCheck = false;
         }
      }
   }
}


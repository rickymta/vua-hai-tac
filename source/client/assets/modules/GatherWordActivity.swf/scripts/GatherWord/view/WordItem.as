package GatherWord.view
{
   import game.data.MainData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class WordItem extends UISprite
   {
      
      public var item:Slot;
      
      public var textNum:Label;
      
      public function WordItem()
      {
         super();
         this.item = new Slot();
         this.addChild(this.item);
         this.textNum = new Label("",TextFormatLib.format_0xFFFFFF_12px_songti,[FilterLib.glow_0x272727]);
         this.textNum.x = 13;
         this.textNum.y = 45;
         this.addChild(this.textNum);
      }
      
      public function setData(param1:Array) : void
      {
         var _loc2_:SlotTemplete = new SlotTemplete();
         _loc2_.tempID = param1[0];
         var _loc3_:int = int(MainData.getInstance().bagData.userBag.numItems(int(param1[0])));
         _loc2_.num = 1;
         this.item.setItem(_loc2_,false,false,false,false);
         this.textNum.text = _loc3_ + "/" + int(param1[1]);
         this.textNum.x = 51 / 2 - this.textNum.width / 2;
         if(_loc3_ < int(param1[1]))
         {
            this.textNum.textColor = 16711680;
         }
         else
         {
            this.textNum.textColor = 65280;
         }
      }
      
      override public function get width() : Number
      {
         return 51;
      }
      
      override public function get height() : Number
      {
         return 58;
      }
   }
}


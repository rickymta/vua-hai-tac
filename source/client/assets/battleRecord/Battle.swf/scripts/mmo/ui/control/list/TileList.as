package mmo.ui.control.list
{
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.ItemRender;
   
   public class TileList extends List
   {
      
      protected var vgap:int = 0;
      
      protected var sumWidth:int = 0;
      
      protected var columnCount:int;
      
      protected var lastRowSumWidth:int = 0;
      
      public function TileList(param1:int, param2:int = 22, param3:ClassFactory = null, param4:int = 1, param5:int = 0, param6:int = 0)
      {
         super(param1,param2,param3,param5);
         this.columnCount = param4;
         this.vgap = param6;
      }
      
      override protected function addItemAndResetSumPosition(param1:ItemRender, param2:int, param3:int) : void
      {
         param1.x = this.sumWidth;
         param1.y = sumHight;
         this.sumWidth += this.rowWidth + this.vgap;
         if(param2 != 0 && param2 % this.columnCount == 0)
         {
            param1.x = 0;
            this.sumWidth = this.rowWidth + this.vgap;
            sumHight += this.rowHeight + this.hgap;
            param1.y = sumHight;
         }
      }
      
      override protected function removeItemAndResetSumPosition(param1:ItemRender, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:ItemRender = null;
         if(param2 % this.columnCount == 0)
         {
            _loc4_ = int(this.itemRenderArr.length);
            this.sumWidth = param2 == 0 ? 0 : int((this.rowHeight + this.hgap) * this.columnCount);
            sumHight -= this.rowHeight + this.hgap;
            return;
         }
         this.sumWidth -= this.rowWidth + this.vgap;
      }
      
      override protected function updateList() : void
      {
         var _loc3_:ItemRender = null;
         var _loc1_:int = int(this.itemRenderArr.length);
         this.sumWidth = 0;
         sumHight = 0;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.itemRenderArr[_loc2_] as ItemRender;
            this.addItemAndResetSumPosition(_loc3_,_loc2_,_loc2_);
            _loc2_++;
         }
      }
      
      override public function clearAll() : void
      {
         super.clearAll();
         this.sumWidth = 0;
      }
   }
}


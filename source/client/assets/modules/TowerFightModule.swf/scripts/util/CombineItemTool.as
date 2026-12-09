package util
{
   import mmo.ui.control.slot.SlotTemplete;
   
   public class CombineItemTool
   {
      
      public function CombineItemTool()
      {
         super();
      }
      
      public static function combineSame(param1:Vector.<SlotTemplete>) : Vector.<SlotTemplete>
      {
         var _loc2_:uint = 0;
         var _loc4_:Array = null;
         var _loc7_:SlotTemplete = null;
         var _loc8_:uint = 0;
         var _loc9_:int = 0;
         _loc2_ = param1.length;
         var _loc3_:Vector.<SlotTemplete> = new Vector.<SlotTemplete>();
         var _loc5_:Object = new Object();
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            if(_loc5_[param1[_loc6_].tempID] != 1)
            {
               _loc4_ = sameItems(param1,param1[_loc6_].tempID);
               if(_loc4_.length == 1)
               {
                  _loc3_.push(param1[_loc6_]);
               }
               else
               {
                  _loc7_ = new SlotTemplete();
                  _loc7_.tempID = param1[_loc6_].tempID;
                  _loc8_ = 0;
                  _loc9_ = 0;
                  while(_loc9_ < _loc4_.length - 1)
                  {
                     _loc8_ += param1[_loc6_].num;
                     _loc9_++;
                  }
                  _loc7_.num = _loc8_;
                  _loc3_.push(_loc7_);
               }
            }
            _loc5_[param1[_loc6_].tempID] = 1;
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function combineSameWithTwo(param1:Vector.<SlotTemplete>, param2:Vector.<SlotTemplete>) : Vector.<SlotTemplete>
      {
         var _loc3_:uint = 0;
         var _loc4_:Vector.<SlotTemplete> = param1.concat(param2);
         return combineSame(_loc4_);
      }
      
      public static function sameItems(param1:Vector.<SlotTemplete>, param2:uint) : Array
      {
         var _loc3_:Array = [];
         var _loc4_:uint = param1.length;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(param1[_loc5_].tempID == param2)
            {
               _loc3_.push(_loc5_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function searchSameItem(param1:Vector.<SlotTemplete>, param2:uint) : int
      {
         var _loc3_:uint = param1.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param1[_loc4_].tempID == param2)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return -1;
      }
   }
}


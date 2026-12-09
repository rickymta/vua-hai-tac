package util
{
   import game.data.MainData;
   import game.items.framework.interfaces.IBasicInterface;
   
   public class ModelUtilities
   {
      
      public function ModelUtilities()
      {
         super();
      }
      
      public static function timeStringToArray(param1:String) : Array
      {
         var _loc2_:String = param1.substring(0,4);
         var _loc3_:String = param1.substring(4,6);
         var _loc4_:String = param1.substring(6,8);
         var _loc5_:String = param1.substring(8,10);
         var _loc6_:String = param1.substring(10,12);
         var _loc7_:String = param1.substring(12,14);
         return [_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_];
      }
      
      public static function timeArrayToNumber(param1:Array) : Number
      {
         var _loc2_:Number = Number(param1[1]);
         var _loc3_:Date = new Date(Number(param1[0]),--_loc2_,Number(param1[2]),Number(param1[3]),Number(param1[4]),Number(param1[5]));
         return _loc3_.getTime();
      }
      
      public static function timeStringToNumber(param1:String) : Number
      {
         return timeArrayToNumber(timeStringToArray(param1));
      }
      
      public static function hoursMinSecTimeStringToNumber(param1:String, param2:Number) : Number
      {
         var _loc3_:Number = Number(param1.substring(0,2));
         var _loc4_:Number = Number(param1.substring(2,4));
         var _loc5_:Number = Number(param1.substring(4,6));
         var _loc6_:Date = new Date();
         _loc6_.setTime(param2);
         _loc6_.setHours(_loc3_,_loc4_,_loc5_);
         return _loc6_.time;
      }
      
      public static function bagFull(param1:IBasicInterface, param2:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc3_:int = MainData.getInstance().bagData.userBag.getLastGridsNum();
         if(param1.maxStacking == 1)
         {
            return param2 > _loc3_;
         }
         _loc4_ = MainData.getInstance().bagData.getNumItemByItemTemplate(param1.id);
         _loc5_ = _loc4_ % param1.maxStacking;
         _loc6_ = int(Math.ceil((_loc5_ + param2) / param1.maxStacking));
         if(_loc5_ != 0)
         {
            _loc6_--;
         }
         return _loc6_ > _loc3_;
      }
   }
}


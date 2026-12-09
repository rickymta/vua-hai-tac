package mmo.utils
{
   import flash.net.LocalConnection;
   
   public class Helps
   {
      
      public function Helps()
      {
         super();
      }
      
      public static function setBit(param1:*, param2:int) : int
      {
         return param1 | 1 << param2;
      }
      
      public static function GetBit(param1:uint, param2:int) : int
      {
         return (param1 & 1 << param2) >> param2;
      }
      
      public static function setHighLow(param1:int, param2:int) : uint
      {
         return param1 << 16 | param2;
      }
      
      public static function getLow(param1:uint) : int
      {
         return param1 << 16 >> 16;
      }
      
      public static function getHigh(param1:uint) : int
      {
         return param1 >> 16;
      }
      
      public static function initXmlToObj(param1:XML, param2:String) : Object
      {
         var _loc4_:XML = null;
         var _loc3_:Object = new Object();
         for each(_loc4_ in param1.elements())
         {
            _loc3_[_loc4_[param2]] = _loc4_;
         }
         return _loc3_;
      }
      
      public static function getSwfNameForPath(param1:int, param2:String) : String
      {
         return param2 + "/" + getSwfName(param1);
      }
      
      public static function getSwfName(param1:int) : String
      {
         var _loc2_:String = param1.toString();
         _loc2_ = "0000".substr(0,5 - _loc2_.length) + _loc2_;
         return _loc2_ + ".swf";
      }
      
      public static function getUID() : String
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = [48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70];
         var _loc2_:Array = new Array(36);
         var _loc3_:* = 0;
         _loc4_ = 0;
         while(_loc4_ < 8)
         {
            var _loc8_:Number;
            _loc2_[_loc8_ = _loc3_++] = _loc1_[Math.floor(Math.random() * 16)];
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_[_loc8_ = _loc3_++] = 45;
            _loc5_ = 0;
            while(_loc5_ < 4)
            {
               var _loc9_:Number;
               _loc2_[_loc9_ = _loc3_++] = _loc1_[Math.floor(Math.random() * 16)];
               _loc5_++;
            }
            _loc4_++;
         }
         _loc2_[_loc8_ = _loc3_++] = 45;
         var _loc6_:Number = new Date().getTime();
         var _loc7_:String = ("0000000" + _loc6_.toString(16).toUpperCase()).substr(-8);
         _loc4_ = 0;
         while(_loc4_ < 8)
         {
            _loc2_[_loc9_ = _loc3_++] = _loc7_.charCodeAt(_loc4_);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_[_loc9_ = _loc3_++] = _loc1_[Math.floor(Math.random() * 16)];
            _loc4_++;
         }
         return String.fromCharCode.apply(null,_loc2_);
      }
      
      public static function GC() : void
      {
         try
         {
            new LocalConnection().connect("GC");
            new LocalConnection().connect("GC");
         }
         catch(e:Error)
         {
            trace("gc");
         }
      }
   }
}


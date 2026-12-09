package game.modules.battle.util
{
   import flash.utils.getQualifiedClassName;
   
   public class NameTool
   {
      
      private static var _counter:uint = 0;
      
      public function NameTool()
      {
         super();
      }
      
      public static function createUniqueName(param1:Object) : String
      {
         var _loc2_:String = "";
         if(param1)
         {
            _loc2_ = getQualifiedClassName(param1);
         }
         else
         {
            _loc2_ = Math.random().toString();
         }
         return _loc2_ + counter;
      }
      
      private static function get counter() : uint
      {
         if(_counter < uint.MAX_VALUE)
         {
            var _loc2_:Number = _counter + 1;
            _counter = _loc2_;
         }
         else
         {
            _counter = 1;
         }
         return _counter - 1;
      }
   }
}


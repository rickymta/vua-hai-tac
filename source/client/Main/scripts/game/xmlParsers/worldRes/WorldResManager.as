package game.xmlParsers.worldRes
{
   import flash.utils.ByteArray;
   
   public class WorldResManager
   {
      
      private static var resIdToIndex:Object = new Object();
      
      private static var _data:XML = null;
      
      private static var worldResArr:Array = null;
      
      public function WorldResManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         _data = param1;
      }
      
      public static function getWorldRes(param1:uint) : WorldRes
      {
         if(!worldResArr)
         {
            getAllWorldRes();
         }
         return worldResArr[resIdToIndex[param1.toString()]];
      }
      
      public static function getAllWorldRes() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:XML = null;
         var _loc1_:WorldRes = null;
         if(!worldResArr)
         {
            worldResArr = new Array();
            _loc2_ = 0;
            for each(_loc3_ in _data.worldres)
            {
               resIdToIndex[_loc3_.@resId.toString()] = _loc2_;
               worldResArr.push(new WorldRes(_loc3_.@resId,_loc3_.@iconId,_loc3_.@level,_loc3_.@income,_loc3_.@ForceId,_loc3_.@needLevel,_loc3_.@GuildLevel,_loc3_.@campName,_loc3_.@desc,_loc3_.@resName));
               _loc2_++;
            }
         }
         return worldResArr;
      }
      
      public static function getAllWorldResClone() : Array
      {
         if(!worldResArr)
         {
            getAllWorldRes();
         }
         return clone(worldResArr) as Array;
      }
      
      private static function clone(param1:Object) : Object
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
   }
}


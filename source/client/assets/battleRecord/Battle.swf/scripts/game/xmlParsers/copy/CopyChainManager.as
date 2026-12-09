package game.xmlParsers.copy
{
   public final class CopyChainManager
   {
      
      private static var _xml:XML;
      
      public function CopyChainManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public static function getNextCopiesByID(param1:int) : Array
      {
         var data:XML = null;
         var cid:int = param1;
         data = _xml.children().(@id == cid)[0];
         if(!data || data.@nextCopy.toString() == "")
         {
            return [];
         }
         return data.@nextCopy.toString().split(",");
      }
      
      public static function getPrevCopiesByID(param1:int) : Array
      {
         var data:XML = null;
         var cid:int = param1;
         data = _xml.children().(@id == cid)[0];
         if(!data || data.@prevCopy.toString() == "")
         {
            return [];
         }
         return data.@prevCopy.toString().split(",");
      }
      
      public static function hasNext(param1:int) : Boolean
      {
         return Boolean(getNextCopiesByID(param1).length);
      }
      
      public static function hasPrev(param1:int) : Boolean
      {
         return Boolean(getPrevCopiesByID(param1).length);
      }
   }
}


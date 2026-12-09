package game.xmlParsers.copy
{
   public final class CopyChooserManager
   {
      
      private static var _xml:XML;
      
      public function CopyChooserManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public static function getCopiesByChooserID(param1:int) : Array
      {
         var list:XMLList = null;
         var xml:XML = null;
         var id:int = param1;
         list = _xml.copy_choose.(@id == id);
         if(!list.length())
         {
            throw new Error("指定id的副本选择表不存在：" + id);
         }
         xml = list[0];
         if(xml.@copies == "")
         {
            return [];
         }
         return xml.@copies.toString().split(",");
      }
   }
}


package game.xmlParsers.copyPrize
{
   import game.manager.XmlManager;
   
   public class CopyPrizeManager
   {
      
      private static var _instance:CopyPrizeManager;
      
      private var _xml:XML;
      
      public function CopyPrizeManager()
      {
         super();
         this._xml = XmlManager.copyPrize;
      }
      
      public static function get instance() : CopyPrizeManager
      {
         return _instance = _instance || new CopyPrizeManager();
      }
      
      public function isConfigCopyPrize(param1:int) : Boolean
      {
         var list:XMLList = null;
         var copyId:int = param1;
         list = this._xml.copyPrize.(@copyId == copyId);
         return Boolean(list.length());
      }
   }
}


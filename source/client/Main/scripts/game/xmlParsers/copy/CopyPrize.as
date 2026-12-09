package game.xmlParsers.copy
{
   import game.manager.XmlManager;
   
   public class CopyPrize
   {
      
      private static var _instance:CopyPrize;
      
      private var _xml:XML;
      
      public function CopyPrize()
      {
         super();
         this._xml = XmlManager.copyPrizeType;
      }
      
      public static function get instance() : CopyPrize
      {
         _instance = _instance || new CopyPrize();
         return _instance;
      }
      
      public function getCopyPrizeScroes(param1:int) : int
      {
         var prizeId:int = param1;
         return int(this._xml.prize.(@prizeId == prizeId).@scores);
      }
   }
}


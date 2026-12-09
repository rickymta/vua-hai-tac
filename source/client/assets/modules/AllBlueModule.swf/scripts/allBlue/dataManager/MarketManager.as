package allBlue.dataManager
{
   import game.manager.XmlManager;
   
   public class MarketManager
   {
      
      private static var _instance:MarketManager;
      
      private var _xml:XML;
      
      public function MarketManager()
      {
         super();
         this._xml = XmlManager.getXml("dish");
      }
      
      public static function get instance() : MarketManager
      {
         _instance = _instance || new MarketManager();
         return _instance;
      }
      
      public function getDealNeedItemInfo(param1:int) : Array
      {
         var dealList:XMLList = null;
         var tempId:int = param1;
         dealList = this._xml.dish.(@tempId == tempId);
         return [int(dealList.@needItemId),int(dealList.@needItemNum),int(dealList.@getItemNum)];
      }
   }
}


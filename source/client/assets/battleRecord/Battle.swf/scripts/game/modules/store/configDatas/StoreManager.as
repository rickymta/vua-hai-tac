package game.modules.store.configDatas
{
   public final class StoreManager
   {
      
      public function StoreManager()
      {
         super();
      }
      
      public static function initStoreInfo(param1:XML, param2:XML) : void
      {
         StoreItemInfo.initXML(param1.copy());
         SellerInfo.initXML(param2.copy());
      }
      
      public static function getSellerInfo(param1:int) : SellerInfo
      {
         return SellerInfo.getSellerInfo(param1);
      }
      
      public static function getStoreItemInfo(param1:int) : StoreItemInfo
      {
         return StoreItemInfo.getStoreItemInfo(param1);
      }
      
      public static function getStoreItemInfoByStorePlace(param1:int, param2:int) : StoreItemInfo
      {
         return SellerInfo.getSellerInfo(param2).goods[param1 - 1];
      }
   }
}


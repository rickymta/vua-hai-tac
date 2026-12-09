package game.modules.store.configDatas
{
   import flash.utils.Dictionary;
   
   public class StoreItemInfo
   {
      
      private static const instanceMap:Dictionary = new Dictionary();
      
      private var _id:int;
      
      private var _itemTemplateID:int;
      
      private var _maxStock:int = -1;
      
      private var _currencyType:int;
      
      private var _cost:int;
      
      private var _needItemTemplate:int;
      
      public var refresh_time:Number;
      
      public var bought_num:int;
      
      public function StoreItemInfo(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Multiton)
      {
         super();
         this._id = param1;
         this._itemTemplateID = param2;
         this._maxStock = param3;
         this._currencyType = param4;
         this._cost = param5;
         this._needItemTemplate = param6;
      }
      
      public static function getStoreItemInfo(param1:int) : StoreItemInfo
      {
         if(!instanceMap[param1])
         {
            throw new Error("商人卖出的商品id:" + param1 + "在商品表中并不存在");
         }
         return instanceMap[param1];
      }
      
      public static function initXML(param1:XML) : void
      {
         var _loc2_:XML = null;
         for each(_loc2_ in param1.children())
         {
            instanceMap[_loc2_.@id.toString()] = new StoreItemInfo(_loc2_.@id,_loc2_.@itemTemplateID,_loc2_.@stock,_loc2_.@currencyType,_loc2_.@cost,_loc2_.@needItemTemplate,new Multiton());
         }
      }
      
      public function get itemTemplateID() : int
      {
         return this._itemTemplateID;
      }
      
      public function set itemTemplateID(param1:int) : void
      {
         this._itemTemplateID = param1;
      }
      
      public function get maxStock() : int
      {
         return this._maxStock;
      }
      
      public function set maxStock(param1:int) : void
      {
         this._maxStock = param1;
      }
      
      public function get currencyType() : int
      {
         return this._currencyType;
      }
      
      public function set currencyType(param1:int) : void
      {
         this._currencyType = param1;
      }
      
      public function get cost() : int
      {
         return this._cost;
      }
      
      public function set cost(param1:int) : void
      {
         this._cost = param1;
      }
      
      public function get needItemTemplate() : int
      {
         return this._needItemTemplate;
      }
      
      public function set needItemTemplate(param1:int) : void
      {
         this._needItemTemplate = param1;
      }
   }
}

class Multiton
{
   
   public function Multiton()
   {
      super();
   }
}

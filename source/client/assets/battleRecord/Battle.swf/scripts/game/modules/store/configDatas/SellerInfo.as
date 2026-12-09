package game.modules.store.configDatas
{
   import flash.utils.Dictionary;
   
   public class SellerInfo
   {
      
      private static const instanceMap:Dictionary = new Dictionary();
      
      private var _id:int;
      
      private var _name:String;
      
      private var _freshTime:Number;
      
      private var _goods:Vector.<StoreItemInfo>;
      
      public function SellerInfo(param1:int, param2:String, param3:Number, param4:Array, param5:Multiton)
      {
         var _loc6_:int = 0;
         var _loc7_:StoreItemInfo = null;
         super();
         this._id = param1;
         this._name = param2;
         this._freshTime = param3;
         this._goods = Vector.<StoreItemInfo>([]);
         for each(_loc6_ in param4)
         {
            _loc7_ = StoreItemInfo.getStoreItemInfo(_loc6_);
            _loc7_.refresh_time = param3;
            this._goods.push(_loc7_);
         }
      }
      
      public static function initXML(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:Array = null;
         for each(_loc2_ in param1.children())
         {
            if(_loc2_.@id.toString() != "")
            {
               _loc3_ = [];
               if(_loc2_.@goods.toString() == "")
               {
                  _loc3_ = [];
               }
               else
               {
                  _loc3_ = _loc2_.@goods.toString().split(",");
               }
               instanceMap[_loc2_.@id.toString()] = new SellerInfo(_loc2_.@id,_loc2_.@name,_loc2_.@freshTime,_loc3_,new Multiton());
            }
         }
      }
      
      public static function getSellerInfo(param1:int) : SellerInfo
      {
         return instanceMap[param1];
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get freshTime() : Number
      {
         return this._freshTime;
      }
      
      public function get goods() : Vector.<StoreItemInfo>
      {
         return this._goods;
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

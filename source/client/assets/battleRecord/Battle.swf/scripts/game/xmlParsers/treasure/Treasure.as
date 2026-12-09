package game.xmlParsers.treasure
{
   public class Treasure
   {
      
      private static var instance:Treasure;
      
      private static var _xml:XML;
      
      private var _protoData:XML;
      
      public function Treasure(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化TalkEvent类，请使用getTreasure方法得到Treasure类的实例");
         }
      }
      
      internal static function getTreasure(param1:int) : Treasure
      {
         var protoData:XML = null;
         var treasureId:int = param1;
         protoData = _xml.treasure.(@id == treasureId)[0];
         if(!protoData)
         {
            throw new Error("错误的藏宝图id：" + treasureId);
         }
         instance = instance || new Treasure(new Singlton());
         instance._protoData = protoData;
         return instance;
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public function get name() : String
      {
         return this._protoData.@name.toString();
      }
      
      public function get refreshCostExperience() : int
      {
         return this._protoData.@refreshCostExperience;
      }
      
      public function get icoUrl() : String
      {
         return this._protoData.@icon.toString();
      }
      
      public function get belly() : int
      {
         return int(this._protoData.@belly);
      }
      
      public function get prestige() : int
      {
         return int(this._protoData.@prestige);
      }
      
      public function get itemIds() : Array
      {
         return this._protoData.@itemIds.toString().split(",");
      }
      
      public function get openLevel() : int
      {
         return int(this._protoData.@openLevel);
      }
      
      public function get treasureLevel() : int
      {
         return this._protoData.@treasureLevel;
      }
   }
}

class Singlton
{
   
   public function Singlton()
   {
      super();
   }
}

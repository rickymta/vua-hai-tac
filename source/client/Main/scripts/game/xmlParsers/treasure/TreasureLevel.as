package game.xmlParsers.treasure
{
   public class TreasureLevel
   {
      
      private static var instance:TreasureLevel;
      
      private static var _xml:XML;
      
      private var _protoData:XML;
      
      public function TreasureLevel(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化TreasureLevel类，请使用getTreasureLevel方法得到TreasureLevel类的实例");
         }
      }
      
      internal static function getTreasureLevelById(param1:int) : TreasureLevel
      {
         var protoData:XML = null;
         var treasureLevelId:int = param1;
         protoData = _xml.treasure_level.(@id == treasureLevelId)[0];
         if(!protoData)
         {
            throw new Error("错误的Treasure level id：" + treasureLevelId);
         }
         instance = instance || new TreasureLevel(new Singlton());
         instance._protoData = protoData;
         return instance;
      }
      
      internal static function getTreasureLevelByLevel(param1:int) : TreasureLevel
      {
         var protoData:XML = null;
         var level:int = param1;
         protoData = _xml.treasure_level.(@level == level)[0];
         if(!protoData)
         {
            throw new Error("错误的Treasure level：" + level);
         }
         instance = instance || new TreasureLevel(new Singlton());
         instance._protoData = protoData;
         return instance;
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public function get cloakIds() : Array
      {
         return this._protoData.@cloakIds.toString().split(",");
      }
      
      public function get hatIds() : Array
      {
         return this._protoData.@hatIds.toString().split(",");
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

package game.xmlParsers.copy
{
   public class Monstersquad
   {
      
      private static var _xml:XML;
      
      public static const NORMAL:int = 1;
      
      public static const NPC:int = 2;
      
      private static var _instanceMap:Object = {};
      
      private var _protoData:XML;
      
      public function Monstersquad(param1:Multiton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化");
         }
      }
      
      public static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      internal static function getMonstersquad(param1:int) : Monstersquad
      {
         var protoData:XML = null;
         var m:Monstersquad = null;
         var id:int = param1;
         protoData = _xml.team.(@id == id)[0];
         if(!protoData)
         {
            throw new Error("错误的怪物小队id：" + id);
         }
         m = getInstance(protoData.@type.toString());
         m._protoData = protoData;
         return m;
      }
      
      private static function getInstance(param1:int) : Monstersquad
      {
         if(!_instanceMap[param1])
         {
            _instanceMap[param1] = new Monstersquad(new Multiton());
         }
         return _instanceMap[param1];
      }
      
      public function get id() : int
      {
         return this._protoData.@id;
      }
      
      public function get type() : int
      {
         return this._protoData.@type;
      }
      
      public function get formID() : int
      {
         return this._protoData.@formID;
      }
      
      public function get level() : int
      {
         return this._protoData.@level;
      }
      
      public function get monsterID() : Array
      {
         var _loc1_:String = this._protoData.@monsterID;
         _loc1_ = _loc1_.replace(/&#xA;/g,"");
         _loc1_ = _loc1_.replace(/\s/g,"");
         _loc1_ = _loc1_.replace(/A/g,"10000");
         _loc1_ = _loc1_.replace(/B/g,"100000");
         return _loc1_.split(",");
      }
      
      public function get bossID() : String
      {
         return this._protoData.@bossID.toString();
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

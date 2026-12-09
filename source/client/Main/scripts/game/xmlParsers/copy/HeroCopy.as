package game.xmlParsers.copy
{
   public class HeroCopy extends AbstractCopy
   {
      
      private static var _xml:XML;
      
      private static var objectMap:Object = {};
      
      public function HeroCopy(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化HeroCopy类，请使用getHeroCopy方法得到HeroCopy类的实例");
         }
      }
      
      internal static function getHeroCopy(param1:int) : HeroCopy
      {
         var protoData:XML = null;
         var copyID:int = param1;
         protoData = _xml.herocopy.(@id == copyID)[0];
         if(!protoData)
         {
            throw new Error("错误的副本id：" + copyID);
         }
         if(!objectMap[copyID])
         {
            objectMap[copyID] = new HeroCopy(new Singlton());
            objectMap[copyID]._protoData = protoData;
         }
         return objectMap[copyID];
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public function get face() : String
      {
         return _protoData.@heroFace;
      }
      
      public function get hidRequired() : int
      {
         return _protoData.@hidRequired;
      }
      
      override public function get name() : String
      {
         return _protoData.@hcopyName;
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

package game.xmlParsers.copy
{
   public class EliteCopy extends AbstractCopy
   {
      
      private static var _xml:XML;
      
      private static var objectMap:Object = {};
      
      public function EliteCopy(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化EliteCopy类，请使用getEliteCopy方法得到EliteCopy类的实例");
         }
      }
      
      internal static function getEliteCopy(param1:int) : EliteCopy
      {
         var protoData:XML = null;
         var copyID:int = param1;
         protoData = _xml.elitecopy.(@id == copyID)[0];
         if(!protoData)
         {
            throw new Error("错误的副本id：" + copyID);
         }
         if(!objectMap[copyID])
         {
            objectMap[copyID] = new EliteCopy(new Singlton());
            objectMap[copyID]._protoData = protoData;
         }
         return objectMap[copyID];
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public static function getFirstEliteCopyID() : int
      {
         return int(_xml.elitecopy[0].@id);
      }
      
      public static function getCanEnterListByProgress(param1:int) : Array
      {
         var _loc3_:XML = null;
         if(param1 == 0)
         {
            return [];
         }
         var _loc2_:Array = [];
         for each(_loc3_ in _xml.elitecopy)
         {
            if(Number(_loc3_.@id) > param1)
            {
               break;
            }
            _loc2_.push(Number(_loc3_.@id));
         }
         return _loc2_;
      }
      
      public function get prevCopyID() : int
      {
         return _xml.elitecopy.(@nextCopy == id).@id;
      }
      
      public function get nextCopyID() : int
      {
         return int(_protoData.@nextCopy);
      }
      
      public function get awards() : Array
      {
         return [awardBeLi,this.starStone,this.prestige,awardExperience,this.gold];
      }
      
      public function get items() : Array
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:String = awardItem;
         if(_loc1_ == "")
         {
            return [];
         }
         _loc2_ = _loc1_.split(",");
         _loc3_ = int(_loc2_.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_].split("|");
            _loc2_[_loc4_] = {
               "itemTemId":_loc5_[0],
               "descText":_loc5_[1]
            };
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function get gold() : int
      {
         return int(_protoData.@gold);
      }
      
      public function get starStone() : int
      {
         return int(_protoData.@starStone);
      }
      
      public function get flag() : String
      {
         return _protoData.@flag;
      }
      
      public function get prestige() : int
      {
         return _protoData.@prestige;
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

package game.xmlParsers.copy
{
   public class Copy extends AbstractCopy
   {
      
      private static var _xml:XML;
      
      private static var objectMap:Object = {};
      
      private const NUM_REFRESHPOINTS:int = 5;
      
      public function Copy(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化Copy类，请使用getCopy方法得到Copy类的实例");
         }
      }
      
      internal static function getCopy(param1:int) : Copy
      {
         var protoData:XML = null;
         var copyID:int = param1;
         protoData = _xml.copy.(@id == copyID)[0];
         if(!protoData)
         {
            throw new Error("错误的副本id：" + copyID);
         }
         if(!objectMap[copyID])
         {
            objectMap[copyID] = new Copy(new Singlton());
            objectMap[copyID]._protoData = protoData;
         }
         return objectMap[copyID];
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      internal static function getKeyArmies() : Array
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         for each(_loc2_ in _xml.children())
         {
            _loc3_ = int(_loc2_.@armyNeed);
            _loc3_ && _loc1_.push(_loc3_);
         }
         return _loc1_;
      }
      
      internal static function getKeyArmyOpenCopyID(param1:int) : int
      {
         var _loc2_:XML = null;
         if(getKeyArmies().indexOf(param1) == -1)
         {
            return 0;
         }
         for each(_loc2_ in _xml.children())
         {
            if(_loc2_.@armyNeed == param1)
            {
               return _loc2_.@id;
            }
         }
         return 0;
      }
      
      public function get armyNeed() : int
      {
         return _protoData.@armyNeed;
      }
      
      public function get taskNeed() : int
      {
         return _protoData.@taskNeed;
      }
      
      public function get bossIcon() : String
      {
         return _protoData.@bossIcon;
      }
      
      public function get bossName() : String
      {
         return _protoData.@bossName;
      }
      
      public function get bossLevel() : String
      {
         return _protoData.@bossLevel;
      }
      
      public function get bossInfo() : String
      {
         return _protoData.@bossInfo;
      }
      
      public function get eliteIcons() : Array
      {
         if(_protoData.@eliteIcons == "")
         {
            return [];
         }
         var _loc1_:String = _protoData.@eliteIcons;
         _loc1_ = _loc1_.replace(/A/g,"1000");
         _loc1_ = _loc1_.replace(/B/g,"10000");
         return _loc1_.split(",");
      }
      
      public function get corps() : String
      {
         return _protoData.@corps;
      }
      
      override public function get chooserID() : int
      {
         return _protoData.@chooserID;
      }
      
      public function get chooserUI() : String
      {
         return _protoData.@chooserUI;
      }
      
      public function get prizeId() : Array
      {
         if(_protoData.@prizeId == "")
         {
            return [];
         }
         return _protoData.@prizeId.split(",");
      }
      
      public function getBoxNumByScore(param1:int) : int
      {
         var _loc2_:Array = this.boxScores;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:* = _loc3_;
         while(_loc4_ > 0)
         {
            if(param1 >= int(_loc2_[_loc4_ - 1]))
            {
               return _loc4_;
            }
            _loc4_--;
         }
         return 0;
      }
      
      public function get boxScores() : Array
      {
         if(_protoData.@scores == "")
         {
            return [];
         }
         return _protoData.@scores.split(",");
      }
      
      public function get bronzeBoxInfo() : Array
      {
         if(_protoData.@bronzeBox == "")
         {
            return [];
         }
         return _protoData.@bronzeBox.split(",");
      }
      
      public function get silverBoxInfo() : Array
      {
         if(_protoData.@silverBox == "")
         {
            return [];
         }
         return _protoData.@silverBox.split(",");
      }
      
      public function get goldBoxInfo() : Array
      {
         if(_protoData.@goldBox == "")
         {
            return [];
         }
         return _protoData.@goldBox.split(",");
      }
      
      public function get platinaBoxInfo() : Array
      {
         if(_protoData.@platinaBox == "")
         {
            return [];
         }
         return _protoData.@platinaBox.split(",");
      }
      
      public function get bronzeBoxItem() : Array
      {
         if(_protoData.@bronzeBoxItem == "")
         {
            return [];
         }
         return _protoData.@bronzeBoxItem.split(",");
      }
      
      public function get silverBoxItem() : Array
      {
         if(_protoData.@silverBoxItem == "")
         {
            return [];
         }
         return _protoData.@silverBoxItem.split(",");
      }
      
      public function get goldBoxItem() : Array
      {
         if(_protoData.@goldBoxItem == "")
         {
            return [];
         }
         return _protoData.@goldBoxItem.split(",");
      }
      
      public function get platinaBoxItem() : Array
      {
         if(_protoData.@platinaBoxItem == "")
         {
            return [];
         }
         return _protoData.@platinaBoxItem.split(",");
      }
      
      public function get completeCopyScroes() : int
      {
         if(_protoData.@completeScores == "")
         {
            return 0;
         }
         return _protoData.@completeScores;
      }
      
      public function get refreshPoints() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = this.NUM_REFRESHPOINTS;
         var _loc3_:int = 1;
         while(_loc3_ <= _loc2_)
         {
            _loc1_.push(_xml.attribute("refresh_" + _loc3_).toString());
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getCopiesInSameCopyChooser() : Array
      {
         var list:XMLList = null;
         var arr:Array = null;
         var xml:XML = null;
         list = _xml.children().(@chooserID == id);
         arr = [];
         for each(xml in list)
         {
            arr.push(int(xml.@id));
         }
         return arr;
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

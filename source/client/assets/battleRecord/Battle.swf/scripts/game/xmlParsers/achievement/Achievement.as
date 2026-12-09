package game.xmlParsers.achievement
{
   public class Achievement
   {
      
      private static var _xml:XML;
      
      private static var _instance:Achievement;
      
      private var _protoData:XML;
      
      public function Achievement(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("只能通过getAchievementById方法得到该类实例.");
         }
      }
      
      internal static function getAchievementIdsByParentTypeId(param1:int) : Array
      {
         var ids:Array = null;
         var list:XMLList = null;
         var xml:XML = null;
         var parentTypeId:int = param1;
         ids = new Array();
         list = _xml.achieve.(@parentType == parentTypeId);
         for each(xml in list)
         {
            if(ids.indexOf(int(xml.@id)) == -1)
            {
               ids.push(int(xml.@id));
            }
         }
         return ids;
      }
      
      internal static function getAchievementIdsBySubTypeId(param1:int) : Array
      {
         var ids:Array = null;
         var list:XMLList = null;
         var xml:XML = null;
         var subTypeId:int = param1;
         ids = new Array();
         list = _xml.achieve.(@subType == subTypeId);
         for each(xml in list)
         {
            ids.push(int(xml.@id));
         }
         return ids;
      }
      
      internal static function getTotalScoreByParentTypeId(param1:int) : int
      {
         var list:XMLList = null;
         var totalScore:int = 0;
         var xml:XML = null;
         var parentTypeId:int = param1;
         list = _xml.achieve.(@parentType == parentTypeId);
         for each(xml in list)
         {
            totalScore += int(xml.@score);
         }
         return totalScore;
      }
      
      internal static function getTotalScoreBySubTypeId(param1:int) : int
      {
         var list:XMLList = null;
         var totalScore:int = 0;
         var xml:XML = null;
         var subTypeId:int = param1;
         list = _xml.achieve.(@subType == subTypeId);
         for each(xml in list)
         {
            totalScore += int(xml.@score);
         }
         return totalScore;
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      internal static function getAchievementById(param1:int) : Achievement
      {
         var protoData:XML = null;
         var achievementId:int = param1;
         protoData = _xml.achieve.(@id == achievementId)[0];
         if(!protoData)
         {
            throw new Error("错误成就id：" + achievementId);
         }
         _instance = _instance || new Achievement(new Singlton());
         _instance._protoData = protoData;
         return _instance;
      }
      
      public function get id() : int
      {
         return this._protoData.@id;
      }
      
      public function get itemIds() : Array
      {
         return this._protoData.@itemId.split(",");
      }
      
      public function get experience() : int
      {
         return this._protoData.@experience;
      }
      
      public function get prestige() : int
      {
         return this._protoData.@prestige;
      }
      
      public function get gold() : int
      {
         return this._protoData.@gold;
      }
      
      public function get isHide() : Boolean
      {
         return this._protoData.@isHide == 1;
      }
      
      public function get completeMaxValue() : int
      {
         var _loc1_:Array = this._protoData.@completeArray.toString().split("|");
         return _loc1_[_loc1_.length - 1];
      }
      
      public function get completeArray() : String
      {
         return this._protoData.@completeArray.toString();
      }
      
      public function get isShowDetail() : Boolean
      {
         return this._protoData.@isShowDetail == "1";
      }
      
      public function get belly() : int
      {
         return this._protoData.@belly;
      }
      
      public function get bgColor() : String
      {
         return this._protoData.@bgColor.toString();
      }
      
      public function get score() : int
      {
         return this._protoData.@score;
      }
      
      public function get title() : int
      {
         if(this._protoData.@title == "")
         {
            return -1;
         }
         return this._protoData.@title;
      }
      
      public function get htid() : String
      {
         return this._protoData.@htid;
      }
      
      public function get name() : String
      {
         return this._protoData.@name;
      }
      
      public function get des() : String
      {
         return this._protoData.@des;
      }
      
      public function get icoUrl() : String
      {
         return this._protoData.@icoUrl;
      }
      
      public function get parentType() : int
      {
         return this._protoData.@parentType;
      }
      
      public function get subType() : int
      {
         return this._protoData.@subType;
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

package game.xmlParsers.copy
{
   import game.items.ItemManager;
   
   public class CopyTeam
   {
      
      private static var _xml:XML;
      
      private static var instanceMap:Object = {};
      
      public var borned:Boolean;
      
      private var _protoData:XML;
      
      public function CopyTeam(param1:Singlton = null)
      {
         super();
         if(!param1)
         {
            throw new Error("不能实例化CopyTeam类，请使用getCopyTeam方法得到CopyTeam类的实例");
         }
      }
      
      internal static function getCopyArmyIdsByNumLimitType(param1:int) : Array
      {
         var xl:XMLList = null;
         var arr:Array = null;
         var _xml:XML = null;
         var numLimitType:int = param1;
         xl = _xml.copy_team.(@numLimitType == numLimitType);
         arr = new Array();
         for each(_xml in xl)
         {
            arr.push(int(_xml.@attackKeyArmyId[0]));
         }
         return arr;
      }
      
      internal static function getCopyTeamByAttackKeyArmyId(param1:int) : CopyTeam
      {
         var ct:XML = null;
         var attackKeyArmyId:int = param1;
         ct = _xml.copy_team.(@attackKeyArmyId == attackKeyArmyId)[0];
         if(!ct)
         {
            throw new Error("错误的attackKeyArmyId：" + attackKeyArmyId);
         }
         return getCopyTeam(ct.@id);
      }
      
      internal static function getCopyTeamByAttackKeyArmyIdAndNumLimitType(param1:int, param2:int) : CopyTeam
      {
         var ct:XML = null;
         var attackKeyArmyId:int = param1;
         var numLimitType:int = param2;
         ct = _xml.copy_team.(@attackKeyArmyId == attackKeyArmyId && @numLimitType == numLimitType)[0];
         if(!ct)
         {
            throw new Error("错误的attackKeyArmyId：" + attackKeyArmyId + "或者类型type:" + numLimitType);
         }
         return getCopyTeam(ct.@id);
      }
      
      public static function getCopyTeam(param1:int) : CopyTeam
      {
         var protoData:XML = null;
         var copyTeamID:int = param1;
         protoData = _xml.copy_team.(@id == copyTeamID)[0];
         if(!protoData)
         {
            throw new Error("错误的副本军团id：" + copyTeamID);
         }
         if(!instanceMap[copyTeamID])
         {
            instanceMap[copyTeamID] = new CopyTeam(new Singlton());
            instanceMap[copyTeamID]._protoData = protoData;
         }
         return instanceMap[copyTeamID];
      }
      
      public static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public function get battleName() : String
      {
         return this._protoData.@tName.toString();
      }
      
      public function get level() : uint
      {
         return uint(this._protoData.@level);
      }
      
      public function get name() : String
      {
         return this._protoData.@name;
      }
      
      public function get armyNum() : uint
      {
         return uint(this._protoData.@armyNum);
      }
      
      public function get consumeAction() : uint
      {
         return uint(this._protoData.@consumeAction);
      }
      
      public function get armyImg() : String
      {
         return this._protoData.@armyImg;
      }
      
      public function get armyHeadImg() : String
      {
         return this._protoData.@armyHeadImg;
      }
      
      public function get maxWin() : uint
      {
         return uint(this._protoData.@maxWin);
      }
      
      public function get maxNumLimit() : uint
      {
         return uint(this._protoData.@maxNumLimit);
      }
      
      public function get showKeyArmyId() : uint
      {
         return uint(this._protoData.@attackKeyArmyId);
      }
      
      public function get attackKeyArmyId() : uint
      {
         return uint(this._protoData.@attackKeyArmyId);
      }
      
      public function get taskNeed() : int
      {
         return int(this._protoData.@taskNeed);
      }
      
      public function get teamNumDes() : String
      {
         return this._protoData.@minPlayerNum + "～" + this._protoData.@maxPlayerNum;
      }
      
      public function get minPlayerNum() : uint
      {
         return uint(this._protoData.@minPlayerNum);
      }
      
      public function get maxPlayerNum() : uint
      {
         return uint(this._protoData.@maxPlayerNum);
      }
      
      public function get originalExperience() : uint
      {
         return uint(this._protoData.@originalExperience);
      }
      
      public function get originalExp() : uint
      {
         if(this._protoData.@originalExp == "")
         {
            return 0;
         }
         return uint(this._protoData.@originalExp);
      }
      
      public function get teamLimit() : Array
      {
         var _loc1_:String = this._protoData.@teamLimit.toString();
         return _loc1_.split(",");
      }
      
      public function get id() : int
      {
         return this._protoData.@id;
      }
      
      public function get copyId() : int
      {
         return this._protoData.@copyId;
      }
      
      public function get numLimitType() : int
      {
         return this._protoData.@numLimitType;
      }
      
      public function get fallItemSmallImgArr() : Array
      {
         var _loc4_:String = null;
         var _loc1_:String = this._protoData.@fallItemId.toString();
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:Array = new Array();
         for each(_loc4_ in _loc2_)
         {
            _loc3_.push(ItemManager.getInstance().getItemTemplate(_loc4_).itemSmall);
         }
         return _loc3_;
      }
      
      public function get fallItemIds() : Array
      {
         if(this._protoData.@fallItemId.toString() != "")
         {
            return this._protoData.@fallItemId.toString().split(",");
         }
         return null;
      }
      
      public function getArmyIdsByCopyId(param1:int) : Array
      {
         var ct:XML = null;
         var copyId:int = param1;
         ct = _xml.copy_team.(@copyId == copyId)[0];
         if(!ct)
         {
            throw new Error("错误的副本id：" + copyId);
         }
         return ct.armyIdGroup.split(",");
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

package game.model.player
{
   import flash.geom.Point;
   
   public class PlayerInfo
   {
      
      public var uniqueId:String;
      
      public var name:String;
      
      public var posState:int;
      
      public var posId:int;
      
      public var guildId:int;
      
      public var guildName:String;
      
      public var guildIcon:int;
      
      public var titleId:int;
      
      public var tx:int;
      
      public var ty:int;
      
      public var uid:int;
      
      public var typeid:int;
      
      public var dress:Array;
      
      public var roleTemplateID:int;
      
      public var sex:int;
      
      public var race:int;
      
      public var hitY:int;
      
      public var tid:int;
      
      public var elementState:int;
      
      public var ownerId:int;
      
      public var horseId:int = -1;
      
      public var spiritId:int = 0;
      
      public var type:int;
      
      public var petDistance:int = 1;
      
      public var townTeamBottleId:int;
      
      public var townTeamBoxId:int;
      
      public var townTeamBossId:int;
      
      public var townTeamTeleportId:int;
      
      public var townTeamBossFighter:int;
      
      public var bornPlayEffect:Boolean = false;
      
      public var townTeamBossHp:Number;
      
      public var townTeamBossMaxHp:Number;
      
      public var randomBossId:int;
      
      public var randomBossAwardId:Array;
      
      private var _vip:int;
      
      private var _level:int;
      
      private var _mapid:int;
      
      private var _tempMapId:int;
      
      private var _townTeamRoomId:int = 0;
      
      private var _townTeamGotoByTeleportId:int = 0;
      
      private var _townTeamLastPoint:Point;
      
      public var guildDefendDesc:String;
      
      private var _cdEndTime:Number;
      
      private var _cdReviveTime:Number;
      
      public function PlayerInfo()
      {
         super();
      }
      
      public function get vip() : int
      {
         return this._vip;
      }
      
      public function set vip(param1:int) : void
      {
         this._vip = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get townTeamLastPoint() : Point
      {
         return this._townTeamLastPoint;
      }
      
      public function set townTeamLastPoint(param1:Point) : void
      {
         this._townTeamLastPoint = param1;
      }
      
      public function get townTeamGotoByTeleportId() : int
      {
         return this._townTeamGotoByTeleportId;
      }
      
      public function set townTeamGotoByTeleportId(param1:int) : void
      {
         this._townTeamGotoByTeleportId = param1;
      }
      
      public function get townTeamRoomId() : int
      {
         return this._townTeamRoomId;
      }
      
      public function set townTeamRoomId(param1:int) : void
      {
         this._townTeamRoomId = param1;
      }
      
      public function get tempMapId() : int
      {
         return this._tempMapId;
      }
      
      public function set tempMapId(param1:int) : void
      {
         this._tempMapId = param1;
      }
      
      public function get mapid() : int
      {
         return this._mapid;
      }
      
      public function set mapid(param1:int) : void
      {
         this._mapid = param1;
      }
      
      public function get cdEndTime() : Number
      {
         return this._cdEndTime;
      }
      
      public function set cdEndTime(param1:Number) : void
      {
         this._cdEndTime = param1;
      }
      
      public function get cdReviveTime() : Number
      {
         return this._cdReviveTime;
      }
      
      public function set cdReviveTime(param1:Number) : void
      {
         this._cdReviveTime = param1;
      }
   }
}


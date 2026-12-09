package game.modules.createRole.data
{
   import util.NameTools;
   
   public class RoleData
   {
      
      public static var hasRole:Boolean;
      
      private var _userID:uint;
      
      private var _roleTemplateID:uint;
      
      private var _roleName:String;
      
      private var _roleLv:uint;
      
      private var _weaponID:uint;
      
      private var _leftTime:Number = 0;
      
      private var _last_place_type:int;
      
      private var _last_town_id:int;
      
      private var _last_x:Number;
      
      private var _last_y:Number;
      
      private var _protoData:Object;
      
      private var _guildName:String;
      
      private var _title:int;
      
      private var _show_title_id:int;
      
      private var _guildIconID:int;
      
      private var _guildID:int;
      
      private var _posId:int;
      
      private var _dress:Array;
      
      public function RoleData(param1:Object)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         this._protoData = param1;
         this._userID = param1.uid;
         this._roleTemplateID = param1.utid;
         this._roleName = NameTools.filterName(param1.uname);
         this._roleLv = param1.level;
         this._leftTime = param1.dtime == null ? 0 : Number(param1.dtime);
         this._last_place_type = param1.last_place_type;
         this._last_town_id = param1.last_town_id;
         this._last_x = param1.last_x;
         this._last_y = param1.last_y;
         this._guildName = param1.guildName;
         this._title = param1.title;
         this._show_title_id = param1.show_title_id;
         this._guildIconID = param1.emblemId;
         this._guildID = param1.guildId;
         this._posId = param1.last_place_data;
         this._dress = param1.dress;
      }
      
      public function get dress() : Array
      {
         return this._dress;
      }
      
      public function get guildID() : int
      {
         return this._guildID;
      }
      
      public function get posId() : int
      {
         return this._posId;
      }
      
      public function get guildIconID() : int
      {
         return this._guildIconID;
      }
      
      public function get title() : int
      {
         return this._title;
      }
      
      public function get show_title_id() : int
      {
         return this._show_title_id;
      }
      
      public function get guildName() : String
      {
         return this._guildName;
      }
      
      public function get last_place_type() : int
      {
         return this._last_place_type;
      }
      
      public function get last_town_id() : int
      {
         return this._last_town_id;
      }
      
      public function get last_x() : Number
      {
         return this._last_x;
      }
      
      public function get last_y() : Number
      {
         return this._last_y;
      }
      
      public function get roleTemplateID() : uint
      {
         return this._roleTemplateID;
      }
      
      public function get protoData() : Object
      {
         return this._protoData;
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function set userID(param1:uint) : void
      {
         this._userID = param1;
      }
      
      public function get roleName() : String
      {
         return this._roleName;
      }
      
      public function set roleName(param1:String) : void
      {
         this._roleName = param1;
      }
      
      public function get roleLv() : uint
      {
         return this._roleLv;
      }
      
      public function set roleLv(param1:uint) : void
      {
         this._roleLv = param1;
      }
      
      public function get weaponID() : uint
      {
         return this._weaponID;
      }
      
      public function set weaponID(param1:uint) : void
      {
         this._weaponID = param1;
      }
      
      public function get leftTime() : Number
      {
         return this._leftTime;
      }
      
      public function set leftTime(param1:Number) : void
      {
         this._leftTime = param1;
      }
   }
}


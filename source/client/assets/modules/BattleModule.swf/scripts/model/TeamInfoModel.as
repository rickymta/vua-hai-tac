package model
{
   public class TeamInfoModel
   {
      
      private var _list:Vector.<uint>;
      
      private var _formationID:uint;
      
      private var _teamName:String;
      
      private var _leaderLevel:uint;
      
      private var _pirateFlagid:uint;
      
      private var _teamid:uint;
      
      private var _data:Object;
      
      private const TAG_ID:String = "uid";
      
      private const TAG_NAME:String = "name";
      
      private const TAG_LEVEL:String = "level";
      
      private const TAG_FLAG:String = "flag";
      
      private const TAG_FORMATION:String = "formation";
      
      private const TAG_HEROES:String = "arrHero";
      
      private const TAG_HERO_UID:String = "hid";
      
      public function TeamInfoModel(param1:Object = null)
      {
         super();
         this._data = param1;
         this._list = new Vector.<uint>();
         this.prase();
      }
      
      private function prase() : void
      {
         if(this._data)
         {
            if(this._data.hasOwnProperty(this.TAG_ID))
            {
               this._teamid = uint(this._data[this.TAG_ID]);
            }
            if(this._data.hasOwnProperty(this.TAG_FLAG))
            {
               this._pirateFlagid = uint(this._data[this.TAG_FLAG]);
            }
            if(this._data.hasOwnProperty(this.TAG_FORMATION))
            {
               this._formationID = uint(this._data[this.TAG_FORMATION]);
            }
            if(this._data.hasOwnProperty(this.TAG_LEVEL))
            {
               this._leaderLevel = uint(this._data[this.TAG_LEVEL]);
            }
            if(this._data.hasOwnProperty(this.TAG_NAME))
            {
               this._teamName = String(this._data[this.TAG_NAME]);
            }
         }
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
         this.prase();
      }
      
      public function get teamid() : uint
      {
         return this._teamid;
      }
      
      public function get pirateFlagid() : uint
      {
         return this._pirateFlagid;
      }
      
      public function get leaderLevel() : uint
      {
         return this._leaderLevel;
      }
      
      public function get teamName() : String
      {
         return this._teamName;
      }
      
      public function get formationID() : uint
      {
         return this._formationID;
      }
      
      public function get list() : Vector.<uint>
      {
         return this._list;
      }
   }
}


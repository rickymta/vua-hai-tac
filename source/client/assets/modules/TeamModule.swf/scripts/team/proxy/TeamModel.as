package team.proxy
{
   public class TeamModel
   {
      
      private var _autoStart:Boolean;
      
      private var _limitType:int;
      
      private var _guildName:String;
      
      private var _guildId:int;
      
      private var _members:Vector.<MemberModel>;
      
      private var _groupId:int;
      
      public function TeamModel(param1:Boolean, param2:int, param3:String, param4:int, param5:int)
      {
         super();
         this._autoStart = param1;
         this._limitType = param2;
         this._guildName = param3;
         this._guildId = param4;
         this._groupId = param5;
         this._members = new Vector.<MemberModel>();
      }
      
      public function get memberNumber() : uint
      {
         return this._members.length;
      }
      
      public function get autoStart() : Boolean
      {
         return this._autoStart;
      }
      
      public function set autoStart(param1:Boolean) : void
      {
         this._autoStart = param1;
      }
      
      public function get limitType() : int
      {
         return this._limitType;
      }
      
      public function set limitType(param1:int) : void
      {
         this._limitType = param1;
      }
      
      public function get guildName() : String
      {
         return this._guildName;
      }
      
      public function set guildName(param1:String) : void
      {
         this._guildName = param1;
      }
      
      public function get guildId() : int
      {
         return this._guildId;
      }
      
      public function set guildId(param1:int) : void
      {
         this._guildId = param1;
      }
      
      public function get members() : Vector.<MemberModel>
      {
         return this._members;
      }
      
      public function set members(param1:Vector.<MemberModel>) : void
      {
         this._members = param1;
      }
      
      public function get groupId() : int
      {
         return this._groupId;
      }
      
      public function set groupId(param1:int) : void
      {
         this._groupId = param1;
      }
   }
}


package WorldResBattleList.proxy
{
   public class BFForceModel
   {
      
      public static const ATTACKFORCE:uint = 0;
      
      public static const DEFENDFORCE:uint = 1;
      
      private var _belongForce:uint = 0;
      
      private var _challengeWinTimes:uint = 0;
      
      private var _members:Vector.<BFMemberModel>;
      
      private var _guildId:int = -1;
      
      private var _guildName:String = "";
      
      private var _guildEmblem:int = -1;
      
      private var _guildLv:uint = 0;
      
      private var _egg:uint = 0;
      
      private var _flower:uint = 0;
      
      private var _challengeName:String = "";
      
      public function BFForceModel()
      {
         super();
         this._members = new Vector.<BFMemberModel>();
      }
      
      public function get belongForce() : uint
      {
         return this._belongForce;
      }
      
      public function set belongForce(param1:uint) : void
      {
         this._belongForce = param1;
      }
      
      public function get challengeWinTimes() : uint
      {
         return this._challengeWinTimes;
      }
      
      public function set challengeWinTimes(param1:uint) : void
      {
         this._challengeWinTimes = param1;
      }
      
      public function get members() : Vector.<BFMemberModel>
      {
         return this._members;
      }
      
      public function get guildId() : int
      {
         return this._guildId;
      }
      
      public function set guildId(param1:int) : void
      {
         this._guildId = param1;
      }
      
      public function get guildName() : String
      {
         return this._guildName;
      }
      
      public function set guildName(param1:String) : void
      {
         this._guildName = param1;
      }
      
      public function get guildEmblem() : int
      {
         return this._guildEmblem;
      }
      
      public function set guildEmblem(param1:int) : void
      {
         this._guildEmblem = param1;
      }
      
      public function get guildLv() : uint
      {
         return this._guildLv;
      }
      
      public function set guildLv(param1:uint) : void
      {
         this._guildLv = param1;
      }
      
      public function get egg() : uint
      {
         return this._egg;
      }
      
      public function set egg(param1:uint) : void
      {
         this._egg = param1;
      }
      
      public function get flower() : uint
      {
         return this._flower;
      }
      
      public function set flower(param1:uint) : void
      {
         this._flower = param1;
      }
      
      public function get challengeName() : String
      {
         return this._challengeName;
      }
      
      public function set challengeName(param1:String) : void
      {
         this._challengeName = param1;
      }
   }
}


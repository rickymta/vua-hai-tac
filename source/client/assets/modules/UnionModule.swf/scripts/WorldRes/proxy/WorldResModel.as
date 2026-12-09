package WorldRes.proxy
{
   public class WorldResModel
   {
      
      private var _resId:int = -1;
      
      private var _resLevel:int = -1;
      
      private var _resName:String = "";
      
      private var _resIncome:int = -1;
      
      private var _guildName:String = "";
      
      private var _guildLevel:int = -1;
      
      private var _canAttackGuildLevel:int = -1;
      
      private var _state:String = "";
      
      private var _stateCache:String = "";
      
      private var _icoUrl:String = "";
      
      private var _guildId:int = -1;
      
      private var _guildEmblem:int = -1;
      
      public function WorldResModel()
      {
         super();
      }
      
      public function reset() : void
      {
         this._resId = -1;
         this._resLevel = -1;
         this._resName = "";
         this._resIncome = -1;
         this._guildName = "";
         this._guildLevel = -1;
         this._canAttackGuildLevel = -1;
         this._state = "";
         this._stateCache = "";
         this._icoUrl = "";
         this._guildId = -1;
         this._guildEmblem = -1;
      }
      
      public function get resId() : int
      {
         return this._resId;
      }
      
      public function set resId(param1:int) : void
      {
         this._resId = param1;
      }
      
      public function get resLevel() : int
      {
         return this._resLevel;
      }
      
      public function set resLevel(param1:int) : void
      {
         this._resLevel = param1;
      }
      
      public function get resName() : String
      {
         return this._resName;
      }
      
      public function set resName(param1:String) : void
      {
         this._resName = param1;
      }
      
      public function get resIncome() : int
      {
         return this._resIncome;
      }
      
      public function set resIncome(param1:int) : void
      {
         this._resIncome = param1;
      }
      
      public function get guildName() : String
      {
         return this._guildName;
      }
      
      public function set guildName(param1:String) : void
      {
         this._guildName = param1;
      }
      
      public function get guildLevel() : int
      {
         return this._guildLevel;
      }
      
      public function set guildLevel(param1:int) : void
      {
         this._guildLevel = param1;
      }
      
      public function get canAttackGuildLevel() : int
      {
         return this._canAttackGuildLevel;
      }
      
      public function set canAttackGuildLevel(param1:int) : void
      {
         this._canAttackGuildLevel = param1;
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      public function set state(param1:String) : void
      {
         this._state = param1;
      }
      
      public function get stateCache() : String
      {
         return this._stateCache;
      }
      
      public function set stateCache(param1:String) : void
      {
         this._stateCache = param1;
      }
      
      public function get icoUrl() : String
      {
         return this._icoUrl;
      }
      
      public function set icoUrl(param1:String) : void
      {
         this._icoUrl = param1;
      }
      
      public function get guildId() : int
      {
         return this._guildId;
      }
      
      public function set guildId(param1:int) : void
      {
         this._guildId = param1;
      }
      
      public function get guildEmblem() : int
      {
         return this._guildEmblem;
      }
      
      public function set guildEmblem(param1:int) : void
      {
         this._guildEmblem = param1;
      }
   }
}


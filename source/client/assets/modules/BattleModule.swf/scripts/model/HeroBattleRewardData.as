package model
{
   public class HeroBattleRewardData
   {
      
      private var _data:Object;
      
      private var _uid:uint;
      
      private var _tid:uint;
      
      private var _level:int;
      
      private var _upLevel:int;
      
      private var _exp:Number;
      
      private var _upExp:Number;
      
      private var _isWatcher:Boolean;
      
      private var _heroRage:int;
      
      private var _heroHp:Number;
      
      private var _heroMaxHp:Number;
      
      public var team1Name:String;
      
      public var team2Name:String;
      
      private const TAG_HERO_UID:String = "hid";
      
      private const TAG_HERO_FIGURE:String = "htid";
      
      private const TAG_HERO_LEVEL:String = "initial_level";
      
      private const TAG_HERO_CURRENT_LEVEL:String = "current_level";
      
      private const TAG_HERO_ADD_EXP:String = "add_exp";
      
      private const TAG_CURRENT_EXP:String = "current_exp";
      
      private const TAG_CURRENT_RAGE:String = "currRage";
      
      private const TAG_CURRENT_HP:String = "currHp";
      
      private const TAG_HERO_MAXHP:String = "maxHp";
      
      public function HeroBattleRewardData(param1:Object)
      {
         super();
         this._data = param1;
         this.prase();
      }
      
      private function prase() : void
      {
         if(this._data)
         {
            if(this._data.hasOwnProperty(this.TAG_HERO_UID))
            {
               this._uid = uint(this._data[this.TAG_HERO_UID]);
               this._isWatcher = !PlayerListModel.instance.hasPlayer(this.uid);
            }
            if(this._data.hasOwnProperty(this.TAG_HERO_FIGURE))
            {
               this._tid = uint(this._data[this.TAG_HERO_FIGURE]);
            }
            if(this._data.hasOwnProperty(this.TAG_CURRENT_EXP))
            {
               this._exp = Number(this._data[this.TAG_CURRENT_EXP]);
            }
            if(this._data.hasOwnProperty(this.TAG_HERO_ADD_EXP))
            {
               this._upExp = Number(this._data[this.TAG_HERO_ADD_EXP]);
            }
            if(this._data.hasOwnProperty(this.TAG_HERO_LEVEL))
            {
               this._level = int(this._data[this.TAG_HERO_LEVEL]);
            }
            if(this._data.hasOwnProperty(this.TAG_HERO_CURRENT_LEVEL))
            {
               this._upLevel = int(this._data[this.TAG_HERO_CURRENT_LEVEL]);
            }
            if(this._data.hasOwnProperty(this.TAG_CURRENT_HP))
            {
               this._heroHp = int(this._data[this.TAG_CURRENT_HP]);
            }
            if(this._data.hasOwnProperty(this.TAG_CURRENT_RAGE))
            {
               this._heroRage = int(this._data[this.TAG_CURRENT_RAGE]);
            }
            if(this._data.hasOwnProperty(this.TAG_HERO_MAXHP))
            {
               this._heroMaxHp = int(this._data[this.TAG_HERO_MAXHP]);
            }
         }
      }
      
      public function dispose() : void
      {
         this._data = null;
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function get tid() : uint
      {
         return this._tid;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function get upLevel() : int
      {
         return this._upLevel;
      }
      
      public function get exp() : Number
      {
         return this._exp;
      }
      
      public function get upExp() : Number
      {
         return this._upExp;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
         this.prase();
      }
      
      public function get isWatcher() : Boolean
      {
         return this._isWatcher;
      }
      
      public function get heroRage() : int
      {
         return this._heroRage;
      }
      
      public function get heroHp() : Number
      {
         return this._heroHp;
      }
      
      public function get heroMaxHp() : Number
      {
         return this._heroMaxHp;
      }
   }
}


package modelOfTW
{
   import display.RoleModelOfTW;
   import game.data.group.HeroDataUtil;
   
   public class TeamModelOfTW
   {
      
      private var _leaderid:uint;
      
      private var _list:Vector.<RoleModelOfTW>;
      
      private var _formationID:uint;
      
      private var _leaderName:String;
      
      private var _leaderLevel:uint;
      
      private var _pirateFlagid:uint;
      
      private var _sideid:uint;
      
      private var _isAttacker:Boolean;
      
      private var _isDefender:Boolean;
      
      private var _attackLevel:int;
      
      private var _defenLevel:int;
      
      private var _data:Object;
      
      private var _uid:int;
      
      public var sideid:uint;
      
      private const TAG_ID:String = "teamid";
      
      private const TAG_UID:String = "uid";
      
      private const TAG_NAME:String = "name";
      
      private const TAG_LEVEL:String = "level";
      
      private const TAG_FLAG:String = "flag";
      
      private const TAG_FORMATION:String = "formation";
      
      private const TAG_HEROES:String = "arrHero";
      
      private const TAG_HERO_UID:String = "hid";
      
      private const TAG_ATTACKLEVEL:String = "attackLevel";
      
      private const TAG_DEFENDLEVEL:String = "defendLevel";
      
      public function TeamModelOfTW()
      {
         super();
         this._list = new Vector.<RoleModelOfTW>();
      }
      
      private function prase() : void
      {
         var _loc1_:Array = null;
         var _loc2_:uint = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:RoleModelOfTW = null;
         if(this._data)
         {
            if(this._data.hasOwnProperty(this.TAG_UID))
            {
               this._uid = uint(this._data[this.TAG_UID]);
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
               this._leaderName = String(this._data[this.TAG_NAME]);
            }
            if(this._data.hasOwnProperty(this.TAG_ATTACKLEVEL))
            {
               this._attackLevel = int(this._data[this.TAG_ATTACKLEVEL]);
            }
            else
            {
               this._attackLevel = 0;
            }
            if(this._data.hasOwnProperty(this.TAG_DEFENDLEVEL))
            {
               this._defenLevel = int(this._data[this.TAG_DEFENDLEVEL]);
            }
            else
            {
               this._defenLevel = 0;
            }
            if(this._data.hasOwnProperty(this.TAG_HEROES))
            {
               _loc1_ = this._data[this.TAG_HEROES] as Array;
               if(Boolean(_loc1_) && Boolean(_loc1_.length))
               {
                  _loc2_ = _loc1_.length;
                  _loc3_ = 0;
                  while(_loc3_ < _loc2_)
                  {
                     _loc4_ = _loc1_[_loc3_];
                     if(_loc4_)
                     {
                        _loc5_ = this.indexRoleModleByid(_loc4_.hid);
                        if(_loc5_ == null)
                        {
                           _loc5_ = new RoleModelOfTW();
                           _loc5_.setData(_loc4_,this._sideid);
                           this._list.push(_loc5_);
                        }
                        else
                        {
                           _loc5_.refresh(_loc4_,this._sideid);
                        }
                        if(HeroDataUtil.isRoleHero(_loc4_.htid))
                        {
                           this._leaderid = _loc4_.hid;
                        }
                     }
                     _loc3_++;
                  }
               }
            }
         }
      }
      
      private function sortFunction(param1:RoleModelOfTW, param2:RoleModelOfTW) : int
      {
         if(param1.postion.deep >= param2.postion.deep)
         {
            return -1;
         }
         return 1;
      }
      
      private function indexRoleModleByid(param1:uint) : RoleModelOfTW
      {
         var _loc2_:uint = 0;
         var _loc3_:int = 0;
         if(this._list)
         {
            _loc2_ = this._list.length;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(this._list[_loc3_].id == param1)
               {
                  return this._list[_loc3_];
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function isSameRole(param1:TeamModelOfTW) : Boolean
      {
         if(Boolean(param1) && param1.leaderid == this.leaderid)
         {
            return true;
         }
         return false;
      }
      
      public function clearDeadRole() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:int = 0;
         var _loc4_:RoleModelOfTW = null;
         var _loc1_:Boolean = true;
         while(_loc1_)
         {
            _loc2_ = this.list.length;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(_loc3_ == _loc2_ - 1)
               {
                  _loc1_ = false;
               }
               _loc4_ = this.list[_loc3_];
               if(!_loc4_.isAlive)
               {
                  this.list[_loc3_].dispose();
                  this._list.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      public function setData(param1:Object, param2:uint) : void
      {
         this._sideid = param2;
         this._data = param1;
         this.prase();
      }
      
      public function refresh(param1:Object) : void
      {
         this._data = param1;
         this.prase();
      }
      
      public function dispose() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:int = 0;
         if(this._list)
         {
            _loc1_ = this._list.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._list[_loc2_].dispose();
               _loc2_++;
            }
            this._list.length = 0;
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
      
      public function get pirateFlagid() : uint
      {
         return this._pirateFlagid;
      }
      
      public function get leaderLevel() : uint
      {
         return this._leaderLevel;
      }
      
      public function get leaderName() : String
      {
         return this._leaderName;
      }
      
      public function get formationID() : uint
      {
         return this._formationID;
      }
      
      public function get list() : Vector.<RoleModelOfTW>
      {
         return this._list;
      }
      
      public function get isAttacker() : Boolean
      {
         return this._isAttacker;
      }
      
      public function set isAttacker(param1:Boolean) : void
      {
         this._isAttacker = param1;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function get leaderid() : uint
      {
         return this._leaderid;
      }
      
      public function get defenLevel() : int
      {
         return this._defenLevel;
      }
      
      public function get attackLevel() : int
      {
         return this._attackLevel;
      }
   }
}


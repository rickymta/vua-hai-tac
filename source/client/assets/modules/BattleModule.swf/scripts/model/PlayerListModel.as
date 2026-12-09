package model
{
   import controler.BattleConstNames;
   import controler.EventBrige;
   import customEvent.PlayerPropertyChange;
   import display.PlayerRole;
   import display.grid.BattleGrid;
   import display.grid.Parallelogram;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.EventDispatcher;
   import game.data.group.HeroDataUtil;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import sourceManager.SourceManager;
   
   public class PlayerListModel extends EventDispatcher
   {
      
      private static var _instance:PlayerListModel;
      
      private var _playerList:Vector.<PlayerModel> = new Vector.<PlayerModel>();
      
      private var _grid:BattleGrid;
      
      private var _teamAData:Array;
      
      private var _teamBData:Array;
      
      private var _teamAList:Array;
      
      private var _teamBList:Array;
      
      private var _teamAHpChange:Number = 0;
      
      private var _teamBHpHCange:Number = 0;
      
      private var _teamAFormationID:uint = 10001;
      
      private var _teamBFormationID:uint = 10001;
      
      private var _teamALeaderModel:PlayerModel;
      
      private var _teamAIsHero:Boolean;
      
      private var _teamBIsHero:Boolean;
      
      public function PlayerListModel()
      {
         super();
      }
      
      public static function get instance() : PlayerListModel
      {
         if(!_instance)
         {
            _instance = new PlayerListModel();
         }
         return _instance;
      }
      
      public function startListen() : void
      {
         EventBrige.instance.addEventListener(PlayerPropertyChange.EVE_PLAYER_PROPERTY_CHANGE,this.onPropertyChange);
      }
      
      public function stopListen() : void
      {
         EventBrige.instance.removeEventListener(PlayerPropertyChange.EVE_PLAYER_PROPERTY_CHANGE,this.onPropertyChange);
      }
      
      public function empty() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         this._teamAData = [];
         this._teamBData = [];
         this._grid && this._grid.reset();
         if(this._playerList)
         {
            _loc1_ = this._playerList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._playerList[_loc2_].dispose();
               _loc2_++;
            }
            this._playerList.length = 0;
         }
         this._teamAHpChange = 0;
         this._teamBHpHCange = 0;
         this.stopListen();
      }
      
      public function release() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         this._teamAData = [];
         this._teamBData = [];
         this._grid && this._grid.reset();
         this._grid = null;
         if(this._playerList)
         {
            _loc1_ = this._playerList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._playerList[_loc2_].dispose();
               _loc2_++;
            }
            this._playerList.length = 0;
         }
         this._teamAHpChange = 0;
         this._teamBHpHCange = 0;
      }
      
      private function addNewPlayer(param1:Object, param2:uint = 1) : void
      {
         var _loc6_:Parallelogram = null;
         if(!param1 || !param1.hasOwnProperty("hid"))
         {
            throw new Error("::bug id : 2012-1-12 17:47:00");
         }
         var _loc3_:String = param1.htid;
         var _loc4_:String = HeroDataUtil.getHeroModelid(uint(_loc3_));
         _loc3_ = SourceManager.instance.getModelStringID(param1.htid,param1.hid);
         var _loc5_:uint = uint(param1.position);
         if(param2 == 1)
         {
            _loc6_ = this._grid.indexTeamAInfo(_loc5_);
         }
         else
         {
            _loc6_ = this._grid.indexTeamBInfo(_loc5_);
         }
         var _loc7_:PlayerModel = new PlayerModel();
         _loc7_.ini(param1,param2,_loc6_);
         if(!_loc7_.materialName || _loc7_.materialName == "")
         {
            Config.clientDebug && PopUpCenter.alertWin("未检索到玩家美术素材id@playerListModel::addNewPlayer");
         }
         this._playerList.push(_loc7_);
         if(param2 == 1)
         {
            this._teamAList.push(_loc7_.id);
         }
         else
         {
            this._teamBList.push(_loc7_.id);
         }
      }
      
      private function removePlayer(param1:uint) : void
      {
         var _loc3_:PlayerModel = null;
         var _loc2_:uint = this._playerList.length;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_)
         {
            if(this._playerList[_loc4_].id == param1)
            {
               _loc3_ = this._playerList[_loc4_];
               this._playerList.splice(_loc4_,1);
               _loc3_.dispose();
               if(_loc3_.teamid == 1)
               {
                  this._teamAList.splice(_loc3_.id);
               }
               else
               {
                  this._teamBList.splice(_loc3_.id);
               }
               return;
            }
            _loc4_++;
         }
      }
      
      private function sortOnX(param1:PlayerRole, param2:PlayerRole) : int
      {
         if(param1.position.xIndex > param2.position.xIndex)
         {
            return 1;
         }
         return -1;
      }
      
      private function onPropertyChange(param1:PlayerPropertyChange) : void
      {
         var _loc2_:PlayerModel = this.indexPlayer(param1.uid);
         if(_loc2_)
         {
            if(param1.changePropertyType == BattleConstNames.HP_CHANGE)
            {
               _loc2_.hpChange(int(param1.changeValue));
               if(_loc2_.teamid == 1)
               {
                  this._teamAHpChange += int(param1.changeValue);
               }
               else
               {
                  this._teamBHpHCange += int(param1.changeValue);
               }
            }
            else if(param1.changePropertyType == BattleConstNames.RAGE_CHANGE)
            {
               _loc2_.angryPointChange(int(param1.changeValue));
            }
            else if(param1.changePropertyType == BattleConstNames.MAX_HP_CHANGE)
            {
               _loc2_.maxHpChange(int(param1.changeValue));
            }
         }
      }
      
      public function getLinePlayer(param1:uint) : Vector.<PlayerRole>
      {
         var _loc2_:uint = this.playerList.length;
         var _loc3_:Vector.<PlayerRole> = new Vector.<PlayerRole>();
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_)
         {
            if(this.playerList[_loc4_].postion.yIndex == param1)
            {
               _loc3_.push(this.playerList[_loc4_].playerUI);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getPlayerLineMaxDeep(param1:uint) : int
      {
         var _loc2_:* = int(param1);
         var _loc3_:Vector.<PlayerRole> = this.getLinePlayer(_loc2_);
         if(_loc3_.length > 0)
         {
            _loc3_.sort(this.sortOnX);
            if(_loc3_[0].parent)
            {
               return _loc3_[0].parent.getChildIndex(_loc3_[0]);
            }
            return 0;
         }
         while(_loc2_ < this.grid.yNumber)
         {
            _loc2_++;
            _loc3_ = this.getLinePlayer(_loc2_);
            if(_loc3_.length > 0)
            {
               _loc3_.sort(this.sortOnX);
               if(_loc3_[0].parent)
               {
                  return _loc3_[0].parent.getChildIndex(_loc3_[0]);
               }
               return 0;
            }
         }
         _loc2_ = int(this.grid.yNumber - 1);
         while(_loc2_ > 0)
         {
            _loc2_--;
            _loc3_ = this.getLinePlayer(_loc2_);
            if(_loc3_.length > 0)
            {
               _loc3_.sort(this.sortOnX);
               return _loc3_[0].parent.getChildIndex(_loc3_[0]);
            }
         }
         return -1;
      }
      
      public function getPlayerLineMinDeep(param1:uint) : int
      {
         var _loc4_:DisplayObjectContainer = null;
         var _loc2_:uint = param1;
         var _loc3_:Vector.<PlayerRole> = this.getLinePlayer(_loc2_);
         if(Boolean(_loc3_) && Boolean(_loc3_.length > 0) && Boolean((_loc3_[_loc3_.length - 1] as DisplayObject).parent))
         {
            _loc3_.sort(this.sortOnX);
            _loc4_ = _loc3_[_loc3_.length - 1].parent;
            if(_loc4_)
            {
               return _loc3_[_loc3_.length - 1].parent.getChildIndex(_loc3_[_loc3_.length - 1]);
            }
            return 0;
         }
         while(_loc2_ > 0)
         {
            _loc2_--;
            _loc3_ = this.getLinePlayer(_loc2_);
            if(_loc3_.length > 0)
            {
               _loc3_ && _loc3_.sort(this.sortOnX);
               if(Boolean(_loc3_) && Boolean(_loc3_[0].parent))
               {
                  return _loc3_[0].parent.getChildIndex(_loc3_[0]);
               }
               return 0;
            }
         }
         return 0;
      }
      
      public function indexPlayer(param1:uint) : PlayerModel
      {
         var _loc2_:uint = this._playerList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._playerList[_loc3_].id == param1)
            {
               return this._playerList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function hasPlayer(param1:uint) : Boolean
      {
         var _loc2_:uint = this._playerList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._playerList[_loc3_].id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function indexPlayerByGridid(param1:uint) : PlayerModel
      {
         var _loc2_:uint = this._playerList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._playerList[_loc3_].index == param1)
            {
               return this._playerList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function set grid(param1:BattleGrid) : void
      {
         this._grid = param1;
      }
      
      public function get grid() : BattleGrid
      {
         return this._grid;
      }
      
      public function get teamAData() : Array
      {
         return this._teamAData;
      }
      
      public function set teamAData(param1:Array) : void
      {
         this._teamAList = [];
         this._teamAData = param1;
         var _loc2_:uint = this.teamAData.length;
         this._teamAIsHero = false;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            this.addNewPlayer(this.teamAData[_loc3_],1);
            if(Boolean(this.teamAData[_loc3_].htid) && Boolean(HeroDataUtil.isRoleHero(this.teamAData[_loc3_].htid)))
            {
               this._teamALeaderModel = this.indexPlayer(this.teamAData[_loc3_].hid);
               this._teamAIsHero = true;
            }
            _loc3_++;
         }
      }
      
      public function get teamBData() : Array
      {
         return this._teamBData;
      }
      
      public function set teamBData(param1:Array) : void
      {
         this._teamBList = [];
         this._teamBData = param1;
         var _loc2_:uint = this.teamBData.length;
         this._teamBIsHero = false;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(Boolean(this.teamBData[_loc3_].htid) && Boolean(HeroDataUtil.isRoleHero(this.teamBData[_loc3_].htid)))
            {
               this._teamBIsHero = true;
            }
            this.addNewPlayer(this.teamBData[_loc3_],2);
            _loc3_++;
         }
      }
      
      public function get playerList() : Vector.<PlayerModel>
      {
         return this._playerList;
      }
      
      public function get teamAList() : Array
      {
         return this._teamAList;
      }
      
      public function get teamBList() : Array
      {
         return this._teamBList;
      }
      
      public function get teamAHpChange() : Number
      {
         return this._teamAHpChange;
      }
      
      public function get teamBHpHCange() : Number
      {
         return this._teamBHpHCange;
      }
      
      public function get teamAFormationID() : uint
      {
         return this._teamAFormationID;
      }
      
      public function set teamAFormationID(param1:uint) : void
      {
         this._teamAFormationID = param1;
      }
      
      public function get teamBFormationID() : uint
      {
         return this._teamBFormationID;
      }
      
      public function set teamBFormationID(param1:uint) : void
      {
         this._teamBFormationID = param1;
      }
      
      public function get teamBIsHero() : Boolean
      {
         return this._teamBIsHero;
      }
      
      public function get teamAIsHero() : Boolean
      {
         return this._teamAIsHero;
      }
      
      public function get teamALeaderModel() : PlayerModel
      {
         return this._teamALeaderModel;
      }
      
      public function set teamAIsHero(param1:Boolean) : void
      {
         this._teamAIsHero = param1;
      }
      
      public function set teamBIsHero(param1:Boolean) : void
      {
         this._teamBIsHero = param1;
      }
   }
}


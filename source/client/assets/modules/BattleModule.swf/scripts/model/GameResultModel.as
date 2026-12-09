package model
{
   import application.model.BattleItemFactory;
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.Item;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   
   public class GameResultModel
   {
      
      public static const TYPE_ARENA:int = 1;
      
      public static const TYPE_VASSAL:int = 2;
      
      public static const TYPE_RESOURCE:int = 3;
      
      public static const TYPE_HARBOR:int = 4;
      
      public static const TYPE_GUILD_SINGLE:int = 5;
      
      public static const TYPE_GUILD_TOTAL:int = 6;
      
      public static const TYPE_TEAM:int = 7;
      
      public static const TYPE_TREASURE:int = 8;
      
      public static const TYPE_COPY:int = 9;
      
      public static const TYPE_FANKANG:int = 10;
      
      public static const TYPE_BOSS:int = 11;
      
      public static const TYPE_LEITAISAI:int = 12;
      
      public static const TYPE_LUEDUO:int = 13;
      
      public static const TYPE_TUANDUIZHAN:int = 14;
      
      public static const TYPE_SHENYUANZUDUI:int = 17;
      
      public static const TYPE_TOWER_FIGHT:int = 16;
      
      public static const TYPE_KA_PAI:int = 18;
      
      public static const BLOOD_WAR:int = 19;
      
      public static const PUSH_TOWER:int = 20;
      
      public static const RANDOM_BOSS:int = 21;
      
      public static const TEAM_CONQUEST:int = 22;
      
      public static const PIRATE_ARENA:int = 23;
      
      public static const GUILD_DEFEND:int = 24;
      
      public static const STRONG_WORLD_FIGHT:int = 25;
      
      public static const TWELVE_MODULE_FIGHT:int = 26;
      
      public static const PARTNERTRIAL_FIGHT:int = 27;
      
      public static const GHOST_SHIP_FIGHT:int = 28;
      
      private var _type:int;
      
      private var _appraisal:String = "D";
      
      private var _equip:Array;
      
      private var _teamPrestige:int;
      
      private var _teamExp:int;
      
      private var _money:int;
      
      private var _teamAHpCost:int;
      
      private var _teamBHpCost:int;
      
      private var _gainGongXian:int;
      
      private var _round:int;
      
      private var _lostJingLi:int;
      
      private var _getJingLi:int;
      
      private var _lostBattleTime:int;
      
      private var _getChouMa:int;
      
      private var _getElementStone:int;
      
      private var _getEnergyStone:int;
      
      private var _techPoint:int;
      
      private var _guildDefendDamage:int;
      
      private var _devilSonValue:int;
      
      private var _team1Name:String;
      
      private var _team2Name:String;
      
      private var _heroList:Vector.<HeroBattleRewardData>;
      
      private var _data:Object;
      
      private var _fakeData:Boolean = true;
      
      private const TAG_TOWER_STONE:String = "stone";
      
      private const TAG_TOWER_GET_ELEMENTSTONE:String = "elements";
      
      private const TAG_FIGHT_GET_ENERGYSTONE:String = "energy";
      
      private const TAG_FIGHT_GET_DEFEATENERGY:String = "defeatEnergy";
      
      private const TAG_FIGHT_COST_ENERGY:String = "energy";
      
      private const TAG_FIGHT_COST_NUM:String = "fightNum";
      
      private const TAG_TYPE:String = "type";
      
      private const TAG_BATTLE_APPRAISAL:String = "appraisal";
      
      private const TAG_BATTLE_REWARD:String = "reward";
      
      private const TAG_TEAM_PRESTIGE:String = "prestige";
      
      private const TAG_TEAM_EXP:String = "experience";
      
      private const TAG_TEAM_GAIN_EQUIP:String = "equip";
      
      private const TAG_TEAM_MEMBER:String = "arrHero";
      
      private const TAG_MONEY:String = "belly";
      
      private const TAG_GongXian:String = "gongxian";
      
      private const TAG_HP_COST:String = "totalHpCost";
      
      private const TAG_TECH_POINT:String = "techPoint";
      
      private const TAG_GUILD_DEFEND_DAMAGE:String = "damage";
      
      private const TAG_DEVIL_SON_VALUE:String = "kernel";
      
      private const TAG_ROUND:String = "round";
      
      private const TAG_TEAM1:String = "team1";
      
      private const TAG_TEAM2:String = "team2";
      
      private const TAG_NAME:String = "name";
      
      private const TAG_CARD_REWARD:String = "poker_income";
      
      public function GameResultModel()
      {
         super();
      }
      
      private function getValue(param1:String) : int
      {
         if(param1 != "" && param1 != null)
         {
            return int(param1);
         }
         return 0;
      }
      
      private function checkMustNode() : void
      {
         if(this._data != null)
         {
            if(!this._data.hasOwnProperty(this.TAG_BATTLE_APPRAISAL))
            {
               Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含" + this.TAG_BATTLE_APPRAISAL + "属性(战斗结果)::bug id : 2012-2-25 11:49:27");
               throw new Error("后台战斗数据未包含" + this.TAG_BATTLE_APPRAISAL + "属性(战斗结果)::bug id : 2012-2-25 11:49:27");
            }
            if(!this._data.hasOwnProperty(this.TAG_TYPE))
            {
               Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含" + this.TAG_TYPE + "属性(战斗结果)::bug id ::2012-2-25 11:50:32");
               throw new Error("后台战斗数据未包含" + this.TAG_TYPE + "属性(战斗结果)::bug id ::2012-2-25 11:50:32");
            }
            if(!this._data.hasOwnProperty(this.TAG_TEAM1))
            {
               Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含" + this.TAG_TEAM1 + "属性(战斗结果)::bug id ::2012-2-25 11:51:32");
               throw new Error("后台战斗数据未包含" + this.TAG_TEAM1 + "属性(战斗结果)::bug id ::2012-2-25 11:51:32");
            }
            if(!this._data.hasOwnProperty(this.TAG_TEAM2))
            {
               Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含" + this.TAG_TEAM2 + "属性(战斗结果)::bug id ::2012-2-25 11:52:32");
               throw new Error("后台战斗数据未包含" + this.TAG_TEAM2 + "属性(战斗结果)::bug id ::2012-2-25 11:52:32");
            }
            if(!this._data[this.TAG_TEAM1].hasOwnProperty(this.TAG_HP_COST))
            {
               Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含:队伍1血量属性:" + this.TAG_TEAM_PRESTIGE + "::bug id : 2012-2-25 13:52:43");
               throw new Error("后台战斗数据未包含:队伍1血量属性:" + this.TAG_TEAM_PRESTIGE + "::bug id : 2012-2-25 13:52:43");
            }
            if(!this._data[this.TAG_TEAM2].hasOwnProperty(this.TAG_HP_COST))
            {
               Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含:队伍2血量属性:" + this.TAG_TEAM_PRESTIGE + "::bug id : 2012-2-25 13:54:33");
               throw new Error("后台战斗数据未包含:队伍2血量属性:" + this.TAG_TEAM_PRESTIGE + "::bug id : 2012-2-25 13:54:33");
            }
         }
      }
      
      private function checkTypeData() : void
      {
         var _loc1_:Object = this._data[this.TAG_BATTLE_REWARD];
         switch(this._type)
         {
            case TYPE_ARENA:
               if(!_loc1_.hasOwnProperty(this.TAG_TEAM_EXP))
               {
                  Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含:" + this.TAG_TEAM_EXP + "::bug id : 2012-2-25 13:53:33");
                  throw new Error("后台战斗数据(竞技场类型)未包含:" + this.TAG_TEAM_EXP + "属性(战斗结果)::bug id : 2012-2-25 13:53:33");
               }
               break;
            case TYPE_VASSAL:
            case TYPE_RESOURCE:
               break;
            case TYPE_HARBOR:
               if(_loc1_ == null || !_loc1_.hasOwnProperty(this.TAG_TEAM_PRESTIGE))
               {
                  Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含:" + this.TAG_TEAM_PRESTIGE + "::bug id : 2012-2-25 13:58:33");
                  throw new Error("后台战斗数据(攻打港口)未包含:" + this.TAG_TEAM_PRESTIGE + "属性(战斗结果)::bug id : 2012-2-25 13:58:33");
               }
               break;
            case TYPE_GUILD_SINGLE:
               break;
            case TYPE_GUILD_TOTAL:
               if(_loc1_ == null || !_loc1_.hasOwnProperty(this.TAG_TEAM_PRESTIGE))
               {
                  Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含:" + this.TAG_TEAM_PRESTIGE + "::bug id : 2012-2-25 13:59:33");
                  throw new Error("后台战斗数据(公会整场战斗)未包含:" + this.TAG_TEAM_PRESTIGE + "属性(战斗结果)::bug id : 2012-2-25 13:59:33");
               }
               break;
            case TYPE_TEAM:
               break;
            case TYPE_TREASURE:
               if(_loc1_ == null || !_loc1_.hasOwnProperty(this.TAG_MONEY))
               {
                  Config.clientDebug && PopUpCenter.alertWin("后台战斗数据未包含:" + this.TAG_MONEY + "::bug id : 2012-2-25 13:60:33");
                  throw new Error("后台战斗数据(寻宝)未包含:" + this.TAG_MONEY + "属性(战斗结果)::bug id : 2012-2-25 13:60:33");
               }
               break;
            case TYPE_SHENYUANZUDUI:
               if(_loc1_ == null)
               {
                  Config.clientDebug && PopUpCenter.alertWin("深渊组队数据错误未包含：raward ");
                  throw new Error("深渊组队数据错误未包含：raward ");
               }
               break;
            case TYPE_COPY:
            case TYPE_BOSS:
         }
      }
      
      private function prase() : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:uint = 0;
         var _loc6_:Item = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:HeroBattleRewardData = null;
         var _loc10_:uint = 0;
         var _loc11_:String = null;
         var _loc12_:HeroBattleRewardData = null;
         var _loc13_:HeroBattleRewardData = null;
         this._type = this._data[this.TAG_TYPE];
         if(this._data.hasOwnProperty(this.TAG_BATTLE_APPRAISAL))
         {
            this._appraisal = String(this._data[this.TAG_BATTLE_APPRAISAL]).toLowerCase();
         }
         var _loc1_:Array = this._data.battle as Array;
         if(Boolean(_loc1_) && _loc1_.length > 0)
         {
            this._round = _loc1_[_loc1_.length - 1][this.TAG_ROUND];
         }
         this._team1Name = this._data[this.TAG_TEAM1][this.TAG_NAME];
         this._team2Name = this._data[this.TAG_TEAM2][this.TAG_NAME];
         this._teamAHpCost = this.getValue(this._data[this.TAG_TEAM1][this.TAG_HP_COST]);
         this._teamBHpCost = this.getValue(this._data[this.TAG_TEAM2][this.TAG_HP_COST]);
         var _loc2_:Object = this._data[this.TAG_BATTLE_REWARD];
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_TEAM_PRESTIGE))
         {
            this._teamPrestige = this.getValue(_loc2_[this.TAG_TEAM_PRESTIGE]);
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_MONEY))
         {
            this._money = this.getValue(_loc2_[this.TAG_MONEY]);
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_GongXian))
         {
            this._gainGongXian = this.getValue(_loc2_[this.TAG_GongXian]);
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_TEAM_EXP))
         {
            this._teamExp = this.getValue(_loc2_[this.TAG_TEAM_EXP]);
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_FIGHT_COST_NUM))
         {
            this._lostBattleTime = _loc2_[this.TAG_FIGHT_COST_NUM];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_FIGHT_COST_ENERGY))
         {
            this._lostJingLi = _loc2_[this.TAG_FIGHT_COST_ENERGY];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_FIGHT_GET_DEFEATENERGY))
         {
            this._getJingLi = _loc2_[this.TAG_FIGHT_GET_DEFEATENERGY];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_TECH_POINT))
         {
            this._techPoint = _loc2_[this.TAG_TECH_POINT];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_CARD_REWARD))
         {
            this._getChouMa = _loc2_[this.TAG_CARD_REWARD];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_GUILD_DEFEND_DAMAGE))
         {
            this._guildDefendDamage = _loc2_[this.TAG_GUILD_DEFEND_DAMAGE];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_DEVIL_SON_VALUE))
         {
            this._devilSonValue = _loc2_[this.TAG_DEVIL_SON_VALUE];
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_TOWER_STONE))
         {
            _loc3_ = _loc2_[this.TAG_TOWER_STONE];
            if(_loc3_ == null || _loc3_[this.TAG_TOWER_GET_ELEMENTSTONE] == null || _loc3_[this.TAG_FIGHT_GET_ENERGYSTONE] == null)
            {
               this._getElementStone = 0;
               this._getEnergyStone = 0;
            }
            else
            {
               if(Boolean(_loc3_) && Boolean(_loc3_[this.TAG_TOWER_GET_ELEMENTSTONE]))
               {
                  this._getElementStone = _loc3_[this.TAG_TOWER_GET_ELEMENTSTONE];
               }
               if(Boolean(_loc3_) && Boolean(_loc3_[this.TAG_FIGHT_GET_ENERGYSTONE]))
               {
                  this._getEnergyStone = _loc3_[this.TAG_FIGHT_GET_ENERGYSTONE];
               }
            }
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_TEAM_GAIN_EQUIP))
         {
            this._equip = [];
            _loc4_ = _loc2_[this.TAG_TEAM_GAIN_EQUIP].item as Array;
            if((Boolean(_loc4_)) && _loc4_.length > 0)
            {
               while(_loc5_ < _loc4_.length)
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc4_[_loc5_],false,false);
                  this._equip.push(_loc6_);
                  _loc5_++;
               }
            }
         }
         if(Boolean(_loc2_) && _loc2_.hasOwnProperty(this.TAG_TEAM_MEMBER))
         {
            _loc7_ = _loc2_[this.TAG_TEAM_MEMBER];
            _loc8_ = _loc2_.arrHero;
            if(_loc7_)
            {
               this._heroList = new Vector.<HeroBattleRewardData>();
               _loc10_ = 0;
               for(var _loc16_ in _loc7_)
               {
                  _loc11_ = _loc16_;
                  _loc16_;
                  _loc12_ = new HeroBattleRewardData(_loc7_[_loc11_]);
                  _loc12_.team1Name = this._team1Name;
                  _loc12_.team2Name = this._team2Name;
                  this._heroList.push(_loc12_);
                  if(HeroDataUtil.isRoleHero(_loc12_.tid))
                  {
                     _loc9_ = _loc12_;
                     _loc10_ = this._heroList.length - 1;
                  }
               }
               if(_loc9_ != null)
               {
                  _loc13_ = this._heroList[0];
                  this._heroList[0] = _loc9_;
                  this._heroList[_loc10_] = _loc13_;
               }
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
         this.checkMustNode();
         this.checkTypeData();
         this.prase();
      }
      
      public function index(param1:uint) : HeroBattleRewardData
      {
         var _loc2_:HeroBattleRewardData = null;
         var _loc3_:int = int(this._heroList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(this._heroList[_loc4_].uid == param1)
            {
               _loc2_ = this._heroList[_loc4_];
               break;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function get appraisal() : String
      {
         return this._appraisal;
      }
      
      public function get isWin() : Boolean
      {
         if(Boolean(this._appraisal) && Boolean(this._appraisal.toLowerCase() != "e") && this._appraisal.toLowerCase() != "f")
         {
            return true;
         }
         return false;
      }
      
      public function get teamExp() : int
      {
         return this._teamExp;
      }
      
      public function get teamPrestige() : int
      {
         return this._teamPrestige;
      }
      
      public function get equip() : Array
      {
         return this._equip;
      }
      
      public function get heroList() : Vector.<HeroBattleRewardData>
      {
         return this._heroList;
      }
      
      public function get teamAHpCost() : int
      {
         return this._teamAHpCost;
      }
      
      public function get teamBHpCost() : int
      {
         return this._teamBHpCost;
      }
      
      public function get round() : int
      {
         return this._round;
      }
      
      public function get money() : int
      {
         return this._money;
      }
      
      public function get gainGongXian() : int
      {
         return this._gainGongXian;
      }
      
      public function get team1Name() : String
      {
         return this._team1Name;
      }
      
      public function get team2Name() : String
      {
         return this._team2Name;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function get getElementStone() : int
      {
         return this._getElementStone;
      }
      
      public function get getEnergyStone() : int
      {
         return this._getEnergyStone;
      }
      
      public function get lostBattleTime() : int
      {
         return this._lostBattleTime;
      }
      
      public function get getJingLi() : int
      {
         return this._getJingLi;
      }
      
      public function get lostJingLi() : int
      {
         return this._lostJingLi;
      }
      
      public function get getChouMa() : int
      {
         return this._getChouMa;
      }
      
      public function get techPoint() : int
      {
         return this._techPoint;
      }
      
      public function get guildDefendDamage() : int
      {
         return this._guildDefendDamage;
      }
      
      public function get devilSonValue() : int
      {
         return this._devilSonValue;
      }
   }
}


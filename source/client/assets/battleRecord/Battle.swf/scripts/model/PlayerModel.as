package model
{
   import application.model.BattleDataProxy;
   import application.model.BattleItemFactory;
   import battleConfig.BattleConfiger;
   import display.BenchMovieClip;
   import display.PlayerRole;
   import display.RenderManager;
   import display.grid.Parallelogram;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import game.data.MainData;
   import game.data.battle.PlayerDressListForBattle;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDevilFruit;
   import game.data.group.HeroGiftInfoADT;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import mx.events.PropertyChangeEvent;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public class PlayerModel extends EventDispatcher
   {
      
      public static const HERO_HP_CHANGE:String = "HERO_HP_CHANGE";
      
      private var _name:String;
      
      private var _id:uint;
      
      private var _normalAttackType:uint;
      
      private var _currentHP:Number;
      
      private var _maxHP:Number;
      
      private var _currentAngryPoint:int;
      
      private var _maxAngryPoint:uint;
      
      private var _job:uint;
      
      private var _postion:Parallelogram;
      
      private var _playerUI:PlayerRole;
      
      private var _reverse:Boolean;
      
      private var _level:uint;
      
      private var _teamid:uint;
      
      private var _index:uint;
      
      private var _indexInTeam:uint;
      
      private var _materialName:String;
      
      private var _skillNameList:Array;
      
      private var _friutList:Array;
      
      private var _modelid:uint;
      
      private var _smallHeadImgURL:String;
      
      private var _bigHeadImgURL:String;
      
      private var _simpleSkill:String;
      
      private var _rageSkill:String = "";
      
      private var _attackSkill:String = "";
      
      private var _isBench:Boolean = false;
      
      private var _benchBornEffect:BenchMovieClip;
      
      private var _reBornEffect:BenchMovieClip;
      
      protected var _equipInfo:Object;
      
      protected var _treasures:Array;
      
      protected var _elementsArr:Array;
      
      protected var _dressInfo:Object;
      
      protected var showDress:Boolean;
      
      private var _dressList:PlayerDressListForBattle;
      
      public var daimonApple:Object;
      
      protected var _natureSkillLv:int;
      
      public var partnerdress:Object;
      
      public var hpChangeCallBack:Function;
      
      public var rageChangeCallBack:Function;
      
      public var gift:HeroGiftInfoADT;
      
      public var devilFriut:HeroDevilFruit;
      
      public function PlayerModel()
      {
         super();
      }
      
      public function ini(param1:Object, param2:uint, param3:Parallelogram) : void
      {
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:Object = null;
         var _loc10_:int = 0;
         var _loc11_:Object = null;
         var _loc12_:game.items.framework.items.Item = null;
         var _loc13_:Object = null;
         var _loc14_:* = undefined;
         var _loc15_:String = null;
         var _loc16_:String = null;
         var _loc17_:String = null;
         var _loc4_:String = SourceManager.instance.getModelStringID(param1.htid,param1.hid);
         if(param1.currHp > 0)
         {
            this.currentHP = param1.currHp;
         }
         else
         {
            this.currentHP = param1.maxHp;
         }
         this.id = param1.hid;
         this.maxAngryPoint = 150;
         this.currentAngryPoint = param1.currRage;
         this.maxHP = param1.maxHp;
         this.attackSkill = param1.attackSkill;
         this.rageSkill = param1.rageSkill;
         this.indexInTeam = param1.position;
         this.index = param1.position;
         this.teamid = param2;
         this.equipInfo = param1.equipInfo;
         this.daimonApple = param1.daimonApple;
         this.partnerdress = param1.partnerdress;
         this.modelid = int(_loc4_);
         this.level = param1.level;
         this.natureSkillLv = int(param1.talnet_skill_level);
         this.gift = new HeroGiftInfoADT();
         if(param1.hasOwnProperty("bench"))
         {
            this._isBench = Boolean(param1.bench);
            if(this._isBench)
            {
               this._benchBornEffect = SourceManager.instance.getBenchRenderItem("BenchEffect") as BenchMovieClip;
            }
         }
         if(param1.hasOwnProperty("jewelry"))
         {
            _loc7_ = [];
            for each(_loc6_ in param1.jewelry)
            {
               if(_loc6_.hasOwnProperty("item_id") && _loc6_.hasOwnProperty("item_num") && _loc6_.hasOwnProperty("item_template_id") && _loc6_.hasOwnProperty("item_time") && _loc6_.hasOwnProperty("item_num"))
               {
                  _loc7_.push(_loc6_);
               }
            }
            if(_loc7_.length > 0)
            {
               this.treasures = _loc7_;
            }
         }
         if(param1.hasOwnProperty("element"))
         {
            _loc8_ = [];
            for each(_loc9_ in param1.element)
            {
               if(_loc9_.hasOwnProperty("item_id") && _loc9_.hasOwnProperty("item_num") && _loc9_.hasOwnProperty("item_template_id") && _loc9_.hasOwnProperty("item_time") && _loc9_.hasOwnProperty("item_num"))
               {
                  _loc8_.push(_loc9_);
               }
            }
            if(_loc8_.length > 0)
            {
               this._elementsArr = _loc8_;
            }
         }
         this.gift.ini(this.modelid,this.level);
         this.devilFriut = new HeroDevilFruit();
         var _loc5_:Array = HeroDataUtil.indexHeroDevilApple(this.modelid);
         if((Boolean(_loc5_)) && _loc5_.length > 0)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length)
            {
               _loc11_ = {};
               _loc11_.item_template_id = _loc5_[_loc10_];
               _loc11_.item_id = 0;
               _loc12_ = BattleItemFactory.creatItem(_loc11_,false,false);
               this.devilFriut.setFruitAt(_loc12_ as DevilFruit,_loc10_);
               _loc10_++;
            }
         }
         if(param1["dress"] != null)
         {
            this.dressInfo = param1.dress;
         }
         else
         {
            this.dressInfo = {};
         }
         this.showDress = Boolean(param1.show_dress);
         this.postion = param3;
         if(!this._isBench)
         {
            this.postion.playerID = param1.hid;
         }
         this.materialName = HeroDataUtil.getHeroModelid(uint(_loc4_));
         if(param1.imageDress)
         {
            _loc13_ = param1.imageDress;
            for(_loc14_ in _loc13_)
            {
               _loc15_ = HeroImageDressADT.getImageDressMaterial(_loc13_[_loc14_].template_id,this.modelid);
               if(_loc15_ != null && _loc15_ != "")
               {
                  this.materialName = _loc15_;
               }
            }
         }
         this._playerUI = new PlayerRole(param1.hid,"stand",param3,this.materialName,uint(_loc4_),param1.htid);
         if(param1.hasOwnProperty("master_haki_id") && param1.master_haki_id > 0)
         {
            this._playerUI.setRoleManlyEffect(param1.master_haki_id);
         }
         if(this.playerUI)
         {
            _loc16_ = HeroDataUtil.getHeroParticalerType(this.modelid);
            _loc17_ = BattleConfiger.getInstance().getRoleParticularName(_loc16_);
            this.playerUI.rolePaticalaer = _loc17_;
         }
         this.playerUI.roleName = param1.hid;
         if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(param1.htid) || MainData.getInstance().manlyData.judeHeroInPushTower(param1.htid))
         {
            this.playerUI.strongBloodBar.updateValue(this.currentHP,this.maxHP);
         }
         else
         {
            this.playerUI.bloodBar.updateProgressByVal(this.currentHP,this.maxHP);
         }
         if(this.playerUI.direction == 1)
         {
            if(this.teamid == 1)
            {
               TransFormToolOfBattleNineGrid.flop(this.playerUI.standAnimation);
               this.postion.needFlop = true;
               this.playerUI.reverse = true;
            }
            else
            {
               this.playerUI.reverse = false;
            }
         }
         else if(param2 != 1)
         {
            TransFormToolOfBattleNineGrid.flop(this.playerUI.standAnimation);
            this.postion.needFlop = true;
            this.playerUI.reverse = true;
         }
         else
         {
            this.playerUI.reverse = false;
         }
         this.playerUI.roleName = this.name;
      }
      
      public function dead() : void
      {
         if(this._currentHP > 0)
         {
            return;
         }
         if(Boolean(this._playerUI) && Boolean(this._playerUI.parent))
         {
            RenderManager.instance.removeFromRenderList(this._playerUI);
            this._playerUI.parent.removeChild(this._playerUI);
         }
      }
      
      public function dispose() : void
      {
         this.hpChangeCallBack = null;
         this.rageChangeCallBack = null;
         if(this._postion)
         {
            this._postion.playerID = 0;
            this._postion = null;
         }
         if(this._playerUI)
         {
            if(this._playerUI.parent)
            {
               this._playerUI.parent.removeChild(this._playerUI);
            }
            RenderManager.instance.removeFromRenderList(this._playerUI);
            this._playerUI.dispose();
            this._playerUI = null;
         }
         this._materialName = "";
      }
      
      public function get materialName() : String
      {
         return this._materialName;
      }
      
      public function set materialName(param1:String) : void
      {
         this._materialName = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function set id(param1:uint) : void
      {
         this._id = param1;
      }
      
      public function get normalAttackType() : uint
      {
         return this._normalAttackType;
      }
      
      public function set normalAttackType(param1:uint) : void
      {
         this._normalAttackType = param1;
      }
      
      public function get currentAngryPoint() : int
      {
         return this._currentAngryPoint;
      }
      
      private function set _1430348088currentAngryPoint(param1:int) : void
      {
         var _loc2_:int = this._currentAngryPoint;
         this._currentAngryPoint = param1;
         this.rageChangeCallBack != null && this.rageChangeCallBack();
      }
      
      public function angryPointChange(param1:int) : void
      {
         var _loc2_:int = this.currentAngryPoint;
         this.currentAngryPoint = this._currentAngryPoint + param1;
         if(this._currentAngryPoint < 0)
         {
            this.currentAngryPoint = 0;
         }
         this.checkRageBuff();
      }
      
      public function maxHpChange(param1:int) : void
      {
         this._maxHP -= param1;
      }
      
      private function checkRageBuff() : void
      {
         if(this._currentAngryPoint >= 100)
         {
            if(!this._playerUI.rageAnimation)
            {
               this._playerUI.rageAnimation = SourceManager.instance.getRenderItem("heffect_15");
               this._playerUI.rageAnimation.mouseEnabled = false;
               this._playerUI.rageAnimation.mouseChildren = false;
               this._playerUI.addChild(this._playerUI.rageAnimation);
            }
         }
         else if(this._playerUI.rageAnimation)
         {
            this._playerUI.rageAnimation.parent && this._playerUI.rageAnimation.parent.removeChild(this._playerUI.rageAnimation);
            this._playerUI.rageAnimation = null;
         }
      }
      
      public function get job() : uint
      {
         return this._job;
      }
      
      public function set job(param1:uint) : void
      {
         this._job = param1;
      }
      
      public function get treasures() : Array
      {
         return this._treasures;
      }
      
      public function set treasures(param1:Array) : void
      {
         this._treasures = param1;
      }
      
      public function set elements(param1:Array) : void
      {
         this._elementsArr = param1;
      }
      
      public function get elements() : Array
      {
         return this._elementsArr;
      }
      
      public function get currentHP() : Number
      {
         return this._currentHP;
      }
      
      private function set _657607745currentHP(param1:Number) : void
      {
         this._currentHP = param1;
         this.dispatchEvent(new Event(HERO_HP_CHANGE));
         this.hpChangeCallBack != null && this.hpChangeCallBack();
      }
      
      public function hpChange(param1:Number) : void
      {
         this.currentHP = this._currentHP - param1;
      }
      
      public function get isDead() : Boolean
      {
         if(this.currentHP > 0)
         {
            return false;
         }
         return true;
      }
      
      public function get postion() : Parallelogram
      {
         return this._postion;
      }
      
      public function set postion(param1:Parallelogram) : void
      {
         this._postion = param1;
         if(this._playerUI)
         {
            this._playerUI.position = param1;
            this._playerUI.x = this._postion.centerPoint.x;
            this._playerUI.y = this._postion.centerPoint.y;
            if(this._playerUI.currentPosition)
            {
               this._playerUI.currentPosition.x = this._postion.centerPoint.x;
               this._playerUI.currentPosition.y = this._postion.centerPoint.y;
            }
         }
         if(this._benchBornEffect)
         {
            this._benchBornEffect.x = this._postion.centerPoint.x;
            this._benchBornEffect.y = this._postion.centerPoint.y;
         }
      }
      
      public function get playerUI() : PlayerRole
      {
         return this._playerUI as PlayerRole;
      }
      
      public function set playerUI(param1:PlayerRole) : void
      {
         this._playerUI = param1;
         if(this._postion)
         {
            this._postion.playerID = this._playerUI.uid;
         }
      }
      
      public function get reverse() : Boolean
      {
         return this._reverse;
      }
      
      public function set reverse(param1:Boolean) : void
      {
         this._reverse = param1;
      }
      
      public function get teamid() : uint
      {
         return this._teamid;
      }
      
      public function set teamid(param1:uint) : void
      {
         this._teamid = param1;
      }
      
      public function get maxHP() : Number
      {
         return this._maxHP;
      }
      
      public function set maxHP(param1:Number) : void
      {
         this._maxHP = param1;
      }
      
      public function get maxAngryPoint() : uint
      {
         return this._maxAngryPoint;
      }
      
      public function set maxAngryPoint(param1:uint) : void
      {
         this._maxAngryPoint = param1;
      }
      
      public function get index() : uint
      {
         return this._index;
      }
      
      public function set index(param1:uint) : void
      {
         this._index = param1;
      }
      
      public function get natureSkillLv() : uint
      {
         return this._natureSkillLv;
      }
      
      public function set natureSkillLv(param1:uint) : void
      {
         this._natureSkillLv = param1;
      }
      
      public function get level() : uint
      {
         return this._level;
      }
      
      public function set level(param1:uint) : void
      {
         this._level = param1;
      }
      
      public function get friutList() : Array
      {
         return this._friutList;
      }
      
      public function get skillNameList() : Array
      {
         return this._skillNameList;
      }
      
      public function get indexInTeam() : uint
      {
         return this._indexInTeam;
      }
      
      public function set indexInTeam(param1:uint) : void
      {
         this._indexInTeam = param1;
      }
      
      public function get modelid() : uint
      {
         return this._modelid;
      }
      
      public function set modelid(param1:uint) : void
      {
         this._modelid = param1;
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(!_loc2_)
         {
            return;
         }
         if(!HeroDataUtil.isRoleHero(this._modelid))
         {
            this.name = HeroDataUtil.indexHeroNameBytid(this._modelid);
         }
         else if(this.teamid == 1)
         {
            this.name = _loc2_.playerTeamModel.teamName;
         }
         else
         {
            this.name = _loc2_.armyTeamModel.teamName;
         }
         if(Boolean(_loc2_.blood_mastername) && Boolean(_loc2_.blood_mastername[this.id]))
         {
            this.name = _loc2_.blood_mastername[this.id];
         }
         if(Boolean(this.teamid == 1) && Boolean(_loc2_.worldteam_name_left) && Boolean(_loc2_.worldteam_name_left[this.id]))
         {
            this.name = _loc2_.worldteam_name_left[this.id];
         }
         if(Boolean(this.teamid == 2) && Boolean(_loc2_.worldteam_name_right) && Boolean(_loc2_.worldteam_name_right[this.id]))
         {
            this.name = _loc2_.worldteam_name_right[this.id];
         }
         var _loc3_:String = HeroDataUtil.indexHeroSmallHeadImgBytid(this._modelid);
         if(_loc3_ != null && _loc3_ != "")
         {
            this._smallHeadImgURL = UrlManager.getHeroUrl(_loc3_);
         }
         _loc3_ = HeroDataUtil.indexHeroBigHeadImgBytid(this._modelid);
         if(_loc3_ != null && _loc3_ != "")
         {
            this._bigHeadImgURL = UrlManager.getHeroUrl(_loc3_);
         }
      }
      
      public function get smallHeadImgURL() : String
      {
         return this._smallHeadImgURL;
      }
      
      public function get BigHeadImgURL() : String
      {
         return this._bigHeadImgURL;
      }
      
      public function get simpleSkill() : String
      {
         return this._simpleSkill;
      }
      
      public function set simpleSkill(param1:String) : void
      {
         this._simpleSkill = param1;
      }
      
      public function get rageSkill() : String
      {
         return this._rageSkill;
      }
      
      public function set rageSkill(param1:String) : void
      {
         this._rageSkill = param1;
      }
      
      public function get attackSkill() : String
      {
         return this._attackSkill;
      }
      
      public function set attackSkill(param1:String) : void
      {
         this._attackSkill = param1;
      }
      
      public function get equipInfo() : Object
      {
         return this._equipInfo;
      }
      
      public function set equipInfo(param1:Object) : void
      {
         this._equipInfo = param1;
      }
      
      public function get dressInfo() : Object
      {
         return this._dressInfo;
      }
      
      public function set dressInfo(param1:Object) : void
      {
         this._dressInfo = param1;
         this._dressList = new PlayerDressListForBattle();
         this._dressList.ini(this._dressInfo);
      }
      
      public function get dressList() : PlayerDressListForBattle
      {
         return this._dressList;
      }
      
      public function get isBench() : Boolean
      {
         return this._isBench;
      }
      
      public function get benchBornEffect() : BenchMovieClip
      {
         return this._benchBornEffect;
      }
      
      public function setRebornEffect() : void
      {
         this._reBornEffect = SourceManager.instance.getBenchRenderItem("HeroReborn") as BenchMovieClip;
         this._reBornEffect.x = this._postion.centerPoint.x;
         this._reBornEffect.y = this._postion.centerPoint.y;
         this._reBornEffect.toPlayerUI = this.playerUI;
      }
      
      public function get reBornEffect() : BenchMovieClip
      {
         return this._reBornEffect;
      }
      
      [Bindable(event="propertyChange")]
      public function set currentHP(param1:Number) : void
      {
         var _loc2_:Object = this.currentHP;
         if(_loc2_ !== param1)
         {
            this._657607745currentHP = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currentHP",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set currentAngryPoint(param1:int) : void
      {
         var _loc2_:Object = this.currentAngryPoint;
         if(_loc2_ !== param1)
         {
            this._1430348088currentAngryPoint = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currentAngryPoint",_loc2_,param1));
            }
         }
      }
   }
}


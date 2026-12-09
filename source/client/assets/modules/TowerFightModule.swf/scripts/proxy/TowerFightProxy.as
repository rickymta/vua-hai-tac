package proxy
{
   import game.data.MainData;
   import game.data.bag.BagData;
   import game.data.battle.BattleModuleParams;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import gameData.BigLevelData;
   import gameData.FormationDataOfTowerFight;
   import gameData.SmallLevelData;
   import gameData.SmallLevelGetThingsData;
   import gameData.TopList.TopListItemData;
   import gameData.TopList.TowerFightTopListData;
   import gameData.TowerData;
   import gameData.fight.TeamsXMLData;
   import gameData.requestStruck.RequestAddTowerFightTime;
   import gameData.requestStruck.RequestFightADT;
   import gameData.requestStruck.RequestFormationChange;
   import gameData.requestStruck.RequestGetGift;
   import gameData.requestStruck.RequestGetNPCList;
   import gameData.requestStruck.RequestGetSelfTopOder;
   import gameData.requestStruck.RequestGetTopList;
   import gameData.requestStruck.RequestWatchBattle;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TowerFightProxy extends Proxy
   {
      
      public static const NAME:String = "FightConfigPannelMediator";
      
      public var xmlData:TeamsXMLData;
      
      public var towerData:TowerData;
      
      public var formationdata:FormationDataOfTowerFight;
      
      private var stoneInfoComplete:Boolean;
      
      public function TowerFightProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this.xmlData = new TeamsXMLData();
         this.xmlData.ini();
         this.towerData = new TowerData();
         this.towerData.ini();
         this.formationdata = new FormationDataOfTowerFight();
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_GET_GETIIMPELDOWNINFO,this.handleEnterTowerResult);
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_GETTOP,this.handleTowerTopDataComplete);
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_SAVINGACE,this.handleTowerFightResult);
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_GET_REFRESHNPCLIST,this.handleGetNPCListResult);
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_REFRESHNPCLISTBYGOLD,this.handleGetNPCListResult);
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_GETPRIZE,this.handleGetReward);
         BabelTimeSocket.getInstance().regCallback(TowerFightNetConst.CS_TOWER_FIGHT_BUYCHALLENGETIME,this.handleAddTowerFightTimeResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETREPLAYLIST,this.handleGetReplayHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_STRENGTH_INFO,this.handleStoneInfo);
      }
      
      override public function onRemove() : void
      {
         if(this.xmlData)
         {
            this.xmlData.dispose();
         }
         if(this.towerData)
         {
            this.towerData.dispose();
            this.towerData = null;
         }
         if(this.formationdata)
         {
            this.formationdata = null;
         }
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_GET_GETIIMPELDOWNINFO,this.handleEnterTowerResult);
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_GETTOP,this.handleTowerTopDataComplete);
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_SAVINGACE,this.handleTowerFightResult);
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_GET_REFRESHNPCLIST,this.handleGetNPCListResult);
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_REFRESHNPCLISTBYGOLD,this.handleGetNPCListResult);
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_GETPRIZE,this.handleGetReward);
         BabelTimeSocket.getInstance().removeCallback(TowerFightNetConst.CS_TOWER_FIGHT_BUYCHALLENGETIME,this.handleAddTowerFightTimeResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETREPLAYLIST,this.handleGetReplayHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_STRENGTH_INFO,this.handleStoneInfo);
      }
      
      public function requestReplayList(param1:uint) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETREPLAYLIST,new SocketCallback(NetConst.RE_COPY_GETREPLAYLIST,[param1]),param1);
      }
      
      public function canNotAttackTip(param1:uint, param2:uint) : String
      {
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc7_:SmallLevelData = null;
         var _loc4_:BigLevelData = this.towerData.indexBigLevelData(param1);
         var _loc6_:SmallLevelData = _loc4_.indexSmallLevelData(param2);
         if(_loc4_)
         {
            if(uint(_loc4_.levelIndex) > uint(this.towerData.currentMaxDeepBigLevelData.levelIndex))
            {
               _loc3_ = "不能越级挑战";
            }
            else if(uint(_loc4_.levelIndex) < uint(this.towerData.currentMaxDeepBigLevelData.levelIndex))
            {
               if(_loc4_.isHideLevelType && !_loc4_.isPassed)
               {
                  _loc7_ = _loc4_.indexSmallLevelData(_loc4_.progressOfSmall);
                  if(!_loc7_)
                  {
                     throw new Error("towerfight canAttack error");
                  }
                  if(_loc6_.levelIndex <= _loc7_.levelIndex)
                  {
                     _loc3_ = "可以攻击";
                  }
                  else
                  {
                     _loc3_ = _loc5_ = StringUtil.substitute(Globalization.getString("towerfight.14"),_loc7_.name);
                  }
               }
               else
               {
                  _loc3_ = "可以攻击";
               }
            }
            else if(_loc6_)
            {
               if(uint(_loc6_.levelIndex) <= uint(this.towerData.currentMaxDeepSmallLevelData.levelIndex))
               {
                  _loc3_ = "可以攻击";
               }
               else
               {
                  _loc3_ = _loc5_ = StringUtil.substitute(Globalization.getString("towerfight.14"),this.towerData.currentMaxDeepSmallLevelData.name);
               }
            }
         }
         return _loc3_;
      }
      
      public function canAttack(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc6_:SmallLevelData = null;
         var _loc4_:BigLevelData = this.towerData.indexBigLevelData(param1);
         var _loc5_:SmallLevelData = _loc4_.indexSmallLevelData(param2);
         if(_loc4_)
         {
            if(uint(_loc4_.levelIndex) > uint(this.towerData.currentMaxDeepBigLevelData.levelIndex))
            {
               _loc3_ = false;
            }
            else if(uint(_loc4_.levelIndex) < uint(this.towerData.currentMaxDeepBigLevelData.levelIndex))
            {
               if(_loc4_.isHideLevelType && !_loc4_.isPassed)
               {
                  _loc6_ = _loc4_.indexSmallLevelData(_loc4_.progressOfSmall);
                  if(_loc6_)
                  {
                     if(_loc5_.levelIndex <= _loc6_.levelIndex)
                     {
                        return true;
                     }
                     return false;
                  }
                  throw new Error("towerfight canAttack error");
               }
               _loc3_ = true;
            }
            else if(_loc5_)
            {
               if(uint(_loc5_.levelIndex) <= uint(this.towerData.currentMaxDeepSmallLevelData.levelIndex))
               {
                  _loc3_ = true;
               }
               else
               {
                  _loc3_ = false;
               }
            }
         }
         return _loc3_;
      }
      
      public function requestStoneInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_SMITH_INFO,new SocketCallback(NetConst.RE_TREASURE_STRENGTH_INFO));
      }
      
      public function requestTowerInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_GET_GETIIMPELDOWNINFO,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_GET_GETIIMPELDOWNINFO));
      }
      
      public function requestQuitTower() : void
      {
      }
      
      public function requestTowerFight(param1:RequestFightADT) : void
      {
         if(param1)
         {
            if(param1.isNPC)
            {
               BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_SAVINGACE,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_SAVINGACE,[param1]),param1.targetid,param1.heroes,param1.formationid);
            }
            else
            {
               BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_SAVINGACE,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_SAVINGACE,[param1]),param1.targetid);
            }
         }
      }
      
      public function requestAddTowerFightTime(param1:RequestAddTowerFightTime) : void
      {
         BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_BUYCHALLENGETIME,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_BUYCHALLENGETIME,[param1]));
      }
      
      public function requestGetGift(param1:RequestGetGift) : void
      {
         BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_GETPRIZE,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_GETPRIZE,[param1]));
      }
      
      public function requestTopList(param1:RequestGetTopList) : void
      {
      }
      
      public function requestGetSelfOrder(param1:RequestGetSelfTopOder) : void
      {
      }
      
      public function requestGetNPCList(param1:RequestGetNPCList) : void
      {
         if(param1.goldCost <= 0)
         {
            BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_GET_REFRESHNPCLIST,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_GET_REFRESHNPCLIST,[param1]),param1.smallid);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_REFRESHNPCLISTBYGOLD,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_REFRESHNPCLISTBYGOLD,[param1]),param1.smallid);
         }
      }
      
      public function switchFormation(param1:RequestFormationChange) : void
      {
         if(param1.isNPC)
         {
         }
      }
      
      public function updateFormation(param1:RequestFormationChange) : void
      {
         if(param1.isNPC)
         {
         }
      }
      
      public function upGradeFormation(param1:RequestFormationChange) : void
      {
         if(param1.isNPC)
         {
         }
      }
      
      protected function handleTowerTopDataComplete(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         MainData.getInstance().towerFight.refreshData(_loc2_);
         this.refreshTop();
         this.requestStoneInfo();
      }
      
      protected function handleEnterTowerResult(param1:SocketDataEvent) : void
      {
         var _loc2_:uint = uint(MainData.getInstance().userData.cur_formation);
         this.towerData.praseData(param1.data);
         BabelTimeSocket.getInstance().sendMessage(TowerFightNetConst.CS_TOWER_FIGHT_GETTOP,new SocketCallback(TowerFightNetConst.CS_TOWER_FIGHT_GETTOP),0,100);
      }
      
      private function refreshTop() : void
      {
         var _loc2_:Array = null;
         var _loc3_:TopListItemData = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         var _loc7_:TopListItemData = null;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:BigLevelData = null;
         this.towerData.topData = new TowerFightTopListData();
         var _loc1_:Object = MainData.getInstance().towerFight.sourceData;
         if(_loc1_.top != null && _loc1_.self != null)
         {
            _loc2_ = _loc1_.top;
            if(_loc2_)
            {
               _loc5_ = _loc2_.length;
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = new TopListItemData();
                  _loc8_ = uint(_loc2_[_loc6_].floor);
                  _loc9_ = uint(this.xmlData.indexSmallTeamXML(_loc2_[_loc6_].floor).@parentid);
                  _loc10_ = this.towerData.indexBigLevelData(_loc9_);
                  _loc7_.bigLevelid = _loc9_;
                  _loc7_.bigLevelName = _loc10_.name;
                  _loc7_.smallLevelid = _loc2_[_loc6_].floor;
                  _loc7_.levelName = StringUtil.substitute(Globalization.getString("towerfight.3"),_loc10_.indexSmallLevelData(_loc8_).levelIndex);
                  _loc7_.smallLevelName = _loc10_.indexSmallLevelData(_loc8_).name;
                  _loc7_.level = _loc2_[_loc6_].level;
                  _loc7_.name = _loc2_[_loc6_].uname;
                  _loc7_.id = _loc2_[_loc6_].utid;
                  _loc7_.index = _loc6_;
                  this.towerData.topData.addItem(_loc7_);
                  _loc6_++;
               }
            }
            _loc3_ = new TopListItemData();
            _loc3_.bigLevelid = uint(this.towerData.currentMaxDeepBigLevelData.id);
            _loc3_.bigLevelName = this.towerData.currentMaxDeepBigLevelData.name;
            _loc3_.smallLevelid = this.towerData.currentMaxDeepSmallLevelData.id;
            _loc3_.smallLevelName = this.towerData.currentMaxDeepSmallLevelData.name;
            _loc4_ = MainData.getInstance().groupData.roleModle;
            _loc3_.level = _loc4_.level;
            _loc3_.name = _loc4_.name;
            _loc3_.id = MainData.getInstance().userData.utid;
            _loc3_.index = _loc1_.self;
            this.towerData.topData.myItem = _loc3_;
            this.towerData.topData.ini(MainData.getInstance().towerFight.sourceData);
            return;
         }
         if(Config.clientDebug)
         {
            PopUpCenter.alertWin("推进城 排行榜数据错误",null,null,true);
         }
         throw new Error("推进城 排行榜数据错误");
      }
      
      protected function handleStoneInfo(param1:SocketDataEvent) : void
      {
         this.stoneInfoComplete = true;
         this.towerData.refreshElementStone(param1.data.element);
         this.towerData.refreshEnergyStone(param1.data.energy);
         this.towerData.refreshEmoyinziStone(param1.data.emoyinzi);
         this.refreshTop();
         this.sendNotification(TowerFightNotifications.ENTER_TOWER);
      }
      
      protected function handleTowerFightResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Boolean = false;
         var _loc6_:RequestFightADT = null;
         var _loc7_:BigLevelData = null;
         var _loc8_:SmallLevelData = null;
         var _loc9_:BattleModuleParams = null;
         var _loc10_:BigLevelData = null;
         var _loc11_:ModuleParams = null;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc14_:BigLevelData = null;
         var _loc15_:Object = null;
         var _loc16_:Vector.<Item> = null;
         var _loc17_:SmallLevelGetThingsData = null;
         var _loc18_:String = null;
         var _loc19_:BagData = null;
         var _loc20_:Item = null;
         var _loc21_:Vector.<SlotTemplete> = null;
         var _loc22_:int = 0;
         var _loc23_:SlotTemplete = null;
         var _loc24_:RequestWatchBattle = null;
         var _loc25_:SmallLevelData = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = int(_loc2_.appraisal);
            _loc4_ = _loc2_.fightRet;
            _loc5_ = uint(_loc2_.appraisal) < 8;
            _loc6_ = param1.callbackParames[0] as RequestFightADT;
            _loc7_ = this.towerData.indexBigLevelData(_loc6_.bigLevelid);
            _loc7_.smallLevelModelList;
            _loc8_ = _loc7_.indexSmallLevelData(_loc6_.targetid);
            _loc9_ = new BattleModuleParams();
            _loc9_.battleString = _loc4_;
            _loc9_.isChallenged = true;
            if(_loc6_.skipMovie)
            {
               _loc11_ = new ModuleParams(ModuleName.module_battle_result,ModuleParams.act_Open,_loc9_);
               _loc11_.isCenter = true;
               _loc11_.isModel = false;
               sendNotification(NoticeConst.HANDLE_MODULE,_loc11_);
               sendNotification(NoticeConst.BATTLE_PLAY_END);
            }
            else
            {
               sendNotification(NoticeConst.ENTER_BATTLE,_loc9_);
            }
            if(_loc5_)
            {
               if(!_loc8_.isPassed)
               {
                  _loc15_ = _loc2_.reward.bag;
                  _loc16_ = new Vector.<Item>();
                  if(_loc15_)
                  {
                     for(_loc18_ in _loc15_)
                     {
                        _loc19_ = MainData.getInstance().bagData.getBagByGridIndex(int(_loc18_));
                        if(_loc19_)
                        {
                           _loc20_ = ItemFactory.creatItem(_loc15_[_loc18_]);
                           _loc19_.addGrid(int(_loc18_),_loc20_);
                           _loc16_.push(_loc20_);
                        }
                     }
                  }
                  _loc17_ = new SmallLevelGetThingsData();
                  if(_loc16_.length > 0)
                  {
                     _loc21_ = new Vector.<SlotTemplete>();
                     _loc22_ = 0;
                     while(_loc22_ < _loc16_.length)
                     {
                        _loc23_ = new SlotTemplete();
                        _loc23_.tempID = _loc16_[_loc22_].template.namespace1::id;
                        _loc21_.push(_loc23_);
                        _loc22_++;
                     }
                     _loc17_.items = _loc21_;
                  }
                  _loc17_.belly = _loc8_.canGetBelly;
                  _loc17_.exp = _loc8_.canGetExperience;
                  _loc17_.rewardElementStone = _loc8_.rewardElementStone;
                  _loc17_.rewardEnergyStone = _loc8_.rewardEnergyStone;
                  _loc17_.rewardDemonKernel = _loc8_.rewardDemonKernel;
                  this.towerData.refreshElementStone(this.towerData.elementStone + _loc8_.rewardElementStone);
                  this.towerData.refreshEnergyStone(this.towerData.energyStone + _loc8_.rewardEnergyStone);
                  this.towerData.refreshEmoyinziStone(this.towerData.emoyinziStone + _loc8_.rewardDemonKernel);
                  this.sendNotification(TowerFightNotifications.REFRESH_TOWER_LEVEL_GET_REWARD_COMPONENT,_loc17_);
                  _loc7_.addGetThing(_loc17_);
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc8_.canGetBelly;
                  MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc8_.canGetExperience;
               }
               _loc7_.setPassByid(uint(_loc8_.id));
               if(_loc8_.id == _loc7_.endSmallLevelData.id)
               {
                  _loc7_.progressOfSmall = 0;
                  _loc7_.setAllSmallLevelPass();
                  _loc7_.isChallenging = false;
                  _loc7_.isPassed = true;
                  _loc7_.isOpen = false;
                  if(_loc7_.isHideLevelType)
                  {
                     _loc7_.hideLevelIsOpen = false;
                     _loc7_.isOpen = false;
                     this.sendNotification(TowerFightNotifications.TOWER_FIGHT_DELETE_HIDE_LEVEL,_loc7_);
                     _loc14_ = _loc7_.parentBigLevel;
                     this.towerData.currentBigLevelData = _loc14_;
                     this.towerData.currentSmallLevelData = _loc14_.endSmallLevelData;
                     this.sendNotification(TowerFightNotifications.ENTER_TOWER_BIG_NORMAL_LEVEL,_loc14_);
                     return;
                  }
                  _loc14_ = this.towerData.indexNextLevelBigLevel(_loc7_.levelIndex);
                  if((Boolean(_loc14_)) && _loc14_.needLevel <= MainData.getInstance().groupData.roleModle.level)
                  {
                     this.towerData.currentBigLevelData = _loc14_;
                     this.towerData.currentSmallLevelData;
                     _loc12_ = true;
                     if(!_loc14_.startSmallLevelData.isPassed)
                     {
                        this.towerData.currentSmallLevelData = _loc14_.startSmallLevelData;
                        this.towerData.currentBigLevelData.progressOfSmall = uint(this.towerData.currentSmallLevelData.id);
                        this.towerData.currentMaxDeepSmallLevelData = this.towerData.currentSmallLevelData;
                     }
                     else if(_loc14_.progressOfSmall > 0)
                     {
                        this.towerData.currentSmallLevelData = _loc14_.indexSmallLevelData(_loc14_.progressOfSmall);
                     }
                     else
                     {
                        this.towerData.currentSmallLevelData = _loc14_.endSmallLevelData;
                     }
                  }
               }
               else
               {
                  this.towerData.currentSmallLevelData = _loc7_.indexSmallLevelData(_loc8_.nextLevelid);
                  if(this.towerData.currentSmallLevelData == null)
                  {
                     throw new Error("this.towerData.currentSmallLevelData == null");
                  }
               }
               this.sendNotification(TowerFightNotifications.TOWER_FIGHT_REMOVE_ARROW,_loc8_);
               if(this.towerData.currentBigLevelData.levelIndex > this.towerData.currentMaxDeepBigLevelData.levelIndex)
               {
                  this.towerData.currentMaxDeepBigLevelData = this.towerData.currentBigLevelData;
               }
               if(this.towerData.currentSmallLevelData.bigLevelid == this.towerData.currentMaxDeepSmallLevelData.bigLevelid)
               {
                  if(this.towerData.currentSmallLevelData.levelIndex > this.towerData.currentMaxDeepSmallLevelData.levelIndex)
                  {
                     this.towerData.currentMaxDeepSmallLevelData = this.towerData.currentSmallLevelData;
                  }
               }
               if(!this.towerData.currentSmallLevelData.isPassed)
               {
                  this.towerData.currentBigLevelData.progressOfSmall = uint(this.towerData.currentSmallLevelData.id);
               }
               if(!this.towerData.currentBigLevelData.isOpen && !this.towerData.currentBigLevelData.isHideLevelType && !this.towerData.currentBigLevelData.isPassed)
               {
                  this.towerData.currentBigLevelData.isOpen = true;
                  this.sendNotification(TowerFightNotifications.TOWER_FIGHT_UNLOCK_BIG_LEVEL,this.towerData);
               }
               this.sendNotification(TowerFightNotifications.TOWER_FIGHT_REWARD_THINGS_CHANGE,this.towerData);
               if(_loc12_)
               {
                  this.sendNotification(TowerFightNotifications.ENTER_TOWER_BIG_NORMAL_LEVEL,this.towerData.currentBigLevelData);
                  if(!this.towerData.currentBigLevelData.isPassed && !this.towerData.currentBigLevelData.startSmallLevelData.isPassed && !_loc7_.isHideLevelType)
                  {
                     _loc24_ = new RequestWatchBattle();
                     _loc24_.battleString = _loc4_;
                     _loc24_.bigid = uint(_loc7_.id);
                     this.sendNotification(TowerFightNotifications.TOWER_FIGHT_WATCH_BATTLE,_loc24_);
                  }
               }
               if(this.towerData.currentBigLevelData.id == this.towerData.currentMaxDeepBigLevelData.id)
               {
                  if(!this.towerData.currentMaxDeepSmallLevelData.isPassed)
                  {
                     this.sendNotification(TowerFightNotifications.TOWER_FIGHT_ADD_ARROW_TO,this.towerData.currentMaxDeepSmallLevelData);
                  }
               }
               else
               {
                  _loc25_ = this.towerData.currentBigLevelData.indexSmallLevelData(this.towerData.currentBigLevelData.progressOfSmall);
                  if((Boolean(_loc25_)) && !_loc25_.isPassed)
                  {
                     this.sendNotification(TowerFightNotifications.TOWER_FIGHT_ADD_ARROW_TO,_loc25_);
                  }
               }
               this.sendNotification(TowerFightNotifications.TOWER_FIGHT_REWARD_TIME_CHANGE,this.towerData);
               this.sendNotification(TowerFightNotifications.TOWER_FIGHT_BIG_LEVEL_GIFT_BOX_STATE_REFERSH,this.towerData.currentBigLevelData);
            }
            else
            {
               --this.towerData.challenge_left_num;
               if(this.towerData.challenge_left_num < 0)
               {
                  this.towerData.challenge_left_num = 0;
               }
            }
            this.sendNotification(TowerFightNotifications.REFRESH_TOWER_FIGHT_NUM);
         }
      }
      
      private function handleGetReward(param1:SocketDataEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:BigLevelData = null;
         var _loc9_:String = null;
         var _loc10_:BagData = null;
         var _loc11_:Item = null;
         this.towerData.iniTowerInfo(param1.data.info);
         var _loc2_:Array = this.towerData.refreshFloorInfo(param1.data.info.va_impel_info.progress);
         if(Boolean(_loc2_) && Boolean(_loc2_.length))
         {
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               _loc7_ = _loc2_[_loc6_];
               _loc8_ = this.towerData.indexBigLevelData(_loc7_.id);
               _loc8_.hideLevelIsOpen = true;
               _loc8_.progressOfSmall = uint(_loc8_.startSmallLevelData.id);
               this.sendNotification(TowerFightNotifications.TOWER_FIGHT_UNLOCK_HIDE_LEVEL,_loc8_);
               _loc6_++;
            }
         }
         var _loc3_:RequestGetGift = param1.callbackParames[0];
         _loc3_.refreshHideLevelInfo(_loc2_);
         if(_loc3_.goldCost > 0)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_.goldCost;
         }
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc3_.exp;
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc3_.belly;
         this.sendNotification(TowerFightNotifications.TOWER_FIGHT_REWARD_TIME_CHANGE,this.towerData);
         var _loc4_:Object = param1.data.reward.bag;
         var _loc5_:Vector.<Item> = new Vector.<Item>();
         if(_loc4_)
         {
            for(_loc9_ in _loc4_)
            {
               _loc10_ = MainData.getInstance().bagData.getBagByGridIndex(int(_loc9_));
               if(_loc10_)
               {
                  _loc11_ = ItemFactory.creatItem(_loc4_[_loc9_]);
                  _loc10_.addGrid(int(_loc9_),_loc11_);
                  _loc5_.push(_loc11_);
               }
            }
         }
         if(Boolean(_loc5_) && Boolean(_loc5_.length))
         {
            _loc3_.refreshItems(_loc5_);
         }
         this.towerData.refreshElementStone(this.towerData.elementStone + _loc3_.elementStone);
         this.towerData.refreshEnergyStone(this.towerData.energyStone + _loc3_.energyStone);
         this.towerData.refreshEmoyinziStone(this.towerData.emoyinziStone + _loc3_.demonKernel);
         this.sendNotification(TowerFightNotifications.TOWER_FIGHT_REWARD_TIME_CHANGE,this.towerData);
         this.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("towerfight.69"),_loc3_.belly,_loc3_.exp,_loc3_.elementStone,_loc3_.energyStone,_loc3_.demonKernel),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      protected function handleAddTowerFightTimeResult(param1:SocketDataEvent) : void
      {
         var _loc2_:RequestAddTowerFightTime = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            if(_loc2_.goldCost > 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.goldCost;
            }
            if(_loc2_.bellyCost > 0)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc2_.bellyCost;
            }
            ++this.towerData.challenge_left_num;
            ++this.towerData.buy_challenge_times;
            this.sendNotification(TowerFightNotifications.REFRESH_TOWER_FIGHT_NUM,this.towerData.challenge_left_num);
         }
      }
      
      private function handleGetReplayHandler(param1:SocketDataEvent) : void
      {
         MainData.getInstance().towerFight.addHistory(param1.callbackParames[0],[param1.data.replayList,param1.data.rankList]);
         if(param1.data.replayList)
         {
            sendNotification(TowerFightNotifications.TOWER_FIGHT_BATTLE_REPLAY_LIST_RETURN,[param1.data.replayList,param1.data.rankList]);
         }
      }
      
      protected function handleGetNPCListResult(param1:SocketDataEvent) : void
      {
         var _loc2_:RequestGetNPCList = null;
         var _loc3_:BigLevelData = null;
         var _loc4_:SmallLevelData = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0] as RequestGetNPCList;
            _loc3_ = this.towerData.indexBigLevelData(_loc2_.bigid);
            _loc4_ = _loc3_.indexSmallLevelData(_loc2_.smallid);
            _loc4_.removeAllNPCInFormation();
            this.setNPCData(param1.data,_loc2_.smallid);
            if(_loc2_.goldCost > 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.goldCost;
               if(MainData.getInstance().userData.gold_num < 0)
               {
                  MainData.getInstance().userData.gold_num = 0;
               }
               this.sendNotification(TowerFightNotifications.SMALL_LEVEL_NPC_LIST_GOLD_REFRESHED);
            }
            else
            {
               this.sendNotification(TowerFightNotifications.SMALL_LEVEL_NPC_LIST_REFRESHED,_loc4_);
            }
            return;
         }
         throw new Error("handleGetNPCListResult error");
      }
      
      private function setNPCData(param1:Object, param2:uint) : void
      {
         var _loc3_:Object = new Object();
         var _loc4_:Date = new Date();
         _loc4_.setTime(TimeManager.getInstance().getTime());
         _loc4_.setHours(4,0,0,0);
         _loc3_.npc_time = _loc4_.getTime();
         _loc3_.npc_list = param1;
         var _loc5_:Object = new Object();
         _loc5_[String(param2)] = _loc3_;
         this.towerData.iniNPC(_loc5_);
      }
   }
}

namespace namespace1 = "game.items.framework.interfaces:IBasicInterface";

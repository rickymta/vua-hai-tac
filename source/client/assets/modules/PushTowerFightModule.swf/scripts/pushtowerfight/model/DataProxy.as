package pushtowerfight.model
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import pushtowerfight.model.vo.DataVO;
   import pushtowerfight.model.vo.InfoVO;
   import pushtowerfight.model.vo.LevelVO;
   import pushtowerfight.model.vo.RewardVO;
   import pushtowerfight.utils.GL;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "pushtowerfight.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataVO = new DataVO();
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var _loc2_:XML = null;
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc12_:LevelVO = null;
         HeroDataUtil.initPushHeroDictionaryData(XmlManager.tuitu_hero.copy());
         var _loc1_:XMLList = XmlManager.tuitu.children();
         var _loc7_:Number = Number(TimeManager.getInstance().getTime());
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            _loc3_ = String(_loc2_.@time).split(",");
            _loc4_ = Number(ModelUtilities.timeStringToNumber(_loc3_[0]));
            _loc5_ = Number(ModelUtilities.timeStringToNumber(_loc3_[2]));
            _loc6_ = Number(ModelUtilities.timeStringToNumber(_loc3_[1]));
            if(_loc7_ > _loc4_ && _loc7_ < _loc5_)
            {
               break;
            }
            _loc8_--;
         }
         this._dataVO.eventID = int(_loc2_.@id);
         this._reward();
         this._dataVO.startTimeEvent = _loc4_;
         this._dataVO.endTimeEvent = _loc5_;
         this._dataVO.endTimeFight = _loc6_;
         this._dataVO.fightPassIDMin = int(_loc2_.@fastId);
         this._dataVO.refreshTimesNeedGold = Vector.<int>(String(_loc2_.@renovate_god).split(","));
         this._dataVO.buyFailNeedGold = Vector.<int>(String(_loc2_.@lost_gold).split(","));
         this._dataVO.failTimes = String(String(_loc2_.@lost).split(",")[1]).split("|");
         var _loc9_:Date = new Date();
         _loc9_.setTime(this._dataVO.startTimeEvent);
         _loc9_.setHours(4,0,0,0);
         this._dataVO.actualStartTime = _loc9_.getTime();
         if(this._dataVO.actualStartTime > this._dataVO.startTimeEvent)
         {
            this._dataVO.actualStartTime -= 86400000;
         }
         this._dataVO.day = int((_loc7_ - this._dataVO.actualStartTime) / 86400000);
         this.dataRefreshTime();
         var _loc10_:String = String(_loc2_.@add);
         if((Boolean(_loc10_)) && _loc10_ != "")
         {
            this._dataVO.addTimesTime = ModelUtilities.timeStringToNumber(_loc10_.split("|")[0]);
            if(_loc7_ <= this._dataVO.addTimesTime)
            {
               this._dataVO.addTimes = true;
            }
         }
         var _loc11_:String = String(_loc2_.@addBuy);
         if((Boolean(_loc11_)) && _loc11_ != "")
         {
            this._dataVO.addTimesTime2 = ModelUtilities.timeStringToNumber(_loc11_.split("|")[0]);
            if(_loc7_ <= this._dataVO.addTimesTime2)
            {
               this._dataVO.addTimes2 = true;
            }
         }
         this._dataVO.bigIDOder = Vector.<int>(String(_loc2_.@bigId).split(","));
         this._dataVO.levels = new Dictionary();
         _loc1_ = XmlManager.tuitu_big.children();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            _loc12_ = new LevelVO();
            _loc12_.id = int(_loc2_.@index);
            _loc12_.name = String(_loc2_.@name);
            _loc12_.des = String(_loc2_.@des);
            _loc12_.armiesID = Vector.<int>(String(_loc2_.@armyId).split("|"));
            this._dataVO.levels[String(_loc12_.id)] = _loc12_;
            _loc8_--;
         }
         this._dataVO.armiesConfig = new Dictionary();
         _loc1_ = XmlManager.tuitu_army.children();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            this._dataVO.armiesConfig[String(_loc2_.@armyId)] = _loc2_;
            _loc8_--;
         }
         this._dataVO.fightLevelConfig = new Dictionary();
         _loc1_ = XmlManager.tuitu_fightLevel.children();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            this._dataVO.fightLevelConfig[String(_loc2_.@level)] = _loc2_;
            _loc8_--;
         }
         this._dataVO.heroesConfig = new Dictionary();
         _loc1_ = XmlManager.tuitu_hero.children();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            this._dataVO.heroesConfig[String(_loc2_.@htid)] = _loc2_;
            _loc8_--;
         }
         this._dataVO.topMaxSinglePage = 10;
         this._dataVO.topCurrentPage = Vector.<int>([1,1]);
         this._dataVO.topTotalPages = Vector.<int>([1,1]);
         this._dataVO.top = new Vector.<Vector.<InfoVO>>();
         this._dataVO.myTop = new Vector.<int>();
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).initData();
      }
      
      public function dataRefreshTime() : void
      {
         this._dataVO.dataRefreshTime = this._dataVO.actualStartTime + (this._dataVO.day + 1) * 86400000;
         this._dataVO.buyFailTimesMax = int(this._dataVO.failTimes[0]) + this._dataVO.failTimes[1] * this._dataVO.day;
      }
      
      private function _reward() : void
      {
         var _loc4_:RewardVO = null;
         var _loc5_:String = null;
         var _loc1_:XML = XmlManager.tuitu_reward.children()[0];
         var _loc2_:uint = uint(_loc1_.@prize_section);
         this._dataVO.rewards = [];
         var _loc3_:int = 1;
         while(_loc3_ <= _loc2_)
         {
            _loc4_ = new RewardVO();
            _loc5_ = this._transferNum(_loc3_);
            _loc4_.rankTop = uint(_loc1_.attribute("prize_top_" + _loc5_));
            if(_loc4_.rankTop != 0)
            {
               _loc4_.index = _loc3_;
               _loc4_.rankBottom = uint(_loc1_.attribute("prize_bottom_" + _loc5_));
               _loc4_.prizeBelly = uint(_loc1_.attribute("prize_belly_" + _loc5_));
               _loc4_.prizeExperience = uint(_loc1_.attribute("prize_experience_" + _loc5_));
               _loc4_.prizePrestige = uint(_loc1_.attribute("prize_prestige_" + _loc5_));
               _loc4_.prizeElement = uint(_loc1_.attribute("prize_element_" + _loc5_));
               _loc4_.prizeEnergy = uint(_loc1_.attribute("prize_enemy_" + _loc5_));
               if(_loc1_.attribute("prize_item_" + _loc5_) != "")
               {
                  _loc4_.prizeItem = String(_loc1_.attribute("prize_item_" + _loc5_)).split(",");
               }
               this._dataVO.rewards.push(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function myRewardIndex() : int
      {
         var _loc1_:RewardVO = null;
         for each(_loc1_ in this._dataVO.rewards)
         {
            if(this._dataVO.myTop[0] >= _loc1_.rankTop && this._dataVO.myTop[0] <= _loc1_.rankBottom)
            {
               return _loc1_.index;
            }
         }
         return -1;
      }
      
      private function _transferNum(param1:int) : String
      {
         if(param1 < 10)
         {
            return "00" + param1;
         }
         if(param1 < 100)
         {
            return "0" + param1;
         }
         return String(param1);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc6_:Dictionary = null;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         this._dataVO.saveFormation = param1.formation;
         this._dataVO.firstIn = param1.is_first_in;
         var _loc2_:int = int(param1.pass_big_id);
         var _loc3_:int = int(param1.pass_little_id);
         var _loc4_:Array = this._nowIndex(_loc2_,_loc3_);
         this._dataVO.bigIDPlaying = 0;
         this._dataVO.bigIndexPlaying = -1;
         this._dataVO.levelVOPlaying = null;
         this._dataVO.armyIDPlaying = 0;
         this._dataVO.armyIndexPlaying = -1;
         if(_loc4_[0] != -1)
         {
            this._dataVO.bigIndexPlaying = _loc4_[0];
            this._dataVO.bigIDPlaying = this._dataVO.bigIDOder[this._dataVO.bigIndexPlaying];
            this._dataVO.levelVOPlaying = this._dataVO.levels[String(this._dataVO.bigIDPlaying)] as LevelVO;
            this._dataVO.armyIndexPlaying = _loc4_[1];
            this._dataVO.armyIDPlaying = this._dataVO.levelVOPlaying.armiesID[this._dataVO.armyIndexPlaying];
         }
         this._dataVO.myClearances = this._clearances(this._dataVO.bigIndexPlaying,this._dataVO.armyIndexPlaying);
         this._dataVO.fightExp = param1.fight_exp;
         this._fightLevelExp();
         this._dataVO.remainingFail = param1.remain_fail_count;
         this._dataVO.buyFailTimesCan = param1.gold_buyfail_count;
         this._dataVO.buyFailTimesAlready = param1.buyFailTimesAlready;
         this._dataVO.freeRefreshTimes = param1.free_fresh_count;
         this._dataVO.goldRefreshTimes = param1.gold_fresh_count;
         this._dataVO.goldRefreshTimesAlready = param1.use_gold_fresh_count;
         this._dataVO.heros = param1.heros;
         this._dataVO.report = new Dictionary();
         for(_loc8_ in param1.brid)
         {
            _loc6_ = new Dictionary();
            _loc5_ = param1.brid[_loc8_];
            for(_loc9_ in _loc5_)
            {
               _loc7_ = _loc5_[_loc9_];
               _loc6_[_loc9_] = _loc7_;
            }
            this._dataVO.report[_loc8_] = _loc6_;
         }
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY);
      }
      
      public function alreadyPass(param1:int, param2:int = 0) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:Vector.<int> = null;
         if(this._dataVO.bigIDPlaying == 0)
         {
            return true;
         }
         if(param1 != this._dataVO.bigIDPlaying)
         {
            _loc3_ = this._dataVO.bigIDOder.indexOf(param1);
            if(_loc3_ < this._dataVO.bigIndexPlaying)
            {
               return true;
            }
         }
         else if(Boolean(param2) && param2 != this._dataVO.armyIDPlaying)
         {
            _loc4_ = this._dataVO.levelVOPlaying.armiesID;
            _loc3_ = _loc4_.indexOf(param2);
            if(_loc3_ < this._dataVO.armyIndexPlaying)
            {
               return true;
            }
         }
         return false;
      }
      
      private function _updateLevel() : void
      {
         if(this._dataVO.armyIDPlaying)
         {
            if(this._dataVO.armyIndexPlaying == this._dataVO.levelVOPlaying.armiesID.length - 1)
            {
               if(this._dataVO.bigIndexPlaying == this._dataVO.bigIDOder.length - 1)
               {
                  this._dataVO.armyIndexPlaying = -1;
                  this._dataVO.armyIDPlaying = 0;
                  this._dataVO.bigIndexPlaying = -1;
                  this._dataVO.bigIDPlaying = 0;
                  this._dataVO.levelVOPlaying = null;
               }
               else
               {
                  this._dataVO.bigIDPlaying = this._dataVO.bigIDOder[++this._dataVO.bigIndexPlaying];
                  this._dataVO.levelVOPlaying = this._dataVO.levels[String(this._dataVO.bigIDPlaying)] as LevelVO;
                  this._dataVO.armyIndexPlaying = 0;
                  this._dataVO.armyIDPlaying = this._dataVO.levelVOPlaying.armiesID[this._dataVO.armyIndexPlaying];
               }
            }
            else
            {
               this._dataVO.armyIDPlaying = this._dataVO.levelVOPlaying.armiesID[++this._dataVO.armyIndexPlaying];
            }
         }
      }
      
      public function top(param1:int, param2:int, param3:Object, param4:Boolean = false) : void
      {
         var _loc5_:int = 1;
         if(param1 == 2)
         {
            _loc5_ = 0;
         }
         this._dataVO.myTop[_loc5_] = param3.selfrank;
         if(param3.allpagecount)
         {
            this._dataVO.topTotalPages[_loc5_] = param3.allpagecount;
         }
         this._dataVO.top[_loc5_] = new Vector.<InfoVO>();
         var _loc6_:Array = param3.info;
         if((Boolean(_loc6_)) && Boolean(_loc6_.length))
         {
            this._dataVO.top[_loc5_] = this._infos(_loc6_,param2);
         }
         if(!param4)
         {
            sendNotification(NoticeConst.PUSH_TOWER_TOP);
         }
      }
      
      private function _nowIndex(param1:int, param2:int) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:LevelVO = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1)
         {
            _loc5_ = this._dataVO.bigIDOder.indexOf(param1);
            _loc8_ = this._dataVO.levels[String(param1)] as LevelVO;
            _loc6_ = _loc8_.armiesID.indexOf(param2);
            _loc7_ = _loc8_.armiesID.length - 1;
            if(_loc5_ == this._dataVO.bigIDOder.length - 1 && _loc6_ == _loc7_)
            {
               _loc3_ = -1;
               _loc4_ = -1;
            }
            else if(_loc6_ == _loc7_)
            {
               _loc3_ = _loc5_ + 1;
               _loc4_ = 0;
            }
            else
            {
               _loc3_ = _loc5_;
               _loc4_ = _loc6_ + 1;
            }
         }
         return [_loc3_,_loc4_];
      }
      
      private function _clearances(param1:int, param2:int) : int
      {
         var _loc5_:Vector.<int> = null;
         var _loc3_:int = 0;
         var _loc4_:int = this._dataVO.bigIDOder.length - 1;
         if(param1 != -1)
         {
            _loc4_ = param1;
         }
         var _loc6_:* = _loc4_;
         while(_loc6_ > -1)
         {
            _loc5_ = (this._dataVO.levels[String(this._dataVO.bigIDOder[_loc6_])] as LevelVO).armiesID;
            if(_loc6_ == _loc4_ && param2 != -1)
            {
               _loc3_ += param2;
            }
            else
            {
               _loc3_ += _loc5_.length;
            }
            _loc6_--;
         }
         return _loc3_;
      }
      
      public function refreshHeros(param1:Array) : void
      {
         this._dataVO.heros = param1;
         this._dataVO.saveFormation = [0,0,0,0,0,0,0,0,0];
         sendNotification(NoticeConst.PUSH_TOWER_REFRESH_HEROS);
      }
      
      public function refreshTimes(param1:int, param2:int) : void
      {
         if(param1)
         {
            if(this._dataVO.goldRefreshTimes > 0)
            {
               --this._dataVO.goldRefreshTimes;
            }
            ++this._dataVO.goldRefreshTimesAlready;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param2;
         }
         else if(this._dataVO.freeRefreshTimes > 0)
         {
            --this._dataVO.freeRefreshTimes;
         }
      }
      
      public function refreshTimesNeedGold() : int
      {
         var _loc1_:int = this._dataVO.refreshTimesNeedGold.length - 1;
         var _loc2_:int = this._dataVO.refreshTimesNeedGold[_loc1_];
         if(this._dataVO.goldRefreshTimesAlready < _loc1_)
         {
            _loc2_ = this._dataVO.refreshTimesNeedGold[this._dataVO.goldRefreshTimesAlready];
         }
         return _loc2_;
      }
      
      public function guide(param1:Object, param2:Array) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         this._dataVO.campFiveUser = new Dictionary();
         for(_loc3_ in param1)
         {
            _loc4_ = param1[_loc3_];
            if((Boolean(_loc4_)) && Boolean(_loc4_.length))
            {
               this._dataVO.campFiveUser[_loc3_] = this._infos(_loc4_);
            }
         }
         this._dataVO.allSeverThreeUser = null;
         if(Boolean(param2) && Boolean(param2.length))
         {
            this._dataVO.allSeverThreeUser = this._infos(param2);
         }
         sendNotification(NoticeConst.PUSH_TOWER_GUIDE);
      }
      
      private function _infos(param1:Array, param2:int = 0) : Vector.<InfoVO>
      {
         var info:InfoVO = null;
         var key:String = null;
         var index:Array = null;
         var array:Array = param1;
         var page:int = param2;
         var infos:Vector.<InfoVO> = new Vector.<InfoVO>();
         var i:int = array.length - 1;
         while(i > -1)
         {
            info = new InfoVO();
            for(key in array[i])
            {
               try
               {
                  info[key] = array[i][key];
               }
               catch(e:Error)
               {
               }
            }
            if(page)
            {
               index = this._nowIndex(info.biglevel,info.smalllevel);
               info.clearances = this._clearances(index[0],index[1]);
               info.top = i + 1 + this._dataVO.topMaxSinglePage * (page - 1);
            }
            infos.unshift(info);
            i--;
         }
         return infos;
      }
      
      public function challenge(param1:Boolean, param2:Array, param3:Object, param4:int, param5:String) : void
      {
         var _loc8_:ModuleParams = null;
         var _loc9_:* = undefined;
         var _loc10_:Item = null;
         var _loc6_:BattleModuleParams = new BattleModuleParams();
         _loc6_.isChallenged = true;
         _loc6_.battleString = param5;
         this._dataVO.isSucces = param1;
         if(this._dataVO.isSkipBattle)
         {
            _loc8_ = new ModuleParams(ModuleName.module_battle_result,ModuleParams.act_Open,_loc6_);
            _loc8_.isCenter = true;
            _loc8_.isModel = false;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc8_);
            sendNotification(NoticeConst.BATTLE_PLAY_END);
         }
         else
         {
            sendNotification(NoticeConst.ENTER_BATTLE,_loc6_);
         }
         var _loc7_:XML = this._dataVO.armiesConfig[this._dataVO.armyIDPlaying];
         this._dataVO.fightExp += int(_loc7_.@exp);
         this._fightLevelExp();
         this._addReport(param4);
         if(param1)
         {
            ++this._dataVO.myClearances;
            this._dataVO.saveFormation = [0,0,0,0,0,0,0,0,0];
            this._dataVO.heros = param2;
            this._dataVO.remainingFail += int(_loc7_.@lostGifts);
            this._dataVO.freeRefreshTimes += int(_loc7_.@renovateGifts);
            if(param3)
            {
               for(_loc9_ in param3)
               {
                  _loc10_ = ItemFactory.creatItem(param3[_loc9_]);
                  MainData.getInstance().bagData.setGridItem(_loc9_,_loc10_);
               }
            }
            this._updateLevel();
         }
         else if(this._dataVO.remainingFail > 0)
         {
            --this._dataVO.remainingFail;
         }
         sendNotification(NoticeConst.PUSH_TOWER_CHALLENGE);
      }
      
      private function _addReport(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Dictionary = this._dataVO.report[String(this._dataVO.bigIDPlaying)];
         if(_loc2_ == null)
         {
            _loc2_ = new Dictionary();
            _loc2_[String(this._dataVO.armyIDPlaying)] = [param1];
         }
         else
         {
            _loc3_ = _loc2_[String(this._dataVO.armyIDPlaying)];
            if(_loc3_ == null)
            {
               _loc3_ = [param1];
            }
            else if(_loc3_.push(param1) > 2)
            {
               _loc3_.shift();
            }
            _loc2_[String(this._dataVO.armyIDPlaying)] = _loc3_;
         }
         this._dataVO.report[String(this._dataVO.bigIDPlaying)] = _loc2_;
      }
      
      private function _fightLevelExp() : void
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc1_:XMLList = XmlManager.tuitu_fightLevel.children();
         var _loc2_:int = _loc1_.length() - 1;
         var _loc5_:* = _loc2_;
         while(_loc5_ > -1)
         {
            _loc3_ = _loc1_[_loc5_];
            _loc4_ = int(_loc3_.@exp);
            if(this._dataVO.fightExp >= _loc4_)
            {
               this._dataVO.fightLevel = int(_loc3_.@level);
               if(_loc5_ == _loc2_)
               {
                  this._dataVO.currentFightLevelExp = _loc4_;
                  this._dataVO.nextFightLevelExp = _loc4_;
               }
               else
               {
                  this._dataVO.currentFightLevelExp = this._dataVO.fightExp - _loc4_;
                  this._dataVO.nextFightLevelExp = int(_loc1_[_loc5_ + 1].@exp) - _loc4_;
               }
               break;
            }
            _loc5_--;
         }
      }
      
      public function buyFailCount(param1:int) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1;
         this._dataVO.buyFailTimesAlready += this._dataVO.actualBuyFailTimes;
         this._dataVO.buyFailTimesCan -= this._dataVO.actualBuyFailTimes;
         this._dataVO.remainingFail += this._dataVO.actualBuyFailTimes;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(GL.TIP_BUY_OK,this._dataVO.actualBuyFailTimes),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
         sendNotification(NoticeConst.PUSH_TOWER_FAIL_TIMES);
      }
      
      public function actualBuyFailTimes(param1:int) : int
      {
         var _loc2_:int = this._dataVO.buyFailTimesCan;
         if(_loc2_ > 0 && param1 < 1)
         {
            param1 = 1;
         }
         else if(param1 > _loc2_)
         {
            param1 = _loc2_;
         }
         this._dataVO.actualBuyFailTimes = param1;
         return param1;
      }
      
      public function buyFailTimesNeedGold(param1:int) : int
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = this._dataVO.buyFailNeedGold.length - 1;
         var _loc3_:int = this._dataVO.buyFailNeedGold[_loc2_];
         var _loc4_:int = 0;
         if(this._dataVO.buyFailTimesAlready < _loc2_)
         {
            _loc5_ = 0;
            while(_loc5_ < param1)
            {
               _loc6_ = this._dataVO.buyFailTimesAlready + _loc5_;
               if(_loc6_ < _loc2_)
               {
                  _loc4_ += this._dataVO.buyFailNeedGold[_loc6_];
               }
               else
               {
                  _loc4_ += _loc3_;
               }
               _loc5_++;
            }
         }
         else
         {
            _loc4_ += _loc3_ * param1;
         }
         this._dataVO.buyFailTimesNeedGold = _loc4_;
         return _loc4_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}


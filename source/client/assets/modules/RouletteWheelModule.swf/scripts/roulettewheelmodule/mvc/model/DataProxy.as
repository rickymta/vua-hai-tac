package roulettewheelmodule.mvc.model
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import roulettewheelmodule.mvc.model.vo.DataVO;
   import roulettewheelmodule.mvc.model.vo.RewardVO;
   import roulettewheelmodule.mvc.view.utils.GL;
   import util.ModelUtilities;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.model.DataProxy";
      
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
         var _loc1_:XML = XmlManager.LuckyPointer.children()[0];
         this._dataVO.eventTime = "<font color=\'#FFED89\'>" + GL.EVENT_TIME + "</font> " + this._getTimeString(ModelUtilities.timeStringToArray(String(_loc1_.@starttime))) + "--" + this._getTimeString(ModelUtilities.timeStringToArray(String(_loc1_.@endtime)));
         this._dataVO.info = String(_loc1_.@description).replace(/\\n/g,"\n");
         this._dataVO.batchMax = int(_loc1_.@maxluckytime);
         this._dataVO.exchangeGood = Vector.<String>(String(_loc1_.@itemExchange).split("|"));
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(this._dataVO.exchangeGood[0]);
         this._dataVO.exchangeGood.push("<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality)) + "\'>" + _loc2_.name + "</font>");
         this._dataVO.gold = int(_loc1_.@gold);
         this._dataVO.levels = Vector.<int>(String(_loc1_.@level).split("|"));
         this._dataVO.levelsRewards = new Vector.<Vector.<int>>();
         var _loc3_:Array = String(_loc1_.@levelgoods).split(",");
         this._dataVO.levelsRewardsPreview = new Vector.<Vector.<int>>();
         var _loc4_:Array = String(_loc1_.@rewardPreview).split(",");
         var _loc5_:* = int(_loc3_.length - 1);
         while(_loc5_ > -1)
         {
            this._dataVO.levelsRewards.unshift(Vector.<int>(String(_loc3_[_loc5_]).split("|")));
            this._dataVO.levelsRewardsPreview.unshift(Vector.<int>(String(_loc4_[_loc5_]).split("|")));
            _loc5_--;
         }
         this._initRewradConfig();
         this._initMyLevelRewards();
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).initData();
      }
      
      private function _initMyLevelRewards() : void
      {
         var _loc8_:int = 0;
         var _loc1_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc2_:int = int(this._dataVO.levels.length);
         var _loc3_:int = this._dataVO.levelsRewards.length - 1;
         var _loc4_:int = _loc3_;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            if(_loc1_ < this._dataVO.levels[_loc5_])
            {
               _loc4_ = _loc5_ - 1;
               if(_loc4_ > _loc3_)
               {
                  _loc4_ = _loc3_;
               }
               else if(_loc4_ < 0)
               {
                  _loc4_ = 0;
               }
               break;
            }
            _loc5_++;
         }
         this._dataVO.myLevelsIndex = _loc4_;
         this._dataVO.myLevelRewards = new Vector.<RewardVO>();
         var _loc6_:Vector.<int> = this._dataVO.levelsRewards[_loc4_];
         var _loc7_:int = int(_loc6_.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_)
         {
            _loc8_ = _loc6_[_loc9_];
            this._dataVO.myLevelRewards[_loc9_] = this._dataVO.rewards[_loc8_];
            _loc9_++;
         }
      }
      
      private function _initRewradConfig() : void
      {
         var _loc2_:RewardVO = null;
         var _loc4_:XML = null;
         var _loc5_:Array = null;
         var _loc6_:* = 0;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:IBasicInterface = null;
         var _loc1_:XMLList = XmlManager.LuckyPointer_reward.children();
         this._dataVO.rewards = new Dictionary();
         var _loc3_:* = int(_loc1_.length() - 1);
         while(_loc3_ > -1)
         {
            _loc4_ = _loc1_[_loc3_];
            _loc2_ = new RewardVO();
            _loc2_.id = int(_loc4_.@id);
            _loc2_.type = int(_loc4_.@type);
            _loc2_.tip = "";
            if(_loc2_.type == 1)
            {
               _loc2_.goods = new Vector.<Vector.<int>>();
               _loc5_ = String(_loc4_.@itemid).split(",");
               _loc6_ = int(_loc5_.length - 1);
               while(_loc6_ > -1)
               {
                  _loc8_ = String(_loc5_[_loc6_]).split("|");
                  _loc2_.goods.push(Vector.<int>(_loc8_));
                  _loc9_ = int(_loc8_[0]);
                  _loc10_ = int(_loc8_[1]);
                  _loc11_ = ItemManager.getInstance().getItemTemplate(String(_loc9_));
                  if(_loc2_.tip != "")
                  {
                     _loc2_.tip += "，";
                  }
                  _loc2_.tip += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc11_.quality)) + "\'>" + _loc11_.name + "</font>" + "*" + _loc10_;
                  _loc6_--;
               }
               _loc7_ = String(_loc4_.@prizeshowtext).split("|");
               _loc2_.level = _loc7_[0];
               _loc2_.levelName = _loc7_[1];
               _loc2_.skinName = "RouletteWheelModuleReward" + _loc2_.level;
            }
            else
            {
               _loc2_.multi = int(_loc4_.@multinum);
               _loc2_.skinName = "RouletteWheelModuleReward0";
               _loc2_.levelName = GL.ROULETTEWHEEL_7;
               _loc2_.tip = StringUtil.substitute(GL.ROULETTEWHEEL_11,"*" + _loc2_.multi);
            }
            this._dataVO.rewards[_loc2_.id] = _loc2_;
            _loc3_--;
         }
      }
      
      private function _getTimeString(param1:Array) : String
      {
         return StringUtil.substitute(GL.TIME_FORMAT,param1[0],param1[1],param1[2],param1[3],param1[4]);
      }
      
      public function initData(param1:Object) : void
      {
         this._dataVO.lastFreeTimes = param1.freetimes;
         this._dataVO.lastGoldTimes = param1.goldtimes;
         this._dataVO.lastMultiple = param1.multiple;
         this._dataVO.lastRewardID = param1.rewardid;
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
      }
      
      public function lucky(param1:int, param2:int, param3:int, param4:Object) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:Object = null;
         var _loc7_:Item = null;
         var _loc8_:Object = null;
         var _loc9_:RewardVO = null;
         var _loc10_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Vector.<int> = null;
         var _loc17_:Array = null;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:Array = null;
         var _loc22_:String = null;
         var _loc23_:int = 0;
         var _loc24_:int = 0;
         var _loc25_:* = 0;
         this._dataVO.lastMultiple = 0;
         this._dataVO.lastFreeTimes = param2;
         this._dataVO.lastGoldTimes = param3;
         if(param4.baginfo)
         {
            _loc6_ = param4.baginfo;
            for(_loc5_ in _loc6_)
            {
               _loc7_ = ItemFactory.creatItem(_loc6_[_loc5_]);
               MainData.getInstance().bagData.setGridItem(_loc5_,_loc7_);
            }
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param4.needGold;
         var _loc11_:Dictionary = new Dictionary();
         var _loc12_:Dictionary = new Dictionary();
         if(param4.reward)
         {
            _loc17_ = param4.reward;
            _loc18_ = int(_loc17_.length);
            _loc19_ = _loc18_ - 1;
            _loc20_ = 0;
            while(_loc20_ < _loc18_)
            {
               _loc8_ = _loc17_[_loc20_];
               _loc9_ = this._dataVO.rewards[_loc8_.id];
               if(_loc9_.type == 1)
               {
                  _loc13_ = int(_loc8_.multiple);
                  if(_loc11_[_loc9_.level] == null)
                  {
                     _loc11_[_loc9_.level] = [1,_loc9_.levelName];
                  }
                  else
                  {
                     ++_loc11_[_loc9_.level][0];
                  }
                  _loc25_ = int(_loc9_.goods.length - 1);
                  while(_loc25_ > -1)
                  {
                     _loc16_ = _loc9_.goods[_loc25_];
                     _loc14_ = _loc16_[0];
                     _loc15_ = _loc16_[1] * _loc13_;
                     if(_loc12_[_loc14_] == null)
                     {
                        _loc12_[_loc14_] = _loc15_;
                     }
                     else
                     {
                        _loc12_[_loc14_] += _loc15_;
                     }
                     _loc25_--;
                  }
               }
               else
               {
                  _loc10_++;
                  if(_loc20_ == _loc19_)
                  {
                     this._dataVO.lastMultiple = _loc9_.multi;
                  }
               }
               _loc20_++;
            }
            _loc21_ = [];
            for(_loc5_ in _loc11_)
            {
               if(int(_loc5_) > 0)
               {
                  if(param1 == 1 && _loc13_ > 1)
                  {
                     _loc21_[int(_loc5_) - 1] = _loc11_[_loc5_][1] + "*" + _loc11_[_loc5_][0] * _loc13_;
                  }
                  else
                  {
                     _loc21_[int(_loc5_) - 1] = _loc11_[_loc5_][1] + "*" + _loc11_[_loc5_][0];
                  }
               }
            }
            _loc22_ = "";
            _loc23_ = int(_loc21_.length);
            _loc24_ = 0;
            while(_loc24_ < _loc23_)
            {
               if(_loc21_[_loc24_] != null)
               {
                  if(_loc22_ != "")
                  {
                     _loc22_ += ",";
                  }
                  _loc22_ += _loc21_[_loc24_];
               }
               _loc24_++;
            }
            if(_loc10_)
            {
               if(_loc22_ == "")
               {
                  _loc22_ = StringUtil.substitute(GL.ROULETTEWHEEL_11,"*" + _loc9_.multi);
               }
               else
               {
                  _loc22_ += "," + GL.ROULETTEWHEEL_7 + "*" + _loc10_;
               }
            }
         }
         this._dataVO.rewardType = param1;
         this._dataVO.rewardTXT = GL.ROULETTEWHEEL_26 + _loc22_;
         this._dataVO.rewardGoods = _loc12_;
         this._dataVO.rewardOne = _loc9_;
         sendNotification(NoticeConst.ROULETTE_WHEEL_REWARD);
      }
      
      public function luckyLog(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:String = "";
         if(Boolean(param1) && Boolean(param1.length))
         {
            _loc3_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = param1[_loc4_].uname;
               _loc6_ = param1[_loc4_].reward;
               _loc7_ = int(_loc6_.length);
               _loc8_ = 0;
               while(_loc8_ < _loc7_)
               {
                  _loc2_ += StringUtil.substitute(GL.ROULETTEWHEEL_24,"<font color=\'#FF0000\'>" + _loc5_ + "</font>",(this._dataVO.rewards[_loc6_[_loc8_].id] as RewardVO).levelName);
                  if(_loc6_[_loc8_].multiple > 1)
                  {
                     _loc2_ += "," + StringUtil.substitute(GL.ROULETTEWHEEL_25,_loc6_[_loc8_].multiple);
                  }
                  _loc2_ += "\n";
                  _loc8_++;
               }
               _loc4_++;
            }
         }
         sendNotification(NoticeConst.ROULETTE_WHEEL_LOG,_loc2_);
      }
      
      public function initAnimation(param1:int) : void
      {
         this._dataVO.equalAngles = new Vector.<Number>(param1,true);
         var _loc2_:Number = 360 / param1;
         var _loc3_:int = 0;
         while(_loc3_ < param1)
         {
            this._dataVO.equalAngles[_loc3_] = -(_loc2_ * _loc3_);
            _loc3_++;
         }
         this._dataVO.rounds = 3;
      }
      
      public function stopIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:* = int(this._dataVO.myLevelRewards.length - 1);
         while(_loc3_ > -1)
         {
            if(this._dataVO.myLevelRewards[_loc3_].id == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
            _loc3_--;
         }
         return _loc2_;
      }
      
      public function check(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = this._dataVO.lastFreeTimes;
         var _loc4_:int = this._dataVO.lastGoldTimes;
         var _loc5_:int = int(MainData.getInstance().bagData.getNumItemByItemTemplate(int(this._dataVO.exchangeGood[0])));
         var _loc6_:int = int(this._dataVO.exchangeGood[1]);
         var _loc7_:int = int(_loc5_ / _loc6_);
         var _loc8_:int = int(MainData.getInstance().userData.gold_num / this._dataVO.gold);
         var _loc10_:Array = [_loc3_,_loc7_,_loc4_];
         if(param1 > this._dataVO.batchMax)
         {
            param1 = this._dataVO.batchMax;
         }
         else if(param1 < 1)
         {
            param1 = 1;
         }
         if(MainData.getInstance().bagData.temBag.getLastGridsNum() + MainData.getInstance().bagData.userBag.getLastGridsNum() < param1)
         {
            _loc2_ = GL.BAG_81;
         }
         else
         {
            _loc12_ = 0;
            while(_loc12_ < 3)
            {
               _loc9_ = _loc12_;
               if(_loc12_ == 2 && param1 > _loc8_)
               {
                  _loc2_ = GL.GOLD_NO;
                  param1 = _loc8_;
               }
               if(_loc10_[_loc12_] >= param1)
               {
                  _loc11_ += param1;
                  _loc10_[_loc12_] -= param1;
                  break;
               }
               if(_loc12_ == 2)
               {
                  if(_loc10_[_loc12_] == 0)
                  {
                     _loc2_ = StringUtil.substitute(GL.ROULETTEWHEEL_16,this._dataVO.exchangeGood[2]);
                  }
                  else
                  {
                     _loc2_ = GL.ROULETTEWHEEL_27;
                  }
               }
               _loc11_ += _loc10_[_loc12_];
               param1 -= _loc10_[_loc12_];
               _loc10_[_loc12_] = 0;
               _loc12_++;
            }
         }
         this._dataVO.singleType = _loc9_;
         this._dataVO.freeTimes = this._dataVO.lastFreeTimes - _loc10_[0];
         this._dataVO.goodsTimes = _loc7_ - _loc10_[1];
         this._dataVO.goldTimes = this._dataVO.lastGoldTimes - _loc10_[2];
         this._dataVO.totalTimes = _loc11_;
         this._dataVO.needGoodsNum = this._dataVO.goodsTimes * _loc6_;
         this._dataVO.needGold = this._dataVO.goldTimes * this._dataVO.gold;
         return _loc2_;
      }
      
      public function exchangeGoodTimes() : int
      {
         var _loc1_:int = int(MainData.getInstance().bagData.getNumItemByItemTemplate(int(this._dataVO.exchangeGood[0])));
         var _loc2_:int = int(this._dataVO.exchangeGood[1]);
         return int(_loc1_ / _loc2_);
      }
      
      public function exchangeGoodTXT() : String
      {
         return StringUtil.substitute(GL.ROULETTEWHEEL_29,this._dataVO.exchangeGood[2],"<font color=\'#fb0b0b\'>" + MainData.getInstance().bagData.getNumItemByItemTemplate(int(this._dataVO.exchangeGood[0])) + "/" + this._dataVO.exchangeGood[1] + "</font>");
      }
      
      public function lastFreeTimesTXT() : String
      {
         return StringUtil.substitute(GL.ROULETTEWHEEL_9,"<font color=\'#21ff03\'>" + this._dataVO.lastFreeTimes + "</font>");
      }
      
      public function lastGoldTimesTXT() : String
      {
         return StringUtil.substitute(GL.ROULETTEWHEEL_10,"<font color=\'#21ff03\'>" + this._dataVO.lastGoldTimes + "</font>");
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}


package summerholidayonlinemodule.mvc.model
{
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import summerholidayonlinemodule.mvc.model.vo.DataVO;
   import summerholidayonlinemodule.mvc.model.vo.RewardVO;
   import summerholidayonlinemodule.mvc.view.utils.GL;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "summerholidayonlinemodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO = new DataVO();
      
      private var _timer:Timer;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         super.onRemove();
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var _loc2_:XML = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:* = 0;
         var _loc9_:XML = null;
         var _loc10_:RewardVO = null;
         var _loc12_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc1_:XMLList = XmlManager.summer_online_prize.children();
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         _loc6_ = int(_loc1_.length() - 1);
         while(_loc6_ > -1)
         {
            _loc2_ = _loc1_[_loc6_];
            _loc3_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@startTime)));
            _loc4_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@closeTime)));
            if(_loc5_ > _loc3_ && _loc5_ < _loc4_)
            {
               break;
            }
            _loc6_--;
         }
         var _loc7_:Array = ModelUtilities.timeStringToArray(String(_loc2_.@startTime));
         var _loc8_:Array = ModelUtilities.timeStringToArray(String(_loc2_.@closeTime));
         this._dataVO.eventTime = "<p align=\'center\'>" + String(_loc2_.@timeInfo) + "</p>";
         this._dataVO.rewards = new Vector.<RewardVO>();
         var _loc11_:Array = String(_loc2_.@prize).split(TextStyle.CHAR_COMMA);
         var _loc13_:int = int(_loc11_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc13_)
         {
            _loc10_ = new RewardVO();
            _loc12_ = String(_loc11_[_loc6_]).split(TextStyle.CHAR_VERTICAL_BARS);
            _loc10_.cumulative = _loc12_[0] * 1000;
            _loc10_.id = _loc12_[1];
            _loc9_ = XmlManager.giftPrize[_loc10_.id];
            _loc10_.num = int(_loc9_.attribute("max_prize"));
            _loc10_.info = "";
            _loc10_.value = new Dictionary();
            _loc14_ = 1;
            while(_loc14_ <= _loc10_.num)
            {
               _loc15_ = int(_loc9_.attribute("type_" + _loc14_));
               if(_loc15_ != 1 && _loc15_ != 2 && _loc15_ != 6 && _loc15_ != 7)
               {
                  _loc10_.info += String(_loc9_.attribute("prizeInfo_" + _loc14_)) + TextStyle.CHAR_BREAK;
               }
               _loc10_.value[String(_loc15_)] = String(_loc9_.attribute("value_" + _loc14_));
               _loc14_++;
            }
            _loc10_.info = _loc10_.info.substr(0,_loc10_.info.length - 1);
            _loc10_.index = _loc6_;
            this._dataVO.rewards[_loc6_] = _loc10_;
            _loc6_++;
         }
         this._dataVO.rewards.fixed = true;
         this._dataVO.rewardAll = Vector.<int>(String(_loc2_.@allGold).split(TextStyle.CHAR_VERTICAL_BARS));
         this._dataVO.rewardAll.fixed = true;
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).initData();
      }
      
      public function initDataReady(param1:Object) : void
      {
         this._dataVO.rewarded = Vector.<int>(param1.va_rewardInfo);
         var _loc2_:* = int(this._dataVO.rewarded.length - 1);
         while(_loc2_ > -1)
         {
            this._dataVO.rewards[this._dataVO.rewarded[_loc2_]].rewarded = true;
            _loc2_--;
         }
         this._dataVO.cumulative = TimeManager.getInstance().getTime() - TimeManager.setTimezoneOffset(param1.begin_time * 1000).time + param1.accumulate_time * 1000;
         this.updateGrade();
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._dataVO.nowGradeOnlineTime += 1000;
         if(this._dataVO.nextGradeTime > 0)
         {
            if(this._dataVO.nextGradeTime < this._dataVO.nowGradeOnlineTime)
            {
               this._dataVO.cumulative += this._dataVO.nowGradeOnlineTime;
               this.updateGrade();
               if(this._dataVO.show)
               {
                  sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD_ENABLED);
               }
               sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_EFFECT);
            }
            if(this._dataVO.show)
            {
               sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_CD);
            }
         }
         else
         {
            this._killTimer();
            if(this._dataVO.show)
            {
               sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_TITLE_STATE);
            }
            else
            {
               facade.removeProxy(DataProxy.NAME);
            }
         }
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
            sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_CD);
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      public function updateGrade() : void
      {
         this._findNowGrade();
         this._dataVO.nowGradeOnlineTime = 0;
         if(this._dataVO.rewarded.length == this._dataVO.rewards.length)
         {
            this._dataVO.nextGradeTime = -1;
         }
         else if(this._dataVO.nowGrade + 1 == this._dataVO.rewards.length)
         {
            this._dataVO.nextGradeTime = 0;
         }
         else
         {
            this._dataVO.nextGradeTime = this._dataVO.rewards[this._dataVO.nowGrade + 1].cumulative - this._dataVO.cumulative;
            this._setTimer();
         }
      }
      
      private function _findNowGrade() : void
      {
         var _loc1_:int = 0;
         this._dataVO.nowGrade = this._dataVO.rewards.length - 1;
         var _loc2_:int = int(this._dataVO.rewards.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(this._dataVO.cumulative < this._dataVO.rewards[_loc1_].cumulative)
            {
               this._dataVO.nowGrade = _loc1_ - 1;
               break;
            }
            this._dataVO.rewards[_loc1_].canReward = true;
            _loc1_++;
         }
      }
      
      public function updateReward(param1:Object, param2:int) : void
      {
         if(param1.grid)
         {
            this._updateBag(param1.grid);
         }
         var _loc3_:RewardVO = this._dataVO.rewards[param2];
         this._updateUserData(param2);
         _loc3_.rewarded = true;
         this._dataVO.rewarded.push(_loc3_.id);
         sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD,param2);
      }
      
      public function updateRewardAll(param1:Object, param2:Number) : void
      {
         var _loc4_:RewardVO = null;
         var _loc7_:Object = null;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param2;
         if(Boolean(param1) && param1 is Array)
         {
            for each(_loc7_ in param1)
            {
               this._updateBag(_loc7_.grid);
            }
         }
         var _loc3_:String = "";
         var _loc5_:int = int(this._dataVO.rewards.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = this._dataVO.rewards[_loc6_];
            if(!_loc4_.rewarded)
            {
               this._updateUserData(_loc6_);
               _loc3_ += _loc4_.info.replace(/\n/g,",") + TextStyle.CHAR_BREAK;
               _loc4_.rewarded = true;
               this._dataVO.rewarded.push(_loc4_.id);
            }
            _loc6_++;
         }
         this._dataVO.nextGradeTime = -1;
         sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD_ALL,_loc3_.substr(0,_loc3_.length - 1));
      }
      
      private function _updateUserData(param1:int) : void
      {
         var _loc2_:RewardVO = this._dataVO.rewards[param1];
         var _loc3_:Dictionary = _loc2_.value;
         var _loc4_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc5_:Number = 0;
         var _loc6_:int = 0;
         if(_loc3_[String(1)])
         {
            _loc5_ += Number(_loc3_[String(1)]);
         }
         if(_loc3_[String(2)])
         {
            _loc6_ += int(_loc3_[String(2)]);
         }
         if(_loc3_[String(3)])
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + Number(_loc3_[String(3)]);
         }
         if(_loc3_[String(4)])
         {
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(_loc3_[String(4)]);
         }
         if(_loc3_[String(6)])
         {
            _loc5_ += Number(_loc3_[String(6)]) * _loc4_;
         }
         if(_loc3_[String(7)])
         {
            _loc6_ += int(_loc3_[String(7)]) * _loc4_;
         }
         if(_loc3_[String(8)])
         {
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(_loc3_[String(8)]);
         }
         if(_loc6_)
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc6_;
            _loc2_.info = _loc6_ + GL.EXP + TextStyle.CHAR_BREAK + _loc2_.info;
         }
         if(_loc5_)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc5_;
            _loc2_.info = _loc5_ + GL.BELLY + TextStyle.CHAR_BREAK + _loc2_.info;
         }
      }
      
      private function _updateBag(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Item = null;
         for(_loc2_ in param1)
         {
            _loc3_ = ItemFactory.creatItem(param1[_loc2_]);
            MainData.getInstance().bagData.getBagByGridIndex(_loc2_).addGrid(_loc2_,_loc3_);
         }
      }
      
      public function sendCheck(param1:Number) : String
      {
         var _loc2_:String = null;
         if(param1 > MainData.getInstance().userData.gold_num)
         {
            _loc2_ = GL.GOLD_NOT_ENOUGH;
         }
         return _loc2_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}


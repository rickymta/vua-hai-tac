package game.modules.onhook.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.onhook.data.ArmyData;
   import game.modules.onhook.data.AttackData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CopyOnHookProxy extends Proxy
   {
      
      public static const NAME:String = "CopyOnHookProxy";
      
      public static const PER_GOLD_IMMEDIATELY:int = 5;
      
      public static const PER_TIME_DONE:int = 2;
      
      private var _selArmyId:int = 0;
      
      private var _curSurplusTimes:int = 0;
      
      private var _isAbleNumFull:Boolean;
      
      private var _isableNumPer:Boolean;
      
      private var _sumAttackTimes:int = 0;
      
      public var startTime:int = 0;
      
      private var _isOnHookAll:Boolean = false;
      
      private var _awardInfo:Object = {};
      
      private var _armysData:Array = [];
      
      private var _attackData:AttackData;
      
      public function CopyOnHookProxy(param1:Object = null)
      {
         super(NAME,param1);
         this._attackData = new AttackData();
      }
      
      private function updateStartAttackInfo() : void
      {
         this._awardInfo.belly = 0;
         this._awardInfo.experience = 0;
         this._awardInfo.exp = 0;
         this._awardInfo.items = [];
         this._awardInfo.once_times = 0;
      }
      
      private function attackOnceBack(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Date = null;
         var _loc5_:game.items.framework.items.Item = null;
         if(param1.hasOwnProperty("last_atk_time"))
         {
            _loc4_ = TimeManager.setTimezoneOffset(param1.last_atk_time * 1000);
            param1.last_atk_time = _loc4_.time / 1000;
         }
         this.updateAttackInfo(param1,1);
         var _loc2_:Object = param1.items.bag;
         for(_loc3_ in _loc2_)
         {
            _loc5_ = ItemFactory.creatItem(_loc2_[_loc3_]);
            MainData.getInstance().bagData.setGridItem(_loc3_,_loc5_);
         }
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.once_times * param1.experience);
         this.addExpToHero(param1.once_times * param1.add_exp);
         MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution - this.selArmyPerAction * param1.once_times;
      }
      
      public function getCanOnHookArmys(param1:int) : Array
      {
         var _loc4_:String = null;
         var _loc5_:XMLList = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:XML = null;
         var _loc9_:Dictionary = null;
         var _loc10_:int = 0;
         var _loc12_:ArmyData = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         this._armysData.length = 0;
         var _loc2_:Array = [];
         var _loc3_:Object = data.copyInfo.va_copy_info.defeat_id_times;
         for(_loc4_ in _loc3_)
         {
            _loc2_.push(_loc4_);
         }
         _loc5_ = XmlManager.copyHookOnConf.auto_atk;
         _loc6_ = [];
         _loc7_ = [];
         for each(_loc8_ in _loc5_)
         {
            if(int(_loc8_.@copyId) == param1)
            {
               _loc6_.push(_loc8_);
               if(_loc2_.indexOf(String(_loc8_.@armyId)) != -1)
               {
                  _loc7_.push(int(_loc8_.@armyId));
               }
            }
         }
         _loc9_ = this.getDefeatPlanDic();
         _loc7_.sort(Array.NUMERIC);
         _loc10_ = _loc7_.length < _loc6_.length ? int(_loc7_.length + 1) : int(_loc6_.length);
         this._isOnHookAll = _loc7_.length < _loc6_.length ? false : true;
         var _loc11_:int = 0;
         while(_loc11_ < _loc10_)
         {
            _loc12_ = new ArmyData();
            _loc12_.copyId = param1;
            _loc12_.armyId = _loc6_[_loc11_].@armyId;
            _loc12_.armyIcon = UrlManager.getHeroUrl(_loc6_[_loc11_].@armyIcon);
            _loc12_.armyName = _loc6_[_loc11_].@armyName;
            _loc12_.armyLevel = _loc6_[_loc11_].@armyLevel;
            _loc12_.rewardBelly = _loc6_[_loc11_].@rewardBelly;
            _loc12_.rewardExperience = _loc6_[_loc11_].@rewardExps;
            _loc12_.rewardExp = _loc6_[_loc11_].@rewardExp;
            _loc12_.defeatPlan = _loc9_[String(_loc6_[_loc11_].@armyId)];
            _loc13_ = _loc6_[_loc11_].@itemId;
            _loc12_.itemId = _loc13_ == "" ? [] : _loc13_.split(",");
            _loc14_ = _loc6_[_loc11_].@itemDesc;
            _loc12_.itemDropDesc = _loc14_ == "" ? [] : _loc14_.split("|");
            _loc12_.spendActionsPoint = _loc6_[_loc11_].@spendActionPoint;
            this._armysData.push(_loc12_);
            _loc11_++;
         }
         return this._armysData;
      }
      
      private function getDefeatPlanDic() : Dictionary
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:XMLList = null;
         var _loc5_:Dictionary = null;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         var _loc1_:Array = [];
         if(data)
         {
            _loc2_ = data.copyInfo.va_copy_info.defeat_id_times;
            for(_loc3_ in _loc2_)
            {
               _loc1_.push(_loc3_);
            }
            _loc4_ = XmlManager.copyPrizeType.prize;
            _loc5_ = new Dictionary();
            for each(_loc6_ in _loc4_)
            {
               if(int(_loc6_.@type) == 2)
               {
                  if(_loc2_[String(_loc6_.@armyId)] != null)
                  {
                     _loc7_ = int(_loc2_[String(_loc6_.@armyId)]);
                     _loc7_ = Math.min(_loc7_,int(_loc6_.@defeatNum));
                     _loc5_[String(_loc6_.@armyId)] = _loc7_ + "/" + _loc6_.@defeatNum;
                  }
                  else
                  {
                     _loc5_[String(_loc6_.@armyId)] = "0/" + _loc6_.@defeatNum;
                  }
               }
            }
         }
         return _loc5_;
      }
      
      public function get isOnHookAll() : Boolean
      {
         return this._isOnHookAll;
      }
      
      public function get userActionPoints() : int
      {
         return MainData.getInstance().userData.cur_execution;
      }
      
      public function set selArmyId(param1:int) : void
      {
         this._selArmyId = param1;
      }
      
      public function get selArmyId() : int
      {
         return this._selArmyId;
      }
      
      public function get selArmyPerAction() : int
      {
         var rewardInfo:XMLList = null;
         var perAction:int = 0;
         rewardInfo = XmlManager.copyHookOnConf.auto_atk.(@armyId == _selArmyId);
         perAction = int(rewardInfo.@spendActionPoint);
         return perAction;
      }
      
      public function get onHookMaxNum() : int
      {
         var _loc1_:int = int(this.userActionPoints / this.selArmyPerAction);
         return _loc1_ > 100 ? 100 : _loc1_;
      }
      
      public function get selArmyRewardInfo() : Array
      {
         var reward:Array = null;
         var rewardInfo:XMLList = null;
         var rewardBelly:int = 0;
         var rewardExp:int = 0;
         var rewardExps:int = 0;
         reward = [];
         rewardInfo = XmlManager.copyHookOnConf.auto_atk.(@armyId == _selArmyId);
         rewardBelly = int(rewardInfo.@rewardBelly);
         rewardExp = int(rewardInfo.@rewardExp);
         rewardExps = int(rewardInfo.@rewardExps);
         reward = [rewardBelly,rewardExps,rewardExp];
         return reward;
      }
      
      public function get alreadyAttackTimes() : int
      {
         return this._awardInfo.once_times;
      }
      
      public function get surplusTimes() : int
      {
         return this._curSurplusTimes;
      }
      
      public function setAttackAimData(param1:int) : ArmyData
      {
         var armyData:ArmyData = null;
         var autoAttackInfo:XMLList = null;
         var defeatSumArr:Dictionary = null;
         var armyId:int = param1;
         armyData = new ArmyData();
         autoAttackInfo = XmlManager.copyHookOnConf.auto_atk.(@armyId == armyId);
         defeatSumArr = this.getDefeatPlanDic();
         if(autoAttackInfo != null)
         {
            armyData.armyIcon = UrlManager.getHeroUrl(autoAttackInfo.@armyIcon);
            armyData.armyLevel = autoAttackInfo.@armyLevel;
            armyData.armyName = autoAttackInfo.@armyName;
            armyData.userActionsPoints = this.userActionPoints;
            armyData.spendActionsPoint = autoAttackInfo.@spendActionPoint;
            armyData.attactNumMax = this.onHookMaxNum;
            if(defeatSumArr)
            {
               armyData.defeatPlan = defeatSumArr[String(armyId)];
            }
            else
            {
               armyData.defeatPlan = "0/" + autoAttackInfo.@defeatNum;
            }
         }
         return armyData;
      }
      
      public function updateAttackInfo(param1:Object, param2:int) : void
      {
         var _loc3_:Object = param1.va_auto_atk_info;
         this._awardInfo.belly = _loc3_.belly;
         this._awardInfo.experience = _loc3_.experience;
         this._awardInfo.exp = _loc3_.exp;
         this._awardInfo.items = _loc3_.items;
         if(param2 == 1)
         {
            this._awardInfo.once_times += param1.once_times;
         }
         else
         {
            this._awardInfo.once_times = param1.annihilate;
            if(param1.annihilate < param1.times)
            {
               this._awardInfo.over_time = param1.last_atk_time;
            }
            else
            {
               this._awardInfo.over_time = this.startTime + param1.times * PER_TIME_DONE * 60;
            }
         }
      }
      
      public function setAttackData(param1:int, param2:Boolean) : AttackData
      {
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this._attackData.rewardBelly = this._awardInfo.belly;
         this._attackData.rewardExperience = this._awardInfo.experience;
         this._attackData.rewardExps = this._awardInfo.exp;
         this._attackData.rewardItems = [];
         for each(_loc3_ in this._awardInfo.items)
         {
            for each(_loc4_ in _loc3_)
            {
               this._attackData.rewardItems.push({
                  "tempId":_loc4_.item_template_id,
                  "num":_loc4_.item_num
               });
            }
         }
         this._attackData.attackingTimes = this._awardInfo.once_times + 1;
         if(param2)
         {
            _loc5_ = TimeManager.getInstance().getTime() / 1000 - this._awardInfo.over_time;
            _loc6_ = PER_TIME_DONE * 60 - _loc5_;
            this._attackData.surplusTime = _loc6_ + (param1 - this._awardInfo.once_times - 1) * PER_TIME_DONE * 60;
            this._attackData.reLgoinThisSurTime = _loc6_;
         }
         else
         {
            this._attackData.surplusTime = (param1 - this._awardInfo.once_times) * PER_TIME_DONE * 60;
         }
         this._attackData.surplusNum = param1 - this._awardInfo.once_times;
         this._attackData.surplusAction = this.userActionPoints;
         this._curSurplusTimes = param1 - this._awardInfo.once_times;
         return this._attackData;
      }
      
      public function setSettleData(param1:int) : AttackData
      {
         var _loc2_:* = undefined;
         var _loc3_:Object = null;
         this._attackData.rewardBelly = this._awardInfo.belly;
         this._attackData.rewardExperience = this._awardInfo.experience;
         this._attackData.rewardExps = this._awardInfo.exp;
         this._attackData.rewardItems = [];
         for each(_loc2_ in this._awardInfo.items)
         {
            for each(_loc3_ in _loc2_)
            {
               this._attackData.rewardItems.push({
                  "tempId":_loc3_.item_template_id,
                  "num":_loc3_.item_num
               });
            }
         }
         if(param1 == 1)
         {
            this._attackData.surplusTime = TimeManager.getInstance().getTime() / 1000 - this.startTime;
         }
         else
         {
            this._attackData.surplusTime = this._awardInfo.over_time - this.startTime;
         }
         this._attackData.surplusNum = this._awardInfo.once_times;
         this._attackData.surplusAction = this._awardInfo.once_times * this.selArmyPerAction;
         return this._attackData;
      }
      
      public function immeDoneNeedGold() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(this.userActionPoints >= this.surTimesNeedAction)
         {
            this._isAbleNumFull = true;
            _loc1_ = this._curSurplusTimes * PER_GOLD_IMMEDIATELY;
         }
         else
         {
            this._isAbleNumFull = false;
            _loc2_ = int(this.userActionPoints / this.selArmyPerAction);
            _loc1_ = _loc2_ * PER_GOLD_IMMEDIATELY;
         }
         return _loc1_;
      }
      
      public function get isableNumFull() : Boolean
      {
         return this._isAbleNumFull;
      }
      
      public function get isableNumPer() : Boolean
      {
         if(this.userActionPoints >= this.selArmyPerAction)
         {
            this._isableNumPer = true;
         }
         else
         {
            this._isableNumPer = false;
         }
         return this._isableNumPer;
      }
      
      public function get surTimesNeedAction() : int
      {
         return int(this._curSurplusTimes * this.selArmyPerAction);
      }
      
      public function get cancelTimeDiff() : int
      {
         return int(TimeManager.getInstance().getTime() / 1000 - this.startTime);
      }
      
      private function addExpToHero(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = MainData.getInstance().userData.cur_formation;
         var _loc3_:Array = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList;
         for each(_loc4_ in _loc3_)
         {
            MainData.getInstance().groupData.addExpValue(_loc4_,param1,0);
         }
      }
      
      public function onEnterAttack(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETCOPYINFO,this.onEnterBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETCOPYINFO,new SocketCallback(NetConst.RE_COPY_GETCOPYINFO),param1);
      }
      
      private function onEnterBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETCOPYINFO,this.onEnterBack);
         setData(param1.data);
         sendNotification(NoticeConst.SC_ENTER_COPY_HOOKON);
      }
      
      public function onStartAttack(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_START_ATTACK,this.startAttackBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_START_ATTACK,new SocketCallback(NetConst.RE_START_ATTACK,[param2,param3]),param1,param2,param3);
      }
      
      private function startAttackBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_START_ATTACK,this.onStartAttack);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         this._selArmyId = _loc2_;
         this.startTime = TimeManager.getInstance().getTime() / 1000;
         this.updateStartAttackInfo();
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_START_ATTACK);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.48"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function onAttacking() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SELARMY_REWARD_ITEM,this.onAttackingBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SELARMY_REWARD_ITEM,new SocketCallback(NetConst.RE_SELARMY_REWARD_ITEM));
      }
      
      private function onAttackingBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SELARMY_REWARD_ITEM,this.onAttackingBack);
         var _loc2_:Object = param1.data;
         if(_loc2_ != "err")
         {
            this.attackOnceBack(_loc2_);
            if(this._curSurplusTimes > 1)
            {
               sendNotification(NoticeConst.SC_SELARMY_REWARD_INFO);
            }
            else
            {
               sendNotification(NoticeConst.SC_END_ATTACK_BYGOLD);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.49"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function onOnceGoldAttack() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ONCE_ATTACK_BYGOLD,this.onceAttackByGold);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ONCE_ATTACK_BYGOLD,new SocketCallback(NetConst.RE_ONCE_ATTACK_BYGOLD));
      }
      
      private function onceAttackByGold(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ONCE_ATTACK_BYGOLD,this.onceAttackByGold);
         var _loc2_:Object = param1.data;
         if(_loc2_ != "err")
         {
            this.attackOnceBack(_loc2_);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - CopyOnHookProxy.PER_GOLD_IMMEDIATELY;
            if(this._curSurplusTimes > 1)
            {
               sendNotification(NoticeConst.SC_SELARMY_REWARD_INFO);
            }
            else
            {
               sendNotification(NoticeConst.SC_END_ATTACK_BYGOLD);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.50"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function onEndGoldAttack() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_END_ATTACK_BYGOLD,this.endAttackByGold);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_END_ATTACK_BYGOLD,new SocketCallback(NetConst.RE_END_ATTACK_BYGOLD));
      }
      
      private function endAttackByGold(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_END_ATTACK_BYGOLD,this.endAttackByGold);
         var _loc2_:Object = param1.data;
         if(_loc2_ != "err")
         {
            this.attackOnceBack(_loc2_);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.once_times * CopyOnHookProxy.PER_GOLD_IMMEDIATELY;
            sendNotification(NoticeConst.SC_END_ATTACK_BYGOLD);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyOnHook.50"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function onCancelAttack() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CANCEL_ATTACK,this.cancelAttack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CANCEL_ATTACK,new SocketCallback(NetConst.RE_CANCEL_ATTACK));
      }
      
      private function cancelAttack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CANCEL_ATTACK,this.cancelAttack);
         sendNotification(NoticeConst.SC_CANCEL_ATTACK);
      }
   }
}


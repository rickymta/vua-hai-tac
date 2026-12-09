package crossservershipfightmodule.mvc.model
{
   import crossservershipfightmodule.mvc.model.vo.FightVO;
   import crossservershipfightmodule.mvc.view.utils.GL;
   import crossservershipfightmodule.mvc.view.utils.Texture;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.VectorUtilities;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "crossservershipfightmodule.mvc.model.DataProxy";
      
      private var _fightVO:FightVO;
      
      public function DataProxy()
      {
         super(NAME);
         this._fightVO = new FightVO();
      }
      
      public function xmlConfig() : void
      {
         this._winStreakConfig();
         this._rankRewardConfig();
         var _loc1_:XML = XmlManager.worldBoatWar.children()[0];
         this._durationTime(String(_loc1_.@openTime));
         this._fightVO.readyStartTime = int(_loc1_.@countDown) * 1000;
         this._fightVO.canflauntTop = int(_loc1_.@showLimit);
         this._fightVO.encourageLevelMax = Vector.<int>(String(_loc1_.@encourageTop).split("|"));
         this._fightVO.encourageCDTime = int(_loc1_.@encourageCD) * 1000;
         this._fightVO.encourageNeedGold = int(_loc1_.@encourageGold);
         this._fightVO.encourageAdd = Vector.<int>(String(_loc1_.@encourageAdd).split("|"));
         this._fightVO.joinCDTime = int(_loc1_.@jionCD) * 1000;
         this._fightVO.joinCDGold = int(_loc1_.@jionGold);
         this._fightVO.joinCDGoldIncrease = int(_loc1_.@jionGoldAdd);
         this._fightVO.autoNeedVip = int(_loc1_.@autoVip);
         this._fightVO.autoType = int(_loc1_.@autoType);
         this._fightVO.aotuCDTime = int(_loc1_.@autoTime) * 1000;
         this._fightVO.reportMax = 100;
         this._fightVO.speed = Number(_loc1_.@speed);
         this._fightVO.roadLength = Number(_loc1_.@distance);
         this._fightVO.boatConfig = new Dictionary();
         var _loc2_:Array = String(_loc1_.@boatView).split(",");
         var _loc3_:Array = String(_loc2_[0]).split("|");
         var _loc4_:Array = String(_loc2_[1]).split("|");
         var _loc5_:* = int(_loc3_.length - 1);
         while(_loc5_ > -1)
         {
            this._fightVO.boatConfig[_loc3_[_loc5_]] = _loc4_[_loc5_];
            _loc5_--;
         }
         this._fightVO.fightTakeTime = Number(_loc1_.@readyTime);
      }
      
      private function _durationTime(param1:String) : void
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         this._fightVO.eventTime = new Vector.<Number>();
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Date = new Date();
         _loc3_.setTime(_loc2_);
         var _loc4_:Array = param1.split(",");
         for each(_loc5_ in _loc4_)
         {
            _loc6_ = _loc5_.split("|");
            this._fightVO.eventTime[0] = ModelUtilities.hoursMinSecTimeStringToNumber(_loc6_[1],_loc2_);
            this._fightVO.eventTime[1] = ModelUtilities.hoursMinSecTimeStringToNumber(_loc6_[2],_loc2_);
            this._fightVO.durationTime = this._fightVO.eventTime[1] - this._fightVO.eventTime[0];
            _loc7_ = int(_loc6_[0]);
            if(_loc7_ == 7)
            {
               _loc7_ = 0;
            }
            if(_loc3_.getDay() == _loc7_)
            {
               break;
            }
         }
      }
      
      private function _roleConfig() : void
      {
         var _loc2_:XML = null;
         var _loc1_:XMLList = XmlManager.worldBoat.children();
         this._fightVO.boatConfig = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            this._fightVO.boatConfig[String(_loc2_.@boatLevel)] = [String(_loc2_.@name),String(_loc2_.@boatImg)];
         }
         _loc1_ = XmlManager.worldNeptune.children();
         this._fightVO.nepSkin = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            this._fightVO.nepSkin[String(_loc2_.@id)] = String(_loc2_.@Img);
         }
      }
      
      private function _winStreakConfig() : void
      {
         var _loc4_:XML = null;
         var _loc1_:XMLList = XmlManager.worldBoat_win_streak.children();
         var _loc2_:int = _loc1_.length();
         var _loc3_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc2_,true);
         var _loc5_:Vector.<int> = new Vector.<int>();
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc6_];
            _loc3_[_loc6_] = VectorUtilities.getFixedString([String(_loc4_.@killNum),String(_loc4_.@winStreak),String(_loc4_.@winStreakEnd),String(_loc4_.@color)]);
            _loc5_[_loc6_] = int(_loc4_.@killNum);
            _loc6_++;
         }
         if(_loc5_.length > 3)
         {
            _loc5_.splice(2,1);
         }
         _loc5_.fixed = true;
         this._fightVO.winStreakConfig = _loc3_;
         this._fightVO.winStreakNameColorTransform = _loc5_;
      }
      
      private function _rankRewardConfig() : void
      {
         var _loc4_:XML = null;
         var _loc1_:XMLList = XmlManager.worldBoat_reward.children();
         var _loc2_:int = _loc1_.length();
         var _loc3_:Vector.<Vector.<int>> = new Vector.<Vector.<int>>(_loc2_,true);
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc5_];
            _loc3_[_loc5_] = Vector.<int>([int(_loc4_.@rank),int(_loc4_.@belly),int(_loc4_.@experience),int(_loc4_.@gold),int(_loc4_.@prestige),int(_loc4_.@execution),int(_loc4_.@items),int(_loc4_.@resource)]);
            _loc5_++;
         }
         this._fightVO.rankRewardConfig = _loc3_;
      }
      
      public function enterData(param1:Object) : void
      {
         if(param1.user.groupId == param1.attacker.groupId)
         {
            this._fightVO.isAttack = true;
         }
         this._fightVO.myBoatLevel = param1.user.extra.boatlv;
         this._fightVO.myBoatSkin = Texture.ROLE_PREFIX_FRONT + param1.user.extra.boatid;
         this._fightVO.boatValueNum = param1.user.extra.battleval;
         this.updatetAttr({
            "attackLevel":param1.user.attackLevel,
            "defendLevel":param1.user.defendLevel,
            "hp":int(param1.user.inspireAddHp),
            "nepAttackLevel":param1.user.extra.nepAttackLevel,
            "honour":param1.user.extra.info.honour,
            "score":param1.user.extra.info.score,
            "winStreakTimes":param1.user.winStreak
         },false);
         this._fightVO.top = param1.user.extra.topN;
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         this._fightVO.joinCD = param1.user.canJoinTime * 1000;
         this._fightVO.readyJoinCD = param1.user.readyTime * 1000;
         if(this._fightVO.joinCD > this._fightVO.readyJoinCD)
         {
            this._fightVO.readyJoinCD = 0;
         }
         else
         {
            this._fightVO.joinCD = 0;
         }
         if(this._fightVO.joinCD <= _loc2_)
         {
            this._fightVO.joinCD = 0;
         }
         if(this._fightVO.readyJoinCD <= _loc2_)
         {
            this._fightVO.readyJoinCD = 0;
         }
         this._fightVO.encourageCD = param1.user.canInspreTime * 1000;
         this._fightVO.removeJoinCDTimes = param1.user.extra.info.removeJoinCd;
         this._fightVO.encourageFreeTimes = param1.user.extra.inspire_free_count;
         ModuleData.crossServerShipFightGold = param1.user.extra.gold;
         this._fightVO.myID = param1.user.extra.uuid;
         this._fightVO.curNepetId = param1.user.extra.cur_nep_id;
         this._fightVO.petFreeCount = param1.user.extra.nepFree_count;
         this._fightVO.petFightCD = param1.user.extra.nep_fight_cd * 1000;
         if(param1.user.extra.vip_free_nepattack == 1)
         {
            ModuleData.crossServerPetIsFree = true;
         }
         else
         {
            ModuleData.crossServerPetIsFree = false;
         }
         this._fightVO.petFightNode = false;
         this._fightVO.firstFight = param1.user.isFirst;
         this._fightVO.startTime = this._fightVO.eventTime[0] + 1000 * this._fightVO.fightTakeTime;
         this._fightVO.endTime = TimeManager.setTimezoneOffset(param1.field.endTime).time;
         if(this._fightVO.endTime > this._fightVO.eventTime[1])
         {
            this._fightVO.endTime = this._fightVO.eventTime[1];
         }
         this._fightVO.refreshMs = param1.refreshMs;
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ROLE_REFRESH,param1.field);
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ENTER);
      }
      
      public function updatetAttr(param1:Object, param2:Boolean) : void
      {
         var _loc3_:String = "";
         if(param1.attackLevel != null)
         {
            this._fightVO.attackLevel += param1.attackLevel;
            this._fightVO.attackValue = this._fightVO.attackLevel * this._fightVO.encourageAdd[0];
         }
         if(param1.defendLevel != null)
         {
            this._fightVO.defendLevel += param1.defendLevel;
            this._fightVO.defendValue = this._fightVO.defendLevel * this._fightVO.encourageAdd[1];
         }
         if(param1.hp != null)
         {
            this._fightVO.hpValue += param1.hp;
         }
         if(param1.nepAttackLevel != null)
         {
            this._fightVO.nepAttackLevel += param1.nepAttackLevel;
         }
         if(this._fightVO.boatValue == null)
         {
            this._fightVO.boatValue = this._fightVO.boatValueNum;
         }
         if(param1.winStreakTimes != null)
         {
            this._fightVO.winStreakTimes += param1.winStreakTimes;
         }
         if(param1.honour != null)
         {
            if(param1.honour > 0)
            {
               _loc3_ += "<font color=\'#F77105\'>" + GL.HONOUR + ": +" + param1.honour + "</font> ";
            }
            this._fightVO.honour += Number(param1.honour);
         }
         if(param1.score != null)
         {
            if(param1.score > 0)
            {
               _loc3_ += GL.POINTS + ": +" + param1.score + " ";
            }
            else if(param1.score < 0)
            {
               _loc3_ += "<font color=\'#F13F53\'>" + GL.POINTS + ": " + param1.score + "</font> ";
            }
            this._fightVO.score += Number(param1.score);
         }
         if(param1.moduleGold != null)
         {
            ModuleData.crossServerShipFightGold += Number(param1.moduleGold);
         }
         if(param1.gold != null)
         {
            if(param1.gold > 0)
            {
               _loc3_ += GL.GOLD + ": +" + param1.gold + " ";
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + Number(param1.gold);
         }
         if(param1.belly != null)
         {
            if(param1.belly > 0)
            {
               _loc3_ += GL.BELLY + ": +" + param1.belly + " ";
            }
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + Number(param1.belly);
         }
         if(param1.experience != null)
         {
            if(param1.experience > 0)
            {
               _loc3_ += GL.EXPERIECE + ": +" + param1.experience + " ";
            }
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + Number(param1.experience);
         }
         if(param1.execution != null)
         {
            if(param1.execution > 0)
            {
               _loc3_ += GL.EXECUTION + ": +" + param1.execution + " ";
            }
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + Number(param1.execution);
         }
         if(param1.prestige != null)
         {
            if(param1.prestige > 0)
            {
               _loc3_ += GL.PRESTIGE + ": +" + param1.prestige + " ";
            }
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + Number(param1.prestige);
         }
         if(param2)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_16px_bold,
               "runTime":0.5,
               "delay":3,
               "queue":true,
               "offsetY":-5
            });
         }
      }
      
      public function setTransferWalk() : void
      {
         var _loc1_:int = this._fightVO.roadsNum * 2;
         this._fightVO.transferWalk = new Vector.<Boolean>(_loc1_,true);
         var _loc2_:* = int(_loc1_ - 1);
         while(_loc2_ > -1)
         {
            this._fightVO.transferWalk[_loc2_] = true;
            _loc2_--;
         }
      }
      
      public function winStreakNameColor(param1:int) : Object
      {
         var _loc2_:Object = 16777215;
         var _loc3_:Array = [43263,16711680,16515327];
         var _loc4_:* = 2;
         while(_loc4_ > -1)
         {
            if(param1 >= this._fightVO.winStreakNameColorTransform[_loc4_])
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_--;
         }
         return _loc2_;
      }
      
      public function getTransferID(param1:int) : int
      {
         var _loc2_:int = 0;
         if(!this._fightVO.isAttack)
         {
            _loc2_ = this._fightVO.roadsNum;
         }
         return int(_loc2_ + param1);
      }
      
      public function setNowPortalsState(param1:String) : void
      {
         if(this._fightVO.auto)
         {
            this._fightVO.oldPortalsState = param1;
         }
         else
         {
            this._fightVO.nowPortalsState = param1;
         }
      }
      
      public function get fightVO() : FightVO
      {
         return this._fightVO;
      }
   }
}


package attackongeneralsfightmodule.mvc.model
{
   import attackongeneralsfightmodule.mvc.model.vo.FightVO;
   import attackongeneralsfightmodule.mvc.model.vo.LevelVO;
   import attackongeneralsfightmodule.mvc.model.vo.MemberVO;
   import attackongeneralsfightmodule.mvc.model.vo.NPCVO;
   import attackongeneralsfightmodule.mvc.model.vo.ReportVO;
   import attackongeneralsfightmodule.mvc.model.vo.RoleVO;
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import flash.utils.Dictionary;
   import flash.utils.describeType;
   import game.data.*;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "attackongeneralsfightmodule.mvc.model.DataProxy";
      
      private var _fightVO:FightVO;
      
      public function DataProxy()
      {
         super(NAME);
         this._fightVO = new FightVO();
      }
      
      public function xmlConfig() : void
      {
         var node:XML;
         var levelVO:LevelVO = null;
         var attNamesList:XMLList = null;
         var attNode:XML = null;
         var xmlList:XMLList = null;
         var i:int = 0;
         var j:int = 0;
         var npcVO:NPCVO = null;
         this._fightVO.firstFight = true;
         node = XmlManager.boatBattle.children()[0];
         this._fightVO.readyTime = Number(node.@readyTime) * 1000;
         this._fightVO.buyFailGold = Vector.<int>(String(node.@buyFailPrice).split("|"));
         this._fightVO.canBuyFailTimes = this._fightVO.buyFailGold.length;
         this._fightVO.userSpeed = Number(node.@unitSpeed);
         this._fightVO.squadNumSingle = uint(node.@unitNumber);
         this._fightVO.squadNumMulti = uint(node.@zuduiunitNumber);
         this._fightVO.endFightCD = Number(node.@endcount);
         this._fightVO.CDTime = Number(node.@CDTime);
         this._fightVO.AllCDTime = Number(node.@allCD);
         this._fightVO.integral = uint(node.@integral);
         this._fightVO.killNPCTimes = uint(node.@SuperNumber);
         this._fightVO.killNPCGold = Vector.<uint>(String(node.@SuperGold).split("|"));
         this._fightVO.killAllNPCTimes = uint(node.@SuperLineNumber);
         this._fightVO.killAllNPCGold = Vector.<uint>(String(node.@SuperLineGold).split("|"));
         this._fightVO.killNPCFree = uint(node.@freeSuper) + int(XmlManager.vipConfing.children().(@level == MainData.getInstance().userData.vip)[0].@freeSuper);
         this._fightVO.killAllNPCFree = uint(node.@freeSuperLine);
         this._fightVO.levels = new Dictionary();
         xmlList = XmlManager.boatBattle_customs.children();
         i = xmlList.length() - 1;
         while(i > -1)
         {
            node = xmlList[i];
            levelVO = new LevelVO();
            levelVO.name = String(node.@name);
            levelVO.id = uint(node.@id);
            levelVO.next = uint(node.@next);
            levelVO.last = uint(node.@last);
            levelVO.finalTime = Number(node.@finalTime) * 1000;
            levelVO.passInfo = String(node.@passInfo);
            if(levelVO.passInfo == null || levelVO.passInfo == "null")
            {
               levelVO.passInfo = "";
            }
            levelVO.passIntegral = uint(node.@passIntegral);
            levelVO.passTime = uint(node.@passTime);
            levelVO.passKill = uint(node.@passKill);
            levelVO.blood = uint(node.@blood);
            levelVO.eliteTime = Number(node.@eliteTime) * 1000;
            levelVO.eliteCountdown = Number(node.@eliteCountdown) * 1000;
            levelVO.eliteInfo = String(node.@eliteInfo);
            levelVO.lineNumber = uint(node.@lineNumber);
            levelVO.extraintegral = uint(node.@extraintegral);
            levelVO.extraCutBlood = uint(node.@extraCutBlood);
            levelVO.ourspeak = new Vector.<String>();
            attNamesList = node.@*;
            j = attNamesList.length() - 1;
            while(j > -1)
            {
               attNode = attNamesList[j];
               if(String(attNode.name()).indexOf("ourspeak") != -1)
               {
                  levelVO.ourspeak.unshift(String(attNode));
               }
               j--;
            }
            this._fightVO.levels[String(levelVO.id)] = levelVO;
            i--;
         }
         this._fightVO.NPCs = new Dictionary();
         xmlList = XmlManager.boatBattle_army.children();
         i = xmlList.length() - 1;
         while(i > -1)
         {
            node = xmlList[i];
            npcVO = new NPCVO();
            npcVO.id = uint(node.@id);
            npcVO.speed = Number(node.@Speed);
            npcVO.modelName = String(node.@modelName);
            npcVO.model = String(node.@model);
            npcVO.name = String(node.@name);
            npcVO.level = uint(node.@level);
            npcVO.info = String(node.@info);
            npcVO.speak = new Vector.<String>();
            attNamesList = node.@*;
            j = attNamesList.length() - 1;
            while(j > -1)
            {
               attNode = attNamesList[j];
               if(String(attNode.name()).indexOf("speak") != -1)
               {
                  npcVO.speak.unshift(String(attNode));
               }
               j--;
            }
            npcVO.killIntegral = uint(node.@killIntegral);
            npcVO.cutblood = uint(node.@cutblood);
            this._fightVO.NPCs[String(npcVO.id)] = npcVO;
            i--;
         }
      }
      
      public function initData(param1:Object) : void
      {
         this._fightVO.roleAll = new Dictionary();
         this._fightVO.reports = new Vector.<ReportVO>();
         this._fightVO.selectedSquad = -1;
         this._fightVO.passCD = -1;
         this._fightVO.textNPC = false;
         this._fightVO.textFightStart = false;
         if(param1.round)
         {
            if(Boolean(this._fightVO.currentLevel) && this._fightVO.currentLevel.id == param1.round)
            {
               if(this._fightVO.canBuyFailTimes > 0)
               {
                  --this._fightVO.canBuyFailTimes;
               }
            }
            this._fightVO.currentLevel = this._fightVO.levels[String(param1.round)];
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_INIT_LANES);
         }
         if(param1.teamid)
         {
            this._fightVO.battleID = param1.teamid;
         }
         if(Boolean(param1.captainId) && Boolean(param1.userinfo) && this._fightVO.members == null)
         {
            this._teamData(param1.captainId,param1.userinfo);
            if(this._fightVO.members.length > 1)
            {
               this._fightVO.squadNum = this._fightVO.squadNumMulti;
            }
            else
            {
               this._fightVO.squadNum = this._fightVO.squadNumSingle;
            }
         }
         if(this._fightVO.squadNum)
         {
            this._updateSquadIcon(this._fightVO.members[this._fightVO.myInMemberIndex].squadFormationDetail,true);
         }
      }
      
      private function _teamData(param1:uint, param2:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:MemberVO = null;
         var _loc5_:Object = null;
         var _loc6_:* = 0;
         var _loc7_:MemberVO = null;
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         this._fightVO.totalScore = 0;
         this._fightVO.members = new Vector.<MemberVO>();
         for each(_loc5_ in param2)
         {
            _loc4_ = new MemberVO();
            _loc4_.id = _loc5_.uid;
            _loc4_.name = _loc5_.uname;
            _loc4_.level = _loc5_.level;
            _loc4_.killNum = _loc5_.killNum;
            _loc4_.score = _loc5_.point;
            this._fightVO.totalScore += _loc4_.score;
            _loc4_.squadFormation = _loc5_.formation;
            _loc9_ = this._formationDictionary(_loc5_.formation);
            _loc4_.squadFormationDetail = _loc9_[0];
            _loc4_.squadHerosName = _loc9_[1];
            if(_loc4_.id == MainData.getInstance().userData.uid)
            {
               this._fightVO.killNPCRemainFree = this._fightVO.killNPCFree - _loc5_.killOneNpcFreeTimes;
               this._fightVO.killNPCRemain = this._fightVO.killNPCTimes - _loc5_.killOneNpcTimes;
               this._fightVO.killAllNPCRemainFree = this._fightVO.killAllNPCFree - _loc5_.killAllNpcFreeTimes;
               this._fightVO.killAllNPCRemain = this._fightVO.killAllNPCTimes - _loc5_.killAllNpcTimes;
            }
            if(_loc4_.id == param1)
            {
               _loc3_ = int(this._fightVO.members.length);
            }
            this._fightVO.members[this._fightVO.members.length] = _loc4_;
         }
         _loc7_ = this._fightVO.members.splice(_loc3_,1)[0];
         this._fightVO.members.unshift(_loc7_);
         this._fightVO.leader = Boolean(_loc7_.id == MainData.getInstance().userData.uid);
         _loc8_ = [13764359,5173760,61170];
         this._fightVO.membersIndex = new Dictionary();
         _loc6_ = int(this._fightVO.members.length - 1);
         while(_loc6_ > -1)
         {
            if(_loc6_ < 3)
            {
               this._fightVO.members[_loc6_].nameColor = _loc8_[_loc6_];
            }
            if(this._fightVO.members[_loc6_].id == MainData.getInstance().userData.uid)
            {
               this._fightVO.myInMemberIndex = _loc6_;
               this._fightVO.myBoat = Texture.USER + _loc6_;
            }
            this._fightVO.membersIndex[String(this._fightVO.members[_loc6_].id)] = _loc6_;
            _loc6_--;
         }
      }
      
      private function _formationDictionary(param1:Object) : Array
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Vector.<HeroDetailData> = null;
         var _loc9_:HeroDetailData = null;
         var _loc10_:String = null;
         var _loc2_:Dictionary = new Dictionary();
         var _loc3_:Dictionary = new Dictionary();
         for(_loc4_ in param1)
         {
            _loc7_ = param1[_loc4_];
            _loc6_ = int(_loc7_.length);
            _loc8_ = new Vector.<HeroDetailData>();
            _loc10_ = "";
            _loc5_ = 0;
            while(_loc5_ < _loc6_)
            {
               if(_loc7_[_loc5_])
               {
                  _loc9_ = MainData.getInstance().tavernData.getHeroInfo(_loc7_[_loc5_]);
                  if(_loc9_)
                  {
                     _loc8_[_loc8_.length] = _loc9_;
                     if(_loc5_)
                     {
                        _loc10_ += "," + _loc9_.name;
                     }
                     else
                     {
                        _loc10_ += _loc9_.name;
                     }
                  }
               }
               _loc5_++;
            }
            _loc2_[_loc4_] = _loc8_;
            _loc3_[_loc4_] = _loc10_;
         }
         return [_loc2_,_loc3_];
      }
      
      private function _updateSquadIcon(param1:Dictionary, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Vector.<HeroDetailData> = null;
         this._fightVO.squadIcon = new Vector.<String>();
         _loc3_ = 0;
         while(_loc3_ < this._fightVO.squadNum)
         {
            this._fightVO.squadIcon[_loc3_] = null;
            _loc4_ = param1[String(_loc3_ + 1)];
            if((Boolean(_loc4_)) && Boolean(_loc4_.length) && Boolean(_loc4_[0]))
            {
               this._fightVO.squadIcon[_loc3_] = UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_[0].htid));
            }
            _loc3_++;
         }
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_SQUAD,param2);
      }
      
      public function updateSquad(param1:uint, param2:Object) : void
      {
         var _loc3_:MemberVO = this._fightVO.members[this._fightVO.membersIndex[String(param1)]];
         _loc3_.squadFormation = param2;
         var _loc4_:Array = this._formationDictionary(param2);
         _loc3_.squadFormationDetail = _loc4_[0];
         _loc3_.squadHerosName = _loc4_[1];
         if(_loc3_.id == MainData.getInstance().userData.uid)
         {
            this._updateSquadIcon(_loc3_.squadFormationDetail);
         }
      }
      
      public function enterData(param1:Object) : void
      {
         this._fightVO.attackerGroupID = param1.attacker.groupId;
         this._fightVO.attackerMaxHP = param1.attacker.maxHp;
         this._fightVO.attackerCurrentHP = param1.attacker.hp;
         if(this._fightVO.attackerMaxHP < this._fightVO.attackerCurrentHP)
         {
            this._fightVO.attackerMaxHP = this._fightVO.attackerCurrentHP;
         }
         this._fightVO.defenderGroupID = param1.defender.groupId;
         if(this._fightVO.currentLevel.blood)
         {
            this._fightVO.defenderMaxHP = param1.defender.maxHp;
            this._fightVO.defenderCurrentHP = param1.defender.hp;
            if(this._fightVO.defenderMaxHP < this._fightVO.defenderCurrentHP)
            {
               this._fightVO.defenderMaxHP = this._fightVO.defenderCurrentHP;
            }
         }
         else
         {
            this._fightVO.defenderMaxHP = this._fightVO.defenderCurrentHP = 1;
         }
         this._fightVO.myGroupID = param1.user.groupId;
         this._fightVO.endTime = TimeManager.setTimezoneOffset(param1.field.endTime).time;
         this._fightVO.startTime = this._fightVO.endTime - this._fightVO.currentLevel.finalTime;
         this._fightVO.eliteNoShowed = true;
         this._fightVO.eliteCountdown = this._fightVO.startTime + this._fightVO.currentLevel.eliteCountdown;
         this._fightVO.eliteTime = this._fightVO.startTime + this._fightVO.currentLevel.eliteTime;
         var _loc2_:Object = param1.field;
         _loc2_.refreshMs = param1.refreshMs;
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_ROLE_REFRESH,_loc2_);
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_ENTER_FIGHT);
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
      
      public function getTransferID(param1:int) : int
      {
         var _loc2_:int = 0;
         if(this._fightVO.myGroupID == this._fightVO.defenderGroupID)
         {
            _loc2_ = this._fightVO.roadsNum;
         }
         return int(_loc2_ + param1);
      }
      
      public function killAllNeedGold() : int
      {
         var _loc1_:int = this._fightVO.killAllNPCGold.length - 1;
         var _loc2_:int = int(this._fightVO.killAllNPCGold[_loc1_]);
         var _loc3_:int = this._fightVO.killAllNPCTimes - this._fightVO.killAllNPCRemain;
         if(_loc3_ < _loc1_)
         {
            _loc2_ = int(this._fightVO.killAllNPCGold[_loc3_]);
         }
         return _loc2_;
      }
      
      public function killNeedGold() : int
      {
         var _loc1_:int = this._fightVO.killNPCGold.length - 1;
         var _loc2_:int = int(this._fightVO.killNPCGold[_loc1_]);
         var _loc3_:int = this._fightVO.killNPCTimes - this._fightVO.killNPCRemain;
         if(_loc3_ < _loc1_)
         {
            _loc2_ = int(this._fightVO.killNPCGold[_loc3_]);
         }
         return _loc2_;
      }
      
      public function buyFailTimesNeedGold() : int
      {
         var _loc1_:int = int(this._fightVO.buyFailGold.length);
         var _loc2_:int = _loc1_ - 1;
         var _loc3_:int = this._fightVO.buyFailGold[_loc2_];
         var _loc4_:int = _loc1_ - this._fightVO.canBuyFailTimes;
         if(_loc4_ < _loc2_)
         {
            _loc3_ = this._fightVO.buyFailGold[_loc4_];
         }
         return _loc3_;
      }
      
      public function report(param1:int, param2:int, param3:int) : void
      {
         var _loc7_:String = null;
         var _loc8_:XML = null;
         var _loc4_:ReportVO = new ReportVO();
         _loc4_.id = param1;
         _loc4_.win = new RoleVO();
         var _loc5_:RoleVO = this._fightVO.roleAll[TextStyle.CHAR_UNDERLINE + param2];
         var _loc6_:XMLList = describeType(_loc5_).variable;
         for each(_loc8_ in _loc6_)
         {
            _loc7_ = _loc8_.@name;
            _loc4_.win[_loc7_] = _loc5_[_loc7_];
         }
         _loc4_.lose = new RoleVO();
         _loc5_ = this._fightVO.roleAll[TextStyle.CHAR_UNDERLINE + param3];
         _loc6_ = describeType(_loc5_).variable;
         for each(_loc8_ in _loc6_)
         {
            _loc7_ = _loc8_.@name;
            _loc4_.lose[_loc7_] = _loc5_[_loc7_];
         }
         if(_loc4_)
         {
            this._fightVO.reports.push(_loc4_);
         }
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_REPORT);
      }
      
      public function secKill(param1:int, param2:int) : void
      {
         if(param1)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1;
            if(param2)
            {
               --this._fightVO.killAllNPCRemain;
            }
            else
            {
               --this._fightVO.killNPCRemain;
            }
         }
         else if(param2)
         {
            --this._fightVO.killAllNPCRemainFree;
         }
         else
         {
            --this._fightVO.killNPCRemainFree;
         }
      }
      
      public function fightResults() : String
      {
         return StringUtil.substitute(Globalization.getString("AttackOnGenerals.11"),this._fightVO.currentLevel.id - 1,this._fightVO.totalScore);
      }
      
      public function score(param1:Object) : void
      {
         var _loc3_:RoleVO = null;
         var _loc2_:int = int(this._fightVO.membersIndex[String(param1.uid)]);
         this._fightVO.members[_loc2_].killNum += param1.killNum;
         this._fightVO.members[_loc2_].score += param1.point;
         this._fightVO.totalScore += param1.point;
         if(param1.winner)
         {
            _loc3_ = this._fightVO.roleAll[TextStyle.CHAR_UNDERLINE + param1.winner];
            if(_loc3_)
            {
               sendNotification(NoticeConst.ATTACK_ON_GENERALS_SCORE,[param1.point,_loc3_.realX + 100,_loc3_.realY - 50]);
            }
         }
         else
         {
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_SCORE,param1.point);
         }
      }
      
      public function sayTime() : void
      {
         var _loc1_:int = 10000;
         var _loc2_:int = 20000;
         var _loc3_:int = 4000;
         this._fightVO.sayStartTime = TimeManager.getInstance().getTime() + Math.floor(Math.random() * (_loc2_ - _loc1_ + 1)) + _loc1_;
         this._fightVO.sayEndTime = this._fightVO.sayStartTime + _loc3_;
      }
      
      public function passInfo() : String
      {
         var _loc1_:String = "";
         if(this._fightVO.currentLevel.passInfo)
         {
            _loc1_ += "<font size=\'14\' color=\'#00ff00\'>" + Globalization.getString("townteamfight.6") + "</font>" + this._fightVO.currentLevel.passInfo;
         }
         if(this._fightVO.passCD > -1)
         {
            if(_loc1_ != "")
            {
               _loc1_ += "，";
            }
            _loc1_ += StringUtil.substitute(Globalization.getString("AttackOnGenerals.46"),this._fightVO.passCD);
            --this._fightVO.passCD;
         }
         return _loc1_;
      }
      
      public function get fightVO() : FightVO
      {
         return this._fightVO;
      }
   }
}


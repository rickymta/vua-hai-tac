package WorldResBattleList.proxy
{
   import game.data.MainData;
   import game.data.battle.TeamWarModuleParams;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.worldRes.WorldRes;
   import game.xmlParsers.worldRes.WorldResConfigManager;
   import game.xmlParsers.worldRes.WorldResManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WRBLProxy extends Proxy
   {
      
      public static const NAME:String = "WRBLProxy";
      
      public static const UPDATE_VOTE:String = "UPDATE_VOTE";
      
      public static const UPDATE_ATTACK_MEMBERS:String = "UPDATE_ATTACK_MEMBERS";
      
      public static const UPDATE_DEFEND_MEMBERS:String = "UPDATE_DEFEND_MEMBERS";
      
      public static const UPDATE_FLAGS:String = "UPDATE_FLAGS";
      
      public static const UPDATE_BUFF_MYSELF:String = "UPDATE_BUFF_MYSELF";
      
      public static const UPDATE_CHALLENGE_NAME:String = "UPDATE_CHALLENGE_NAME";
      
      public static const CLOSE:String = "CLOSE";
      
      private var _bfModel:BFModel = null;
      
      private var _challenges:Vector.<BFChallengeModel> = null;
      
      private const ENTER:int = 0;
      
      private const LEAVE:int = 1;
      
      private const VOTE:int = 2;
      
      private const INSPIRE:int = 3;
      
      private const CHALLENGE_OVER:int = 4;
      
      private const JOIN_CHALLENGE:int = 5;
      
      private const BATTLE_OVER:int = 6;
      
      private var _wmodels:Array = null;
      
      public function WRBLProxy()
      {
         super(NAME);
      }
      
      public function get bfModel() : BFModel
      {
         return this._bfModel;
      }
      
      public function set bfModel(param1:BFModel) : void
      {
         this._bfModel = param1;
      }
      
      public function get challenges() : Vector.<BFChallengeModel>
      {
         return this._challenges;
      }
      
      private function getMySelfForce(param1:Object) : Object
      {
         return MainData.getInstance().userData.guild_id == param1.attacker.guildInfo.guild_id ? param1.attacker : param1.defender;
      }
      
      public function setEnterInfo(param1:Object) : void
      {
         var _loc5_:Object = null;
         this._bfModel = new BFModel();
         this._bfModel.lastInspireTime = TimeManager.setTimezoneOffset(param1.lastInspireTime * 1000).time / 1000;
         this._bfModel.isMyForceIsAttacker = MainData.getInstance().userData.guild_id == param1.attacker.guildInfo.guild_id;
         var _loc2_:Object = this._bfModel.isMyForceIsAttacker ? param1.attacker : param1.defender;
         var _loc3_:Array = _loc2_.members;
         this._bfModel.flags = param1.flags;
         this.setMySelfInfo(_loc3_,MainData.getInstance().userData.uid);
         this._bfModel.challengeWinTimes = _loc2_.singleCount;
         this.setForceModelInfo(this._bfModel.attackForce,param1.attacker,false);
         this.setForceModelInfo(this._bfModel.defendForce,param1.defender,true);
         this._challenges = new Vector.<BFChallengeModel>();
         var _loc4_:BFChallengeModel = null;
         for each(_loc5_ in param1.chanllenge)
         {
            _loc4_ = new BFChallengeModel();
            _loc4_.attackName = _loc5_.attacker.uname;
            _loc4_.defendName = _loc5_.defender.uname;
            _loc4_.result = _loc5_.result;
            _loc4_.recordId = _loc5_.record;
            this._challenges.push(_loc4_);
         }
      }
      
      private function setMySelfInfo(param1:Array, param2:int) : void
      {
         var _loc3_:Object = null;
         for each(_loc3_ in param1)
         {
            if(_loc3_.uid == param2)
            {
               this._bfModel.attackLevel = _loc3_.attackLevel;
               this._bfModel.defendLevel = _loc3_.defendLevel;
            }
         }
      }
      
      private function setForceModelInfo(param1:BFForceModel, param2:Object, param3:Boolean) : void
      {
         var _loc6_:Object = null;
         param1.challengeWinTimes = param2.singleCount;
         param1.guildId = param2.guildInfo.guild_id;
         param1.guildName = param2.guildInfo.guild_name;
         param1.guildEmblem = param2.guildInfo.guild_emblem;
         param1.guildLv = param2.guildInfo.guild_level;
         param1.egg = param2.vote.egg;
         param1.flower = param2.vote.flower;
         var _loc4_:Array = param2.members;
         var _loc5_:BFMemberModel = null;
         for each(_loc6_ in _loc4_)
         {
            _loc5_ = new BFMemberModel();
            _loc5_.uid = _loc6_.uid;
            if(param3 && param1.guildId == 0)
            {
               _loc5_.uname = CopyManager.getArmy(_loc5_.uid).name;
            }
            else
            {
               _loc5_.uname = _loc6_.uname;
            }
            if(_loc6_.uid == param2.chanllenger)
            {
               param1.challengeName = _loc6_.uname;
            }
            _loc5_.flags = _loc6_.flags;
            _loc5_.attackLevel = _loc6_.attackLevel;
            _loc5_.defendLevel = _loc6_.defendLevel;
            param1.members.push(_loc5_);
         }
      }
      
      public function startReceive() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_WORLDRES_BATTLEFIELD_UPDATE,this.battleFieldInfoUpdate);
      }
      
      private function battleFieldInfoUpdate(param1:SocketDataEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:BFForceModel = null;
         var _loc7_:BFMemberModel = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:TeamWarModuleParams = null;
         var _loc11_:HeroDetailData = null;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = false;
         var _loc2_:Object = param1.data;
         var _loc3_:int = int(_loc2_[1]);
         _loc4_ = int(_loc2_[0]);
         _loc5_ = _loc2_[2];
         switch(_loc3_)
         {
            case this.ENTER:
               _loc6_ = this.getForceByGuildId(int(_loc5_.guildId));
               _loc7_ = new BFMemberModel();
               _loc7_.attackLevel = _loc5_.attackLevel;
               _loc7_.defendLevel = _loc5_.defendLevel;
               _loc7_.flags = _loc5_.flags;
               _loc7_.uid = _loc5_.uid;
               _loc7_.uname = _loc5_.uname;
               _loc6_.members.push(_loc7_);
               if(_loc6_.belongForce == BFForceModel.ATTACKFORCE)
               {
                  this.sendNotification(WRBLProxy.UPDATE_ATTACK_MEMBERS);
               }
               if(_loc6_.belongForce == BFForceModel.DEFENDFORCE)
               {
                  this.sendNotification(WRBLProxy.UPDATE_DEFEND_MEMBERS);
               }
               break;
            case this.LEAVE:
               if(this.removeMemberByUid(_loc4_,this._bfModel.attackForce.members))
               {
                  this.sendNotification(WRBLProxy.UPDATE_ATTACK_MEMBERS);
               }
               if(this.removeMemberByUid(_loc4_,this._bfModel.defendForce.members))
               {
                  this.sendNotification(WRBLProxy.UPDATE_DEFEND_MEMBERS);
               }
               break;
            case this.VOTE:
               _loc8_ = _loc4_;
               if(_loc8_ == this._bfModel.attackForce.guildId)
               {
                  this._bfModel.attackForce.egg += _loc5_.egg;
                  this._bfModel.attackForce.flower += _loc5_.flower;
               }
               if(_loc8_ == this._bfModel.defendForce.guildId)
               {
                  this._bfModel.defendForce.egg += _loc5_.egg;
                  this._bfModel.defendForce.flower += _loc5_.flower;
               }
               this.sendNotification(WRBLProxy.UPDATE_VOTE);
               break;
            case this.INSPIRE:
               if(_loc4_ == MainData.getInstance().userData.uid)
               {
                  _loc12_ = _loc5_.flags;
                  _loc13_ = new Array();
                  for each(_loc14_ in _loc12_)
                  {
                     if(this._bfModel.flags.indexOf(_loc14_) == -1)
                     {
                        _loc13_.push(_loc14_);
                        this._bfModel.flags = _loc12_;
                        sendNotification(UPDATE_FLAGS);
                     }
                  }
                  if(this._bfModel.attackLevel < _loc5_.attackLevel)
                  {
                     _loc15_ = true;
                     _loc16_ = true;
                  }
                  if(this._bfModel.defendLevel < _loc5_.defendLevel)
                  {
                     _loc15_ = false;
                     _loc16_ = true;
                  }
                  this._bfModel.attackLevel = _loc5_.attackLevel;
                  this._bfModel.defendLevel = _loc5_.defendLevel;
                  this.sendNotification(WRBLProxy.UPDATE_BUFF_MYSELF,{
                     "isInspireSuccess":_loc16_,
                     "isAddAttack":_loc15_,
                     "flag":_loc13_
                  });
                  if(this.isUserInAttacker())
                  {
                     this.modifyADLevel(_loc4_,this._bfModel.attackForce.members,_loc5_.attackLevel,_loc5_.defendLevel);
                     this.sendNotification(WRBLProxy.UPDATE_ATTACK_MEMBERS);
                  }
                  else
                  {
                     this.modifyADLevel(_loc4_,this._bfModel.defendForce.members,_loc5_.attackLevel,_loc5_.defendLevel);
                     this.sendNotification(WRBLProxy.UPDATE_DEFEND_MEMBERS);
                  }
               }
               else
               {
                  if(this.modifyADLevelAdv(_loc4_,this._bfModel.attackForce.members,_loc5_.attackLevel,_loc5_.defendLevel))
                  {
                     this.sendNotification(WRBLProxy.UPDATE_ATTACK_MEMBERS);
                  }
                  if(this.modifyADLevelAdv(_loc4_,this._bfModel.defendForce.members,_loc5_.attackLevel,_loc5_.defendLevel))
                  {
                     this.sendNotification(WRBLProxy.UPDATE_DEFEND_MEMBERS);
                  }
               }
               break;
            case this.CHALLENGE_OVER:
               this._bfModel.attackForce.challengeName = this._bfModel.attackForce.challengeName = Globalization.getString("worldResBattle.22");
               facade.sendNotification(WRBLProxy.UPDATE_CHALLENGE_NAME);
               break;
            case this.JOIN_CHALLENGE:
               _loc9_ = int(_loc5_);
               if(this._bfModel.attackForce.guildId == _loc9_)
               {
                  this._bfModel.attackForce.challengeName = this.getUNameByUid(_loc4_,this._bfModel.attackForce.members);
               }
               else
               {
                  this._bfModel.defendForce.challengeName = this.getUNameByUid(_loc4_,this._bfModel.defendForce.members);
               }
               facade.sendNotification(WRBLProxy.UPDATE_CHALLENGE_NAME);
               break;
            case this.BATTLE_OVER:
               _loc10_ = new TeamWarModuleParams();
               _loc10_.battleString = _loc5_.battle;
               _loc11_ = MainData.getInstance().groupData.roleModle;
               _loc10_.hid = _loc11_.hid;
               _loc10_.gainItem = _loc5_.reward;
               facade.sendNotification(NoticeConst.ENTER_TEAM_WAR,_loc10_);
               if(MainData.getInstance().userData.available)
               {
                  MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc5_.reward.prestige;
               }
         }
      }
      
      private function getUNameByUid(param1:int, param2:Vector.<BFMemberModel>) : String
      {
         var _loc3_:BFMemberModel = null;
         for each(_loc3_ in param2)
         {
            if(_loc3_.uid == param1)
            {
               return _loc3_.uname;
            }
         }
         return "";
      }
      
      private function isUserInAttacker() : Boolean
      {
         return MainData.getInstance().userData.guild_id == this._bfModel.attackForce.guildId;
      }
      
      private function modifyADLevelAdv(param1:int, param2:Vector.<BFMemberModel>, param3:int, param4:int) : Boolean
      {
         var _loc5_:BFMemberModel = null;
         for each(_loc5_ in param2)
         {
            if(_loc5_.uid == param1)
            {
               _loc5_.attackLevel = param3;
               _loc5_.defendLevel = param4;
               return true;
            }
         }
         return false;
      }
      
      private function modifyADLevel(param1:int, param2:Vector.<BFMemberModel>, param3:int, param4:int) : void
      {
         var _loc5_:BFMemberModel = null;
         for each(_loc5_ in param2)
         {
            if(_loc5_.uid == param1)
            {
               _loc5_.attackLevel = param3;
               _loc5_.defendLevel = param4;
            }
         }
      }
      
      private function removeMemberByUid(param1:int, param2:Vector.<BFMemberModel>) : Boolean
      {
         var _loc4_:BFMemberModel = null;
         var _loc3_:uint = 0;
         for each(_loc4_ in param2)
         {
            if(_loc4_.uid == param1)
            {
               param2.splice(_loc3_,1);
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function getForceByGuildId(param1:int) : BFForceModel
      {
         if(this._bfModel.attackForce.guildId == param1)
         {
            return this._bfModel.attackForce;
         }
         if(this._bfModel.defendForce.guildId == param1)
         {
            return this._bfModel.defendForce;
         }
         throw new Error("错误的玩家加入，因为攻防两个公会 他都不属于");
      }
      
      public function stopReceive() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_WORLDRES_BATTLEFIELD_UPDATE,this.battleFieldInfoUpdate);
      }
      
      public function get playerGuildId() : int
      {
         return MainData.getInstance().userData.guild_id;
      }
      
      public function get isJoinChallenge() : Boolean
      {
         return this._bfModel.myselfForce.challengeName == MainData.getInstance().userData.uname;
      }
      
      public function get wmodels() : Array
      {
         return this._wmodels;
      }
      
      public function setContent(param1:Object) : void
      {
         var _loc5_:String = null;
         var _loc6_:Object = null;
         this._wmodels = new Array();
         var _loc2_:WRBLModel = null;
         var _loc3_:WorldRes = null;
         var _loc4_:WRBLRoundModel = null;
         for(_loc5_ in param1)
         {
            _loc2_ = new WRBLModel();
            _loc2_.resId = int(_loc5_);
            _loc3_ = WorldResManager.getWorldRes(_loc2_.resId);
            _loc2_.resName = _loc3_.name;
            _loc2_.resLv = _loc3_.level;
            for each(_loc6_ in param1[_loc5_])
            {
               _loc4_ = new WRBLRoundModel();
               this.setGuildInfo(_loc4_.attackForce,_loc6_.attack);
               if(_loc6_.hasOwnProperty("defend"))
               {
                  if(_loc6_.defend.length == 0)
                  {
                     _loc4_.defendForce.name = _loc3_.campName;
                     _loc4_.defendForce.isNPC = true;
                     _loc4_.defendForce.level = _loc3_.level;
                  }
                  else
                  {
                     this.setGuildInfo(_loc4_.defendForce,_loc6_.defend);
                  }
               }
               else
               {
                  _loc4_.defendForce.isNPC = false;
               }
               _loc4_.replay = _loc6_.replay;
               _loc4_.isAttackForceWin = _loc6_.win != "0";
               _loc2_.battleRoundArray.push(_loc4_);
            }
            this._wmodels.push(_loc2_);
         }
      }
      
      private function setGuildInfo(param1:WRBLGuildModel, param2:Object) : void
      {
         param1.id = param2.guild_id;
         param1.emblem = param2.guild_emblem;
         param1.level = param2.guild_level;
         param1.name = param2.guild_name;
      }
      
      public function updateGold() : void
      {
         if(MainData.getInstance().userData.available)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - WorldResConfigManager.inspireCostGold;
         }
      }
      
      public function updateExperience() : void
      {
         if(MainData.getInstance().userData.available)
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - this.costExperience;
         }
      }
      
      public function get costExperience() : int
      {
         return WorldResConfigManager.inspireCostExperience * MainData.getInstance().groupData.roleModle.level;
      }
   }
}


package attackongeneralsteammodule.mvc.model
{
   import attackongeneralsteammodule.mvc.model.vo.DataVO;
   import attackongeneralsteammodule.mvc.model.vo.MemberVO;
   import attackongeneralsteammodule.mvc.model.vo.TeamVO;
   import attackongeneralsteammodule.mvc.view.components.MemberComp;
   import attackongeneralsteammodule.mvc.view.utils.GL;
   import game.data.*;
   import game.data.user.RolesManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.text.TextLayoutManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "attackongeneralsteammodule.mvc.model.DataProxy";
      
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
         var len:int;
         var i:int;
         var time:Number = NaN;
         var node:XML = XmlManager.boatBattle.children()[0];
         this._dataVO.info = node.@info;
         this._dataVO.copyID = node.@teamId;
         this._dataVO.copyName = node.@name;
         this._dataVO.teamPlayerNumLimit = Vector.<int>(String(node.@teamNum).split(TextStyle.CHAR_VERTICAL_BARS));
         len = int(this._dataVO.teamPlayerNumLimit.length);
         this._dataVO.teamPlayerNumLimitTxt = "";
         this._dataVO.teamPlayerNumLimitTip = "";
         i = 0;
         while(i < len)
         {
            if(i)
            {
               this._dataVO.teamPlayerNumLimitTxt += GL.OR;
               this._dataVO.teamPlayerNumLimitTip += GL.OR;
            }
            this._dataVO.teamPlayerNumLimitTxt += StringUtil.substitute(GL.PEOPLE,"<font color=\'#00FF00\'>" + this._dataVO.teamPlayerNumLimit[i] + "</font>");
            this._dataVO.teamPlayerNumLimitTip += StringUtil.substitute(GL.PEOPLE,this._dataVO.teamPlayerNumLimit[i]);
            i++;
         }
         this._dataVO.teamPlayerNumLimitTip = StringUtil.substitute(GL.START_LIMIT,this._dataVO.teamPlayerNumLimitTip);
         this._dataVO.maxPlayerNum = this._dataVO.teamPlayerNumLimit[this._dataVO.teamPlayerNumLimit.length - 1];
         this._dataVO.teamLimit = String(node.@Group).split(TextStyle.CHAR_COMMA);
         this._dataVO.receiveMaxTimes = int(node.@maxReceive);
         this._dataVO.receiveAddTimes = StringUtil.substitute(GL.ADD_TIMES,int(node.@receiveTimes));
         this._dataVO.receiveTimesBuyMax = int(node.@buyReceiveTimes) + int(XmlManager.vipConfing.children().(@level == MainData.getInstance().userData.vip)[0].@boatBattlereceive);
         this._dataVO.receiveTimesBuyGold = Vector.<int>(String(node.@buyReceivePrices).split(TextStyle.CHAR_VERTICAL_BARS));
         this._dataVO.rewardTime = String(node.@rankingTime).split(TextStyle.CHAR_VERTICAL_BARS);
         if(this._dataVO.rewardTime.length == 3)
         {
            time = Number(TimeManager.getInstance().getTime());
            if(int(this._dataVO.rewardTime[0]) == 7)
            {
               this._dataVO.rewardTime[0] = 0;
            }
            this._dataVO.rewardTime[1] = ModelUtilities.hoursMinSecTimeStringToNumber(this._dataVO.rewardTime[1],time);
            this._dataVO.rewardTime[2] = ModelUtilities.hoursMinSecTimeStringToNumber(this._dataVO.rewardTime[2],time);
         }
         this._dataVO.help = XmlManager.getXml("boatBattle_help").children().toString();
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).info();
      }
      
      public function info(param1:Object) : void
      {
         this._dataVO.maxLevel = param1.bestPassed;
         this._dataVO.maxScore = param1.bestScore;
         this._dataVO.totalScore = param1.totalPoint;
         this._dataVO.nowScore = param1.leftScore;
         this._dataVO.receiveRemainderTimes = param1.leftTimes;
         this._dataVO.receiveTimesBought = param1.buyTimes;
         this._dataVO.receiveTimesCanBuy = this._dataVO.receiveTimesBuyMax - this._dataVO.receiveTimesBought;
      }
      
      public function buyReceive(param1:Number, param2:Number) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1;
         this._dataVO.receiveRemainderTimes += param2;
         this._dataVO.receiveTimesBought += param2;
         this._dataVO.receiveTimesCanBuy = this._dataVO.receiveTimesBuyMax - this._dataVO.receiveTimesBought;
         sendNotification(NoticeConst.BLOODY_BATTLE_BUY_RECEIVE,param2);
      }
      
      public function startCheck() : Boolean
      {
         var _loc1_:int = int(this._dataVO.myTeam.members.length);
         var _loc2_:* = int(this._dataVO.teamPlayerNumLimit.length - 1);
         while(_loc2_ > -1)
         {
            if(_loc1_ == this._dataVO.teamPlayerNumLimit[_loc2_])
            {
               return true;
            }
            _loc2_--;
         }
         return false;
      }
      
      public function enterData(param1:Array) : void
      {
         this._dataVO.teams = new Vector.<TeamVO>();
         var _loc2_:* = int(param1.length - 1);
         while(_loc2_ > -1)
         {
            this.addTeamVO(param1[_loc2_],false);
            _loc2_--;
         }
         if(this._dataVO.teams.length)
         {
            this._sortTeams();
         }
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY);
      }
      
      public function enterRinkData(param1:Object) : void
      {
         sendNotification(NoticeConst.SC_BOATBATTLE_RANK,param1);
      }
      
      public function addTeamVO(param1:Object, param2:Boolean = true) : void
      {
         var _loc3_:TeamVO = this._intoTeamVO(param1);
         if(_loc3_.iJoined)
         {
            this._dataVO.myTeam = _loc3_;
            if(_loc3_.id == MainData.getInstance().userData.uid)
            {
               this._dataVO.leader = true;
            }
         }
         this._dataVO.teams[this._dataVO.teams.length] = _loc3_;
         if(param2)
         {
            this._sortTeams();
            sendNotification(NoticeConst.TEAM_UPDATA);
         }
      }
      
      public function deleteTeamVO(param1:int) : void
      {
         var _loc2_:* = int(this._dataVO.teams.length - 1);
         while(_loc2_ > -1)
         {
            if(this._dataVO.teams[_loc2_].id == param1)
            {
               if(Boolean(this._dataVO.myTeam) && param1 == this._dataVO.myTeam.id)
               {
                  this._dataVO.myTeam = null;
                  this._dataVO.leader = false;
               }
               this._dataVO.teams.splice(_loc2_,1);
            }
            _loc2_--;
         }
         this._sortTeams();
         sendNotification(NoticeConst.TEAM_UPDATA);
      }
      
      private function _intoTeamVO(param1:Object) : TeamVO
      {
         var _loc4_:Array = null;
         var _loc2_:TeamVO = new TeamVO();
         _loc2_.typeID = param1.limitType;
         _loc2_.guildID = param1.guildId;
         _loc2_.guildName = param1.guildName;
         _loc2_.groupID = param1.groupId;
         _loc2_.groupName = UrlManager.getGroupByID(_loc2_.groupID);
         _loc2_.members = new Vector.<MemberVO>();
         var _loc3_:Array = param1.members;
         var _loc5_:int = int(_loc3_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = this._intoMemberVO(_loc3_[_loc6_],_loc6_);
            _loc2_.members[_loc6_] = _loc4_[0];
            if(_loc4_[1])
            {
               _loc2_.iJoined = _loc4_[1];
            }
            _loc6_++;
         }
         _loc2_.id = _loc2_.members[0].id;
         _loc2_.name = StringUtil.substitute(GL.WHO_TEAM,_loc2_.members[0].name);
         _loc2_.memberNum = _loc2_.members.length + "/" + this._dataVO.maxPlayerNum;
         switch(param1.limitType)
         {
            case 1:
               _loc2_.type = GL.NO_RESTRICTION;
               break;
            case 2:
               _loc2_.type = _loc2_.groupName;
               break;
            case 3:
               _loc2_.type = _loc2_.guildName;
         }
         return _loc2_;
      }
      
      private function _intoMemberVO(param1:Object, param2:int) : Array
      {
         var _loc3_:Boolean = false;
         var _loc4_:MemberVO = new MemberVO();
         _loc4_.id = param1.uid;
         _loc4_.name = param1.uname;
         _loc4_.level = param1.level;
         _loc4_.linkName = TextStyle.LINK_NAME.replace(TextStyle.R_DATA,MemberComp.EVENT_VIEW_USER_INFO + TextStyle.CHAR_UNDERLINE + _loc4_.id + TextStyle.CHAR_UNDERLINE + _loc4_.name).replace(TextStyle.R_COLOR,"ffb932").replace(TextStyle.R_NAME,_loc4_.name);
         if(param2)
         {
            if(RolesManager.instance.getSexIsMan(param1.utid))
            {
               _loc4_.type = 1;
            }
            else
            {
               _loc4_.type = 2;
            }
         }
         else
         {
            _loc4_.type = 0;
         }
         _loc4_.fightForce = param1.fightForce;
         if(_loc4_.id == MainData.getInstance().userData.uid)
         {
            _loc4_.isSelf = _loc3_ = true;
         }
         return [_loc4_,_loc3_];
      }
      
      public function joinTeam(param1:int, param2:Object) : void
      {
         var _loc3_:TeamVO = this._findTeamVO(param1);
         var _loc4_:Array = this._intoMemberVO(param2,_loc3_.members.length);
         _loc3_.members[_loc3_.members.length] = _loc4_[0];
         _loc3_.memberNum = _loc3_.members.length + "/" + this._dataVO.maxPlayerNum;
         if(_loc4_[1])
         {
            _loc3_.iJoined = _loc4_[1];
            this._dataVO.myTeam = _loc3_;
         }
         sendNotification(NoticeConst.TEAM_UPDATA);
      }
      
      public function deleteMember(param1:int, param2:int) : void
      {
         var _loc3_:TeamVO = this._findTeamVO(param1);
         var _loc4_:* = int(_loc3_.members.length - 1);
         while(_loc4_ > 0)
         {
            if(_loc3_.members[_loc4_].id == param2)
            {
               if(Boolean(param2 == MainData.getInstance().userData.uid) && Boolean(this._dataVO.myTeam) && !this._dataVO.leader)
               {
                  _loc3_.iJoined = false;
                  this._dataVO.myTeam = null;
               }
               _loc3_.members.splice(_loc4_,1);
               _loc3_.memberNum = _loc3_.members.length + "/" + this._dataVO.maxPlayerNum;
               sendNotification(NoticeConst.TEAM_UPDATA);
            }
            _loc4_--;
         }
      }
      
      private function _findTeamVO(param1:int) : TeamVO
      {
         var _loc2_:* = int(this._dataVO.teams.length - 1);
         while(_loc2_ > -1)
         {
            if(this._dataVO.teams[_loc2_].id == param1)
            {
               return this._dataVO.teams[_loc2_];
            }
            _loc2_--;
         }
         return null;
      }
      
      private function _sortTeams() : void
      {
         var _loc1_:int = int(MainData.getInstance().userData.group_id);
         var _loc2_:int = int(MainData.getInstance().userData.guild_id);
         var _loc3_:Vector.<TeamVO> = new Vector.<TeamVO>();
         var _loc4_:Vector.<TeamVO> = new Vector.<TeamVO>();
         var _loc5_:Vector.<TeamVO> = new Vector.<TeamVO>();
         var _loc6_:* = int(this._dataVO.teams.length - 1);
         while(_loc6_ > -1)
         {
            if(!this._dataVO.teams[_loc6_].iJoined)
            {
               if(this._dataVO.teams[_loc6_].guildID == _loc2_)
               {
                  _loc3_[_loc3_.length] = this._dataVO.teams[_loc6_];
               }
               else if(this._dataVO.teams[_loc6_].groupID == _loc1_)
               {
                  _loc4_[_loc4_.length] = this._dataVO.teams[_loc6_];
               }
               else
               {
                  _loc5_[_loc5_.length] = this._dataVO.teams[_loc6_];
               }
            }
            _loc6_--;
         }
         var _loc7_:Vector.<TeamVO> = new Vector.<TeamVO>();
         if(this._dataVO.myTeam)
         {
            _loc7_[0] = this._dataVO.myTeam;
         }
         this._dataVO.teams = _loc7_.concat(_loc3_).concat(_loc4_).concat(_loc5_);
         if(this._dataVO.teams.length)
         {
            this._dataVO.totalPages = Math.ceil(this._dataVO.teams.length / this._dataVO.singlePageShowMax);
         }
         else
         {
            this._dataVO.totalPages = 1;
         }
      }
      
      public function teamUpdate(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:* = param1[2];
         switch(_loc3_)
         {
            case 1:
               this.addTeamVO(_loc4_);
               break;
            case 2:
               this.deleteTeamVO(_loc4_);
               if(this._dataVO.wantJoinTeamID)
               {
                  (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).join(this._dataVO.wantJoinTeamID);
                  this._dataVO.wantJoinTeamID = 0;
               }
               break;
            case 3:
               this.joinTeam(_loc4_.teamId,_loc4_);
               break;
            case 4:
               this.deleteMember(_loc4_,_loc2_);
               if(this._dataVO.wantJoinTeamID)
               {
                  (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).join(this._dataVO.wantJoinTeamID);
                  this._dataVO.wantJoinTeamID = 0;
               }
               break;
            case 5:
         }
      }
      
      public function currentPageTeams(param1:int) : Vector.<TeamVO>
      {
         var _loc2_:int = param1 * this._dataVO.singlePageShowMax;
         var _loc3_:int = _loc2_ - this._dataVO.singlePageShowMax;
         var _loc4_:int = _loc2_;
         var _loc5_:int = int(this._dataVO.teams.length);
         if(_loc4_ > _loc5_)
         {
            _loc4_ = _loc5_;
         }
         return this._dataVO.teams.slice(_loc3_,_loc4_);
      }
      
      public function restrictionTypes() : Array
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc1_:Array = [];
         var _loc2_:Array = [GL.NO_RESTRICTION,GL.SAME_GROUP,GL.SAME_GUILD];
         var _loc3_:int = int(this._dataVO.teamLimit.length);
         var _loc6_:uint = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = int(this._dataVO.teamLimit[_loc6_]);
            _loc5_ = _loc2_[_loc4_ - 1];
            if(Boolean(_loc4_ == 1) || Boolean(_loc4_ == 2 && MainData.getInstance().userData.group_id) || Boolean(_loc4_ == 3) && Boolean(MainData.getInstance().userData.guild_id))
            {
               _loc1_[_loc1_.length] = {
                  "lbl":_loc5_,
                  "value":_loc4_
               };
            }
            _loc6_++;
         }
         return _loc1_;
      }
      
      public function invite() : void
      {
         var _loc1_:String = "<a href = \'event:" + TextLayoutManager.LINK_MODULE + "_" + ModuleName.ATTACK_ON_GENERALS_TEAM_MODULE + "\'><font color=\'#ff6600\'>" + this._dataVO.copyName + "</font></a>";
         var _loc2_:String = StringUtil.substitute(GL.INVITE_CONTENT,_loc1_);
         sendNotification(NoticeConst.CHAT_SENDMSG,{
            "channel":ChannelLib.CHANNEL_GROUP,
            "msg":_loc2_,
            "ignore":true
         });
      }
      
      public function rewardTimeIn() : Boolean
      {
         var _loc1_:Date = new Date();
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         _loc1_.setTime(_loc2_);
         if(this._dataVO.rewardTime.length == 3 && this._dataVO.rewardTime[0] == _loc1_.getDay() && _loc2_ > this._dataVO.rewardTime[1] && _loc2_ < this._dataVO.rewardTime[2])
         {
            return true;
         }
         return false;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}


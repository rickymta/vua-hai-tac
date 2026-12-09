package crossTeamModule.crossdeploy.mvc.model
{
   import crossTeamModule.utils.GL;
   import crossTeamModule.vo.MemberVO;
   import crossTeamModule.vo.TeamVO;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "crossTeamModule.crossdeploy.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_LEAVE,this._formationLeaveRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_READY,this._readyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_CANCEL_READY,this._cancelReadyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_FORMATION,this._formationRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_CHANGE_FORMATION,this._changeFormationRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_CHANGE,this._changeRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_ENTER,this._enterRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_DEPLOY_GETINFO,this._deployRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_DEPLOY_CHANGEHERO,this._deployChageHeroRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_READY,this._readySC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_CANCEL_READY,this._cancelReadySC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_CHANGE_FORMATION,this._changeFormationSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_LEAVE,this._formationLeaveSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_CHANGE,this._changeSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_ENTER,this._enterSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_DEPLOY_UPDATAFORMATION,this._deployFormationUpdataSC);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_LEAVE,this._formationLeaveRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_READY,this._readyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_CANCEL_READY,this._cancelReadyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_FORMATION,this._formationRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_CHANGE_FORMATION,this._changeFormationRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_CHANGE,this._changeRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_ENTER,this._enterRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_DEPLOY_GETINFO,this._deployRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_DEPLOY_CHANGEHERO,this._deployChageHeroRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_READY,this._readySC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_CANCEL_READY,this._cancelReadySC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_CHANGE_FORMATION,this._changeFormationSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_LEAVE,this._formationLeaveSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_CHANGE,this._changeSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_ENTER,this._enterSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_DEPLOY_UPDATAFORMATION,this._deployFormationUpdataSC);
      }
      
      public function formationLeave() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_LEAVE,new SocketCallback(NetConst.RE_CROSSTEAM_LEAVE));
      }
      
      private function _formationLeaveRE(param1:SocketDataEvent) : void
      {
      }
      
      public function ready(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_READY,new SocketCallback(NetConst.RE_CROSSTEAM_READY),param1);
      }
      
      private function _readyRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "repeat")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.NO_REPEAT_HERO_TIP,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function cancelReady() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_CANCEL_READY,new SocketCallback(NetConst.RE_CROSSTEAM_CANCEL_READY));
      }
      
      private function _cancelReadyRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "formation")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.CANCEL_READY_HERO_ERR,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function formation(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_FORMATION,new SocketCallback(NetConst.RE_CROSSTEAM_FORMATION),param1);
      }
      
      private function _formationRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "notready")
         {
            this.cancelReady();
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.FORMATION_READY_TIP,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function formationUpdate(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:Array = this._dataProxy.dataVO.formationHids.slice();
         _loc5_[param2] = param3;
         _loc5_[param4] = param1;
         this.changeFormation(_loc5_);
      }
      
      public function changeFormation(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_CHANGE_FORMATION,new SocketCallback(NetConst.RE_CROSSTEAM_CHANGE_FORMATION),param1);
      }
      
      private function _changeFormationRE(param1:SocketDataEvent) : void
      {
      }
      
      public function change() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_CHANGE,new SocketCallback(NetConst.RE_CROSSTEAM_CHANGE));
      }
      
      private function _changeRE(param1:SocketDataEvent) : void
      {
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_ENTER,new SocketCallback(NetConst.RE_CROSSTEAM_ENTER));
      }
      
      private function _enterRE(param1:SocketDataEvent) : void
      {
      }
      
      private function _readySC(param1:SocketDataEvent) : void
      {
         this._dataProxy.ready(param1.data.uid,param1.data.uname,param1.data.heros);
         var _loc2_:int = int(MainData.getInstance().userData.uid);
         if(param1.data.uid == _loc2_)
         {
            this._dataProxy.dataVO.myReadyHeros = null;
            this._dataProxy.dataVO.myReadyHerosHid = null;
            if(_loc2_ == this._dataProxy.dataVO.team.id && this._dataProxy.dataVO.team.members.length == 1)
            {
               this.formation(this._dataProxy.initFormation());
            }
         }
      }
      
      private function _cancelReadySC(param1:SocketDataEvent) : void
      {
         this._dataProxy.cancelReady(int(param1.data[0]));
      }
      
      private function _changeFormationSC(param1:SocketDataEvent) : void
      {
         if(!MainData.getInstance().teamChallengeData.isFirstOpen)
         {
            MainData.getInstance().teamChallengeData.resetTeamConquestCdTime();
         }
         this._dataProxy.formation(param1.data as Array);
      }
      
      private function _formationLeaveSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSSTEAM_BATTLE_LEAVE,param1.data[0]);
         MainData.getInstance().teamChallengeData.isJoin = false;
      }
      
      private function _changeSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.dataVO.inFormation = false;
         sendNotification(NoticeConst.CROSSTEAM_BATTLE_IN_FORMATION);
         if(this._dataProxy.dataVO.isLeader && this._dataProxy.dataVO.team.members.length == 1)
         {
            this.cancelReady();
         }
      }
      
      private function _enterSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSSTEAM_BATTLE_ENTER);
      }
      
      public function deployChageHero(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:int = int(param1[2]);
         var _loc5_:int = int(param1[3]);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_DEPLOY_CHANGEHERO,new SocketCallback(NetConst.RE_CROSSTEAM_DEPLOY_CHANGEHERO),_loc2_,_loc3_,_loc4_,_loc5_);
      }
      
      private function _deployChageHeroRE(param1:SocketDataEvent) : void
      {
         if(param1.data == "repeat")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerTeam.16"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         if(param1.data == "no_rect")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.29"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function _deployFormationUpdataSC(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         if(param1.data)
         {
            _loc2_ = [];
            for(_loc3_ in param1.data.team_members)
            {
               _loc8_ = new Object();
               _loc8_.uid = param1.data.team_members[_loc3_].uid;
               _loc8_.uname = param1.data.team_members[_loc3_].uname;
               _loc8_.heros = param1.data.heros[_loc3_];
               _loc2_.push(_loc8_);
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               this._dataProxy.ready(_loc2_[_loc4_].uid,_loc2_[_loc4_].uname,_loc2_[_loc4_].heros,true);
               _loc4_++;
            }
            _loc6_ = int(MainData.getInstance().userData.uid);
            _loc7_ = 0;
            while(_loc7_ < 2)
            {
               _loc5_ = new HeroDetailData(param1.data.heros[_loc6_][_loc7_],param1.data.uname);
               if(_loc5_)
               {
                  this._dataProxy.dataVO.myReadyHeros[_loc7_] = _loc5_;
                  this._dataProxy.dataVO.myReadyHerosHid[_loc7_] = _loc5_.hid;
                  this._dataProxy.dataVO.team.lastHids[_loc7_] = _loc5_.hid;
               }
               this._dataProxy.deployformation(param1.data.formation as Array,param1.data.heros,param1.data.team_members);
               _loc7_++;
            }
            MainData.getInstance().teamChallengeData.resetTeamConquestCdTime();
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerTeam.19"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerTeam.20"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getdeployInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_DEPLOY_GETINFO,new SocketCallback(NetConst.RE_CROSSTEAM_DEPLOY_GETINFO));
      }
      
      private function _deployRE(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:TeamVO = null;
         var _loc6_:MemberVO = null;
         var _loc7_:Object = null;
         var _loc8_:HeroDetailData = null;
         var _loc9_:Array = null;
         var _loc10_:Vector.<HeroDetailData> = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc13_:MemberVO = null;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:Array = null;
         var _loc17_:Object = null;
         var _loc18_:int = 0;
         var _loc19_:Object = null;
         if(param1.data)
         {
            _loc2_ = [];
            _loc4_ = int(MainData.getInstance().userData.uid);
            _loc5_ = new TeamVO();
            _loc5_.id = param1.data.team_id;
            _loc5_.members = new Vector.<MemberVO>();
            for each(_loc7_ in param1.data.team_members)
            {
               _loc6_ = new MemberVO();
               _loc6_.id = _loc7_.uid;
               _loc6_.name = _loc7_.uname;
               _loc6_.isSelf = Boolean(_loc6_.id == _loc4_);
               if(_loc6_.id == _loc5_.id)
               {
                  _loc6_.type = 0;
                  _loc3_ = int(_loc5_.members.length);
               }
               else
               {
                  _loc6_.type = -1;
               }
               _loc5_.members[_loc5_.members.length] = _loc6_;
            }
            _loc9_ = param1.data.heros[_loc4_];
            _loc10_ = new Vector.<HeroDetailData>();
            _loc11_ = [];
            _loc12_ = 0;
            while(_loc12_ < _loc9_.length)
            {
               _loc8_ = new HeroDetailData(_loc9_[_loc12_],param1.data.team_members[_loc4_].uname);
               if(_loc8_)
               {
                  _loc10_[_loc12_] = _loc8_;
                  _loc11_[_loc12_] = _loc8_.hid;
               }
               _loc12_++;
            }
            this._dataProxy.dataVO.myReadyHeros = _loc10_;
            this._dataProxy.dataVO.myReadyHerosHid = _loc11_;
            _loc13_ = _loc5_.members.splice(_loc3_,1)[0];
            _loc5_.members.unshift(_loc13_);
            _loc14_ = [];
            _loc15_ = 0;
            while(_loc15_ < 2)
            {
               _loc14_.push(param1.data.heros[_loc4_][_loc15_].hid);
               _loc15_++;
            }
            _loc5_.lastHids = _loc14_;
            _loc16_ = [];
            sendNotification(NoticeConst.CROSSTEAM_GETTEAMINFO,_loc5_);
            for(_loc17_ in param1.data.team_members)
            {
               _loc19_ = new Object();
               _loc19_.uid = param1.data.team_members[_loc17_].uid;
               _loc19_.uname = param1.data.team_members[_loc17_].uname;
               _loc19_.heros = param1.data.heros[_loc17_];
               _loc16_.push(_loc19_);
            }
            _loc18_ = 0;
            while(_loc18_ < _loc16_.length)
            {
               this._dataProxy.ready(_loc16_[_loc18_].uid,_loc16_[_loc18_].uname,_loc16_[_loc18_].heros,true);
               _loc18_++;
            }
            this._dataProxy.deployformation(param1.data.formation as Array,param1.data.heros,param1.data.team_members);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"未成功加入队伍,更新战斗力失败！",
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}


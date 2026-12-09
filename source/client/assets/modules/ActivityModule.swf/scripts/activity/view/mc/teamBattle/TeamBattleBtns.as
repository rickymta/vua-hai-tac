package activity.view.mc.teamBattle
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.data.serviceChallenge.TeamChallengeState;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class TeamBattleBtns extends Sprite
   {
      
      private var _ruleBtn:Button;
      
      private var _updateFightInfoBtn:Button;
      
      private var _worshipBtn:Button;
      
      private var _createBtn:Button;
      
      private var _dissolveBtn:Button;
      
      private var _joinActivityBtn:Button;
      
      private var _btnsArr:Array = [];
      
      private var _createLv:int = 0;
      
      private var _halo:MovieClip;
      
      public var getPrize:Function;
      
      public function TeamBattleBtns()
      {
         super();
         this._ruleBtn = new Button(Globalization.getString("ServiceChallenge.36"),null,90);
         this.addChild(this._ruleBtn);
         this._ruleBtn.setToolTip(Globalization.getString("ServiceChallenge.74"));
         this._updateFightInfoBtn = new Button(Globalization.getString("ServiceChallenge.37"),null,90);
         this._btnsArr.push(this._updateFightInfoBtn);
         this._updateFightInfoBtn.setToolTip(Globalization.getString("ServiceChallenge.38"));
         this._worshipBtn = new Button(Globalization.getString("ServiceChallenge.39"),null,90);
         this._btnsArr.push(this._worshipBtn);
         this._worshipBtn.setToolTip(Globalization.getString("ServiceChallenge.76"));
         this._createBtn = new Button(Globalization.getString("ActiTeamChallenge.1"),null,90);
         this._btnsArr.push(this._createBtn);
         this._dissolveBtn = new Button(Globalization.getString("ActiTeamChallenge.2"),null,90);
         this._btnsArr.push(this._dissolveBtn);
         this._joinActivityBtn = new Button(Globalization.getString("activity.10"),null,90);
         this._btnsArr.push(this._joinActivityBtn);
         this._joinActivityBtn.setToolTip(Globalization.getString("ServiceChallenge.77"));
         this._halo = AssetManager.getMc("HaloTips");
         this._halo.gotoAndStop(1);
         this._halo.mouseChildren = false;
         this._halo.mouseEnabled = false;
         this._btnsArr.push(this._halo);
         this.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc5_:int = 0;
         var _loc3_:int = int(MainData.getInstance().teamChallengeData.id);
         var _loc4_:String = TeamChallengeState.getCurWholeProgressState(_loc3_);
         switch(param1.target)
         {
            case this._ruleBtn:
               openModule(ModuleName.TEAM_CHALLENGE_RULE_WINDOW,true,null,false,true);
               break;
            case this._worshipBtn:
               GameScene.enterScene(GameScene.MODULE_CROSSTEAMWORSHIPWINDOW);
               break;
            case this._createBtn:
               _loc5_ = int(MainData.getInstance().groupData.roleModle.level);
               if(_loc5_ < this._createLv)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ActiTeamChallenge.4"),this._createLv),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc4_ != TeamChallengeState.STATE_SIGN)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ActiTeamChallenge.14"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  this.showActivityBtn(_loc3_);
                  return;
               }
               openModule(ModuleName.CROSS_SERVER_TEAMCOMP_MODULE);
               break;
            case this._dissolveBtn:
               if(!MainData.getInstance().teamChallengeData.isJoin)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ActiTeamChallenge.9"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc4_ != TeamChallengeState.STATE_SIGN)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ActiTeamChallenge.15"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  this.showActivityBtn(_loc3_);
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_CHALLENGE_DISMISS);
               break;
            case this._joinActivityBtn:
               if(_loc4_ == TeamChallengeState.STATE_PROMOTION)
               {
                  GameScene.enterScene(GameScene.TEAM_CHALLENGE_SCENCE_WINDOW);
                  return;
               }
               GameScene.enterScene(GameScene.TEAM_CONQUEST_WINDOW);
               break;
            case this._updateFightInfoBtn:
               if(!MainData.getInstance().teamChallengeData.isJoin)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ActiTeamChallenge.3"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               openModule(ModuleName.CROSS_SERVER_DEPLOYCOMP_MODULE);
         }
      }
      
      private function setBtnStatus(param1:Boolean, param2:Button, param3:Number, param4:Boolean) : void
      {
         if(param1)
         {
            param2.enabled = true;
            param2.x = param3;
            this.addChild(param2);
         }
         else
         {
            param2.enabled = false;
            if(param4)
            {
               param2.x = param3;
               this.addChild(param2);
            }
            else
            {
               param2.parent && param2.parent.removeChild(param2);
            }
         }
         if(param2 == this._updateFightInfoBtn)
         {
            this.addChild(this._halo);
            this._halo.gotoAndPlay(1);
            this._halo.x = this._updateFightInfoBtn.x;
         }
      }
      
      private function showActivityBtn(param1:int) : void
      {
         var curXml:XML = null;
         var curState:String = null;
         var periodId:int = param1;
         curXml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         if(!curXml)
         {
            return;
         }
         this._createLv = int(curXml.@level);
         curState = TeamChallengeState.getCurWholeProgressState(periodId);
         if(curState == TeamChallengeState.STATE_UNSTART)
         {
            this.setBtnStatus(false,this._createBtn,this._ruleBtn.x + this._ruleBtn.width,true);
            return;
         }
         if(curState == TeamChallengeState.STATE_SIGN)
         {
            if(MainData.getInstance().teamChallengeData.isJoin)
            {
               this.setBtnStatus(true,this._dissolveBtn,this._ruleBtn.x + this._ruleBtn.width,true);
               this.setBtnStatus(true,this._updateFightInfoBtn,this._dissolveBtn.x + this._dissolveBtn.width,true);
            }
            else
            {
               this.setBtnStatus(true,this._createBtn,this._ruleBtn.x + this._ruleBtn.width,true);
               this._createBtn.setToolTip(StringUtil.substitute(Globalization.getString("ActiTeamChallenge.5"),this._createLv));
            }
            return;
         }
         if(curState == TeamChallengeState.STATE_SIGN_BETWEEN_SELECT || curState == TeamChallengeState.STATE_SELECT)
         {
            this.setBtnStatus(true,this._joinActivityBtn,this._ruleBtn.x + this._ruleBtn.width,true);
            this._joinActivityBtn.setToolTip(Globalization.getString("ActiTeamChallenge.8"));
            return;
         }
         if(curState == TeamChallengeState.STATE_PROMOTION)
         {
            this.setBtnStatus(true,this._joinActivityBtn,this._ruleBtn.x + this._ruleBtn.width,true);
            this._joinActivityBtn.setToolTip(Globalization.getString("ServiceChallenge.77"));
            return;
         }
      }
      
      private function showChampionBtn(param1:int) : void
      {
         var isInserverList:Boolean = false;
         var xml:XML = null;
         var serverIds:Array = null;
         var serverLen:int = 0;
         var s:int = 0;
         var myServerId:int = 0;
         var periodId:int = param1;
         xml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         if(xml == null)
         {
            isInserverList = false;
         }
         else
         {
            serverIds = xml.@serverId == "" ? [] : xml.@serverId.split(",");
            serverLen = int(serverIds.length);
            s = 0;
            while(s < serverLen)
            {
               serverIds[s] = int(serverIds[s]);
               s++;
            }
            myServerId = Config.serverID ? int(Config.serverID.replace("game","")) : 0;
            if(serverLen == 0 || serverIds.indexOf(myServerId) != -1)
            {
               isInserverList = true;
            }
            else
            {
               isInserverList = false;
            }
         }
         if(isInserverList)
         {
            this.addChild(this._worshipBtn);
            this._ruleBtn.x = this._worshipBtn.x + this._worshipBtn.width;
         }
         else
         {
            this._ruleBtn.x = 0;
         }
      }
      
      public function updateBtns(param1:int) : void
      {
         var xml:XML = null;
         var overTimeStr:String = null;
         var overTimeStr2:String = null;
         var curPeriodOverTime:Number = NaN;
         var curTime:Number = NaN;
         var periodId:int = param1;
         this.removeBtns();
         xml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         if(xml == null)
         {
            return;
         }
         overTimeStr = xml.@promoted_time.split(",")[3];
         overTimeStr2 = overTimeStr.split("|")[1];
         curPeriodOverTime = Number(ServiceChallengeState.parseStringToTime(overTimeStr2).time);
         curTime = Number(TimeManager.getInstance().getTime());
         if(curTime > curPeriodOverTime)
         {
            this.showChampionBtn(periodId);
         }
         this.showActivityBtn(periodId);
      }
      
      public function removeBtns() : void
      {
         var _loc1_:int = int(this._btnsArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this._btnsArr[_loc2_].parent && this._btnsArr[_loc2_].parent.removeChild(this._btnsArr[_loc2_]);
            if(this._btnsArr[_loc2_] == this._halo)
            {
               this._btnsArr[_loc2_].gotoAndStop(1);
            }
            _loc2_++;
         }
      }
   }
}


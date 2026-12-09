package activity.view.mc.guildBattle
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.serviceChallenge.GuildChallengeState;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class GuildBattleBtns extends Sprite
   {
      
      private var _ruleBtn:Button;
      
      private var _worshipBtn:Button;
      
      private var _viewGainBtn:Button;
      
      private var _applyBtn:Button;
      
      private var _joinActivityBtn:Button;
      
      private var _battleMemberBtn:Button;
      
      private var _btnsArr:Array = [];
      
      private var _halo:MovieClip;
      
      public function GuildBattleBtns()
      {
         super();
         this._ruleBtn = new Button(Globalization.getString("ServiceChallenge.36"),null,90);
         this.addChild(this._ruleBtn);
         this._ruleBtn.setToolTip(Globalization.getString("ServiceChallenge.74"));
         this._worshipBtn = new Button(Globalization.getString("ServiceChallenge.39"),null,90);
         this._btnsArr.push(this._worshipBtn);
         this._worshipBtn.setToolTip(Globalization.getString("ServiceChallenge.76"));
         this._applyBtn = new Button(Globalization.getString("ServiceChallenge.41"),null,90);
         this._btnsArr.push(this._applyBtn);
         this._viewGainBtn = new Button(Globalization.getString("ServiceChallenge.42"),null,90);
         this._btnsArr.push(this._viewGainBtn);
         this._viewGainBtn.setToolTip(Globalization.getString("ServiceChallenge.78"));
         this._joinActivityBtn = new Button(Globalization.getString("activity.10"),null,90);
         this._btnsArr.push(this._joinActivityBtn);
         this._joinActivityBtn.setToolTip(Globalization.getString("ServiceChallenge.77"));
         this._battleMemberBtn = new Button(Globalization.getString("guildChallenge.2"),null,90);
         this._btnsArr.push(this._battleMemberBtn);
         this._battleMemberBtn.setToolTip(Globalization.getString("guildChallenge.3"));
         this._halo = AssetManager.getMc("HaloTips");
         this._halo.gotoAndStop(1);
         this._halo.mouseChildren = false;
         this._halo.mouseEnabled = false;
         this._btnsArr.push(this._halo);
         this.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var periodId:int = 0;
         var xml:XML = null;
         var curState:String = null;
         var proxy:ActivityGuildProxy = null;
         var applyLv:int = 0;
         var guildMembers:int = 0;
         var guildGroupRank:int = 0;
         var signTime:Number = NaN;
         var curTime:Number = NaN;
         var event:MouseEvent = param1;
         periodId = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         curState = GuildChallengeState.getCurWholeProgressState(periodId);
         switch(event.target)
         {
            case this._ruleBtn:
               openModule(ModuleName.MODULE_CHALLENGEGUILD,true,null,true,true);
               break;
            case this._worshipBtn:
               GameScene.enterScene(GameScene.MODULE_GUILDWORSHIPWINDOW);
               break;
            case this._applyBtn:
               if(MainData.getInstance().userData.guild_id == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("guildChallenge.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               proxy = AppFacade.instance.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
               if(!proxy.guildInfoIsBack)
               {
                  return;
               }
               applyLv = int(xml.@needLv);
               guildMembers = int(xml.@needGuildMembers);
               guildGroupRank = int(xml.@needGroupRank);
               if(!proxy.isPresent && !proxy.isDeputyPresent)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("guildChallenge.7"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(proxy.myGuildLevel < applyLv)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("guildChallenge.4"),applyLv),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(proxy.myGuildMembers < guildMembers)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("guildChallenge.5"),guildMembers),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(proxy.myGuildGroupRank > guildGroupRank)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("guildChallenge.6"),guildGroupRank),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_GUILDCHALLENGE_APPLY);
               break;
            case this._viewGainBtn:
               if(!MainData.getInstance().guildChallengeData.isSigned)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ServiceChallenge.45"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               openModule(ModuleName.MODULE_CHALLENGEGAINS,true,null,true,true);
               break;
            case this._joinActivityBtn:
               if(curState == GuildChallengeState.STATE_SELECT)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("guildChallenge.32"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
               }
               else
               {
                  GameScene.enterScene(GameScene.SERVICE_GUILDWAR,periodId);
               }
               break;
            case this._battleMemberBtn:
               signTime = Number(MainData.getInstance().guildChallengeData.sign_time);
               curTime = Number(TimeManager.getInstance().getTime());
               if(curTime - signTime < 300000)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("guildChallenge.45"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(curState == GuildChallengeState.STATE_SELECT)
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETGUILDWARINFO,MainData.getInstance().userData.guild_id);
               }
               else
               {
                  openModule(ModuleName.MODULE_GUILD_BATTLE_MEMEBER,true,true,true,true);
               }
         }
      }
      
      private function setBtnStatus(param1:Boolean, param2:Button, param3:String, param4:Number, param5:Boolean) : void
      {
         if(param1)
         {
            param2.enabled = true;
            param2.x = param4;
            this.addChild(param2);
         }
         else
         {
            param2.enabled = false;
            if(param5)
            {
               param2.x = param4;
               this.addChild(param2);
            }
            else
            {
               param2.parent && param2.parent.removeChild(param2);
            }
         }
         param2.text = param3;
         if(param2 == this._battleMemberBtn)
         {
            this.addChild(this._halo);
            this._halo.gotoAndPlay(1);
            this._halo.x = this._battleMemberBtn.x;
         }
      }
      
      private function showBtns(param1:int) : void
      {
         var curXml:XML = null;
         var curState:String = null;
         var proxy:CommonProxy = null;
         var maxLoseNum:int = 0;
         var periodId:int = param1;
         curXml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         if(!curXml)
         {
            return;
         }
         curState = GuildChallengeState.getCurWholeProgressState(periodId);
         if(curState == GuildChallengeState.STATE_UNSTART)
         {
            this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.41"),this._ruleBtn.x + this._ruleBtn.width,true);
            return;
         }
         if(curState == GuildChallengeState.STATE_SIGN || curState == GuildChallengeState.STATE_SIGN_BETWEEN_SELECT)
         {
            if(MainData.getInstance().guildChallengeData.isSigned)
            {
               this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.47"),this._ruleBtn.x + this._ruleBtn.width,true);
               this.setBtnStatus(true,this._battleMemberBtn,this._battleMemberBtn.text,this._applyBtn.x + this._applyBtn.width,true);
            }
            else if(curState == GuildChallengeState.STATE_SIGN)
            {
               this.setBtnStatus(true,this._applyBtn,Globalization.getString("ServiceChallenge.41"),this._ruleBtn.x + this._ruleBtn.width,true);
            }
            else
            {
               this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.48"),this._ruleBtn.x + this._ruleBtn.width,true);
            }
            return;
         }
         if(curState == GuildChallengeState.STATE_SELECT)
         {
            if(MainData.getInstance().guildChallengeData.isSigned)
            {
               this.setBtnStatus(true,this._viewGainBtn,this._viewGainBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
               proxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
               maxLoseNum = int(curXml.@last_loseNum);
               if(proxy.guildWarData.lose_times < maxLoseNum)
               {
                  this.setBtnStatus(true,this._battleMemberBtn,this._battleMemberBtn.text,this._viewGainBtn.x + this._viewGainBtn.width,true);
               }
            }
            else
            {
               this.setBtnStatus(true,this._joinActivityBtn,this._joinActivityBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
            }
            return;
         }
         if(curState == GuildChallengeState.STATE_PROMOTION)
         {
            this.setBtnStatus(true,this._joinActivityBtn,this._joinActivityBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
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
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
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
         var preId:int = 0;
         var periodId:int = param1;
         this.removeBtns();
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         if(xml == null)
         {
            return;
         }
         overTimeStr = xml.@promoted_time.split(",")[4];
         overTimeStr2 = overTimeStr.split("|")[1];
         curPeriodOverTime = Number(ServiceChallengeState.parseStringToTime(overTimeStr2).time);
         curTime = Number(TimeManager.getInstance().getTime());
         preId = int(xml.@viewId);
         if(curTime > curPeriodOverTime)
         {
            this.showChampionBtn(periodId);
         }
         this.showBtns(periodId);
      }
      
      public function updateApplyBtnState() : void
      {
         this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.47"),this._ruleBtn.x + this._ruleBtn.width,true);
         this.setBtnStatus(true,this._battleMemberBtn,this._battleMemberBtn.text,this._applyBtn.x + this._applyBtn.width,true);
      }
      
      public function updateBattleMemberBtn() : void
      {
         var periodId:int = 0;
         var curXml:XML = null;
         var proxy:CommonProxy = null;
         var maxLoseNum:int = 0;
         periodId = int(MainData.getInstance().guildChallengeData.id);
         curXml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         proxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         maxLoseNum = int(curXml.@last_loseNum);
         if(proxy.guildWarData.lose_times < maxLoseNum)
         {
            openModule(ModuleName.MODULE_GUILD_BATTLE_MEMEBER,true,true,true,true);
         }
         else
         {
            this._halo.stop();
            this._halo.parent && this._halo.parent.removeChild(this._halo);
            this._battleMemberBtn.parent && this._battleMemberBtn.parent.removeChild(this._battleMemberBtn);
         }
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


package activity.view.mc.strideBattle
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class StrideBattleBtns extends Sprite
   {
      
      private var _ruleBtn:Button;
      
      private var _updateFightInfoBtn:Button;
      
      private var _worshipBtn:Button;
      
      private var _viewMyGainBtn:Button;
      
      private var _viewGainBtn:Button;
      
      private var _applyBtn:Button;
      
      private var _joinActivityBtn:Button;
      
      private var _btnsArr:Array = [];
      
      private var _applyLv:int = 0;
      
      private var _halo:MovieClip;
      
      public var getPrize:Function;
      
      public function StrideBattleBtns()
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
         this._applyBtn = new Button(Globalization.getString("ServiceChallenge.41"),null,90);
         this._btnsArr.push(this._applyBtn);
         this._viewMyGainBtn = new Button(Globalization.getString("ServiceChallenge.86"),null,90);
         this._btnsArr.push(this._viewMyGainBtn);
         this._viewMyGainBtn.setToolTip(Globalization.getString("ServiceChallenge.85"));
         this._viewGainBtn = new Button(Globalization.getString("ServiceChallenge.42"),null,90);
         this._btnsArr.push(this._viewGainBtn);
         this._viewGainBtn.setToolTip(Globalization.getString("ServiceChallenge.78"));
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
         var param:ModuleParams = null;
         var periodId:int = 0;
         var xml:XML = null;
         var curState:String = null;
         var userLv:int = 0;
         var event:MouseEvent = param1;
         var openModule:Function = function():void
         {
            if(param == null)
            {
               return;
            }
            param.isCenter = true;
            param.isModel = true;
            if(param)
            {
               if(PopUpCenter.containsWin(param.moduleName))
               {
                  param.action = ModuleParams.act_Close;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,param);
            }
         };
         periodId = int(MainData.getInstance().serviceChallengeData.id);
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         curState = ServiceChallengeState.getCurWholeProgressState(periodId);
         switch(event.target)
         {
            case this._ruleBtn:
               param = new ModuleParams(ModuleName.MODULE_MATCHRULE,ModuleParams.act_Open);
               openModule();
               break;
            case this._worshipBtn:
               GameScene.enterScene(GameScene.SERVICE_CHALLENGE_WORSHIP);
               break;
            case this._applyBtn:
               userLv = int(MainData.getInstance().groupData.roleModle.level);
               if(userLv < this._applyLv)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ServiceChallenge.44"),this._applyLv),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_SERVICECHALLENGE_APPLY);
               break;
            case this._viewMyGainBtn:
               if(!MainData.getInstance().serviceChallengeData.isSigned)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ServiceChallenge.45"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(curState == ServiceChallengeState.STATE_SELECT_INNER)
               {
                  param = new ModuleParams(ModuleName.MODULE_MATCHMASS,ModuleParams.act_Open);
               }
               else if(curState == ServiceChallengeState.STATE_STRIDE_SELECT)
               {
                  param = new ModuleParams(ModuleName.MODULE_MATCHMYGAIN,ModuleParams.act_Open);
               }
               openModule();
               break;
            case this._joinActivityBtn:
            case this._viewGainBtn:
               GameScene.enterScene(GameScene.SERVICE_CHALLENGE,periodId);
               break;
            case this._updateFightInfoBtn:
               if(!MainData.getInstance().serviceChallengeData.isSigned)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ServiceChallenge.46"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_SERVICECHALLENGE_UPDATEUSERFIGHTINFO);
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
         curXml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(!curXml)
         {
            return;
         }
         this._applyLv = int(curXml.@needLv);
         curState = ServiceChallengeState.getCurWholeProgressState(periodId);
         if(curState == ServiceChallengeState.STATE_UNSTART)
         {
            this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.41"),this._ruleBtn.x + this._ruleBtn.width,true);
            return;
         }
         if(curState == ServiceChallengeState.STATE_SIGN)
         {
            if(MainData.getInstance().serviceChallengeData.isSigned)
            {
               this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.47"),this._ruleBtn.x + this._ruleBtn.width,true);
               this.setBtnStatus(true,this._updateFightInfoBtn,this._updateFightInfoBtn.text,this._applyBtn.x + this._applyBtn.width,true);
               return;
            }
            this.setBtnStatus(true,this._applyBtn,Globalization.getString("ServiceChallenge.41"),this._ruleBtn.x + this._ruleBtn.width,true);
            this._applyBtn.setToolTip(StringUtil.substitute(Globalization.getString("ServiceChallenge.73"),this._applyLv));
            return;
         }
         if(curState == ServiceChallengeState.STATE_SIGN_BETWEEN_SELECT)
         {
            if(MainData.getInstance().serviceChallengeData.isSigned)
            {
               this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.47"),this._ruleBtn.x + this._ruleBtn.width,true);
               this.setBtnStatus(true,this._updateFightInfoBtn,this._updateFightInfoBtn.text,this._applyBtn.x + this._applyBtn.width,true);
            }
            else
            {
               this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.48"),this._ruleBtn.x + this._ruleBtn.width,true);
            }
            return;
         }
         if(curState == ServiceChallengeState.STATE_SELECT_INNER)
         {
            this.setBtnStatus(true,this._viewMyGainBtn,this._viewMyGainBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
            if(MainData.getInstance().serviceChallengeData.isSigned)
            {
               this.setBtnStatus(true,this._updateFightInfoBtn,this._updateFightInfoBtn.text,this._viewMyGainBtn.x + this._viewMyGainBtn.width,true);
            }
            return;
         }
         if(curState == ServiceChallengeState.STATE_PROMOTION_INNER)
         {
            this.setBtnStatus(true,this._joinActivityBtn,this._joinActivityBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
            return;
         }
         if(curState == ServiceChallengeState.STATE_INNEROVER_BETWEEN_STRIDE)
         {
            this.setBtnStatus(true,this._viewGainBtn,this._viewGainBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
            if(MainData.getInstance().serviceChallengeData.isSigned)
            {
               this.setBtnStatus(true,this._updateFightInfoBtn,this._updateFightInfoBtn.text,this._viewGainBtn.x + this._viewGainBtn.width,true);
            }
            return;
         }
         if(curState == ServiceChallengeState.STATE_STRIDE_SELECT)
         {
            this.setBtnStatus(true,this._viewMyGainBtn,this._viewMyGainBtn.text,this._ruleBtn.x + this._ruleBtn.width,true);
            if(MainData.getInstance().serviceChallengeData.isSigned)
            {
               this.setBtnStatus(true,this._updateFightInfoBtn,this._updateFightInfoBtn.text,this._viewMyGainBtn.x + this._viewMyGainBtn.width,true);
            }
            return;
         }
         if(curState == ServiceChallengeState.STATE_PROMOTION_STRIDE)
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
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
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
      
      public function updateApplyBtnState() : void
      {
         this.setBtnStatus(false,this._applyBtn,Globalization.getString("ServiceChallenge.47"),this._ruleBtn.x + this._ruleBtn.width,true);
         this.setBtnStatus(true,this._updateFightInfoBtn,this._updateFightInfoBtn.text,this._applyBtn.x + this._applyBtn.width,true);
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
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(xml == null)
         {
            return;
         }
         overTimeStr = xml.@last_time.split(",")[5];
         overTimeStr2 = overTimeStr.split("|")[1];
         curPeriodOverTime = Number(ServiceChallengeState.parseStringToTime(overTimeStr2).time);
         curTime = Number(TimeManager.getInstance().getTime());
         preId = int(xml.@viewId);
         if(curTime > curPeriodOverTime)
         {
            this.showChampionBtn(periodId);
         }
         else
         {
            this.showChampionBtn(preId);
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


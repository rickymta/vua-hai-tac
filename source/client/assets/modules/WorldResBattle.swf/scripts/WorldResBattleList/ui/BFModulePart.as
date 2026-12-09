package WorldResBattleList.ui
{
   import WorldResBattleList.events.BattleFieldEvent;
   import WorldResBattleList.mediator.BFMediator;
   import WorldResBattleList.proxy.BFForceModel;
   import WorldResBattleList.proxy.BFMemberModel;
   import WorldResBattleList.proxy.BFModel;
   import WorldResBattleList.proxy.WRBLProxy;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.worldRes.WorldResConfigManager;
   import game.xmlParsers.worldRes.WorldResTimeTool;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   import util.time.TimeManager;
   
   public class BFModulePart extends UISprite implements IModulePart
   {
      
      public var ui:BFUI = null;
      
      public var showHander:Function = null;
      
      public const INSPIRE_COUNTTIME:uint = 10000;
      
      private const CHALLENGE_COUNTTIME:uint = 25000;
      
      private var realTimer:RealTimer = null;
      
      private var inspireRealTimer:RealTimer = null;
      
      public var challengeRealTimer:RealTimer = null;
      
      public var isVoted:Boolean = false;
      
      private var residueTimeObj:Object = new Object();
      
      public var isChallengeCDing:Boolean = false;
      
      public var resId:int = 0;
      
      private const PN:String = "[{0}/50]";
      
      private var isAllChallengeOver:Boolean = false;
      
      public function BFModulePart()
      {
         super();
         this.ui = new BFUI();
         this.isLive = false;
         this.ui.btnGoldOpenFlag.addEventListener(MouseEvent.CLICK,this.onGoldOpenFlagClickHandler);
         this.ui.btnGoldInspire.addEventListener(MouseEvent.CLICK,this.onBtnGoldInspireClickHanle);
         this.ui.btnExperienceInspire.addEventListener(MouseEvent.CLICK,this.onBtnExperienceInspireClickHanle);
         this.ui.btnExperienceInspire.addEventListener(MouseEvent.MOUSE_OVER,this.onBtnExperienceInspireMouseOver);
         this.ui.btnJoinChallenge.addEventListener(MouseEvent.CLICK,this.onBtnJoinChallengeClick);
         this.ui.btnViewChallengeDetail.addEventListener(MouseEvent.CLICK,this.onViewChallengeDetailClick);
         this.ui.btnLeftEgg.addEventListener(MouseEvent.CLICK,this.onAEClick);
         this.ui.btnLeftFlower.addEventListener(MouseEvent.CLICK,this.onAFClick);
         this.ui.btnRightEgg.addEventListener(MouseEvent.CLICK,this.onDEClick);
         this.ui.btnRightFlower.addEventListener(MouseEvent.CLICK,this.onDFClick);
         var _loc1_:uint = uint(WorldResTimeTool.instance.getTimePart(this.residueTimeObj));
         this.realTimer = new RealTimer(this.residueTimeObj.value,this.getChallengeTimeSteps(this.residueTimeObj.value));
         this.realTimer.addEventListener(RealTimerEvent.RealTimer,this.onRealTimer);
         this.realTimer.addEventListener(RealTimerEvent.StepTimeup,this.onStepTimeup);
         this.realTimer.addEventListener(RealTimerEvent.Complete,this.onRealTimerComplete);
         this.realTimer.start();
         this.inspireRealTimer = new RealTimer(this.INSPIRE_COUNTTIME);
         this.inspireRealTimer.addEventListener(RealTimerEvent.RealTimer,this.onInspireRealTimer);
         this.inspireRealTimer.addEventListener(RealTimerEvent.Complete,this.onInspireRealTimerComplete);
         this.ui.btnExit.addEventListener(MouseEvent.CLICK,this.onBtnExitClick);
         this.ui.btnPartner.addEventListener(MouseEvent.CLICK,this.onBtnPartnerClick);
         this.ui.btnFormation.addEventListener(MouseEvent.CLICK,this.onBtnFormationClick);
         addChild(this.ui);
         this.x = 0;
         this.y = 0;
         AppFacade.instance.registerMediator(new BFMediator(this));
      }
      
      private function onBtnExperienceInspireMouseOver(param1:MouseEvent) : void
      {
         this.ui.btnExperienceInspire.setToolTip(StringUtil.substitute(Globalization.getString("worldResBattle.17"),WorldResConfigManager.inspireCostExperience * MainData.getInstance().groupData.roleModle.level));
      }
      
      private function onViewChallengeDetailClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.40")});
      }
      
      private function onBtnFormationClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = true;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function onBtnPartnerClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = true;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function onBtnExitClick(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.LEAVE));
      }
      
      private function onRealTimerComplete(param1:RealTimerEvent) : void
      {
         this.realTimer.stop();
      }
      
      private function onAFClick(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.VOTE_ATTACK,-1,true));
      }
      
      private function onAEClick(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.VOTE_ATTACK,-1,false));
      }
      
      private function onDFClick(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.VOTE_DEFEND,-1,true));
      }
      
      private function onDEClick(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.VOTE_DEFEND,-1,false));
      }
      
      private function onBtnJoinChallengeClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.40")});
      }
      
      private function onChallengeRealTimerComplete(param1:RealTimerEvent) : void
      {
         this.isChallengeCDing = false;
      }
      
      private function getChallengeTimeSteps(param1:int) : Array
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:Array = null;
         var _loc6_:uint = 0;
         var _loc2_:int = param1 - (WorldResTimeTool.instance.battleTime - WorldResTimeTool.instance.challengeTimes * WorldResTimeTool.instance.challengeTimeSpan);
         if(_loc2_ > 0)
         {
            _loc3_ = 0;
            _loc4_ = (_loc2_ / WorldResTimeTool.instance.challengeTimeSpan >> 0) + 1;
            _loc3_ = _loc2_ % WorldResTimeTool.instance.challengeTimeSpan;
            _loc5_ = new Array();
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc5_.push(_loc3_ + _loc6_ * WorldResTimeTool.instance.challengeTimeSpan);
               _loc6_++;
            }
            return _loc5_;
         }
         return null;
      }
      
      public function show(param1:Object) : void
      {
         this.resId = int(param1);
         this.showHander(param1);
      }
      
      public function close() : void
      {
         if(this.realTimer == null)
         {
            return;
         }
         this.realTimer.removeEventListener(RealTimerEvent.RealTimer,this.onRealTimer);
         this.realTimer.removeEventListener(RealTimerEvent.StepTimeup,this.onStepTimeup);
         this.inspireRealTimer.removeEventListener(RealTimerEvent.RealTimer,this.onInspireRealTimer);
         this.inspireRealTimer.removeEventListener(RealTimerEvent.Complete,this.onInspireRealTimerComplete);
         this.realTimer.reset();
         this.realTimer = null;
         this.inspireRealTimer.reset();
         this.inspireRealTimer = null;
      }
      
      private function checkInspireCDOver(param1:Number) : void
      {
         var _loc2_:Number = this.INSPIRE_COUNTTIME - (TimeManager.getInstance().getTime() - param1 * 1000);
         if(_loc2_ > 0)
         {
            this.startInspire(_loc2_);
         }
      }
      
      public function setContent(param1:BFModel) : void
      {
         this.checkInspireCDOver(param1.lastInspireTime);
         this.ui.guildLevelLeft = param1.attackForce.guildLv;
         this.ui.lblLeftGuildName.text = param1.attackForce.guildName;
         this.ui.lblLeftPeopleNum.text = StringUtil.substitute(this.PN,param1.attackForce.members.length.toString());
         this.ui.guildLevelRight = param1.defendForce.guildLv;
         this.ui.lblRightGuildName.text = param1.defendForce.guildName;
         this.ui.lblRightPeopleNum.text = StringUtil.substitute(this.PN,param1.defendForce.members.length.toString());
         this.setFlagsInfo(param1);
         this.ui.lblLeftFlower.text = param1.attackForce.flower.toString();
         this.ui.lblLeftEgg.text = param1.attackForce.egg.toString();
         this.ui.lblRightFlower.text = param1.defendForce.flower.toString();
         this.ui.lblRightEgg.text = param1.defendForce.egg.toString();
         this.setLeftBoatsContent(param1.attackForce.members);
         this.setRightBoatsContent(param1.defendForce.members);
         this.setADLevelMyself(param1);
         this.setSingleADDInfo(param1);
      }
      
      public function setVoteInfo(param1:BFModel) : void
      {
         this.ui.lblLeftFlower.text = param1.attackForce.flower.toString();
         this.ui.lblLeftEgg.text = param1.attackForce.egg.toString();
         this.ui.lblRightFlower.text = param1.defendForce.flower.toString();
         this.ui.lblRightEgg.text = param1.defendForce.egg.toString();
      }
      
      public function setSingleADDInfo(param1:BFModel) : void
      {
      }
      
      public function setFlagsInfo(param1:BFModel) : void
      {
         var _loc2_:int = 0;
         this.ui.hideAllFlagBgLight();
         for each(_loc2_ in param1.flags)
         {
            if(this.ui.flagMarkMap[_loc2_])
            {
               this.ui.flagMarkMap[_loc2_].filters = null;
            }
         }
         this.ui.btnGoldOpenFlag.enabled = true;
         if(param1.flags.length == 4)
         {
            this.ui.btnGoldOpenFlag.enabled = false;
         }
      }
      
      public function setADLevelMyself(param1:BFModel) : void
      {
         var _loc2_:BFForceModel = null;
         this.ui.lblAt.text = param1.attackLevel.toString();
         this.ui.lblDt.text = param1.defendLevel.toString();
         if(param1.isMyForceIsAttacker)
         {
            _loc2_ = param1.attackForce;
         }
         else
         {
            _loc2_ = param1.defendForce;
         }
         this.ui.lblAtAdd.text = "+" + _loc2_.challengeWinTimes;
         this.ui.lblDtAdd.text = this.ui.lblAtAdd.text;
         this.ui.arrowbossContainer.setToolTip(StringUtil.substitute(Globalization.getString("worldResBattle.20"),this.ui.lblAt.text));
         this.ui.battleFieldShieldContainer.setToolTip(StringUtil.substitute(Globalization.getString("worldResBattle.21"),this.ui.lblDt.text));
      }
      
      public function startInspireRealTimer() : void
      {
         this.ui.lblInspireCd.visible = true;
         this.inspireRealTimer.start();
      }
      
      private function onBtnGoldInspireClickHanle(param1:MouseEvent) : void
      {
         this.ui.btnGoldInspire.enabled = this.ui.btnExperienceInspire.enabled = false;
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.INSPIRE_GOLD));
      }
      
      private function onGoldOpenFlagClickHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.GOLDOPENFLAG));
      }
      
      public function startInspire(param1:int) : void
      {
         this.ui.btnGoldInspire.enabled = this.ui.btnExperienceInspire.enabled = false;
         this.ui.lblInspireCd.visible = this.ui.lblInspireCdTime.visible = true;
         this.inspireRealTimer.totalTime = param1;
         this.inspireRealTimer.start();
      }
      
      private function onBtnExperienceInspireClickHanle(param1:MouseEvent) : void
      {
         this.ui.btnGoldInspire.enabled = this.ui.btnExperienceInspire.enabled = false;
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.INSPIRE_EXPERIENCE));
      }
      
      private function onRealTimer(param1:RealTimerEvent) : void
      {
         this.ui.lblBattleCountDown.text = DateTime.getYYMMSSText(this.realTimer.residueTime);
         this.ui.lblChallengeCountDown.text = DateTime.getYYMMSSText(this.realTimer.residueTimeForStep);
      }
      
      private function onStepTimeup(param1:RealTimerEvent) : void
      {
         this.ui.lblLeftEgg.text = this.ui.lblLeftFlower.text = this.ui.lblRightEgg.text = this.ui.lblRightFlower.text = "0";
         var _loc2_:WRBLProxy = AppFacade.instance.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         _loc2_.bfModel.attackForce.flower = _loc2_.bfModel.defendForce.flower = _loc2_.bfModel.attackForce.egg = _loc2_.bfModel.defendForce.egg = 0;
         this.isVoted = false;
      }
      
      private function onInspireRealTimer(param1:RealTimerEvent) : void
      {
         this.ui.lblInspireCdTime.text = DateTime.getYYMMSSText(this.inspireRealTimer.residueTime);
      }
      
      private function onInspireRealTimerComplete(param1:RealTimerEvent) : void
      {
         this.ui.btnGoldInspire.enabled = this.ui.btnExperienceInspire.enabled = true;
         this.ui.lblInspireCd.visible = this.ui.lblInspireCdTime.visible = false;
         this.inspireRealTimer.reset();
      }
      
      public function setRightBoatsContent(param1:Vector.<BFMemberModel>) : void
      {
         var _loc4_:BFMemberModel = null;
         this.hideAllRightBoats();
         var _loc2_:uint = 0;
         var _loc3_:CtrlRightBoat = null;
         for each(_loc4_ in param1)
         {
            _loc3_ = this.ui.ctrlRightBoats[this.ui.boatPutOrder[_loc2_]];
            _loc3_.lblA.text = _loc4_.attackLevel.toString();
            _loc3_.lblD.text = _loc4_.defendLevel.toString();
            _loc3_.showBoatByBoatType(_loc4_.boatType);
            _loc3_.lblName.setText(_loc4_.uname,54);
            _loc3_.visible = true;
            _loc2_++;
         }
         this.ui.lblRightPeopleNum.text = StringUtil.substitute(this.PN,param1.length.toString());
      }
      
      private function hideAllRightBoats() : void
      {
         var _loc1_:uint = this.ui.ctrlRightBoats.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            this.ui.ctrlRightBoats[_loc2_].visible = false;
            _loc2_++;
         }
      }
      
      public function setLeftBoatsContent(param1:Vector.<BFMemberModel>) : void
      {
         var _loc4_:BFMemberModel = null;
         this.hideAllLeftBoats();
         var _loc2_:uint = 0;
         var _loc3_:CtrlLeftBoat = null;
         for each(_loc4_ in param1)
         {
            _loc3_ = this.ui.ctrlLeftBoats[this.ui.boatPutOrder[_loc2_]];
            _loc3_.lblA.text = _loc4_.attackLevel.toString();
            _loc3_.lblD.text = _loc4_.defendLevel.toString();
            _loc3_.showBoatByBoatType(_loc4_.boatType);
            _loc3_.lblName.setText(_loc4_.uname,54);
            _loc3_.visible = true;
            _loc2_++;
         }
         this.ui.lblLeftPeopleNum.text = StringUtil.substitute(this.PN,param1.length.toString());
      }
      
      private function hideAllLeftBoats() : void
      {
         var _loc1_:uint = this.ui.ctrlLeftBoats.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            this.ui.ctrlLeftBoats[_loc2_].visible = false;
            _loc2_++;
         }
      }
   }
}


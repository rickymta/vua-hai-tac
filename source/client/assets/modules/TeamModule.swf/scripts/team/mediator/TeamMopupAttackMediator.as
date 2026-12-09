package team.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import game.data.PirateMediator;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import game.xmlParsers.copy.TeamConfigManager;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.AlertWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import team.config.TeamMopupAttackConfig;
   import team.proxy.ActivityTeamChooserProxy;
   import team.ui.TeamMopupAttackWindow;
   import util.Globalization;
   
   public class TeamMopupAttackMediator extends PirateMediator
   {
      
      public static const NAME:String = "TeamMopupAttackMediator";
      
      private var _vc:TeamMopupAttackWindow;
      
      private var _copys:Array = [];
      
      private var copyIndex:int = 0;
      
      private var currentCount:int = 0;
      
      private var timerId:int = 0;
      
      private var proxy:ActivityTeamChooserProxy;
      
      private var addExpericne:int = 0;
      
      private var addExp:int = 0;
      
      private var attackCount:int = 0;
      
      private var attackWinCount:int = 0;
      
      private var attackLoseCount:int = 0;
      
      private var attackAllTime:int = 0;
      
      private var attackTimeTimerId:int;
      
      private const perBattleTime:int = 10;
      
      private var fighting:Boolean = false;
      
      public function TeamMopupAttackMediator(param1:TeamMopupAttackWindow = null)
      {
         super(NAME,param1);
         this.proxy = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         this._vc = param1;
         this._vc.beginBtn.addEventListener(MouseEvent.CLICK,this.onWinClose);
         this._vc.stopBtn.addEventListener(MouseEvent.CLICK,this.onWinClose);
         this._vc.showHander = this.showHander;
         this._vc.closeHander = this.closeHander;
         this._vc.onWinClose = this.onWinClose;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this._vc = null;
      }
      
      private function onWinClose(param1:Event = null) : void
      {
         if(!this.fighting)
         {
            this.onDoWinClose();
            return;
         }
         PopUpCenter.confirmWin(Globalization.getString("teamModule.74"),this.onDoWinClose,null,0,true);
      }
      
      private function onDoWinClose() : void
      {
         this._vc.doClose();
      }
      
      private function closeHander(param1:* = null) : void
      {
         this.onStop(null);
      }
      
      protected function onStop(param1:Event) : void
      {
         this.doEnd();
         this.clearTimer();
         this.stopUpdateAttackTime();
         this.attackAllTime = 0;
         this.doShowAttackTime();
      }
      
      private function showHander(param1:* = null) : void
      {
         this.initNotZeroArmy();
         this._vc.fighting.visible = false;
         this.fighting = false;
         this._vc.endFight.visible = false;
         this.resetAttackData();
         this.onBegin();
      }
      
      private function initNotZeroArmy(param1:int = 0) : Boolean
      {
         var _loc5_:* = undefined;
         var _loc2_:Boolean = false;
         var _loc3_:int = int(this.proxy.activityInfos.length);
         var _loc4_:int = param1;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this.proxy.activityInfos[_loc4_];
            if(_loc5_.hitTimes != 0)
            {
               _loc2_ = true;
               this.initOneArmy(_loc5_);
               break;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            this.initOneArmy(this.proxy.activityInfos[0]);
         }
         return _loc2_;
      }
      
      protected function onBegin() : void
      {
         var _loc5_:* = undefined;
         this.proxy = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         this.copyIndex = -1;
         this.currentCount = 0;
         this.resetAttackData();
         this.clearTimer();
         var _loc1_:int = -1;
         var _loc2_:int = 0;
         var _loc3_:int = int(this.proxy.activityInfos.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this.proxy.activityInfos[_loc4_];
            _loc1_ = _loc1_ == -1 && _loc5_.hitTimes != 0 ? _loc4_ : _loc1_;
            _loc2_ += _loc5_.hitTimes * TeamMopupAttackConfig.perBattleTime;
            _loc4_++;
         }
         if(_loc2_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.40")});
            return;
         }
         this.copyIndex = _loc1_;
         this.initNotZeroArmy();
         this.currentCount = this.proxy.activityInfos[this.copyIndex].hitTimes;
         this.timerId = setInterval(this.doTimer,TeamMopupAttackConfig.perBattleTime * 1000);
         this._vc.beginBtn.visible = false;
         this._vc.stopBtn.visible = true;
         this.attackAllTime = _loc2_;
         this.stopUpdateAttackTime();
         this.attackTimeTimerId = setInterval(this.showAttackTime,1000);
         this._vc.fighting.visible = true;
         this.fighting = true;
         this._vc.endFight.visible = false;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.GET_MOPUP_STATE,NoticeConst.TEAM_WAR_END_BY_MOPUP,NoticeConst.BLOOD_OVER,NoticeConst.MOP_ERR];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.GET_MOPUP_STATE:
               break;
            case NoticeConst.TEAM_WAR_END_BY_MOPUP:
               this.onEndOneBattle(param1.getBody().data,param1.getBody().roomId);
               break;
            case NoticeConst.BLOOD_OVER:
               this.onStop(null);
               break;
            case NoticeConst.MOP_ERR:
               this.onStop(null);
               this.attackErr();
         }
      }
      
      private function attackErr() : void
      {
         var _loc1_:AlertWindow = new AlertWindow(Globalization.getString("teamModule.75"),this.onWinClose,true);
         PopUpCenter.addPopUp("MopErr",_loc1_,true,true);
      }
      
      private function onEndOneBattle(param1:Object, param2:int) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc6_:* = undefined;
         for each(_loc4_ in this.proxy.activityInfos)
         {
            if(_loc4_.armyId == param2)
            {
               _loc3_ = _loc4_;
               break;
            }
         }
         if(param1.reward)
         {
            this.addExpericne += param1.reward.experience;
            this.addExp += param1.reward.exp;
         }
         ++this.attackCount;
         this.attackWinCount += param1.server.result ? 1 : 0;
         this.attackLoseCount += param1.server.result ? 0 : 1;
         this._vc.expericne.text = this.addExpericne.toString();
         this._vc.exp.text = this.addExp.toString();
         this._vc.attackCount.text = this.attackCount.toString();
         this._vc.attackWinCount.text = this.attackWinCount.toString();
         this._vc.attackLoseCount.text = this.attackLoseCount.toString();
         var _loc5_:int = int(_loc3_.hitTimes);
         _loc3_.hitTimes = param1.server.result ? _loc5_ - 1 : _loc5_;
         if(this.proxy.activityInfos.indexOf(_loc3_) == this.copyIndex && _loc3_.hitTimes >= 0)
         {
            this.setResidueContent(_loc3_.hitTimes);
         }
         if(Boolean(param1.reward) && Boolean(param1.reward.equip) && Boolean(param1.reward.equip.item))
         {
            for each(_loc6_ in param1.reward.equip.item)
            {
               this._vc.list.addItem(_loc6_.item_template_id);
            }
         }
      }
      
      private function doTimer() : void
      {
         var _loc1_:CopyTeam = null;
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         _loc1_ = CopyManager.getCopyTeam(this.proxy.activityInfos[this.copyIndex].armyId);
         this.onStart(_loc1_.id);
         --this.currentCount;
         if(this.currentCount == 0)
         {
            _loc5_ = this.copyIndex;
            ++this.copyIndex;
            if(this.copyIndex == this.proxy.activityInfos.length)
            {
               this.copyIndex = _loc5_;
               this.onStop(null);
               return;
            }
            _loc6_ = false;
            _loc2_ = int(this.proxy.activityInfos.length);
            _loc4_ = this.copyIndex;
            while(_loc4_ < _loc2_)
            {
               _loc3_ = this.proxy.activityInfos[_loc4_];
               if(_loc3_.hitTimes != 0)
               {
                  this.copyIndex = _loc4_;
                  _loc6_ = true;
                  break;
               }
               _loc4_++;
            }
            if(!_loc6_)
            {
               this.onStop(null);
               this.copyIndex = _loc5_;
               return;
            }
            this.initNotZeroArmy(this.copyIndex);
            this.currentCount = this.proxy.activityInfos[this.copyIndex].hitTimes;
            _loc1_ = CopyManager.getCopyTeam(this.proxy.activityInfos[this.copyIndex].armyId);
            this._vc.armyIcon.setData(UrlManager.getArmyImgUrl(_loc1_.armyImg));
            this._vc.armyLevel.text = _loc1_.level.toString();
            this._vc.armyName.text = _loc1_.name;
         }
      }
      
      private function doEnd() : void
      {
         this._vc.fighting.visible = false;
         this.fighting = false;
         this._vc.endFight.visible = true;
         this._vc.beginBtn.visible = true;
         this._vc.stopBtn.visible = false;
      }
      
      private function clearTimer() : void
      {
         if(this.timerId != 0)
         {
            clearInterval(this.timerId);
         }
         this.timerId = 0;
      }
      
      private function onStart(param1:int) : void
      {
         this.sendNotification(NoticeConst.CS_TEAM_START,{
            "mopup":true,
            "roomId":param1
         });
      }
      
      private function showAttackTime() : void
      {
         --this.attackAllTime;
         if(this.attackAllTime < 0)
         {
            this.stopUpdateAttackTime();
            return;
         }
         this.doShowAttackTime();
      }
      
      private function doShowAttackTime() : void
      {
         var _loc1_:String = StringUtil.substitute("{0}分{1}秒",int(this.attackAllTime / 60),this.attackAllTime % 60);
         this._vc.attackTime.text = _loc1_;
      }
      
      private function stopUpdateAttackTime() : void
      {
         if(this.attackTimeTimerId != 0)
         {
            clearInterval(this.attackTimeTimerId);
         }
         this.attackTimeTimerId = 0;
      }
      
      private function resetAttackData() : void
      {
         this.addExpericne = 0;
         this.addExp = 0;
         this.attackCount = 0;
         this.attackWinCount = 0;
         this.attackLoseCount = 0;
         this._vc.expericne.text = this.addExpericne.toString();
         this._vc.exp.text = this.addExp.toString();
         this._vc.attackCount.text = this.attackCount.toString();
         this._vc.attackWinCount.text = this.attackWinCount.toString();
         this._vc.attackLoseCount.text = this.attackLoseCount.toString();
         this._vc.list.clearAll();
         this._vc.beginBtn.visible = true;
         this._vc.stopBtn.visible = false;
      }
      
      private function initOneArmy(param1:Object) : void
      {
         var _loc2_:CopyTeam = CopyManager.getCopyTeam(param1.armyId);
         this._vc.armyIcon.setData(UrlManager.getArmyImgUrl(_loc2_.armyImg));
         this._vc.armyLevel.text = _loc2_.level.toString();
         this._vc.armyName.text = _loc2_.name;
         this.setResidueContent(param1.hitTimes);
         this.setTotalContent(TeamConfigManager.getActivityTeamTotalAttackTimes());
      }
      
      private function setResidueContent(param1:int) : void
      {
         while(this._vc.residueCon.numChildren != 0)
         {
            this._vc.residueCon.removeChildAt(0);
         }
         param1 = Math.max(0,param1);
         this._vc.residueCon.addChild(UIManager.getUISkin("n" + param1));
      }
      
      private function setTotalContent(param1:int) : void
      {
         while(this._vc.totalCon.numChildren != 0)
         {
            this._vc.totalCon.removeChildAt(0);
         }
         param1 = Math.max(0,param1);
         this._vc.totalCon.addChild(UIManager.getUISkin("n" + param1));
      }
   }
}


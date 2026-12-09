package WorldRes.ui
{
   import WorldRes.events.WorldResEvent;
   import WorldRes.mediator.WorldResMediator;
   import WorldRes.proxy.WorldResModel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.events.PageNavigatorEvent;
   import game.mvc.AppFacade;
   import game.xmlParsers.worldRes.WorldResTimeTool;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class WorldResView extends UISprite
   {
      
      public var ui:WorldResUI;
      
      private var timer:Timer = null;
      
      public var guildLevel:int = 0;
      
      private const SHOW_COUNT:uint = 3;
      
      private const HAS_SIGNUP:String = Globalization.getString("WorldRes.13");
      
      public function WorldResView()
      {
         super();
         isLive = true;
         this.ui = new WorldResUI();
         this.ui.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageNavChange);
         this.ui.cwr1.btnSignUp.addEventListener(MouseEvent.CLICK,this.onAttack);
         this.ui.cwr1.btnViewSignList.addEventListener(MouseEvent.CLICK,this.onOpenSignUp);
         this.ui.cwr2.btnSignUp.addEventListener(MouseEvent.CLICK,this.onAttack);
         this.ui.cwr2.btnViewSignList.addEventListener(MouseEvent.CLICK,this.onOpenSignUp);
         this.ui.cwr3.btnSignUp.addEventListener(MouseEvent.CLICK,this.onAttack);
         this.ui.cwr3.btnViewSignList.addEventListener(MouseEvent.CLICK,this.onOpenSignUp);
         addChild(this.ui);
         this.timer = new Timer(1000,int.MAX_VALUE);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandle);
         AppFacade.instance.registerMediator(new WorldResMediator(this));
      }
      
      public function stopTimer() : void
      {
         this.timer.stop();
      }
      
      public function startTimer() : void
      {
         this.timer.start();
      }
      
      public function setPageNavTotalPage(param1:uint) : void
      {
         this.ui.pageNav.totalPage = Math.ceil(param1 / this.SHOW_COUNT);
         if(this.ui.pageNav.currentPage != 1)
         {
            this.ui.pageNav.currentPage = 1;
         }
      }
      
      public function setWorldResInfo(param1:Array, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:uint = (this.ui.pageNav.currentPage - 1) * this.SHOW_COUNT;
         this.setCtrlWorldRes(this.ui.cwr1,param1[_loc4_],param2);
         if(_loc4_ + 1 >= param1.length)
         {
            this.ui.cwr2.visible = false;
            this.ui.cwr3.visible = false;
            return;
         }
         this.setCtrlWorldRes(this.ui.cwr2,param1[_loc4_ + 1],param2);
         if(_loc4_ + 2 >= param1.length)
         {
            this.ui.cwr3.visible = false;
            return;
         }
         this.setCtrlWorldRes(this.ui.cwr3,param1[_loc4_ + 2],param2);
         if(!param3)
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.ui.cwr1.btnSignUp,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.ui.cwr2.btnSignUp,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.ui.cwr3.btnSignUp,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            this.ui.cwr1.btnSignUp.useHandCursor = this.ui.cwr2.btnSignUp.useHandCursor = this.ui.cwr3.btnSignUp.useHandCursor = false;
            this.ui.cwr1.btnSignUp.filters = [FilterLib.enbaleFilter];
            this.ui.cwr2.btnSignUp.filters = [FilterLib.enbaleFilter];
            this.ui.cwr3.btnSignUp.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.ui.cwr1.btnSignUp);
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.ui.cwr2.btnSignUp);
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.ui.cwr3.btnSignUp);
            this.ui.cwr1.btnSignUp.useHandCursor = this.ui.cwr2.btnSignUp.useHandCursor = this.ui.cwr3.btnSignUp.useHandCursor = true;
            this.ui.cwr1.btnSignUp.filters = [];
            this.ui.cwr2.btnSignUp.filters = [];
            this.ui.cwr3.btnSignUp.filters = [];
         }
         this.setSignStateForTimer();
      }
      
      public function setSignStateText(param1:int) : void
      {
         this.setWrpSignupStateStr(this.ui.cwr1,param1);
         this.setWrpSignupStateStr(this.ui.cwr2,param1);
         this.setWrpSignupStateStr(this.ui.cwr3,param1);
      }
      
      private function setWrpSignupStateStr(param1:CtrlWorldRes, param2:int) : void
      {
         if(param1.id == param2)
         {
            param1.signupStateStr = param1.ctcState.lblContent.text = this.HAS_SIGNUP;
         }
      }
      
      private function onTimerHandle(param1:TimerEvent) : void
      {
         this.setSignStateForTimer();
      }
      
      private function setSignStateForTimer() : void
      {
         var _loc1_:Boolean = WorldResTimeTool.instance.getTimePart() != 0;
         this.setWRPSignStateText(this.ui.cwr1,_loc1_);
         this.setWRPSignStateText(this.ui.cwr2,_loc1_);
         this.setWRPSignStateText(this.ui.cwr3,_loc1_);
      }
      
      private function setWRPSignStateText(param1:CtrlWorldRes, param2:Boolean) : void
      {
         if(param1.visible)
         {
            if(!param2)
            {
               param1.ctcState.lblContent.text = param1.signupStateStr;
            }
            else
            {
               param1.ctcState.lblContent.text = Globalization.getString("WorldRes.1");
            }
         }
      }
      
      private function setCtrlWorldRes(param1:CtrlWorldRes, param2:WorldResModel, param3:Boolean) : void
      {
         param1.visible = true;
         param1.id = param2.resId;
         param1.ctcGuildCanAttatckLevel.lblContent.text = param2.canAttackGuildLevel.toString();
         param1.ctcGuildName.lblContent.text = param2.guildName;
         param1.ctcGuildIncome.lblContent.text = param2.resIncome.toString();
         param1.lblName.text = param2.resName;
         param1.resLevel = param2.resLevel;
         if(param3)
         {
            param1.ctcState.lblContent.text = param2.state;
            param1.signupStateStr = param2.stateCache;
         }
         else
         {
            param1.ctcState.lblContent.text = Globalization.getString("WorldRes.2");
            param1.signupStateStr = param2.stateCache;
         }
         param1.id = param2.resId;
         param1.coverGuildLevel.setToolTip(StringUtil.substitute(Globalization.getString("WorldRes.3"),param2.canAttackGuildLevel));
      }
      
      private function onPageNavChange(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onAttack(param1:MouseEvent) : void
      {
         var _loc2_:CtrlWorldRes = (param1.target as DisplayObject).parent as CtrlWorldRes;
         dispatchEvent(new WorldResEvent(WorldResEvent.ATTACK,_loc2_.id,int(_loc2_.ctcGuildCanAttatckLevel.lblContent.text)));
      }
      
      private function onOpenSignUp(param1:MouseEvent) : void
      {
         var _loc2_:CtrlWorldRes = (param1.target as DisplayObject).parent as CtrlWorldRes;
         dispatchEvent(new WorldResEvent(WorldResEvent.OPEN_SIGNUP_WIN,_loc2_.id));
      }
   }
}


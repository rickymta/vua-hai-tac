package WorldResSignup.ui
{
   import WorldResSignup.mediator.SignupMediator;
   import game.events.PageNavigatorEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SignupWindow extends PopUpWindow
   {
      
      public var ui:SignupUI;
      
      public function SignupWindow()
      {
         super(420,416);
         isLive = true;
         this.ui = new SignupUI();
         this.title = Globalization.getString("worldResBattle.43");
         this.ui.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageNavChange);
         addChild(this.ui);
         AppFacade.instance.registerMediator(new SignupMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_WORLDRES_SIGNUPINFO_GET_ALL,param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      public function setPageCount(param1:uint) : void
      {
         this.ui.pageNav.totalPage = param1 / SignupList.ITEM_COUNT + 1;
      }
      
      public function setContent(param1:Array) : void
      {
         this.ui.signupList.setSignupInfos(param1,this.ui.pageNav.currentPage);
      }
      
      private function onPageNavChange(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(param1);
      }
   }
}


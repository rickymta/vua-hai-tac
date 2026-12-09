package chat.mvc.mediator
{
   import chat.event.GMQuestionEvent;
   import chat.mvc.command.GMCommand;
   import chat.mvc.proxy.NetConnectProxy;
   import chat.mvc.view.GMPanel;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.event.TabEvent;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GMMediator extends PirateMediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.GMMediator";
      
      private var sendMsgTimer:Timer;
      
      private var startTime:Number;
      
      public function GMMediator(param1:Object = null)
      {
         super(NAME,param1);
         GMPanel(param1).showHander = this.showHandler;
         GMPanel(param1).addEventListener(GMQuestionEvent.SEND_QUESTION,this.sendQuestionHandler);
         GMPanel(param1).tabPane.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         this.sendMsgTimer = new Timer(1000);
         this.sendMsgTimer.addEventListener(TimerEvent.TIMER,this.timerChangeHandler);
      }
      
      private function timerChangeHandler(param1:TimerEvent) : void
      {
         if(TimeManager.getInstance().getTime() - this.startTime >= 60000)
         {
            this.sendMsgTimer.stop();
            this.sendMsgTimer.reset();
         }
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         var _loc2_:NetConnectProxy = null;
         if(GMPanel(viewComponent).tabPane.selectedIndex == 1)
         {
            _loc2_ = facade.retrieveProxy(NetConnectProxy.NAME) as NetConnectProxy;
            GMPanel(viewComponent).showQuestions(_loc2_.gameList);
         }
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_GM_GETQUESTION);
      }
      
      private function sendQuestionHandler(param1:GMQuestionEvent) : void
      {
         if(this.sendMsgTimer.running)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.20"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GM_SENDQUESTION,{
            "classID":param1.questionType,
            "content":param1.content
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GM_SENDQUESTION];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_GM_SENDQUESTION:
               this.startTime = TimeManager.getInstance().getTime();
               this.sendMsgTimer.start();
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.21"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               GMPanel(viewComponent).clearMsg();
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(GMCommand,NoticeConst.CS_GM_GETQUESTION,NoticeConst.CS_GM_SENDQUESTION);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_GM_GETQUESTION,NoticeConst.CS_GM_SENDQUESTION);
         this.sendMsgTimer.stop();
         this.sendMsgTimer.reset();
         this.sendMsgTimer.removeEventListener(TimerEvent.TIMER,this.timerChangeHandler);
         this.sendMsgTimer = null;
      }
   }
}


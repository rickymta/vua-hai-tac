package game.modules.mainUI.command
{
   import game.modules.mainUI.proxy.CompensateProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CompensateCommand extends SimpleCommand
   {
      
      public function CompensateCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CompensateProxy = facade.retrieveProxy(CompensateProxy.NAME) as CompensateProxy;
         var _loc3_:Array = param1.getBody() as Array;
         switch(param1.getName())
         {
            case NoticeConst.NOTICE_GET_COMPENSATE:
               _loc2_.onGetPayBack(_loc3_,0);
               break;
            case NoticeConst.ENTER_GAME:
               _loc2_.onInit();
               break;
            case NoticeConst.NOTICE_GET_ALLGIFT:
               _loc2_.onGetPayBack(_loc3_,1);
               break;
            case NoticeConst.NOTICE_GET_GUILD_ALLGIFT:
               _loc2_.onGetPayBack(_loc3_,2);
               break;
            case NoticeConst.NOTICE_GET_CROSSSERVER_GIFT:
               _loc2_.onGetPayBack(_loc3_,3);
               break;
            case NoticeConst.NOTICE_GET_BESTALLGIFT:
               _loc2_.onGetPayBack(_loc3_,4);
         }
      }
   }
}


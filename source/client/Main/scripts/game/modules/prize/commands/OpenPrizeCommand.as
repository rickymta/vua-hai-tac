package game.modules.prize.commands
{
   import game.modules.prize.proxys.OpenPrizeProxy;
   import game.modules.prize.view.Prize;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenPrizeCommand extends SimpleCommand
   {
      
      public static const NAME:String = "OpenPrizeCommand";
      
      public function OpenPrizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         if(!AppFacade.instance.hasProxy(OpenPrizeProxy.NAME))
         {
            AppFacade.instance.registerProxy(new OpenPrizeProxy());
         }
         var _loc3_:OpenPrizeProxy = AppFacade.instance.retrieveProxy(OpenPrizeProxy.NAME) as OpenPrizeProxy;
         switch(param1.getName())
         {
            case NoticeConst.GET_PRIZE_STATUS:
               _loc3_.getPrizeStatus();
               break;
            case NoticeConst.FETCH_PRIZE:
               _loc3_.fetchPrize(_loc2_ as Prize);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}


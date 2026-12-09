package redpaper.command
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import redpaper.proxy.RedPaperProxy;
   
   public class RedPaperCommand extends SimpleCommand
   {
      
      public static const NAME:String = "RedPaperCommand";
      
      public function RedPaperCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(RedPaperProxy.NAME))
         {
            AppFacade.instance.registerProxy(new RedPaperProxy());
         }
         var _loc2_:RedPaperProxy = facade.retrieveProxy(RedPaperProxy.NAME) as RedPaperProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_REDPAPER_SENDWIN_INFO:
               _loc2_.getSendPaperInfo();
               break;
            case NoticeConst.CS_SENDRED_PAPAER:
               _loc2_.sendRedPaper(_loc3_);
               break;
            case NoticeConst.CS_REDPAPER_GOLDREWARD:
               _loc2_.getRewardHandler();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}


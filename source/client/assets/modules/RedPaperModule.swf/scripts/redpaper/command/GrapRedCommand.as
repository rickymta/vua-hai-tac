package redpaper.command
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import redpaper.proxy.GrapRedProxy;
   
   public class GrapRedCommand extends SimpleCommand
   {
      
      public static const NAME:String = "GrapRedCommand";
      
      public function GrapRedCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(GrapRedProxy.NAME))
         {
            AppFacade.instance.registerProxy(new GrapRedProxy());
         }
         var _loc2_:GrapRedProxy = facade.retrieveProxy(GrapRedProxy.NAME) as GrapRedProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GETMY_REDPAPER_INFO:
               _loc2_.getGrapWinInfo(int(_loc3_));
               break;
            case NoticeConst.CS_SENDREDPAPER_AGAIN:
               _loc2_.getSendPaperAgain(int(_loc3_));
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}


package title.commands
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import title.proxys.TitleProxy;
   
   public class TitleCommand extends SimpleCommand
   {
      
      public static const NAME:String = "TitleCommand";
      
      public function TitleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(TitleProxy.NAME))
         {
            AppFacade.instance.registerProxy(new TitleProxy());
         }
         var _loc2_:Object = param1.getBody();
         var _loc3_:TitleProxy = facade.retrieveProxy(TitleProxy.NAME) as TitleProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SET_TITEL:
               _loc3_.setTitle(int(_loc2_));
               break;
            case NoticeConst.CS_DELETE_TITLE:
               _loc3_.deleteTitle();
               break;
            case NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID:
               _loc3_.changeTitle(int(_loc2_));
               break;
            default:
               throw new Error("don\'t hava this " + param1.getName() + " option");
         }
      }
   }
}


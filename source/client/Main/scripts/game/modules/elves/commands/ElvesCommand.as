package game.modules.elves.commands
{
   import game.modules.elves.proxys.ElvesProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ElvesCommand extends SimpleCommand
   {
      
      public static const NAME:String = "ElvesCommand";
      
      public function ElvesCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(ElvesProxy.NAME))
         {
            AppFacade.instance.registerProxy(new ElvesProxy());
         }
         var _loc2_:Object = param1.getBody();
         var _loc3_:ElvesProxy = facade.retrieveProxy(ElvesProxy.NAME) as ElvesProxy;
         switch(param1.getName())
         {
            case NoticeConst.ELVES_ICSTIME:
               _loc3_.icsTime(int(_loc2_[0]),int(_loc2_[1]));
               break;
            case NoticeConst.ELVES_ICSTIME_ALL:
               _loc3_.icsTimeAll(_loc2_[0] as Array,int(_loc2_[1]));
               break;
            case NoticeConst.ELVES_UPDATEMODEL:
               _loc3_.setModelLevel(int(_loc2_));
               break;
            default:
               throw new Error("don\'t hava this " + param1.getName() + " option");
         }
      }
   }
}


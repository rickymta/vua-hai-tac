package grow.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GrowPlaneCommand extends SimpleCommand
   {
      
      public function GrowPlaneCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GrowPlaneProxy = GrowPlaneProxy(facade.retrieveProxy(GrowPlaneProxy.NAME));
         switch(param1.getName())
         {
            case NoticeConst.CS_GROWPLAN_ACTIVE:
               _loc2_.activeReward();
               break;
            case NoticeConst.CS_GROWPLAN_RECIEVE:
               _loc2_.recieveReward(int(param1.getBody()));
         }
      }
   }
}


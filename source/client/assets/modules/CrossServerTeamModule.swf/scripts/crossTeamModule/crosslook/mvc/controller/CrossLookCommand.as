package crossTeamModule.crosslook.mvc.controller
{
   import crossTeamModule.crosslook.mvc.model.CrossLookProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CrossLookCommand extends SimpleCommand
   {
      
      public function CrossLookCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CrossLookProxy = facade.retrieveProxy(CrossLookProxy.NAME) as CrossLookProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_LOOK_GETTEAMINFO:
               _loc2_.getLookTeamInfo();
         }
      }
   }
}


package game.modules.bag.commond
{
   import game.modules.bag.proxy.OpenGrideProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenGrideCommand extends SimpleCommand
   {
      
      public function OpenGrideCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:OpenGrideProxy = OpenGrideProxy(AppFacade.instance.retrieveProxy(OpenGrideProxy.NAME));
         switch(param1.getName())
         {
            case NoticeConst.CS_OPENGRIDBYITEM:
               _loc2_.openGridByItem(param1.getBody());
               break;
            case NoticeConst.CS_OPENDEPOTGRIDBYITEM:
               _loc2_.openDepotGridByItem(param1.getBody());
               break;
            case NoticeConst.CS_OPENGRID:
               _loc2_.openGrid(param1.getBody());
               break;
            case NoticeConst.CS_OPENDEPOTGRID:
               _loc2_.openDepotGrid(param1.getBody());
         }
      }
   }
}


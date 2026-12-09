package game.modules.bag.commond
{
   import game.modules.bag.proxy.BagProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BagCommond extends SimpleCommand
   {
      
      public function BagCommond()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_FREASHBAG:
               BagProxy(AppFacade.instance.retrieveProxy(BagProxy.NAME)).freshBagData();
               break;
            case NoticeConst.CS_ARRANGEDEPOT:
               BagProxy(AppFacade.instance.retrieveProxy(BagProxy.NAME)).arrangeDepot();
         }
      }
   }
}


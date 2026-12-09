package game.modules.bag.commond
{
   import game.modules.bag.proxy.MoveItemProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MoveItemCommand extends SimpleCommand
   {
      
      public function MoveItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_MOVEITEM:
               MoveItemProxy(AppFacade.instance.retrieveProxy(MoveItemProxy.NAME)).moveItem(param1.getBody());
               break;
            case NoticeConst.CS_SWAPBAGDEPOT:
               MoveItemProxy(AppFacade.instance.retrieveProxy(MoveItemProxy.NAME)).swapBagDepot(int(param1.getBody()));
         }
      }
   }
}


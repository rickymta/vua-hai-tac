package game.modules.bag.commond
{
   import game.modules.bag.proxy.UseItemProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UseItemCommand extends SimpleCommand
   {
      
      public function UseItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_ITEM_COMPOUND:
               UseItemProxy(AppFacade.instance.retrieveProxy(UseItemProxy.NAME)).itemCompound(param1.getBody());
               break;
            case NoticeConst.CS_USEITEM:
               UseItemProxy(AppFacade.instance.retrieveProxy(UseItemProxy.NAME)).useItem(param1.getBody());
         }
      }
   }
}


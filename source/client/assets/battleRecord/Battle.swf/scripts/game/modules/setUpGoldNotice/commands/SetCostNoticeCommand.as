package game.modules.setUpGoldNotice.commands
{
   import game.modules.setUpGoldNotice.proxy.SetCostNoticeProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SetCostNoticeCommand extends SimpleCommand
   {
      
      public function SetCostNoticeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         SetCostNoticeProxy(facade.retrieveProxy(SetCostNoticeProxy.NAME)).setNoticeNodes(param1.getBody() as Array);
      }
   }
}


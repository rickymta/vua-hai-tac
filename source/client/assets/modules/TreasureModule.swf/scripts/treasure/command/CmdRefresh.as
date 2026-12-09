package treasure.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import treasure.proxy.TreasureProxy;
   
   public class CmdRefresh extends SimpleCommand
   {
      
      private var _type:int = 1;
      
      public function CmdRefresh()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         _loc2_.RegCbAndSendMsgCmdRefresh(param1.getBody());
      }
   }
}


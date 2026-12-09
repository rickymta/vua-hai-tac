package treasure.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import treasure.proxy.TreasureProxy;
   
   public class CmdGetNpcInfo extends SimpleCommand
   {
      
      public function CmdGetNpcInfo()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         _loc2_.getNpcInfo();
      }
   }
}


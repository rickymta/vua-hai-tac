package treasure.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import treasure.proxy.TreasureProxy;
   
   public class CmdRobNpc extends SimpleCommand
   {
      
      public function CmdRobNpc()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc3_:Object = param1.getBody();
         _loc2_.robNpcInfo(_loc3_.boatId,_loc3_.black);
      }
   }
}


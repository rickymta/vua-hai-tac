package rondombox.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import rondombox.proxy.RondomBoxProxy;
   
   public class RondomBoxCommand extends SimpleCommand
   {
      
      public function RondomBoxCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RondomBoxProxy = facade.retrieveProxy(RondomBoxProxy.NAME) as RondomBoxProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_RONDOM_BOX_OPEN:
               _loc2_.open(_loc3_.count,_loc3_.type,_loc3_.gold,_loc3_.byBatch);
               break;
            case NoticeConst.CS_RONDOM_BOX_EXCHANGE:
               _loc2_.exchange(_loc3_.type,_loc3_.count,_loc3_.gold);
         }
      }
   }
}


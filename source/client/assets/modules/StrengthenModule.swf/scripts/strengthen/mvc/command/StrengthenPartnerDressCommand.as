package strengthen.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class StrengthenPartnerDressCommand extends SimpleCommand
   {
      
      public function StrengthenPartnerDressCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_STRENGTHEN_PARTNERDRESS:
               _loc3_ = int(param1.getBody().itemId);
               _loc4_ = int(param1.getBody().maxLevel);
               _loc2_.partnerDressHandler(_loc3_,_loc4_);
         }
      }
   }
}


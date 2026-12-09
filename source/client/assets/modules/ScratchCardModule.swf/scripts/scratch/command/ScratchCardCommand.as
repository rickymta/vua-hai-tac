package scratch.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import scratch.proxy.ScratchCardProxy;
   
   public class ScratchCardCommand extends SimpleCommand
   {
      
      public function ScratchCardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ScratchCardProxy = facade.retrieveProxy(ScratchCardProxy.NAME) as ScratchCardProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_WANTED_ACHIVMENT:
               break;
            case NoticeConst.CS_SCRATCH_GET_INFO:
               _loc2_.getScratchInfo();
               break;
            case NoticeConst.CS_TO_SCRATCH_CARD:
               _loc2_.scratchCardInfo(_loc3_.kt,_loc3_.ct,_loc3_.gold);
               break;
            case NoticeConst.CS_EXCHANGE_WANTED:
         }
      }
   }
}


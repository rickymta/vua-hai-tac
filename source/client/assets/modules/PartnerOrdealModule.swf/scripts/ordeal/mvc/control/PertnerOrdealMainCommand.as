package ordeal.mvc.control
{
   import game.mvc.NoticeConst;
   import ordeal.mvc.proxy.PertnerOrdealMainProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PertnerOrdealMainCommand extends SimpleCommand
   {
      
      public static const NAME:String = "ordeal.mvc.control.PertnerOrdealCommand";
      
      public function PertnerOrdealMainCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc2_:PertnerOrdealMainProxy = facade.retrieveProxy(PertnerOrdealMainProxy.NAME) as PertnerOrdealMainProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PERTNERORDEAL_MAIN_INIT:
               _loc4_ = Boolean(_loc3_.isFight);
               _loc2_.initMain(_loc4_);
               break;
            case NoticeConst.CS_PERTNERORDEAL_LEVEL_INIT:
               _loc2_.initLevel(_loc3_);
               break;
            case NoticeConst.CS_PERTNERORDEAL_RESET_LEVEL:
               _loc2_.resetLevel(_loc3_);
               break;
            case NoticeConst.CS_PERTNERORDEAL_GETDAILYGIFT:
               _loc2_.getDailyGift();
         }
      }
   }
}


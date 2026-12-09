package ordeal.mvc.control
{
   import game.mvc.NoticeConst;
   import ordeal.mvc.proxy.PertnerOrdealFightProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PertnerOrdealFightCommand extends SimpleCommand
   {
      
      public static const NAME:String = "ordeal.mvc.control.PertnerOrdealFightCommand";
      
      public function PertnerOrdealFightCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PertnerOrdealFightProxy = facade.retrieveProxy(PertnerOrdealFightProxy.NAME) as PertnerOrdealFightProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PERTNERORDEAL_FIGHT_INIT:
               _loc2_.initFight(_loc3_);
               break;
            case NoticeConst.CS_PERTNERORDEAL_FIGHT:
               _loc2_.fight(_loc3_);
         }
      }
   }
}


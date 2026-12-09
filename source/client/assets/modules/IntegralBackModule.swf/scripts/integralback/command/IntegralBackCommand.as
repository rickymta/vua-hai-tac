package integralback.command
{
   import game.mvc.NoticeConst;
   import integralback.proxy.IntegralBackProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class IntegralBackCommand extends SimpleCommand
   {
      
      public function IntegralBackCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:IntegralBackProxy = facade.retrieveProxy(IntegralBackProxy.NAME) as IntegralBackProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_INTEGRAL_INFOGET:
               _loc2_.getIntegralInfo();
               break;
            case NoticeConst.CS_INTEGRAL_GETSCORE_BACK:
               _loc2_.integralBackFun(_loc3_.gd,_loc3_.td,_loc3_.costT,_loc3_.cost,_loc3_.ne);
         }
      }
   }
}


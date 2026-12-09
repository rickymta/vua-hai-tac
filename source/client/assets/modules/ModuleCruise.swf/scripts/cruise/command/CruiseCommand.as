package cruise.command
{
   import cruise.proxy.CruiseProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CruiseCommand extends SimpleCommand
   {
      
      public function CruiseCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:CruiseProxy = facade.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_CRUISEINFO:
               _loc3_.getCuriseInfo();
               break;
            case NoticeConst.CS_CHOOSE_DIRECTION_CRUISE:
               _loc3_.chooseDirection(_loc2_ as int);
               break;
            case NoticeConst.CS_THROW_DICE_CRUISE:
               _loc3_.throwDice();
               break;
            case NoticeConst.CS_ANSWER_CRUISE:
               _loc3_.answer(_loc2_ as int);
               break;
            case NoticeConst.CS_SELECT_POINT_CRUISE:
               _loc3_.selectPoint(_loc2_ as int);
         }
      }
   }
}


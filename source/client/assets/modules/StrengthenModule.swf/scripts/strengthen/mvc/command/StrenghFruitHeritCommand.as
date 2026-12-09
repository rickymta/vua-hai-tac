package strengthen.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class StrenghFruitHeritCommand extends SimpleCommand
   {
      
      public function StrenghFruitHeritCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         var _loc2_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GETFRUITHERITTIMES:
               _loc2_.getFruitTimes();
               break;
            case NoticeConst.CS_DEVILFRUITHERIT:
               _loc3_ = param1.getBody() as Array;
               _loc2_.devilFruitHerit(_loc3_);
               break;
            case NoticeConst.CS_APPLEFRUITFACTORY_GETINFO:
               _loc2_.devilFruitInfo();
               break;
            case NoticeConst.CS_GET_FRUIT_STRENTHNUM:
               _loc2_.devilFruitGetNum();
               break;
            case NoticeConst.CS_STRENGTH_FRUIT:
               _loc4_ = param1.getBody();
               _loc2_.devilFruitRefine(_loc4_);
         }
      }
   }
}


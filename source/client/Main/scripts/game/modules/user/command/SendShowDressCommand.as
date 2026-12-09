package game.modules.user.command
{
   import game.data.MainData;
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SendShowDressCommand extends SimpleCommand
   {
      
      public function SendShowDressCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:HeroEquipItemProxy = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_REQUEST_CHANGE_DRESS_SHOW:
               _loc3_ = MainData.getInstance().userData.show_dress;
               _loc4_ = int(!Boolean(_loc3_));
               _loc2_.sendShowDress(_loc4_);
               break;
            case NoticeConst.CS_REQUEST_FASHION_ROOM:
               _loc2_.sendFashionRoom();
         }
      }
   }
}


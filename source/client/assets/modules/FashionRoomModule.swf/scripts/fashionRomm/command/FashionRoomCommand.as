package fashionRomm.command
{
   import fashionRomm.proxy.FashionRoomProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FashionRoomCommand extends SimpleCommand
   {
      
      public function FashionRoomCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:FashionRoomProxy = facade.retrieveProxy(FashionRoomProxy.NAME) as FashionRoomProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_UPDATA_FASHION_ROOM:
               _loc2_.updataFashionRoom();
               break;
            case NoticeConst.CS_CHANGE_SHOWFASHION:
               _loc3_ = param1.getBody();
               _loc2_.changeShowFashion(_loc3_.fId);
               break;
            case NoticeConst.CS_FASHION_COMPOSITION:
               _loc2_.compositionFashion(int(param1.getBody()));
         }
      }
   }
}


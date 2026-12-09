package spirit.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import spirit.proxy.SpiritRoomProxy;
   
   public class SpiritRoomCommand extends SimpleCommand
   {
      
      public function SpiritRoomCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SpiritRoomProxy = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SPIRIT_FREE:
               _loc3_ = int(param1.getBody());
               _loc2_.letSpiritFree(_loc3_);
               break;
            case NoticeConst.CS_OPENSPIRIT_CAVES_HOLES:
               _loc2_.openNewSlot();
               break;
            case NoticeConst.CS_SPIRITE_TOINFOREST:
               _loc2_.spiritToforest(int(param1.getBody()));
               break;
            case NoticeConst.CS_GETSPIRIT_BOOKINFO:
               _loc2_.getSpiritBookInfo();
               break;
            case NoticeConst.CS_REFRESH_INFO_SPIRIT:
               _loc2_.getSpiritInfoFirst();
         }
      }
   }
}


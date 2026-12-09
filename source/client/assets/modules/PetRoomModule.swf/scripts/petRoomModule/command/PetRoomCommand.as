package petRoomModule.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import petRoomModule.proxy.PetRoomProxy;
   
   public class PetRoomCommand extends SimpleCommand
   {
      
      public function PetRoomCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:PetRoomProxy = facade.retrieveProxy(PetRoomProxy.NAME) as PetRoomProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_PETROOM_INFO:
               _loc2_.getPetRoomInfo();
               break;
            case NoticeConst.CS_GET_PETROOM_AWARD:
               _loc3_ = param1.getBody();
               _loc2_.getPetRoomAward(_loc3_.petType,_loc3_.petName,_loc3_.petNum);
               break;
            case NoticeConst.CS_GET_COPETROOM_INFO:
               _loc2_.getCopetRoomInfo();
               break;
            case NoticeConst.CS_GET_COPETROOM_AWARD:
               _loc3_ = param1.getBody();
               _loc2_.getCopetRoomAward(_loc3_.petType,_loc3_.petName,_loc3_.petNum);
               break;
            case NoticeConst.CS_PET_SETSHOWPETID:
               _loc3_ = param1.getBody();
               _loc2_.changePet(_loc3_);
         }
      }
   }
}


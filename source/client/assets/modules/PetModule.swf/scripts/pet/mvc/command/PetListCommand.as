package pet.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import pet.mvc.proxy.PetNetProxy;
   
   public class PetListCommand extends SimpleCommand
   {
      
      public function PetListCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PetNetProxy = facade.retrieveProxy(PetNetProxy.NAME) as PetNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_PET_EQUIPPET:
               _loc2_.equipPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_UNEQUIPPET:
               _loc2_.unequipPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_PETREBORN:
               _loc2_.rebornPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_SELLPET:
               _loc2_.sellPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_TRAINPET:
               _loc2_.trainingPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_EVOLUTION:
               _loc2_.growUpPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_FEED_Once:
               _loc2_.feedPetOnce(param1.getBody().petID,param1.getBody().tempID);
               break;
            case NoticeConst.CS_PET_FEED_ALL:
               _loc2_.feedPetAll(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_OPENWAREHOUSESLOT:
               _loc2_.openPetDepotSlot();
               break;
            case NoticeConst.CS_PET_PUTINDEPOT:
               _loc2_.addPetToDepot(int(param1.getBody()));
               break;
            case NoticeConst.CS_PET_GETOUTDEPOT:
               _loc2_.getPetOutDepot(int(param1.getBody()));
         }
      }
   }
}


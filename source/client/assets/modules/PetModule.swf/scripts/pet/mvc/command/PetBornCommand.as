package pet.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import pet.mvc.proxy.DeputyPetProxy;
   
   public class PetBornCommand extends SimpleCommand
   {
      
      public function PetBornCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:DeputyPetProxy = facade.retrieveProxy(DeputyPetProxy.NAME) as DeputyPetProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PET_BORN:
               _loc2_.petBorn(_loc3_);
               break;
            case NoticeConst.CS_PETTEN_BORN:
               _loc2_.petTenBorn(_loc3_);
               break;
            case NoticeConst.CS_FUPET_LOCKSKILL:
               _loc2_.lockSkill(_loc3_.petID,_loc3_.skillID);
               break;
            case NoticeConst.CS_FUPET_UNLOCKSKILL:
               _loc2_.unLockSkill(_loc3_.petID,_loc3_.skillID);
               break;
            case NoticeConst.CS_FUPET_UNDERSTAND:
               _loc2_.understandSkill(int(_loc3_));
               break;
            case NoticeConst.CS_FUPET_RESET:
               _loc2_.resetByGold(int(_loc3_));
               break;
            case NoticeConst.CS_FUPET_PETREBORN:
               _loc2_.rebornPet(int(param1.getBody()));
               break;
            case NoticeConst.CS_REFRESHQUALIFICATIONS:
               _loc2_.refreshQualifications(_loc3_.petID,_loc3_.tempID);
               break;
            case NoticeConst.CS_ROLLBACKREFRESH:
               _loc2_.rollBackFresh(int(_loc3_));
               break;
            case NoticeConst.CS_COMMITREFRESH:
               _loc2_.commitFresh(int(_loc3_));
               break;
            case NoticeConst.CS_EQUIP_FUPET:
               _loc2_.equePet(int(_loc3_));
               break;
            case NoticeConst.CS_UNEQUIPPET:
               _loc2_.unEquePet();
               break;
            case NoticeConst.CS_OPENWAREHOUSESLOT:
               _loc2_.openSlot(int(_loc3_));
               break;
            case NoticeConst.CS_PROTECT_FUPET:
               _loc2_.protecePet(int(_loc3_));
               break;
            case NoticeConst.CS_SELL_FUPET:
               _loc2_.sellPet(_loc3_ as Array);
               break;
            case NoticeConst.CS_UNPROTECT_FUPET:
               _loc2_.unProtect(int(_loc3_));
               break;
            case NoticeConst.CS_CLEARCDTIME:
               _loc2_.clearCD(_loc3_);
               break;
            case NoticeConst.CS_SELFSWALLOWALL:
               _loc2_.swallowPet(_loc3_);
               break;
            case NoticeConst.CS_INTELLIGENCE_DEPUTTRANSFER:
               _loc2_.transferPet(_loc3_);
               break;
            case NoticeConst.CS_PET_FOLLOW:
               _loc2_.setPetFollow(_loc3_);
               break;
            case NoticeConst.CS_COPET_FOLLOW:
               _loc2_.setCopetFollow(_loc3_);
               break;
            case NoticeConst.CS_DEMUTATION:
               _loc2_.deputDemutation(_loc3_);
               break;
            case NoticeConst.CS_DEPUTPET_SKILL_POINT:
               _loc2_.skillPoint(_loc3_);
         }
      }
   }
}


package pet.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import pet.mvc.proxy.PetNetProxy;
   
   public class PetInfoCommand extends SimpleCommand
   {
      
      public function PetInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:PetNetProxy = facade.retrieveProxy(PetNetProxy.NAME) as PetNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_PET_LOCKSKILL:
               _loc3_.lockSkill(_loc2_.petID,_loc2_.skillID);
               break;
            case NoticeConst.CS_PET_UNLOCKSKILL:
               _loc3_.unLockSkill(_loc2_.petID,_loc2_.skillID);
               break;
            case NoticeConst.CS_PET_UNDERSTAND:
               _loc3_.understandSkill(int(_loc2_));
               break;
            case NoticeConst.CS_PET_RESETPET_BY_GOLD:
               _loc3_.resetByGold(int(_loc2_));
               break;
            case NoticeConst.CS_PET_RESETPET_BY_EGG:
               _loc3_.resetByEgg(int(_loc2_));
               break;
            case NoticeConst.CS_PET_NATURESKILL_UP:
               _loc3_.petNatureSkillUp(int(_loc2_));
               break;
            case NoticeConst.CS_PETDEPUT_NATURESKILL_UP:
               _loc3_.petDeputNatureSkillUp(int(_loc2_));
               break;
            case NoticeConst.PET_SKILL_POINT:
               _loc3_.skillPoint(_loc2_);
         }
      }
   }
}


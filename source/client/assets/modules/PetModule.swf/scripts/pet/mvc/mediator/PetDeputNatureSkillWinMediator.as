package pet.mvc.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetInfoCommand;
   import pet.mvc.view.PetDeputNatureSkillWin;
   
   public class PetDeputNatureSkillWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "pet.mvc.mediator.PetNatureSkillWinMediator";
      
      private var _petID:int;
      
      private var _petType:int;
      
      public function PetDeputNatureSkillWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         PetDeputNatureSkillWin(param1).showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._petID = int(param1[0]);
         this._petType = int(param1[1]);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PETDEPUT_NATURESKILL_UP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_PETDEPUT_NATURESKILL_UP:
               PetDeputNatureSkillWin(viewComponent).setData(MainData.getInstance().petDeputyData.getPetDataByPetID(this._petID.toString()));
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PETDEPUT_NATURESKILL_UP,PetInfoCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PETDEPUT_NATURESKILL_UP);
      }
   }
}


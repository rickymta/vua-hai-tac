package pet.mvc.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetInfoCommand;
   import pet.mvc.view.PetNatureSkillWin;
   
   public class PetNatureSkillWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "pet.mvc.mediator.PetNatureSkillWinMediator";
      
      private var _petID:int;
      
      private var _petType:int;
      
      public function PetNatureSkillWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         PetNatureSkillWin(param1).showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._petID = int(param1[0]);
         this._petType = int(param1[1]);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_NATURESKILL_UP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_PET_NATURESKILL_UP:
               if(this._petType == 1)
               {
                  PetNatureSkillWin(viewComponent).setData(MainData.getInstance().petDeputyData.getPetDataByPetID(this._petID.toString()));
               }
               else
               {
                  PetNatureSkillWin(viewComponent).setData(MainData.getInstance().petGroupData.getPetDataByPetID(this._petID.toString()));
               }
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PET_NATURESKILL_UP,PetInfoCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PET_NATURESKILL_UP);
      }
   }
}


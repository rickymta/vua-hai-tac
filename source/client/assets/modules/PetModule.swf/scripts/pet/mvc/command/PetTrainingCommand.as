package pet.mvc.command
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import pet.mvc.proxy.PetNetProxy;
   import util.Globalization;
   
   public class PetTrainingCommand extends SimpleCommand
   {
      
      public function PetTrainingCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var proxy:PetNetProxy = null;
         var selectedPetId:int = 0;
         var costGold:int = 0;
         var notification:INotification = param1;
         proxy = facade.retrieveProxy(PetNetProxy.NAME) as PetNetProxy;
         switch(notification.getName())
         {
            case NoticeConst.CS_PET_STOPTRAIN:
               proxy.stopTrain(int(notification.getBody()));
               break;
            case NoticeConst.CS_PET_OPENTRAINSLOT:
               proxy.openPetSlot();
               break;
            case NoticeConst.CS_PET_RAPID:
               proxy.rapid(int(notification.getBody()));
               break;
            case NoticeConst.CS_PET_RAPIDBYGOLD:
               proxy.rapidByGold(int(notification.getBody()));
               break;
            case NoticeConst.CS_PET_CLEARCDBYGOLD:
               proxy.clearCD();
               break;
            case NoticeConst.CS_PET_CHANGEEGG:
               selectedPetId = int(notification.getBody());
               costGold = int(MainData.getInstance().petGroupData.getPetDataByPetID(selectedPetId.toString()).costGold);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("petSys.119"),costGold),function okfun():*
               {
                  if(MainData.getInstance().userData.gold_num < costGold)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("petSys.120"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  if(MainData.getInstance().bagData.userBag.getLastGridsNum() == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("bag.40"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  proxy.petchangeEgg(selectedPetId);
               },null,0,true);
         }
      }
   }
}


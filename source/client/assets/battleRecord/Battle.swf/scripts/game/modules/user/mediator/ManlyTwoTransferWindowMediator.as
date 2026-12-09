package game.modules.user.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.user.model.SoulTransferProxy;
   import game.modules.user.view.soulTransfer.ManlyTwoTransferWindow;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ManlyTwoTransferWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "ManlyTwoTransferWindowMediator";
      
      public function ManlyTwoTransferWindowMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MANLYTWO_HERO_SUC_TWO];
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().userData,MainData.getInstance().tavernData,MainData.getInstance().ownFormationsData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SoulTransferProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.MANLYTWO_HERO_SUC_TWO:
               this.ui.close();
         }
      }
      
      public function ini() : void
      {
         this.checkDataAvialable(this.onDataComplete);
      }
      
      private function onDataComplete() : void
      {
         this.addMainUI();
      }
      
      private function addMainUI() : void
      {
         if(PopUpCenter.containsWin(ManlyTwoTransferWindow.NAME))
         {
            PopUpCenter.removePopUp(ManlyTwoTransferWindow.NAME);
         }
         this.setViewComponent(new ManlyTwoTransferWindow());
         PopUpCenter.addPopUp(ManlyTwoTransferWindow.NAME,this.ui,true,true);
      }
      
      public function get ui() : ManlyTwoTransferWindow
      {
         return this.getViewComponent() as ManlyTwoTransferWindow;
      }
   }
}


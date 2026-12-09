package game.modules.user.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.user.model.SoulTransferProxy;
   import game.modules.user.view.soulTransfer.ManlyTransfreWindow;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ManlyWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "ManlyWindowMediator";
      
      public function ManlyWindowMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MANLY_HERO_SUC];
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
            case NoticeConst.MANLY_HERO_SUC:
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
         if(PopUpCenter.containsWin(ManlyTransfreWindow.NAME))
         {
            PopUpCenter.removePopUp(ManlyTransfreWindow.NAME);
         }
         this.setViewComponent(new ManlyTransfreWindow());
         PopUpCenter.addPopUp(ManlyTransfreWindow.NAME,this.ui,true,true);
      }
      
      public function get ui() : ManlyTransfreWindow
      {
         return this.getViewComponent() as ManlyTransfreWindow;
      }
   }
}


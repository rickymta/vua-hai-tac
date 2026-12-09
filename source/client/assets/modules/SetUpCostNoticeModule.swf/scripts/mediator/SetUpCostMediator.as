package mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import view.SetUpCostNoticeWin;
   
   public class SetUpCostMediator extends PirateMediator
   {
      
      public static const NAME:String = "mediator.SetUpCostMediator";
      
      public function SetUpCostMediator(param1:Object = null)
      {
         super(NAME,param1);
         SetUpCostNoticeWin(param1).showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         SetUpCostNoticeWin(viewComponent).initBox(MainData.getInstance().closeGoldNoticeData);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().closeGoldNoticeData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_SET_COSTNOTICE:
               if(viewComponent.stage)
               {
                  SetUpCostNoticeWin(viewComponent).initBox(MainData.getInstance().closeGoldNoticeData);
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SET_COSTNOTICE];
      }
   }
}


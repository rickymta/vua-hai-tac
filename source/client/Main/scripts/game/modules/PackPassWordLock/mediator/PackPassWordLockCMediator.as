package game.modules.PackPassWordLock.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.PackPassWordLock.view.PackPassWordLockC;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PackPassWordLockCMediator extends PirateMediator
   {
      
      public static const NAME:String = "PackPassWordLockCMediator";
      
      private var view:PackPassWordLockC;
      
      public function PackPassWordLockCMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as PackPassWordLockC;
         this.view.addEventListener(ModuleEvent.modulePart_Show,this.moduleShowEvent);
      }
      
      private function moduleShowEvent(param1:ModuleEvent) : void
      {
         super.checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().packPassWordLockData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PACKPASSWORDLOCK_INITPASSWORD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PACKPASSWORDLOCK_INITPASSWORD:
               this.view.returnInitPassword(param1.getBody() as SocketDataEvent);
         }
      }
   }
}


package game.modules.PackPassWordLock.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.PackPassWordLock.view.PackPassWordLockE;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PackPassWordLockEMediator extends PirateMediator
   {
      
      public static const NAME:String = "PackPassWordLockEMediator";
      
      private var view:PackPassWordLockE;
      
      public function PackPassWordLockEMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as PackPassWordLockE;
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
         return [NoticeConst.PACKPASSWORDLOCK_UNLOCK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PACKPASSWORDLOCK_UNLOCK:
               this.view.returnUnLock(param1.getBody() as SocketDataEvent);
         }
      }
   }
}


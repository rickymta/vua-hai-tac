package game.modules.PackPassWordLock.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.PackPassWordLock.view.PackPassWordLockG;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PackPassWordLockGMediator extends PirateMediator
   {
      
      public static const NAME:String = "PackPassWordLockGMediator";
      
      private var view:PackPassWordLockG;
      
      public function PackPassWordLockGMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as PackPassWordLockG;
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
         return [NoticeConst.PACKPASSWORDLOCK_PASSWORDRESET];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PACKPASSWORDLOCK_PASSWORDRESET:
               this.view.returnPassWordReset(param1.getBody() as SocketDataEvent);
         }
      }
   }
}


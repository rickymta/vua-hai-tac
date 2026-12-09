package game.modules.PackPassWordLock.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.PackPassWordLock.view.PackPassWordLockA;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PackPassWordLockAMediator extends PirateMediator
   {
      
      public static const NAME:String = "PackPassWordLockAMediator";
      
      private var view:PackPassWordLockA;
      
      public function PackPassWordLockAMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as PackPassWordLockA;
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
         return [NoticeConst.PACKPASSWORDLOCK_SETSTATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PACKPASSWORDLOCK_SETSTATE:
               this.view.returnSetState(param1.getBody() as String);
         }
      }
   }
}


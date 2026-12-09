package taskActivity.mediators
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import taskActivity.view.TaskActivityWindow;
   
   public class TaskActivityMediator extends PirateMediator
   {
      
      public static const NAME:String = "TaskActivityMediator";
      
      public var view:TaskActivityWindow;
      
      private var first:Boolean = true;
      
      public function TaskActivityMediator(param1:TaskActivityWindow)
      {
         super(NAME);
         this.view = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TASKACTIVITY_UPDATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.TASKACTIVITY_UPDATE:
               this.view.update(this.first);
               this.first = false;
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
   }
}


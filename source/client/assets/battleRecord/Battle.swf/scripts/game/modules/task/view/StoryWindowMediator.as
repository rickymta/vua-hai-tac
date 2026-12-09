package game.modules.task.view
{
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class StoryWindowMediator extends Mediator
   {
      
      public static var NAME:String = "StoryWindowMediator_Task";
      
      private var _view:StoryWindow;
      
      public function StoryWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as StoryWindow;
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
         this._view = null;
      }
   }
}


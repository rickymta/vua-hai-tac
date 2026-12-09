package game.modules.ship
{
   import game.core.scene.GameScene;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EnterBoatCommand extends SimpleCommand
   {
      
      public function EnterBoatCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.ENTER_SAILBOAT:
               GameScene.leaveSceneCheck(this.enterSailBoat);
         }
      }
      
      private function enterSailBoat(param1:Object, param2:Object = null) : void
      {
         GameScene.setCurrentScene(GameScene.SAILBOAT);
      }
   }
}


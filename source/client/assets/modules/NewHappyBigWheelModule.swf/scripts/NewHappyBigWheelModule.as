package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import newHappybigwheelmodule.mvc.model.NewHappyBigWheelProxy;
   import newHappybigwheelmodule.mvc.view.NewHappyBigWheelMediator;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class NewHappyBigWheelModule extends Sprite implements IModule
   {
      
      public function NewHappyBigWheelModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new NewHappyBigWheelProxy());
      }
      
      public function dispose() : void
      {
         AppFacade.instance.removeProxy(NewHappyBigWheelProxy.NAME);
         AppFacade.instance.removeMediator(NewHappyBigWheelMediator.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_NEWHAPPYWHEEL_GETAWARDLIST);
         AppFacade.instance.removeCommand(NoticeConst.CS_NEWHAPPYWHEEL_REFRESHGOLD);
      }
   }
}


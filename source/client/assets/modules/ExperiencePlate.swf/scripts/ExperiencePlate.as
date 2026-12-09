package
{
   import experienceplate.command.ExperiencePlateCommand;
   import experienceplate.proxy.ExperiencePlateProxy;
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class ExperiencePlate extends Sprite implements IModule
   {
      
      public function ExperiencePlate()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new ExperiencePlateProxy(ExperiencePlateProxy.NAME));
         AppFacade.instance.registerMultiCommand(ExperiencePlateCommand,NoticeConst.CS_EXPERIENCE_PLATE_INIT,NoticeConst.CS_EXPERIENCE_PLATE_START,NoticeConst.CS_EXPERIENCE_PLATE_RECIEVE_EXP,NoticeConst.CS_EXPERIENCE_PLATE_BATCH);
      }
      
      public function dispose() : void
      {
      }
   }
}


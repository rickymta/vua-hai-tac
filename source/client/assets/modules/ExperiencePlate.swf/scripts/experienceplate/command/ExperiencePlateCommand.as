package experienceplate.command
{
   import experienceplate.proxy.ExperiencePlateProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ExperiencePlateCommand extends SimpleCommand
   {
      
      public function ExperiencePlateCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ExperiencePlateProxy = facade.retrieveProxy(ExperiencePlateProxy.NAME) as ExperiencePlateProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_EXPERIENCE_PLATE_INIT:
               _loc2_.init();
               break;
            case NoticeConst.CS_EXPERIENCE_PLATE_START:
               _loc2_.start();
               break;
            case NoticeConst.CS_EXPERIENCE_PLATE_RECIEVE_EXP:
               _loc2_.recieveExp(int(param1.getBody()));
               break;
            case NoticeConst.CS_EXPERIENCE_PLATE_BATCH:
               _loc2_.batch(param1.getBody().times,param1.getBody().count);
         }
      }
   }
}


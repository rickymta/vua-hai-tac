package captain.mvc.commands
{
   import captain.mvc.proxy.Captaion_Connect_Proxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CaptainCommand extends SimpleCommand
   {
      
      public function CaptainCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Captaion_Connect_Proxy = AppFacade.instance.retrieveProxy(Captaion_Connect_Proxy.NAME) as Captaion_Connect_Proxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CAPTAIN_SAIL:
               _loc2_.sail();
               break;
            case NoticeConst.CS_CAPTAIN_SAILBYGOLD:
               _loc2_.sailByGold();
               break;
            case NoticeConst.CS_CAPTAIN_ANSWERQUESTION:
               _loc2_.answerQuestion(param1.getBody());
         }
      }
   }
}


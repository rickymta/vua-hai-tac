package answerActivity.command
{
   import answerActivity.proxy.AnswerProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AnswerCommand extends SimpleCommand
   {
      
      public function AnswerCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:AnswerProxy = facade.retrieveProxy(AnswerProxy.NAME) as AnswerProxy;
         switch(param1.getName())
         {
            case NoticeConst.TOGET_ANSWER_INFO:
               _loc2_.getAnswerInfo();
               break;
            case NoticeConst.ANSER_QUESTION:
               _loc3_ = param1.getBody();
               _loc2_.answerAsk(_loc3_.queId,_loc3_.ansId);
         }
      }
   }
}


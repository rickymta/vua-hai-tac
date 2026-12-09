package format.command
{
   import format.proxy.ExpeditionWordFormatProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ExpeditionWordFormatCommand extends SimpleCommand
   {
      
      public function ExpeditionWordFormatCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ExpeditionWordFormatProxy = facade.retrieveProxy(ExpeditionWordFormatProxy.NAME) as ExpeditionWordFormatProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_EXPEDITIONWORDFORMAT:
               _loc2_.formatInfo(_loc3_);
               break;
            case NoticeConst.CS_CHANGFORMATHEROS:
               _loc2_.changeFormatHeros(_loc3_);
               break;
            case NoticeConst.CS_STARTNEWEXPEDITIONWORD:
               _loc2_.getNewInfo(_loc3_);
               break;
            case NoticeConst.CS_GETWORLDFORMATION:
               _loc2_.getNewFormatInfo();
         }
      }
   }
}


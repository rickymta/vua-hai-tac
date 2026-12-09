package gemSignature.command
{
   import game.mvc.NoticeConst;
   import gemSignature.proxy.GemPrintProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GemPrintCommand extends SimpleCommand
   {
      
      public function GemPrintCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GemPrintProxy = facade.retrieveProxy(GemPrintProxy.NAME) as GemPrintProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_GEM_PRINTINFO:
               _loc2_.getGemPrintInfo();
               break;
            case NoticeConst.CS_GEM_PRINT:
               _loc2_.gemPrint(_loc3_ as int);
               break;
            case NoticeConst.CS_GEM_SMITH:
         }
      }
   }
}


package tavern.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import tavern.mvc.proxy.TavernProxy;
   
   public class TavernHerosCommand extends SimpleCommand
   {
      
      public function TavernHerosCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         switch(param1.getName())
         {
            case NoticeConst.CS_RECRUITHERO:
               TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).recruitHero(_loc2_);
               break;
            case NoticeConst.CS_ACTIVETHERO:
               TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).addPrestigeHero(_loc2_);
               break;
            case NoticeConst.CS_FIREHERO:
               TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).fireHero(_loc2_);
         }
      }
   }
}


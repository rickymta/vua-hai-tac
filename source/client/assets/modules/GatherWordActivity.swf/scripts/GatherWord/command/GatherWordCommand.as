package GatherWord.command
{
   import GatherWord.proxy.GatherWodrProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GatherWordCommand extends SimpleCommand
   {
      
      public function GatherWordCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GatherWodrProxy = facade.retrieveProxy(GatherWodrProxy.NAME) as GatherWodrProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GATHERWORDACTIVITY:
               _loc2_.convert(_loc3_);
         }
         _loc2_.convert(_loc3_);
      }
   }
}


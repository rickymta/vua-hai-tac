package game.modules.seaSoul.command
{
   import game.modules.seaSoul.proxy.SeaSoulProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SeaSoulCommand extends SimpleCommand
   {
      
      public function SeaSoulCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SeaSoulProxy = facade.retrieveProxy(SeaSoulProxy.NAME) as SeaSoulProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_OPEN_NEXT_SOUL_PALACE:
               _loc2_.openNextPalace();
               break;
            case NoticeConst.CS_REFINE_SEASOUL:
               _loc2_.refineSeaSoul(_loc3_ as int);
               break;
            case NoticeConst.CS_LIGHTEN_STARFISH:
               _loc2_.lightenStar(_loc3_.id,_loc3_.canOpen,_loc3_.cost);
               break;
            case NoticeConst.CS_LIGHTEN_PALACE:
               _loc2_.lightenPalace(_loc3_.id,_loc3_.canOpen,_loc3_.cost);
         }
      }
   }
}


package game.modules.rideDecoration.command
{
   import game.modules.rideDecoration.proxy.DecorationProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DecorationCommand extends SimpleCommand
   {
      
      public function DecorationCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:DecorationProxy = facade.retrieveProxy(DecorationProxy.NAME) as DecorationProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_EQUIP_DECORATION:
               _loc2_.equipDecoration(_loc3_.pos,_loc3_.id);
               break;
            case NoticeConst.CS_REINFORCE_DECORATION:
               _loc2_.reinforcePosition(_loc3_.pos,_loc3_.type);
               break;
            case NoticeConst.CS_DECORATIONDEFTNATURE:
               _loc2_.refreshNature(_loc3_);
               break;
            case NoticeConst.CS_DECORATIONREPLACE:
               _loc2_.replace(_loc3_);
               break;
            case NoticeConst.CS_HOUSEDECORATIONINHERIT:
               _loc2_.inHeritData(_loc3_);
         }
      }
   }
}


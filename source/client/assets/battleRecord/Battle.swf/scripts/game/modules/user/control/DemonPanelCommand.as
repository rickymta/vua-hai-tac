package game.modules.user.control
{
   import game.modules.user.model.DemonPanelProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DemonPanelCommand extends SimpleCommand
   {
      
      public function DemonPanelCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:DemonPanelProxy = facade.retrieveProxy(DemonPanelProxy.NAME) as DemonPanelProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SPIRIT_EQUIP:
               _loc3_ = param1.getBody();
               _loc2_.getEquip(_loc3_);
         }
      }
   }
}


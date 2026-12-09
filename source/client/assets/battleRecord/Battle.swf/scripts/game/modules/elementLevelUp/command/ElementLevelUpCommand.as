package game.modules.elementLevelUp.command
{
   import game.modules.elementLevelUp.proxy.ElementLevelUpProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ElementLevelUpCommand extends SimpleCommand
   {
      
      public function ElementLevelUpCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ElementLevelUpProxy = facade.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_ELEMENT_FUSE:
               _loc2_.fuseElement(_loc3_.targetId,_loc3_.fusedId,_loc3_.hid);
               break;
            case NoticeConst.CS_ELEMENT_FUSE_ALL:
               _loc2_.fuseAllHandler(_loc3_.elementId,_loc3_.hid);
               break;
            case NoticeConst.CS_BUY_ELEMENT_EXP:
               _loc2_.buyExp(_loc3_);
               break;
            case NoticeConst.CS_ELEMENT_AUTO_POUR:
               _loc2_.pourExp(_loc3_.elementId,_loc3_.hid);
               break;
            case NoticeConst.CS_BUY_ELEMENT_NUMS:
               _loc2_.getBuyNums();
         }
      }
   }
}


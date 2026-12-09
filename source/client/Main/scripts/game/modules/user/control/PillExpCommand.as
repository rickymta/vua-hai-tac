package game.modules.user.control
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PillExpCommand extends SimpleCommand
   {
      
      public function PillExpCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:HeroEquipItemProxy = facade.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_PILL_EXP:
               _loc2_ = param1.getBody() as Array;
               if(!_loc2_ || _loc2_.length < 2)
               {
                  return;
               }
               _loc3_.addPillExp(_loc2_[0],_loc2_[1]);
         }
      }
   }
}


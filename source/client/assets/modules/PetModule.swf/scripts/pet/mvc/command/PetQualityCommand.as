package pet.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import pet.mvc.proxy.PetNetProxy;
   
   public class PetQualityCommand extends SimpleCommand
   {
      
      public function PetQualityCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PetNetProxy = facade.retrieveProxy(PetNetProxy.NAME) as PetNetProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PET_REFRESHQUALIFICATIONS:
               _loc2_.refreshQualifications(_loc3_.petID,_loc3_.tempID);
               break;
            case NoticeConst.CS_PET_COMMITREFRESH:
               _loc2_.commitFresh(int(_loc3_));
               break;
            case NoticeConst.CS_PET_ROLLBACKREFRESH:
               _loc2_.rollBackFresh(int(_loc3_));
               break;
            case NoticeConst.CS_PET_HERITAGEQUALITY:
               _loc2_.petQualityInherit(_loc3_.src,_loc3_.aim,_loc3_.type);
               break;
            case NoticeConst.CS_HIGHQUALITYPET:
               _loc2_.petHighQuality(_loc3_);
         }
      }
   }
}


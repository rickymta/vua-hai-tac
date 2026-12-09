package captain.mvc.commands
{
   import captain.mvc.proxy.VassalProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class VassalCommand extends SimpleCommand
   {
      
      public function VassalCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:VassalProxy = AppFacade.instance.retrieveProxy(VassalProxy.NAME) as VassalProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_VASSAL_TRAIN:
               _loc2_.trainVassal(_loc3_.projectID,_loc3_.vassalID);
               break;
            case NoticeConst.CS_VASSAL_RELIEVE:
               _loc2_.releaseVassal(int(_loc3_));
               break;
            case NoticeConst.CS_GETVASSALSDATA:
               _loc2_.getVassalData();
         }
      }
   }
}


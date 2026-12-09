package astrolabe.commands
{
   import astrolabe.proxy.AstrolabeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AstrolabeCommand extends SimpleCommand
   {
      
      public function AstrolabeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:AstrolabeProxy = facade.retrieveProxy(AstrolabeProxy.NAME) as AstrolabeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ASTROLABE_INIT:
               _loc2_.init();
               break;
            case NoticeConst.CS_ASTROLABE_UPGRADE_MAIN:
               _loc2_.upgradeMain();
               break;
            case NoticeConst.CS_ASTROLABE_UPGRADE_DOWER:
               _loc2_.upgradeDower(param1.getBody().trayID,param1.getBody().starID);
               break;
            case NoticeConst.CS_ASTROLABE_CHANAGE_TRAY:
               _loc2_.changeTray(param1.getBody().id as int,param1.getBody().isMain as Boolean);
               break;
            case NoticeConst.CS_ASTROLABE_MOUNT:
               _loc2_.mount();
               break;
            case NoticeConst.CS_ASTROLABE_DEMOUNT:
               _loc2_.demount();
               break;
            case NoticeConst.CS_ASTROLABE_BUY:
               _loc2_.buy(param1.getBody() as int);
               break;
            case NoticeConst.CS_ASTROLABE_TAKE:
               _loc2_.take();
               break;
            case NoticeConst.CS_ASTROLABE_RESET_TALEN_AST:
               _loc2_.reset(param1.getBody());
         }
      }
   }
}


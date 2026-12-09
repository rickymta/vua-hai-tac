package mvc.commands
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mvc.proxys.CrystalProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CrystalCommand extends SimpleCommand
   {
      
      public static const NAME:String = "CrystalCommand";
      
      public function CrystalCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(CrystalProxy.NAME))
         {
            AppFacade.instance.registerProxy(new CrystalProxy());
         }
         var _loc2_:CrystalProxy = facade.retrieveProxy(CrystalProxy.NAME) as CrystalProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_CRYSTAL_GETINFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.CS_CRYSTAL_CREATE:
               _loc2_.create();
               break;
            case NoticeConst.CS_ALLYUELI_CRYSTALLPROXY:
               _loc2_.allYueliFinish();
               break;
            case NoticeConst.CS_ALLGOLD_CRYSTALLPROXY:
               _loc2_.allGoldFinish();
               break;
            case NoticeConst.CS_CRYSTAL_UPGRADE:
               if(int(_loc3_[0]) == 2)
               {
                  _loc2_.upgradeByGoldToMax(int(_loc3_[1]));
               }
               else
               {
                  _loc2_.upgrade(int(_loc3_[0]),int(_loc3_[1]));
               }
               break;
            case NoticeConst.CS_CRYSTAL_HARVEST:
               _loc2_.harvest();
               break;
            case NoticeConst.CS_CRYSTALEQUIPPANEL:
               _loc2_.crystalRecast(_loc3_);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}


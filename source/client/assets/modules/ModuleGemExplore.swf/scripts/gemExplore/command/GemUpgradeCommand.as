package gemExplore.command
{
   import game.mvc.NoticeConst;
   import gemExplore.proxy.GemIntegralProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GemUpgradeCommand extends SimpleCommand
   {
      
      public function GemUpgradeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GemIntegralProxy = facade.retrieveProxy(GemIntegralProxy.NAME) as GemIntegralProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GEM_INTEGRAL_INFO:
               _loc2_.getGemIntegralInfo();
               break;
            case NoticeConst.CS_GEM_INTEGRAL_EXPLODE:
               _loc2_.explodeGem(_loc3_.space,_loc3_.pointStr,_loc3_.totalScore,_loc3_.totalExp,_loc3_.point,_loc3_.totalCream);
               break;
            case NoticeConst.CS_GEM_INTEGRAL_UPGRADE:
               _loc2_.upgrade();
         }
      }
   }
}


package strengthen.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class StrenghFruitCommand extends SimpleCommand
   {
      
      public function StrenghFruitCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_FRUIT_MERGE:
               _loc2_.mergeFruit(_loc3_);
               break;
            case NoticeConst.CS_FRUIT_MERGEALL:
               _loc2_.mergeFruitAll(_loc3_);
               break;
            case NoticeConst.CS_APPLELEVELUPBYEXP:
               _loc2_.appleLevelUp(_loc3_);
               break;
            case NoticeConst.CS_COMPOSITIONFRUIT:
               _loc2_.appleComposition(_loc3_);
               break;
            case NoticeConst.CS_FUSIONDEVILFRUIT:
               _loc2_.appleFusion(_loc3_);
               break;
            case NoticeConst.CS_FUSIONDEVILFRUITSPLIT:
               _loc2_.spiltDevilFusion(_loc3_);
         }
      }
   }
}


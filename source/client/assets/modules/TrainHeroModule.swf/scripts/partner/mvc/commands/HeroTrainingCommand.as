package partner.mvc.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import partner.mvc.proxy.HeroTrainingProxy;
   
   public class HeroTrainingCommand extends SimpleCommand
   {
      
      public function HeroTrainingCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         _loc2_ = param1.getBody();
         var _loc3_:HeroTrainingProxy = facade.retrieveProxy(HeroTrainingProxy.NAME) as HeroTrainingProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_HERO_STOPTRAIN:
               _loc3_.stopTrain(int(_loc2_));
               break;
            case NoticeConst.CS_HERO_OPENTRAINSLOT:
               _loc3_.openTrainingSlot();
               break;
            case NoticeConst.CS_HERO_RAPID:
               _loc3_.rapid(int(_loc2_));
               break;
            case NoticeConst.CS_HERO_RAPIDTEN:
               _loc3_.rapidTen(int(_loc2_));
               break;
            case NoticeConst.CS_HERO_RAPIDBYGOLD:
               _loc3_.rapidByGold(int(_loc2_));
               break;
            case NoticeConst.CS_HERO_CHANGE_TRAINMODE:
               _loc3_.changeMode(_loc2_.hid,_loc2_.model,_loc2_.time);
               break;
            case NoticeConst.CS_TRAINHERO_LEVELUP:
               _loc4_ = int(_loc2_);
               _loc3_.trainLvUp(_loc4_);
         }
      }
   }
}


package game.modules.user.command
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.modules.user.model.HeroEquipItemProxy;
   import game.modules.user.model.RequestSendGoldADT;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public final class SendGoldToHeroCommand extends SimpleCommand
   {
      
      public function SendGoldToHeroCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:HeroDetailData = null;
         var _loc4_:HeroEquipItemProxy = null;
         var _loc2_:RequestSendGoldADT = param1.getBody() as RequestSendGoldADT;
         if(_loc2_)
         {
            _loc3_ = MainData.getInstance().groupData.indexHeroByid(_loc2_.hid);
            if(_loc3_)
            {
               _loc4_ = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
               _loc4_.addGoodWillByGold(_loc2_);
            }
         }
      }
   }
}


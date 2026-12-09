package
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   import recharge.command.ChargingCommand;
   import recharge.proxy.ChargingProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class RechargeIncentive extends UISprite implements IModule
   {
      
      public function RechargeIncentive()
      {
         super();
      }
      
      public function ChargingRewardModule() : *
      {
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CHARITY_GETCHARITYINFO);
         AppFacade.instance.removeCommand(NoticeConst.CHARITY_FETCH);
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new ChargingProxy());
         AppFacade.instance.registerCommand(NoticeConst.CHARITY_GETCHARITYINFO,ChargingCommand);
         AppFacade.instance.registerCommand(NoticeConst.CHARITY_FETCH,ChargingCommand);
      }
   }
}


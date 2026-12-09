package spirit.mvc.command
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.proxy.SpiritNetProxy;
   import util.Globalization;
   
   public class SpiritSceneCommand extends SimpleCommand
   {
      
      public function SpiritSceneCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SPIRIT_SCENE_OPENFORESTSLOT:
               this.openForestSlot();
               break;
            case NoticeConst.CS_SPIRIT_SCENE_GETHUNTREWARD:
               this.sendHuntReward();
               break;
            case NoticeConst.CS_SPIRIT_GETGROUPINFO:
               this.freshSpiritData();
         }
      }
      
      private function openForestSlot() : void
      {
         var needGold:int = 0;
         var okHandler:Function = null;
         okHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.48"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
               return;
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            var _loc1_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc1_.openForestSlot();
         };
         var vipDt:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         var proxy:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         if(proxy.getSpiritForestMaxSlots() <= proxy.getSpiritForestCurSlots())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.46"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         needGold = proxy.getOpenSlotNeedGold(proxy.getSpiritForestCurSlots());
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.47"),needGold),okHandler,null,0,true);
      }
      
      private function sendHuntReward() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:Boolean = _loc1_.getForestCanReward();
         var _loc3_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         if(_loc2_)
         {
            _loc3_.getHuntReward();
         }
      }
      
      private function freshSpiritData() : void
      {
         var _loc1_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         _loc1_.getSpiritInfo();
      }
   }
}


package recharge.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.charity.manager.Charity;
   import game.modules.charity.manager.CharityManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ChargingProxy extends Proxy
   {
      
      public static const NAME:String = "ChargingProxy";
      
      public function ChargingProxy()
      {
         super(NAME);
      }
      
      public function getCharityInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CHARGING_GETCHARITYINFO,this.getCharityInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHARGING_GETCHARITYINFO,new SocketCallback(NetConst.CS_CHARGING_GETCHARITYINFO));
      }
      
      private function getCharityInfoResult(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc2_:Object = param1.data.va_charity_info.val_ret;
         var _loc3_:Array = CharityManager.getInstance().canReceiveList();
         var _loc4_:int = int(_loc3_.length);
         for(_loc5_ in _loc2_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               if((_loc3_[_loc6_] as Charity).id == int(_loc5_))
               {
                  (_loc3_[_loc6_] as Charity).received = true;
               }
               _loc6_++;
            }
         }
         CharityManager.getInstance().charity = int(param1.data.sum_gold);
         facade.sendNotification(NoticeConst.SC_CHARITY_GETCHARITYINFO);
      }
      
      public function fetch(param1:int, param2:String) : void
      {
         if(!CharityManager.getInstance().canReceive())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("charging.2"),
               "runTime":4
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_CHARITY_FETCHCHARITYAFTEROPENSERVER,this.fetchResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHARITY_FETCHCHARITYAFTEROPENSERVER,new SocketCallback(NetConst.CS_CHARITY_FETCHCHARITYAFTEROPENSERVER,[param1,param2]),param1);
      }
      
      private function fetchResult(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         if(param1.data.ret == "full")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("charging.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.belly);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.experience);
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.prestige);
            for(_loc2_ in param1.data.bag)
            {
               _loc7_ = ItemFactory.creatItem(param1.data.bag[_loc2_]);
               MainData.getInstance().bagData.setGridItem(_loc2_,_loc7_);
            }
            _loc3_ = int(param1.callbackParames[0]);
            _loc4_ = CharityManager.getInstance().canReceiveList();
            MainData.getInstance().charityData.receivedAward.push(_loc3_);
            _loc5_ = int(_loc4_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               if((_loc4_[_loc6_] as Charity).id == _loc3_)
               {
                  (_loc4_[_loc6_] as Charity).received = true;
               }
               _loc6_++;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":param1.callbackParames[1],
               "runTime":4,
               "offsetX":100,
               "offsetY":-50
            });
            facade.sendNotification(NoticeConst.SC_CHARITY_GETCHARITYINFO);
            return;
         }
      }
   }
}


package ordeal.mvc.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.PertnerInfo;
   import ordeal.mvc.data.RewardData;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PertnerOrdealGiftProxy extends Proxy
   {
      
      public static const NAME:String = "ordeal.mvc.proxy.PertnerOrdealGiftProxy";
      
      public function PertnerOrdealGiftProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getBossGift(param1:Object) : void
      {
         var _loc2_:int = int(param1) + 1;
         var _loc3_:int = LevelInfo.getInstance().level + 1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_FETCHPASSPRIZE,this.onGetBossGiftCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_FETCHPASSPRIZE,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_FETCHPASSPRIZE,[_loc2_,_loc3_]),_loc3_,_loc2_);
      }
      
      private function onGetBossGiftCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:PertnerInfo = null;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:RewardData = null;
         var _loc8_:* = undefined;
         var _loc9_:Item = null;
         var _loc10_:int = 0;
         var _loc11_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_FETCHPASSPRIZE,this.onGetBossGiftCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = new PertnerInfo(param1.data.userInfo);
            LevelInfo.getInstance().pertnerData = _loc2_;
            _loc3_ = param1.data.bagInfo;
            _loc4_ = "";
            _loc5_ = param1.callbackParames[1] - 1;
            _loc6_ = param1.callbackParames[0] - 1;
            _loc7_ = LevelInfo.getInstance().levelList[_loc5_].rewardList[_loc6_];
            if(_loc7_.bellyNum > 0)
            {
               _loc4_ += StringUtil.substitute(Globalization.getString("peakedness.60"),StringUtil.substitute(Globalization.getString("pertnerOrdeal.10"),_loc7_.bellyNum) + "\n");
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc7_.bellyNum;
            }
            if(_loc7_.trialNum > 0)
            {
               _loc4_ += StringUtil.substitute(Globalization.getString("peakedness.60"),StringUtil.substitute(Globalization.getString("pertnerOrdeal.11"),_loc7_.trialNum) + "\n");
            }
            for(_loc8_ in _loc3_)
            {
               if(_loc3_[_loc8_].item_template_id)
               {
                  _loc9_ = MainData.getInstance().bagData.getGridItem(_loc8_);
                  _loc10_ = 0;
                  if(_loc9_)
                  {
                     _loc10_ = int(_loc9_.item_num);
                  }
                  _loc11_ = ItemFactory.creatItem(_loc3_[_loc8_]);
                  _loc4_ += StringUtil.substitute(Globalization.getString("peakedness.60"),MessageReceive.getItemColorName(_loc3_[_loc8_].item_template_id) + "*" + (_loc3_[_loc8_].item_num - _loc10_) + "\n");
                  MainData.getInstance().bagData.setGridItem(_loc8_,_loc11_);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc4_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_PERTNERORDEAL_GET_BOSS_GIFT,_loc5_);
         }
      }
      
      public function initGift(param1:Object) : void
      {
         sendNotification(NoticeConst.SC_PERTNERORDEAL_GIFT_INIT,param1);
      }
   }
}


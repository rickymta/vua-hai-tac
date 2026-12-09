package peakedness.mvc.proxy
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
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PeakednessBoxProxy extends Proxy
   {
      
      public static const NAME:String = "peakedness.mvc.proxy.PeakednessBoxProxy";
      
      public function PeakednessBoxProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getStarReward(param1:Object) : void
      {
         var _loc2_:int = int(param1.type);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_BOX_GETSTARREWARD,this.onGetStarRewardCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_BOX_GETSTARREWARD,new SocketCallback(NetConst.RE_PEAKEDNESS_BOX_GETSTARREWARD),_loc2_);
      }
      
      private function onGetStarRewardCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = "";
            for(_loc4_ in _loc2_)
            {
               if(_loc2_[_loc4_].item_template_id)
               {
                  _loc5_ = MainData.getInstance().bagData.getGridItem(_loc4_);
                  _loc6_ = 0;
                  if(_loc5_)
                  {
                     _loc6_ = int(_loc5_.item_num);
                  }
                  _loc7_ = ItemFactory.creatItem(_loc2_[_loc4_]);
                  _loc3_ += MessageReceive.getItemColorName(_loc2_[_loc4_].item_template_id) + "*" + (_loc2_[_loc4_].item_num - _loc6_) + "，";
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc7_);
               }
            }
            _loc3_ = _loc3_.slice(0,_loc3_.length - 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakedness.60"),_loc3_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_BOX_GETSTARREWARD,this.onGetStarRewardCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_BOX_GETSTARREWARD);
         }
      }
   }
}


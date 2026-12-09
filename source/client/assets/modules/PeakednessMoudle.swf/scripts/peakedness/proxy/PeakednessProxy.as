package peakedness.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PeakednessProxy extends Proxy
   {
      
      public static const NAME:String = "PeakednessProxy";
      
      internal var worldpeakchargeshop:Object = {};
      
      internal var worldpeakpopularshop:Object = {};
      
      internal var worldpeakfriendshop:Object = {};
      
      public function PeakednessProxy()
      {
         var _loc3_:XML = null;
         super(NAME);
         var _loc1_:XMLList = XmlManager.peak_honor_shop.children();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length())
         {
            _loc3_ = _loc1_[_loc2_];
            if(int(_loc3_.@type) == 1)
            {
               this.worldpeakchargeshop[int(_loc3_.@id)] = 0;
            }
            else if(int(_loc3_.@type) == 2)
            {
               this.worldpeakpopularshop[int(_loc3_.@id)] = 0;
            }
            else
            {
               this.worldpeakfriendshop[int(_loc3_.@id)] = 0;
            }
            _loc2_++;
         }
      }
      
      public function getInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGESHOP_EXCHANGSHOPINFO,this.getInfoReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGESHOP_EXCHANGSHOPINFO,new SocketCallback(NetConst.RE_EXCHANGESHOP_EXCHANGSHOPINFO,[param1]),param1);
      }
      
      private function getInfoReturn(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGESHOP_EXCHANGSHOPINFO,this.getInfoReturn);
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            if(_loc2_ == "worldpeakchargeshop")
            {
               for(_loc3_ in param1.data.exitem_info)
               {
                  this.worldpeakchargeshop[_loc3_] = param1.data.exitem_info[_loc3_];
               }
               sendNotification(NoticeConst.SC_PEAKEDNESS_GETINFO,[param1.data.charge_gold,param1.data.charge_points,this.worldpeakchargeshop]);
            }
            else if(_loc2_ == "worldpeakpopularshop")
            {
               for(_loc3_ in param1.data.exitem_info)
               {
                  this.worldpeakpopularshop[_loc3_] = param1.data.exitem_info[_loc3_];
               }
               sendNotification(NoticeConst.SC_PEAKEDNESS_GETINFO,[param1.data.charge_points,this.worldpeakpopularshop]);
            }
            else
            {
               for(_loc3_ in param1.data.exitem_info)
               {
                  this.worldpeakfriendshop[_loc3_] = param1.data.exitem_info[_loc3_];
               }
               sendNotification(NoticeConst.SC_PEAKEDNESS_GETINFO,[param1.data.charge_points,this.worldpeakfriendshop]);
            }
         }
      }
      
      public function exchangeInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGESHOP_EXITEM,this.exchangeInfoReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGESHOP_EXITEM,new SocketCallback(NetConst.RE_EXCHANGESHOP_EXITEM,[param1]),param1[0],param1[1][0],param1[1][2]);
      }
      
      private function exchangeInfoReturn(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGESHOP_EXITEM,this.exchangeInfoReturn);
         if(param1.error == "ok")
         {
            if(param1.data == "err_bagfull")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.15"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            _loc2_ = param1.callbackParames[0][0];
            if(_loc2_ == "worldpeakchargeshop")
            {
               for(_loc7_ in param1.data.exitem_info)
               {
                  this.worldpeakchargeshop[_loc7_] = param1.data.exitem_info[_loc7_];
               }
               sendNotification(NoticeConst.SC_PEAKEDNESS_GETINFO,[param1.data.charge_gold,param1.data.charge_points,this.worldpeakchargeshop]);
            }
            else if(_loc2_ == "worldpeakpopularshop")
            {
               for(_loc7_ in param1.data.exitem_info)
               {
                  this.worldpeakpopularshop[_loc7_] = param1.data.exitem_info[_loc7_];
               }
               sendNotification(NoticeConst.SC_PEAKEDNESS_GETINFO,[param1.data.charge_points,this.worldpeakpopularshop]);
            }
            else
            {
               for(_loc7_ in param1.data.exitem_info)
               {
                  this.worldpeakfriendshop[_loc7_] = param1.data.exitem_info[_loc7_];
               }
               sendNotification(NoticeConst.SC_PEAKEDNESS_GETINFO,[param1.data.charge_points,this.worldpeakfriendshop]);
            }
            var _loc10_:int = 0;
            var _loc11_:* = param1.data.bagInfo;
            for(_loc3_ in _loc11_)
            {
               _loc8_ = int(param1.data.bagInfo[_loc3_].item_template_id);
            }
            _loc4_ = int(MainData.getInstance().bagData.userBag.numItems(_loc8_));
            for(_loc5_ in param1.data.bagInfo)
            {
               _loc9_ = ItemFactory.creatItem(param1.data.bagInfo[_loc5_]);
               MainData.getInstance().bagData.getBagByGridIndex(_loc5_).addGrid(_loc5_,_loc9_);
            }
            _loc6_ = int(MainData.getInstance().bagData.userBag.numItems(_loc8_));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakednessModule.71"),_loc9_.name,_loc6_ - _loc4_),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
   }
}


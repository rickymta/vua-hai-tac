package blacksmith.proxy
{
   import blacksmith.manage.TreasureSmithManager;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Gem;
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
   
   public class GemSmithProxy extends Proxy
   {
      
      public static const NAME:String = "blacksmith.proxy.GemSmithProxy";
      
      public var gemCreamNum:int;
      
      public var gemIntegralNum:int = 50000;
      
      public function GemSmithProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_INFO,this.refreshInfoHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EIGHT_GEM_SMITH,this.gemSmithHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_SMITH_REPLACE,this.gemSmithReplaceHandler);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GEM_INTEGRAL_INFO,this.refreshInfoHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EIGHT_GEM_SMITH,this.gemSmithHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GEM_SMITH_REPLACE,this.gemSmithReplaceHandler);
      }
      
      public function handNotice(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_GEM_INTEGRAL_POINT:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_INTEGRAL_POINT,new SocketCallback(NetConst.RE_GEM_INTEGRAL_INFO));
               break;
            case NoticeConst.CS_EIGHT_GEM_SMITH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EIGHT_GEM_SMITH,new SocketCallback(NetConst.RE_EIGHT_GEM_SMITH,[param2.itemId,param2.layer,param2.smithType]),param2.itemId,param2.smithType,param2.layer);
               break;
            case NoticeConst.CS_GEM_SMITH_REPLACE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_SMITH_REPLACE,new SocketCallback(NetConst.RE_GEM_SMITH_REPLACE,[param2.itemId,param2.layer]),param2.itemId,param2.layer);
         }
      }
      
      private function refreshInfoHandler(param1:SocketDataEvent) : void
      {
         this.gemCreamNum = int(param1.data.elite);
         this.gemIntegralNum = int(param1.data.score);
         sendNotification(NoticeConst.SC_GEM_INTEGRAL_POINT);
      }
      
      private function gemSmithHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Gem = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:* = undefined;
         var _loc9_:Object = null;
         var _loc10_:* = undefined;
         var _loc11_:Item = null;
         var _loc12_:Array = null;
         var _loc13_:String = null;
         var _loc14_:Object = null;
         var _loc15_:String = null;
         if(param1.data != false)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = param1.callbackParames[1];
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as Gem;
            _loc6_ = _loc5_.seal_general_fixed;
            _loc7_ = param1.data.fresh;
            for(_loc8_ in _loc7_)
            {
               _loc6_[_loc8_] = _loc7_[_loc8_];
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data.costgold);
            this.gemIntegralNum -= int(param1.data.costscore);
            this.gemCreamNum -= int(param1.data.costessence);
            _loc9_ = param1.data.baginfo;
            for(_loc10_ in _loc9_)
            {
               _loc11_ = ItemFactory.creatItem(_loc9_[_loc10_]);
               MainData.getInstance().bagData.setGridItem(_loc10_,_loc11_);
            }
            sendNotification(NoticeConst.SC_EIGHT_GEM_SMITH,_loc3_);
            sendNotification(NoticeConst.SC_REFRESH_GEM_INTEGRAL,{
               "integral":this.gemIntegralNum,
               "cream":this.gemCreamNum
            });
            if(_loc4_ == 2)
            {
               _loc12_ = TreasureSmithManager.getGemSmithCostByItem(_loc5_,_loc3_);
               _loc13_ = Globalization.getString("treasureSmith.43");
               for each(_loc14_ in _loc12_)
               {
                  _loc15_ = MessageReceive.getItemColorName(_loc14_.itemId);
                  _loc13_ += StringUtil.substitute(Globalization.getString("treasureSmith.44"),_loc15_,_loc14_.num);
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc13_,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.22"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function gemSmithReplaceHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Gem = null;
         var _loc5_:Array = null;
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as Gem;
            if(_loc3_ == 0)
            {
               _loc5_ = _loc4_.needReplaceLayers;
            }
            else
            {
               _loc5_ = [_loc3_];
            }
            _loc4_.seal_general_fixed = param1.data.freshinfo as Object;
            _loc4_.freshAllSealInfo(param1.data.sealinfo);
            sendNotification(NoticeConst.SC_GEM_SMITH_REPLACE,_loc5_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}


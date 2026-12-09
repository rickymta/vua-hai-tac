package blacksmith.proxy
{
   import blacksmith.manage.TreasureSmithManager;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.TreasureItem;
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
   
   public class TreasureSmithProxy extends Proxy
   {
      
      public static const NAME:String = "BlackTreasureSmithProxy";
      
      public var energyNum:int;
      
      public var freeNum:int;
      
      public function TreasureSmithProxy(param1:Object = null)
      {
         super(NAME,param1);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_SMITH_INFO,this.refreshInfoHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_SMITH,this.treasureSmithHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_SMITH_REPLACE,this.treasureSmithReplaceHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TREASURE_SEAL_TRANSFER,this.treasureSealTransferHandler);
      }
      
      public function handNotice(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_TREASURE_SMITH_INFO:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_SMITH_INFO,new SocketCallback(NetConst.RE_TREASURE_SMITH_INFO));
               break;
            case NoticeConst.CS_TREASURE_SMITH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_SMITH,new SocketCallback(NetConst.RE_TREASURE_SMITH,[param2.itemId,param2.layer,param2.smithType]),param2.itemId,param2.smithType,param2.layer);
               break;
            case NoticeConst.CS_TREASURE_SMITH_REPLACE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_SMITH_REPLACE,new SocketCallback(NetConst.RE_TREASURE_SMITH_REPLACE,[param2.itemId,param2.layer]),param2.itemId,param2.layer);
               break;
            case NoticeConst.CS_TREASURE_SEAL_TRANSFER:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TREASURE_SEAL_TRANSFER,new SocketCallback(NetConst.RE_TREASURE_SEAL_TRANSFER,[param2.srcItemID,param2.targetItemID,param2.type]),param2.srcItemID,param2.targetItemID,param2.type);
         }
      }
      
      private function refreshInfoHandler(param1:SocketDataEvent) : void
      {
         this.energyNum = int(param1.data.energy);
         this.freeNum = int(param1.data.vip_free_num);
         sendNotification(NoticeConst.SC_TREASURE_SMITH_INFO);
      }
      
      private function treasureSmithHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:TreasureItem = null;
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
            _loc5_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
            _loc6_ = _loc5_.seal_general_fixed;
            _loc7_ = param1.data.fresh;
            for(_loc8_ in _loc7_)
            {
               _loc6_[_loc8_] = _loc7_[_loc8_];
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data.costgold);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - int(param1.data.costbelly);
            this.energyNum -= int(param1.data.costenergy);
            _loc9_ = param1.data.baginfo;
            for(_loc10_ in _loc9_)
            {
               _loc11_ = ItemFactory.creatItem(_loc9_[_loc10_]);
               MainData.getInstance().bagData.setGridItem(_loc10_,_loc11_);
            }
            sendNotification(NoticeConst.SC_TREASURE_SMITH,_loc3_);
            if(_loc4_ == 2)
            {
               _loc12_ = TreasureSmithManager.getSmithCostByItem(_loc5_,_loc3_);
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
      
      private function treasureSmithReplaceHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:TreasureItem = null;
         var _loc5_:Array = null;
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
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
            sendNotification(NoticeConst.SC_TREASURE_SMITH_REPLACE,_loc5_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function treasureSealTransferHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:TreasureItem = null;
         var _loc5_:TreasureItem = null;
         var _loc6_:Object = null;
         var _loc7_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:Item = null;
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as TreasureItem;
            _loc5_ = ItemManager.getInstance().getItemInstanceByID(_loc3_) as TreasureItem;
            _loc4_.clearSealInfo();
            _loc5_.freshAllSealInfo(param1.data.seal_info_b);
            _loc5_.freshOpenSealNum();
            this.energyNum -= int(param1.data.energy);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - int(param1.data.belly);
            _loc6_ = param1.data.baginfo;
            for(_loc7_ in _loc6_)
            {
               _loc9_ = ItemFactory.creatItem(_loc6_[_loc7_]);
               MainData.getInstance().bagData.setGridItem(_loc7_,_loc9_);
            }
            _loc8_ = int(param1.callbackParames[2]);
            if(_loc8_ == 0)
            {
               --this.freeNum;
               this.freeNum = this.freeNum < 0 ? 0 : this.freeNum;
            }
            else if(_loc8_ == 1)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data.gold);
            }
            sendNotification(NoticeConst.SC_TREASURE_SEAL_TRANSFER,_loc8_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.55"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.54"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_SMITH,this.treasureSmithHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_SMITH_REPLACE,this.treasureSmithReplaceHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_SMITH_INFO,this.refreshInfoHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TREASURE_SEAL_TRANSFER,this.treasureSealTransferHandler);
      }
   }
}


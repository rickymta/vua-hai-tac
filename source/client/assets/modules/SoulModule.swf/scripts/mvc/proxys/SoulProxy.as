package mvc.proxys
{
   import game.data.*;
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
   
   public class SoulProxy extends Proxy
   {
      
      public static const NAME:String = "SoulProxy";
      
      private var soulInfo:Soul;
      
      private const BELLYGENERATE:int = 0;
      
      private const GOLDGENERATE:int = 1;
      
      public function SoulProxy()
      {
         super(NAME);
         this.soulInfo = new Soul();
      }
      
      public function grow(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SOUL_SOULGROW,this.growResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_SOULGROW,new SocketCallback(NetConst.CS_SOUL_SOULGROW,[param1]),param1);
      }
      
      private function growResult(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         if(event.error != "ok")
         {
            throw new Error("grow Result errror !");
         }
         if(event.data.ret == "ok")
         {
            this.soulInfo.va_soul = event.data.va_soul;
            if(event.callbackParames[0] == 1)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - XmlManager.juhunXML.juhun.(@id == 1).@belly;
            }
            else if(event.callbackParames[0] == 2)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - XmlManager.juhunXML.juhun.(@id == 2).@gold;
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - XmlManager.juhunXML.juhun.(@id == 3).@gold;
            }
         }
         this.sendNotification(NoticeConst.SC_SOUL_SOULGROW,this.soulInfo);
      }
      
      public function conGreenVert(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SOUL_EXCHANGEITEMBYGREEN,this.convertGreenResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_EXCHANGEITEMBYGREEN,new SocketCallback(NetConst.RE_SOUL_EXCHANGEITEMBYGREEN),param1);
      }
      
      public function convertGreenResult(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SOUL_EXCHANGEITEMBYGREEN,this.convertGreenResult);
         if(param1.error == "ok")
         {
            if(param1.data.hasOwnProperty("baginfo"))
            {
               for(_loc2_ in param1.data.baginfo)
               {
                  _loc3_ = ItemFactory.creatItem(param1.data.baginfo[_loc2_]);
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc3_);
               }
            }
            this.sendNotification(NoticeConst.SC_SOUL_GREEN_CONVERT);
         }
      }
      
      public function convert(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SOUL_CONVERT,this.convertResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_CONVERT,new SocketCallback(NetConst.CS_SOUL_CONVERT),param1);
      }
      
      private function convertResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("convert Result errror !");
         }
         if(param1.data == "ok")
         {
            this.sendNotification(NoticeConst.SC_SOUL_CONVERT);
         }
      }
      
      public function levelUpSoul() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SOUL_LEVELUPSOUL,this.levelUpSoulHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_LEVELUPSOUL,new SocketCallback(NetConst.RE_SOUL_LEVELUPSOUL));
      }
      
      private function levelUpSoulHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SOUL_LEVELUPSOUL,this.levelUpSoulHandler);
         if(param1.data.issunccess)
         {
            this.soulInfo.level = 1;
            sendNotification(NoticeConst.SC_SOUL_LEVELUPSOUL);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.79"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.80"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function generate(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SOUL_GENERATE,this.generateResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_GENERATE,new SocketCallback(NetConst.CS_SOUL_GENERATE,param1),param1[0]);
      }
      
      private function generateResult(param1:SocketDataEvent) : void
      {
         var vipCount:int = 0;
         var event:SocketDataEvent = param1;
         if(event.error != "ok")
         {
            throw new Error("generate Result errror !");
         }
         if(event.data.ret == "ok")
         {
            if(event.callbackParames[0] == this.GOLDGENERATE)
            {
               vipCount = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip).@freezaohun);
               if(this.soulInfo.vip_gold_num < vipCount)
               {
                  ++this.soulInfo.vip_gold_num;
               }
               else
               {
                  ++this.soulInfo.gold_num;
               }
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - event.callbackParames[1];
            }
            else if(event.callbackParames[0] == this.BELLYGENERATE)
            {
               ++this.soulInfo.belly_num;
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - event.callbackParames[1];
            }
            this.sendNotification(NoticeConst.SC_SOUL_GENERATE,event.data.va_soul);
         }
      }
      
      public function receive() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SOUL_RECEIVE,this.receiveResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_RECEIVE,new SocketCallback(NetConst.CS_SOUL_RECEIVE));
      }
      
      private function receiveResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("receive Result errror !");
         }
         if(param1.data.ret == "ok")
         {
            this.sendNotification(NoticeConst.SC_SOUL_RECEIVE,[param1.data.blue,param1.data.purple,param1.data.green]);
         }
      }
      
      public function creatAllSoul(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SOULAUTOMATIC,this.resultAllSoul);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOULAUTOMATIC,new SocketCallback(NetConst.RE_SOULAUTOMATIC,[param1[0]]),param1[0],param1[1]);
      }
      
      public function resultAllSoul(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         if(param1.data.ret == "ok")
         {
            _loc2_ = "";
            _loc3_ = Math.floor((MainData.getInstance().groupData.roleModle.level - 70) / 5) + 5;
            _loc3_ = _loc3_ > 12 ? 12 : _loc3_;
            _loc3_ += this.soulInfo.belly_accum;
            if(param1.data.count < _loc3_ - this.soulInfo.belly_num)
            {
               if(param1.callbackParames[0] == 1)
               {
                  _loc2_ = StringUtil.substitute(Globalization.getString("SoulW.99"),param1.data.count,_loc3_ - this.soulInfo.belly_num - param1.data.count) + "\n";
               }
               else
               {
                  _loc2_ = StringUtil.substitute(Globalization.getString("SoulW.100"),param1.data.count,_loc3_ - this.soulInfo.belly_num - param1.data.count) + "\n";
               }
            }
            else
            {
               _loc2_ = StringUtil.substitute(Globalization.getString("SoulW.101"),param1.data.count) + "\n";
            }
            param1.data.blue && (MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul + int(param1.data.blue));
            _loc2_ = _loc2_ + (Globalization.getString("SoulW.102") + param1.data.blue);
            param1.data.blue && (_loc2_);
            param1.data.purple && (MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul + int(param1.data.purple));
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("SoulW.103") + param1.data.purple);
            param1.data.purple && (_loc2_);
            param1.data.green && (MainData.getInstance().userData._greenSoul = MainData.getInstance().userData._greenSoul + int(param1.data.green));
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("expeditionWorld.107") + param1.data.green);
            param1.data.green && (_loc2_);
            param1.data.costbelly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - int(param1.data.costbelly));
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("SoulW.104") + param1.data.costbelly);
            param1.data.costbelly && (_loc2_);
            param1.data.costgold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data.costgold));
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("SoulW.105") + param1.data.costgold);
            param1.data.costgold && (_loc2_);
            this.soulInfo.belly_num += param1.data.count;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
            sendNotification(NoticeConst.SC_SOUL_ALL);
            return;
         }
         throw new Error("receive Result errror !");
      }
      
      public function info() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SOUL_INFO,this.infoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_INFO,new SocketCallback(NetConst.CS_SOUL_INFO));
      }
      
      private function infoResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("info Result errror !");
         }
         this.soulInfo.convert_rate = param1.data.convert_rate;
         this.soulInfo.belly_cfg = param1.data.belly_cfg;
         if(param1.data.ret == "ok")
         {
            this.soulInfo.blueSoul = param1.data.res.blue;
            this.soulInfo.gold_num = param1.data.res.gold_num;
            this.soulInfo.purpleSoul = param1.data.res.purple;
            this.soulInfo.greenSoul = param1.data.res.green;
            this.soulInfo.level = param1.data.res.level;
            this.soulInfo.va_soul = param1.data.res.va_soul;
            this.soulInfo.vip_gold_num = param1.data.res.vip_gold_num;
            this.soulInfo.belly_num = param1.data.res.belly_num;
            this.soulInfo.belly_accum = param1.data.res.belly_accum;
         }
         this.sendNotification(NoticeConst.SC_SOUL_INFO,this.soulInfo);
      }
      
      public function getSoulInfo() : Soul
      {
         return this.soulInfo;
      }
   }
}


package signActivity.control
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
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SignActivityDataProxy extends Proxy
   {
      
      public static const NAME:String = "signActivity.control.SignActivityDataProxy";
      
      private var _day:int;
      
      private var _recievedGift:int;
      
      public function SignActivityDataProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getSignActivityData() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GETACTIVITYSIGNDT,this.getSignActivityDataHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GETACTIVITYSIGNDT,new SocketCallback(NetConst.RE_REWARD_GETACTIVITYSIGNDT));
      }
      
      private function getSignActivityDataHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GETACTIVITYSIGNDT,this.getSignActivityDataHandler);
         if(param1.data.ret == "ok")
         {
            this._day = param1.data.day;
            this._recievedGift = param1.data.recieve;
            sendNotification(NoticeConst.SC_SIGNACTIVITY_GETSIGNDATA,this._recievedGift);
         }
      }
      
      public function recievePrize(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_RECIEVEACTIVITYPRIZE,this.recievePrizeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_RECIEVEACTIVITYPRIZE,new SocketCallback(NetConst.RE_REWARD_RECIEVEACTIVITYPRIZE,[param1]),param1);
      }
      
      private function recievePrizeHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_RECIEVEACTIVITYPRIZE,this.recievePrizeHandler);
         if(param1.data.ret == "ok")
         {
            if(param1.data.day)
            {
               this._day = param1.data.day;
               this._recievedGift = param1.data.recieve;
            }
            else
            {
               this._recievedGift = 1 << int(param1.callbackParames[0]) | this._recievedGift;
            }
            _loc2_ = Globalization.getString("sign.1");
            param1.data.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.belly));
            _loc2_ = _loc2_ + ("\n" + Globalization.beili + " +" + param1.data.belly);
            param1.data.belly && (_loc2_);
            param1.data.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.experience));
            _loc2_ = _loc2_ + ("\n" + Globalization.yueli + " +" + param1.data.experience);
            param1.data.experience && (_loc2_);
            param1.data.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.gold));
            _loc2_ = _loc2_ + ("\n" + Globalization.jinbi + " +" + param1.data.gold);
            param1.data.gold && (_loc2_);
            param1.data.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.execution));
            _loc2_ = _loc2_ + ("\n" + Globalization.xingdongli + " +" + param1.data.execution);
            param1.data.execution && (_loc2_);
            param1.data.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.prestige));
            _loc2_ = _loc2_ + ("\n" + Globalization.shengwang + " +" + param1.data.prestige);
            param1.data.prestige && (_loc2_);
            for(_loc3_ in param1.data.grid)
            {
               _loc4_ = 0;
               _loc5_ = MainData.getInstance().bagData.userBag.getGridByIndex(_loc3_);
               if(_loc5_)
               {
                  _loc4_ = int(_loc5_.item_num);
               }
               MainData.getInstance().bagData.setGridItem(_loc3_,ItemFactory.creatItem(param1.data.grid[_loc3_]));
               _loc2_ += "\n" + MessageReceive.getItemColorName(param1.data.grid[_loc3_].item_template_id) + "*" + (param1.data.grid[_loc3_].item_num - _loc4_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
            sendNotification(NoticeConst.SC_SIGNACTIVITY_GETSIGNDATA,this._recievedGift);
         }
      }
      
      public function getRecieveInfo() : int
      {
         return this._recievedGift;
      }
      
      public function getLoginDay() : int
      {
         return this._day;
      }
   }
}


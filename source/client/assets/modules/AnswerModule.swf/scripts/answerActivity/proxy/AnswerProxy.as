package answerActivity.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class AnswerProxy extends Proxy
   {
      
      public static const NAME:String = "AnswerProxy";
      
      public function AnswerProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getAnswerInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETANSWER_INFO,this.getAnswerInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETANSWER_INFO,new SocketCallback(NetConst.RE_GETANSWER_INFO));
      }
      
      private function getAnswerInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETANSWER_INFO,this.getAnswerInfoHandler);
         if(param1.data != "err")
         {
            sendNotification(NoticeConst.RE_TOGET_ANSWER_INFO,param1.data);
         }
      }
      
      public function answerAsk(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ANSWER_ASK,this.answerAskHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ANSWER_ASK,new SocketCallback(NetConst.RE_ANSWER_ASK),param1,param2);
      }
      
      private function answerAskHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ANSWER_ASK,this.answerAskHandler);
         if(param1.data != "err")
         {
            _loc2_ = "";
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
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("abysscopy.24") + "+" + param1.data.elementStone);
            param1.data.elementStone && (_loc2_);
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("abysscopy.25") + "+" + param1.data.energyStone);
            param1.data.energyStone && (_loc2_);
            _loc3_ = param1.data.baginfo;
            for(_loc4_ in _loc3_)
            {
               _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               _loc2_ += "\n" + _loc5_.name;
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
            }
            if(param1.data.answerok)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("answerAct.9") + _loc2_,
                  "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("answerAct.14") + _loc2_,
                  "textFormat":TextFormatLib.format_verdana_0xff0000_12px
               });
            }
            sendNotification(NoticeConst.RE_ANSER_QUESTION,param1.data);
         }
      }
   }
}


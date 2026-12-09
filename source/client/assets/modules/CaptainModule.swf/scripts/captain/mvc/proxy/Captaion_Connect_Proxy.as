package captain.mvc.proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.PrizeType;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class Captaion_Connect_Proxy extends Proxy
   {
      
      public static const NAME:String = "captain.mvc.proxy.Captaion_Connect_Proxy";
      
      public function Captaion_Connect_Proxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function sail() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CAPTAIN_SAIL,this.sailHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CAPTAIN_SAIL,new SocketCallback(NetConst.RE_CAPTAIN_SAIL));
      }
      
      private function sailHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:CaptainProxy = null;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CAPTAIN_SAIL,this.sailHandler);
         if(Boolean(param1.data) && param1.data == "err_reach_max_belly")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bellyMaxTip.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.data.hasOwnProperty("q_id"))
         {
            _loc2_ = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
            _loc2_.sailCostSailTimes();
            _loc3_ = _loc2_.sailGetValue(param1.data);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SHOW_EFFECT_MC,{
               "mc":"SailEffectMC",
               "module":ModuleName.module_CaptainWin
            });
            GuideManager.getInstance().nextStep(Step.SAIL);
         }
      }
      
      public function sailByGold() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CAPTAIN_SAILBYGOLD,this.goldSailHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CAPTAIN_SAILBYGOLD,new SocketCallback(NetConst.RE_CAPTAIN_SAILBYGOLD));
      }
      
      private function goldSailHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:CaptainProxy = null;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CAPTAIN_SAILBYGOLD,this.goldSailHandler);
         if(Boolean(param1.data) && param1.data == "err_reach_max_belly")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bellyMaxTip.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.data.hasOwnProperty("q_id"))
         {
            _loc2_ = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
            _loc2_.goldSailCostGold();
            _loc3_ = _loc2_.sailGetValue(param1.data,true);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SHOW_EFFECT_MC,{
               "mc":"SailEffectMC",
               "module":ModuleName.module_CaptainWin
            });
         }
      }
      
      public function answerQuestion(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CAPTAIN_ANSWER,this.answerHandler);
         var _loc2_:int = int(MainData.getInstance().captainData.keyValues[param1.index]);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CAPTAIN_ANSWER,new SocketCallback(NetConst.RE_CAPTAIN_ANSWER,[param1.qID,param1.chooseID,_loc2_]),param1.qID,param1.chooseID,_loc2_);
      }
      
      private function answerHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:AnswerPrizeProxy = null;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CAPTAIN_ANSWER,this.answerHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = AnswerPrizeProxy(facade.retrieveProxy(AnswerPrizeProxy.NAME));
            _loc6_ = _loc5_.getPrizeInfoByAnswer(_loc2_,_loc3_,true);
            if(_loc6_[2] == PrizeType.GOLD)
            {
               _loc7_ = "<font color=\'#ffffff\'>" + Globalization.getString("sail.36") + "</font><font color=\'#fff600\'>" + _loc6_[0] + _loc6_[1] + "</font>";
            }
            else
            {
               _loc7_ = "<font color=\'#ffffff\'>" + Globalization.getString("sail.36") + "</font>" + _loc6_[0] + _loc6_[1];
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc7_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "win":ModuleManager.instance.getContent(ModuleName.module_CaptainWin),
               "point":new Point(80,320)
            });
            _loc8_ = int(MainData.getInstance().captainData.keyValues.indexOf(_loc4_.toString()));
            if(_loc8_ != -1)
            {
               MainData.getInstance().captainData.keyValues.splice(_loc8_,1);
            }
            delete MainData.getInstance().captainData.question_ids[_loc4_];
            MainData.getInstance().captainData.changed_question = [MainData.getInstance().captainData.question_ids.length,_loc2_];
         }
      }
   }
}


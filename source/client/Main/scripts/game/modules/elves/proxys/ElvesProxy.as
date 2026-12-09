package game.modules.elves.proxys
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.elves.manager.ElvesManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ElvesProxy extends Proxy
   {
      
      public static const NAME:String = "ElvesProxy";
      
      public function ElvesProxy()
      {
         super(NAME);
         this.getElvesState();
      }
      
      public function getElvesState() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_ELVES_STATE,this.getElvesStateResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ELVES_STATE,new SocketCallback(NetConst.CS_GET_ELVES_STATE));
      }
      
      private function getElvesStateResult(param1:SocketDataEvent) : void
      {
         var _loc3_:Date = null;
         var _loc2_:ElvesManager = ElvesManager.getInstance();
         _loc2_.exp = param1.data.exp;
         _loc2_.current_mode = param1.data.model_level;
         _loc3_ = TimeManager.setTimezoneOffset(param1.data.va_elves[1] * 1000);
         _loc2_.ordTime = Number(_loc3_.time);
         _loc3_ = TimeManager.setTimezoneOffset(param1.data.va_elves[2] * 1000);
         _loc2_.fishTime = Number(_loc3_.time);
         _loc3_ = TimeManager.setTimezoneOffset(param1.data.va_elves[3] * 1000);
         _loc2_.treasureTime = Number(_loc3_.time);
         _loc3_ = TimeManager.setTimezoneOffset(param1.data.va_elves[4] * 1000);
         _loc2_.faceTime = Number(_loc3_.time);
         _loc2_.setPanelDate();
      }
      
      public function icsTime(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ELVES_ICS,this.icsTimeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ELVES_ICS,new SocketCallback(NetConst.CS_ELVES_ICS,[param1,param2]),param1);
      }
      
      private function icsTimeResult(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         if(event.data == "ok")
         {
            this.getElvesState();
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - event.callbackParames[1];
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("elves.8"),XmlManager.elves_function.elves_function.(@id == int(event.callbackParames[0]))[0].@name),
               "textFormat":TextFormatLib.format_0x00FF00_12px,
               "runTime":2
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.53"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
      
      public function icsTimeAll(param1:Array, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ELVES_ICS_ALL,this.icsTimeAllResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ELVES_ICS_ALL,new SocketCallback(NetConst.CS_ELVES_ICS_ALL,[param2]),param1);
      }
      
      private function icsTimeAllResult(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            this.getElvesState();
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elves.7"),
               "textFormat":TextFormatLib.format_0x00FF00_12px,
               "runTime":2
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.53"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
      
      public function setModelLevel(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ELVES_SETMODELLEVEL,this.setModelLevelResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ELVES_SETMODELLEVEL,new SocketCallback(NetConst.CS_ELVES_SETMODELLEVEL,[param1]),param1);
      }
      
      private function setModelLevelResult(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            this.getElvesState();
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elves.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
   }
}


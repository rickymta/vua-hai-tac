package game.modules.research.proxy
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.research.view.ResearchWinMediator;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.utils.AutoLoadMovieClip;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ResearchProxy extends Proxy
   {
      
      public static const NAME:String = "ResearchProxy_Name";
      
      private static var forbidTime:Number = 4 * 60 * 60 * 1000;
      
      public function ResearchProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SCITECH_GETCDENDTIME + "Tech",this.returnGetCdEndTime);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SCITECH_GETALLSCITECHLV + "Tech",this.returnGetAllSciTech);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SCITECH_CLEARCDTIMEBYGOLD + "Tech",this.returnClearCdtime);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SCITECH_PLUSSCITECHLV + "Tech",this.returnPlusSciTechLv);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SCITECH_OPENCREDITMODE,this.returnopenCreditMode);
      }
      
      public static function timeIsforbid(param1:Number) : Boolean
      {
         return param1 >= forbidTime;
      }
      
      private function returnopenCreditMode(param1:SocketDataEvent) : void
      {
         var gold:int;
         var event:SocketDataEvent = param1;
         if(event.data != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.13")});
            return;
         }
         gold = int(XmlManager.vipConfing.elements().(@ResearchVipGold != 0)[0].@ResearchVipGold);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - gold;
         sendNotification(NoticeConst.SC_SCITECH_OPENCREDITMODE);
      }
      
      private function returnGetCdEndTime(param1:SocketDataEvent) : void
      {
         MainData.getInstance().studyCD.cdOverTime = int(param1.data.cd_time);
         MainData.getInstance().studyCD.cd_status = param1.data.cd_status;
         var _loc2_:Object = {};
         _loc2_.time = TimeManager.setTimezoneOffset(Number(param1.data.cd_time * 1000)).time / 1000;
         _loc2_.isforbid = param1.data.cd_status == "B";
         _loc2_.credit = param1.data.credit;
         this.sendNotification(NoticeConst.SC_SCITECH_GETCDENDTIME,_loc2_);
      }
      
      private function returnGetAllSciTech(param1:SocketDataEvent) : void
      {
         this.sendNotification(NoticeConst.SC_SCITECH_GETALLSCITECHLV,param1.data);
      }
      
      private function returnClearCdtime(param1:SocketDataEvent) : void
      {
         if(param1.data == "err")
         {
            ResearchWinMediator.isAutoUpLevel = false;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.282")});
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
         this.sendNotification(NoticeConst.SC_SCITECH_CLEARCDTIMEBYGOLD);
         MainData.getInstance().studyCD.cdOverTime = 0;
         MainData.getInstance().studyCD.cd_status = "F";
      }
      
      private function returnPlusSciTechLv(param1:SocketDataEvent) : void
      {
         var mc:AutoLoadMovieClip;
         var id:int;
         var dataXml:XML;
         var nextLevel:int = 0;
         var dataCostXml:XML = null;
         var c:Array = null;
         var str:String = null;
         var time:int = 0;
         var event:SocketDataEvent = param1;
         if(event.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.14")});
            return;
         }
         mc = new AutoLoadMovieClip();
         mc.setData("UpLevelMC","swfs/formation/lvUp.swf");
         sendNotification(NoticeConst.SHOWTIPS_MC,{
            "mc":mc,
            "isClear":true
         });
         id = int(event.callbackParames[0]);
         nextLevel = event.callbackParames[1] + 1;
         dataXml = XmlManager.sci_techConf.elements().(@id == id)[0] as XML;
         dataCostXml = XmlManager.costConf.elements().(@id == dataXml.@costid)[0] as XML;
         c = dataCostXml["@data_" + nextLevel].split(",");
         str = "";
         time = int(c[5]);
         if(int(c[1]))
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - c[1];
         }
         else if(int(c[2]))
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - c[2];
         }
         else if(int(c[3]))
         {
            MainData.getInstance().userData.food_num = MainData.getInstance().userData.food_num - c[3];
         }
         else if(int(c[4]))
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - c[4];
         }
         MainData.getInstance().techData.update();
         this.sendNotification(NoticeConst.SC_SCITECH_PLUSSCITECHLV,id);
         MainData.getInstance().studyCD.cdOverTime = event.data.cd_time;
         MainData.getInstance().studyCD.cd_status = event.data.cd_status;
      }
      
      public function openCreditMode() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SCITECH_OPENCREDITMODE,new SocketCallback(NetConst.RE_SCITECH_OPENCREDITMODE));
      }
      
      public function plusSciTechLv(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SCITECH_PLUSSCITECHLV,new SocketCallback(NetConst.RE_SCITECH_PLUSSCITECHLV + "Tech",[param1,param2]),param1);
      }
      
      public function clearCdTime() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SCITECH_CLEARCDTIMEBYGOLD,new SocketCallback(NetConst.RE_SCITECH_CLEARCDTIMEBYGOLD + "Tech"));
      }
      
      public function getCdEndTime() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SCITECH_GETCDENDTIME,new SocketCallback(NetConst.RE_SCITECH_GETCDENDTIME + "Tech"));
      }
      
      public function getAllSciTech() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SCITECH_GETALLSCITECHLV,new SocketCallback(NetConst.RE_SCITECH_GETALLSCITECHLV + "Tech"));
      }
   }
}


package union.proxy
{
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.utils.AutoLoadMovieClip;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class UnionTechProxy extends Proxy
   {
      
      public static const NAME:String = "UnionTechProxy";
      
      private static var forbidTime:Number = 4 * 60 * 60 * 1000;
      
      public function UnionTechProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getUnionTechInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UINON_TECHINFO,this.reUnionTechInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_TECHINFO,new SocketCallback(NetConst.RE_UINON_TECHINFO));
      }
      
      private function reUnionTechInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UINON_TECHINFO,this.reUnionTechInfo);
         this.sendNotification(NoticeConst.SC_GET_UNIONTECHINFO,param1.data);
      }
      
      public function unionTechLvUp(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UINON_TECH_LV,this.reUnionTechLvUp);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNION_TECH_LV,new SocketCallback(NetConst.RE_UINON_TECH_LV,[param1,param2]),param1);
      }
      
      private function reUnionTechLvUp(param1:SocketDataEvent) : void
      {
         var mc:AutoLoadMovieClip;
         var id:int;
         var dataXml:XML;
         var nextLevel:int = 0;
         var dataCostXml:XML = null;
         var c:Array = null;
         var str:String = null;
         var time:int = 0;
         var curObj:Object = null;
         var ttObj:Object = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UINON_TECH_LV,this.reUnionTechLvUp);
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
         dataXml = XmlManager.unionSkillXml.elements().(@id == id)[0] as XML;
         dataCostXml = XmlManager.costConf.elements().(@id == dataXml.@costid)[0] as XML;
         c = dataCostXml["@data_" + nextLevel].split(",");
         str = "";
         time = int(c[5]);
         if(!int(c[1]))
         {
            if(!int(c[2]))
            {
               if(!int(c[3]))
               {
                  if(!int(c[4]))
                  {
                  }
               }
            }
         }
         curObj = event.data.allLV.level;
         MainData.getInstance().unionSkillData.upDataValue(curObj);
         sendNotification(NoticeConst.UNION_SKILL_REFRESH_FIGHTVALUE);
         ttObj = new Object();
         ttObj.id = id;
         ttObj.TechPoint = event.data.TechPoint;
         this.sendNotification(NoticeConst.SC_UNIONTECH_LVLUP,ttObj);
      }
      
      public function buyUnionTechPt(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BUY_GUILD_SKILL_POINT,this.reBuyUnionTechPt);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_GUILD_SKILL_POINT,new SocketCallback(NetConst.RE_BUY_GUILD_SKILL_POINT,[param1,param2,param3]),param1);
      }
      
      private function reBuyUnionTechPt(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BUY_GUILD_SKILL_POINT,this.reBuyUnionTechPt);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         if(_loc2_ == 0)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc3_;
         }
         else
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
         }
         ModuleData.unionSkillPoint += _loc4_;
         this.sendNotification(NoticeConst.SC_BUY_UNIONSKILL_POINT,param1.data);
         var _loc5_:String = StringUtil.substitute(Globalization.getString("unionTechSkill.8"),_loc4_);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc5_,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      public function getUnionSkillPt() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_GUILD_SKILL_POINT_NUM,this.reGetUnionSkillPt);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_GUILD_SKILL_POINT_NUM,new SocketCallback(NetConst.RE_GET_GUILD_SKILL_POINT_NUM));
      }
      
      private function reGetUnionSkillPt(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_GUILD_SKILL_POINT_NUM,this.reGetUnionSkillPt);
         this.sendNotification(NoticeConst.SC_GET_BUYPOINTUNION_INFO,param1.data);
      }
   }
}


package mail.utils
{
   import game.data.user.RolesManager;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.user.UserBaseInfoGroup;
   import game.xmlParsers.achievement.Achievement;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import game.xmlParsers.worldRes.WorldRes;
   import game.xmlParsers.worldRes.WorldResManager;
   import mmo.ext.color.ColorLib;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class GetMailDetail
   {
      
      private static var _instance:GetMailDetail;
      
      public function GetMailDetail(param1:PrivateClass)
      {
         super();
      }
      
      public static function getInstance() : GetMailDetail
      {
         return _instance = _instance || new GetMailDetail(new PrivateClass());
      }
      
      private static function getJinbi(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.jinbi,ColorLib.gold,12);
      }
      
      public function getInfo(param1:int, param2:Object) : String
      {
         var list:Array = null;
         var str:String = null;
         var fla:Boolean = false;
         var worldres:WorldRes = null;
         var worldres207:WorldRes = null;
         var worldres208:WorldRes = null;
         var str501:String = null;
         var str502:String = null;
         var am:Achievement = null;
         var str601:String = null;
         var flag601:Boolean = false;
         var str901:String = null;
         var str902:String = null;
         var str903:String = null;
         var str904:String = null;
         var str905:String = null;
         var str1101:String = null;
         var str1601:String = null;
         var now:int = 0;
         var cdEndTime:int = 0;
         var worldStr2001:String = null;
         var worldStr2002:String = null;
         var mailStr2201:String = null;
         var mailStr2301:String = null;
         var mailStr2501:String = null;
         var mailStr2502:String = null;
         var mailStr2701:String = null;
         var mailStr2801:String = null;
         var mailStr2901:String = null;
         var item2901:String = null;
         var mailStr3001:String = null;
         var mailStr3002:String = null;
         var mailStr3003:String = null;
         var mailStr3101:String = null;
         var curItemStr:String = null;
         var mailStr3201:String = null;
         var itemStr:String = null;
         var mailStr3202:String = null;
         var bellyNum:int = 0;
         var bellyStr:String = null;
         var mailStr1602:String = null;
         var mail3410:String = null;
         var mailStr3411:String = null;
         var mailStr3412:String = null;
         var mailStr3501:String = null;
         var mailStr3602:String = null;
         var obj:Object = null;
         var obj502:Object = null;
         var obj601:Object = null;
         var titeldata:TitleData = null;
         var i:int = 0;
         var flag:int = param1;
         var data:Object = param2;
         list = data.va_extra.data as Array;
         switch(flag)
         {
            case 1:
               return StringUtil.substitute(Globalization.mailNotice1,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 2:
               return StringUtil.substitute(Globalization.mailNotice2,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 3:
               return StringUtil.substitute(Globalization.mailNotice3,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getReportLink(data.va_extra.replay));
            case 4:
               return StringUtil.substitute(Globalization.mailNotice4,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getReportLink(data.va_extra.replay));
            case 5:
               str = Globalization.mailNotice5;
               fla = false;
               for(obj in list)
               {
                  if(obj == 0 && list[obj].uid != undefined)
                  {
                     str += StringUtil.substitute(Globalization.mailNotice5_1,this.getPlayerLink(list[obj].uid,list[obj].uname,list[obj].utid));
                  }
                  if(obj == 1 && list[obj].uid != undefined)
                  {
                     fla = true;
                     str += StringUtil.substitute(Globalization.mailNotice5_2,this.getPlayerLink(list[obj].uid,list[obj].uname,list[obj].utid));
                  }
                  if(obj > 1 && list[obj].uid != undefined)
                  {
                     str += StringUtil.substitute(Globalization.mailNotice5_3,this.getPlayerLink(list[obj].uid,list[obj].uname,list[obj].utid));
                  }
               }
               if(fla == true)
               {
                  str += Globalization.mailNotice5_4;
               }
               return str;
            case 6:
               return StringUtil.substitute(Globalization.mailNotice6,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 7:
               return StringUtil.substitute(Globalization.mailNotice7,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 8:
               return StringUtil.substitute(Globalization.mailNotice8,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getReportLink(data.va_extra.replay));
            case 9:
               return StringUtil.substitute(Globalization.mailNotice9,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getReportLink(data.va_extra.replay));
            case 10:
               return StringUtil.substitute(Globalization.mailNotice10,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid));
            case 11:
               return StringUtil.substitute(Globalization.mailNotice11,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid));
            case 12:
               return StringUtil.substitute(Globalization.mailNotice12,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 13:
               return StringUtil.substitute(Globalization.mailNotice13,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 14:
               return StringUtil.substitute(Globalization.mailNotice14,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 15:
               return StringUtil.substitute(Globalization.mailNotice15,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 16:
               return StringUtil.substitute(Globalization.mailNotice16,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid));
            case 101:
               return StringUtil.substitute(Globalization.mailNotice101,this.getReportLink(data.va_extra.replay));
            case 102:
               return StringUtil.substitute(Globalization.mailNotice102,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 103:
               return StringUtil.substitute(Globalization.mailNotice103,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 104:
               return StringUtil.substitute(Globalization.mailNotice104,this.getBeili(list[0]));
            case 105:
               return StringUtil.substitute(Globalization.mailNotice105,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getXiaoshi(int(list[1].gather_time)),this.getBeili(list[2]),this.getReportLink(data.va_extra.replay));
            case 106:
               return StringUtil.substitute(Globalization.mailNotice106,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 107:
               return StringUtil.substitute(Globalization.getString("mail107"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 108:
               return StringUtil.substitute(Globalization.getString("mail108"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]),this.getReportLink(data.va_extra.replay));
            case 109:
               return StringUtil.substitute(Globalization.getString("mail109"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 110:
               return StringUtil.substitute(Globalization.getString("mail110"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]),this.getReportLink(data.va_extra.replay));
            case 111:
               return StringUtil.substitute(Globalization.getString("mail111"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 112:
               return StringUtil.substitute(Globalization.getString("mail112"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 201:
               return StringUtil.substitute(Globalization.mailNotice201,this.getGonghui(list[0].guild_name));
            case 202:
               return StringUtil.substitute(Globalization.mailNotice202,this.getGonghui(list[0].guild_name));
            case 203:
               return StringUtil.substitute(Globalization.mailNotice203,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getGonghui(list[1].guild_name));
            case 204:
               return StringUtil.substitute(Globalization.mailNotice204,this.getXingdongli(list[0]),this.getShengwang(list[1]));
            case 205:
               return StringUtil.substitute(Globalization.mailNotice205,this.getXingdongli(list[0]),this.getShengwang(list[1]));
            case 206:
               worldres = WorldResManager.getWorldRes(int(list[0].world_resource_id));
               return StringUtil.substitute(Globalization.mailNotice206,this.getZiyuanzhan(worldres.name),this.getBeili(list[1]));
            case 207:
               worldres207 = WorldResManager.getWorldRes(int(list[0].world_resource_id));
               return StringUtil.substitute(Globalization.mailNotice207,this.getZiyuanzhan(worldres207.name),this.getShengwang(list[1]),this.getGongxianzhi(list[2]),this.getTeamLink(data.va_extra.replay));
            case 208:
               worldres208 = WorldResManager.getWorldRes(int(list[0].world_resource_id));
               return StringUtil.substitute(Globalization.mailNotice208,this.getZiyuanzhan(worldres208.name),this.getShengwang(list[1]),this.getGongxianzhi(list[2]),this.getTeamLink(data.va_extra.replay));
            case 301:
               return StringUtil.substitute(Globalization.mailNotice301,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getShengwang(list[1]),this.getReportLink(data.va_extra.replay));
            case 302:
               return StringUtil.substitute(Globalization.mailNotice302,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getShengwang(list[1]),this.getReportLink(data.va_extra.replay));
            case 303:
               return StringUtil.substitute(Globalization.mailNotice303,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getShengwang(list[1]),this.getReportLink(data.va_extra.replay));
            case 304:
               return StringUtil.substitute(Globalization.mailNotice304,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getShengwang(list[1]),this.getReportLink(data.va_extra.replay));
            case 401:
               return StringUtil.substitute(Globalization.mailNotice401,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid));
            case 501:
               str501 = StringUtil.substitute(Globalization.mailNotice501,this.getjingjichang(list[0].arena_turn_num),this.getjingjichang(list[1].arena_position),this.getWupin(list[2].item_template_id),list[2].item_number);
               return str501;
            case 502:
               str502 = StringUtil.substitute(Globalization.mailNotice502,this.getjingjichang(list[0].arena_turn_num),this.getjingjichang(list[1].arena_position));
               for(obj502 in list)
               {
                  if(obj502 == 2 && list[obj502] > 0)
                  {
                     str502 += StringUtil.substitute(Globalization.mailbeili,this.getBeili(list[obj502]));
                  }
                  else if(obj502 == 3 && list[obj502] > 0)
                  {
                     str502 += StringUtil.substitute(Globalization.mailyueli,this.getYueli(list[obj502]));
                  }
                  else if(obj502 == 4 && list[obj502] > 0)
                  {
                     str502 += StringUtil.substitute(Globalization.mailshengwang,this.getShengwang(list[obj502]));
                  }
                  else if(obj502 == 5 && list[obj502] > 0)
                  {
                     str502 += StringUtil.substitute(Globalization.mailjinbi,getJinbi(list[obj502]));
                  }
               }
               str502 += Globalization.mailjingjichang;
               return str502;
            case 601:
               am = AchievementManager.getAchievement(list[0].achievement_id);
               str601 = StringUtil.substitute(Globalization.mailNotice601,this.getChengjiu(am.name));
               flag601 = false;
               for(obj601 in list)
               {
                  if(obj601 == 1 && list[obj601].title_id != "")
                  {
                     titeldata = TitleManager.getInstance().getTitleNameByID(int(am.title));
                     str601 += StringUtil.substitute(Globalization.mailchenghao,this.getChenghao(titeldata.titleName));
                     flag601 = true;
                  }
                  else if(obj601 == 2 && list[obj601] > 0)
                  {
                     if(flag601)
                     {
                        str601 += Globalization.douhao;
                     }
                     str601 += StringUtil.substitute(Globalization.mailbeili,this.getBeili(list[obj601]));
                  }
                  else if(obj601 == 3 && list[obj601] > 0)
                  {
                     str601 += StringUtil.substitute(Globalization.mailjinbi,getJinbi(list[obj601]));
                  }
                  else if(obj601 == 4 && list[obj601] > 0)
                  {
                     str601 += StringUtil.substitute(Globalization.mailyueli,this.getYueli(list[obj601]));
                  }
                  else if(obj601 == 5 && list[obj601] > 0)
                  {
                     str601 += StringUtil.substitute(Globalization.mailshengwang,this.getShengwang(list[obj601]));
                  }
                  else if(obj601 >= 6 && list[obj601] != null)
                  {
                     str601 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[obj601].item_template_id),list[obj601].item_number);
                  }
               }
               return str601 + Globalization.juhao;
            case 701:
               return StringUtil.substitute(Globalization.mailNotice701,this.getBeili(list[0]),this.getShengwang(list[1]),this.getWupin(list[2].item_template_id),list[2].item_number);
            case 702:
               return StringUtil.substitute(Globalization.mailNotice702,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 703:
               return StringUtil.substitute(Globalization.mailNotice703,this.getZiyuanzhan(XmlManager.treasure.treasure.(@id == list[0].map_id)[0].@name),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getBeili(list[2]),this.getShengwang(list[3]),this.getReportLink(data.va_extra.replay));
            case 704:
               return StringUtil.substitute(Globalization.mailNotice704,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]),this.getShengwang(list[2]),this.getReportLink(data.va_extra.replay));
            case 705:
               return StringUtil.substitute(Globalization.mailNotice705,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 801:
               return StringUtil.substitute(Globalization.mailNotice801,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 901:
               str901 = "";
               str901 = StringUtil.substitute(Globalization.mailNotice901,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),this.getBeili(list[1]),this.getShengwang(list[2]),this.getYueli(list[3]));
               if(list[4] > 0)
               {
                  str901 += StringUtil.substitute(Globalization.mailNotice5_3,getJinbi(list[4]));
               }
               if(list[5] != null)
               {
                  str901 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[5].item_template_id),list[5].item_number);
               }
               return str901 + Globalization.juhao;
            case 902:
               str902 = "";
               str902 = StringUtil.substitute(Globalization.mailNotice902,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),Globalization.yi,this.getBeili(list[1]),this.getShengwang(list[2]),this.getYueli(list[3]));
               if(list[4] > 0)
               {
                  str902 += StringUtil.substitute(Globalization.mailNotice5_3,getJinbi(list[4]));
               }
               if(list[5] != null)
               {
                  str902 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[5].item_template_id),list[5].item_number);
               }
               return str902 + Globalization.juhao;
            case 903:
               str903 = "";
               str903 = StringUtil.substitute(Globalization.mailNotice902,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),Globalization.er,this.getBeili(list[1]),this.getShengwang(list[2]),this.getYueli(list[3]));
               if(list[4] > 0)
               {
                  str903 += StringUtil.substitute(Globalization.mailNotice5_3,getJinbi(list[4]));
               }
               if(list[5] != null)
               {
                  str903 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[5].item_template_id),list[5].item_number);
               }
               return str903 + Globalization.juhao;
            case 904:
               str904 = "";
               str904 = StringUtil.substitute(Globalization.mailNotice902,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),Globalization.san,this.getBeili(list[1]),this.getShengwang(list[2]),this.getYueli(list[3]));
               if(list[4] > 0)
               {
                  str904 += StringUtil.substitute(Globalization.mailNotice5_3,getJinbi(list[4]));
               }
               if(list[5] != null)
               {
                  str904 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[5].item_template_id),list[5].item_number);
               }
               return str904 + Globalization.juhao;
            case 905:
               str905 = "";
               str905 = StringUtil.substitute(Globalization.mailNotice905,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),list[1],list[2],list[3],this.getBeili(list[4]),this.getShengwang(list[5]),this.getYueli(list[6]));
               if(list[6] > 0)
               {
                  str905 += StringUtil.substitute(Globalization.mailNotice5_3,getJinbi(list[7]));
               }
               if(list[8] != null || list[8] != undefined)
               {
                  str905 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[8].item_template_id),list[8].item_number);
               }
               return str905 + Globalization.juhao;
            case 1001:
               return StringUtil.substitute(Globalization.mailNotice1001,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1002:
               return StringUtil.substitute(Globalization.mailNotice1002,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1003:
               return StringUtil.substitute(Globalization.mailNotice1003,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1004:
               return StringUtil.substitute(Globalization.mailNotice1004,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1005:
               return StringUtil.substitute(Globalization.mailNotice1005,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1006:
               return StringUtil.substitute(Globalization.mailNotice1006,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1007:
               return StringUtil.substitute(Globalization.mailNotice1007,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1008:
               return StringUtil.substitute(Globalization.mailNotice1008,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1009:
               return StringUtil.substitute(Globalization.mailNotice1009,this.getBeili(list[0]));
            case 1010:
               return StringUtil.substitute(Globalization.mailNotice1010,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1011:
               return StringUtil.substitute(Globalization.mailNotice1011,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1012:
               return StringUtil.substitute(Globalization.mailNotice1012,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1013:
               return StringUtil.substitute(Globalization.mailNotice1013,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1014:
               return StringUtil.substitute(Globalization.mailNotice1014,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1015:
               return StringUtil.substitute(Globalization.mailNotice1015,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1016:
               return StringUtil.substitute(Globalization.mailNotice1016,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1017:
               return StringUtil.substitute(Globalization.mailNotice1017,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1018:
               return StringUtil.substitute(Globalization.mailNotice1018,this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getBeili(list[1]));
            case 1101:
               str1101 = "";
               str1101 += StringUtil.substitute(Globalization.mailNotice1101,list[0],this.getWupin(list[1].item_template_id));
               i = 2;
               while(i < list.length)
               {
                  str1101 += StringUtil.substitute(Globalization.mailNotice5_3,this.getWupin(list[i].item_template_id));
                  i += 1;
               }
               str1101 += Globalization.juhao;
               return str1101;
            case 906:
               return StringUtil.substitute(Globalization.mailNotice906,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),list[1],list[2],this.getYueli(list[3]),this.getShengwang(list[4]),list[5],this.getBeili(list[6]),this.getShengwang(list[7]),this.getYueli(list[8]));
            case 907:
               return StringUtil.substitute(Globalization.mailNotice907,this.getBoss(XmlManager.worldBossConf.worldboss.(@id == int(list[0].boss_id)).@name),list[1],list[2],this.getYueli(list[3]),this.getShengwang(list[4]),list[5],this.getBeili(list[6]),this.getShengwang(list[7]),this.getYueli(list[8]),list[9],list[10]);
            case 1201:
               return Globalization.getString("mail1201") + this.getLeitaiJiangli(list);
            case 1202:
               return Globalization.getString("mail1202") + this.getLeitaiJiangli(list);
            case 1203:
               return Globalization.getString("mail1203") + this.getLeitaiJiangli(list);
            case 1204:
               return Globalization.getString("mail1204") + this.getLeitaiJiangli(list);
            case 1205:
               return Globalization.getString("mail1205") + this.getLeitaiJiangli(list);
            case 1206:
               return Globalization.getString("mail1206") + this.getLeitaiJiangli(list);
            case 1207:
               return Globalization.getString("mail1207") + this.getLeitaiJiangli(list);
            case 1208:
               return Globalization.getString("mail1208") + this.getLeitaiJiangli(list);
            case 1209:
               return Globalization.getString("mail1209") + this.getLeitaiJiangli(list);
            case 1210:
               return Globalization.getString("mail1210") + this.getLeitaiJiangli(list);
            case 1211:
               return Globalization.getString("mail1211") + this.getLeitaiJiangli(list);
            case 1212:
               return Globalization.getString("mail1212") + this.getLeitaiJiangli(list);
            case 1213:
               return StringUtil.substitute(Globalization.getString("mail1213"),this.getJifen(list[0]),this.getBeili(list[1]));
            case 1301:
               return StringUtil.substitute(Globalization.getString("mail1301"),this.getvip(list[0]));
            case 1401:
               return StringUtil.substitute(Globalization.getString("mail1401"));
            case 1501:
               return StringUtil.substitute(Globalization.getString("mail1501"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getWupin(list[1]),list[2]);
            case 1502:
               return StringUtil.substitute(Globalization.getString("mail1502"),this.getWupin(list[0]),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getWupin(list[2]),list[3]);
            case 1503:
               return StringUtil.substitute(Globalization.getString("mail1503_1"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getWupin(list[1]),this.getBlueFont(list[2]),list[3]);
            case 1504:
               return StringUtil.substitute(Globalization.getString("mail1504"),this.getWupin(list[0]),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),this.getBlueFont(list[2]));
            case 1505:
               return StringUtil.substitute(Globalization.getString("mail1505"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getWupin(list[1]),list[2]);
            case 1506:
               return StringUtil.substitute(Globalization.getString("mail1506"),this.getWupin(list[0]),this.getPlayerLink(list[1].uid,list[1].uname,list[1].utid),list[3],list[4]);
            case 1601:
               str1601 = "";
               str1601 = StringUtil.substitute(Globalization.getString("mail1601"),list[0],list[1]);
               if(list[2] != 0)
               {
                  str1601 += StringUtil.substitute(Globalization.getString("mail1601_1"),list[2]);
               }
               if(list[3] != 0)
               {
                  str1601 += StringUtil.substitute(Globalization.getString("mail1601_2"),list[3]);
               }
               if(list[4] != 0)
               {
                  str1601 += StringUtil.substitute(Globalization.getString("mail1601_3"),list[4]);
               }
               if(list[5] != 0)
               {
                  str1601 += StringUtil.substitute(Globalization.getString("mail1601_4"),list[5]);
               }
               if(list[6] != null || list[6] != undefined)
               {
                  str1601 += StringUtil.substitute(Globalization.mailwupin,this.getWupin(list[6].item_template_id),list[6].item_number);
               }
               return str1601 + Globalization.juhao;
            case 1701:
               return Globalization.getString("mail1701") + this.getLeitaiJiangli(list,1);
            case 1702:
               return Globalization.getString("mail1702") + this.getLeitaiJiangli(list,1);
            case 1703:
               return Globalization.getString("mail1703") + this.getLeitaiJiangli(list,1);
            case 1704:
               return Globalization.getString("mail1704") + this.getLeitaiJiangli(list,1);
            case 1705:
               return Globalization.getString("mail1705") + this.getLeitaiJiangli(list,1);
            case 1706:
               return Globalization.getString("mail1706") + this.getLeitaiJiangli(list,1);
            case 1707:
               return Globalization.getString("mail1707") + this.getLeitaiJiangli(list,1);
            case 1708:
               return Globalization.getString("mail1708") + this.getLeitaiJiangli(list,1);
            case 1709:
               return Globalization.getString("mail1709") + this.getLeitaiJiangli(list,1);
            case 1710:
               return Globalization.getString("mail1710") + this.getLeitaiJiangli(list,1);
            case 1711:
               return Globalization.getString("mail1711") + this.getLeitaiJiangli(list,1);
            case 1712:
               return Globalization.getString("mail1712") + this.getLeitaiJiangli(list,1);
            case 1713:
               return Globalization.getString("mail1713") + this.getLeitaiJiangli(list,1);
            case 1714:
               return Globalization.getString("mail1714") + this.getLeitaiJiangli(list,1);
            case 1801:
               return StringUtil.substitute(Globalization.getString("mail1801"),this.getNpcPirateGroupName(list[0]),list[1],list[2],this.getReportLink(data.va_extra.replay));
            case 1802:
               return StringUtil.substitute(Globalization.getString("mail1802"),this.getNpcPirateGroupName(list[0]),list[1],this.getReportLink(data.va_extra.replay));
            case 1803:
               return StringUtil.substitute(Globalization.getString("mail1803"),this.getNpcPirateGroupName(list[0]),this.getReportLink(data.va_extra.replay));
            case 1804:
               return StringUtil.substitute(Globalization.getString("mail1804"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getXiaoshi(list[1]),list[2],this.getReportLink(data.va_extra.replay));
            case 1805:
               return StringUtil.substitute(Globalization.getString("mail1805"),list[0]);
            case 1901:
               now = int(TimeManager.getInstance().getTime() / 1000);
               cdEndTime = list[3] - now;
               return StringUtil.substitute(Globalization.getString("mail1901"),list[0],list[1],list[2],StringToDate.parseCountTime(cdEndTime));
            case 2001:
               worldStr2001 = StringUtil.substitute(Globalization.getString("mail2001"),list[0]);
               if(list[1] != 0)
               {
                  worldStr2001 += this.getBeili(list[1]);
               }
               if(list[2] != 0)
               {
                  worldStr2001 += "，" + this.getYueli(list[2]);
               }
               if(list[3] != 0)
               {
                  worldStr2001 += "，" + this.getShengwang(list[3]);
               }
               if(list[4] != 0)
               {
                  worldStr2001 += "，" + this.getElements(list[4]);
               }
               if(list[5] != 0)
               {
                  worldStr2001 += "，" + this.getEnergy(list[5]);
               }
               worldStr2001 += this.getMoreItem(list,6);
               return worldStr2001 + Globalization.juhao;
            case 2002:
               worldStr2002 = StringUtil.substitute(Globalization.getString("mail2002"),list[0]);
               if(list[1] != 0)
               {
                  worldStr2002 += this.getBeili(list[1]);
               }
               if(list[2] != 0)
               {
                  worldStr2002 += "，" + this.getYueli(list[2]);
               }
               if(list[3] != 0)
               {
                  worldStr2002 += "，" + this.getShengwang(list[3]);
               }
               if(list[4] != 0)
               {
                  worldStr2002 += "，" + this.getElements(list[4]);
               }
               if(list[5] != 0)
               {
                  worldStr2002 += "，" + this.getEnergy(list[5]);
               }
               worldStr2002 += this.getMoreItem(list,6);
               return worldStr2002 + Globalization.juhao;
            case 2101:
               return Globalization.getString("mail2101") + this.getLeitaiJiangli(list,1);
            case 2102:
               return Globalization.getString("mail2102") + this.getLeitaiJiangli(list,1);
            case 2103:
               return Globalization.getString("mail2103") + this.getLeitaiJiangli(list,1);
            case 2104:
               return Globalization.getString("mail2104") + this.getLeitaiJiangli(list,1);
            case 2105:
               return Globalization.getString("mail2105") + this.getLeitaiJiangli(list,1);
            case 2106:
               return Globalization.getString("mail2106") + this.getLeitaiJiangli(list,1);
            case 2107:
               return Globalization.getString("mail2107") + this.getLeitaiJiangli(list,1);
            case 2108:
               return Globalization.getString("mail2108") + this.getLeitaiJiangli(list,1);
            case 2109:
               return Globalization.getString("mail2109") + this.getLeitaiJiangli(list,1);
            case 2110:
               return Globalization.getString("mail2110") + this.getLeitaiJiangli(list,1);
            case 2111:
               return Globalization.getString("mail2111") + this.getLeitaiJiangli(list,1);
            case 2201:
               mailStr2201 = Globalization.getString("mail2201");
               if(list[0] != 0)
               {
                  mailStr2201 += this.getBeili(list[0]) + "，";
               }
               if(list[1] != 0)
               {
                  mailStr2201 += getJinbi(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr2201 += this.getYueli(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr2201 += this.getShengwang(list[3]);
               }
               mailStr2201 += this.getMoreItem(list,4);
               return mailStr2201 + Globalization.juhao;
            case 2301:
               mailStr2301 = StringUtil.substitute(Globalization.getString("mail2301"),list[0]);
               if(list[1] != 0)
               {
                  mailStr2301 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr2301 += this.getYueli(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr2301 += this.getShengwang(list[3]) + "，";
               }
               if(list[4] != 0)
               {
                  mailStr2301 += this.getElements(list[4]) + "，";
               }
               if(list[5] != 0)
               {
                  mailStr2301 += this.getEnergy(list[5]);
               }
               mailStr2301 += this.getMoreItem(list,6);
               return mailStr2301 + Globalization.juhao;
            case 2401:
               return Globalization.getString("mail2401") + this.getCardLuckyRankStr(list);
            case 2402:
               return Globalization.getString("mail2402") + this.getMoreItem(list,0);
            case 2501:
               mailStr2501 = Globalization.getString("mail2501");
               if(list[0] > 0)
               {
                  mailStr2501 += this.getBeili(list[0]) + "，";
               }
               if(list[1] > 0)
               {
                  mailStr2501 += getJinbi(list[1]) + "，";
               }
               if(list[2] > 0)
               {
                  mailStr2501 += this.getYueli(list[2]) + "，";
               }
               if(list[3] > 0)
               {
                  mailStr2501 += this.getShengwang(list[3]) + "，";
               }
               if(list[4] > 0)
               {
                  mailStr2501 += this.getXingdongli(list[4]) + "，";
               }
               if(list[5] > 0)
               {
                  mailStr2501 += this.getBlueSoul(list[5]) + "，";
               }
               if(list[6] > 0)
               {
                  mailStr2501 += this.getHonour(list[6]) + "，";
               }
               mailStr2501 = mailStr2501.substring(0,mailStr2501.length - 1);
               mailStr2501 += this.getMoreItem(list,7);
               return mailStr2501 + Globalization.juhao;
            case 2502:
               mailStr2502 = StringUtil.substitute(Globalization.getString("mail2502"),list[0]);
               if(list[1] != 0)
               {
                  mailStr2502 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr2502 += this.getYueli(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr2502 += this.getShengwang(list[3]) + "，";
               }
               if(list[4] != 0)
               {
                  mailStr2502 += this.getElements(list[4]) + "，";
               }
               if(list[5] != 0)
               {
                  mailStr2502 += this.getEnergy(list[5]) + "，";
               }
               mailStr2502 = mailStr2502.substring(0,mailStr2502.length - 1);
               mailStr2502 += this.getMoreItem(list,6);
               return mailStr2502 + Globalization.juhao;
            case 2503:
               return Globalization.getString("mail2503");
            case 2504:
               return Globalization.getString("mail2504");
            case 2505:
               return Globalization.getString("mail2505");
            case 2506:
               return Globalization.getString("mail2506");
            case 2507:
               return Globalization.getString("mail2507");
            case 2508:
               return StringUtil.substitute(Globalization.getString("mail2508"),list[0].uname);
            case 2601:
               return StringUtil.substitute(Globalization.getString("mail2601"),list[0],list[1]);
            case 2701:
               mailStr2701 = StringUtil.substitute(Globalization.getString("mail2701"),list[0]);
               if(list[1] != 0)
               {
                  mailStr2701 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr2701 += this.getYueli(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr2701 += this.getShengwang(list[3]) + "，";
               }
               if(list[4] != 0)
               {
                  mailStr2701 += getJinbi(list[4]) + "，";
               }
               if(list[5] != 0)
               {
                  mailStr2701 += this.getXingdongli(list[5]) + "，";
               }
               if(list[6] != 0)
               {
                  mailStr2701 += this.getFeat(list[6]) + "，";
               }
               mailStr2701 = mailStr2701.substring(0,mailStr2701.length - 1);
               mailStr2701 += this.getMoreItem(list,7);
               return mailStr2701 + Globalization.juhao;
            case 2801:
               mailStr2801 = StringUtil.substitute(Globalization.getString("mail2801"),list[0]);
               if(list[1] != 0)
               {
                  mailStr2801 += this.getPirateArena(list[1]) + "，";
               }
               mailStr2801 = mailStr2801.substring(0,mailStr2801.length - 1);
               mailStr2801 += this.getMoreItem(list,2);
               return mailStr2801 + Globalization.juhao;
            case 2901:
               mailStr2901 = StringUtil.substitute(Globalization.getString("mail2901"),list[0]);
               item2901 = this.getMoreItem(list,1);
               item2901 = item2901.substring(1);
               mailStr2901 += item2901;
               return mailStr2901 + Globalization.juhao;
            case 3001:
               mailStr3001 = StringUtil.substitute(Globalization.getString("mail3001"),list[0]);
               if(list[1] != 0)
               {
                  mailStr3001 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr3001 += this.getShengwang(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr3001 += this.getGuildDefendTech(list[3]) + "，";
               }
               mailStr3001 = mailStr3001.substring(0,mailStr3001.length - 1);
               mailStr3001 += this.getMoreItem(list,4);
               return mailStr3001 + Globalization.juhao;
            case 3002:
               mailStr3002 = StringUtil.substitute(Globalization.getString("mail3002"),list[0]);
               if(list[1] != 0)
               {
                  mailStr3002 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr3002 += this.getShengwang(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr3002 += this.getGuildDefendTech(list[3]) + "，";
               }
               mailStr3002 = mailStr3002.substring(0,mailStr3002.length - 1);
               mailStr3002 += this.getMoreItem(list,4);
               return mailStr3002 + Globalization.juhao;
            case 3003:
               mailStr3003 = StringUtil.substitute(Globalization.getString("mail3003"));
               if(list[1] != 0)
               {
                  mailStr3003 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr3003 += this.getShengwang(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr3003 += this.getYueli(list[3]) + "，";
               }
               if(list[4] != 0)
               {
                  mailStr3003 += this.getGuildDefendTech(list[4]) + "，";
               }
               mailStr3003 = mailStr3003.substring(0,mailStr3003.length - 1);
               mailStr3003 += this.getMoreItem(list,5);
               return mailStr3003 + Globalization.juhao;
            case 3101:
               mailStr3101 = StringUtil.substitute(Globalization.getString("mail3101"),list[0]);
               if(list[1] != 0)
               {
                  mailStr3101 += this.getBeili(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr3101 += this.getShengwang(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr3101 += this.getStrongWorldPoint(list[3]) + "，";
               }
               mailStr3101 = mailStr3101.substring(0,mailStr3101.length - 1);
               mailStr3101 += this.getMoreItem(list,4);
               return mailStr3101 + Globalization.juhao;
            case 3201:
               curItemStr = "";
               curItemStr = this.getUnderGroundWupin(list[0].item_template_id,list[0].item_number);
               mailStr3201 = StringUtil.substitute(Globalization.getString("mail3201"),curItemStr,curItemStr);
               return mailStr3201 + Globalization.juhao;
            case 3202:
               itemStr = "";
               itemStr = this.getUnderGroundWupin(list[0].item_template_id,list[0].item_number);
               mailStr3202 = StringUtil.substitute(Globalization.getString("mail3202"),itemStr,this.getZiyuanzhan(String(list.money) + Globalization.jinbi));
               return mailStr3202 + Globalization.juhao;
            case 3301:
               bellyNum = int(data.va_extra.data.belly);
               bellyStr = StringUtil.substitute(Globalization.getString("hireHero.66"),bellyNum);
               return bellyStr;
            case 1602:
               mailStr1602 = StringUtil.substitute(Globalization.getString("mail1602"));
               if(list[0] != 0)
               {
                  mailStr1602 += this.getBeili(list[0]) + "，";
               }
               if(list[1] != 0)
               {
                  mailStr1602 += this.getShengwang(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr1602 += this.getAutoJoinBattleFight(list[2]) + "，";
               }
               mailStr1602 = mailStr1602.substring(0,mailStr1602.length - 1);
               return mailStr1602 + Globalization.juhao;
            case 3401:
               return Globalization.getString("mail3401") + this.getBeili(String(list[0]));
            case 3402:
               return Globalization.getString("mail3402") + this.getPeakFightJiangli(list);
            case 3403:
               return Globalization.getString("mail3403") + this.getPeakFightJiangli(list);
            case 3404:
               return Globalization.getString("mail3404") + this.getPeakFightJiangli(list);
            case 3405:
               return Globalization.getString("mail3405") + this.getPeakFightJiangli(list);
            case 3406:
               return Globalization.getString("mail3406") + this.getPeakFightJiangli(list);
            case 3407:
               return Globalization.getString("mail3407") + this.getPeakFightJiangli(list);
            case 3408:
               return Globalization.getString("mail3408") + this.getPeakFightJiangli(list);
            case 3409:
               return Globalization.getString("mail3409") + this.getPeakFightJiangli(list);
            case 3410:
               mail3410 = StringUtil.substitute(Globalization.getString("mail3410"),list[0].toString(),list[1].toString());
               if(int(list[2]) > 0)
               {
                  mail3410 += this.getBeili(list[2].toString());
               }
               if(int(list[3]) > 0)
               {
                  mail3410 += Globalization.getString("dunhao") + getJinbi(list[3].toString());
               }
               if(int(list[4]) > 0)
               {
                  mail3410 += Globalization.getString("dunhao") + this.getYueli(list[4].toString());
               }
               if(int(list[5]) > 0)
               {
                  mail3410 += Globalization.getString("dunhao") + this.getShengwang(list[5].toString());
               }
               if(int(list[6]) > 0)
               {
                  mail3410 += Globalization.getString("dunhao") + this.getXingdongli(list[6].toString());
               }
               if(int(list[7]) > 0)
               {
                  mail3410 += Globalization.getString("dunhao") + this.getBlueSoul(list[7].toString());
               }
               if(int(list[8]) > 0)
               {
                  mail3410 += Globalization.getString("dunhao") + this.getJifen(list[8].toString());
               }
               mail3410 += this.getMoreItem(list,9);
               return mail3410 + Globalization.juhao;
            case 3411:
               mailStr3411 = StringUtil.substitute(Globalization.getString("mail3411"),String(list[0]),String(list[1]),String(list[2]));
               return mailStr3411 + Globalization.juhao;
            case 3412:
               mailStr3412 = StringUtil.substitute(Globalization.getString("mail3412"),String(list[0]),String(list[1]),String(list[2]));
               return mailStr3412 + Globalization.juhao;
            case 3501:
               mailStr3501 = Globalization.getString("mail.3501") + getJinbi(list[0]);
               return mailStr3501 + Globalization.juhao;
            case 3601:
               return StringUtil.substitute(Globalization.getString("mail3601"),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getPlayerLink(list[0].uid,list[0].uname,list[0].utid),this.getReportLink(data.va_extra.replay));
            case 3602:
               mailStr3602 = Globalization.getString("mail3602");
               if(list[0] != 0)
               {
                  mailStr3602 += this.getBeili(list[0]) + "，";
               }
               if(list[1] != 0)
               {
                  mailStr3602 += getJinbi(list[1]) + "，";
               }
               if(list[2] != 0)
               {
                  mailStr3602 += this.getYueli(list[2]) + "，";
               }
               if(list[3] != 0)
               {
                  mailStr3602 += this.getShengwang(list[3]);
               }
               mailStr3602 += this.getMoreItem(list,4);
               return mailStr3602 + Globalization.juhao;
            default:
               throw new Error("don\'t found stencil");
         }
      }
      
      public function getPeakFightJiangli(param1:Array) : String
      {
         var _loc2_:String = "";
         if(param1 == null || param1.length == 0)
         {
            return _loc2_;
         }
         if(int(param1[0]) > 0)
         {
            _loc2_ += this.getPeakFightMedal(param1[0].toString());
         }
         if(int(param1[1]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + this.getBeili(param1[1].toString());
         }
         if(int(param1[2]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + getJinbi(param1[2].toString());
         }
         if(int(param1[3]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + this.getYueli(param1[3].toString());
         }
         if(int(param1[4]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + this.getShengwang(param1[4].toString());
         }
         if(int(param1[5]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + this.getXingdongli(param1[5].toString());
         }
         if(int(param1[6]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + this.getBlueSoul(param1[6].toString());
         }
         if(int(param1[7]) > 0)
         {
            _loc2_ += Globalization.getString("dunhao") + this.getJifen(param1[7].toString());
         }
         _loc2_ += this.getMoreItem(param1,8);
         return _loc2_ + Globalization.juhao;
      }
      
      public function getLeitaiJiangli(param1:Array, param2:int = 0) : String
      {
         var _loc3_:String = "";
         if(param1 == null || param1.length == 0)
         {
            return _loc3_;
         }
         if(int(param1[0]) > 0)
         {
            _loc3_ += this.getBeili(param1[0].toString());
         }
         if(int(param1[1]) > 0)
         {
            _loc3_ += Globalization.getString("dunhao") + getJinbi(param1[1].toString());
         }
         if(int(param1[2]) > 0)
         {
            _loc3_ += Globalization.getString("dunhao") + this.getYueli(param1[2].toString());
         }
         if(int(param1[3]) > 0)
         {
            _loc3_ += Globalization.getString("dunhao") + this.getShengwang(param1[3].toString());
         }
         if(int(param1[4]) > 0)
         {
            _loc3_ += Globalization.getString("dunhao") + this.getXingdongli(param1[4].toString());
         }
         if(int(param1[5]) > 0)
         {
            _loc3_ += Globalization.getString("dunhao") + this.getBlueSoul(param1[5].toString());
         }
         if(int(param1[6]) > 0)
         {
            if(param2 == 1)
            {
               _loc3_ += Globalization.getString("dunhao") + this.getHonour(param1[6].toString());
            }
            else
            {
               _loc3_ += Globalization.getString("dunhao") + this.getJifen(param1[6].toString());
            }
         }
         _loc3_ += this.getMoreItem(param1,7);
         return _loc3_ + Globalization.juhao;
      }
      
      public function getPlayerLink(param1:String, param2:String, param3:int = 0) : String
      {
         UserBaseInfoGroup.instance.addUserBaseInfo(int(param1),param2);
         if(RolesManager.instance.getSexIsMan(param3))
         {
            return HTMLForTextField.getFontTag("<a href=\'event:player." + param1 + "\'>[<u>" + param2 + "</u>]</a>",ColorLib.color_15ABE1,12);
         }
         return HTMLForTextField.getFontTag("<a href=\'event:player." + param1 + "\'>[<u>" + param2 + "</u>]</a>",ColorLib.color_EB1167,12);
      }
      
      public function getPlayerLink2(param1:String, param2:String, param3:int = 0) : String
      {
         UserBaseInfoGroup.instance.addUserBaseInfo(int(param1),param2);
         if(RolesManager.instance.getSexIsMan(param3))
         {
            return HTMLForTextField.getFontTag("<a href=\'event:player." + param1 + "\'><u>" + param2 + "</u></a>",ColorLib.color_15ABE1,12);
         }
         return HTMLForTextField.getFontTag("<a href=\'event:player." + param1 + "\'><u>" + param2 + "</u></a>",ColorLib.color_EB1167,12);
      }
      
      private function getReportLink(param1:String) : String
      {
         return HTMLForTextField.getFontTag("<a href=\'event:report." + param1 + "\'>[<u>" + Globalization.mailzhanbaolianjie + "</u>]</a></font>",ColorLib.purple,12);
      }
      
      private function getTeamLink(param1:String) : String
      {
         return HTMLForTextField.getFontTag("<a href=\'event:team." + param1 + "\'>[<u>" + Globalization.mailzhanbaolianjie + "</u>]</a></font>",ColorLib.purple,12);
      }
      
      private function getBeili(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.beili,ColorLib.cyanBlue,12);
      }
      
      private function getYueli(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.yueli,ColorLib.green,12);
      }
      
      private function getShengwang(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.shengwang,ColorLib.red,12);
      }
      
      private function getChengjiu(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,ColorLib.purple,12);
      }
      
      private function getChenghao(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,ColorLib.purple,12);
      }
      
      private function getWupin(param1:String) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1);
         return HTMLForTextField.getFontTag(_loc2_.name,ItemQualityInfo.getQualityColor(_loc2_.quality),12);
      }
      
      private function getPeakFightMedal(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("peakKingFight.11"),ColorLib.purple,12);
      }
      
      private function getJifen(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("jifen"),ColorLib.white,12);
      }
      
      private function getXingdongli(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.xingdongli,ColorLib.white,12);
      }
      
      private function getGongxianzhi(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.gongxianzhi,ColorLib.white,12);
      }
      
      private function getZiyuanzhan(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,ColorLib.yellow,12);
      }
      
      private function getvip(param1:String) : String
      {
         return "VIP" + HTMLForTextField.getFontTag(param1,ColorLib.yellow,12);
      }
      
      private function getGonghui(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,ColorLib.yellow,12);
      }
      
      private function getjingjichang(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,ColorLib.red,12);
      }
      
      private function getXiaoshi(param1:int) : String
      {
         var _loc2_:String = "";
         var _loc3_:int = param1 / 3600;
         if(_loc3_ >= 1)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.xiaoshi,_loc3_),ColorLib.yellow,12);
            _loc2_ += Globalization.douhao;
         }
         if(int(param1 % 3600 / 60) > 1)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.fen,int(param1 % 3600 / 60)),ColorLib.yellow,12);
            _loc2_ += Globalization.douhao;
         }
         return _loc2_;
      }
      
      private function getBoss(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,ColorLib.yellow,12);
      }
      
      private function getBlueSoul(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("maillanhun"),43263,12);
      }
      
      private function getBlueFont(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,43263,12);
      }
      
      private function getUnderGroundWupin(param1:String, param2:int) : String
      {
         var _loc3_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1);
         var _loc4_:String = _loc3_.name + "*" + param2;
         return HTMLForTextField.getFontTag(_loc4_,ItemQualityInfo.getQualityColor(_loc3_.quality),12);
      }
      
      private function getNpcPirateGroupName(param1:int) : String
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("npc_pirate").children().(@npcID == id)[0];
         if(xml == null)
         {
            return "";
         }
         return xml.@npcName;
      }
      
      private function getHonour(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("groupwar.26"),16739584,12);
      }
      
      private function getFeat(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("mailFeat"),16739584,12);
      }
      
      private function getPirateArena(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("mailSource"),16739584,12);
      }
      
      private function getElements(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("split.24"),ColorLib.white,12);
      }
      
      private function getEnergy(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("split.25"),ColorLib.white,12);
      }
      
      private function getGuildDefendTech(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("mailTech"),16739584,12);
      }
      
      private function getStrongWorldPoint(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("StrongWorldPoint.1"),16739584,12);
      }
      
      private function getAutoJoinBattleFight(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("mail160201"),16739584,12);
      }
      
      private function getMoreItem(param1:Array, param2:int) : String
      {
         var _loc6_:int = 0;
         var _loc3_:int = param1.length - param2;
         var _loc4_:String = "";
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = int(param1[param2 + _loc5_].item_template_id);
            if(_loc6_ != 0)
            {
               _loc4_ += StringUtil.substitute(Globalization.mailwupin,this.getWupin(param1[param2 + _loc5_].item_template_id),param1[param2 + _loc5_].item_number);
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function getCardLuckyRankStr(param1:Array) : String
      {
         var _loc4_:String = null;
         var _loc2_:String = "";
         if(param1 == null || param1.length == 0)
         {
            return _loc2_;
         }
         if(int(param1[0]) > 0)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.getString("cardLucky.40"),param1[0]),ColorLib.white,12) + "、";
         }
         if(int(param1[1]) > 0)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.getString("cardLucky.41"),param1[1]),ColorLib.white,12) + "、";
         }
         if(int(param1[2]) > 0)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.getString("cardLucky.42"),param1[2]),ColorLib.white,12) + "、";
         }
         if(int(param1[3]) > 0)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.getString("cardLucky.43"),param1[3]),ColorLib.white,12) + "、";
         }
         if(int(param1[4]) > 0)
         {
            _loc2_ += HTMLForTextField.getFontTag(StringUtil.substitute(Globalization.getString("cardLucky.44"),param1[4]),ColorLib.white,12) + "、";
         }
         _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
         _loc2_ += "，" + Globalization.getString("mail2401_1");
         var _loc3_:Boolean = false;
         if(int(param1[5]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += this.getBeili(param1[5].toString()) + Globalization.getString("dunhao");
         }
         if(int(param1[6]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += this.getYueli(param1[6].toString()) + Globalization.getString("dunhao");
         }
         if(int(param1[7]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += this.getXingdongli(param1[7].toString()) + Globalization.getString("dunhao");
         }
         if(int(param1[8]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += getJinbi(param1[8].toString()) + Globalization.getString("dunhao");
         }
         if(int(param1[9]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += this.getShengwang(param1[9].toString()) + Globalization.getString("dunhao");
         }
         if(int(param1[10]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += this.getElements(param1[10].toString()) + Globalization.getString("dunhao");
         }
         if(int(param1[11]) > 0)
         {
            if(!_loc3_)
            {
               _loc3_ = true;
            }
            _loc2_ += this.getEnergy(param1[11].toString()) + Globalization.getString("dunhao");
         }
         if(_loc3_)
         {
            _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
            _loc2_ += this.getMoreItem(param1,12);
         }
         else
         {
            _loc4_ = this.getMoreItem(param1,12);
            if(_loc4_ != "")
            {
               _loc4_ = _loc4_.substring(1);
            }
            _loc2_ += _loc4_;
         }
         return _loc2_ + Globalization.juhao;
      }
   }
}

class PrivateClass
{
   
   public function PrivateClass()
   {
      super();
   }
}

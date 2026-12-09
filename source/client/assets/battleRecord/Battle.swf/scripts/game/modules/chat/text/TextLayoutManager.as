package game.modules.chat.text
{
   import game.data.MainData;
   import game.data.user.RolesManager;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.UserBaseInfoGroup;
   import mmo.ext.color.ColorLib;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TextLayoutManager
   {
      
      public static const LINK_USER:String = "user";
      
      public static const LINK_ITEM:String = "wupin";
      
      public static const LINK_ITEMINFO:String = "wupinInfo";
      
      public static const LINK_HERO:String = "hero";
      
      public static const LINK_BASEHERO:String = "baseHero";
      
      public static const LINK_BATTLE:String = "battle";
      
      public static const LINK_TEAM:String = "team";
      
      public static const LINK_MODULE:String = "module";
      
      public static const LINK_NOTIFICATION:String = "notification";
      
      public static const LINK_MODULE_PARAMETERS:String = "moduleparameters";
      
      public static const LINK_MODULE_REDPAPER_WITHPARAMETERS:String = "redpaperlink";
      
      public function TextLayoutManager()
      {
         super();
      }
      
      public static function pickColorByChannel(param1:String) : String
      {
         var _loc2_:String = "#000000";
         switch(param1)
         {
            case ChannelLib.CHANNEL_WORLD:
               _loc2_ = "#fff332";
               break;
            case ChannelLib.CHANNEL_CURRENT:
               _loc2_ = "#FFFFFF";
               break;
            case ChannelLib.CHANNEL_GROUP:
               _loc2_ = "#ffed89";
               break;
            case ChannelLib.CHANNEL_GUILD:
               _loc2_ = "#32e9ff";
               break;
            case ChannelLib.CHANNEL_PRIVATE:
               _loc2_ = "#e155c5";
               break;
            case ChannelLib.CHANNEL_SYSTEM:
               _loc2_ = "#25de25";
               break;
            case ChannelLib.SYSTEM_BROADCAST:
               _loc2_ = "#ffed89";
               break;
            case ChannelLib.KINGPEAK_GROUP:
               _loc2_ = "#25de25";
               break;
            case ChannelLib.KINGPEAK_PIRVATE:
               _loc2_ = "#25de25";
               break;
            default:
               _loc2_ = "#FFFFFF";
         }
         return _loc2_;
      }
      
      public static function parseClipMessage(param1:MessageReceive) : String
      {
         var _loc2_:String = null;
         var _loc5_:Boolean = false;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:Boolean = false;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc3_:String = pickColorByChannel(param1.channel);
         var _loc4_:String = "<font color=\'" + _loc3_ + "\'>";
         switch(param1.channel)
         {
            case ChannelLib.CHANNEL_GUILD:
               _loc2_ = Globalization.gonghui;
               break;
            case ChannelLib.CHANNEL_GROUP:
               _loc2_ = Globalization.zhenying;
               break;
            case ChannelLib.CHANNEL_WORLD:
               _loc2_ = Globalization.shijie;
               break;
            case ChannelLib.CHANNEL_CURRENT:
               _loc2_ = "";
               break;
            case ChannelLib.CHANNEL_PRIVATE:
               _loc2_ = Globalization.siliao;
               break;
            case ChannelLib.CHANNEL_SYSTEM:
               _loc2_ = Globalization.xitong;
               break;
            case ChannelLib.SYSTEM_BROADCAST:
               if(param1.senderName != "")
               {
                  _loc2_ = Globalization.getString("chat.39");
               }
               else
               {
                  _loc2_ = Globalization.getString("chat.40");
               }
               break;
            case ChannelLib.HORN_BROADCAST:
               _loc2_ = "";
               break;
            case ChannelLib.CHANNEL_CARDHORN:
               _loc2_ = "";
               break;
            case ChannelLib.KINGPEAK_GROUP:
               _loc2_ = Globalization.getString("peakKingFight.1");
               break;
            case ChannelLib.KINGPEAK_PIRVATE:
               _loc2_ = Globalization.getString("peakKingFight.2");
         }
         if(param1.channel != ChannelLib.HORN_BROADCAST && param1.channel != ChannelLib.CHANNEL_CARDHORN)
         {
            _loc4_ += "<span>[" + _loc2_ + "]</span>";
         }
         if(param1.channel != ChannelLib.CHANNEL_SYSTEM)
         {
            _loc5_ = RolesManager.instance.getSexIsMan(int(param1.sex));
            _loc6_ = MessageReceive.parseColor(ColorLib.color_EB1167);
            if(_loc5_)
            {
               _loc6_ = MessageReceive.parseColor(ColorLib.color_15ABE1);
            }
            if(param1.senderName != "")
            {
               if(param1.channel == ChannelLib.SYSTEM_BROADCAST)
               {
                  _loc4_ += "<font color=\'" + _loc6_ + "\'>" + param1.senderName + "</font>";
               }
               else
               {
                  _loc7_ = "";
                  if(param1.sender_utype)
                  {
                     _loc7_ += "<font color=\'" + MessageReceive.parseColor(ColorLib.green) + "\'><b><a href=\"event:user_" + param1.senderID + "\">" + Globalization.getString("chat.50") + param1.senderName + "</a></b></font>";
                  }
                  else if(param1.channel == ChannelLib.HORN_BROADCAST || param1.channel == ChannelLib.CHANNEL_CARDHORN)
                  {
                     _loc7_ += "<font color=\'" + _loc6_ + "\'>[<a href=\"event:user_" + param1.senderID + "\">" + param1.senderName + "</a>]</font>";
                  }
                  else if(param1.channel == ChannelLib.KINGPEAK_GROUP || param1.channel == ChannelLib.KINGPEAK_PIRVATE)
                  {
                     if(param1.senderServerName)
                     {
                        _loc7_ += "<font color=\'" + _loc6_ + "\'><a href=\"event:user_" + param1.senderID + "_" + param1.senderServerName + "\">" + param1.senderName + "</a></font>";
                     }
                  }
                  else
                  {
                     _loc7_ += "<font color=\'" + _loc6_ + "\'><a href=\"event:user_" + param1.senderID + "\">" + param1.senderName + "</a></font>";
                  }
                  if(param1.channel == ChannelLib.CHANNEL_PRIVATE)
                  {
                     if(param1.senderID != MainData.getInstance().userData.uid)
                     {
                        _loc4_ += StringUtil.substitute(Globalization.getString("chat.41"),_loc7_);
                     }
                     else
                     {
                        _loc8_ = RolesManager.instance.getSexIsMan(int(param1.recieveSex));
                        _loc9_ = _loc8_ ? MessageReceive.parseColor(ColorLib.color_15ABE1) : MessageReceive.parseColor(ColorLib.color_EB1167);
                        _loc10_ = "<font color=\'" + _loc9_ + "\'><a href=\"event:user_" + param1.receiver + "\">" + UserBaseInfoGroup.instance.getUNameByUID(int(param1.receiver)) + "</a></font>";
                        _loc4_ += StringUtil.substitute(Globalization.getString("chat.42"),_loc10_);
                     }
                  }
                  else
                  {
                     _loc4_ += _loc7_ + "：";
                  }
               }
            }
            else if(param1.channel != ChannelLib.SYSTEM_BROADCAST)
            {
               _loc4_ += Globalization.xitong + "：";
            }
         }
         return _loc4_ + (param1.messageText + "</font>");
      }
   }
}


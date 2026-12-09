package hire.proxy
{
   import game.data.MainData;
   import game.modules.seeObjectInfo.command.OtherHeroesGroupData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import hire.view.comp.HireSayWin;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class HireHeroProxy extends Proxy
   {
      
      public static const NAME:String = "HireHeroProxy";
      
      public function HireHeroProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function buyNewSlot(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_BUYNEWSLOT,this.onBuyNewSlotCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_BUYNEWSLOT,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_BUYNEWSLOT,[param2]),param1);
      }
      
      private function onBuyNewSlotCallBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_BUYNEWSLOT,this.onBuyNewSlotCallBack);
         var _loc2_:Object = param1.data;
         var _loc3_:int = int((param1.callbackParames as Array)[0]);
         if(param1.data)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_BUYNEWSLOT,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.50"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.getUserUploadInfo(null);
         }
      }
      
      public function getGuildHeroInfo(param1:int, param2:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETGUILDHEROINFO,this.onGetGuildHeroInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETGUILDHEROINFO,[param1,param2]),param1);
      }
      
      private function onGetGuildHeroInfoCallBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETGUILDHEROINFO,this.onGetGuildHeroInfoCallBack);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:Boolean = Boolean((param1.callbackParames as Array)[1]);
         if(param1.data)
         {
            param1.data.currentpage = _loc2_;
            sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETGUILDHEROINFO,{"arr":param1.data});
            if(_loc3_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hireHero.49"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
         }
      }
      
      public function getHeroDetailInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHERODETAILINFO,this.onGetHeroDetailInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETHERODETAILINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHERODETAILINFO),param1);
      }
      
      private function onGetHeroDetailInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc3_:OtherHeroesGroupData = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:ModuleParams = null;
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHERODETAILINFO,this.onGetHeroDetailInfoCallBack);
         if(param1.data)
         {
            _loc3_ = new OtherHeroesGroupData();
            _loc4_ = new Object();
            _loc4_[0] = _loc2_;
            _loc3_.setData(_loc4_,"",0,0,0,0,0);
            _loc5_ = new Object();
            _loc5_.userHeros = _loc3_;
            _loc5_.hireHero = true;
            _loc6_ = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,_loc5_);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc6_);
         }
      }
      
      public function getHeroReward(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHEROREWARD,this.onGetHeroRewardCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETHEROREWARD,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHEROREWARD));
      }
      
      private function onGetHeroRewardCallBack(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETHEROREWARD,this.onGetHeroRewardCallBack);
         var _loc2_:Object = param1.data;
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETHEROREWARD,_loc2_);
            _loc3_ = Globalization.getString("hireHero.48");
            _loc4_ = int(param1.data.belly);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc4_;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_ + _loc4_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.getUserUploadInfo(null);
         }
      }
      
      public function getUserUploadInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,this.onGetUserUploadInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_GETUSERUPLOADINFO));
      }
      
      private function onGetUserUploadInfoCallBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,this.onGetUserUploadInfoCallBack);
         var _loc2_:Object = param1.data;
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,_loc2_);
         }
      }
      
      public function rentHero(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_RENTHERO,this.onRentHeroCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_RENTHERO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_RENTHERO,[param2,param3,param4]),param1,param3);
      }
      
      private function onRentHeroCallBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_RENTHERO,this.onRentHeroCallBack);
         var _loc2_:Object = param1.data;
         var _loc3_:int = int((param1.callbackParames as Array)[0]);
         var _loc4_:int = int((param1.callbackParames as Array)[1]);
         var _loc5_:int = int((param1.callbackParames as Array)[2]);
         if(param1.data == "hreodisappear")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.47"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(param1.data == "no_belly_rent_times")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.61"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            this.getGuildHeroInfo(_loc3_,false);
            return;
         }
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_RENTHERO,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.46"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.CS_PEAKEDNESS_FORMATION_GETINFO);
            this.getGuildHeroInfo(_loc3_,false);
            if(_loc5_ != 0)
            {
               if(_loc4_ == 0)
               {
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc5_;
               }
               else
               {
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
               }
            }
         }
      }
      
      public function replaceHero(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_REPLACEHERO,this.onReplaceHeroCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_REPLACEHERO,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_REPLACEHERO,[param3,param4]),param2,param1);
      }
      
      private function onReplaceHeroCallBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_REPLACEHERO,this.onReplaceHeroCallBack);
         var _loc2_:Object = param1.data;
         var _loc3_:int = int((param1.callbackParames as Array)[0]);
         var _loc4_:int = int((param1.callbackParames as Array)[1]);
         if(param1.data == "still_havel_reward")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.63"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            this.getUserUploadInfo(null);
            return;
         }
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_REPLACEHERO,_loc2_);
            this.getUserUploadInfo(null);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.45"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            if(_loc4_ != 0)
            {
               if(_loc3_ == 0)
               {
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc4_;
               }
               else
               {
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
               }
            }
         }
      }
      
      public function setMessage(param1:int, param2:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_HIRE_SETMESSAGE,this.onSetMessageCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_HIRE_SETMESSAGE,new SocketCallback(NetConst.RE_PEAKEDNESS_HIRE_SETMESSAGE),param1,param2);
      }
      
      private function onSetMessageCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_HIRE_SETMESSAGE,this.onSetMessageCallBack);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("hireHero.44"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
         sendNotification(NoticeConst.SC_PEAKEDNESS_HIRE_SETMESSAGE,_loc2_);
         if(PopUpCenter.containsWin(HireSayWin.NAME))
         {
            PopUpCenter.removePopUp(HireSayWin.NAME);
         }
         this.getUserUploadInfo(null);
      }
      
      public function resetHireHero(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_RESETHERO,this.onResetHireHero);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_RESETHERO,new SocketCallback(NetConst.RE_PEAKEDNESS_RESETHERO,[param1,param2]),param1);
      }
      
      private function onResetHireHero(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_RESETHERO,this.onResetHireHero);
         var _loc3_:int = int((param1.callbackParames as Array)[0]);
         var _loc4_:int = int((param1.callbackParames as Array)[1]);
         if(param1.data == "haveIncome")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peeknessFight.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("peeknessFight.4"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
         if(_loc4_ != 0)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
         }
         this.getUserUploadInfo(null);
      }
   }
}


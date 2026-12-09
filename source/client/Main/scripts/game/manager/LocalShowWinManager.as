package game.manager
{
   import game.Environment;
   import game.clientTrace;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.Globalization;
   import util.ModelUtilities;
   import util.StringToDate;
   import util.openModule;
   import util.time.TimeManager;
   
   public class LocalShowWinManager
   {
      
      public static const splitStr:String = "#";
      
      public function LocalShowWinManager()
      {
         super();
      }
      
      public static function show(param1:Object) : void
      {
         var _loc5_:ModuleParams = null;
         var _loc6_:ModuleParams = null;
         var _loc7_:ModuleParams = null;
         var _loc8_:ModuleParams = null;
         var _loc9_:ModuleParams = null;
         var _loc10_:ModuleParams = null;
         var _loc11_:ModuleParams = null;
         var _loc2_:Array = param1.toString().split(splitStr);
         var _loc3_:int = int(_loc2_[0]);
         var _loc4_:Object = _loc2_[1];
         switch(_loc3_)
         {
            case 1:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step35))
               {
                  PopUpCenter.alertWin(Globalization.getString("npc.1"));
                  return;
               }
               _loc5_ = new ModuleParams(ModuleName.BLACKSMITH,ModuleParams.act_Open);
               _loc5_.isCenter = true;
               _loc5_.isModel = false;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
               break;
            case 2:
               AppFacade.instance.sendNotification(NoticeConst.POPUP_STORE,_loc4_);
               clientTrace("store__________open--" + TimeManager.getInstance().getTime());
               break;
            case 3:
               AppFacade.instance.sendNotification(NoticeConst.TALKEND_TOBATTLE);
               break;
            case 4:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step3))
               {
                  PopUpCenter.alertWin(Globalization.getString("npc.2"));
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TavernModule,ModuleParams.act_Open));
               break;
            case 5:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step24))
               {
                  GameScene.enterScene(GameScene.MODULE_EXPLORE,_loc4_);
               }
               else
               {
                  PopUpCenter.alertWin(Globalization.getString("npc.3"),null,null,true);
               }
               break;
            case 6:
               AppFacade.instance.sendNotification(NoticeConst.GUILDCLUB_OPENBANQUET);
               break;
            case 7:
               _loc6_ = new ModuleParams(ModuleName.module_Union);
               _loc6_.isCenter = true;
               _loc6_.data = _loc3_;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc6_);
               break;
            case 8:
               _loc7_ = new ModuleParams(ModuleName.module_GoldDonate);
               _loc7_.isCenter = true;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc7_);
               break;
            case 9:
               AppFacade.instance.sendNotification(NoticeConst.ENTER_CLUB);
               break;
            case 10:
               AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
               break;
            case 11:
               AppFacade.instance.sendNotification(NoticeConst.OPEN_MONSTER_WINDOW,_loc4_);
               break;
            case 12:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step13))
               {
                  _loc10_ = new ModuleParams(ModuleName.module_talks);
                  _loc10_.isCenter = true;
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc10_);
               }
               else
               {
                  PopUpCenter.alertWin(Globalization.getString("npc.4"),null,null,true);
               }
               break;
            case 13:
               if(_loc2_[1] != "")
               {
                  AppFacade.instance.sendNotification(NoticeConst.COPY_FIRST_PASS,_loc4_);
               }
               if(_loc2_.length > 2 && _loc2_[2] != "")
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[_loc2_[2],false]);
               }
               break;
            case 14:
               AppFacade.instance.sendNotification(NoticeConst.WORLDMAP_TALKEND);
               break;
            case 15:
               Facade.getInstance().sendNotification(NoticeConst.GUIDE_NEW_HERO,_loc4_);
               break;
            case 16:
               _loc5_ = new ModuleParams(ModuleName.module_SplitEquip,ModuleParams.act_Open,null,false,false);
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
               break;
            case 18:
               break;
            case 19:
               _loc5_ = new ModuleParams(ModuleName.module_Depot,ModuleParams.act_Open,null,false,false);
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
               break;
            case 20:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step35))
               {
                  PopUpCenter.alertWin(Globalization.getString("npc.1"));
                  return;
               }
               _loc8_ = new ModuleParams(ModuleName.TREASURE_BLACKSMITH,ModuleParams.act_Open);
               _loc8_.isCenter = true;
               _loc8_.isModel = false;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc8_);
               break;
            case 21:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step35))
               {
                  PopUpCenter.alertWin(Globalization.getString("npc.1"));
                  return;
               }
               _loc9_ = new ModuleParams(ModuleName.TREASURE_SEAL_TRANSFER,ModuleParams.act_Open);
               _loc9_.isCenter = true;
               _loc9_.isModel = false;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc9_);
               break;
            case 22:
               if(answerActIsTime())
               {
                  _loc11_ = new ModuleParams(ModuleName.MODULE_ANSWER_ACT_MODULE,ModuleParams.act_Open);
                  _loc11_.isCenter = true;
                  _loc11_.isModel = false;
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc11_);
                  break;
               }
               PopUpCenter.alertWin(Globalization.getString("latestActivity.2"),null,null,true);
               return;
            case 23:
               christmas2013Module();
               break;
            case 24:
               _valentinesDay2014();
               break;
            case 25:
               if(checkActivitySign())
               {
                  _loc5_ = new ModuleParams(ModuleName.MODULE_ACTIVITY_SIGN,ModuleParams.act_Open,null,true,false);
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
               }
         }
      }
      
      public static function answerActIsTime() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:XML = XmlManager.answerAct.answer_activity[0];
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc5_:Number = ModelUtilities.timeStringToNumber(String(_loc2_.@openNeedTime));
         if(_loc4_ <= _loc5_)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@startTime));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc2_.@closeTime));
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private static function _valentinesDay2014() : void
      {
         if(_valentinesDay2014IsShow())
         {
            openModule(ModuleName.VALENTINES_DAY_2014_MODULE);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private static function _valentinesDay2014IsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc1_:XMLList = XmlManager.chrismasWelfare.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            if(int(_loc2_.@type) == 5)
            {
               _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
               if(_loc3_ <= _loc4_)
               {
                  _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@opentime));
                  _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
                  if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
                  {
                     return true;
                  }
               }
            }
            _loc8_--;
         }
         return false;
      }
      
      private static function christmas2013Module() : void
      {
         if(_christmas2013ModuleIsShow())
         {
            openModule(ModuleName.CHRISTMAS_2013_MODULE);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Christmas2013Module.9"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private static function _christmas2013ModuleIsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc1_:XMLList = XmlManager.chrismasWelfare.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
            if(_loc3_ <= _loc4_)
            {
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@opentime));
               _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
               if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
               {
                  return true;
               }
            }
            _loc8_--;
         }
         return false;
      }
      
      private static function checkActivitySign() : Boolean
      {
         var _loc1_:XML = XmlManager.getXml("festival_reward").children()[0];
         var _loc2_:Number = StringToDate.parseTimeStrToDate(_loc1_.@start_time).time;
         var _loc3_:Number = StringToDate.parseTimeStrToDate(_loc1_.@end_time).time;
         var _loc4_:Number = TimeManager.getInstance().getTime();
         if(_loc4_ >= _loc2_ && _loc4_ < _loc3_)
         {
            return true;
         }
         return false;
      }
   }
}


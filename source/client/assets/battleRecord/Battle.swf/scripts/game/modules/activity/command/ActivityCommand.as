package game.modules.activity.command
{
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.activity.proxy.ActivityProxy;
   import game.modules.mainUI.view.LatestActivityModule;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActivityCommand extends SimpleCommand
   {
      
      public static const NAME:String = "ActivityCommand";
      
      public function ActivityCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:Vector.<Activity> = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:ActivityGuildProxy = null;
         var _loc9_:Boolean = false;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Activity = null;
         var _loc13_:Boolean = false;
         if(!AppFacade.instance.hasProxy(ActivityProxy.NAME))
         {
            AppFacade.instance.registerProxy(new ActivityProxy());
         }
         if(!facade.hasProxy(ActivityGuildProxy.NAME))
         {
            facade.registerProxy(new ActivityGuildProxy());
         }
         var _loc2_:ActivityProxy = AppFacade.instance.retrieveProxy(ActivityProxy.NAME) as ActivityProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_BOSS_CANTERCHECK:
               _loc4_ = _loc3_ as Array;
               _loc5_ = ActivityManager.getAllActivities();
               _loc6_ = int(_loc5_.length);
               _loc11_ = 0;
               while(_loc11_ < _loc6_)
               {
                  _loc12_ = _loc5_[_loc11_];
                  _loc13_ = _loc12_.isActive();
                  if((_loc13_) && int(_loc12_.action) != 1 && Boolean(_loc4_[0]))
                  {
                     sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,true);
                     return;
                  }
                  _loc11_ += 1;
               }
               if(_loc4_[0])
               {
                  sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,true);
               }
               else
               {
                  sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,false);
               }
               break;
            case NoticeConst.SC_BOSS_KILL:
               sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,false);
               break;
            case NoticeConst.SETBOSSBOT:
               _loc7_ = _loc3_ as Array;
               _loc2_.setBossBot(_loc7_[0],_loc7_[1],_loc7_[2]);
               break;
            case NoticeConst.GETBOSSBOT:
               _loc2_.getBossBot(int(_loc3_));
               break;
            case NoticeConst.ACTIVITY_COPY_STATE:
               break;
            case NoticeConst.UNSETBOSSBOT:
               _loc2_.unsetBossBot(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3]);
               break;
            case NoticeConst.CS_ENTER_HONOUR_SHOP:
               _loc2_.enterHonourShop();
               break;
            case NoticeConst.CS_HONOUR_SHOP_EXCHANGE:
               _loc2_.exchangeHonourItem(_loc3_);
               break;
            case NoticeConst.CS_ACTIVITY_CARD_LOGIN:
               _loc2_.checkCardLogin();
               break;
            case NoticeConst.SAVE_BOSS_LINEUP:
               _loc2_.saveBossLineUp(int(_loc3_));
               break;
            case NoticeConst.CS_GET_MYGUILD_INFO_ACTIVITY:
               _loc8_ = facade.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
               _loc8_.getMyGuildInfo();
               break;
            case NoticeConst.CS_ACTIVITY_BOAT_LOGIN:
            case LatestActivityModule.JOIN_BOAT_BATTLE:
               _loc2_.checkBoatChallengeLogin();
               break;
            case NoticeConst.CS_ACTIVITY_PIRATE_ARENA_LOGIN:
               _loc2_.checkPirateArenaLogin();
               break;
            case NoticeConst.CS_TOGET_BATTLEFIGHT_INFO:
               _loc9_ = Boolean(_loc3_.openWin);
               _loc2_.getBattleFightBot("",_loc9_);
               break;
            case NoticeConst.CS_SET_BATTLEFIGHT_AUTO:
               _loc9_ = Boolean(_loc3_.setAuto);
               _loc10_ = 0;
               if(_loc9_)
               {
                  _loc10_ = 1;
               }
               _loc2_.setBattleFight(_loc10_);
               break;
            case NoticeConst.CS_ACTIVITY_PEAKKING_LOGIN:
               _loc2_.checkPeakKingFightLogin();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}

